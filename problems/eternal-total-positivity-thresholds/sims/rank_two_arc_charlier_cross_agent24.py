"""Exact diagnostics for cross-coupled Charlier congruence, not proof by enumeration."""
from fractions import Fraction as F
from math import comb, factorial
import sympy as sp

def moments(n,u,w):
    m=[sp.Integer(1)]
    for k in range(1,n+1):
        m.append(sp.expand(sum(comb(k-1,j-1)*(u if j%2==0 else sp.I*w)*m[k-j] for j in range(1,k+1))))
    return m

def ep_nilpotent(A,c):
    n=A.rows; total=power=sp.eye(n)
    for k in range(1,n):
        power=power*A
        total=total+c**k*power/factorial(k)
    return total

def check(d,u,w):
    n=d+1
    plus=sp.Matrix(n,n,lambda i,j: comb(j,i) if i<j else 0)
    minus=sp.Matrix(n,n,lambda i,j: (-1)**(j-i)*comb(j,i) if i<j else 0)
    A=(plus-minus)/2; B=(plus+minus)/2
    assert B==-plus*minus/2
    mr=moments(2*d,u,0);mc=moments(2*d,u,w)
    G=sp.Matrix(n,n,lambda i,j:mr[i+j]);H=sp.Matrix(n,n,lambda i,j:mc[i+j])
    T=ep_nilpotent(A,-sp.I*w)
    assert T.det()==1
    K=sp.zeros(n)
    ap=[sp.eye(n)]; bp=[sp.eye(n)]
    for j in range(1,d+1): ap.append(ap[-1]*A);bp.append(bp[-1]*B)
    for p in range(d+1):
        for q in range(d+1):
            if p+2*q>d or 2*p+q>d: continue
            K+=(sp.I*w)**(p+q)*(ap[p]*bp[q]).T*G*(bp[p]*ap[q])/factorial(p)/factorial(q)
    assert (T.T*H*T-K).applyfunc(sp.expand)==sp.zeros(n)
    assert sp.expand(K.det()-H.det())==0
    return n*n

if __name__=='__main__':
    count=sum(check(d,sp.Rational(u),sp.Rational(w)) for d in range(1,8) for u,w in [(1,1),(3,2),(5,-1)])
    chaos=0
    for d in range(1,129):
        for i in range(d+1):
            for j in range(d-i+1):
                assert i+j<=d
                assert i*j<=d*d//4
                chaos+=1
    c=F(997,1000); pi2=F(484,49); s=F(21,16)
    assert 1-pi2/(2*44**2)>c
    assert pi2/(F(29,5)*c**3)<s*s
    assert 1+s*s/2+s**4/24/(1-s*s/30)<2
    assert all(F(d**3,11*(d+1))*F(10,7)<s*s for d in [3,4])
    assert F(12*7,11*6)<s*s
    print('PASS',count,'exact complex Gram entries,',chaos,'chaos coefficient inequalities, exact angular constants')
