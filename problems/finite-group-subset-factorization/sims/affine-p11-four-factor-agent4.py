from itertools import product, permutations, combinations
from math import prod
p=11
I=(1,0,0,1)
def mm(a,b):return tuple((a[2*i]*b[j]+a[2*i+1]*b[2+j])%p for i in range(2) for j in range(2))
def iv(a):return (a[3],-a[1]%p,-a[2]%p,a[0])
def mv(a,v):return ((a[0]*v[0]+a[1]*v[1])%p,(a[2]*v[0]+a[3]*v[1])%p)
Q={I};todo=[I]
while todo:
 h=todo.pop()
 for k in ((0,1,10,0),(1,3,3,10)):
  t=mm(h,k)
  if t not in Q:Q.add(t);todo.append(t)
assert len(Q)==8
H=[I]+sorted(h for h in product(range(p),repeat=4) if h!=I and (h[0]*h[3]-h[1]*h[2])%p==1 and {mm(mm(h,q),iv(h)) for q in Q}==Q)
assert len(H)==24
mt=[[H.index(mm(a,b)) for b in H] for a in H]
iH=[H.index(iv(a)) for a in H]
E=((0,0),I);G={(v,h) for v in product(range(p),repeat=2) for h in H}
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
def coarsen(w,k):
 for cuts in combinations(range(1,len(w)),k-1):yield tuple(prod(w[a:b]) for a,b in zip((0,)+cuts,cuts+(len(w),)))
F0=[[0,1],[1],[10],[],[],[1],[10],[1],[0,1],[],[0,1],[],[0,1],[0,10],[],[0,10],[],[0,10],[10],[1],[10],[],[0,10],[]]
U=(3,4,5,7)
C0=[((0,0),h) for h in (I,U,mm(U,U))]+[((8,5),h) for h in Q]
A0=vline((0,1))
B0=[((t,0),h) for h,ts in zip(H,F0) for t in ts]
check([A0,B0,C0])
cases=[[(1,3,7,4,18),(1,22,3,4,5)],[(7,1,3,4,18)],[(1,3,7,4,18)],[(1,3,7,4,18)]]
good=set();witness={}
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
     if w not in good:check(fs);good.add(w);good.add(w[::-1]);witness[w]=fs
     break
assert len(good)==54
allprime=set(permutations((2,2,2,3,p,p)))
# New witnesses. Matrix indices refer to identity-first lexicographic H.
def F(S):return [(tuple(v),H[h]) for v,h in S]
new=[
 [A0,F([((1,0),5),((10,0),20)]),F([((4,4),20),((8,8),10),((8,8),22)]),F([((0,0),0),((0,0),6),((0,0),11),((0,0),20)]),C0],
 [A0,F([((0,0),0),((6,0),5),((6,0),17)]),F([((5,3),8),((3,0),6),((3,9),2),((5,1),0),((4,4),6),((5,1),15),((3,9),15),((5,3),1)]),C0],
]
for fs in new:
 check(fs);w=tuple(map(len,fs));good|={w,w[::-1]};print('NEW',w,'PASS',len(G))
for k in (3,4,5,6):
 allw={v for w in allprime for v in coarsen(w,k)};known={v for w in good if len(w)>=k for v in coarsen(w,k)}
 if k==3:known.add((p,24,p))
 assert len(known)=={3:111,4:220,5:179,6:54}[k]
 print(p,k,len(known),'/',len(allw),'unresolved',sorted(allw-known))
print('PASS: all four-factor words, 179 five-factor words')
