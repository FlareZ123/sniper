#!/usr/bin/env python3
"""Integer audits for mixed-block-multiplicity-agent91.md.

Literal full-swap graph for small profiles, and constructive reservoir/loop/
even-transfer checks for large profiles. No proof relies on the test ranges.
"""
from functools import lru_cache
from math import gcd
from random import Random


@lru_cache(None)
def comps(n, k):
    if k == 1:
        return ((n,),)
    return tuple((i,) + r for i in range(n + 1) for r in comps(n-i, k-1))


def fullswap_bad(a, b, s, m, k):
    n = s * (a+b) + m
    contents = comps(n, k)
    index = {x:i for i,x in enumerate(contents)}
    N = len(contents)
    parent = list(range(2*N))
    def root(x):
        while parent[x] != x:
            parent[x] = parent[parent[x]]
            x = parent[x]
        return x
    for i in comps(s, k):
        for j in comps(s, k):
            u = tuple(a*ii+b*jj for ii,jj in zip(i,j))
            v = tuple(b*ii+a*jj for ii,jj in zip(i,j))
            for z in comps(m,k):
                x = tuple(uu+zz for uu,zz in zip(u,z))
                y = tuple(vv+zz for vv,zz in zip(v,z))
                parent[root(index[x])] = root(N+index[y])
    return any(root(i) != root(N+i) for i in range(N))


