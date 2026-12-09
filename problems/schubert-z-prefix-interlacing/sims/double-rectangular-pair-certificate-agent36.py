#!/usr/bin/env python3
"""Exact all-rank width 2..4 double-rectangular finite-pair certificate.
Requires Python 3, SymPy, C++17 and GMP. Run from any directory.
"""
import argparse
import math
from pathlib import Path
import subprocess
import tempfile
import sympy as s

m,A,B,y,M,t=s.symbols('m A B y M t')
V=(M,A,B)


def rising(k,c):
    return math.prod(range(k,k+c))


def p(n,c,k,a=A,b=B):
    C=b*(b+1)/2+a*b
    q=(a+b)*(n+c-1)*(2*k+c)+b*(n-2*k)*(2*k+c)+C*(-k*k+(2*n-3)*k+c*(n-2))
    return math.factorial(c)*sum(s.rf(n+1,j)/math.factorial(j)*rising(k,j)*rising(k+j+2,c-j) for j in range(c+1))+s.rf(n+1,c-2)*rising(k,c)*q


def symbol(n,c):
    v=[s.expand(p(n,c,k)) for k in range(c+3)]
    out=0
    for j in range(c+3):
        out+=s.ff(m,j)/math.factorial(j)*v[0]*y**j
        v=[b-a for a,b in zip(v,v[1:])]
    return s.Poly(s.expand(out),y)


def ordinary(c,m0,par,a=A,b=B):
    n=s.Integer(2*m0-par)
    Q=sum(math.comb(m0,k)*p(n+1,c,k,a,b)*y**k for k in range(m0+1))
    L=sum(math.comb(m0,k)*((n+1)/2-k)*p(n,c,k,a,b)*y**k for k in range(m0+1))
    return Q,L


def input_data(c,par,cut):
    if cut<0:
        q,l=ordinary(c,-cut,par)
    else:
        n=2*m-par
        P=symbol(n,c);Q=symbol(n+1,c)
        q=Q.as_expr().subs(m,M+cut)
        l=(((n+1)/2-m*y)*P.as_expr()-y*(1-y)*P.diff().as_expr()).subs(m,M+cut)
    q,l=(s.Poly(v,y,*V).clear_denoms()[1] for v in (q,l))
    dq,dl=q.degree(y),l.degree(y)
    bounds=[int(dl*q.degree(v)+dq*l.degree(v)) for v in V]
    # Every coefficient of the Sylvester determinant is bounded by the
    # product of the row l1 norms times the number of permutations.
    bound=math.factorial(dq+dl)*sum(abs(int(x)) for x in q.coeffs())**dl*sum(abs(int(x)) for x in l.coeffs())**dq
    bits=bound.bit_length()+2
    lines=[' '.join(map(str,(dq,dl,*bounds,bits)))]
    for a,d in [(q,dq),(l,dl)]:
        for i in range(d+1):
            ts=[(j,k,r,int(v)) for (h,j,k,r),v in a.terms() if h==i and v]
            lines.append(str(len(ts)))
            lines.extend(' '.join(map(str,row)) for row in ts)
    return '\n'.join(lines)+'\n'


def base_pair(c,m0,par):
    # At (A,B)=(1,1), both ordinary polynomials have positive coefficients.
    Q,L=(s.Poly(x,y,domain=s.QQ) for x in ordinary(c,m0,par,s.Integer(1),s.Integer(1)))
    F=s.Poly(y+1,y,domain=s.QQ)
    while Q.eval(-1)==L.eval(-1)==0:
        Q=Q.exquo(F);L=L.exquo(F)
    # A signed remainder sequence ending at a positive constant certifies
    # strictly positive residues of L/Q. For equal degree reduce modulo Q.
    R=L.rem(Q)
    while not R.is_zero:
        assert Q.degree()==R.degree()+1 and Q.LC()>0 and R.LC()>0,(c,m0,par)
        Q,R=R,-Q.rem(R)
    assert Q.degree()==0 and Q.LC()>0,(c,m0,par)


# (sign, nonzero coefficient count, smallest j with [M^0 A^0 B^j] !=0)
GLOBAL={2:(-1,3076,2),3:(-1,8440,2),4:(1,18676,2)}
LOW={2:{2:[(-1,22,0),(-1,12,0)],3:[(-1,51,0),(-1,35,0)],4:[(1,90,1),(1,68,1)]},
     3:{2:[(-1,22,0),(-1,12,0)],3:[(-1,51,0),(-1,35,0)],4:[(1,92,0),(1,70,0)],5:[(1,143,1),(1,115,1)]},
     4:{2:[(-1,22,0),(-1,12,0)],3:[(-1,51,0),(-1,35,0)],4:[(1,92,0),(1,70,0)],5:[(1,145,0),(1,117,0)],6:[(-1,208,1),(-1,174,1)]}}


def check(exe,c,par,cut,expect):
    result=subprocess.run([str(exe)],input=input_data(c,par,cut),text=True,stdout=subprocess.PIPE,check=True)
    rows=[tuple(map(int,line.split())) for line in result.stdout.splitlines()]
    sign,count,pure=expect
    assert len(rows)==count and all(len(r)==4 and sign*r[3]>0 for r in rows)
    assert min(r[2] for r in rows if r[0]==r[1]==0)==pure
    base_pair(c,c+3 if cut>0 else -cut,par)
    print('PASS',c,par,cut,expect,flush=True)


def main():
    parser=argparse.ArgumentParser();parser.add_argument('--width',type=int,choices=(2,3,4),action='append');args=parser.parse_args()
    with tempfile.TemporaryDirectory() as d:
        exe=Path(d)/'prs'
        source=Path(__file__).with_name('packed-binomial-resultant-agent36.cpp')
        subprocess.run(['g++','-O3','-std=c++17',str(source),'-lgmpxx','-lgmp','-o',str(exe)],check=True)
        for c in args.width or [2,3,4]:
            for par in (0,1):
                for m0,ex in LOW[c].items():
                    check(exe,c,par,-m0,ex[par])
                check(exe,c,par,c+3,GLOBAL[c])

if __name__=='__main__':main()
