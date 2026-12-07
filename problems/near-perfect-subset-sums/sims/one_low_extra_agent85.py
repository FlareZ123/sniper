#!/usr/bin/env python3
"""Exact bounded diagnostic for Theorem L, not its unbounded proof."""
from collections import defaultdict, Counter
from math import gcd

def clean(a):
    return {k:v for k,v in a.items() if v}

def add(a,b,s=1):
    c=a.copy()
    for k,v in b.items(): c[k]=c.get(k,0)+s*v
    return clean(c)

def mul(a,b):
    c=defaultdict(int)
    for i,v in a.items():
        for j,w in b.items(): c[i+j]+=v*w
    return clean(c)

def shift(a,k):
    return {j+k:v for j,v in a.items()}

def div(a,b):
    if not a:return {}
    if not b:raise ValueError("zero divisor")
    lo,bl=min(a),min(b)
    a=shift(a,-lo); b=shift(b,-bl); q={}
    bd=max(b); bc=b[bd]
    while a and max(a)>=bd:
        n=max(a)-bd; v,r=divmod(a[max(a)],bc)
        if r:return None
        q[n]=v; a=add(a,shift(b,n),-v)
    if a:return None
    return shift(q,lo-bl)

def rhs(c,b):
    return add(dict(Counter([c-b,b-c])),dict(Counter([c,-c])),-1)

def solve(a,c,b):
    # Solve both symmetrized distance identities by Laurent Cramer's rule,
    # without using the simplified closed expression in the proof.
    A={-a:1,0:-1}; B={a:1,0:-1}
    C={-c:1,0:-1}; D={c:1,0:-1}
    R=rhs(c,b); U=rhs(a,b)
    return div(add(mul(R,D),mul(U,B),-1),add(mul(A,D),mul(C,B),-1))

def main(R):
    counts=Counter()
    for a in range(-R,R+1):
        if a%2==0:continue
        for c in range(a+2,R+1,2):
            for b in range(-3*R,3*R+1):
                if b%2==0 or gcd(a,c,b)!=1:continue
                N,r=divmod(b*(2*(a+c)-b),a*c)
                if r or N<3 or N%2==0:continue
                counts['moment']+=1
                S=solve(a,c,b)
                if S is None:continue
                counts['polynomial']+=1
                if any(v<0 for v in S.values()):continue
                counts['nonnegative']+=1
                assert sum(S.values())==N,(a,c,b,N,S)
                assert S.get(0,0)>0,(a,c,b,N,S)
                if not any(x in S for x in (0,a,c)):
                    counts['no_deficit']+=1
    assert counts['no_deficit']==0
    print(dict(counts),"admissible no-deficit Laurent polynomials:",0)

if __name__=='__main__':
    import sys
    main(int(sys.argv[1]) if len(sys.argv)>1 else 120)
