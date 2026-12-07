#!/usr/bin/env python3
"""Exact coefficient extraction and fixed-n/all-n scalar certificates for defects 2,3."""
from math import comb
import sympy as s
n,D,r=s.symbols('n D r')
L={1:{0:1,-1:-2,-2:2,-3:-2,-4:1},
   2:{2:13,1:-70,0:165,-1:-254,-2:284,-3:-206,-4:124,-5:-166,-6:159,-7:12,-8:-105,-9:44},
   3:{4:573,3:-3762,2:11186,1:-21192,0:31298,-1:-39998,-2:42862,-3:-36688,-4:27116,-5:-14714,-6:-1766,-7:-4024,-8:33006,-9:-23258,-10:-24838,-11:33232,-12:-2265,-13:-10428,-14:3660},
   4:{6:272445,5:-2171256,4:7911823,3:-18027806,2:30334789,1:-42815438,0:55228711,-1:-66775336,-2:73518810,-3:-70097512,-4:55831998,-5:-37867700,-6:26853234,-7:-17399540,-8:-15165146,-9:41189912,-10:16294377,-11:-90309824,-12:27750547,-13:87167394,-14:-64829143,-15:-28442542,-16:40864723,-17:-3334336,-18:-8582880,-19:2599696}}
DIV={1:8,2:256,3:4096,4:262144}

def coeff_pair(j):
    p=q=0
    for e,a in L[j].items():
        c=s.Rational(a,DIV[j])
        if e<0 and e%2==0:
            h=-e//2;p+=c*s.prod(n+i for i in range(1,h))/s.factorial(h-1)
        elif e<0:
            h=(-e-1)//2;q+=c*s.prod((2*n+2*i-1)/s.Integer(2*i-1) for i in range(1,h+1))
        elif e>0 and e%2:
            h=(e-1)//2
            q+=c*(-1)**(h+1)*s.prod(2*i+1 for i in range(h+1))/s.prod(2*n-(2*i+1) for i in range(h+1))
    return s.factor(p),s.factor(q)

pairs={j:coeff_pair(j) for j in range(1,5)}

def certificate(j):
    p,q=pairs[j];p0,q0=pairs[j-1];p1,q1=pairs[j+1]
    num,den=s.fraction(s.factor((p+q*r)**2-(p0+q0*r)*(p1+q1*r)))
    A2,A1,A0=s.Poly(num,r).all_coeffs()
    K,M=(17,96) if j==2 else (30,300)
    L=16*n+4;U=3*n+1
    H=5*K*A2+L*A1+K*L*A0 if j==2 else K*A2+U*A1+K*U*A0
    assert 3*M+1>=K*K
    for pp in [A2 if j==2 else -A2,-A1,H]:
        assert all(c>0 for c in s.Poly(pp.subs(n,n+M),n).all_coeffs())
    return K,M,A2,A1,A0,den,H

if __name__=='__main__':
    for j,(p,q) in pairs.items():print(j,p,q)
    for j in (2,3):
        K,M,A2,A1,A0,den,H=certificate(j)
        print('j',j,'den',den,'K',K,'N',M)
        print('quadratic polynomials',*[s.factor(x) for x in (A2,A1,A0)])
        for m in range(j+1,M):
            A=4**m;B=comb(2*m,m)
            def b(i):
                p,q=pairs[i];return p.subs(n,m)*A+q.subs(n,m)*B
            assert b(j)**2>b(j-1)*b(j+1),(j,m)
        print('finite and shifted polynomial certificates PASS',j,M)
