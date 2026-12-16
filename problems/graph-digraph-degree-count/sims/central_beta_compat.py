#!/usr/bin/env python3
"""Exact lattice and soft covariance checks for central beta layers."""
import itertools as it
import random
from fractions import Fraction


def det(a):
    a=[[Fraction(x) for x in row] for row in a]; n=len(a); d=Fraction(1)
    for k in range(n):
        p=next((i for i in range(k,n) if a[i][k]),None)
        if p is None:return 0
        if p!=k:a[k],a[p]=a[p],a[k];d=-d
        v=a[k][k];d*=v
        for i in range(k+1,n):
            q=a[i][k]/v
            for j in range(k+1,n):a[i][j]-=q*a[k][j]
    return d


def degrees(n,edges,directed=False):
    a=[0]*n;b=[0]*n
    for i,j in edges:
        a[i]+=1;b[j]+=1
        if not directed:a[j]+=1;b[i]+=1
    return (a,b) if directed else a


def check(m,rng):
    # Central vertices have layer 0 and sign 0. Others have signs +/-1.
    v=[(0,0)]*3+[(l,s) for l in range(1,m+1) for s in (1,-1) for k in range(2)]
    n=len(v);E=list(it.combinations(range(n),2));F=[(i,j) for i in range(n) for j in range(n) if i!=j]
    def core(i,j):
        l,s=v[i];k,t=v[j]
        return l==k and (l==0 or s!=t)
    def base(i,j):
        l,s=v[i];k,t=v[j]
        return int(s*l+t*k>0)
    def b(d):
        return [sum(s*d[i] for i,(l,s) in enumerate(v) if l==k) for k in range(1,m+1)]
    def T(o,a):
        return ([sum(o[i] if s==1 else -a[i] for i,(l,s) in enumerate(v) if l==k) for k in range(1,m+1)],
                [sum(o[i] if s==-1 else -a[i] for i,(l,s) in enumerate(v) if l==k) for k in range(1,m+1)])
    B={e for e in E if not core(*e) and base(*e)}
    BA={e for e in F if not core(*e) and base(*e)}
    b0=b(degrees(n,B));t0=T(*degrees(n,BA,True))
    identities=cases=0
    for i,j in E:
        if core(i,j):continue
        l,s=v[i];k,t=v[j]
        pred=[]
        for cut in range(1,m+1):
            if l==0 or k==0:pred.append(int(max(l,k)>=cut))
            elif s==t:pred.append(int(l>=cut)+int(k>=cut))
            else:pred.append(int(min(l,k)<cut<=max(l,k)))
        bb=b(degrees(n,B^{(i,j)}))
        assert [-sum(bb[q]-b0[q] for q in range(c,m)) for c in range(m)]==pred
        for e in [(i,j),(j,i)]:
            tt=T(*degrees(n,BA^{e},True))
            for c in range(m):
                a=-sum(tt[0][q]-t0[0][q] for q in range(c,m))
                z=sum(tt[1][q]-t0[1][q] for q in range(c,m))
                assert a in (0,1) and z in (0,1) and a+z==pred[c]
        identities+=1
    for mask in range(1<<m):
        cuts=[j for j in range(1,m+1) if mask>>(j-1)&1]
        bounds=[0]+cuts+[m+1]
        cl={l:k for k,(a,z) in enumerate(zip(bounds,bounds[1:])) for l in range(a,z)}
        def heavy(i,j):
            l,s=v[i];k,t=v[j]
            if core(i,j):return True
            return cl[l]==cl[k] and abs(l-k)==1 and (min(l,k)==0 or s!=t)
        weak=[e for e in E if not heavy(*e)];weaka=[e for e in F if not heavy(*e)]
        for trial in range(100):
            d=[rng.randrange(n) for _ in v]
            if sum(d)%2:d[0]^=1
            X={e for e in weak if rng.randrange(2)}
            adj=[x-y for x,y in zip(d,degrees(n,X))]
            bnow=b(degrees(n,(B-set(weak))|X))
            target=b(d)
            pred=all(sum(target[q]-bnow[q] for q in range(c-1,m))==0 for c in cuts)
            direct=True
            for j,(a,z) in enumerate(zip(bounds,bounds[1:])):
                ids=[i for i,(l,s) in enumerate(v) if a<=l<z]
                direct &= sum(adj[i] for i in ids)%2==0 if j==0 else sum(v[i][1]*adj[i] for i in ids)==0
            assert pred==direct
            X={e for e in weaka if rng.randrange(2)}
            o,a=degrees(n,X,True);o=[x-y for x,y in zip(d,o)];a=[x-y for x,y in zip(d,a)]
            tt=T(*degrees(n,(BA-set(weaka))|X,True))
            tg=(target,[-x for x in target])
            pred=all(sum(tg[s][q]-tt[s][q] for q in range(c-1,m))==0 for c in cuts for s in (0,1))
            Ta=T(o,a);direct=True
            for j,(lo,hi) in enumerate(zip(bounds,bounds[1:])):
                ids=[i for i,(l,s) in enumerate(v) if lo<=l<hi]
                if j==0:direct &= sum(o[i]-a[i] for i in ids)==0
                else:direct &= all(sum(Ta[s][q-1] for q in range(lo,hi))==0 for s in (0,1))
            assert pred==direct
            cases+=2
    return identities,cases


def covcheck(m,rng):
    v=[(0,0)]+[(l,s) for l in range(1,m+1) for s in (1,-1)]
    A=[[0]*m for _ in range(m)];L=[[0]*m for _ in range(m)];D=[[0]*(2*m) for _ in range(2*m)]
    def add(M,a,w):
        for i,x in enumerate(a):
            for j,y in enumerate(a):M[i][j]+=w*x*y
    for (l,s),(k,t) in it.combinations_with_replacement(v,2):
        if l==k and (l==0 or s!=t):continue
        w=rng.choice([1,2,10,10**20])
        g=[0]*m;h=[0]*m
        if l:g[l-1]+=s;h[l-1]+=1
        if k:g[k-1]+=t;h[k-1]-=1
        add(A,g,w);add(L,h,w)
        for (u,p),(z,q) in (((l,s),(k,t)),((k,t),(l,s))):
            a=[0]*(2*m)
            if u:a[(0 if p==1 else m)+u-1]+=p
            if z:a[(m if q==1 else 0)+z-1]+=q
            add(D,a,w)
    assert det(D)==det(A)*det(L)


if __name__=="__main__":
    rng=random.Random(49116);a=b=0
    for m in range(1,6):
        x,y=check(m,rng);a+=x;b+=y;print(m,x,y)
    for m in range(1,5):
        for _ in range(100):covcheck(m,rng)
    print("total",a,b,"soft determinants",400)
