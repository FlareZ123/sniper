#!/usr/bin/env python3
"""Exact diagnostics for cubic-transfer-agent70.md; standard library only."""
from fractions import Fraction as F
from itertools import product, islice
from math import isqrt
from girth_transfer_agent70 import groups, mm, mv, scale, plus, minus, ident, iszero


def outerproj(states, zero, Q, aconst, radial):
    P=[]
    for a,b in states:
        row=[]
        for c,d in states:
            aa=F(1,Q) if aconst else int(a==c)-F(1,Q)
            bb=(int(d==zero) if b==zero else F(int(d!=zero),Q))
            if not radial: bb=int(b==d)-bb
            row.append(aa*bb)
        P.append(row)
    return P


def test_group(mod,H,add):
    z=H[0]; S=H[1:]; Q=len(S); R=Q-1; h=Q+1; states=list(product(S,H)); n=len(states)
    I=ident(n)
    E=[[int(a==c and b!=d) for c,d in states] for a,b in states]
    A=[[int(b!=z and c==b and d==a) for c,d in states] for a,b in states]
    J=[[int(add(a,b)==add(c,d)) for c,d in states] for a,b in states]
    B=minus(J,A); D0=[[int(a==c and b==d==z) for c,d in states] for a,b in states]
    M=[[int(a!=c and b==d)*(R+int(b==z)) for c,d in states] for a,b in states]
    sums={b:sum(add(x,y)==b for x,y in product(S,repeat=2)) for b in H}
    assert all(sums[b]==R+int(b==z) for b in H)
    T=mm(M,E); TE=mm(B,E)
    ps=[outerproj(states,z,Q,a,r) for a,r in [(True,True),(False,True),(True,False),(False,False)]]
    P=scale(I,0)
    for i,p in enumerate(ps):
        assert mm(p,p)==p and mm(T,p)==mm(p,T)
        for j,q in enumerate(ps):
            if i!=j: assert iszero(mm(p,q))
        P=plus(P,p)
    assert P==I
    T2=mm(T,T)
    factors=[minus(minus(T2,scale(T,R**3)),scale(I,R**3*Q**2)),
             minus(plus(T2,scale(T,R**2)),scale(I,R*Q**2)),
             plus(T,scale(I,R*R)),minus(T,scale(I,R))]
    for p,f in zip(ps,factors): assert iszero(mm(f,p))
    delta=R**4+4*R*Q**2; assert isqrt(delta)==R*R+2*R+1
    cap=[]; C0=R*R+1
    for a,b in states:
        U=add(a,b); D=sum(add(x,x)==b for x in S)
        w=C0*(R+int(b==z)-D)-2*int(U!=z and add(U,a)!=z)
        literal=0
        for x,y in product(S,repeat=2):
            if x==y or add(x,y)!=b: continue
            for c,d in product(S,repeat=2):
                t=add(c,d)
                if t!=add(a,x) and t!=add(a,y): literal+=1
        assert literal==w
        cap.append(w)
    t2=sum(add(x,x)==z for x in H); c0=F(C0)-F(2,Q); u=(h-t2)*c0; total=Q*R*c0; v=(total-u)/Q
    w=mv(ps[0],cap)
    assert w==[u if b==z else v for a,b in states]
    assert sum(cap)==Q*total
    C=[[0,Q*Q],[R,R*R]]
    cv=[Q*Q*v,R*u+R*R*v]
    assert u*cv[1]-v*cv[0]!=0
    Mp=[[R,Q+R*R],[F(R*R,Q),R*R+F(R,Q)]]
    Mn=[[-1,1],[F(1,Q),-F(1,Q)]]
    cases=0
    for aconst,mp,p in [(True,Mp,ps[0]),(False,Mn,ps[1])]:
        us=[{a:1 for a in S}] if aconst else [{a:int(a==c)-int(a==S[-1]) for a in S} for c in S[:-1]]
        for u0 in us:
            for x,y in [(1,0),(0,1),(3,-5)]:
                f=[u0[a]*(x if b==z else y) for a,b in states]
                got=mv(p,mv(TE,f)); exp=mv(mp,[x,y]); assert got==[u0[a]*exp[b!=z] for a,b in states]
                cases+=1
        assert mp[0][0]*mp[1][1]-mp[0][1]*mp[1][0]==0
        assert mm(C,mp)!=mm(mp,C)
    Jstar=mm(mm(B,D0),B); S0=minus(Jstar,B)
    Jzero=scale(plus(minus(mm(S0,S0),I),D0),F(1,Q-2))
    assert plus(Jstar,Jzero)==J and minus(plus(Jstar,Jzero),B)==A
    print(mod,'states',n,'compressed cases',cases,'cap count',sum(cap),'PASS')
    return n,cases,Q**4*R


def count_graph(H,add,edges,n):
    S=H[1:]; zero=H[0]; total=0
    for labels in product(S,repeat=len(edges)):
        w=[zero]*n
        for (u,v),a in zip(edges,labels):w[u]=add(w[u],a);w[v]=add(w[v],a)
        total+=all(w[u]!=w[v] for u,v in edges)
    return total


def lift(edges,n,p,voltages):
    return [(u*p+i,v*p+(i+t)%p) for (u,v),t in zip(edges,voltages) for i in range(p)]


if __name__=='__main__':
    # Consume the groups generator directly: its add closure refers to current mod.
    r=[test_group(*g) for g in groups()]
    for mod,H,add in islice(groups(),2):
        edges=[(0,1)]*3; base=count_graph(H,add,edges,2); el=lift(edges,2,3,[0,1,2]); assert len(set(el))==len(el)
        ans=count_graph(H,add,el,6); assert (ans-base)%3==0
        print(mod,'triple-edge base',base,'simple cubic 3-lift',ans,'mod 3 PASS')
    print('PASS',len(r),'groups;',sum(x for x,y,z in r),'states;',sum(y for x,y,z in r),'compressed basis cases;',sum(z for x,y,z in r),'literal cap labellings')
