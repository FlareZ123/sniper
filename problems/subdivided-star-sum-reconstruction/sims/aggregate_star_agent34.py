#!/usr/bin/env python3
"""Direct integer diagnostics for signed aggregate third moments; no search premise."""
from itertools import accumulate
from math import comb, gcd
import random


def prefixes(w):
    return list(accumulate(w, initial=0))


def moment_rows(labels, upto=3):
    """All connected induced subtrees: intervals or center-containing prefixes."""
    o,p,b,c=labels
    n=2+len(b)+len(c)
    total=o+p+sum(b)+sum(c)
    rows=[[0]*(upto+1) for _ in range(n)]
    def add(s,v):
        for j in range(upto+1):
            rows[n-s][j]+=comb(total-v,j)
    add(1,p)
    B,C=prefixes(b),prefixes(c)
    for X in (B,C):
        for i in range(len(X)):
            for j in range(i+1,len(X)):
                add(j-i,X[j]-X[i])
    for a in (0,1):
        for i,x in enumerate(B):
            for j,y in enumerate(C):
                add(1+a+i+j,o+a*p+x+y)
    return rows


def kernel(r,m,t):
    K=m*r-1; l=t*K+r-1
    q=[0]*K; q[0]=1; q[1]=-1
    for j in range(1,m):
        q[j*r-1]=1; q[j*r]=-1
    b=[-q[i]-(0 if i==1 else (-1)**i) for i in range(1,K)]
    c=[q[i%K]-(i==l) for i in range(1,l+1)]
    return b,c


def pair(d,common):
    return ([1 if z==1 else 0 if z==-1 else b for z,b in zip(d,common)],
            [0 if z==1 else 1 if z==-1 else b for z,b in zip(d,common)])


def phase_sample(r,m,t,rng):
    b,c=kernel(r,m,t); h=r//2; M=m*r
    phases=[rng.randrange(2) for _ in range(m-1)]
    bcommon=[0]*len(b)
    # Reverse medium common bits, first opposite the corresponding long phase.
    for j,s in enumerate(phases):
        bcommon[len(b)-1-(j*r+r-2)]=1-s
        bcommon[len(b)-1-(j*r+r-1)]=rng.randrange(2)
    ccommon=[rng.randrange(2) for _ in c]
    last=[0]*(h-1)+[1]*(h-1);rng.shuffle(last)
    rc=[]
    for s in phases:
        rc.extend([s,1-s]*(h-1)+[0,1])
    rc.extend(last+[0,1]); assert len(rc)==M
    ccommon[-M:]=rc[::-1]
    bu,bv=pair(b,bcommon);cu,cv=pair(c,ccommon)
    o=rng.randrange(2)
    U=moment_rows((o,1,bu,cu)); V=moment_rows((o,0,bv,cv))
    assert all(U[d][1]==V[d][1] for d in range(len(U)))
    assert all(U[d][:3]==V[d][:3] for d in range(M))
    delta=[u[3]-v[3] for u,v in zip(U,V)]
    got=[delta[(j+1)*r+1]-delta[(j+1)*r] for j in range(m-1)]
    expected=[sum(phases[i]*(1-phases[j-i]) for i in range(j+1)) for j in range(m-1)]
    assert got==expected,(r,m,t,phases,got,expected)
    assert (sum(got)==0)==(len(set(phases))==1)
    return len(got),sum(got)>0


def high_sample(r,m,t,o,rng):
    h=r//2;M=m*r;b,c=kernel(r,m,t)
    assert m+o<=h
    bu,bv=pair(b,[1]*len(b))
    ccommon=[rng.randrange(2) for _ in c]
    reverse=[0,1]*h*(m-1)+[1-o,o]*(h-1)+[0,1]
    extra=[1]*(h+m+o-3)+[0]*(h-m-o)
    assert len(extra)==r-3
    rng.shuffle(extra)
    reverse+=extra+[0,1]
    ccommon[-len(reverse):]=reverse[::-1]
    extra=extra[:];rng.shuffle(extra)
    ccommon[:r-1]=[0]+extra+[1]
    cu,cv=pair(c,ccommon)
    U,V=moment_rows((o,1,bu,cu)),moment_rows((o,0,bv,cv))
    assert all(U[d][:3]==V[d][:3] for d in range(M+r))
    D=[u[3]-v[3] for u,v in zip(U,V)]
    assert not sum(D[j*r+1]-D[j*r] for j in range(1,m))
    assert D[M]==-(1-o)*(m-1)
    q=m+o-2
    assert D[M+r-1]==q*(q+1)
    assert D[M+r-1]-D[M]==(m-1)*(m-1+o)


def critic_family(a):
    return ((1,1,list(map(int,'10101001'*a+'10')),
                   list(map(int,'011'+'00110101'*a+'011'+'01010011'*a+'010'))),
            (1,0,list(map(int,'01100101'*a+'01')),
                   list(map(int,'110'+'10101100'*a+'110'+'11001010'*a+'110'))))


def complement_swap(u,v):
    def comp(L):
        o,p,b,c=L
        return (1-o,1-p,[1-x for x in b],[1-x for x in c])
    return comp(v),comp(u)


def main():
    rng=random.Random(344390)
    samples=rows=nonuniform=0
    for r in range(4,13,2):
        for m in range(2,7):
            for t in (2,4):
                if gcd(m*r-2,t*(m*r-1)+r-1)!=1: continue
                for _ in range(5):
                    n,nu=phase_sample(r,m,t,rng)
                    samples+=1;rows+=n;nonuniform+=nu
    highs=0
    for r in range(4,17,2):
        for m in range(2,r//2+1):
            for o in (0,1):
                if m+o<=r//2 and gcd(m*r-2,2*(m*r-1)+r-1)==1:
                    high_sample(r,m,2,o,rng);highs+=1
    fam=0
    for a in range(2,15):
        if a%5==1:continue
        u,v=critic_family(a);r=4;m=2*a+1;M=m*r
        for x,y in ((u,v),complement_swap(u,v)):
            U,V=moment_rows(x),moment_rows(y)
            assert all(b[:3]==c[:3] for b,c in zip(U,V))
            delta=[b[3]-c[3] for b,c in zip(U,V)]
            T=sum(delta[j*r+1]-delta[j*r] for j in range(1,m))
            # The known family has varying reverse block phases. Check its
            # positive aggregate directly from its first common long bits.
            phases=[x[3][-1-j*r] for j in range(m-1)]
            pred=sum(sum(phases[i]*(1-phases[j-i]) for i in range(j+1)) for j in range(m-1))
            assert T==pred>0,(a,T,pred)
            fam+=1
    print(f'PASS {samples} phase samples, {rows} exact convolution coefficients, {nonuniform} nonuniform samples, {fam} full lower-moment collision orientations, {highs} high-deficit synthetic cases.')

if __name__=='__main__':main()
