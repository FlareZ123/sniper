"""Exact rational regression checks for the finite polynomial plateau theorem.

Run: python3 finite_polynomial_plateau1.py
No third-party packages; this is a finite test, not the general proof.
"""
from fractions import Fraction as F
from itertools import product
import random


def mul(A, B, w):
    n = len(w)
    return [[sum((A[i][k]*B[k][j]*w[k] for k in range(n)), F(0))
             for j in range(n)] for i in range(n)]


def mv(A, w):
    return [sum((a*b for a,b in zip(row,w)), F(0)) for row in A]


def dot(x,y,w):
    return sum((a*b*c for a,b,c in zip(x,y,w)), F(0))


def hs2(A,w):
    return sum((A[i][j]**2*w[i]*w[j] for i in range(len(w))
                for j in range(len(w))), F(0))


def obs(A,w):
    z=mv(A,w)
    M=mul(A,A,w)
    v=mv(M,w)
    return dot(z,[1]*len(w),w), dot(z,z,w), dot(z,v,w), hs2(M,w)


def params(A,p):
    d=mv(A,p)
    w=[x*(a-F(1,4))**2 for x,a in zip(p,d)]
    E,S,R,Q=obs(A,w)
    q=hs2(mul(A,A,p),p)
    m1=dot(d,[1]*len(p),p)
    m2=dot(d,d,p)
    c=F(1,64)
    psi=(sum((x*(a-F(1,4))**2*(a-F(1,2))**2
              for x,a in zip(p,d)), F(0))+(m1-F(5,16))**2
         +E*E-2*R+Q+(c*E-S-c**3/6)**2)
    B=m2+(S+Q)/4096
    score=B+psi*q/4194304
    assert E*E-2*R+Q>=0 and psi>=0
    return d,(E,S,R,Q),q,m2,psi,B,score


def compress(A,p,lab):
    n=len(p)
    mass={a:sum((p[i] for i in range(n) if lab[i]==a),F(0)) for a in set(lab)}
    values={(a,b):sum((p[i]*p[j]*A[i][j]
                       for i in range(n) if lab[i]==a
                       for j in range(n) if lab[j]==b),F(0))/(mass[a]*mass[b])
            for a,b in product(mass,repeat=2)}
    return [[values[a,b] for b in lab] for a in lab]


def test(A,p,lab):
    U=compress(A,p,lab)
    d,H,q,m2,psi,B,V=params(A,p)
    u,H0,q0,m20,psi0,B0,V0=params(U,p)
    delta=dot([a-b for a,b in zip(d,u)],[a-b for a,b in zip(d,u)],p)
    assert delta==m2-m20
    w=[x*(a-F(1,4))**2 for x,a in zip(p,u)]
    h=obs(A,w); h0=obs(U,w)
    S=h[1]-h0[1]; D=h[3]-h0[3]; K=S+D
    X=mul(A,A,w); Y=mul(U,U,w)
    XY=[[a-b for a,b in zip(row,row0)] for row,row0 in zip(X,Y)]
    assert h[0]==h0[0] and S>=0 and D>=hs2(XY,w)
    assert abs(h[2]-h0[2])<=2*K
    assert B-B0>=delta/2+K/8192
    for a,b in zip(H,H0):
        assert abs(a-b)<=92*delta+10*K<=100000*(B-B0)
    assert abs(psi-psi0)<=1300024*(B-B0)
    assert psi0>0
    assert q>=q0 and V-V0>=(B-B0)/2+psi*(q-q0)/4194304
    if A!=U:
        assert q>q0 and V>V0
    else:
        assert V==V0


def sym(n,values):
    A=[[F(0)]*n for _ in range(n)]
    for (i,j),v in zip(((i,j) for i in range(n) for j in range(i,n)),values):
        A[i][j]=A[j][i]=v
    return A


def witness(n):
    p=[F(1,4*n)]*n+[F(3,8)]*2
    N=n+2
    A=[[F(0)]*N for _ in range(N)]
    for i in range(n):
        x=F(2*i+1,2*n)
        for j in range(n):
            A[i][j]=F(0) if i+j<n-1 else F(1,2) if i+j==n-1 else F(1)
        for j in range(n,N):
            A[i][j]=A[j][i]=(2-x)/3
    for i,j in product(range(n,N),repeat=2):
        A[i][j]=F(1,6)+(F(1,12) if i==j else -F(1,12))
    U=compress(A,p,list(range(n))+[n,n])
    d,H,q,m2,psi,B,V=params(A,p)
    d0,H0,q0,m20,psi0,B0,V0=params(U,p)
    c=F(1,64)
    exact=c**4/(16*n**3)+c**6/(144*n**4)
    assert d==d0==[F(1,2)]*n+[F(1,4)]*2
    assert H==H0 and B==B0 and psi==psi0==exact
    assert q-q0==F(1,65536)
    assert V-V0==exact/F(4194304*65536)


def main():
    vals=[F(0),F(1,2),F(1)]
    count=0
    for n in (2,3):
        p=[F(1,n)]*n
        parts=[[0]*n] if n==2 else [[0]*n,[0,0,1],[0,1,0],[0,1,1]]
        for values in product(vals,repeat=n*(n+1)//2):
            A=sym(n,values)
            for lab in parts:
                test(A,p,lab); count+=1
    rng=random.Random(12092026)
    for _ in range(250):
        n=rng.randrange(2,8)
        m=[rng.randrange(1,9) for i in range(n)]
        p=[F(a,sum(m)) for a in m]
        A=sym(n,[F(rng.randrange(9),8) for i in range(n*(n+1)//2)])
        lab=[rng.randrange(max(1,n//2)) for i in range(n)]
        test(A,p,lab); count+=1
    print('Exact finite compression checks:',count)
    for n in range(1,21): witness(n)
    print('Exact fixed-gap approximation witnesses: n=1,...,20')
    print('PASS')

if __name__=='__main__': main()
