"""Exact checks for weighted overlap, corner geometry, assignment factors."""
from itertools import product, permutations, combinations
from fractions import Fraction as F
from math import comb, factorial, isqrt

def overlap_states():
    ncases = 0
    for k in range(1,9):
        for p in product(range(4), repeat=k):
            rows=[i for i in range(k) if p[i]&1]
            cols=[i for i in range(k) if p[i]&2]
            r,c,s=(p.count(i) for i in (1,2,3))
            z=sum(i<j for i in rows for j in cols)
            assert z <= r*c+s*(r+c)+s*(s-1)//2
            for h in range(1,k+1):
                coarse=sum(i//h <= j//h for i in rows for j in cols)
                assert coarse-z <= h*(r+c+s)
            ncases+=1
    return ncases

def weighted_root():
    ncases=0
    for A in range(1,16):
        for J in range(1,A+1):
            B=max(2*J-A,0)
            K=2*J+isqrt(4*J*J-2*B*B)
            for s in range(K+1):
                for r in range(K-s+1):
                    for c in range(K-s-r+1):
                        assert 2*(A*(r+c)+2*J*s) >= 2*r*c+2*s*(r+c)+s*s
                        ncases+=1
    return ncases

def corners():
    ncases=0
    for k in range(1,80):
        for x in range(k//2+1):
            l=k-x; m=k-2*x
            z=sum(i<j for i in range(l) for j in range(x,k))
            assert z==l*l-m*(m+1)//2
            assert 2*z==k*k-2*x*x-m
            for r in range(1,min(9,m)+1):
                hs=[m//r+int(i<m%r) for i in range(r)]
                b=[x]+hs+[x]
                z=sum(b[i]*b[j] for i in range(len(b)) for j in range(i+1,len(b)))
                assert 2*z==k*k-2*x*x-sum(h*h for h in hs)
                ncases+=1
    return ncases

def assignment_factor():
    ncases=0
    for h in range(1,8):
        for s in range(h+1):
            counts=[0]*(s+1)
            for pi in permutations(range(h)):
                counts[sum(pi[i]==i for i in range(s))]+=1
            for p in (F(1,2),F(1,5),F(1,20)):
                direct=sum(F(c,factorial(h))*p**(-j) for j,c in enumerate(counts))
                exact=sum(F(comb(s,j)*factorial(h-j),factorial(h))*(1/p-1)**j for j in range(s+1))
                assert direct==exact
                assert exact <= (1+3/(p*h))**s
                ncases+=1
    return ncases

def second_moment():
    ncases=0
    for k,M in ((2,2),(3,2),(2,3)):
        configs=list(product(range(M),repeat=2*k))
        for p0,p1 in ((F(1,2),F(1,2)),(F(3,4),F(1,8))):
            one=p0**(k*(k-1)//2)*p1**k
            def cells(x):
                return ({(i*M+x[i],j*M+x[k+j]) for i in range(k) for j in range(i+1,k)},
                        {(i*M+x[i],i*M+x[k+i]) for i in range(k)})
            cc=[cells(x) for x in configs]
            tot=0
            for a,x in enumerate(configs):
                for b,y in enumerate(configs):
                    rz=[x[i]==y[i] for i in range(k)]
                    cz=[x[k+i]==y[k+i] for i in range(k)]
                    z=sum(rz[i] and cz[j] for i in range(k) for j in range(i+1,k))
                    s=sum(rz[i] and cz[i] for i in range(k))
                    za,sa=cc[a]; zb,sb=cc[b]
                    assert not (za&sb or zb&sa)
                    assert len(za&zb)==z and len(sa&sb)==s
                    direct=p0**len(za|zb)*p1**len(sa|sb)
                    assert direct==one**2*p0**(-z)*p1**(-s)
                    tot+=1
            ncases+=tot
    return ncases

if __name__=='__main__':
    for test in (overlap_states,weighted_root,corners,assignment_factor,second_moment):
        print(test.__name__,test())
