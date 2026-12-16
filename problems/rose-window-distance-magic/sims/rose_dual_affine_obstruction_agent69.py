"""All-q affine obstruction to arbitrary extension of the fixed Agent50 seed.
Every collision rejection is an identity of affine integer forms; no q scan.
"""
from dataclasses import dataclass

@dataclass(frozen=True, order=True)
class A:
    k: int = 0
    r: int = 0
    def __add__(self, b):
        if isinstance(b, int):
            b = A(0, b)
        return A(self.k+b.k, self.r+b.r)
    __radd__ = __add__
    def __neg__(self):
        return A(-self.k, -self.r)
    def __sub__(self, b):
        return self + (-b)
    def __rsub__(self, b):
        return -self + b
    def __mul__(self, i):
        return A(self.k*i, self.r*i)
    __rmul__ = __mul__
    def value(self, q):
        return self.k*q+self.r
    def canonical(self):
        return self if (self.k, self.r) >= (0, 0) else -self

def frames(a,b,c,d):
    return [(2*a,2*b,2*c,2*d),
            (-a-b+c-d,a-b+c+d,-a-b-c+d,a-b-c-d),
            (-a+b-c+d,-a-b-c-d,a+b-c-d,-a+b+c-d)]

q = A(1,0)
f = frames(6*q,10*q,6*q+4,10*q+1)+frames(3*q,5*q,3*q+2,5*q+9)
cs = [[6*q+2*i+1 for i in range(2)]+[10*q+2*i+1 for i in range(9)],
      [A()], [-(2*i+1)*q-7 for i in range(2)]+[-(2*i+1)*q-11 for i in range(8)]+[A()],
      [-20*q-1]+[-12*q-2*i-1 for i in range(4)],
      [A()], [(2*i+1)*q-3 for i in range(4)]+[(2*i+1)*q+5 for i in range(16)]+[A()]]
labels = [(C if i<2 else -C)+s*a for ff,cc in zip(f,cs)
          for C in cc for i,a in enumerate(ff) for s in (-1,1)]
assert len(labels)==len(set(labels))==400 and set(labels)=={-x for x in labels}
S = {x.canonical() for x in labels}
assert len(S)==200 and A(47,16) in S
# Prove holes never equal a signed seed label on the entire q>=35 ray.
def no_zero_on_ray(z):
    v=z.value(35)
    return (v>0 and z.k>=0) or (v<0 and z.k<=0)
def candidates(x):
    assert all(no_zero_on_ray(x-z) for z in labels)
    survivors = {}
    rejected = 0
    for t,ff in enumerate(f):
        centers = {(x+s*a).canonical() for a in ff for s in (-1,1)}
        assert len(centers)==8
        for C in centers:
            P={(C+s*a).canonical() for a in ff for s in (-1,1)}
            assert len(P)==8
            if P&S:
                rejected+=1
                continue
            survivors[(t,C)]=P
    return survivors,rejected

X,Y=10*q+3,14*q+3
a,na=candidates(X); b,nb=candidates(Y)
assert set(a)=={(2,A(42,8)),(3,A(20,21))}
assert set(b)=={(1,A(34,0)),(2,A(46,8)),(3,A(24,21))}
assert na==46 and nb==45
bounds={(2,A(42,8)):A(74,13),(3,A(20,21)):A(30,39),
        (1,A(34,0)):A(54,5),(2,A(46,8)):A(78,13),(3,A(24,21)):A(34,39)}
for key,P in (a|b).items():
    assert bounds[key] in P
    if key[0]!=3:
        z=bounds[key]-A(54,5)
        assert z.k>=0 and z.value(35)>=0
assert {A(14,21),A(30,21)} <= a[(3,A(20,21))] & b[(3,A(24,21))]
# A positive hole forces the negative-center orientation, not merely |C|.
def signed_tile(t,C):
    return {(C if i<2 else -C)+s*a for i,a in enumerate(f[t]) for s in (-1,1)}
CX,CY=A(20,21),A(24,21)
assert X in signed_tile(3,-CX) and Y in signed_tile(3,-CY)
assert all(no_zero_on_ray(X-z) for z in signed_tile(3,CX))
assert all(no_zero_on_ray(Y-z) for z in signed_tile(3,CY))
assert {A(-14,-21),A(-30,-21)} <= signed_tile(3,-CX) & signed_tile(3,-CY)
print("PASS: 96 affine center cases, 91 seed collisions, forced signed V0 overlap on q>=35")

# Agent63's exact weights, now tested against ALL individual signed tiles.
from rose_dual_pair_obstruction_agent63 import WEIGHTS35, WEIGHTS39, seed

def tiles_through(f,S,z):
    for t,ff in enumerate(f):
        centers={(z-s*a) if i<2 else -(z-s*a)
                 for i,a in enumerate(ff) for s in (-1,1)}
        for C in centers:
            if (C+ff[0])%2 != 1:
                continue
            T=frozenset((C if i<2 else -C)+s*a
                        for i,a in enumerate(ff) for s in (-1,1))
            if len(T)!=8 or any(abs(x) in S for x in T):
                continue
            assert z in T
            yield t,C,T

def check_signed(q,w,expected):
    f,S=seed(q)
    assert all(x>0 and x%2==1 and x<=max(S) and x not in S for x in w)
    assert sum(w.values())<0
    candidates={p for x in w for z in (x,-x) for p in tiles_through(f,S,z)}
    scores=[sum(w.get(abs(x),0) for x in T) for _,_,T in candidates]
    repeated=sum(len(set(map(abs,T)))<8 for _,_,T in candidates)
    result=(len(candidates),min(scores),repeated)
    assert result==expected and min(scores)>=0
    print(q, "signed tiles, min weight, repeated magnitude:", result)

check_signed(35,WEIGHTS35,(1684,1,0))
check_signed(39,WEIGHTS39,(68,0,0))
print("PASS: arbitrary signed extensions excluded at every length for q=35,39")
