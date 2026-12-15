#!/usr/bin/env python3
"""Literal exact matrices and scalar inequalities for odd-gap block boundaries."""
from fractions import Fraction as F
from random import Random
from itertools import product

def dot(x,y): return sum(a*b for a,b in zip(x,y))
def mat(A,B,I,J):
    a,b=len(A),len(B)
    S={x+y:(r,c) for r,x in enumerate(A) for c,y in enumerate(B)}
    assert len(S)==a*b
    assert I==[i for i in range(A[0],A[-1]+1) if i not in A and all(i+y in S for y in B)]
    assert J==[j for j in range(B[0],B[-1]+1) if j not in B and all(j+x in S for x in A)]
    def cent(pairs):
        Z=[[F(0) for _ in B] for _ in A]
        for r,c in pairs: Z[r][c]=1
        R=[sum(row) for row in Z];C=[sum(row[c] for row in Z) for c in range(b)];T=sum(R)
        return [Z[r][c]-F(R[r],b)-F(C[c],a)+F(T,a*b) for r,c in product(range(a),range(b))]
    return S,[cent(S[i+y] for y in B) for i in I],[cent(S[j+x] for x in A) for j in J]

def check(a,k,rng):
    m=2*a+1;A=list(range(0,2*a,2));B=[h*m+t for h in range(k) for t in (0,1)]
    I=[2*u+1 for u in range(a-1)];J=[h*m+1+2*r for h in range(k-1) for r in range(1,a)]
    S,M,N=mat(A,B,I,J)
    for u,r in product(range(a-1),range(1,a)):
        for h in range(k-1):
            j=h*(a-1)+r-1
            assert dot(M[u],N[j])==-int(u==r-1)
            assert (I[u]+J[j] not in S)==(u==a-1-r)
    pp=[rng.randint(1,10) for _ in I];qq=[rng.randint(1,10) for _ in J]
    p=[F(x,sum(pp)) for x in pp];q=[F(x,sum(qq)) for x in qq]
    U=[sum(p[i]*M[i][c] for i in range(len(I))) for c in range(a*2*k)]
    V=[sum(q[j]*N[j][c] for j in range(len(J))) for c in range(a*2*k)]
    g=[(p[i-1] if i>0 else 0)-(p[i] if i<a-1 else 0) for i in range(a)]
    v=[[sum(q[h*(a-1)+r-1]*(int(i<r)-F(r,a)) for r in range(1,a)) for i in range(a)] for h in range(k-1)]
    z=[sum(vh[i] for vh in v) for i in range(a)]
    D=sum(p[i]*q[j] for i,j in product(range(len(I)),range(len(J))) if I[i]+J[j] not in S)
    assert dot(U,U)==F(k,2)*dot(g,g)
    assert dot(V,V)==2*sum(dot(vh,vh) for vh in v)
    assert dot(U,V)==dot(g,z)
    assert D==dot(g,z[::-1])
    assert sum(g)==sum(z)==0 and dot([F(2*i-a+1,2) for i in range(a)],g)==1
    assert z[0]-z[-1]==1 and all(z[i]>=z[i+1] for i in range(a-1))
    return len(I)*len(J)

def scalar(a,k):
    n=(2*a+1)*(k-1)+1;h2=F(3*(a-1),a*(a+1))
    assert 0<h2<=F(1,2)
    if k==2:
        c2=F(16*a*(a*a-1),n**3);R=3-c2*(F(7,6)-h2/3)
        assert R>0 and R*R>4*c2*h2
    elif k==3:
        c2=F(16*a*(a*a-1),n**3);R=1-c2*(F(3,2)-h2)
        assert R>0 and R*R>4*c2*h2
    else:
        l=k-1;c2=F(4*a*(a*a-1),n**3);R=F(1,2)-l*c2*(1+l*(1-2*h2))
        assert R>0 and R*R>4*l*l*c2*h2

if __name__=='__main__':
    rng=Random(126);tests=0;shifts=0
    for a,k in product(range(2,13),range(2,10)):
        shifts+=check(a,k,rng);tests+=1
    for a,k in product(range(2,501),range(2,101)):
        scalar(a,k)
    print(f'PASS {tests} literal support pairs, {shifts} exact shift interactions; {499*99} scalar certificates')
