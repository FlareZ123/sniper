#!/usr/bin/env python3
"""Exact rational replay of the dimension-eight bipartite grid obstruction.
Python 3 standard library only. Coordinates: x_1,x_2,x_3,y_1,...,y_5;
y_6=sum x_i-sum_{j<=5} y_j. The analytic positivity proof is in the manuscript.
"""
from fractions import Fraction as Q
from itertools import combinations
from math import prod

D=8
Z=(0,)*D

def clean(p): return {m:a for m,a in p.items() if a}
def add(*ps):
    out={}
    for p in ps:
        for m,a in p.items():out[m]=out.get(m,0)+a
    return clean(out)
def mul(p,q):
    out={}
    for a,c in p.items():
        for b,d in q.items():
            m=tuple(x+y for x,y in zip(a,b));out[m]=out.get(m,0)+c*d
    return clean(out)
def scale(p,c):return clean({m:c*a for m,a in p.items()})
def power(p,n):
    r={Z:1}
    for _ in range(n):r=mul(r,p)
    return r
def deriv(p,i):
    out={}
    for m,a in p.items():
        if m[i]:
            b=list(m);b[i]-=1;out[tuple(b)]=a*m[i]
    return out
def directional(p,w):return add(*(scale(deriv(p,i),a) for i,a in enumerate(w) if a))
def lap(p,K):
    dp=[deriv(p,i) for i in range(D)]
    return add(*(scale(deriv(dp[i],j),K[i][j]) for i in range(D) for j in range(D) if K[i][j]))
def e3(xs):return add(*(mul(mul(a,b),c) for a,b,c in combinations(xs,3)))
def penalty(xs):return add(*(power(mul(mul(a,b),c),2) for a,b,c in combinations(xs,3)))
def evaluate(p,w):return sum(a*prod(v**e for v,e in zip(w,m)) for m,a in p.items())

def q4(p):
    out={}
    for i in range(3):
        for j in range(6):
            w=[0]*D;w[i]=1
            if j<5:w[3+j]=1
            f=p
            for _ in range(4):f=directional(f,w)
            out=add(out,f)
    return out

def main():
    X=[{tuple(int(i==j) for i in range(D)):1} for j in range(D)]
    xs=X[:3];s=add(*xs);ys=X[3:]+[add(s,scale(add(*X[3:]),-1))]
    S=power(s,2);U=add(*(power(x,2) for x in xs));V=add(*(power(y,2) for y in ys));R=add(U,V)
    F=mul(S,mul(add(scale(U,2),scale(S,-1)),add(scale(V,2),scale(S,-1))))
    G=mul(power(s,3),e3(xs));H=mul(power(s,3),e3(ys));B=add(penalty(xs),penalty(ys));R3=power(R,3)
    # q(D)P = 12 sum_{grid} D_w^2 P(v), all coefficients independently replayed.
    assert q4(F)==scale(add(scale(R,72),scale(S,-148)),12)
    assert q4(G)==scale(add(S,scale(U,-1)),72)
    assert q4(H)==scale(add(S,scale(V,-1)),144)
    assert not q4(B)
    assert q4(R3)==scale(add(scale(R,432),scale(U,288),scale(V,144),scale(S,96)),12)
    eps=Q(1,4320);M=1000*8640000**6
    P=add(F,scale(G,Q(73,6)),scale(H,Q(73,12)),scale(R3,eps),scale(B,M))
    assert q4(P)==scale(add(scale(R,-1),scale(S,-2),scale(add(scale(R,432),scale(U,288),scale(V,144),scale(S,96)),eps)),12)
    # Intrinsic metric and orthogonal block projectors in independent coordinates.
    k=[1]*3+[-1]*5;c=[Q(1,3)]*3+[Q(1,6)]*5
    L=[[Q(int(i==j))-Q(k[i]*k[j],9) for j in range(D)] for i in range(D)]
    L0=[[2*c[i]*c[j] for j in range(D)] for i in range(D)]
    Lx=[[Q(int(i==j))-Q(1,3) if i<3 and j<3 else Q(0) for j in range(D)] for i in range(D)]
    Ly=[[Q(int(i==j))-Q(1,6) if i>=3 and j>=3 else Q(0) for j in range(D)] for i in range(D)]
    Ks=[L0,Lx,Ly]
    assert all(L[i][j]==sum(K[i][j] for K in Ks) for i in range(D) for j in range(D))
    eta=Q(1,1+360*(8000+21*M))
    def qstrict(p):return add(q4(p),scale(lap(lap(p,L),L),eta))
    rs=[scale(S,Q(1,2)),add(U,scale(S,-Q(1,3))),add(V,scale(S,-Q(1,6)))]
    cs=[]
    for i,(r,K) in enumerate(zip(rs,Ks)):
        a=qstrict(lap(P,K));b=qstrict(lap(power(r,3),K))
        assert set(a)=={Z} and set(b)=={Z} and a[Z]<0<b[Z]
        for j,J in enumerate(Ks):
            assert lap(power(r,3),J)==(scale(power(r,2),6*([1,2,5][i]+4)) if i==j else {})
        cs.append(-a[Z]/b[Z])
    Pstar=add(P,*(scale(power(r,3),a) for r,a in zip(rs,cs)))
    assert not qstrict(Pstar)
    print('PASS: grid Hessian identities; three positive rational corrections; q_strict(D) Pstar = 0')
    print('M digits:',len(str(M)),'Pstar nonzero coefficients:',len(Pstar))
    print('correction signs:',[a>0 for a in cs])
    # Optional robust derivative rank: exact reduction modulo a prime.  If a
    # denominator vanishes modulo this prime, skip it and try the next.
    for prime in (1000003,1000033,1000037):
        if any(a.denominator%prime==0 for a in Pstar.values()):continue
        cols=[deriv(deriv(Pstar,i),j) for i in range(D) for j in range(i,D)]
        rows=sorted(set().union(*cols));A=[[int(a.numerator)*pow(int(a.denominator),-1,prime)%prime for a in [Q(c.get(m,0)) for c in cols]] for m in rows]
        rank=0
        for j in range(len(cols)):
            cand=next((k for k in range(rank,len(A)) if A[k][j]),None)
            if cand is None:continue
            A[rank],A[cand]=A[cand],A[rank];inv=pow(A[rank][j],-1,prime);A[rank]=[(x*inv)%prime for x in A[rank]]
            for k in range(rank+1,len(A)):
                if A[k][j]:
                    v=A[k][j];A[k]=[(x-v*y)%prime for x,y in zip(A[k],A[rank])]
            rank+=1
        assert rank==36
        print('PASS: second derivative rank 36 modulo',prime)
        break
    else:raise AssertionError('no usable prime')

if __name__=='__main__':main()
