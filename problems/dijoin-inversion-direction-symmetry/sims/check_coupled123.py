#!/usr/bin/env python3
"""Independent literal verification of the full joint radical-vector profile."""
from collections import Counter
from random import Random
from checkradical142 import all_forms,all_iso,form,symp
from polar import rank,null_basis
from coupled_radical123 import profiles,cross_profile,coupled_count
from kernelradical142 import kernel_count

def basis(vectors):
    out={}
    for v in vectors:
        while v:
            i=v.bit_length()-1
            if i in out:v^=out[i]
            else:out[i]=v;break
    return list(out.values())

def span(B):
    S={0}
    for v in B:S|={v^u for u in S}
    return S

def restr(H,B):
    return [sum(form(x,y,H)<<j for j,y in enumerate(B)) for x in B]

def meta(H):
    d=len(H);P=[row^sum(((x>>i)&1)<<j for j,x in enumerate(H)) for i,row in enumerate(H)]
    R=null_basis(P,d); r=len(R); h=d-rank(H); c=r-rank([sum(form(x,1<<i,H)<<i for i in range(d)) for x in R]); k=r-rank(restr(H,R))
    return r,h,c,k,R

def run():
    checks=trans=states=0
    rng=Random(123142)
    for d in range(1,7):
        for m in range(d//2+1):
            r=d-2*m; Bs=all_iso(m,r)
            for H in all_forms(m,r,random_count=50):
                rr,h,c,k,R=meta(H); assert r==rr
                C=span(null_basis(H,d)); K0=[v for v in span(R) if all(not form(v,w,H) for w in R)]
                # Standard polar basis means the symplectic complement is the first 2m coordinates.
                P={sum(form(v,1<<((i+m)%(2*m)),H)<<i for i in range(2*m)) for v in K0} if m else {0}
                mask=(1<<(2*m))-1
                E={v&mask for v in C}
                Pr={p for p in P if all(not symp(p,q,m) for q in P)}
                rho=len(Pr).bit_length()-1;j=len(P&E).bit_length()-1
                R1=[]; cur=basis(K0); nr=len(cur)
                for v in R:
                    if len(basis(cur+[v]))>nr+len(R1):cur.append(v);R1.append(v)
                # Each p can be made h-orthogonal to R1 uniquely by adding an R1 vector.
                Q={}
                for p in Pr:
                    u=next(p^z for z in span(R1) if all(not form(p^z,w,H) for w in R1))
                    Q[p]=form(u,u,H)
                assert all(Q[p^q]==(Q[p]^Q[q]) for p in Pr for q in Pr)
                tau=int(any(Q.values()))
                assert (rho,tau,j) in profiles(m,r,h,c,k),(H,m,r,h,c,k,rho,tau,j)
                expect=Counter({(cc,kk):cnt for cc,kk,cnt in cross_profile(c,k,rho,tau,j)})
                actual=Counter()
                for v in K0:
                    if v in C:continue
                    Z=[u for u in range(1<<d) if not form(v,u,H)]
                    B=basis([v]); W=[]
                    for u in Z:
                        if len(basis(B+[u]))>len(B):B.append(u);W.append(u)
                    Hr=restr(H,W); r2,h2,c2,k2,_=meta(Hr)
                    assert r2==r and h2==h
                    actual[c2,k2]+=1;trans+=1
                assert expect==actual,(m,r,H,expect,actual)
                counts=Counter()
                for a,b,B in Bs:counts[a,b,rank(restr(H,B))]+=1
                for a in range(r+1):
                    for b in range(m+1):
                        s=0
                        for cap in range(a+b+1):
                            s+=counts[a,b,cap]; old=kernel_count(m,r,h,c,k,a,b,cap);new=coupled_count(m,r,h,c,k,a,b,cap)
                            assert s<=new<=old,(m,r,H,a,b,cap,s,new,old)
                            states+=1
                checks+=1
            print('d',d,'m',m,'forms',checks,'cross transitions',trans,'restriction bounds',states,flush=True)
    print('PASS',checks,trans,states)
if __name__=='__main__':run()
