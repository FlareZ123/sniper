"""Exact induced connected and 2-connected subset counts for both ladders.
Formula vs independent brute force, n=5..9 by default. No dependencies.
"""
from math import comb
from fractions import Fraction
from ladder_q92_check import graph

def C(n,k):return comb(n,k) if 0<=k<=n else 0

def counts(n,t):
    c=[0]*(2*n+1);b=[0]*(2*n+1)
    for l in range(1,n):
        for f in range(l+1):
            s=l-f
            rows=1 if s==0 else sum(C(f+1,r)*C(s-1,r-1)*2**r for r in range(1,s+1))
            c[l+f]+=n*rows
        if l>=2:b[2*l]+=n
    c[n]+=2 if t==0 else 2*n
    b[n]+=2 if t==0 else 0
    c[2*n]+=1;b[2*n]+=1
    for f in range(1,n):
        s=n-f;cs=Fraction(0);bs=Fraction(0)
        for r in range(1,min(f,s)+1):
            factor=Fraction(n,r)*C(s-1,r-1)
            cs+=factor*C(f-1,r-1)*2**r*(1+s-r)
            if f==r:bs+=factor*2*(f%2==t)
            else:bs+=factor*sum(C(r,q)*C(f-r-1,q-1)*2**q for q in range(1,r+1))
        assert cs.denominator==bs.denominator==1
        c[n+f]+=int(cs);b[n+f]+=int(bs)
    return c,b

def independent_cycle(n,f):
    if f<0 or f>n//2:return 0
    if f==0:return 1
    return n*C(n-f-1,f-1)//f

def delta_beta(n,k):
    f=k+1-n
    return 2*(n-1)*(k==n)+(2*(-1)**f*independent_cycle(n,f) if f>=0 else 0)

def check(n,t):
    G=graph(n,t);N=2*n;adj=[sum(1<<j for j in a) for a in G]
    def conn(mask):
        if not mask:return False
        reach=todo=mask&-mask
        while todo:
            bit=todo&-todo;todo-=bit
            new=adj[bit.bit_length()-1]&mask&~reach
            reach|=new;todo|=new
        return reach==mask
    c=[0]*(N+1);b=[0]*(N+1)
    for S in range(1,1<<N):
        k=S.bit_count()
        if conn(S):
            c[k]+=1
            if k>=3:
                left=S
                while left:
                    bit=left&-left;left-=bit
                    if not conn(S^bit):break
                else:b[k]+=1
    assert (c,b)==counts(n,t)
    print('all subset counts passed',n,t,flush=True)

if __name__=='__main__':
    import sys
    for n in range(5,(int(sys.argv[1]) if len(sys.argv)>1 else 9)+1):
        for t in (0,1):check(n,t)
        c0,b0=counts(n,0);c1,b1=counts(n,1)
        for k in range(3,2*n):
            assert c1[k]-c0[k]+b0[k+1]-b1[k+1]==delta_beta(n,k)
        print('beta comparison passed',n,flush=True)
