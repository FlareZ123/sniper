#!/usr/bin/env python3
"""Literal exact DP and bounded-band formula for unique-involution two-deletions.
No float. Optional group types can be supplied as comma-separated invariants.
"""
import itertools, math, sys
import numpy as np

def prime_factors(n):
    p=2
    while p*p<=n:
        if n%p==0:
            yield p
            while n%p==0:n//=p
        p+=1
    if n>1:yield n

def check(ds):
    A=list(itertools.product(*[range(d) for d in ds]));m=len(A);idx={x:i for i,x in enumerate(A)}
    ps=list(prime_factors(m));p=ps[0];K=(m-1)//2
    sub=np.array([[idx[tuple((x-y)%d for x,y,d in zip(t,u,ds))] for t in A] for u in A])
    mult=np.array([[idx[tuple((h*x)%d for x,d in zip(u,ds))] for u in A] for h in range(max(2*p,m)+1)])
    half=mult[pow(2,-1,math.lcm(*ds))]
    # Python integers preserve exactness at arbitrary size.
    D=np.zeros((m,m),dtype=object);D[0,0]=1
    E=np.zeros((K+1,m),dtype=object);E[0,0]=1
    for u in range(1,m):
        E[1:]+=E[:-1,sub[u]]
        D[1:]+=D[:-1,sub[u]]
        D[1:]+=D[:-1,sub[u]]
    P=np.zeros((m-1,m),dtype=object);Q=np.zeros_like(P)
    base=sub[1:];rows=np.arange(m-1)[:,None];ts=np.arange(m)[None,:]
    elem=len(set(ds))==1 and ds[0]==p
    groups={q:(set(mult[q]),int(np.count_nonzero(mult[q]==0))) for q in ps}
    total=band=positive=odd=0
    for k in range(1,m):
        P=D[k-1,base]-P[rows,base]
        if k%2:
            if k<3:continue
            j=(k-1)//2
            # Deltas at odd sizes are signed counts of j-subsets excluding u, at (t-u)/2.
            # Q at j was computed at size 2j, and Q is the forced-point count.
            W=(E[j][None,:]-Q)[:,half] # only use shifted argument below
            W=(E[j][None,:]-Q)[rows,half[base]]
            good=np.where(np.all(W==0,axis=0))[0].tolist()
            expect=[0] if j==1 and elem and p==3 else []
            assert good==expect,(ds,k,good,expect)
            odd+=m
            continue
        j=k//2
        Q=E[j-1,base]-Q[rows,base]
        for s in (0,1):
            eps=(-1)**s
            X=P+(-1)**(s+j)*Q[:,half]
            good=np.where(np.all(X==X[0],axis=0)&(X[0]>0))[0].tolist()
            if k<2*p:
                F=np.zeros_like(X)
                for h in range(1,k+1):
                    F-= (k-h+1+eps*(h%2==0))*(mult[h,1:,None]==ts)
                for q,(image,rq) in groups.items():
                    if q>k:continue
                    assert k-q<p
                    for h in range(1,k-q+1):
                        # h*u-t in qA, via array lookup.
                        inside=np.isin(sub[mult[h,1:]],list(image))
                        F+=2*(rq//q)*(k-q-h+1)*inside
                assert np.all(X-X[0]==F-F[0]),(ds,k,s,'formula')
                allowed=(k<p or elem or (m==p*p and ds==(p*p,) and k==p+1) or k==m-1)
                assert good==([0] if allowed else []),(ds,k,s,good,allowed)
                band+=m*(m-1)
            if k==m-1:assert 0 in good
            positive+=len(good);total+=m
    return total,odd,band,positive

if __name__=='__main__':
    types=[(n,) for n in range(3,102,2)] + [(3,3),(3,9),(3,15),(3,21),(3,27),(3,33),(3,3,3),(3,3,9),(5,5),(5,15),(5,25),(7,7),(9,9)]
    if len(sys.argv)>1:types=[tuple(map(int,a.split(','))) for a in sys.argv[1:]]
    S=[0]*4
    for ds in types:
        r=check(ds);S=[a+b for a,b in zip(S,r)];print(ds,*r,flush=True)
    print('PASS types, even profiles, odd profiles, scalar formula cells, positives',len(types),*S)
