#!/usr/bin/env python3
"""Literal graph and hyperplane diagnostics for the new zero-rank count."""
from collections import Counter
from random import Random
from test_radical143 import rank,all_graph_intersections,all_forms,restriction_rank,null_basis,dot,apply
from hyperplane_zero117 import hyper_fixed

def transpose(h):
    d=len(h)
    return [sum(((h[i]>>k)&1)<<i for i in range(d)) for k in range(d)]

def mat_on(h,basis):
    return [sum(dot(x,apply(h,y))<<j for j,y in enumerate(basis)) for x in basis]

def in_span(x,basis):return rank(basis+[x])==rank(basis)

def swap(x,m):return ((x&((1<<m)-1))<<m)|(x>>m)

def test(maxn=4,samples=60):
    rng=Random(11720261215);checked=0;hyperplanes=0
    for n in range(1,maxn+1):
        for r in range(n+1):
            for m in range(n-r+1):
                d=r+2*m
                if not d:continue
                omega=[0]*r+[1<<(r+m+i) for i in range(m)]+[1<<(r+i) for i in range(m)]
                Ks=Counter(tuple(K) for K in all_graph_intersections(n,m,r))
                for h in all_forms(d,omega,rng,samples if n>=3 else 1000):
                    a=d-rank(h);s0=r-rank(h[:r]);C=[v&((1<<r)-1) for v in h[:r]];c=rank(C)
                    qr=sum(((h[i]>>i)&1)<<i for i in range(r));alt=not qr
                    vals=Counter()
                    for K,cnt in Ks.items():
                        if restriction_rank(h,K)==0:vals[len(K)]+=cnt
                    for t in range(min(n,m+r)+1):
                        bd=hyper_fixed(n,d,r,t,a,s0,c,alt)
                        assert vals[t]<=bd,('bound',n,d,r,t,h,a,s0,c,alt,vals[t],bd)
                        checked+=1
                    ht=transpose(h);E=null_basis(h,d);Ep=null_basis(ht,d)
                    P=[e>>r for e in E];PP=[e>>r for e in Ep];Z=[]
                    for kr in null_basis(C,r):
                        row=0
                        for i in range(r):
                            if kr>>i&1:row^=h[i]
                        Z.append(swap(row>>r,m))
                    assert rank(Z)==r-s0-c
                    for tail in range(1<<(2*m)):
                        q=qr|(tail<<r)
                        if not q:continue
                        H=null_basis([q],d);hh=mat_on(h,H);hht=transpose(hh)
                        om=[x^y for x,y in zip(hh,hht)]
                        Rb=null_basis(om,d-1);ch=rank(mat_on(hh,Rb))
                        ah=d-1-rank(hh);sh=d-1-rank(hh+hht)
                        u=any(dot(q,e) for e in E);v=any(dot(q,e) for e in Ep)
                        if u and v:assert ah==a-1
                        elif u or v:assert ah==a
                        else:assert ah in (a,a+1)
                        if not alt:
                            assert len(Rb)==r-1 and ch==c-2+(c%2)
                            assert s0<=sh<=s0+(c%2==0)
                            if sh>s0:assert not u and not v and ah==a+1
                        else:
                            ss=swap(tail,m)
                            inz=in_span(ss,Z);inp=in_span(ss,P);inpp=in_span(ss,PP)
                            assert inp and inz==True if inp and inpp else True
                            assert sh==s0+inz+(inp or inpp),('common',h,q,sh,s0,inz,inp,inpp)
                            svec=ss<<r;qs=dot(svec,apply(h,svec))
                            zperp=all(dot(swap(ss,m),zz)==0 for zz in Z)
                            assert len(Rb)==r+1 and ch==(c+qs if zperp else c+2),('radical',h,q,ch,c,qs,zperp)
                        hyperplanes+=1
        print('PASS n',n,'cumulative graph cases',checked,'literal hyperplanes',hyperplanes,flush=True)

if __name__=='__main__':test()
