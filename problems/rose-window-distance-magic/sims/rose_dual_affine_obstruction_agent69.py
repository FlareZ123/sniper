"""All-q affine obstruction to the fixed Agent50 paired completion.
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
# Prove holes never equal a signed seed label on the entire q>=43 ray.
def no_zero_on_ray(z):
    v=z.value(43)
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
        assert z.k>=0 and z.value(43)>=0
assert {A(14,21),A(30,21)} <= a[(3,A(20,21))] & b[(3,A(24,21))]
print("PASS: 96 affine center cases, 91 seed collisions, five survivors; forced V0 overlap on the whole ray")
