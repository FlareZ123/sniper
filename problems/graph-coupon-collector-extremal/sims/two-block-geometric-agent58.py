"""Exact diagnostics for horizon-wise geometric two-block comparison.
Python 3 standard library. No computational assumption in proof.
"""
from fractions import Fraction
from math import comb, lcm
from functools import lru_cache
import random

def ratios(m,h):
    b=[comb(h,i) for i in range(h+1)]
    def B(i): return b[i] if 0<=i<=h else 0
    l=h-m+1
    def A(k): return sum(B(i) for i in range(k-1,k+l))
    R=[Fraction(A(k),A(k)+A(k+1)) for k in range(m+1)]
    S=[Fraction(sum(B(i) for i in range(k,k+l)),A(k)+A(k+1)) for k in range(m+1)]
    return R,S

def check_ratios(max_m=60,extra=50):
    cnt=0
    for m in range(1,max_m+1):
        for h in range(m-1,m+extra):
            R,S=ratios(m,h)
            for k in range(m+1):
                assert R[k]+R[m-k]==1
                assert S[k]>=S[0]
                if k<m: assert R[k]<R[k+1]
                if 1<=k<m: assert R[k]/k>=R[k+1]/(k+1)
                cnt+=1
    return cnt

def check_system(n,parts,weights,extra=5):
    full=(1<<n)-1
    assert len(parts)==len(weights) and sum(weights)==1
    den=1
    for p in weights: den=lcm(den,p.denominator)
    nums=[int(p*den) for p in weights]
    @lru_cache(None)
    def Qint(U,h):
        m=U.bit_count()
        if h<m:return 0
        ans=1
        for P,w in zip(parts,nums):
            k=(U&P).bit_count()
            ans*=sum(comb(h,j) for j in range(k,h-m+k+1))**w
        return ans
    @lru_cache(None)
    def F(U,h):
        if h<U.bit_count():return Fraction(0)
        if U==0:return Fraction(2**h)
        out=Fraction(0)
        for P,w in zip(parts,weights):
            for G in [P,full^P]:
                V=U&G;k=V.bit_count()
                if not k:out+=w*F(U,h-1)
                else:
                    while V:
                        v=V&-V;V-=v;out+=w*F(U^v,h-1)/k
        return out
    cnt=0
    for U in range(1<<n):
        m=U.bit_count()
        for h in range(max(0,m-1),m+extra+1):
            v=F(U,h)**den;q=Qint(U,h)
            assert v>=q,(n,parts,weights,U,h,v,q)
            if U==full and h>=n and len(set(min(P,full^P) for P in parts))>1:
                assert v>q
            cnt+=1
    return cnt

if __name__=='__main__':
    r=check_ratios();rng=random.Random(5820261204);s=0
    for n in range(2,9):
        for j in range(8):
            k=rng.randrange(1,5)
            parts=[rng.randrange(1<<n) for _ in range(k)]
            w=[rng.randrange(1,5) for _ in parts];ws=[Fraction(x,sum(w)) for x in w]
            s+=check_system(n,parts,ws)
    print(f'PASS {r} binomial ratio states, {s} exact system/state/horizon comparisons')
