"""Exact replay of uniform 4x4 grid + one central direction (A97).
Only the Python standard library is needed. Coordinates on V omit y_4.
All coefficients below are for 30*(q0+(9/16)*l_w^4)*A0.
"""
from fractions import Fraction as Q
from itertools import combinations, permutations, product
from math import prod

RAYS = (
    ((3,3,1,1), (3,3,1,1), Q(9,32)),
    ((-3,-1,1,3), (-3,0,0,3), Q(1,30)),
    ((-3,0,0,3), (-2,-1,1,2), Q(3,160)),
    ((-3,0,0,3), (-2,0,0,2), Q(259,1950)),
    ((2,0,0,0), (1,1,0,0), Q(48)),
    ((-1,0,0,1), (-1,0,0,1), Q(10611,800)),
)
T=Q(9,16)
NODES=[tuple(int(i==k) for k in range(4))+tuple(int(j==k) for k in range(4))
       for i in range(4) for j in range(4)]
W=(1,)*8

def e(x,k): return sum(prod(z) for z in combinations(x,k))
def orbit(x,y):
    px=set(permutations(x));py=set(permutations(y))
    return {a+b for a,b in product(px,py)}|{b+a for a,b in product(px,py)}
def compositions(n,d):
    if d==1:
        yield (n,);return
    for k in range(n+1):
        for r in compositions(n-k,d-1):yield (k,)+r

def monomial(z,a):return prod(v**k for v,k in zip(z,a))
def second(z,v,a):
    ans=0
    for i,ai in enumerate(a):
        if ai==0:continue
        for j,aj in enumerate(a):
            b=aj-(i==j)
            if b<=0:continue
            exp=list(a);exp[i]-=1;exp[j]-=1
            ans+=ai*b*v[i]*v[j]*monomial(z,exp)
    return ans

def invariants(z):
    x,y=z[:4],z[4:];S=sum(x);a,b=e(x,2),e(y,2);c=e(x,3);d,f=e(x,4),e(y,4)
    assert S==sum(y) and c==e(y,3)
    return (c*c,a*f+b*d,a*d+b*f,a*a*b+b*b*a,a**3+b**3,
            S*(a+b)*c,S*S*(d+f),S*S*a*b,S*S*(a*a+b*b),S**3*c,S**4*(a+b),S**6)

def check():
    pairs=[tuple(a+s*b for a,b in zip(v,u)) for v,u in combinations(NODES,2) for s in (-1,1)]
    orbit_data=[]
    for x,y,c in RAYS:
        assert c>0
        o=orbit(x,y)
        assert all(sum(z[:4])==sum(z[4:]) and e(z[:4],3)==e(z[4:],3) for z in o)
        orbit_data.append((o,c))
    b0=[sum(invariants(z)[k] for z in pairs) for k in range(12)]
    # Exact second-derivative weights on -3,...,3 for degree-six polynomials.
    h2=[Q(1,90),Q(-3,20),Q(3,2),Q(-49,18),Q(3,2),Q(-3,20),Q(1,90)]
    vals=[invariants(tuple(a+h*b for a,b in zip(W,NODES[0]))) for h in range(-3,4)]
    b1=[16*sum(c*vv[k] for c,vv in zip(h2,vals)) for k in range(12)]
    assert b0==[0,0,0,0,0,0,0,288,768,0,3072,7680]
    assert b1==[288,192,192,10368,10368,4224,576,14976,29952,6144,86016,122880]
    for k in range(12):
        assert sum(c*invariants(next(iter(o)))[k] for o,c in orbit_data)==b0[k]+T*b1[k],k
    for a in compositions(6,7):
        lhs=sum(monomial(z,a) for z in pairs)+T*sum(second(W,v,a) for v in NODES)
        rhs=sum(c*Q(sum(monomial(z,a) for z in o),len(o)) for o,c in orbit_data)
        assert lhs==rhs,(a,lhs,rhs)
    gc=(12544,0,0,0,0,-2688,0,288,144,672,-72,9)
    assert sum(a*b for a,b in zip(gc,b0))==41472
    assert sum(a*b for a,b in zip(gc,b1))==-73728
    assert Q(41472,73728)==T
    print('PASS: 12 invariant moments, 924 full rational coefficients,',sum(len(o) for o,c in orbit_data),'orbit directions, exact sharp fixed-A0 bound')

if __name__=='__main__':check()
