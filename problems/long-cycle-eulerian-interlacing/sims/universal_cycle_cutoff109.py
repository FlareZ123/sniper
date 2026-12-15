"""Exact algebraic checks and explicit finite mixture Newton obstructions.

The asymptotic uniform estimates are in universal-cycle-cutoff-agent109.md.
No finite individual real-rootedness assertion is inferred from R>=4.
"""
from fractions import Fraction as Q
from math import comb
from itertools import product

def necklace(l,q):
    a=l;p=2;ps=[]
    while p*p<=a:
        if a%p==0:
            ps.append(p)
            while a%p==0:a//=p
        p+=1
    if a>1:ps.append(a)
    terms=[(1,1)]
    for p in ps: terms += [(d*p,-m) for d,m in terms]
    num=sum(m*q**(l//d) for d,m in terms)
    assert num%l==0
    return num//l

def alphabet(lams,q,sig):
    z=1
    for l,r in lams.items():
        if sig<0 and l%2:
            N=necklace(l,q)
            if r>N:return 0
            z*=comb(N,r)
        else:
            N=necklace(l,sig*q)
            z*=comb(N+r-1,r)
    return z

def Rmulti(N,m):
    a,b,c=N
    return Q(comb(b+m-1,m)**2,comb(a+m-1,m)*comb(c+m-1,m))

def check_factor_bounds():
    count=0
    for a,b,c,m in product(range(1,7),range(1,10),range(1,11),range(1,8)):
        R=Rmulti((a,b,c),m)
        lower=Q(2*b*b,(c+m-1)*(2*a+m-1))**m
        assert R>=lower
        if b>2*(a+m):
            # Monotone step factors up to m and average monotonicity.
            steps=[Q((b+h)**2,(a+h)*(c+h)) for h in range(m)]
            assert all(x>y for x,y in zip(steps,steps[1:]))
            for k in range(1,m+1):
                assert Rmulti((a,b,c),k)**m>=R**k
        count+=1
    print('PASS multiset Jensen and decreasing-average cases',count)
    count=0
    for a in range(1,10):
        for b in range(a+1,a+8):
            for c in range(b,b+8):
                for m in range(1,a+1):
                    R=Q(comb(b,m)**2,comb(a,m)*comb(c,m))
                    assert R>=Q((b-m)**2,a*c)**m
                    count+=1
    print('PASS odd-reverse falling-factor bounds',count)

def check_mixture_ratio():
    count=0
    # y_i<=x_i^2/R0 implies R_mix>=R0 min(x)/max(x), including y_i=0.
    for x0,x1,R0,t0,s0,s1 in product(range(1,6),range(1,6),range(1,5),range(1,5),range(3),range(3)):
        t=Q(t0,5)
        y0=Q(s0*x0*x0,2*R0);y1=Q(s1*x1*x1,2*R0)
        x=t*x0+(1-t)*x1;y=t*y0+(1-t)*y1
        assert x*x>=Q(R0*min(x0,x1),max(x0,x1))*y
        count+=1
    print('PASS exact mixture ratio inequality',count)

def check_newton_witnesses():
    # Chosen r are below the algebraic repeated cutoff in both relevant signs.
    # The mixture alone is certified nonreal by an exact coefficient inequality.
    for l,r in [(8,134),(9,279),(10,566),(11,1242),(12,2621),(13,5689),(14,12128)]:
        n=l*r;sig=-1 if l%2==0 else 1
        a={l:r}
        if sig==1:b={n:1}
        else:
            m=n//(l+1)-1;j=n-m*(l+1)
            b={l+1:m};b[j]=b.get(j,0)+1
            assert alphabet(b,2,-1)==0
        for s in ([1,-1] if l%2==0 else [1]):
            y,x,z=[alphabet(a,q,s) for q in (2,3,4)]
            assert x*x>=4*y*z>0
        y1,x1,z1=[alphabet(a,q,sig) for q in (2,3,4)]
        y0,x0,z0=[alphabet(b,q,sig) for q in (2,3,4)]
        x1,x0,y1,y0=Q(x1,z1),Q(x0,z0),Q(y1,z1),Q(y0,z0)
        assert 0<x0<x1
        t=x0/x1
        # Original positive rational mixture weights t/z1 and (1-t)/z0.
        x=t*x1+(1-t)*x0;y=t*y1+(1-t)*y0
        A0=y;A1=x-(n+1)*y;A2=1-(n+1)*x+comb(n+1,2)*y
        assert A0>0 and A1>=0 and A2>0
        assert A1*A1<A0*A2
        print('PASS exact Newton obstruction L,r,n,sigma',l,r,n,sig)

if __name__=='__main__':
    check_factor_bounds()
    check_mixture_ratio()
    check_newton_witnesses()
