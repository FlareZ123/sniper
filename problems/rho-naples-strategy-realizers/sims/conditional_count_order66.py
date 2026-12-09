"""Exact two-colour ordinary-union stochastic order, NOT path-edge order.

python conditional_count_order66.py 45
python conditional_count_order66.py --random 2500

An increasing subset of the count grid is a nonincreasing sequence of column
thresholds. Suffix-min dynamic programming checks every such subset at once.
"""
from math import comb
from functools import lru_cache
import random
import sys

@lru_cache(None)
def rooted(q,n): # n nonroots
    return 1 if n==0 else q*(q+n)**(n-1)

@lru_cache(None)
def bad(a,i,j):
    if i==j==0:return 1
    if j==0:return 0
    return a*(a+j)**(j-1) if i==0 else a*j*(i+j)**(i-1)*(a+i+j)**(j-1)

def law(q,r,h,a):
    P=[[comb(r,e)*comb(h,g)*rooted(q,e+g)*bad(a,r-e,h-g) for g in range(h+1)] for e in range(r+1)]
    T=sum(map(sum,P))
    # independent matrix-tree determinant normalization
    M=q+r+h;N=M+a
    assert T==M**max(0,r-1)*N**max(0,h-1)*(q*N+a*h)//(M**(r==0)*N**(h==0))
    return P,T

def order(q,r,h,a,ret=False):
    P,T=law(q,r,h,a);Q,S=law(q,r-1,h,a+1)
    Q.append([0]*(h+1))
    dp=[0]*(h+2); paths=[[] for _ in dp]
    for e in range(r+1):
        c=[0]*(h+2)
        for g in range(h,-1,-1):c[g]=c[g+1]+P[e][g]*S-Q[e][g]*T
        ndp=[0]*(h+2);np=[None]*(h+2)
        mn=None;idx=None
        for k in range(h+1,-1,-1):
            if mn is None or dp[k]<mn:mn=dp[k];idx=k
            ndp[k]=mn+c[k]
            if ret:np[k]=paths[idx]+[k]
        dp=ndp;paths=np
    if min(dp)<0:
        k=min(range(len(dp)),key=dp.__getitem__)
        return (min(dp),T,S,paths[k]) if ret else False
    return True

def check(q,r,h,a):
    if not order(q,r,h,a):
        print('FAIL',q,r,h,a,order(q,r,h,a,True));sys.exit(1)

if __name__=='__main__':
    if len(sys.argv)>1 and sys.argv[1]=='--random':
        n=int(sys.argv[2]) if len(sys.argv)>2 else 2500
        random.seed(410)
        for i in range(n):
            check(random.randint(1,20),random.randint(1,150),
                  random.randint(1,25),random.randint(1,150))
        print('PASS random',n)
    else:
        n=int(sys.argv[1]) if len(sys.argv)>1 else 45
        ct=0
        for N in range(3,n+1):
            for q in range(1,N-1):
                for h in range(1,N-q-1):
                    for a in range(1,N-q-h):
                        r=N-q-h-a
                        check(q,r,h,a)
                        ct+=1
            print('PASS',N,ct,flush=True)
