"""Finite exact diagnostics, not the proof. Python standard library."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from functools import lru_cache


def matchings(k):
    def rec(a):
        if not a:
            yield (); return
        x, *b = a
        for i, y in enumerate(b):
            for z in rec(b[:i]+b[i+1:]):
                yield ((x, y),)+z
    for pairs in rec(list(range(2*k))):
        p = [0]*(2*k)
        for x,y in pairs: p[x]=y; p[y]=x
        yield tuple(p)


@lru_cache(None)
def info(m):
    charge = [-1]*len(m); sizes=[]; s=None
    for x in range(len(m)-1,-1,-1):
        if charge[x]>=0: continue
        q=[x]; charge[x]=1
        for a in q:
            for y in (a^1,m[a]):
                if charge[y]<0: charge[y]=1-charge[a]; q.append(y)
                else: assert charge[y]!=charge[a]
        if len(m)-1 in q: s=len(q)//2
        else: sizes.append(len(q)//2)
    return tuple(charge),(s,tuple(sorted(sizes,reverse=True)))


def swap(m,a,b):
    p=list(m); x,y=m[a],m[b]
    if x==b:return m
    p[a]=y;p[y]=a;p[b]=x;p[x]=b
    return tuple(p)


def canon(nu): return tuple(sorted(nu,reverse=True))


def rawrow(m,b,last):
    k=len(m)//2;c,_=info(m);d=defaultdict(int)
    for i in ([k-1] if last else range(1,k-1)):
        for a in range(2*i):
            z=swap(m,a,2*i); d[info(z)[1]]+=1 if c[a]==c[2*i] else b
    return +Counter(d)


def predicted(x,b,last):
    s,nu=x; d=defaultdict(int); alpha=b+1
    if last:d[x]+=b*(s-1)
    else:
        d[x]+=b*((s-1)*(s-2)//2+sum(r*(r-1)//2 for r in nu))
        for i,r in enumerate(nu):
            rest=nu[:i]+nu[i+1:]
            for a in range(1,r//2+1):
                d[s,canon(rest+(a,r-a))]+=r if 2*a!=r else r//2
            for j,u in enumerate(rest):
                if j>=i:d[s,canon(rest[:j]+rest[j+1:]+(r+u,))]+=alpha*r*u
    for a in range(1,s):d[a,canon(nu+(s-a,))]+=1 if last else a-1
    for i,r in enumerate(nu):d[s+r,nu[:i]+nu[i+1:]]+=alpha*r*(1 if last else s-1)
    return +Counter(d)


def addable(mu,b):
    for i in range(len(mu)+1):
        if i==0 or i==len(mu) or mu[i-1]>mu[i]:
            if i==len(mu):yield mu+(1,),-i
            else:yield mu[:i]+(mu[i]+1,)+mu[i+1:],(b+1)*mu[i]-i


def checks(K=6,b=2):
    W={():{():F(1)}}
    for k in range(1,K+1):
        states=set()
        for m in matchings(k):
            x=info(m)[1]; states.add(x)
            for last in (False,True):assert rawrow(m,b,last)==predicted(x,b,last),(k,m,last)
        L={x:predicted(x,b,True) for x in states};E={x:predicted(x,b,False) for x in states}
        def compose(A,B,x):
            d=defaultdict(int)
            for y,c in A[x].items():
                for z,w in B[y].items():d[z]+=c*w
            return +Counter(d)
        for x in states:assert compose(E,L,x)==compose(L,E,x)
        def apply(A,v):return {x:sum(c*v.get(y,0) for y,c in A[x].items()) for x in states}
        U=defaultdict(lambda:defaultdict(F))
        for mu,v in W.items():
            v={(1,nu):a for nu,a in v.items()}
            choices=list(addable(mu,b))
            for lam,c in choices:
                u=v
                for other,t in choices:
                    if other!=lam:
                        lu=apply(L,u);u={x:(lu[x]-t*u.get(x,0))/(c-t) for x in states}
                for x,a in u.items():U[lam][x]+=a
        W={}
        for lam,v in U.items():
            w={};energy=sum((b+1)*j-i for i,r in enumerate(lam) for j in range(r))
            ev=apply(E,v);lv=apply(L,v)
            for x in states:
                s,nu=x;p=canon(nu+(s,));a=v[x]
                assert p not in w or w[p]==a
                assert ev[x]+lv[x]==energy*a
                w[p]=a
            W[lam]=w
        for x in states:
            p=canon(x[1]+(x[0],));assert sum(v[p] for v in W.values())==int(p==(1,)*k)
        print('PASS rank',k,'marked states',len(states),'shape vectors',len(W))


if __name__=='__main__':checks()
