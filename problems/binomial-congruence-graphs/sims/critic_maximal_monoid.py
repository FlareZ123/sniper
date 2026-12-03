#!/usr/bin/env python3
"""Check the sharp-exponent maximal truncated monoid, for k=3..100.
The bitset checks additive closure exactly, not just edge membership.
"""
from math import gcd

def data(k):
    D={3:35,4:71}.get(k,5*k*k-(2*k+2 if k%2 else k+1))
    c=2*k+1;F=k*k-k-1
    W={k*r+(k+1)*s for r in range(k) for s in range(k) if r!=s}
    last={}
    for w in W:last[w%c]=max(w,last.get(w%c,-1))
    # Odd residuals from either permitted weights or nonrepresentable weights.
    odd={D-2*w for w in range(D//2+1) if w in W or w//k<w%k}
    even={2*z for z in range(1,D//2+1) if (z%c==0 if z<=F else z>last.get(z%c,-1))}
    T={z for z in range(D//2+1) if z//k>=z%k and z not in W}
    assert T=={z for z in range(D//2+1) if z%c==0 or (z>=k*k and (z-k*k)//k>=(z-k*k)%k)}
    assert even=={2*z for z in T if z>0}
    return D,W,odd,even

def main():
    n=0
    for k in range(3,101):
        D,W,odd,even=data(k)
        M=odd|even|{0}; bits=sum(1<<x for x in M); mask=(1<<(D+1))-1
        assert all((bits<<x)&mask&~bits==0 for x in M),(k,'closure')
        assert len(M)==(D+1)//2 and all((D-x in M)!=(x in M) for x in range(D+1))
        assert gcd(*(D-2*w for w in W))==1
        # All directed edges exactly those in the low-label clique.
        for r in range(D//(2*k)+1):
            for s in range((D-2*k*r)//(2*(k+1))+1):
                assert (D-2*k*r-2*(k+1)*s in M)==(r<k and s<k and r!=s),(k,r,s)
        n+=len(M)
        if k<=12:print(k,D,len(odd),len(even),len(M))
    print('PASS 98 maximal monoids; total elements',n)
if __name__=='__main__':main()
