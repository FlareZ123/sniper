"""Remaining R5 templates: at least four distinct scalars. No exclusion claim."""
import itertools as I
from collections import Counter
from mass_p1_three_exceptions_agent44 import ES
from mass_p1_multi_value44 import comps,symmetries
# epsilon, lower stock, fixed stock (-1 unbounded), q, B, d, group sizes.
COMMON=[(1,0,-1,0,0,0,()),(0,1,-1,0,1,1,(1,)),(1,1,-1,1,2,2,(1,1))]
MINOR=[]
for m in range(5):
 for r in range(m+1,2*m+2):
  c=2*m+1-r;eps=c%2;A=c//2;q=r//2
  for d in range(min(m,2)+1):
   if d==m:groups=(1,)*r
   else:
    M=2*m+1-d
    if r<M:continue
    groups=(M,)+(1,)*(r-M)
   MINOR.append((eps,A,A,q,m,d,groups))
DESC=tuple(sorted(set(COMMON+MINOR)))
def gen(E,R=5):
 seen=set();P=symmetries(E)
 for ds in I.product(DESC,repeat=4):
  B=sum(d[4]for d in ds);D=sum(d[5]for d in ds);q=sum(d[3]for d in ds)
  if B>4 or D>2 or sum(sum(d[6])for d in ds)!=R:continue
  if not any(d[2]<0 for d in ds):continue
  for g in range(4):
   gl=(12-q+3)//4
   if ds[g][2]>=0 and ds[g][2]<gl:continue
   base=tuple(max(d[1],gl*(i==g))for i,d in enumerate(ds))
   need=max(0,3-q+ds[g][3]-sum(base[i]for i in range(4)if i!=g))
   for extra in comps(need,4):
    if extra[g]:continue
    cap=tuple(a+b for a,b in zip(base,extra))
    if any(d[2]>=0 and cap[i]>d[2]for i,d in enumerate(ds)):continue
    if sum(cap[i]for i in range(4)if i!=g):cases=[(cap,False)]
    else:
     cases=[(cap,True)]
     for h in range(4):
      if h!=g and ds[h][2]<0:continue
      if h!=g:
       cc=list(cap);cc[h]=1;cases.append((tuple(cc),False))
    for cap,sole in cases:
     key=(ds,g if sole else -1,cap,sole)
     if key in seen:continue
     if key!=min((tuple(ds[pi.index(i)]for i in range(4)),pi[g] if sole else -1,tuple(cap[pi.index(i)]for i in range(4)),sole)for pi in P):continue
     seen.add(key);yield ds,g,cap,sole
if __name__=="__main__":
 allcounts=Counter()
 for E,N in zip(ES,(54,40,158,80)):
  cnt=Counter(sum(len(d[6])for d in ds)for ds,g,cap,sole in gen(E))
  assert sum(v for k,v in cnt.items()if k>=3)==N
  allcounts.update(cnt)
  print(E,cnt,flush=True)
 assert sum(allcounts.values())==473
 assert allcounts[3]==207 and allcounts[5]==125
 print("REMAINING R5: 332 necessary templates, 207 two-dimensional and 125 four-dimensional affine parameter spaces")
