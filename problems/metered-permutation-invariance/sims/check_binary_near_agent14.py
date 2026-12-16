"""Exact next-layer counts and third-layer comparison diagnostics."""
from itertools import combinations
from check_binary_sparse_agent14 import binom as C, count_dp, literal
import random

def generic_last(A,T,h,p):
    j,r=divmod(p-1,T);r+=1
    P=sum(C(min(A,p-1-i*T),h-1) for i in range(1,j+1))
    if r<=A:
        Q=j*((T-r)*C(r-1,h-2)+C(r-1,h-1))
    elif r==A+1:
        Q=j*C(A,h-1)
    else:Q=0
    return P+Q

def generic_pattern(A,T,H):
    a=[divmod(p-1,T) for p in H];a=[(j,r+1) for j,r in a]
    if a[0][0]>=1 and a[0][0]==a[-2][0] and a[-2][1]<=A:return True
    if a[1][0]>=1 and a[1][0]==a[-1][0] and a[0][0]<a[1][0]:
        if a[-1][1]<=A and (a[0][1]<a[1][1] or a[0][1]>a[-1][1]):return True
        if a[-1][1]==A+1 and a[0][1]<a[1][1]:return True
    return False

def exceptional_bound(A,R,h,p):
    j,z=divmod(p-1,R)
    return (2*j-1)*C(A,h-1)+2*C(z,h-1) if j>=1 else C(min(A,p-1),h-1)

def lower(T,A,k,p):
    return 3*C(A,k+1)+(p-1-2*A)*C(A,k)

def main():
    coefficients=literal_checks=adjacent=0
    for A in range(1,8):
        for B in range(1,8):
            for T in range(max(A,B)+1,A+B+1):
                d=A+B-T;h=d+2;M=3*T+A
                old=0
                for m,c in enumerate(count_dp(A,B,T,M,h)):
                    fail=C(m,h)-c[h]
                    if m and T-A>=2 and h>=3:
                        assert fail-old==generic_last(A,T,h,m),(A,B,T,m,h,fail,old)
                        coefficients+=1
                    elif m and T-A==1:
                        assert fail-old<=exceptional_bound(A,T,h,m),(A,B,T,m,h,fail,old)
                        coefficients+=1
                    old=fail
                if T-A>=2 and h<=3:
                    for H in combinations(range(1,2*T+1),h):
                        assert generic_pattern(A,T,H)==(not literal(A,B,T,H[-1],H))
                        literal_checks+=1
                if T-1<=max(A,B):continue
                h=d+3
                olda=oldb=0
                for m,(a,b) in enumerate(zip(count_dp(A,B,T-1,M,h),count_dp(A,B,T,M,h))):
                    fa=C(m,h)-a[h];fb=C(m,h)-b[h]
                    assert fa-olda<=fb-oldb,(A,B,T,m,h,fa,fb)
                    adjacent+=1;olda=fa;oldb=fb
    scalars=0
    for T in range(5,45):
        for A in range(3,T-1):
            for k in range(2,A):
                for p in range(2*T,4*T+1):
                    u=generic_last(A,T-1,k+2,p) if A<T-2 else exceptional_bound(A,T-1,k+2,p)
                    assert lower(T,A,k,p)>=u
                    scalars+=1
    rng=random.Random(1414)
    for _ in range(10000):
        T=rng.randint(5,500);A=rng.randint(3,T-2);k=rng.randint(2,A-1);p=rng.randint(2*T,100*T)
        u=generic_last(A,T-1,k+2,p) if A<T-2 else exceptional_bound(A,T-1,k+2,p)
        assert lower(T,A,k,p)>=u
        scalars+=1
    print(f'PASS: {coefficients} near-minimal coefficient rows, {literal_checks} literal classified sets, {adjacent} adjacent last-high rows, {scalars} scalar inequalities')

if __name__=='__main__':main()
