"""Exact all-stride signed-slot obstruction for Agent50's fixed seed.
Only integer arithmetic and exhaustive packing; no optimizer or stride scan.
Run without Python -O, which disables the certificate assertions.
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
def tile(F,C):
    return tuple(sorted((C if i<2 else -C)+s*a for i,a in enumerate(F) for s in (-1,1)))
S = {z for F,cc in zip(f,cs) for C in cc for z in tile(F,C)}
assert len(S)==400 and S=={-x for x in S}

# Positive half of the 428 signed mandatory holes; signs are added below.
rows = '''2: -19,9,11,13,15,19
6: -17,-15,-13,-11,-9,-5,9,13,15,17,19
10: -19,3,5,9,13,15
14: -19,-15,-11,-9,-7,-5,3,5,7,9,11,13,15,17,19
18: -17,-15,-13,-11,-9,-7,-5,-3,-1,13,15,19,23
22: -13,-11,-9,-7,-5,-3,-1
26: -11,-9,-7,-5,-3,-1,7,9,11,13,15,17,19
30: -5,-3,-1
34: -3,-1,1,3,5,7,9,11,15,19
38: -7,1,3,5,7,9,11,13,15,17
42: -7,-5,-3,1,3,7,9,11,13,15
46: 1,5,7,9,11,19
50: -3,1,3,5,7,9,11,13,15,19
54: 1,9,11,13,15,17,19
58: 1,5,9,11,13,15,17
62: -3,5,9,11,13,15,17,19,21,23,27
66: 1,5,7,9,11,13,15,19,21,23,29,37
70: -3,1,3,5,9,11,13,15,17,19,21,23,25,27,31,33,39
74: -9,-1,1,3,5,9,13,15,17,19,21,23,25,27,31,33,35,37
78: -9,-5,-3,-1,1,3,5,9,11,13,15,17,19,21,23,25,27,29,31,33,35,39'''
Hp={A(int(k),int(r)) for line in rows.splitlines() for k,rs in [line.split(':')] for r in rs.split(',')}
H=sorted(Hp|{-x for x in Hp})
assert len(Hp)==214 and len(H)==428
Q=39
M=80*q-1

def positive(x): return x.k>=0 and x.value(Q)>0

def no_root(x):
    if x.k==0: return x.r!=0
    if x.r%x.k: return True
    root=-x.r//x.k
    return root<Q or root%4!=3

# Required signed labels remain distinct and unoccupied at every admissible q.
for j,x in enumerate(H):
    a=x.canonical()
    assert (x.k+x.r)%2==1 and positive(a) and positive(M-a+1)
    assert all(no_root(x-z) for z in S)
    assert all(no_root(x-y) for y in H[:j])

# All signed placements through any required label. Only necessary legality
# tests are imposed. Distinct signed slots may have the same absolute value.
P=set()
for z in H:
    for t,F in enumerate(f):
        for C in {(z-s*a) if i<2 else -(z-s*a) for i,a in enumerate(F) for s in (-1,1)}:
            if (C.k+C.r+F[0].k+F[0].r)%2!=1: continue
            T=tile(F,C)
            if len(set(T))!=8 or set(T)&S: continue
            if any(positive(x.canonical()-M) for x in T): continue
            assert z in T
            P.add((t,C,T))
P=sorted(P)
assert len(P)==2426
by={}
for i,(_,_,T) in enumerate(P):
    for x in T: by[x]=by.get(x,0)|(1<<i)
assert len(by)==1604
# A formal tile generated through one hole contains every other hole it
# covers numerically. Accidental equality at a later stride cannot hide one.
for x in H:
    for y in by:
        if x!=y: assert no_root(x-y)

I=[by[x] for x in H]
J={x:j for j,x in enumerate(H)}
conflicts=[0]*len(P)
hits=[0]*len(P)
for i,(_,_,T) in enumerate(P):
    for x in T:
        conflicts[i]|=by[x]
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
        b=u&-u;u^=b;j=b.bit_length()-1
        a=active&I[j];n=a.bit_count()
        if not n:return False
        if n<bestn:bestn=n;best=a
    while best:
        b=best&-best;best^=b;i=b.bit_length()-1
        if dfs(active&~conflicts[i],uncovered&~hits[i],d+1):return True
    return False

assert not dfs((1<<len(P))-1,(1<<len(H))-1)
assert (nodes,deep)==(261306,52),(nodes,deep)
print('PASS: 428 signed holes, 2426 signed placements, 1604 affine signed labels,',nodes,'nodes, max depth',deep)
