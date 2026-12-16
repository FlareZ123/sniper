"""Independent exact partition replay for the order-18 single-edge witness."""
from pathlib import Path
import runpy
from collections import Counter
value=runpy.run_path(str(Path(__file__).with_name('degree4-path-obstruction-agent36.py')))['value']
E=[(0,1),(0,2),(0,3),(0,4),(1,5),(1,6),(1,7),(12,14),(13,14),(2,9),(2,12),(3,8),(3,10),(4,8),(4,10),(5,8),(5,13),(6,9),(6,11),(7,9),(7,11)]
L=[0]*15
L[10]=L[11]=L[14]=1
m=value(15,E,L)
vals=[value(15,E,L,e) for e in E]
pendant=[value(15,E,L,(v,15+i)) for i,v in enumerate(i for i in range(15) if L[i])]
assert m==3 and vals==[2]+[4]*20 and pendant==[4]*3
print('n=18 m=24 M=',m,'deletion values=',vals+pendant)
full=E+[(10,15),(11,16),(14,17)]
rot={0:[1,2,4,3],1:[0,5,7,6],2:[12,0,9],3:[8,0,10],4:[10,0,8],5:[1,8,13],6:[9,1,11],7:[11,1,9],8:[5,3,4],9:[2,6,7],10:[3,4,15],11:[6,7,16],12:[14,2],13:[5,14],14:[13,12,17],15:[10],16:[11],17:[14]}
darts={(u,v) for u,v in full}|{(v,u) for u,v in full}
assert darts=={(u,v) for u,ns in rot.items() for v in ns}
seen=set();faces=[]
for start in sorted(darts):
    if start in seen:continue
    a,b=start;face=[]
    while (a,b) not in seen:
        seen.add((a,b));face.append(a);ns=rot[b];a,b=b,ns[(ns.index(a)+1)%len(ns)]
    assert (a,b)==start
    faces.append(face)
assert seen==darts and len(faces)==8 and 18-24+len(faces)==2
print('sphere faces:',faces)
# The unique order-16 near-critical candidate after relabeling:
L[10]=L[11]=0
m=value(15,E,L);vals=[value(15,E,L,e) for e in E]
assert m==3
assert {e for e,x in zip(E,vals) if x==m}=={(3,10),(4,10),(6,11),(7,11)}
assert vals[0]==2 and all(x==4 for e,x in zip(E[1:],vals[1:]) if e not in {(3,10),(4,10),(6,11),(7,11)})
assert value(15,E,L,(14,15))==4
print('near n=16 M=',m,'deletion values=',vals+[4])
