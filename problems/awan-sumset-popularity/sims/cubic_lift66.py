"""Direct degree-three exclusion via a squarefree split binary leading form.
Acceptance is deterministic exact arithmetic; search only chooses witnesses.
"""
from itertools import combinations
from math import comb
from random import Random
from separated_critical66 import trim, add, scale, mul, power, self_test as separated_tests


def mod(a,p):return trim([x%p for x in a])
def sub(a,b,p):return mod(add(a,scale(b,-1)),p)


def divmodp(a,b,p):
    a=mod(a,p);b=mod(b,p);assert b
    q=[0]*max(0,len(a)-len(b)+1);inv=pow(b[-1],-1,p)
    while len(a)>=len(b):
        k=len(a)-len(b);v=a[-1]*inv%p;q[k]=v
        for i,x in enumerate(b):a[k+i]=(a[k+i]-v*x)%p
        a=trim(a)
    return trim(q),a


def inverse(a,b,p):
    r,s=mod(a,p),mod(b,p);u,v=[1],[]
    while s:
        q,t=divmodp(r,s,p);r,s=s,t;u,v=v,sub(u,mul(q,v,p),p)
    assert len(r)==1
    return divmodp(scale(u,pow(r[0],-1,p)),b,p)[1]


def prodlinear(roots,p):
    a=[1]
    for r in roots:a=mul(a,[-r%p,1],p)
    return a


def evalp(a,t,p):
    x=0
    for v in reversed(a):x=(x*t+v)%p
    return x


def lift_partition(H,A0,B0,p):
    """H[d] is homogeneous component of degree d, evaluated at (X,1).
    Return normalized factor lists if the specified top partition lifts.
    """
    n=len(H)-1;m=len(A0)-1;l=len(B0)-1;assert m+l==n and m==3
    A=[A0];B=[B0];inv=inverse(B0,A0,p)
    for k in range(1,n+1):
        r=H[n-k]
        for i in range(1,k):r=sub(r,mul(A[i],B[k-i],p),p)
        a=divmodp(mul(r,inv,p),A0,p)[1]
        if a and len(a)-1>m-k:return None
        b,rem=divmodp(sub(r,mul(a,B0,p),p),A0,p)
        assert not rem
        if b and len(b)-1>l-k:return None
        A.append(a);B.append(b)
    return A,B


def no_cubic(H,p):
    """True only if no geometric cubic divisor; None if top not split/squarefree."""
    n=len(H)-1;f=mod(H[n],p)
    if n<5 or len(f)!=n+1:return None
    roots=tuple(r for r in range(p) if not evalp(f,r,p))
    if len(roots)!=n:return None
    for I in combinations(roots,3):
        A=prodlinear(I,p);B=mod(scale(prodlinear([r for r in roots if r not in I],p),f[-1]),p)
        if lift_partition(H,A,B,p) is not None:return False
    return True


def section_components(fs,w,u,z,n,p):
    # fs: dictionary linear coefficient tuple -> signed multiplicity.
    vals=[(sum(a*b for a,b in zip(v,w))%p,sum(a*b for a,b in zip(v,u))%p,
           sum(a*b for a,b in zip(v,z))%p,c) for v,c in fs.items()]
    H=[]
    for d in range(n+1):
        H.append(mod([comb(n,d)*comb(d,j)*sum(c*pow(a,j,p)*pow(b,d-j,p)*pow(t,n-d,p)
                        for a,b,t,c in vals) for j in range(d+1)],p))
    return H


def certificate(fs,n,tries=80):
    """Search exact modular witnesses; None is never accepted."""
    d=len(next(iter(fs)));rng=Random(661215+n)
    for p in (7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97):
        if p<=n:continue
        for _ in range(tries):
            w=[rng.randrange(p) for _ in range(d)];u=[rng.randrange(p) for _ in range(d)]
            vals=[(sum(a*b for a,b in zip(v,w))%p,sum(a*b for a,b in zip(v,u))%p,c) for v,c in fs.items()]
            top=mod([comb(n,j)*sum(c*pow(a,j,p)*pow(b,n-j,p) for a,b,c in vals) for j in range(n+1)],p)
            if len(top)!=n+1 or sum(evalp(top,t,p)==0 for t in range(p))!=n:continue
            for _ in range(4):
                z=[rng.randrange(p) for _ in range(d)]
                H=section_components(fs,w,u,z,n,p)
                assert H[n]==top
                if no_cubic(H,p):return p,tuple(w),tuple(u),tuple(z)
    return None


def product_components(A,B,p):
    n=len(A)+len(B)-2;H=[[] for _ in range(n+1)]
    for i,a in enumerate(A):
        for j,b in enumerate(B):H[i+j]=mod(add(H[i+j],mul(a,b,p)),p)
    return H


def self_test():
    separated_tests();rng=Random(66)
    for n in range(5,11):
        p=17;roots=tuple(range(n));A=prodlinear(roots[:3],p);B=prodlinear(roots[3:],p)
        for _ in range(5):
            a=[mod([rng.randrange(p) for _ in range(i+1)],p) for i in range(3)]+[A]
            b=[mod([rng.randrange(p) for _ in range(i+1)],p) for i in range(n-3)]+[B]
            H=product_components(a,b,p)
            assert no_cubic(H,p) is False
        # All lower positive degree components zero, constant one:
        # for each partition the unique first n-1 steps are zero, so the
        # constant cannot be matched. This works over the algebraic closure.
        H=[[1]]+[[] for _ in range(n-1)]+[prodlinear(roots,p)]
        assert no_cubic(H,p) is True
    # Non-Morse, reducible leading quartic/linear split with no cubic is
    # not promised: this routine returns None whenever infinity is nonsplit.
    assert no_cubic([[] for _ in range(6)]+[[1,0,0,0,0,0,1]],7) is None
    print('squarefree binary cubic-lifting tests passed')

if __name__=='__main__':self_test()
