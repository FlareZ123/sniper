#!/usr/bin/env python3
"""Finite regression for all-p phase proof (analytic theorem is not finite)."""
from itertools import accumulate

def comps(n,k):
    if k==1:
        yield(n,);return
    for a in range(n+1):
        for b in comps(n-a,k-1):yield(a,)+b

def pot(m):
    return max(s-j-1 for j,s in enumerate(accumulate(m)))

def forbidden(d,B):
    return ([{i,j} for i in range(B+1) for j in range(i+2,B+1,2)]
            +[{j,d-k} for j in range(1,B+1) for k in range(j) if (j-k)%2]
            +[{d-B}])

def admissible(d,p,m):
    if p%2==0:return True
    B=p//2
    if d==p:return sum(m[::2])>0 and sum(m[1::2])>0
    s={i for i,v in enumerate(m) if v}
    return not any(s<=f for f in forbidden(d,B))

def transition(d,p,m,t):
    B=p//2;Q=sum(m);L=d-p+B
    a=[0]*(d+1);b=[0]*(d+1)
    a[d]+=m[0];b[d]+=m[0]
    for j in range(1,B):
        a[j-1]+=m[j];b[d-j]+=m[j]
    a[B-1]+=t;b[d-B]+=t
    for j in range(B,d+1):
        x=min(t,m[j]) if j<=L else 0;t-=x
        a[j-1]+=m[j]-x;b[j-1]+=m[j]-x
    assert t==0 and sum(a)==sum(b)==Q
    return tuple(a),tuple(b)

def strategy(d,p,m):
    B=p//2;L=d-p+B;A=list(accumulate(m[B:]));E=A[L-B]
    t=max([0]+[A[j-B]-j+B for j in range(B,L+1)])
    M=pot(m)-m[0]+1;S=sum(m[1:B])
    a,b=transition(d,p,m,t)
    if p%2 and (pot(b)>0 or not admissible(d,p,a) or not admissible(d,p,b)):
        assert t==0 and d>p,(d,p,m,t)
        t=1
        a,b=transition(d,p,m,t)
    assert m[B]<=t<=E and t<=M-S+B,(d,p,m,t,E,M,S)
    assert admissible(d,p,a) and admissible(d,p,b),(d,p,m,t,a,b)
    assert pot(b)<=0 and m[0]-1+pot(a)<=pot(m),(d,p,m,t,a,b)
    return a,b

def verify(d,p):
    B=p//2;Q=d-B+1;N=0
    for m in comps(Q,d+1):
        if not admissible(d,p,m):continue
        strategy(d,p,m);N+=1
        for h in range(B):
            if sum(m[h+1:B])==0:
                assert sum(m[:B])<=h+1+pot(m)
    for i in range(Q):
        m=[0]*(d+1)
        for j in range(Q):m[d-abs(i-j)]+=1
        assert admissible(d,p,m) and pot(m)==-1,(d,p,i,m)
    print(f'p={p}, d={d}: {N} admissible vectors; {Q} path vectors pass',flush=True)
    return N
if __name__=='__main__':
    import sys
    n=0
    D=int(sys.argv[1]) if len(sys.argv)>1 else 11
    for d in range(4,D+1):
        for p in range(4,d+1):n+=verify(d,p)
    print('total',n)
