"""Independent exact checks of the rank-two closed coefficient formula.
Uses interpolation from projections, not the trace/Selberg derivation.
"""
import argparse
import random
from fractions import Fraction
import sympy as sp
from spectral_interpolation import exact_poly, x


def rank_two_poly(A,b,c,group):
    n=len(A); assert n>=4
    a=list(map(sp.Rational,A));mu=sum(a)/n
    z=[t-mu for t in a];v=sum(t*t for t in z);w=sum(t**3 for t in z);q=sum(t**4 for t in z)
    K=n if group=='U' else n+1;D=K+1
    g=v/D; a0=2*mu
    L=sp.Rational(4*D-2*n,n*(n-1))
    h=a0*a0+(2-L)*g
    C=2*((n-2)*mu*v-w)/((n-1)*D)
    E=((n*n-3*n+3)*v*v-n*(n-1)*q)/(n*(n-1)*K*D)
    b,c=sp.Rational(b),sp.Rational(c);s=b+c;p=b*c
    return sp.Poly(x**(n-4)*(x**4-a0*s*x**3+(h*p-g*s*s)*x*x+C*p*s*x+E*p*p),x,domain=sp.QQ)


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--max-d',type=int,default=10);ap.add_argument('--cases',type=int,default=40);args=ap.parse_args();rng=random.Random(135)
    count=0;rr=0;both_indef=0
    for n in range(4,args.max_d+1):
        for group in ('U','O'):
            for k in range(args.cases):
                A=[rng.randrange(-9,10) for _ in range(n)]
                b,c=rng.randrange(-9,10),rng.randrange(-9,10)
                if k%3==0:A=list(map(abs,A))
                if k%3==1:b,c=abs(b),abs(c)
                p=rank_two_poly(A,b,c,group)
                q=exact_poly(A,[b,c]+[0]*(n-2),group)
                assert p==q,(n,group,A,b,c,p,q)
                count+=1
                if min(A)>=0 or max(A)<=0 or b*c>=0:
                    assert sum(f.count_roots(-sp.oo,sp.oo)*m for f,m in q.sqf_list()[1])==n,(n,group,A,b,c,q)
                    rr+=1
                else:both_indef+=1
            print('n',n,group,'closed formula checks',count,'exact RR cases',rr,flush=True)
    print('TOTAL',count,'coefficient matches,',rr,'theorem RR checks,',both_indef,'both-indefinite coefficient-only checks',flush=True)
if __name__=='__main__':main()
