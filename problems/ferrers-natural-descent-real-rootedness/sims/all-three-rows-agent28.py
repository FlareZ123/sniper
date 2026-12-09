#!/usr/bin/env python3
"""Symbolic uniform certificates for natural-descent RR of all three-row shapes."""
from fractions import Fraction as Q
from math import comb,factorial,prod
from pathlib import Path
from runpy import run_path

class Poly:
    def __init__(self,v=0):
        if isinstance(v,Poly):self.c=v.c.copy()
        elif isinstance(v,dict):self.c={k:w for k,w in v.items() if w}
        else:self.c={(0,0,0):v} if v else {}
    def __add__(self,other):
        out=self.c.copy()
        for k,v in Poly(other).c.items():out[k]=out.get(k,0)+v
        return Poly(out)
    __radd__=__add__
    def __neg__(self):return Poly({k:-v for k,v in self.c.items()})
    def __sub__(self,other):return self+-Poly(other)
    def __rsub__(self,other):return Poly(other)+-self
    def __mul__(self,other):
        out={}
        for k,v in self.c.items():
            for l,w in Poly(other).c.items():
                kl=tuple(i+j for i,j in zip(k,l));out[kl]=out.get(kl,0)+v*w
        return Poly(out)
    __rmul__=__mul__
    def __pow__(self,n):
        ans=Poly(1);assert n>=0
        for _ in range(n):ans=ans*self
        return ans
    def __eq__(self,other):return self.c==Poly(other).c
    def positive(self):
        assert self.c and all(v>0 for v in self.c.values()) and self.c.get((0,0,0),0)>0
        return (len(self.c),min(self.c.values()),self.c[(0,0,0)])

X=Poly({(1,0,0):1});Y=Poly({(0,1,0):1});Z=Poly({(0,0,1):1})

def coeff(c,e,d):
    A=(d+1)*(e+1)*(d+e+2)
    B=c*d*d+4*c*d*e+7*c*d+c*e*e+5*c*e+6*c+d*d*e+d*d+2*d*e*e+5*d*e+3*d+e**3+4*e*e+5*e+2
    C=4*c*c*d+2*c*c*e+6*c*c+c*d*d+4*c*d*e+3*c*d+3*c*e*e+9*c*e+4*c+d*e*e+d*e+e**3+3*e*e+2*e
    D=2*c*(c+e)*(c+e+1)
    return A,B,C,D

def peval(co,m):return sum(v*m**(len(co)-1-i) for i,v in enumerate(co))

def resultant_coeff(A,B,C,D,L,K):
    R2=3*A*A*K-A*B*L-2*A*C+B*B
    R1=3*A*A*K*K-2*A*B*K*L-4*A*C*K+A*C*L*L+3*A*D*L+2*B*B*K-B*C*L-2*B*D+C*C
    R0=A*A*K**3-A*B*K*K*L-2*A*C*K*K+A*C*K*L*L+3*A*D*K*L-A*D*L**3+B*B*K*K-B*C*K*L-2*B*D*K+B*D*L*L+C*C*K-C*D*L+D*D
    return A*A,R2,R1,R0

def cubic_cert(c,e,d):
    b=c+e;a=b+d;co=coeff(c,e,d);A,B,C,D=co
    B1=3*A*b-B;C1=3*A*b*b-2*B*b+C;D1=A*b**3-B*b*b+C*b-D
    for n,p in [('A',A),('B',B),('C',C),('D',D),('BC-AD',B*C-A*D),('B1',B1),('C1',C1),('D1',D1),('B1C1-AD1',B1*C1-A*D1)]:print(n,p.positive())
    for L,K,name,r,s in [(-1,0,'left',0,1),(a+b,a*b,'right',-a,-b)]:
        R3,R2,R1,R0=resultant_coeff(A,B,C,D,L,K)
        assert R0==peval(co,r)*peval(co,s)
        for n,p in [('R2',R2),('R1',R1),('R0',R0),('R2R1-R3R0',R2*R1-R3*R0)]:print(name,n,p.positive())

def quadratic_cert(c,e,d):
    b=c+e;a=b+d
    if d==0:
        h=b+1; A=(e+1)*(e+2);B=(e+2)*(e+1+2*c);C=2*c*(b+1)
    elif e==0:
        h=a; A=(d+1)*(d+2);B=(d+1)*(d+2+4*c);C=2*c*(c+1)
    else:raise ValueError
    for m in [-2,-1,0,1]:assert peval(coeff(c,e,d),m)==(m+b)*peval((A,B,C),m)
    for n,p in [('A',A),('B',B),('C',C),('center<b',2*A*b-B),('left lens',B*B+A*B-2*A*C),('right lens',B*B-(h+b)*A*B+2*h*b*A*A-2*A*C),('shift B',2*A*(h-1)-B),('shift C',A*(h-1)**2-B*(h-1)+C)]:print(n,p.positive())

