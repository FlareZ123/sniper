#!/usr/bin/env python3
"""Independent exact t21 fiber checks and saturated superincreasing support vertices."""
from collections import Counter
from fractions import Fraction as Q
from itertools import combinations
from math import comb


def fiber(w,n):
    if len(w)==1:
        if n%w[0]==0:yield (n//w[0],)
        return
    for a in range(n//w[-1]+1):
        for p in fiber(w[:-1],n-a*w[-1]):yield p+(a,)


def barycentric(cols,x):
    # Full-column-rank linear system, with affine-sum row.
    a=[[Q(c[i]) for c in cols]+[Q(x[i])] for i in range(len(x))]
    a.append([Q(1)]*(len(cols)+1))
    r=0
    for j in range(len(cols)):
        i=next((i for i in range(r,len(a)) if a[i][j]),None)
        if i is None:return None
        a[r],a[i]=a[i],a[r]
        v=a[r][j];a[r]=[q/v for q in a[r]]
        for i in range(len(a)):
            if i!=r and a[i][j]:
                v=a[i][j];a[i]=[u-v*w for u,w in zip(a[i],a[r])]
        r+=1
    if any(row[-1] for row in a[r:]):return None
    return tuple(a[i][-1] for i in range(r))


def t21():
    w=(7,17,20,25,31);x=(1,)*5
    v=[(1,0,0,0,3),(1,4,0,1,0),(0,0,0,4,0),(0,0,5,0,0),(9,1,1,0,0)]
    z=tuple(6*a-2*b-c-d-e for a,b,c,d,e in zip(x,*v[:4]))
    assert z==(3,2,1,1,0)
    assert barycentric(v,x)==tuple(Q(c,21) for c in (7,5,4,4,1))
    assert barycentric(v,z)==tuple(Q(c,7) for c in (0,3,1,1,2))
    v2=v[:4]+[z]
    assert barycentric(v2,x)==tuple(Q(c,6) for c in (2,1,1,1,1))
    pts=list(fiber(w,100));assert len(pts)==12
    def inside(cols):return {p for p in pts if (q:=barycentric(cols,p)) is not None and min(q)>=0}
    assert inside(v)==set(v+[x,z]);assert inside(v2)==set(v2+[x])
    others=[p for p in pts if p!=x];checks=0
    for k in range(1,5):
        for cols in combinations(others,k):
            q=barycentric(cols,x);assert q is None or min(q)<=0;checks+=1
    print('t21 PASS fiber',len(pts),'old/new simplex',len(inside(v)),len(inside(v2)),'shorter subsets',checks)


def collision(parts):
    B=1
    for w,m in sorted(parts.items()):
        if m<=0:continue
        joined=B
        for i in range(1,m+1):
            shift=B<<(i*w)
            if shift&joined:return True
            joined|=shift
        B=joined
    return False


def family(maxn):
    def go(p,s):
        yield p
        for w in range(s+1,min(s+p[-1],maxn-s)+1):yield from go(p+(w,),s+w)
    yield from go((1,),1)


def check_family(maxn=130):
    cnt=Counter();reverse=0;saturated=0
    for w in family(maxn):
        cnt[sum(w)]+=1;s=0;diff={0}
        for i,a in enumerate(w):
            assert a>s
            if i:assert a<=s+w[i-1]
            diff={z+c*a for z in diff for c in (-1,0,1)};s+=a
            assert len(diff)==2*s+1 and min(diff)==-s and max(diff)==s
        base=Counter(w);assert not collision(base)
        for i,a in enumerate(w):
            if i+1<len(w):
                plus=base.copy();plus[a]+=1;assert collision(plus);saturated+=1
            rest=base.copy();del rest[a]
            for u in range(1,a):
                if a%u==0 and u not in rest:
                    p=rest.copy();p[u]+=a//u;assert collision(p),(w,a,u);reverse+=1
            for u in range(1,(a+1)//2):
                v=a-u
                if u in rest and v in rest:continue
                p=rest.copy();p[u]+=1;p[v]+=1
                assert collision(p),(w,a,u,v);reverse+=1
    assert all(cnt[n]>0 for n in range(63,maxn+1))
    print('support family PASS',sum(cnt.values()),'members through',maxn,';',reverse,'inverse merges;',saturated,'multiplicity saturations')
    print('family counts',[(n,cnt[n]) for n in (1,3,7,8,15,21,31,52,63,100,168,250,300) if n<=maxn])

if __name__=='__main__':t21();check_family()
