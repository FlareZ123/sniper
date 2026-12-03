#!/usr/bin/env python3
"""Independent exact parity verifier; --audit checks the original long ranges."""
from collections import defaultdict
import sys
MARKERS = [
 (2,2,0,3,2,1), (3,3,0,6,5,1), (4,2,1,8,8,1),
 (4,4,0,10,5,2), (5,3,1,13,6,2), (5,5,0,15,14,1),
 (6,2,2,13,11,1), (6,4,1,19,7,2), (6,6,0,21,7,3),
 (7,3,2,20,8,2), (7,5,1,26,10,2), (7,7,0,28,8,3),
 (8,2,3,18,17,1), (8,8,0,36,9,2), (10,2,4,23,11,2),
 (12,2,5,28,13,2), (14,2,6,33,15,2),
]
def check_markers():
    E=[]
    for l in range(2,9):
        E.append((l,l,0,l*(l+1)//2))
        r=1
        while l*(l-9)//2 + r*(2*l-3)<0:
            E.append((l+2*r,l,r,l*(l+1)//2+(2*l+1)*r))
            r+=1
    assert sorted(E)==[row[:4] for row in MARKERS]
    seen=set()
    for t,l,r,f,M,k in MARKERS:
        assert M*k<=f
        assert (M,k) not in seen;seen.add((M,k))
        if t==2:
            assert (M,k,f)==(2,1,3)
        else:
            assert M>t
            assert k>=2 or (M%3==2 and 3*t<=2*M+1)
    print('17 exceptional marker types: PASS')
def paired_tail(s,limit=260):
    a=s//2-5;d=a+2;b=3*(s+2)//2-1
    lo=min(0,a,d)
    coeff=defaultdict(int,{0:1})
    for e,c in [(a,-1),(d,-1),(a+s,1)]:
        for sh,sign in [(0,1),(s+1,-1),(s+2,-1),(2*s+3,1)]:
            coeff[e+sh]+=c*sign
    assert max(coeff)<=limit
    p=[coeff[j] for j in range(lo,limit+1)]
    c=1+max((j for j in coeff if coeff[j]<0),default=lo-1)
    for i in range(1,s+3):
        for j in range(i,len(p)):p[j]+=p[j-i]
        # q_i(j)=q_(i-1)(j)+q_i(j-i). Once the prior tail is nonnegative,
        # a nonnegative block of i coefficients certifies the next tail.
        while c+i-1<=limit and any(p[j-lo]<0 for j in range(c,c+i)):
            c+=1
        assert c+i-1<=limit
        assert all(p[j-lo]>=0 for j in range(c,c+i))
    neg=[j for j in range(lo,c) if p[j-lo]<0]
    return b+max(neg,default=lo-1),len(neg),c
def max_lower_counts(N):
    A=[0]*(N+1);B=A.copy()
    p=[1]+[0]*N
    for w in range(4,N+1,2):
        for j in range(w,N+1):p[j]+=p[j-w]
    for w in range(3,N+1,2):
        for j in range(w,N+1):A[j]+=p[j-w]
        for j in range(N,w-1,-1):p[j]+=p[j-w]
        for j in range(N,w,-1):p[j]-=p[j-w-1]
    p=[1]+[0]*N
    for w in range(3,N+1,2):
        for j in range(w,N+1):p[j]+=p[j-w]
    pureodd=p.copy()
    for w in range(2,N+1,2):
        for j in range(w,N+1):B[j]+=p[j-w]
        for j in range(N,w-1,-1):p[j]+=p[j-w]
        for j in range(N,w,-1):p[j]-=p[j-w-1]
    return A,B,pureodd
def ordinary(N):
    p=[1]+[0]*N
    for w in range(1,N+1):
        for j in range(w,N+1):p[j]+=p[j-w]
    return p
def literal(n,lo=2):
    if n==0:yield ()
    for w in range(lo,n+1):
        for rem in literal(n-w,w):yield (w,)+rem
def literal_counts(n):
    A=B=O=0
    for part in literal(n):
        odds=[i for i in part if i%2];evens=[i for i in part if i%2==0]
        if odds and len(set(odds))==len(odds) and (not evens or max(odds)<min(evens)):A+=1
        if evens and len(set(evens))==len(evens) and (not odds or max(evens)<min(odds)):B+=1
        if not evens:O+=1
    return A,B,O
def main():
    check_markers()
    maxneg=0
    for s in range(2,64,2):
        last,neg,c=paired_tail(s)
        if s>=16:assert neg==0,(s,last,neg,c)
        else:
            maxneg=max(maxneg,last)
            print('odd small group',s,'last absolute negative',last,'tail start',c)
    assert maxneg==83
    print('all small/mid groups: PASS; absolute tail begins 84')
    N=9405 if '--audit' in sys.argv else 167
    A,B,O=max_lower_counts(N)
    for n in range(1,31):assert literal_counts(n)==(A[n],B[n],O[n])
    for m in range(8,84):assert B[2*m+1]>A[2*m+1],m
    for m in range(14,84):assert B[2*m+1]-A[2*m+1]>=m//2,m
    p=ordinary(min(2456,N//2))
    for m in range(1,len(p)):
        assert B[2*m]+O[2*m]<=p[m],m
    if '--audit' in sys.argv:
        for m in range(8,4703):assert B[2*m+1]>A[2*m+1],m
        print('independent exact author finite ranges: even 1..2456, odd 8..4702 PASS')
    print('short exact odd closure 8..83, quantitative bound 14..83, literal n<=30: PASS')
if __name__=='__main__':main()
