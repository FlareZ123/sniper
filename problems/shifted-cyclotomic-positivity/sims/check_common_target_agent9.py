#!/usr/bin/env python3
"""Exact witnesses for the common-target closure (all outside C<=350 census)."""
from collections import Counter
from math import gcd,lcm
from itertools import combinations

# C,T,a,b,c,u,v, Q,N, representation of N by a,b,v, desired selected index
CASES = [
 (1501,1500,100,375,285,76,6,1216,1495,(1,1,170),2,'I(b)'),
 (1504,1440,45,144,501,64,160,1344,1459,(15,1,4),2,'I(a)'),
 (1681,1680,48,105,556,13,30,1651,1125,(5,1,26),0,'II'),
 (1711,1710,171,190,88,39,18,1521,1623,(1,3,49),1,'III(a)'),
 (1891,1890,70,189,244,183,18,1647,1821,(3,1,79),0,'III(b)'),
]

def semigroup(ws,n):
    s=bytearray(n+1);s[0]=1
    for w in ws:
        for k in range(w,n+1): s[k]|=s[k-w]
    return s

def poly(nums,dens):
    degree=sum(nums)-sum(dens)
    assert degree>=0
    bound=degree+max(nums+dens)+1
    f=[0]*(bound+1);f[0]=1
    for w in dens:
        for i in range(w,bound+1):f[i]+=f[i-w]
    for w in nums:
        for i in range(bound,w-1,-1):f[i]-=f[i-w]
    assert all(x>=0 for x in f) and not any(f[degree+1:])
    return f[:degree+1]

def increments(g,R,boxes):
    gs=[g]
    for w,B in boxes:
        assert B%gs[-1]==0
        gs.append(gcd(gs[-1],w))
    assert R%gs[-1]==0
    ds={0}
    for i in range(len(boxes)-1,-1,-1):
        w,B=boxes[i];G,h=gs[i:i+2];m=G//h
        out=set()
        for D in ds:
            assert (R-D)%h==0
            r=0 if m==1 else ((R-D)//h*pow(w//h,-1,m))%m
            out.add(D+r*w)
            if r:out.add(D+r*w-B)
        ds=out
    return ds

def check_component(C,T,U,p,q,c,u,w,Q,N,W,Z,B):
    g=gcd(p,q);L=lcm(p,q)
    boxes=[(c,U),(u,Q),(w,B)]
    if W%g==0 or Z%g==0:return 'zero',0
    if any(E%g==0 and (W%gcd(g,t)==0 or Z%gcd(g,t)==0) for t,E in boxes):return 'one',0
    S=semigroup([p,q],4*C)
    if U%g==0 and 1<gcd(g,c)<g:
        h=gcd(g,c);assert S[U]
        if Q==C-w:
            name,t,E='I(a)',u,Q
        else:
            assert N==C-w and gcd(g,w)==1
            name,t,E='I(b)',w,B
        z=c;total=U
    elif B%g==0 and 1<gcd(g,w)<g:
        h=gcd(g,w);assert N==C-c
        if (C-Z) not in [p,q]:W,Z=Z,W
        assert (C-Z) in [p,q]
        J1=g//h*w;J2=h*c
        assert B%J1==U%J2==0
        ds=increments(g,Z,[(w,J1),(c,J2)])
        assert max(ds)<=max(c,J1-w-(h-1)*c)
        assert W+Z+max(p,q)-L>=max(ds)
        s=W//min(p,q)*min(p,q)
        if S[W]:return 'II',1
        assert s<W and W-s<Z and S[s] and all(S[s+Z-D] for D in ds)
        return 'II',1+len(ds)
    else:
        h=gcd(g,u);assert Q%g==0 and 1<h<g and T==C-1
        assert B%g!=0 and S[Q]
        assert sorted([W,Z])==sorted([C-p,C-q])
        assert sorted([Q,N])==sorted([C-c,C-w])
        name,t,E=('III(a)' if Q==C-w else 'III(b)'),w,B
        z=u;total=Q
    assert E%h==0 and t%h==W%h==Z%h==1
    J=g//h*z;assert total%J==0 and S[total]
    F=L+J-p-q-z
    S=semigroup([p,q,z],4*C)
    d=min(p,q,z)
    if name in ['I(a)','III(a)']:
        if not S[W-1]:W,Z=Z,W
        s=W-1;assert S[s]
    elif name=='I(b)' and min(C-W,C-Z)>C/3:
        if 2*(C-W)!=C-1:W,Z=Z,W
        s=W-1;assert S[s]
    else:
        if W<Z:W,Z=Z,W
        A=Z-t;assert A>0 and A%h==0
        # exact signed-difference bound
        bound=max(2*J,2*(L-A)+J)//4
        s0=next(s for s in range(min(bound,W-1)+1) if S[s] and S[s+A])
        s=s0+(W-s0)//d*d
    assert W-Z<s<=W and S[s]
    if s!=W:
        assert S[s+Z-t] and S[s+Z-t+E]
        assert s+Z-t+E>F
    return name,1 if s==W else 3

def main():
    branches=Counter();coeffs=0;translations=0;identities=0
    for C,T,a,b,c,u,v,Q,N,rs,k,want in CASES:
        M=C-1;X=C-u;U=X if T==M else M
        ws=[1,a,b,c,u,v];nums=[C-w for w in ws]
        assert all(1<w and 2*w<C for w in ws[1:])
        assert T%a==T%b==T%v==U%c==Q%u==0
        assert sum(r*w for r,w in zip(rs,[a,b,v]))==N
        s=semigroup([a,b,c],C)
        assert sum(s[n] for n in nums)==2 and s[M] and s[X]
        for p,q in combinations(ws[1:],2):
            s=semigroup([p,q],C)
            assert sum(s[n] for n in nums)>=2
        for m in range(2,C+1):assert sum(n%m==0 for n in nums)>=sum(w%m==0 for w in ws)
        gaps=[C-a,C-b,C-c,C-v];gaps.remove(Q);gaps.remove(N);W,Z=gaps
        f=poly(nums,ws);coeffs+=len(f);sums=[0]*len(f);prefix=0
        for j,r in enumerate(rs):
            if not r:continue
            cs=[a,b,v];w=cs.pop(j);p,q=cs;B=r*w
            name,n=check_component(C,T,U,p,q,c,u,w,Q,N,W,Z,B)
            branches[name]+=1;translations+=n
            if j==k:assert name==want,(name,want)
            component=poly([T,U,Q,W,Z,B],ws);coeffs+=len(component)
            assert prefix+len(component)<=len(f)
            for i,x in enumerate(component):sums[prefix+i]+=x;identities+=1
            prefix+=B
        assert sums==f
        print(C,want,'degree',len(f)-1,'min/max',min(f),max(f))
    print('branches',dict(sorted(branches.items())),'coefficients',coeffs,'translation tests',translations,'identity additions',identities,'PASS')
if __name__=='__main__':main()
