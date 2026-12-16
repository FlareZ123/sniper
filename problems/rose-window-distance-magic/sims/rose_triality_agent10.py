"""Exact residue and triality checks for Agent10's analytic results."""
from itertools import product
from math import gcd
from functools import reduce

P=(9,0,13,8,9,8,13,0)
M=(5,8,1,8,5,0,1,0)

def frames(v):
    a,b,c,d=v
    w=(-a-b+c-d,a-b+c+d,-a-b-c+d,a-b-c-d)
    z=(-a+b-c+d,-a-b-c-d,a+b-c-d,-a+b+c-d)
    assert all(x%2==0 for x in w+z)
    return v,tuple(x//2 for x in w),tuple(x//2 for x in z)

def tile(v,C):
    return tuple((C if i<2 else -C)+s*x for i,x in enumerate(v) for s in (-1,1))

def formal(v,C,rev):
    l,r=(M,P) if rev else (P,M)
    return sum((l if i<2 else r)[((C+s*x-1)//2)%8] for i,x in enumerate(v) for s in (-1,1))%16

def main():
    cases=0
    for p in (0,1):
        for v in product(range(p,16,2),repeat=4):
            if p==0 and (((v[0]-v[1])%4==0)==((v[2]-v[3])%4==0)):
                continue
            assert len({formal(v,C,rev) for C in range(1-p,16,2) for rev in (0,1)})==1
            cases+=1
    assert cases==6144
    for x in range(8):
        m=-(2*x+1)
        assert (M[(-x-1)%8]-P[x]-m*m+m-5)%16==0
        assert (P[(-x-1)%8]-M[x]-m*m+m-9)%16==0
    count=0
    for v in product(range(-6,7,2),repeat=4):
        ff=frames(v)
        q=sum(x*x for x in v)
        rr=[sum(x**4 for x in w) for w in ff]
        assert all(sum(x*x for x in w)==q for w in ff)
        assert 2*sum(rr)==3*q*q
        assert rr[2]-rr[1]==12*v[0]*v[1]*v[2]*v[3]
        count+=1
    v=(-6,-22,-18,-8)
    w=(-8,-20,-32,34)
    # From the six linked types, not merely the even pair.
    ff=frames(v)+frames(w)
    assert all(len(set(map(abs,a)))==4 and all(a) for a in ff)
    assert reduce(gcd,[abs(x) for a in ff for x in a])==1
    assert max(abs(x) for a in ff for x in a)==47
    S=tile(v,13)+tile(w,1)
    assert len(set(S))==16
    assert set(S)=={s*m for m in (5,7,9,19,21,31,33,35) for s in (-1,1)}
    print("PASS",cases,"weight tuples;",count,"exact triality vectors; local primitive D=47 pair")
if __name__=="__main__":
    main()
