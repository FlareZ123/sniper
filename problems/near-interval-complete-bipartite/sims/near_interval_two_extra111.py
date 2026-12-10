#!/usr/bin/env python3
"""Column-palette certificates for the exact first-two-extra thresholds.
The two extreme color vertices may be identified for s=2. The resulting
bipartite graph has maximum degree m; Konig supplies proper row labels.
"""
from collections import Counter

def palettes(m,n,s):
    q,r=divmod(n,m);d=r-q;a=m-r;L=m+1;H=d+s
    assert d>0 and s in (1,2)
    assert (s==1 and d*a<=r) or (s==2 and r<d*a<=min(2*r,m))
    slack=s*r-d*a
    assert 0<=slack<r
    S=[(k+1)*m+r for k in range(q)]
    C=[z//r for z in S];v=[L-c for c in C]
    assert v[-1]==H
    x=[S[k]-r*C[k] if k+1<q else 0 for k in range(q)]
    out=[];forwarded=[]
    for k in range(q):
        ordinary=([k*L]*r if k==0 else [])+[k*L+1]*a
        extra=[k*L+v[k]]*r
        own=ordinary+forwarded+extra[:r-x[k]]
        hi=v[k-1] if k else L
        holes=[k*L+j for j in range(v[k],hi) for _ in range(r)]
        assert len(own)-len(holes)==(slack if k==q-1 else 0)
        if k==q-1:
            holes += [n+s-1]*slack
        for start,hole in zip(own,holes):
            assert start<=hole<start+L
            out.append(tuple(c for c in range(start,start+L) if c!=hole))
        forwarded=extra[r-x[k]:]
    assert not forwarded and len(out)==n
    return out

def check(m,n,s):
    P=palettes(m,n,s);cnt=Counter(c for p in P for c in p)
    assert all(len(p)==m and len(set(p))==m and max(p)-min(p)<=m for p in P)
    assert min(cnt)==0 and max(cnt)==n+s-1 and len(cnt)==n+s
    assert max(cnt.values())<=m
    if s==2:
        assert cnt[0]+cnt[n+s-1]<=m
        assert all(not(0 in p and n+s-1 in p) for p in P)
    return True

if __name__=='__main__':
    cases=[0,0]
    for m in range(1,41):
        for q in range(1,m):
            for r in range(q+1,m):
                d=r-q;a=m-r
                s=1 if d*a<=r else 2 if d*a<=min(2*r,m) else None
                if s:
                    assert check(m,q*m+r,s)
                    cases[s-1]+=1
    print('PASS',cases,'parameter pairs for s=1,2 (m<=40)')
