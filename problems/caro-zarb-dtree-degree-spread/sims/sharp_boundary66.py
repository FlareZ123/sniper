"""Boundary-sensitive d-tree spread certificates; use A47's Hall routine."""
from collections import Counter, defaultdict
from fractions import Fraction
from degree_transfer47 import hall_permutation


def spread(vals,h):
    a=sorted(vals); j=0; best=0
    for i,x in enumerate(a):
        while x-a[j]>=h: j+=1
        best=max(best,i-j+1)
    return best


def pack(L,s,h):
    return [h*(i//s) for i in range(L)]


def min_s(L,h,total,cap=None):
    lo,hi=1,L
    while lo<hi:
        m=(lo+hi)//2; p=pack(L,m,h)
        if sum(p)<=total and (cap is None or p[-1]<=cap): hi=m
        else: lo=m+1
    return lo


def lifetimes(d,L,h,s):
    p=pack(L,s,h); S=d*L; P=sum(p)
    assert P<=S
    if p[-1]>L:
        p[-1]+=S-P
        return p,None
    q=[L-x for x in reversed(p)]
    assert all(x<=y for x,y in zip(p,q))
    Q=sum(q)
    if S>Q:
        q[-1]+=S-Q
        return q,S-Q
    left=S-P
    for i in range(L-1,-1,-1):
        add=min(left,q[i]-p[i]);p[i]+=add;left-=add
    assert left==0
    return p,0


def periodic(ells,d):
    L=len(ells); buckets=defaultdict(list)
    for ell in ells: buckets[ell%L].append(ell)
    perm=hall_permutation(ells)
    v=[buckets[(j-i)%L].pop() for i,j in enumerate(perm)]
    assert Counter(v)==Counter(ells)
    # Count strict persistence over each possible seam; average is exact.
    persistence=[]
    for r in range(L):
        w=v[r:]+v[:r]
        persistence.append(sum(i+w[i%L]>=L for i in range(-max(w),0)))
    assert sum(persistence)==sum(max(0,x-L) for x in v)
    r=min(range(L),key=lambda j:persistence[j]); w=v[r:]+v[:r]
    active={i for i in range(-max(w),0) if i+w[i%L]>=0}
    assert len(active)==d
    initial=active.copy(); adj={i:initial-{i} for i in initial}
    for i in range(L):
        assert len(active)==d
        assert all(active-{j}<=adj[j] for j in active)
        adj[i]=active.copy()
        for j in active: adj[j].add(i)
        active={j for j in active|{i} if j+w[j%L]>i}
    assert len(active)==d
    assert len(adj)==L+d and sum(map(len,adj.values()))==d*(2*L+d-1)
    a=[len(adj[i])-d for i in initial]
    b=[len(adj[i])-d for i in range(L) if i in active]
    c=[len(adj[i])-d for i in range(L) if i not in active]
    assert all(len(adj[i])-d==min(w[i],L-1-i) for i in range(L))
    assert len(b)==len(set(b))
    assert all(len(adj[i])-d==min(i+w[i%L],L-1) for i in initial)
    p=persistence[r]
    aa=a.copy()
    for _ in range(p): aa.remove(L-1)
    assert len(aa)==len(set(aa))
    assert Counter(c)<=Counter(w)
    return a,b,c,p


def upper_case(d,L,h,s,cap_required=False):
    e,deficit=lifetimes(d,L,h,s)
    assert sum(e)==d*L and min(e)>=0 and spread(e,h)<=s
    if cap_required: assert deficit==0
    if deficit is not None: assert sum(max(0,x-L) for x in e)==deficit
    a,b,c,p=periodic(e,d)
    val=spread(a+b+c,h)
    assert val<=s+d+min(d,h)
    assert p<=sum(max(0,x-L) for x in e)//L
    assert val<=s+min(d,h)+min(d,h+p)
    return val


def lower_witness(d,q,h):
    L=d//q; extra=d-q*L
    # Complement edges run from addition t to columns j<t in group t%q.
    loads=[0]*d
    for t in range(L):
        for j in range(t): loads[(t%q)*L+j]+=1
    vals=loads+list(range(L))
    assert sum(vals)==L*(L-1)
    assert max(Counter(loads[:q*L]).values())<=q*q
    s=spread(vals,h)
    assert s<=h*(q*q+1)+extra
    return d-L+2-s


def test():
    count=0; caps=0; maxgap=0
    for d in range(1,17):
        for L in range(1,65):
            for h in sorted({1,2,3,d,max(1,d-1),d+1,2*d,2*d+1}):
                n=d+L
                m=min_s(n,h,d*(L-1),L-1)
                s0=min_s(L,h,d*L)
                t=max(1,(2*d+h-1)//h)
                alpha=Fraction(2*(t*h-d),h*t*(t+1))
                delta=Fraction(2*d*(t*h+1),h*t*(t+1))
                assert s0==(alpha*L).__ceil__()
                assert m-s0>=delta.__floor__()
                assert s0<=m
                v=upper_case(d,L,h,s0,L>=2*d+h)
                assert v-m<=d+min(d,h)
                if L>=2*d+h:
                    assert v-m<=2*min(d,h)-delta.__floor__()
                    caps+=1
                if L>=2*d:
                    z=upper_case(d,L,h,min(m,L),True)
                    assert z-m<=2*min(d,h)
                count+=1; maxgap=max(maxgap,v-m)
    print('upper PASS',count,'parameter triples;',caps,'refined capped cases; max observed gap',maxgap)
    count=0
    for d in range(1,151):
        for q in range(1,min(d,20)+1):
            for h in (1,2,3,max(1,d//10)):
                lower_witness(d,q,h);count+=1
    print('lower PASS',count,'parameter triples')

if __name__=='__main__':test()
