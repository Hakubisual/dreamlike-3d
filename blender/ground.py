"""Movement of the background as one homography per frame, for the Ground inputs of DREAM_WATER. CPU, OpenCV.
ground.py frames_dir mask_dir|- out.json : each frame's picture coordinates -> coordinates of the middle frame, in the units of the node (origin centre, y up, 1 = sqrt(w*h))"""
import sys,glob,json,numpy as np,cv2
from scipy.ndimage import gaussian_filter1d
from concurrent.futures import ThreadPoolExecutor as T
I,Mk,O=sys.argv[1:4]; F=sorted(glob.glob(I+'/*.png')); n=len(F); cv2.setNumThreads(1)
def feat(f):
    a=cv2.imread(f,0); h,w=a.shape; m=np.full((h,w),255,np.uint8)
    if Mk!='-': q=cv2.imread(f'{Mk}/{f.split("/")[-1]}',0); m[cv2.dilate(cv2.resize(q,(w,h)),np.ones((41,41)))>40]=0
    k,d=cv2.SIFT_create(4000,contrastThreshold=.02).detectAndCompute(a,m); return np.float32([p.pt for p in k]),d,(h,w)
with T(12) as p: Q=list(p.map(feat,F))
h,w=Q[0][2]; L=(w*h)**.5; B=cv2.BFMatcher()
def homo(i,j):
    g=[a for a,b in B.knnMatch(Q[i][1],Q[j][1],k=2) if a.distance<.75*b.distance]; a=Q[i][0][[m.queryIdx for m in g]]; b=Q[j][0][[m.trainIdx for m in g]]
    H,ok=cv2.findHomography(a,b,cv2.USAC_MAGSAC,2.,maxIters=5000,confidence=.999); e=np.linalg.norm(cv2.perspectiveTransform(a[None],H)[0]-b,axis=1)[ok.ravel()>0]; return H,int(ok.sum()),len(g),float(np.median(e))
r=n//2; H=[None]*n; info=[None]*n; H[r]=np.eye(3)
# straight to the middle frame where enough points agree, else through the neighbour
with T(12) as p: direct=list(p.map(lambda i:homo(i,r) if i!=r else (np.eye(3),9999,9999,0.),range(n))); step=list(p.map(lambda i:homo(i,i+1 if i<r else i-1) if i!=r else None,range(n)))
for rng in(range(r-1,-1,-1),range(r+1,n)):
    for i in rng:
        d=direct[i]; j=i+1 if i<r else i-1
        chain=H[j]@step[i][0]; c=np.float32([[[0,0],[w,0],[w,h],[0,h],[w/2,h/2]]]); gap=np.linalg.norm(cv2.perspectiveTransform(c,d[0])-cv2.perspectiveTransform(c,chain),axis=2).max()
        H[i]=(d[0] if d[1]>=60 and gap<6 else chain); H[i]=H[i]/H[i][2,2]; info[i]=('direct' if d[1]>=60 and gap<6 else 'chain',d[1],step[i][1],round(step[i][3],2))
c=np.float32([[[0,0],[w,0],[w,h],[0,h]]]); C=np.stack([cv2.perspectiveTransform(c,x)[0] for x in H]); C=gaussian_filter1d(C,.8,axis=0,mode='nearest')      # corner paths, hardly smoothed: removes tracking noise only
H=[cv2.getPerspectiveTransform(c[0],x.astype(np.float32)) for x in C]
N=np.array([[1/L,0,-w/2/L],[0,-1/L,h/2/L],[0,0,1]]); out=[]
for x in H: g=N@x@np.linalg.inv(N); out.append((g/g[2,2]).tolist())
json.dump(dict(first=int(F[0][-8:-4]),rows=out),open(O,'w')); np.save(O[:-5]+'_px.npy',np.array(H))
k=[i for i in info if i]; print('frames',n,'direct',sum(i[0]=='direct' for i in k),'inliers step median',int(np.median([i[2] for i in k])),'min',min(i[2] for i in k),'reprojection median px',np.median([i[3] for i in k])); print('camera travel of picture centre, px:',np.linalg.norm(cv2.perspectiveTransform(np.float32([[[w/2,h/2]]]),H[0])-[[w/2,h/2]]).round(1),np.linalg.norm(cv2.perspectiveTransform(np.float32([[[w/2,h/2]]]),H[-1])-[[w/2,h/2]]).round(1))
# proof: how still is the background after the homography, compared with none
G=[cv2.imread(F[i],0).astype(np.float32) for i in range(0,n,12)]; ref=cv2.imread(F[r],0).astype(np.float32); m=[255-cv2.dilate(cv2.resize(cv2.imread(f'{Mk}/{F[i].split("/")[-1]}',0),(w,h)),np.ones((41,41))) if Mk!='-' else np.full((h,w),255,np.uint8) for i in range(0,n,12)]
b=lambda z:cv2.GaussianBlur(z,(0,0),2); e0=[];e1=[]
for g,i,q in zip(G,range(0,n,12),m):
    W=cv2.warpPerspective(g,H[i],(w,h)); V=cv2.warpPerspective(q,H[i],(w,h),flags=0)>200; e0.append(np.abs(b(g)-b(ref))[V].mean()); e1.append(np.abs(b(W)-b(ref))[V].mean())
print('background difference to the middle frame: not anchored',np.mean(e0).round(2),' anchored',np.mean(e1).round(2))
