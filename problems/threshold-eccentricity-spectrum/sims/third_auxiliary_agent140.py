#!/usr/bin/env python3
"""Exact coefficient and canonical-moment regression, stdlib only."""
from math import comb
from itertools import combinations_with_replacement

def add(*polys):
    a=[0]*max(map(len,polys))
    for p in polys:
        for i,v in enumerate(p): a[i]+=v
    return a
def scale(p,n): return [n*v for v in p]
def shift(p): return [0]+p
def alternative(word,t):
    s=word.index(1)
    A=[0]*s+[1]
    B=add(scale(A,-1),scale(A[1:],2*(s-1)))
    for bit in word[s:]:
        a,b=A,B
        if bit:
            A=add(shift(a),scale(a,2),scale(b,-2))
            B=add(shift(b),scale(b,2))
        else:
            A=shift(a); B=add(shift(b),scale(a,2))
    return add(scale(shift(A),2),scale(A,2-t),scale(B,-t)) # 2C(x+1) in x
def zcoeff(px,k):
    return sum(a*comb(i,k)*(-1)**(i-k) for i,a in enumerate(px) if i>=k)
def predicted(word,t):
    q=len(word); D=sum(word); S=q-D
    F=sum(sum(word[i+1:]) for i,b in enumerate(word) if not b)
    E=S*D-F
    Z=sum(sum(word[:i])*sum(word[i+1:]) for i,b in enumerate(word) if not b)
    a=2*D-q
    assert (a*a*a-(3*q-2)*a)%6==0
    f2=(a*a-q)//2; f3=(a*a*a-(3*q-2)*a)//6
    j1=2*D-4*F+t*(1-q)
    j2=2*D-8*Z+t*(1-q+2*F-2*E)
    return f3+2*D*f2+a*j1+j2
def moments(S,D):
    dp={(0,0,0)}
    for b in range(D):
        nxt=set(dp)
        for n,e,z in dp:
            for k in range(1,S-n):
                nxt.add((n+k,e+k*b,z+k*b*(D-b)))
        dp=nxt
    return {(e,z) for n,e,z in dp if n==S-1}
def main():
    total=0
    for q in range(2,12):
        for mask in range(1<<(q-2)):
            w=(0,)+tuple((mask>>i)&1 for i in range(q-2))+(1,)
            for t in (1,2,7):
                assert zcoeff(alternative(w,t),q-2)==2*predicted(w,t),(w,t)
                total+=1
    print("PASS",total,"exact coefficient checks, all canonical words q<=11")
    for S in range(1,7):
        for D in range(1,7):
            brute={(sum(bs),sum(b*(D-b) for b in bs))
                   for bs in combinations_with_replacement(range(D),S-1)}
            assert moments(S,D)==brute,(S,D)
    print("PASS 36 generating-function tests S,D<=6")
if __name__=="__main__":
    main()
