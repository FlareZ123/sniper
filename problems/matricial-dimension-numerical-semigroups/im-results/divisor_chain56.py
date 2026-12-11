"""Intrinsic dimension-two criterion and counting checks, no matrix search."""
from collections import Counter, defaultdict
from math import gcd


def intrinsic(s, F):
    d = 0
    for n in range(1,F+1):
        if n in s:
            d = gcd(d,n)
        elif d and n%d == 0:
            return False
    return True


def chain_counts(m, F):
    C = {d:Counter() for d in range(2,m+1) if m%d==0}
    C[m][m] = 1
    for d in sorted(C, reverse=True):
        for e in C:
            if e>=d or d%e: continue
            for x in range(m+1,F+2):
                if gcd(d,x)==e:
                    C[e][x] += sum(v for y,v in C[d].items() if y<x)
    result=0
    for e,H in C.items():
        if F%e==0: continue
        if gcd(e,F+1)==1:
            result += sum(v for y,v in H.items() if y<F+1)
        if (F+1)%e==0:
            result += sum(v for y,v in H.items() if y<F+2)
    return result


def verify(B=15):
    total=0; dim2=0
    for F in range(1,B+1):
        hist=Counter()
        for mask in range(1<<(F-1)):
            s={n for n in range(1,F) if mask>>(n-1)&1}
            if any(a+b<=F and a+b not in s for a in s for b in s):continue
            total+=1
            if intrinsic(s,F):
                m=min(s,default=F+1)
                hist[m]+=1;dim2+=1
        for m in range(2,F+2):
            assert hist[m]==chain_counts(m,F),(m,F,hist[m],chain_counts(m,F))
    print('F<=',B,'numerical semigroups',total,'dimension 2',dim2,'all counting checks pass')
if __name__=='__main__':verify()
