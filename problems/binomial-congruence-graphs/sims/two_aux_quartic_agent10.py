"""Exact diagnostics for the circle-intersection and quartic lower proof.
Not an exhaustive chromatic-exponent search.  No third-party dependencies.
"""
from math import gcd
from fractions import Fraction
from random import Random

def ceildiv(x, y): return -((-x)//y)

def check(a,b,m,n,D):
    M=m*n; F=M-m-n; t=F-D; u=a+b
    assert gcd(m,n)==1 and 0<=t
    inv=pow(n,-1,m)
    def rep(v):
        y=v*inv%m
        return (v-n*y)//m,y
    def member(v): return rep(v)[0]>=0
    T,U=rep(t); A,B=rep(a); C,E=rep(b)
    N=D//min(a,b)+1
    adj=[set() for _ in range(N)]
    for r in range(N):
        for s in range(N):
            v=t+a*r+b*s
            # Intersection of the two integer-scaled circular intervals.
            hit=ceildiv(-m*(T+A*r+C*s),M)<=n*(U+B*r+E*s)//M
            gap=not member(v)
            assert gap==member(D-a*r-b*s)==(not hit)
            if gap: adj[r].add(s)
    if any(r in adj[r] or any(r not in adj[s] for s in adj[r]) for r in range(N)):
        return False,N*N,0
    # Choose one shared point at each diagonal and put it in [0,M).
    data=[]
    for r in range(N):
        pl,pr=-m*A*r,n*B*r
        ql,qr=-n*(U+E*r),m*(T+C*r)
        j=ceildiv(ql-pr,M)
        assert pl+j*M<=qr
        point=max(pl+j*M,ql)
        assert point<=min(pr+j*M,qr)
        w=point//M
        data.append((point-w*M,ql-w*M,qr-w*M))
    color_checks=0
    for q in range(1,13):
        ell=max(0,ceildiv(ceildiv(M,q)-t,b))
        # low labels use separate colors; the rest use bin and endpoint.
        colors=[]
        for r,(point,lo,hi) in enumerate(data):
            if r<ell: colors.append((-1,r));continue
            j=point*q//M
            if lo*q<=j*M: side=0
            else:
                assert hi*q>=(j+1)*M
                side=1
            colors.append((j,side))
        for r in range(N):
            for s in adj[r]:
                assert colors[r]!=colors[s]
                color_checks+=1
    # Divisible-sum phase lemma for either auxiliary generator.
    for g,h in ((m,n),(n,m)):
        if u%g: continue
        beta=a*pow(h,-1,g)%g
        for r in range(N):
            for s in adj[r]:
                if r<=s: continue
                phase=(Fraction(beta,g)+Fraction(b-a,2*M))*(r-s)%1
                assert abs(phase-Fraction(1,2))<Fraction(u,2*M)
    return True,N*N,color_checks

if __name__=='__main__':
    trials=pairs=colors=symmetric=0
    def test(a,b,m,n,D):
        global trials,pairs,colors,symmetric
        ok,p,c=check(a,b,m,n,D)
        trials+=1;pairs+=p;colors+=c;symmetric+=ok
    for h in range(2,11):
        test(h**3,h**3+h-1,h*h+h+1,h**3+h,h**5+h**4-h)
    test(40,41,19,43,717)
    rng=Random(10)
    for _ in range(5000):
        m,n=sorted(rng.sample(range(3,45),2))
        if gcd(m,n)!=1: continue
        a,b=sorted(rng.sample(range(5,70),2))
        D=rng.randrange(m*n-m-n+1)
        test(a,b,m,n,D)
    print(f'PASS {trials} parameter sets, {pairs} ordered-pair checks, {symmetric} symmetric loop-free cases, {colors} edge-color checks')
