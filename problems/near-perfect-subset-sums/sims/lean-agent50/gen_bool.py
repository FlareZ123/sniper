from pathlib import Path
from itertools import product
from math import comb

def code(u):return sum(x*11**(3-i) for i,x in enumerate(u))
def canon(u):return all(code(u)<=code(tuple(x*pow(s,k,11)%11 for x,k in zip(u,(3,5,7,9)))) for s in range(1,11))
def low(u):
 a,b,c,d=u;m=(1,0,0,a,0,b,6*a*a%11,c,a*b%11,d,(4+7*a*c+6*b*b)%11)
 return [(1-sum(m[k]*pow(x,10-k,11) for k in range(11)))%11 for x in range(11)]
root=Path(__file__).parent
chunks=[];start=0;cost=count=0
for u in product(range(11),repeat=4):
 n=code(u);w=0
 if canon(u) and sum(low(u))<=78:
  b=(78-sum(low(u)))//11;w=200+comb(10+b,b)
 if n>start and (cost+w>1800 or count>=8 or n-start>=500):
  chunks.append((start,n-start,count,cost));start=n;cost=count=0
 cost+=w;count+=bool(w)
chunks.append((start,14641-start,count,cost))
assert sum(c[1] for c in chunks)==14641
print('chunks',len(chunks),'profiles',sum(c[2] for c in chunks),'maxcost',max(c[3] for c in chunks))
for i,(s,l,c,w) in enumerate(chunks):
 name=f'Scalar39Check{i:03}'
 (root/f'{name}.lean').write_text(f'''import Scalar39Bool
namespace Scalar39Agent50
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem chunk{i:03} : checkRange {s} {l} = true := by decide +kernel
#print axioms chunk{i:03}
end Scalar39Agent50
''')
lines=[f'import Scalar39Check{i:03}' for i in range(len(chunks))]+['namespace Scalar39Agent50','set_option maxRecDepth 100000','set_option maxHeartbeats 0']
for i in reversed(range(len(chunks))):
 s,l,c,w=chunks[i];rem=14641-s
 if i==len(chunks)-1:lines.append(f'theorem suffix{i:03} : checkRange {s} {rem} = true := chunk{i:03}')
 else:lines.extend([f'theorem suffix{i:03} : checkRange {s} {rem} = true := by',f'  rw [show {rem} = {l}+{rem-l} by decide, checkAppend, chunk{i:03}, suffix{i+1:03}]','  rfl'])
lines+=['theorem fullCheck : checkRange 0 14641 = true := suffix000','#print axioms fullCheck','end Scalar39Agent50']
(root/'Scalar39CompleteBool.lean').write_text('\n'.join(lines)+'\n')
(root/'boolchunks.txt').write_text('\n'.join(f'{i:03} {s} {l} {c} {w}' for i,(s,l,c,w) in enumerate(chunks))+'\n')
