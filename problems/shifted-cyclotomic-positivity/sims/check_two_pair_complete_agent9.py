#!/usr/bin/env python3
"""Exact replay of two-pair branch, four new examples C>350."""
from collections import Counter
from math import gcd,lcm
from check_common_target_agent9 import semigroup,poly

# C,T,a,b,c,u,v,Q,N,representation by c,v, required branch
CASES=[
(351,320,10,64,175,31,14,341,287,(1,8),'zero'),
(371,370,10,74,159,53,6,212,297,(1,23),'other-single'),
(421,396,36,132,70,25,21,400,385,(1,15),'monoid-u'),
(625,624,48,104,50,25,3,575,622,(2,174),'monoid-w'),
]

def check(C,T,U,a,b,u,w,z,Q,N,W,Z,B):
    g=gcd(a,b);h=gcd(g,z);L=lcm(a,b)
    if W%g==0 or Z%g==0:return 'zero',0
    if W%h==0 or Z%h==0:return 'one-U',0
    assert h>1 and w%h==u%h==1
    assert Q==C-w or N==C-w
    if h==g:
        if Q==C-w:assert Q%g==0 and gcd(g,u)==1
        else:assert B%g==0 and gcd(g,w)==1
        return 'other-single',0
    J=g//h*z;F=L+J-a-b-z
    S=semigroup([a,b,z],4*C);d=min(a,b,z)
    assert U%J==0 and semigroup([a,b],C)[U]
    if Q==C-w:
        t,E=u,Q;name='monoid-u'
        if not S[W-1]:W,Z=Z,W
        s=W-1
    else:
        assert N==C-w
        t,E=w,B;name='monoid-w'
        assert B%(h*w)==0 and 3*w<=C
        if W<Z:W,Z=Z,W
        A=Z-t;assert A>0 and A%h==0
        bound=max(2*J,2*(L-A)+J)//4
        # For two large weights the proof uses the 2/4-residue construction.
        cap=W-1 if 3*min(C-W,C-Z)>C else min(W-1,bound)
        s0=next(s for s in range(cap+1) if S[s] and S[s+A])
        s=s0+(W-s0)//d*d
    assert E%h==0 and W-Z<s<=W and S[s]
    if s!=W:
        assert S[s+Z-t] and S[s+Z-t+E] and s+Z-t+E>F
    return name,1 if s==W else 3

def main():
    branches=Counter();coeffs=0;identities=0;tests=0
    for C,T,a,b,c,u,v,Q,N,rs,want in CASES:
        X=C-u;M=C-1;U=X if T==M else M
        den=[1,a,b,c,u,v];num=[C-w for w in den]
        assert T in [X,M] and all(1<w and 2*w<C for w in den[1:])
        assert T%a==T%b==U%c==U%v==Q%u==0
        assert semigroup([a,b],C)[U]
        assert sum(r*w for r,w in zip(rs,[c,v]))==N
        for m in range(2,C+1):assert sum(n%m==0 for n in num)>=sum(w%m==0 for w in den)
        gaps=[C-a,C-b,C-c,C-v];gaps.remove(Q);gaps.remove(N);W,Z=gaps
        f=poly(num,den);coeffs+=len(f);sums=[0]*len(f);prefix=0;seen=set()
        for k,r in enumerate(rs):
            if not r:continue
            w,z=(c,v) if k==0 else (v,c);B=r*w
            name,n=check(C,T,U,a,b,u,w,z,Q,N,W,Z,B)
            seen.add(name);branches[name]+=1;tests+=n
            comp=poly([T,U,Q,W,Z,B],den);coeffs+=len(comp)
            assert prefix+len(comp)<=len(f)
            for i,x in enumerate(comp):sums[prefix+i]+=x;identities+=1
            prefix+=B
        assert want in seen and sums==f
        print(C,sorted(seen),'degree',len(f)-1,'min/max',min(f),max(f))
    print('branches',dict(sorted(branches.items())),'coefficients',coeffs,'translation tests',tests,'identity additions',identities,'PASS')
if __name__=='__main__':main()
