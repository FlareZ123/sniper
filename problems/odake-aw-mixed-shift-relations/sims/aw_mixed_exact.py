"""Exact Askey-Wilson mixed parameter shift checks (Python 3 + SymPy).
Direct terminating 4phi3 construction; no use of the connection or recurrence
formulas to construct the polynomials under test.
"""
from functools import lru_cache
from math import prod
import argparse
import sympy as s

t=s.Symbol('t')
q=s.Rational(1,4)
qh=s.Rational(1,2)
Q=s.Rational
D=s.QQ.algebraic_field(s.I)

def poly(x): return s.Poly(x,t,domain=D)
def poch(a,n):
    assert n>=0
    return prod(1-a*q**r for r in range(n))
@lru_cache(None)
def aw(n,R):
    if n<0:return poly(0)
    a,b,c,d=R; pi=prod(R)
    fac=poly(1); res=poly(0)
    for k in range(n+1):
        if k:
            r=k-1
            fac *= poly(1-2*a*q**r*t+a*a*q**(2*r))
        coeff=poch(q**(-n),k)*poch(pi*q**(n-1),k)*q**k/poch(q,k)
        coeff*=prod(poch(a*u*q**k,n-k) for u in (b,c,d))
        res += fac.mul_ground(coeff)
    res=res.mul_ground(1/(2**n*a**n*poch(pi*q**(n-1),n)))
    assert res.degree()==n and res.LC()==1
    return res

def rho(a):return (a+1/a)/2

def Rcoef(k,R,i):
    a=R[i]; others=R[:i]+R[i+1:]; pi=prod(R)
    return prod(1-a*u*q**k for u in others)*poch(pi*q**(k-1),k)/(2*a*poch(pi*q**k,k+1))
def Bcoef(k,R,i):
    if k<=0:return s.S(0)
    a=R[i]; b,c,d=R[:i]+R[i+1:]; pi=prod(R)
    return -a*(1-q**k)*prod(1-u*q**(k-1) for u in (b*c,b*d,c*d))/(2*(1-pi*q**(2*k-2))*(1-pi*q**(2*k-1)))
def up(R,i):return R[:i]+(R[i]*q,)+R[i+1:]
def coeffs(n,O):
    a,b,c,d=O
    R0=(a/q,b/q,c,d); Rc=up(R0,2); Ra=up(R0,0)
    l1=-Rcoef(n+1,R0,2)-Rcoef(n,Rc,3)
    l0=Rcoef(n,Rc,3)*Rcoef(n,R0,2)
    def j1(k):return Bcoef(k,R0,0)+Bcoef(k,Ra,1)
    def j2(k):return Bcoef(k,R0,0)*Bcoef(k-1,Ra,1)
    return (l0*j2(n),l0*j1(n)+l1*j2(n+1),l0+l1*j1(n+1)+j2(n+2),l1+j1(n+2),s.S(1))

def ev(p,z):return p.eval((z+1/z)/2)
def A(z,a,b):return (1-a*z)*(1-b*z)/(1-z*z)
def verify_forward(n,O,co):
    a,b,c,d=O
    M=poly((t-rho(c))*(t-rho(d)))
    fn=aw(n,O)
    rhs=sum((aw(n+k,O).mul_ground(h) for k,h in zip(range(-2,3),co)),poly(0))
    scale=q**(-n)*(1-a*b*q**(n-1))*(1-a*b*q**(n-2))
    for z in [Q(3),Q(5),Q(7,3)]:
        U=A(z,a/q,b/q)*A(qh*z,a/qh,b/qh)
        V=A(z,a/q,b/q)*A(1/(qh*z),a/qh,b/qh)+A(1/z,a/q,b/q)*A(z/qh,a/qh,b/qh)
        W=A(1/z,a/q,b/q)*A(qh/z,a/qh,b/qh)
        lhs=M.eval((z+1/z)/2)*(U*ev(fn,q*z)+V*ev(fn,z)+W*ev(fn,z/q))
        assert s.expand(lhs-scale*ev(rhs,z))==0,(n,O,z,lhs,scale*ev(rhs,z))

def main():
    parser=argparse.ArgumentParser();parser.add_argument('--max-n',type=int,default=5)
    parser.add_argument('--skip-complex',action='store_true')
    args=parser.parse_args()
    params=[(Q(1,16),Q(1,10),Q(1,3),Q(1,5)),(-Q(1,16),-Q(1,10),Q(1,3),Q(1,5)),(Q(1,16),Q(1,10),Q(1,3),Q(1,3)),(Q(1,16),Q(1,16),Q(1,4),Q(1,4))]
    if not args.skip_complex: params.append((Q(1,16)+s.I/32,Q(1,16)-s.I/32,Q(1,5)+s.I/6,Q(1,5)-s.I/6))
    counts=[0,0,0]
    for O in params:
        a,b,c,d=O;R0=(a/q,b/q,c,d);Ra=up(R0,0);Rc=up(R0,2);S=up(Rc,3)
        M=poly((t-rho(c))*(t-rho(d)))
        for n in range(args.max_n+1):
            for R,i in [(R0,0),(Ra,1),(R0,2),(Rc,3)]:
                Z=up(R,i)
                assert poly(t-rho(R[i]))*aw(n,Z)==aw(n+1,R)-aw(n,R).mul_ground(Rcoef(n,R,i))
                assert aw(n,R)==aw(n,Z)+aw(n-1,Z).mul_ground(Bcoef(n,R,i))
                counts[0]+=2
            co=coeffs(n,O)
            rhs=sum((aw(n+k,O).mul_ground(h) for k,h in zip(range(-2,3),co)),poly(0))
            assert M*aw(n,S)==rhs
            if n>=2: assert s.expand(co[0])!=0
            counts[1]+=1
            verify_forward(n,O,co)
            counts[2]+=3
        print('PASS',O,counts,flush=True)
    print('PASS total checks',sum(counts),counts)
if __name__=='__main__':main()