def main():
    print('generic c=X+2,e=Y+1,d=Z+1');cubic_cert(X+2,Y+1,Z+1)
    print('d=0,e=Y+1');quadratic_cert(X+2,Y+1,0)
    print('e=0,d=Y+2');quadratic_cert(X+2,0,Y+2)
    c=X+2;e=Y;d=Z;b=c+e;a=b+d;co=coeff(c,e,d)
    # Symbolic determinant identity (cubic in m) checked by four evaluations.
    for m in [-2,-1,0,1]:
        M=[[(a+1)*(a+2),(a+2)*(m+a),(m+a)*(m+a+1)],
           [b*(b+1),(b+1)*(m+b),(m+b)*(m+b+1)],
           [(c-1)*c,c*(m+c),(m+c)*(m+c+1)]]
        det=M[0][0]*(M[1][1]*M[2][2]-M[1][2]*M[2][1])-M[0][1]*(M[1][0]*M[2][2]-M[1][2]*M[2][0])+M[0][2]*(M[1][0]*M[2][1]-M[1][1]*M[2][0])
        assert det==peval(co,m)
        assert peval(coeff(c,0,0),m)==2*(m+c)**2*(m+c+1)
        assert peval(coeff(c,0,1),m)==2*(m+c)*(m+c+1)*(c+3*m)
    # Numerically independent exact checks of resultant coefficient formula.
    # Multiplication on Q[z]/(P/A): characteristic polynomial of z^2+Lz+K.
    from itertools import product
    ns=run_path(str(Path(__file__).with_name('double-hook-agent28.py')))
    mul=ns['mul'];add=ns['add'];scale=ns['scale'];divrem=ns['divrem'];ev=ns['ev'];order_count=ns['order_count'];row_word_poly=ns['row_word_poly'];roots=ns['all_roots_closed']
    reschecks=0
    for c,e,d,L,K in product(range(2,5),range(3),range(3),[-2,1,3],[-1,0,3]):
        co=coeff(c,e,d); A,B,C,D=co
        modulus=[Q(D,A),Q(C,A),Q(B,A),Q(1)]
        cols=[divrem(mul([K,L,1],[0]*j+[1]),modulus)[1] for j in range(3)]
        for w in [0,1,2,3]:
            M=[[Q(w if i==j else 0)+(cols[j][i] if i<len(cols[j]) else 0) for j in range(3)] for i in range(3)]
            det=M[0][0]*(M[1][1]*M[2][2]-M[1][2]*M[2][1])-M[0][1]*(M[1][0]*M[2][2]-M[1][2]*M[2][0])+M[0][2]*(M[1][0]*M[2][1]-M[1][1]*M[2][0])
            assert A*A*det==peval(resultant_coeff(*co,L,K),w)
        reschecks+=1
    # Independent MacMahon determinant, original tableau DP and exact Sturm counts.
    detchecks=dpchecks=jacobi=0
    for a in range(2,25):
        for b in range(2,a+1):
            h=a;n=h+b-1;d=b-1
            def base(m):return Q(prod(range(m,m+h))*prod(range(m+1,m+b)),factorial(h)*factorial(b))
            for k in range(d+1):
                assert sum((-1)**i*comb(n+1,i)*base(k-i+1) for i in range(k+1))==Q(comb(h-1,k)*comb(b-1,k),k+1)
                jacobi+=1
            for c in range(2,b+1):
                shape=(a,b,c);co=coeff(c,b-c,a-b)
                def omega(m):return Q(prod(range(m,m+a))*prod(range(m+1,m+b))*prod(range(m+2,m+c))*peval(co,m),factorial(a+2)*factorial(b+1)*factorial(c))
                for m in range(1,6):assert omega(m)==order_count(shape,m),(shape,m);detchecks+=1
                if a<=10:
                    n=sum(shape);h=max(a,b+1,c+2);dg=n-h
                    f=[sum((-1)**i*comb(n+1,i)*omega(k-i+1) for i in range(k+1)) for k in range(dg+1)]
                    assert f==row_word_poly(shape),(shape,f)
                    bound=1+max(abs(v/f[-1]) for v in f[:-1]) if dg else 1
                    assert roots(f,-bound,0),(shape,f);dpchecks+=1
    print(f'{reschecks} resultant identities, {jacobi} Jacobi numerator coefficients, {detchecks} determinant comparisons, {dpchecks} tableau DP and Sturm counts: PASS')

if __name__=='__main__':main()
