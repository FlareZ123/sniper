#!/usr/bin/env python3
"""Independent exact Markov rotation + optimal-predecessor replay.
Requires numpy. All acceptance comparisons use integer or Fraction arithmetic.
"""
import itertools as it
import math
from fractions import Fraction as F
import numpy as np


def st(x):
    return tuple(sum(y < v for y in x) for v in x)


def graph(k):
    m = k - 1
    vs = list(it.permutations(range(m)))
    ix = {v: i for i, v in enumerate(vs)}
    edges, tails, heads = [], [], []
    inc = [[] for _ in vs]
    for i, v in enumerate(vs):
        for r in range(k):
            a = tuple(x + (x >= r) for x in v) + (r,)
            j = ix[st(a[1:])]
            edges.append(a)
            tails.append(i)
            heads.append(j)
            inc[j].append(i)
    assert len(edges) == len(set(edges)) == math.factorial(k)
    assert all(len(x) == k for x in inc)
    return vs, ix, edges, np.array(tails), np.array(heads), np.array(inc)


def cat(j):
    return math.comb(2*j, j) // (j+1)


def coupling_sum(k, factor=1):
    m = k-1
    C = factor*math.comb(m, 2)
    rho = F(k-2, k)
    R = 0
    while C*rho**R > 1:
        R += 1
    return R + C*rho**R/(1-rho)


def scalar_checks():
    k=8
    m=k-1
    L = 2*sum(F(cat(d+1), k**d) for d in range(1,m)) + 2*F(cat(k),k**m)*m*coupling_sum(k)
    assert L < 1
    print("k=8 bound L", float(L))
    k=9
    m=k-1
    C=math.comb(m,2)
    L=F(4,k-4)+2*F(math.comb(2*m,m),k**m)*m*(3*k+F(k*C,400))
    assert L<1
    assert F(4,10)*F(8,7)**6<1
    assert sum(F(6**j,math.factorial(j)) for j in range(16))>400
    print("k=9 and higher bound L",float(L))
    k=11
    m=k-1
    C=math.comb(m,2)
    B=lambda d:F(math.comb(2*d,d),k**d)
    loss=F(70,k*k)/(1-F(16,k*k))+k*k*B(m-1)+k*k*B(m)*m*(3*k+F(k*C,400))
    assert loss<1
    print("k=11 and higher alternating loss times k^2",float(loss))


def powers(inc,k,T,S,starts=None):
    n=len(inc)
    if starts is None:
        p=np.eye(n,dtype=np.int64)*S
    else:
        p=np.zeros((len(starts),n),dtype=np.int64)
        p[np.arange(len(starts)),starts]=S
    acc=np.zeros_like(p)
    assert k*S < 2**63 and T*S < 2**63
    for i in range(T):
        acc+=p
        nxt=np.zeros_like(p)
        for j in range(k):
            nxt+=p[:,inc[:,j]]
        p=nxt//k
    maxsum=int(np.abs(p-(S//n)).sum(axis=1).max())
    maxdev=int(np.abs(p-(S//n)).max())
    tv=F(maxsum+n*(T+1),2*S)
    sup=F(maxdev+T+1,S)
    return acc,tv,sup


def rotation(k,T=100):
    m=k-1
    vs,ix,E,t,h,inc=graph(k)
    S=10**14 if k<=7 else 10**12
    if k==9:
        a=tuple(x for i in range(k//2) for x in (i,k//2+1+i))+(k//2,)
        u,v=ix[st(a[:-1])],ix[st(a[1:])]
        acc,tv,sup=powers(inc,k,T,S,[u,v])
        vals=acc[0,u]-acc[1,v]
    else:
        acc,tv,sup=powers(inc,k,T,S)
        x=np.array([ix[st(a[-1:]+a[:-2])] for a in E])
        vals=acc[h,t]+acc[t,t]-acc[h,x]-acc[t,x]
    # Use the central binomial bound, independent of the Catalan refinement.
    B=F(math.comb(2*m,m),k**m)
    tail=m*sup+B*m*coupling_sum(k)*tv
    if k==9:
        lo=F(int(vals),S)-F(T*(T-1),2*S)-2*tail
        assert lo>0
        print("k=9 alternating rotation lower",float(lo),flush=True)
    else:
        positive=np.array([x[i]!=t[i] and not (k==3 and x[i]==h[i]) for i in range(len(E))])
        assert int(np.sum(~positive))==(4 if k==3 else 2)
        lo=F(int(vals[positive].min()),S)-F(T*(T-1),S)-4*tail
        assert lo>0
        print("k",k,"rotation lower",float(lo),"ties",int(np.sum(~positive)),flush=True)


def optimal(k,T=100,S=10**8):
    m=k-1
    vs,ix,E,t,h,inc=graph(k)
    n,N=len(vs),len(E)
    acc,tv,sup=powers(inc,k,T,S)
    tail=m*sup+F(cat(k),k**m)*m*coupling_sum(k)*tv
    err=math.ceil(F(T*(T-1),2)+2*S*tail)
    bestgap=1.0
    checks=0
    for i,a in enumerate(E):
        av=acc[h[i],t[i]]-acc[h[i],t]
        by=acc[h,t[i]]-acc[h,t]
        assert max(np.max(np.abs(av)),np.max(np.abs(by)))+err<k*S
        den=2*k*S+av-by
        num=av+by
        assert np.min(den)>0
        assert int(np.max(np.abs(num)+2*err))*int(np.max(den))<2**63
        pred=(h==t[i])
        pred[i]=False
        npred=(h!=t[i])
        npred[i]=False
        # Choose the predecessor with the largest exact lower corner.
        ps=np.flatnonzero(pred)
        w=int(ps[0])
        for z in ps[1:]:
            z=int(z)
            if (int(num[z])-2*err)*int(den[w])>(int(num[w])-2*err)*int(den[z]):
                w=z
        ln=int(num[w])-2*err
        ld=int(den[w])
        un=num[npred]+2*err
        ud=den[npred]
        assert np.all(ln*ud>ld*un)
        # Decimal display only; all acceptance above is exact.
        gap=ln/ld-np.max(un/ud)
        bestgap=min(bestgap,gap)
        checks+=int(np.sum(npred))
    assert N==math.factorial(k) and checks==N*(N-k)-(N-2)
    print("k",k,"all distinct nonpred comparisons",checks,"g-error",err/S,
          "min certified gap approx",bestgap,flush=True)


if __name__=="__main__":
    scalar_checks()
    for k in range(3,8):
        rotation(k)
    rotation(9,120)
    for k in range(4,8):
        optimal(k)
