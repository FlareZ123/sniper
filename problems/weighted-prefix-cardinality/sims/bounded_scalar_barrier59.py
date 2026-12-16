"""Exact integer checks for the artificial B<=2 all-bias barrier.

This is not a UD construction. H is a sum of squares; the script checks
coefficient identities, word capacities, and greedy exact feasibility.
"""
from math import comb
from fractions import Fraction

def conv(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return c

def profile(k):
    assert k>=3
    t=1
    f=[0]*(k+1)
    for i in range(k,0,-1):
        f[i]=next(a for a in (-1,0,1) if (t-a*2**i)%3==0)
        t=(t-f[i]*2**i)//3
    f[0]=t
    assert max(map(abs,f))<=1 and abs(f[-1])==1
    assert sum(a*2**i*3**(k-i) for i,a in enumerate(f))==1
    v=sum(f)
    f[0]+=2*v;f[1]-=3*v
    assert sum(f)==0
    assert sum(a*2**i*3**(k-i) for i,a in enumerate(f))==1
    h=conv(f,f); h[0]+=4;h[1]-=12;h[2]+=9
    assert sum(h)==1 and sum(i*a for i,a in enumerate(h))==6
    bound=25+36*(k+1)**2
    assert sum(map(abs,h))<=bound
    e=2*k*bound+1
    S=e+2*k; K=S+1
    v1={0:1,S:e+5}; v2={}
    for s in range(S):
        F=sum((s-e-j+1)*a for j,a in enumerate(h) if e+j<=s)
        n=s-F
        assert 0<=n<=comb(s+2,2)
        if n:v2[s]=n
    assert e+5<=S and v2[S-1]==e+5
    assert all(n<=comb(s+1,2) for s,n in v2.items())
    # Check polynomial Q(z) = 1 - (1-z)V1 - (1-z)^2 V2.
    Q=[0]*(K+1);Q[0]=1
    for s,n in v1.items():Q[s]-=n;Q[s+1]+=n
    for s,n in v2.items():Q[s]-=n;Q[s+1]+=2*n;Q[s+2]-=n
    assert Q==[0]*e+h+[0]
    # At p=2/3, delta=p^e 3^(-2k), so residual 3*2^e.
    assert sum(a*2**i*3**(2*k-i) for i,a in enumerate(h))==1
    n=sum(v1.values())+sum(v2.values())
    assert n<=3*e*(e+2*k)+e+6
    return e,K,n,v1,v2,h

def exact_greedy(v1,v2,K):
    """Use a dense rank inventory; only intended for smaller demonstrations."""
    stock={0:1}; residual=1
    for j in range(1,K+1):
        fresh={}
        for a,c in stock.items():
            fresh[a]=fresh.get(a,0)+c
            fresh[a+1]=fresh.get(a+1,0)+c
        W=(v1.get(j-1,0)<<(j-1))
        if j>=2: W+=(v2.get(j-2,0)<<(j-2))
        target=W
        for a in sorted(fresh,reverse=True):
            n=min(fresh[a],target>>a)
            if n:target-=n<<a;fresh[a]-=n
        assert target==0,(j,target)
        stock={a:c for a,c in fresh.items() if c}
        residual=3*residual-W
        assert sum(c<<a for a,c in stock.items())==residual
        assert residual>0 and max(stock)-min(stock)+1==len(stock)
    return residual

if __name__=='__main__':
    import sys
    for k in map(int,sys.argv[1:] or [3,4,8,16,24,32]):
        e,K,n,v1,v2,h=profile(k)
        print(f'k={k} e={e} K={K} n={n} marker lower >= 2^{2*k+1}/3, ratio lower={Fraction(2**(2*k+1),3*(n+1))!s}',flush=True)
        if k==3:
            assert exact_greedy(v1,v2,K)==3*2**e
            v1s={s-1:n for s,n in v1.items() if s>0}
            v2s={s-1:n for s,n in v2.items()}
            assert exact_greedy(v1s,v2s,K-1)==3*2**(e-1)
            print('dense greedy exact, both marker lengths: PASS',flush=True)