def ceildiv(x,y):
    return -(-x//y)


def swap_bound(a,b,k):
    assert a>b>=2 and gcd(a,b)==1
    S=a+b; d=a-b; m=(k-1)*(b-1)
    H=k*S
    L=m+2*d*S+d*H+a*(H+S)
    J=max(S-1,(L-1)//b)
    T=ceildiv(L,d)
    D=(k-1)*(L+d*J+T*d*S)
    M=max(L,m+a*(k-1)*J)+D
    s0=max(ceildiv(k*M-m,S),k*(ceildiv(L,S)+d),1)
    return (s0,L,H,J,T,M)


def check_swap_construction(a,b,k,s,x):
    S=a+b;d=a-b;m=(k-1)*(b-1)
    s0,L,H,J,T,M=swap_bound(a,b,k)
    assert s>=s0 and sum(x)==s*S+m and len(x)==k

    def edge(x,h,z,rev=False):
        assert len(x)==len(h)==len(z) and sum(h)==0 and min(z)>=0
        assert sum(z)==m
        # x = a*i+b*j+z (rev: b*i+a*j+z), h=i-j
        A,B=(b,a) if rev else (a,b)
        assert all((xx-A*hh-zz)%S==0 for xx,hh,zz in zip(x,h,z))
        j=[(xx-A*hh-zz)//S for xx,hh,zz in zip(x,h,z)]
        i=[jj+hh for jj,hh in zip(j,h)]
        assert sum(i)==sum(j)==s and min(i+j)>=0
        y=[B*ii+A*jj+zz for ii,jj,zz in zip(i,j,z)]
        assert min(y)>=0 and sum(y)==sum(x)
        return y

    inva=pow(a,-1,S)
    x=list(x);r=max(range(k),key=x.__getitem__)
    frozen=[i for i in range(k) if x[i]<b]
    active=[i for i in range(k) if i not in frozen]
    assert x[r]>=M
    nsteps=0
    while any(x[i]<L for i in active):
        h=[0]*k;z=[0]*k
        for i in range(k):
            if i==r:continue
            if x[i]<L:
                z[i]=x[i]%b;h[i]=-(x[i]//b)
            else:
                h[i]=-((-inva*x[i])%S)
        z[r]=m-sum(z);h[r]=-sum(h)
        y=edge(x,h,z)
        assert all(y[i]==x[i] for i in frozen)
        assert all(y[i]>=x[i] for i in range(k) if i!=r)
        x=y;nsteps+=1
        assert nsteps<=T and x[r]>=L
    if len(active)==1:
        z=x[:];z[r]-=s*S
        assert edge(x,[0]*k,z)==x
        return nsteps,0
    mp=m-sum(x[i] for i in frozen)
    g=gcd(S,d)
    z=[0]*k
    for i in frozen:z[i]=x[i]
    for i in active:z[i]=x[i]%g
    z[r]+=m-sum(z)
    assert min(z)>=0
    period=d//g
    j=[0]*k
    for i in active:
        residue=0 if period==1 else ((x[i]-z[i])//g*pow(S//g,-1,period))%period
        j[i]=ceildiv(L,S)+(residue-ceildiv(L,S))%period
    j[r]+=s-sum(j)
    assert min(j)>=0
    loop=[S*jj+zz for jj,zz in zip(j,z)]
    assert sum(loop)==sum(x) and all((xx-yy)%d==0 for xx,yy in zip(loop,x))
    assert all(loop[i]>=L for i in active)
    assert edge(loop,[0]*k,z)==loop

    # Audit up to ten central unit transfers; the proof covers all transfers.
    delta=pow(b,-1,S)
    def transfer(x,p,q):
        base=x[:]
        def elementary(x,step,change):
            z=[0]*k
            for i in frozen:z[i]=x[i]
            z[p]=1;z[q]=mp-1
            h=[0]*k
            for i in active:
                if i!=r:h[i]=((x[i]-z[i])*inva)%S
            h[r]=-sum(h)
            y=edge(x,h,z)
            h[p]+=step;h[q]-=step
            if change:z[p]-=1;z[q]+=1
            return edge(y,h,z,True)
        coeff=0
        for _ in range(b):
            x=elementary(x,delta,True);coeff+=delta
            if coeff>=S:
                x=elementary(x,-S,False);coeff-=S
        assert coeff==1 and x[p]==base[p]+d and x[q]==base[q]-d
        assert all(x[i]==base[i] for i in range(k) if i not in (p,q))
        return x
    ntrans=0
    while x!=loop and ntrans<10:
        p=next(i for i in active if x[i]<loop[i]);q=next(i for i in active if x[i]>loop[i])
        x=transfer(x,p,q);ntrans+=1
        assert min(x[i] for i in active)>=L
    return nsteps,ntrans


def main():
    ct=0
    for k in range(2,4):
        for a in range(3,10):
            for b in range(2,a):
                g=gcd(a,b)
                if g==1:continue
                for s in range(1,4):
                    for m in range(0,min((k-1)*(a+b-1)+1,13)):
                        hmin=max(0,ceildiv(m-k*(g-1),g))
                        u=not fullswap_bad(a,b,s,m,k)
                        v=not fullswap_bad(a//g,b//g,s,hmin,k)
                        assert u==v,(a,b,s,m,k,hmin)
                        if a%b==0:
                            thresh=max((k-1)*(a-1)-b*s,k*(b-1)+1)
                            assert u==(m>=thresh)
                        ct+=1
    print("GCD/divisible literal checks:",ct,"PASS")
    rng=Random(91)
    ct=gt=et=0
    for k in range(2,7):
        for a in range(3,14):
            for b in range(2,a):
                if gcd(a,b)>1:continue
                s,L,H,J,T,M=swap_bound(a,b,k)
                n=s*(a+b)+(k-1)*(b-1)
                for trial in range(10):
                    if trial<5:
                        x=[rng.randrange(0,2*L) for _ in range(k-1)]
                        x.append(n-sum(x))
                    else:
                        cuts=sorted([0,n]+[rng.randrange(n+1) for _ in range(k-1)])
                        x=[v-u for u,v in zip(cuts,cuts[1:])]
                    rng.shuffle(x)
                    u,v=check_swap_construction(a,b,k,s,x)
                    ct+=1;gt+=u;et+=v
    print("Large constructions:",ct,"reservoir edges:",gt,"central unit transfers:",et,"PASS")


if __name__=="__main__":
    main()
