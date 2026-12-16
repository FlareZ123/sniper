#!/usr/bin/env python3
"""Independent exact finite DP comparison for arithmetic-progression omega formula.

For each candidate bullet length m and excess x, enumerate possible sums of m
atom offsets by bitset over the actual deletion-permitted alphabet. Membership
is direct unbounded coin DP, not the normalized membership criterion in proof.
"""
from math import gcd


def formula(n,k,d,A,B):
    if A==0 and B==0:
        return 0
    if k==1:
        pure_n = A if B==0 else A+d+n-B
        pure_big = B+n*((A-B+n+d-1)//(n+d))
        return max(pure_n,pure_big)
    q,r=divmod(n-2,k); q+=1; r+=1
    if B==0:
        m=A+q
        return m if r>=2 or (n-1)%(m-1)==0 else m-1
    m=A+q+d
    return m if r>=2 or (B-1)%(m-1)==0 else m-1


def dp_member(atoms, bound):
    ok=[False]*(bound+1); ok[0]=True
    for a in range(1,bound+1):
        ok[a]=any(a>=b and ok[a-b] for b in atoms)
    return ok


def direct_omega(n,k,d,a,ok,F):
    if a==0: return 0
    atoms=[n+j*d for j in range(k+1)]
    def member(x): return x>=0 and ok[x]
    # Any bullet has a used atom b with x-b <= F; x <= F+max(atoms).
    # Hence m*n <= a+F+max(atoms), with no dependence on our theorem.
    for m in range((a+F+atoms[-1])//n,0,-1):
        for T in range(m*k+1):
            x=m*n+d*T-a
            if x<0 or x>F+atoms[-1] or not member(x): continue
            allowed=[j for j,b in enumerate(atoms) if not member(x-b)]
            if not allowed or m*allowed[0]>T or m*allowed[-1]<T: continue
            bits=1
            for _ in range(m):
                nb=0
                for j in allowed: nb |= bits<<j
                bits=nb & ((1<<(T+1))-1)
                if not bits: break
            if (bits>>T)&1: return m
    raise AssertionError((n,k,d,a))


def main():
    tested=0
    for n in range(2,21):
      for k in range(1,n):
       for d in range(1,8):
        if gcd(n,d)!=1: continue
        atoms=[n+j*d for j in range(k+1)]
        # n and n+d alone have conductor <= (n-1)*(n+d-1).
        bound=(n-1)*(n+d-1)+atoms[-1]+1
        ok=dp_member(atoms,bound)
        F=max(i for i,v in enumerate(ok) if not v)
        for B in range(n):
         for A in range((B+k-1)//k, (B+k-1)//k+8):
          a=A*n+B*d
          assert direct_omega(n,k,d,a,ok,F)==formula(n,k,d,A,B),(n,k,d,A,B,a,direct_omega(n,k,d,a,ok,F),formula(n,k,d,A,B))
          tested+=1
    print('PASS',tested,'arithmetic-progression target instances; direct coin-membership and exact bitset bullet feasibility')

if __name__=='__main__': main()
