"""Exact replay of modular rank-covariance witnesses for ordinary fair boundaries."""
from fractions import Fraction as F
from math import gcd
from ordinary_interval_boundary_agent135 import data, dot, shift_matrix


def rank_w(a,b):
    return [[(F(r)-F(a-1,2))*(F(s)-F(b-1,2)) for s in range(b)] for r in range(a)]


def check_ap(n):
    subsets = [[0]+[k+1 for k in range(n) if mask>>k&1] for mask in range(1<<n)]
    pairs=noninterval=first=second=0
    for d in range(2,n+1):
        for a in range(2,n//d+2):
            if d*(a-1)>n: continue
            A=[d*u for u in range(a)]
            for B in subsets:
                b=len(B)
                if b<2 or a*b>2*n+1:continue
                z=data(A,B)
                if z is None:continue
                cells,X,Y=z
                if not X or not Y:continue
                pairs+=1
                noninterval+=len(cells)!=max(cells)+1
                W=rank_w(a,b)
                assert dot(W,W)==F(a*(a*a-1)*b*(b*b-1),144)
                for i in X:
                    u,s=divmod(i,d)
                    assert 0<s<d and b*s%d==0
                    R=[None]*b;T=[None]*b
                    for t,v in enumerate(B):
                        r,k=cells[i+v]
                        assert R[k] is None
                        R[k]=r;T[k]=t
                    H=0;acc=0
                    for k,t in enumerate(T):
                        H+=B[t]-B[k]
                        assert H>=0 and H%d==(-(k+1)*s)%d
                        acc+=H
                    assert H==0 and acc>=F(b*(d-gcd(s,d)),2)
                    U=shift_matrix(A,B,cells,{i:F(1)},0)
                    assert dot(U,W)==-F(acc,b*d)
                    assert dot(U,W)<=-F(d-gcd(s,d),2*d)<=-F(1,4)
                    first+=1
                for j in Y:
                    lower=max(v for v in B if v<j and (j-v)%d==0)
                    l=B.index(lower);L=B.index(lower+a*d);r=(j-lower)//d
                    assert 1<=r<a
                    V=shift_matrix(A,B,cells,{j:F(1)},1)
                    assert dot(V,W)==-F((L-l)*r*(a-r),2*a)
                    assert dot(V,W)<=-F(a-1,2*a)
                    second+=1
    return pairs,noninterval,first,second


def counterexample():
    A0=[0]+list(range(14,31,2));B0=[0,1,100,115]
    for A,B in [(A0,B0),(A0+[200+x for x in A0],B0+[400+x for x in B0])]:
        cells,X,Y=data(A,B)
        assert 15 in X
        if len(A)>len(A0):assert 200 in Y
        U=shift_matrix(A,B,cells,{15:F(1)},0)
        assert dot(U,rank_w(len(A),len(B)))==F(1,4)
    return True


if __name__=='__main__':
    print('AP pairs, noninterval pairs, X checks, Y checks:',check_ap(12))
    print('general rank witness sign counterexample:',counterexample())
