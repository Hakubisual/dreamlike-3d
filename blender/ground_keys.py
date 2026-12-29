"""Sets keyframes on the Ground inputs of every DREAM_WATER node of the open file. In Blender: Scripting > open this file, set JSON, run.
JSON is made by ground.py from the frames of the clip."""
import bpy,json,sys
JSON=sys.argv[-1] if sys.argv[-1].endswith('.json') else '//ground.json'
d=json.load(open(bpy.path.abspath(JSON)))
for t in [s.compositing_node_group for s in bpy.data.scenes if s.compositing_node_group]:
    for n in t.nodes:
        if n.type=='GROUP' and n.node_tree and n.node_tree.name.startswith('DREAM_WATER'):
            for i,m in enumerate(d['rows']):
                for k,r in zip('XYW',m): s=n.inputs['Ground '+k]; s.default_value=r; s.keyframe_insert('default_value',frame=d['first']+i)
            print('GROUND keyed',n.name,len(d['rows']))
