#!/usr/bin/env python3
"""Exact aggregate construction for the missing three-extra frontier."""
from collections import Counter, defaultdict


def construct(r,a):
    assert 2<=a and 2*a<r
    g,u=divmod(r,a); d=g+2; q=r-d
    assert q>=1
    m=r+a; L=m+1; n=q*m+r; t=n+3
    # group id -> (size,start,A-block start); all A-blocks tile [0,n).
    groups={}; holes=defaultdict(Counter); A=defaultdict(Counter)
    def add(j,b,s,p):
        assert j not in groups and b>=a and 0<=s<=s+L<=t
        assert s<=p<=p+b<=s+L
        groups[j]=(b,s,p)
        for c in range(p,p+b): A[j][c]=a
    def hole(j,c,h):
        b,s,p=groups[j]
        assert s<=c<s+L and h>=0
        holes[j][c]+=h
        assert holes[j][c]<=b and sum(holes[j].values())<=b
    def F(k): return (k+3)*a//r-1
    def split(k):return F(k)==-1
    def E(k):return ('E',k)
    def EL(k):return ('early',k)
    def ER(k):return ('late',k)
    add('initial',2*a,0,0)
    add('P',r-a,2,2*a)
    for k in range(q):
        P=(k+1)*m
        if k:add(('O',k),a,k*L+2,k*m+r)
        if split(k):
            add(EL(k),a,P,P)
            add(ER(k),r-a,P+1,P+a)
        else:add(E(k),r,P-F(k),P)
    assert F(q-1)==a-2 and not split(q-1)
    hole('initial',0,a);hole('initial',1,a)
    if split(0):
        hole('P',m,a);hole('P',m+1,r-2*a);hole(ER(0),m+2,r-2*a)
        assert r-a-sum(holes[ER(0)].values())==a
    else:
        assert F(0)==0
        hole('P',m,r-a);hole(E(0),m,a)
        hole(E(0),m+1,r-2*a);hole(E(0),m+2,r-2*a)
    for k in range(1,q):
        P=(k+1)*m; O=('O',k)
        if split(k):
            assert split(k-1)
            hole(EL(k-1),P,a)
            hole(ER(k-1),P+1,k*a)
            hole(O,P+1,a)
            hole(ER(k),P+1,r-(k+2)*a)
        elif split(k-1):
            assert F(k)==0
            x=(k+3)*a-r
            assert 0<=x<a
            hole(EL(k-1),P,a);hole(E(k),P,r-a)
            hole(ER(k-1),P+1,k*a);hole(O,P+1,a);hole(E(k),P+1,a-x)
        else:
            # Both extra groups are unsplit. Same local exchange as the
            # previous reverse two-group construction, now after the split phase.
            J=list(range(P-F(k),P+1-F(k-1)))
            assert 1<=len(J)<=2 and P-a<=J[0]<=J[-1]<=P
            old=E(k-1); new=E(k)
            old_quota=r-sum(holes[old].values())
            x=(k+3)*a%r
            new_quota=r-x
            assert a+old_quota+new_quota==r*len(J)
            new_h={c:0 for c in J}
            if P in J:
                new_h[P]=min(new_quota,r-a)
                if len(J)==1: assert new_h[P]==new_quota
                else:new_h[J[0]]=new_quota-new_h[P]
            else:new_h[J[0]]=new_quota
            oq=a; pq=old_quota
            for c in J:
                hole(new,c,new_h[c]);rem=r-new_h[c]
                z=min(oq,rem);hole(O,c,z);oq-=z;rem-=z
                hole(old,c,rem);pq-=rem
            assert oq==pq==0
            # Distinct exchange partners in the new A-block that are also in O's window.
            partners=[c for c in range(P,P+min(r,k+3)) if c not in J]
            defects=[c for c in J if c<P and holes[O][c]]
            assert len(partners)>=len(defects)
            for c,cp in zip(defects,partners):
                delta=holes[O][c]
                assert not holes[new][cp] and not holes[O][cp]
                A[O][c]-=delta; A[new][c]+=delta
                A[new][cp]-=delta; A[O][cp]+=delta
    hole(E(q-1),t-1,u)
    # Complete integer certificate for the grouped-window detachment theorem.
    degree=[0]*t; ac=[0]*t
    for j,(b,s,p) in groups.items():
        assert sum(holes[j].values())==b
        assert sum(A[j].values())==a*b
        assert all(s<=c<s+L and 0<=v<=b-holes[j][c] for c,v in A[j].items())
        for c in range(s,s+L):
            z=b-holes[j][c]; x=A[j][c]
            assert 0<=x<=z
            degree[c]+=z; ac[c]+=x
    assert sum(b for b,s,p in groups.values())==n
    assert ac==[a]*n+[0]*3
    assert degree==[a]*2+[m]*(q*L)+[r]*(d+1-1)+[r-u] # tail d+1 positions
    assert all(0<=degree[c]-ac[c]<=r and (c>=2 or degree[c]==ac[c]) for c in range(t))
    assert all(degree)
    return groups,holes,A

if __name__=='__main__':
    count=0
    for r in range(5,101):
        for a in range(2,(r+1)//2):
            if r-r//a-2>=1:
                try:construct(r,a)
                except Exception:
                    print('FAIL',r,a,flush=True);raise
                count+=1
    print('passed',count)
