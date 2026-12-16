#!/usr/bin/env python3
"""Exhaustive small-instance check of the matching-deficit laws."""
from collections import Counter
from math import comb

def C(n,k):return comb(n,k) if 0<=k<=n else 0

def check_orientation(r,q,adj,L,R):
    # r=opposite clique size, q=selected clique size, matching by common indices.
    u=L.bit_count();v=R.bit_count();p=(L&R).bit_count()
    m=min(r,q);matched=(1<<m)-1
    assert p==(L&R&matched).bit_count()
    hist=Counter();unmarked=Counter();sub={}
    for S in range(1<<q):
        s=S.bit_count();d=(1<<r)-1
        for i in range(q):
            if S>>i&1:d&=adj[i]
        e=min(r,r+q-m-s)-d.bit_count()
        assert e>=0
        unmarked[s,e]+=1
        if S&R!=S:continue
        k=(L&~S).bit_count();h=(d&L).bit_count();x=k-h
        assert 0<=x<=e
        hist[s,k,h]+=1;sub[S]=x
    for s in range(v+1):
        for k in range(u+1):
            assert sum(z for (j,a,b),z in hist.items() if j==s and a==k)==C(p,u-k)*C(v-p,s-u+k)
        for d in range(1,r+1):
            assert sum(z for (j,k,h),z in hist.items() if j==s and k-h>=d)<=sum(z for (j,e),z in unmarked.items() if j==s and e>=d)
    atoms=Counter()
    for i in range(r):
        if not L>>i&1:continue
        b=int(i<q and R>>i&1);a=sum(1 for j in range(q) if R>>j&1 and j!=i and not adj[j]>>i&1)
        atoms[v,b,a]+=1
    assert sum(z for (vv,b,a),z in atoms.items() if b)==p
    assert sum(z for (vv,b,a),z in atoms.items() if not b)==u-p
    for s in range(v+1):
        lhs=sum((k-h)*z for (j,k,h),z in hist.items() if j==s)
        rhs=sum((C(v-b,s)-C(v-b-a,s))*z for (vv,b,a),z in atoms.items())
        assert lhs==rhs
    for S,e in sub.items():
        s=S.bit_count()
        if s:
            vals=[sub[S^(1<<i)]for i in range(q)if S>>i&1]
            assert sum(vals)>=(s-1)*e
            assert all(x<=e+1 for x in vals)
            for h in range(r+1):assert sum(max(0,x-h)for x in vals)>=max(0,(s-1)*e-s*h)
    return hist,atoms

def test(qmax=3):
    count=0;graphs=0
    for q in range(1,qmax+1):
        r=q+1
        optional=[(i,j)for i in range(q)for j in range(r)if i!=j]
        for code in range(1<<len(optional)):
            A=[((1<<r)-1)^(1<<i)for i in range(q)]
            for k,(i,j) in enumerate(optional):
                if code>>k&1:A[i]^=1<<j
            B=[sum(1<<i for i in range(q)if A[i]>>j&1)for j in range(r)]
            graphs+=1
            for L in range(1<<r):
                for R in range(1<<q):
                    X,K=check_orientation(r,q,A,L,R);Y,Q=check_orientation(q,r,B,R,L)
                    assert Counter({(v-b,v-b-a):z for (v,b,a),z in K.items()})==Counter({(k,h):z for (s,k,h),z in Y.items()if s==1})
                    assert Counter({(u-b,u-b-a):z for (u,b,a),z in Q.items()})==Counter({(k,h):z for (s,k,h),z in X.items()if s==1})
                    count+=1
    print('EXACT DEFICIT LAWS PASS',graphs,'cross graphs;',count,'marked neighborhood pairs')
if __name__=='__main__':
    import sys
    test(int(sys.argv[1])if len(sys.argv)>1 else 3)
