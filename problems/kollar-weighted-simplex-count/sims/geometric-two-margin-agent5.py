#!/usr/bin/env python3
"""Exact two-magnitude margin certificate; adapted from Agent 20's all-face checker."""
from math import gcd, comb
from itertools import product

def pmf(m,L,positive):
    bits=2*m+L;D=1<<bits;a=1<<(m+L);cum=0;mass=[]
    for l in range(m+L+1):
        if l==m+L and positive:a=D-cum
        mass.append(a);cum+=a
        if l<m+L:
            a,r=divmod(a*(m+l),2*(l+1));assert r==0
    return D,mass

def forms(m,k,mask):
    s=-1 if mask&2 else 1;t=-1 if mask&1 else 1
    L=2*m+12;K=2*k+12;D,A=pmf(m,L,s>0);E,B=pmf(k,K,t>0)
    groups={}
    for x,y,z in product(range(-m,L+1),range(-k,K+1),(-1,1)):
        h=(s*x,s*x+t*y,z);j=int(next(v for v in h if v)<0)
        if j:h=tuple(-v for v in h)
        q=groups.setdefault(h,[0,0]);q[j]+=A[x+m]*B[y+k]
    return 2*D*E,[(h,3*a,3*b,a+b) for h,(a,b) in sorted(groups.items())]

def dot(h,r):return sum(a*b for a,b in zip(h,r))

def check(m,k,mask):
    den,fs=forms(m,k,mask);nodes=leaves=maxdepth=0
    def rec(r,unresolved,score,depth):
        nonlocal nodes,leaves,maxdepth
        nodes+=1;maxdepth=max(maxdepth,depth);lower=score;mix=[];best=None;spread=-1
        for f in unresolved:
            h,p,n,z=f;ds=[dot(h,a) for a in r]
            lo=min(ds);hi=max(ds)
            if lo<0<hi:
                mix.append(f);mn=min(p,n,z);lower+=mn
                dif=max(p,n,z)-mn
                if dif>spread:best=ds;spread=dif
            else:
                w=p if hi>0 else n if lo<0 else z
                score+=w;lower+=w
        if 96*lower>=99*den:
            leaves+=1;return
        assert best is not None,(m,k,mask,r,score,den)
        p=best.index(max(best));n=best.index(min(best))
        v=tuple(best[p]*r[n][j]-best[n]*r[p][j] for j in range(3));g=gcd(*v);assert g>0
        v=tuple(c//g for c in v)
        rest=[a for i,a in enumerate(r) if i not in (p,n)]
        rec(rest+[r[p],v],mix,score,depth+1)
        rec(rest+[r[n],v],mix,score,depth+1)
        rec(rest+[v],mix,score,depth+1)
    es=[(1,0,0),(0,1,0),(0,0,1)]
    for f in (2,3,6,7):
        if m==k==1 and not (f&1):continue
        rec([es[i] for i in range(3) if f&(1<<(2-i))],fs,0,0)
    return nodes,leaves,maxdepth

if __name__=='__main__':
    assert 52*comb(48,24)<=3*(1<<49)
    assert 49*comb(382,191)<=1<<383
    count=nodes=leaves=maxdepth=0
    for m,k,mask in product(range(1,24),range(1,24),range(4)):
        n,l,d=check(m,k,mask);count+=1;nodes+=n;leaves+=l;maxdepth=max(maxdepth,d)
    print(count,'PASS',nodes,'nodes',leaves,'leaves',maxdepth,'maximum depth',flush=True)
    assert (count,nodes,leaves,maxdepth)==(2116,10463,9794,7)
