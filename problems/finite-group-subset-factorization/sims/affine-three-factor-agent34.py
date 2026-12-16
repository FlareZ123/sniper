from itertools import product, permutations, combinations
from math import prod

def data(p):
 I=(1,0,0,1)
 def mul(a,b):return tuple((a[2*i]*b[j]+a[2*i+1]*b[2+j])%p for i in range(2) for j in range(2))
 def inv(a):return (a[3],-a[1]%p,-a[2]%p,a[0])
 def mv(a,v):return ((a[0]*v[0]+a[1]*v[1])%p,(a[2]*v[0]+a[3]*v[1])%p)
 a=(0,1,p-1,0);x,y=next((x,y) for x,y in product(range(p),repeat=2) if (x*x+y*y)%p==p-1);b=(x,y,y,-x%p)
 Q={I};todo=[I]
 while todo:
  h=todo.pop()
  for k in (a,b):
   t=mul(h,k)
   if t not in Q:Q.add(t);todo.append(t)
 assert len(Q)==8
 H={h for h in product(range(p),repeat=4) if (h[0]*h[3]-h[1]*h[2])%p==1 and {mul(mul(h,q),inv(h)) for q in Q}==Q}
 H=[I]+sorted(H-{I});assert len(H)==24
 return H,mul,inv,mv,Q

def coarsen(w,k):
 for cuts in combinations(range(1,len(w)),k-1):
  yield tuple(prod(w[a:b]) for a,b in zip((0,)+cuts,cuts+(len(w),)))

for p in (5,11):
 H,mm,iv,mv,Q=data(p);I=H[0];E=((0,0),I);G={(v,h) for v in product(range(p),repeat=2) for h in H}
 def gm(x,y):
  u,h=x;v,k=y;t=mv(h,v);return (((u[0]+t[0])%p,(u[1]+t[1])%p),mm(h,k))
 def word(fs):
  S=[E]
  for f in fs:S=[gm(x,y) for x in S for y in f]
  return S
 def check(fs):
  S=word(fs);assert len(S)==len(G)==len(set(S)) and set(S)==G
 def vline(v):return [((j*v[0]%p,j*v[1]%p),I) for j in range(p)]
 lines=[(0,1)]+[(1,t) for t in range(p)]
 def direction(v):return (0,1) if not v[0] else (1,v[1]*pow(v[0],-1,p)%p)
 def hs(F):
  S=[I]
  for f in F:S=[mm(x,y) for x in S for y in f]
  return S
 if p==5:
  cases=[[(1,2,10,5,18),(1,19,2,5,6)],[(10,1,2,5,18)],[(1,2,10,5,18)],[(1,2,10,5,18)]]
 else:
  cases=[[(1,3,7,4,18),(1,22,3,4,5)],[(7,1,3,4,18)],[(1,3,7,4,18)],[(1,3,7,4,18)]]
 good=set()
 for pos,cas in enumerate(cases):
  for x,y,z,u,v in cas:
   F=[[H[0],H[x]],[H[0],H[y]],[H[0],H[z]]];F.insert(pos,[H[0],H[u],H[v]])
   assert len(set(hs(F)))==24
   B=[[((0,0),h) for h in f] for f in F]
   for a in range(5):
    for b in range(a,5):
     for c in lines:
      images={direction(mv(h,c)) for h in hs(F[a:b])}
      if len(images)==p+1:continue
      d=next(l for l in lines if l not in images)
      fs=B[:a]+[vline(d)]+B[a:b]+[vline(c)]+B[b:];w=tuple(map(len,fs))
      if w not in good:check(fs);good.add(w);good.add(w[::-1])
      break
 assert len(good)==54,(p,len(good))
 if p==5:
  F=[ [E, ((0,0),(4,0,0,4))], [E,((2,3),(0,1,4,0))], [E,((4,3),(0,2,2,0))], [E,((3,1),(1,1,2,3)),((1,1),(3,4,3,1))] ]
  C=[E,((0,0),(0,4,1,0)),((3,4),(0,2,2,0)),((1,1),(3,3,4,1)),((3,3),(2,4,3,4))]
  fs=[vline((0,1))]+F+[C];check(fs);w=tuple(map(len,fs));good|={w,w[::-1]};assert len(good)==56
  extra=set()
 else:
  U=(3,4,5,7);assert U in H and mm(mm(U,U),U)==I
  f=[[0,1],[1],[10],[],[],[1],[10],[1],[0,1],[],[0,1],[],[0,1],[0,10],[],[0,10],[],[0,10],[10],[1],[10],[],[0,10],[]]
  B=[((t,0),h) for h,ts in zip(H,f) for t in ts]
  C=[((0,0),h) for h in (I,U,mm(U,U))]+[((8,5),h) for h in Q];check([vline((0,1)),B,C]);extra={(p,24,p)}
 allprime=set(permutations((2,2,2,3,p,p)))
 for k in (3,4,5,6):
  allw={v for w in allprime for v in coarsen(w,k)};known={v for w in good for v in coarsen(w,k)}
  if k==3:known|=extra;assert known==allw and len(allw)==111
  print(p,k,len(known),'/',len(allw),'unresolved',sorted(allw-known))
print('PASS: both groups are 3-factorizable')
