#!/usr/bin/env python3
"""Finite regression for the analytic p=4,5 two-level phase theorem."""
from itertools import accumulate

def compositions(n,k):
    if k==1:
        yield (n,);return
    for a in range(n+1):
        for b in compositions(n-a,k-1):yield (a,)+b

def potential(m):
    d=len(m)-1; A=[0,0]+list(accumulate(reversed(m[2:])))
    return max(m[0]-1,max(m[0]+m[1]+A[h]-h-1 for h in range(1,d+1)))

def admissible(p,m):
    d=len(m)-1;q=d-1;R,P=m[:2];H=[0]+list(m[2:])
    if p==4:return True
    if d==5:return 0<R+H[2]+H[4]<q
    return max(H[2]+H[d-1],P+H[1],R+H[d-1],H[3])<q

def strategy(p,m):
    d=len(m)-1; q=d-1;R,P=m[:2];H=[0]+list(m[2:]);A=[0,0]+list(accumulate(reversed(H[1:])))
    t=max([0]+[A[j]-j+2 for j in range(2,d-p+3)])
    if p==5 and t==0:
        if R+P+H[1]+H[2]==0:t=1
        elif d>=6 and P+H[1]==q-1 and H[d-2]==1:t=1
    assert H[d-1]<=t<=sum(H[p-1:]),(p,d,m,t)
    s=[0]*d;left=t
    for r in range(d-1,p-2,-1):
        s[r]=min(left,H[r]);left-=s[r]
    assert left==0
    a=[0]*(d+1);b=[0]*(d+1)
    a[0]=P;a[1]=t
    a[2]=b[2]=R
    a[3]=H[1];b[3]=H[1]+P
    a[4]=H[2];b[4]=H[2]+t
    for r in range(3,d-1):a[r+2]=b[r+2]=H[r]-s[r]
    assert sum(a)==sum(b)==q
    return tuple(a),tuple(b)

def verify(p,d):
    n=0
    for m in compositions(d-1,d+1):
        if not admissible(p,m):continue
        a,b=strategy(p,m);Phi=potential(m)
        assert admissible(p,a) and admissible(p,b),(p,d,m,a,b)
        assert potential(b)<=0,(p,d,m,b,potential(b))
        assert m[0]-1+potential(a)<=Phi,(p,d,m,a,potential(a),Phi)
        assert m[0]+m[1]<=2+Phi
        if m[1]==0:assert m[0]<=1+Phi
        n+=1
    for i in range(d-1):
        m=(0,0)+tuple(sum(abs(i-j)+1==r for j in range(d-1)) for r in range(1,d))
        assert admissible(p,m) and potential(m)==-1,(p,d,i,m)
    print(f'p={p}, d={d}: {n} admissible vectors and {d-1} path initial states passed',flush=True)
if __name__=='__main__':
    import sys
    p=int(sys.argv[1])
    for d in map(int,sys.argv[2:] or range(p,12)):verify(p,d)
