#!/usr/bin/env python3
"""Exact tests for all-row geometric and monotone-packet suffix reserves.
Finite regression checks are not the infinite proof.
"""
from fractions import Fraction as F
from functools import lru_cache
from math import comb, factorial
from random import Random

DELTA=F(1,10000)
ROUND=F(9701,9700)
SINGLE=F(139,200)
CASES=((71,F(3,10),F(832,1000),F(200,289)),
       (617,F(1,2),F(943,1000),F(8,9)))

def scalar():
    assert F(2,97)/200==F(1,9700)
    assert F(50,49)/19900<F(1,9700)
    assert SINGLE-DELTA>ROUND*F(200,289)
    assert (1-SINGLE)*(SINGLE-DELTA)>ROUND*F(1600,7569)
    assert SINGLE-DELTA>ROUND/2
    assert 3*F(201,800)**2<F(1600,7569)
    assert F(1,16)<F(1600,7569)
    for q, frac, high, exceptional in CASES:
        lo=1-high
        assert F(51,50)*F(2*q,q-1)<F(21,10)
        assert high*(high-DELTA)>ROUND*exceptional
        assert lo*(lo-DELTA)>ROUND*2/q
        assert lo*(F(1,2)-DELTA)>ROUND*4/q
        assert F(1,2)*(lo-DELTA)>ROUND*4/q
        assert F(1,2)*(F(1,2)-DELTA)>ROUND*6/q
        assert lo-DELTA>ROUND*6/q
        assert high-DELTA>ROUND*exceptional

def rising(a,k):
    v=1
    for j in range(k):
        v*=a+j
    return v

def width(p,x,i,j):
    return sum(p[i:j])-sum(x[i:j-1])

def edge(p,x,i,j,k):
    a,b=width(p,x,i,j),width(p,x,j,k)
    s,t,z=j-i,k-j,x[j-1]
    c=a+b-z
    e=F(s*comb(s+t-1,s)*rising(a,s)*rising(b,t),rising(c,s+t))
    R=F(s+1,s)*e
    assert R==F((s+1)*comb(s+t-1,s)*rising(a,s)*rising(b,t),rising(c,s+t))
    E=F(0) if z==1 else min(F(min(a,b)-z),F(z,max(a,b)-z-1))
    return R,E

def cuts(n,mask):
    return [0]+[j for j in range(1,n) if mask>>(j-1)&1]+[n]

def thetas(D,packet,high):
    n=len(D)-1
    ex=[False]*(n-1)
    for i in range(n-1):
        j=D[i+1]
        ex[i]=packet[j-1]==packet[j] and D[i+2]==j+1
    assert not any(ex[i] and ex[i+1] for i in range(len(ex)-1))
    th=[1-high if i<n-1 and ex[i] else high if i and ex[i-1] else F(1,2) for i in range(n)]
    return ex,th

def ratio_checks(p,x,D,packet=None,high=None):
    n=len(D)-1
    if n==1: return 0
    if packet is None:
        th=[F(0)]+[SINGLE]*(n-1)
        ex=None
    else:
        ex,th=thetas(D,packet,high)
    count=0
    for i in range(n-1):
        for h in range(i,n-1,2):
            R,E=edge(p,x,D[i],D[h+1],D[h+2])
            cells=sum(p[D[i]:D[h+2]])
            z=x[D[h+1]-1]
            lower=cells if z==2 else comb(cells,2) if z>=3 else 1
            assert E/lower<=ROUND-1
            budget=(1-th[i] if h==i else F(1))*(th[h+1]-DELTA if h+1<n-1 else F(1))
            assert R*(1+E/lower)<budget,(i,h,R,E,budget,D)
            if packet is None:
                if D[h+1]==1:
                    cap=F(200,289) if D[h+2]==2 else F(1,2)
                else: cap=F(1600,7569)
            else:
                q=71 if high==CASES[0][2] else 617
                if ex[h]: cap=F(200,289) if q==71 else F(8,9)
                else:
                    # Starts in next packet if group h is after an exceptional cut;
                    # ends at a first row if group h+1 is before one.
                    L=3-(h>0 and ex[h-1])-(h+1<n-1 and ex[h+1])
                    cap=F(2*L,q)
            assert R<=cap,(D,i,h,R,cap)
            count+=1
    return count

