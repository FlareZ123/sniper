#!/usr/bin/env python3
"""Exact rank-two graph leading-bit test and fixed-rank gap arithmetic."""
from math import factorial

def v2(x):
    return (abs(x) & -abs(x)).bit_length()-1 if x else float('inf')

def bit(x):
    return x.bit_count()

def H(n,r):
    if not r: return 0
    j=0
    while r*((1<<(j+1))-1)<=n: j+=1
    return j*r+(n-r*((1<<j)-1))//(1<<j)

def E(n,r):
    return n-2*H(n//2,r//2)

def binpar(c,t):
    return int(0<=t<=c and t&~c==0)

def leading(a,b,c):
    n=a+b+c; h=n//2; j=(h+1).bit_length()-1
    if bit(h)!=j or (n%2 and h%2==0): return 0
    parts=[a,b,c]
    if n%2:
        if any(x%2==0 for x in parts): return 0
        c-=1
    else:
        i=next(i for i,x in enumerate(parts) if x%2==0)
        c=parts.pop(i); a,b=parts
    M=(1<<(j+1))-1
    return binpar(c,h-a) ^ (binpar(c,M-a)&binpar(c,2*h-M-a))

def triperm(a,b,c):
    # Coefficient in 1/(1-xy-xz-yz-2xyz), times a!b!c!.
    n=a+b+c; s=0
    for t in range(n%2,min(a+b-c,a+c-b,b+c-a)+1,2):
        x=(a+b-c-t)//2; y=(a+c-b-t)//2; z=(b+c-a-t)//2
        s+=(1<<t)*factorial(x+y+z+t)//(factorial(x)*factorial(y)*factorial(z)*factorial(t))
    return factorial(a)*factorial(b)*factorial(c)*s

def direct_flow(a,b,c):
    # Independent labelled matching enumeration by six directed block flows.
    res=0
    for x in range(a+1):
        z=x+c-b; y=a-z
        q=(x,a-x,y,b-y,z,c-z)
        if min(q)<0: continue
        den=1
        for m in q: den*=factorial(m)
        res+=(factorial(a)*factorial(b)*factorial(c))**2//den
    return res

def rank2_tests():
    cases=flows=0
    for n in range(2,121):
        h=n//2; j=(h+1).bit_length()-1; witness=False
        for a in range(n//3+1):
            for b in range(a,(n-a)//2+1):
                c=n-a-b
                if b==0: continue
                p=triperm(a,b,c)
                if n<=30:
                    assert p==direct_flow(a,b,c),(a,b,c,p,direct_flow(a,b,c))
                    flows+=1
                assert v2(p)>=E(n,2),(a,b,c,p)
                q=(p>>E(n,2))&1
                assert q==leading(a,b,c),(a,b,c,q,leading(a,b,c))
                witness|=bool(q); cases+=1
        assert witness==(bit(h)==j and (n%2==0 or h%2==1)),n
    return cases,flows

def S_exact(N,r):
    dp=[0]+[-10**9]*N
    for _ in range(r):
        dp=[max(dp[n-t]+bit(t) for t in range(n+1)) for n in range(N+1)]
    return dp

def gap_tests():
    cnt=0; ex=0
    for r in range(2,12,2):
        S=S_exact(100,r)
        for n in range(1,101):
            assert S[n]<=bit(n)+(r-1)*(n.bit_length()-1)
            assert S[n]<=H(n,r)
            cnt+=1
        T=1<<r; C=(r-1).bit_length()
        for L in range(4,1001):
            K=2*L+T; m=K.bit_length()
            if m>=L or L<C:continue
            n=(1<<L)+(1<<m)
            D=L-r*C-m-1
            assert n-E(n,r)>=r*(L-C)
            for k in (range(K+1) if L<=12 else {0,1,K,K-1,K//2}):
                N=n-k
                assert bit(N)<=m+1
                assert n-(bit(N)+(r-1)*L)>=E(n,r)+D
            assert (K+1-T+1)//2>=L+1
            assert n-H(n,r)+L+1>=E(n,r)+D
            ex+=1
    return cnt,ex

if __name__=='__main__':
    a,b=rank2_tests(); c,d=gap_tests()
    print(f'PASS {a} exact rank-two tripartite profiles, {b} independent flow checks; {c} digit-carry DP checks, {d} fixed-rank gap parameter checks')
