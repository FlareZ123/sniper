"""Exact certificate for the 66 minimal bad orthants, no cutoff on witnesses."""
from itertools import combinations
N = 10
edges = [(0,3)] + [(i,i+1) for i in range(1,9)]
a = (2,)*9 + (1,)
F = (3,2,4,6,5,4,3,2,1,0)
Z = (0,)*N
adj = [{j for j in range(N) if (i,j) in edges or (j,i) in edges} for i in range(N)]
M = [[-a[i] if i==j else int(j in adj[i]) for j in range(N)] for i in range(N)]
def e(i): return tuple(int(i==j) for j in range(N))
def add(x,y): return tuple(p+q for p,q in zip(x,y))
def scale(k,x): return tuple(k*p for p in x)
def le(x,y): return all(p<=q for p,q in zip(x,y))
def mat(d): return tuple(sum(M[i][j]*d[j] for j in range(N)) for i in range(N))
def charge(d): return tuple(max(0,-v) for v in mat(d))
def path(i,j,prev=-1):
    if i==j:return [i]
    for k in adj[i]-{prev}:
        t=path(k,j,i)
        if t:return [i]+t
    return None
def comps(ws,t):
    if not ws:
        if t==0:yield ()
    else:
        for c in range(t//ws[0]+1):
            for tail in comps(ws[1:],t-c*ws[0]):yield (c,)+tail

# Normalized solution of affine E8 equations, last multiplicity zero.
def base(s,r):
    z=[v-int(j==r) for j,v in enumerate(s)]
    h=z[8]; g=z[7]+2*h; f=z[6]+2*g-h
    ee=z[5]+2*f-g; d=z[4]+2*ee-f
    b0, rem0=divmod(d-z[0],2); b1,rem1=divmod(d-2*z[1]-z[2],3)
    if rem0 or rem1:return None
    u=(b0,b1,z[1]+2*b1,d,ee,f,g,h,0,0)
    if add(e(r),mat(u))[:9]!=s:return None
    return u

B1=(1,0,1,2,2,2,2,2,2,2)
B=[(1,1,2,3,3,3,3,3,3,3),B1,(2,1,2,4,4,4,4,4,4,4),
   (3,2,4,6,6,6,6,6,6,6),(3,2,4,6,5,5,5,5,5,5),
   (3,2,4,6,5,4,4,4,4,4),(3,2,4,6,5,4,3,3,3,3),
   (3,2,4,6,5,4,3,2,2,2),(3,2,4,6,5,4,3,2,1,1),F]
assert all(mat(v)==e(i) for i,v in enumerate(B))
assert all(le(B1,v) or le(F,v) for v in B)
P={(scale(a[i],e(i)),e(i)) for i in range(N)}
for i,j in combinations(range(N),2):
    d=tuple(int(k in path(i,j)) for k in range(N))
    P.add((charge(d),d))
assert len(P)==55
P.update([(Z,B1),(Z,F)])
count=0
for r in range(9):
    for s in comps(F[:9],F[r]):
        count+=1
        u=base(s,r)
        if u is None:continue
        t=max([0]+[(-u[i]+F[i]-1)//F[i] for i in range(9)])
        d=add(u,scale(t,F))
        if d==Z:d=F
        assert min(d)>=0 and le(charge(d),e(r))
        P.add((charge(d),d))
P={p for p in P if not any(q!=p and le(q[0],p[0]) and le(q[1],p[1]) for q in P)}
assert len(P)==66
assert all(d!=Z and charge(d)==x for x,d in P)
assert not any(p!=q and le(p[0],q[0]) and le(p[1],q[1]) for p in P for q in P)
print('weighted compositions:',count,'minimal orthants:',len(P))
for x,d in sorted(P):
    if sum(x)==1 and d[9]==0:print(x.index(1),d)