def geometric(r,q,m,rng,upper=False):
    p=[m,m+rng.randrange(m+1)]
    for i in range(2,r): p.append(p[-1]*(q+(0 if upper else rng.randrange(3))))
    x=[max(1,3*min(a,b)//10) if upper else rng.randint(1,3*min(a,b)//10) for a,b in zip(p,p[1:])]
    return p,x

def packets(s,q,frac,rng,upper=False):
    p=[]; packet=[]
    for i in range(s):
        a=100 if not p else q*p[-1]
        p.append(a); packet.append(i)
        if upper or rng.randrange(2):
            p.append(a if upper else a+rng.randrange(a+1)); packet.append(i)
    x=[int(frac*min(a,b)) if upper else rng.randint(1,int(frac*min(a,b))) for a,b in zip(p,p[1:])]
    return p,x,packet

def fact_data(p,x,D,i,j,fac):
    a=width(p,x,D[i],D[j])
    k=D[j]-D[i]
    n=sum(p[D[i]:D[j]])
    K=fac(n)//(fac(a+k-1)*prod(fac(z-1) for z in x[D[i]:D[j]-1]))
    d=fac(k-1)
    # Distinct removed positions in the original factorial.
    for h in range(i+1,j):
        pos=D[h]-D[i]
        assert d%pos==0
        d=d//pos*(pos+1)
    return n,a,k,K*d

def prod(items):
    ans=1
    for z in items: ans*=z
    return ans

def exact_gamma(beta,a,b,x):
    a,b=max(a,b),min(a,b)
    for j in range(b-x):
        beta=(beta*(a+j)+x+j-1)//(x+j)
    return beta

def det(M):
    M=[list(r) for r in M]; n=len(M); sign=1; last=1
    for i in range(n-1):
        if not M[i][i]:
            j=next((j for j in range(i+1,n) if M[j][i]),None)
            if j is None:return 0
            M[i],M[j]=M[j],M[i]; sign=-sign
        v=M[i][i]
        for j in range(i+1,n):
            for k in range(i+1,n):
                z=M[j][k]*v-M[j][i]*M[i][k]
                assert z%last==0
                M[j][k]=z//last
        for j in range(i+1,n): M[j][i]=0
        last=v
    return sign*M[-1][-1]

def literal(p,x,t):
    w=width(p,x,0,len(p)); L=[w]
    for i,z in enumerate(x): L.append(L[-1]-p[i]+z)
    M=[a-b for a,b in zip(L,p)]
    def ent(i,j):
        a=L[i]-M[j]; k=a-i+j; top=t+a-1
        return comb(top,k) if 0<=k<=top else 0
    return factorial(sum(p))*det([[ent(i,j) for j in range(len(p))] for i in range(len(p))])

def exact_profile(p,x,packet=None,high=None):
    r=len(p); fac=lru_cache(None)(factorial)
    out={t:0 for t in (1,2,3)}
    pairs=0
    for mask in range(1<<(r-1)):
        D=cuts(r,mask); s=len(D)-1
        data={(i,j):fact_data(p,x,D,i,j,fac) for i in range(s) for j in range(i+1,s+1)}
        C={(i,h):comb(data[i,s][0],data[i,h+1][0])*data[i,h+1][3] for i in range(s) for h in range(i,s)}
        B=[C[i,i] for i in range(s)]
        th=[F(0)]+[SINGLE]*(s-1) if packet is None else thetas(D,packet,high)[1]
        lam=[int(th[i]*B[i]) if i<s-1 else B[i] for i in range(s)]
        for i in range(s-1):
            for h in range(i,s-1,2):
                alpha=C[i,h]-(lam[i] if h==i else 0)
                beta=C[i,h+1]
                a,b=data[i,h+1][1],data[h+1,h+2][1]
                z=x[D[h+1]-1]
                gamma=exact_gamma(beta,a,b,z)
                assert alpha*lam[h+1]>=gamma
                # Independently check the exact normalized append identity at X=0.
                def mu(i,j):
                    return fac(data[i,j][1]-1)*prod(fac(v-1) for v in x[D[i]:D[j]-1])
                R,E=edge(p,x,D[i],D[h+1],D[h+2])
                assert F(beta*mu(i,h+2),C[i,h]*B[h+1]*mu(i,h+1)*mu(h+1,h+2))==R
                assert F(gamma,C[i,h]*B[h+1])<=R*(1+E/beta)
                pairs+=1
        for t in out:
            def H(b):return fac(b+t-1)//fac(t)
            U={(i,j):H(data[i,j][1])*prod(H(v) for v in x[D[i]:D[j]-1]) for i,j in data}
            P=[0]*s+[1]
            for i in range(s-1,-1,-1):
                P[i]=sum((-1)**(h-i)*C[i,h]*U[i,h+1]*P[h+1] for h in range(i,s))
                assert P[i]>=lam[i]*U[i,i+1]*P[i+1]>=0
            out[t]+=t*P[0]*t**(s-1)*(t+1)**(r-s)
    for t,v in out.items():assert v==literal(p,x,t),(p,x,t)
    return pairs,len(out)

def main():
    scalar(); rng=Random(86151215); comparisons=profiles=0
    # Exhaust every cut pattern for short extremal geometric and packet profiles.
    for r in range(2,11):
        p,x=geometric(r,8,100,rng,True)
        for mask in range(1<<(r-1)):
            comparisons+=ratio_checks(p,x,cuts(r,mask)); profiles+=1
    for q,frac,high,_ in CASES:
        for s in range(1,6):
            p,x,packet=packets(s,q,frac,rng,True)
            for mask in range(1<<(len(p)-1)):
                comparisons+=ratio_checks(p,x,cuts(len(p),mask),packet,high);profiles+=1
    for _ in range(200):
        r=rng.randint(2,35);p,x=geometric(r,8,100,rng)
        comparisons+=ratio_checks(p,x,cuts(r,rng.getrandbits(r-1)));profiles+=1
        for q,frac,high,_ in CASES:
            p,x,packet=packets(rng.randint(1,20),q,frac,rng)
            comparisons+=ratio_checks(p,x,cuts(len(p),rng.getrandbits(len(p)-1)),packet,high);profiles+=1
    pairs=evaluations=0
    for p,x,packet,high in [
        ([100,100],[30],None,None),
        ([100,100,800],[30,30],None,None),
        ([100,100,800,6400],[30,30,240],None,None),
        ([100,100,7100],[30,30],[0,0,1],CASES[0][2]),
        ([100,100],[50],[0,0],CASES[1][2]),
        ([100,100,100*617],[50,50],[0,0,1],CASES[1][2]),
    ]:
        a,b=exact_profile(p,x,packet,high);pairs+=a;evaluations+=b
    print(f"PASS: {profiles} fixed-cut profiles; {comparisons} exact rational pair inequalities; {pairs} actual integer transports; {evaluations} literal determinants")

if __name__=="__main__":main()
