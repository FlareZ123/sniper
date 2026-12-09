"""Finite affine packing certificate; no numerical SAT/MILP dependency.
All affine forms are integer pairs (k,r) representing k*q+r.
"""
from dataclasses import dataclass

@dataclass(frozen=True, order=True)
class A:
    k: int = 0
    r: int = 0
    def __add__(self, x):
        if isinstance(x, int): x = A(0, x)
        return A(self.k+x.k, self.r+x.r)
    __radd__ = __add__
    def __neg__(self): return A(-self.k, -self.r)
    def __sub__(self, x): return self + (-x)
    def __rsub__(self, x): return -self + x
    def __mul__(self, n): return A(n*self.k, n*self.r)
    __rmul__ = __mul__
    def value(self, q): return self.k*q+self.r
    def canonical(self): return max(self, -self)

def frames(a,b,c,d):
    return [(2*a,2*b,2*c,2*d),(-a-b+c-d,a-b+c+d,-a-b-c+d,a-b-c-d),(-a+b-c+d,-a-b-c-d,a+b-c-d,-a+b+c-d)]

q = A(1,0)
f = frames(6*q,10*q,6*q+4,10*q+1)+frames(3*q,5*q,3*q+2,5*q+9)
cs = [[6*q+2*i+1 for i in range(2)]+[10*q+2*i+1 for i in range(9)], [A()],
      [-(2*i+1)*q-7 for i in range(2)]+[-(2*i+1)*q-11 for i in range(8)]+[A()],
      [-20*q-1]+[-12*q-2*i-1 for i in range(4)], [A()],
      [(2*i+1)*q-3 for i in range(4)]+[(2*i+1)*q+5 for i in range(16)]+[A()]]
S = {((C if i<2 else -C)+s*a).canonical() for ff,cc in zip(f,cs) for C in cc for i,a in enumerate(ff) for s in (-1,1)}
assert len(S)==200
rows = '''1: -16,-4,0
5: -8,-4,0,2
9: -16,-10,-8,-4,0,2,10
13: -14,-12,-10,-8,-4,0,2,4,10
17: -24,-12,-10,-8,0,2,4,6,10
21: -16,-14,-12,-10,-4,0,2,4,6,10,14
25: -12,-8,-4,0,2,4,6,8,10,14,18,20
29: -4,0,2,4,6,8,10,14,18,20,28
33: -18,-16,-6,-4,-2,0,2,4,6,8,10,14,18,20,22,26,28,32
37: -10,-6,-2,0,2,4,6,8,10,12,14,18,20,22,24,26,28,30,32
41: -16,-12,-4,-2,0,2,4,6,8,10,12,14,18,20,22,26,30
45: -16,-6,-4,-2,0,2,4,6,8,10,12,14,18,20,22,24,26,28,30,32,34,36
49: -12,-10,-8,-6,-4,-2,0,2,4,6,8,10,12,14,16,18,20,22,24,26
53: -12,-10,-8,-6,-4,-2,0,2,4,6,8,10,12,14,16,18,20,22,24,26,28
57: -14,-12,-10,-8,-6,-4,-2,0,2,4,6,8,10,12,14,16,18,20,22,24,26,30,36
61: -12,-10,-6,-4,-2,0,2,4,6,8,10,12,14,16,18,20,22,24,26,28,30,32,36
65: -10,-6,-4,-2,0,2,4,6,8,10,12,14,16,18,20,22,24,26,28,30,32,34,38
69: -4,-2,0,2,4,6,8,10,12,14,16,18,20,22,24,26,28,30,32,34,36,38,40,42,44
73: -8,-2,0,2,4,6,8,10,12,14,16,18,20,22,24,26,28,30,32,34,36,38,40,48
77: -10,-8,-6,-4,-2,0,2,4,6,8,10,12,14,16,18,20,22,24,26,28,30,32,34,36,38,40,42,44,46,48'''
H = sorted(A(int(k),int(r)) for line in rows.splitlines() for k,rs in [line.split(':')] for r in rs.split(','))
assert len(H)==len(set(H))==331
M = 80*q-1
Q = 39

def positive(x): return x.k>=0 and x.value(Q)>0

def no_root(x):
    if x.k==0: return x.r!=0
    if x.r%x.k: return True
    root=-x.r//x.k
    return root<Q or root%4!=3

# Every mandatory affine hole is a distinct positive odd nonseed label
# throughout q>=39, q=3 mod 4, within the full interval at h=5q/3.
for j,x in enumerate(H):
    assert (x.k+x.r)%2==1 and positive(x) and positive(M-x+1)
    assert all(no_root(x-s*y) for y in S for s in (-1,1))
    assert all(no_root(x-y) for y in H[:j])

# Relaxed candidates: retain every potentially legal pair, allowing accidental
# nonidentical affine forms to collide numerically and ignoring center parity.
# Only identity collisions, identity repeats, and uniformly outside slots delete.
P = set()
for x in H:
    for t,ff in enumerate(f):
        for C in {(x+s*a).canonical() for a in ff for s in (-1,1)}:
            if C==A(): continue
            T=frozenset((C+s*a).canonical() for a in ff for s in (-1,1))
            if len(T)==8 and not (T&S) and not any(positive(y-M) for y in T):
                P.add((t,C,T))
P=sorted(P,key=lambda z:z[:2])
assert len(P)==1720
by={}
for i,(_,_,T) in enumerate(P):
    for x in T: by[x]=by.get(x,0)|(1<<i)
assert len(by)==1054
# A physical pair may cover several mandatory holes. Any such coincidence
# must be a formal identity, so one affine representation covers them all.
for x in H:
    for y in by:
        for sign in (-1,1):
            z=x-sign*y
            if z!=A(): assert no_root(z)
I=[by[x] for x in H]
J={x:j for j,x in enumerate(H)}
C=[0]*len(P)
hits=[0]*len(P)
for i,(_,_,T) in enumerate(P):
    for x in T:
        C[i]|=by[x]
        if x in J: hits[i]|=1<<J[x]

nodes=0
deep=0

def dfs(active,uncovered,d=0):
    global nodes,deep
    nodes+=1
    deep=max(deep,d)
    if not uncovered: return True
    u=uncovered
    bestn=len(P)+1
    best=0
    while u:
        b=u&-u; u^=b; j=b.bit_length()-1
        a=active&I[j]; n=a.bit_count()
        if not n: return False
        if n<bestn:
            bestn=n; best=a
            if n==1: break
    while best:
        b=best&-best; best^=b; i=b.bit_length()-1
        if dfs(active&~C[i],uncovered&~hits[i],d+1): return True
    return False

assert not dfs((1<<len(P))-1,(1<<len(H))-1)
assert (nodes,deep)==(475156,51)
print('PASS: 331 holes, 1720 placements, 1054 affine label classes,',nodes,'nodes, max depth',deep)
