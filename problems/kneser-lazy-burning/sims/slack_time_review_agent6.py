#!/usr/bin/env python3
"""Independent exact profile replay of A45 all-positive-slack time formula.

Uses per-target recursive witness fitting, not A45's sumset algorithm.
"""
from itertools import product
from functools import lru_cache

def predicted(r,k,d):
    p=r-1
    if k==1:return 1
    a=0;b=d;H=1
    while k>2*b+1:a,b=b,p*b+d;H+=1
    ok=all(any(h*max(0,k-(m+1)*a-1)+(m-h)*max(0,k-m*a)<=(p-m)*a+d
               for m in range(h,p+1)) for h in range(1,min(p,k//(a+1))+1))
    T=2*H+(not ok)
    if r==2:assert T==1+(k-1+d-1)//d
    if r==3:assert ok==(k<=3*a+1+d//2)
    return T

def profiles(p,k):
    def go(left,i,pre):
        if i==0:yield pre+(left,);return
        for x in range(left+1):yield from go(left-x,i-1,pre+(x,))
    return tuple(go(k,p,()))

def check(r,k,d):
    p=r-1;P=profiles(p,k);caps=(k,)*p+(k+d,)
    B={tuple(k if i==j else 0 for i in range(p+1)) for j in range(p)}
    T=predicted(r,k,d)
    a=0;b=d;t=0
    while len(B)<len(P):
        W=tuple(sorted(B));t+=1
        @lru_cache(None)
        def fit(rem,num,start):
            if num==0:return True
            if sum(rem)<num*k:return False
            for j in range(start,len(W)):
                w=W[j]
                if all(x<=y for x,y in zip(w,rem)) and fit(tuple(y-x for x,y in zip(w,rem)),num-1,j):return True
            return False
        Bnew=B|{x for x in P if fit(tuple(y-z for y,z in zip(caps,x)),p,0)}
        assert len(Bnew)>len(B);B=Bnew
        if t%2==1:
            if k>2*a+1:assert all((x in B)==(max(x[:-1])<=a or max(x[:-1])>=k-a) for x in P)
            elif t>=1:assert len(B)==len(P)
        else:
            assert all((x in B)==any(all(x[i]<=a for i in range(p) if i not in J) and sum(max(0,k-x[i]-len(J)*a) for i in J)<=(p-len(J))*a+d for J in subsets(p)) for x in P)
            a,b=b,p*b+d
        assert t<=T
    assert t==T,(r,k,d,t,T)
    return len(P),T

def subsets(p):
    return (tuple(i for i in range(p) if mask>>i&1) for mask in range(1<<p))

if __name__=='__main__':
    tests=0;total=0;mx=0
    for r,K in [(2,32),(3,22),(4,9),(5,5)]:
        subtotal=0;count=0
        for k in range(1,K+1):
            for d in sorted({1,2,3,max(1,k//2),k,(r-1)*max(1,k-1)}):
                n,T=check(r,k,d);total+=n;subtotal+=n;tests+=1;count+=1;mx=max(mx,T)
        print('r',r,'PASS',count,'cases',subtotal,'profiles',flush=True)
    print('PASS',tests,'cases',total,'profiles; max propagation time',mx,flush=True)
