#!/usr/bin/env python3
"""All-horizon Markov rotation: exact rational scalar and integer cone certificates."""
import itertools as it
import math
from fractions import Fraction as F
import numpy as np


def st(x):
    return tuple(sum(y < v for y in x) for v in x)


def graph(k):
    m=k-1
    vs=list(it.permutations(range(m)))
    ix={v:i for i,v in enumerate(vs)}
    edges,tails,heads=[],[],[]
    for i,v in enumerate(vs):
        for r in range(k):
            a=tuple(x+(x>=r) for x in v)+(r,)
            edges.append(a)
            tails.append(i)
            heads.append(ix[st(a[1:])])
    n=len(vs)
    assert len(edges)==len(set(edges))==math.factorial(k)
    assert np.all(np.bincount(heads,minlength=n)==k)
    return edges,np.array(tails),np.array(heads)


def cat(j):
    return math.comb(2*j,j)//(j+1)


def exact_weighted(k,c):
    m=k-1
    C=math.comb(m,2)
    rho=F(k-2,k)
    M=[F(1)]+[F(cat(d+1),k**d) for d in range(1,m+1)]
    L=[F(1)]+[1-F(c,k)-F(2,k)*sum(M[1:r]) for r in range(1,m+1)]
    assert L[m]>0
    eta=2*M[m]/(k*L[m])
    lam=1/(1-eta)
    assert 0<eta<1 and lam**m*rho<1
    def tail(j,f):
        R=0
        while f*C*rho**R>1:
            R+=1
        series=sum(lam**(m*r) for r in range(R))+f*C*(lam**m*rho)**R/(1-lam**m*rho)
        return M[m]/L[m]*sum(lam**(i+j) for i in range(m))*series
    return sum(M[d]/L[d] for d in range(1,m))+tail(0,1), M[1]/L[1]


def scalar_checks():
    e,one=exact_weighted(8,1)
    assert 2*e-one<1
    print("k=8 generic rotation loss upper",float(2*e-one))
    e,_=exact_weighted(8,2)
    assert e<1
    print("k=8 loop loss upper",float(e))
    def s(k):
        return F(2,k)+F(5,k*(k-4))
    def T(k,L0,f):
        m=k-1
        C=math.comb(m,2)
        M=F(cat(k),k**m)
        return M/L0*m*F(101,100)*(3*k+F(f*C*k,400))
    k=9
    m=k-1
    M=F(cat(k),k**m)
    eta=3*M/k
    assert s(k)<=F(1,3)
    assert 1-F(1,k)-F(2,k)*s(k)>F(4,5)
    assert 1-F(2,k)-F(2,k)*s(k)>F(2,3)
    assert eta*m*(3*k+1)<=F(1,101)
    assert eta*m<=F(1,k-1)
    assert F(4,10)*F(8,7)**6<1
    assert sum(F(6**j,math.factorial(j)) for j in range(16))>400
    lg=2*(s(k)/F(4,5)+T(k,F(2,3),1))
    ll=s(k)/F(2,3)+T(k,F(2,3),1)
    assert lg<1 and ll<1
    print("k>=9 generic and loop losses",float(lg),float(ll))
    k=11
    m=k-1
    L0=F(6,7)
    assert 1-F(1,k)-F(2,k)*s(k)>=L0
    Btail=s(k)/L0+T(k,L0,1)
    Btotal=1/L0+Btail
    Htail=F(cat(m),k**(m-1))/L0+T(k,L0,2)
    Hupper=F(1,k*k)/L0+F(42,k**4)/(L0*(1-F(16,k*k)))+Htail
    up=k*k*Hupper+3*Btotal/k
    lo=k*k*Htail+3*Btail/k
    assert up<3 and lo<1
    print("k>=11 alternating upper and negative loss",float(up),float(lo),flush=True)


def cone(k):
    m=k-1
    n=math.factorial(m)
    E,t,h=graph(k)
    ind={a:i for i,a in enumerate(E)}
    out=h.reshape(n,k)
    if k<=7:
        aa=[i for i,a in enumerate(E) if a<tuple(k-1-x for x in a)]
        assert len(aa)==math.factorial(k)//2
    else:
        assert k==9
        a=tuple(x for i in range(k//2) for x in (i,k//2+1+i))+(k//2,)
        aa=[ind[a]]
    hist={}
    ties=0
    for i in aa:
        a=E[i]
        j=ind[a[-1:]+a[:-1]]
        u,v,x,y=map(int,(t[i],h[i],t[j],h[j]))
        assert i!=j and y==u
        if x==u or (k==3 and x==v):
            ties+=1
            continue
        q=np.zeros(n,dtype=np.int64)
        q[x]=1
        q[u]=-1
        for d in range(1,150):
            if q.dtype!=object and int(np.max(np.abs(q)))*k>2**62:
                q=q.astype(object)
            z=q[out].sum(axis=1)
            z[u]-=q[v]
            z[x]-=q[y]
            q=z
            total=sum(int(w) for w in q)
            if x==v and d<3:
                assert total==0,(a,d,total)
            else:
                assert total>0,(a,d,total)
            if np.all(q>=0):
                assert total>0
                hist[d]=hist.get(d,0)+1
                break
        else:
            raise AssertionError(("no cone",k,a))
    expected_ties=2 if k==3 else (0 if k==9 else 1)
    assert ties==expected_ties and sum(hist.values())+ties==len(aa)
    assert max(hist)=={3:1,4:7,5:12,6:10,7:20,9:28}[k]
    print("k",k,"reps",len(aa),"ties",ties,"cone histogram",sorted(hist.items()),flush=True)


if __name__=="__main__":
    scalar_checks()
    for k in (3,4,5,6,7,9):
        cone(k)
