#!/usr/bin/env python3
"""Improved maximal-light orientation interval gate, exact integer arithmetic.
Any group of mutually conflicting OR comparable light classes is a clique
for the antichain of required blocks. Use a weighted clique product rather
than an unrestricted product over all occupied light classes.
"""
from EightFactors99 import S,div,mul,ex,logup,moment2,prodj
from math import prod


def groups_greedy(n,pairs,order=0):
    light=[(i,e,a,b) for i,(d,e,a,b,q) in enumerate(pairs) if not q]
    if order==0:light.sort(key=lambda t:(-t[3],t[2]-t[3],t[1]))
    elif order==1:light.sort(key=lambda t:(t[2]-t[3],-t[3],t[1]))
    else:light.sort(key=lambda t:-t[1])
    groups=[]
    # First-fit clique cover of graph with edges on conflicts and comparability.
    for i,e,a,b in light:
        for g in groups:
            if all(e*f%n==0 or e%f==0 or f%e==0 for _,f in g):
                g.append((i,e));break
        else:groups.append([(i,e)])
    return [[i for i,_ in g] for g in groups]

def groups_chain(pairs,fac):
    # Cheap valid cover: fix all but a largest exponent coordinate.
    p,e=max(fac,key=lambda x:x[1]);groups={}
    for i,(d,f,a,b,q) in enumerate(pairs):
        if q:continue
        k=f
        while k%p==0:k//=p
        groups.setdefault(k,[]).append(i)
    return list(groups.values())

def gate_interval(n,fac,D,pairs,c,groups,lo,hi,t):
    assert 6<=lo<=hi and 2*hi<=D
    sig=bool(c);r=len(groups)+bool(c or any(q for d,e,a,b,q in pairs))
    baseL=S+(c-1)*(lo-1)*S//D if c else S
    A=F=B=S;P=(S,0,0)
    AC=FC=BC=S;P0=S;P1=0
    if c:
        u=min(S,div(S*t*(hi+1),(t-1)*D));v=min(S,div(S*(hi+1),D))
        AC+=c*u;FC+=c*div(11*v,4);BC+=c*div(9*u,2);P0+=c*u;P1+=c*u
    vals={}
    for i,(_,_,a,b,q) in enumerate(pairs):
        if q:
            delta=a-1+sig
            u=min(S,div(S*t*(hi+1),(t-1)*D));v=min(S,div(S*(hi+1),D))
        else:
            delta=a-b
            u=min(S,div(S*t*(hi+1)*b,(t-1)*D));v=min(S,div(S*(hi+1)*b,D))
        aa=mul(u,ex(lo*delta,20*D));ff=mul(div(11*v,4),ex((lo-1)*delta,20*D));dd=mul(u,ex((lo+1)*delta,D))
        bb=div(9*dd,2)
        if q:
            AC+=b*aa;FC+=b*ff;BC+=b*bb;P0+=b*dd;P1+=b*dd
        else:vals[i]=(aa,ff,bb,dd)
    for g in groups:
        aa,ff,bb,dd=map(sum,zip(*(vals[i] for i in g)))
        A=mul(A,S+aa);F=mul(F,S+ff);B=mul(B,S+bb);P=prodj(P,(S+dd,dd,0))
    A=div(mul(A,AC)*S,baseL);F=div(mul(F,FC)*S,baseL);B=div(mul(B,BC)*S,baseL)
    P=prodj(P,(P0,P1,0));mu0=div(P[1]*S,baseL);eta0=div(P[2]*S,baseL)
    a=logup(A);b=logup(B)
    f=logup(F)
    x1=19*(lo-1)*S//(20*t);x2=19*(lo+1)*S//(20*t)
    if x1<=f:return None
    V=ex(x1-f,S);W=ex(x2-f,S)
    Z=div(400*moment2(a),361)
    mu=min(mu0,div(2*(b+S),3))+r*W
    eta=min(eta0,div(4*moment2(b),9))+r*(r-1)*W
    if mu>=(lo+1)*S:return None
    near=div(D*t*Z,2*lo*(t*(D-hi+1)-D));far=div(hi*D*V,2*(D-hi+1));pair=div((D-lo)*eta*S,2*D*((lo+1)*S-mu))
    L=near+far+pair
    return L if 20*L<9*S else None

def certify(n,fac,D,pairs,c,lo,hi):
    if lo>hi:return [],0,0
    G=groups_greedy(n,pairs) if len(pairs)<=1024 else groups_chain(pairs,fac)
    # Explicit certificate of partition and clique property for greedy cover.
    assert sorted(i for g in G for i in g)==[i for i,z in enumerate(pairs) if not z[-1]]
    todo=[(lo,hi)];bad=[];success=worst=0
    while todo:
        a,b=todo.pop()
        for t in (8,6,4,12,16,24,32):
            L=gate_interval(n,fac,D,pairs,c,G,a,b,t)
            if L is not None:break
        else:
            if a==b:bad.append(a);continue
            m=(a+b)//2;todo.extend(((a,m),(m+1,b)));continue
        success+=1;worst=max(worst,L)
    return bad,success,worst
