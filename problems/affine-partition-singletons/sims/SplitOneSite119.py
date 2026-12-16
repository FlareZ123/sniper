from itertools import combinations
from collections import defaultdict
F=range(17); rec=[]; best=defaultdict(int);cnt=defaultdict(int)
for line in open('split10.out'):
 a=list(map(int,line.split()));c,m=a[:2];R=a[2:2+c];E=a[2+c:2+2*c];t,mask=a[-2:]
 if c!=1:continue
 S=[s for s in F if s not in R];graph=[(s, ((1 if t<0 else s-t)%17) if mask>>i&1 else 0) for i,s in enumerate(S)]
 for dp in range(4):
  p=9-m; w=p+1+dp
  if dp>p or (dp and w>6) or (not dp and w>7) or 3-dp>m:continue
  k=15-w;need=3+w
  ms=[sum(1<<b for b in {((z-y)*pow(s,-1,17))%17 for s,z in graph}) for y in F]
  counts={}
  for mm in ms:
   for ss in combinations([i for i in F if mm>>i&1],k):
    z=sum(1<<i for i in ss);counts[z]=counts.get(z,0)+1
  v=max(counts.values(),default=0);best[m,w]=max(best[m,w],v);cnt[m,w]+=1
  if v>=need:rec.append((m,w,t,mask,v,need))
assert len(rec)==34 and {(a[0],a[1]) for a in rec}=={(8,3),(9,1)}
print('best',sorted(best.items()),'survivors',len(rec))
