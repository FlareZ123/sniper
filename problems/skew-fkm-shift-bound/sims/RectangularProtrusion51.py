#!/usr/bin/env python3
"""Exact certificates for NW punctures of a rectangle plus <=2 boxes.
Requires sympy for the symbolic positivity certificates only.
"""
from fractions import Fraction as Q
from itertools import product
from math import comb, factorial, prod
from PuncturedStaircase51 import endpoints, mul, word
from ProgressionPuncture51 import bareiss


def rectangle_count(a,b):
    n=a*b
    e,rem=divmod(factorial(n),prod(i+j+1 for i in range(a) for j in range(b)))
    assert rem==0
    return e


def shape(a,b,kind):
    if kind=='one': return [b+1]+[b]*(a-1)
    if kind=='horizontal': return [b+2]+[b]*(a-1)
    if kind=='vertical': return [b+1]*2+[b]*(a-2)
    assert kind=='mixed'
    return [b+1]+[b]*(a-1)+[1]


def quotient(a,b,kind):
    S=a+b
    if kind=='one':
        return Q(S,a),[Q(b,a),1]
    if kind=='horizontal':
        return Q(2*S*(S+1),a*(a+1)),[Q(2*b*(b+1),a*(a+1)),1+Q(4*b,a+1),1]
    if kind=='vertical':
        return Q(2*S*(S-1),a*(a-1)),[Q(2*b*(S-1),a*(a-1)),1+Q(2*b,a-1),1]
    assert kind=='mixed'
    R=Q(S*S-1,a*b)
    return R,[1-Q(1,S),R-2+Q(1,S),1]


def residual(a,b,kind):
    assert a>=2 and b>=2 and (a>=3 or kind in ('one','mixed'))
    s,L=min(a,b),max(a,b); K=a+b-3
    R,p=quotient(a,b,kind)
    d0=len(p)-1
    N=a*b+d0
    assert max(x+i for i,x in enumerate(shape(a,b,kind)))-2==K
    eR=rectangle_count(a,b)
    r=Q(eR*prod(range(a*b+1,N)),1)/R
    U=word(range(L-1,L+s-1)); V=word(range(-1,s-1))
    pminus=[sum(p[j]*comb(j,i)*(-1)**(j-i) for j in range(i,len(p))) for i in range(len(p))]
    high=mul(U,p);low=mul(V,pminus)
    assert high[-1]==low[-1]
    f=[r*(x-y) for x,y in zip(high,low)][:-1]
    assert all(x.denominator==1 for x in f)
    return K,[int(x) for x in f]


def full_polynomial(a,b,kind):
    K,f=residual(a,b,kind)
    s,L=min(a,b),max(a,b)
    C=word(i+j for i in range(s) for j in range(L-1))
    return mul(C,f)


def determinant_value(lam,t):
    h=len(lam);mu=[1]+[0]*(h-1)
    def entry(i,j):
        a,r=t+lam[i]-mu[j]-1,lam[i]-mu[j]-i+j
        return comb(a,r) if 0<=r<=a else 0
    return bareiss([[entry(i,j) for j in range(h)] for i in range(h)])


def threshold(s,L):
    K=s+L-3
    return 12*(L+3)*(K-1)*K*K if s==2 else 10*(s+1)*(K-1)*K**(s+1)


def symbolic():
    import sympy as S
    a,b,L,x,y=S.symbols('a b L x y');K=a+b-3
    count=0
    for kind in ('horizontal','vertical'):
        h=kind=='horizontal'
        D=a*(a+1 if h else a-1)
        U=a*(a+1+4*b) if h else a*(a-1+2*b)
        V=2*b*(b+1) if h else 2*b*(a+b-1)
        P=[V,U*K-2*V,D*K*K-U*K+V]
        G=[L*V+D-U,((L+1)*U-3*D)*K-2*(L*V+D-U),
           (L+2)*D*K*K-((L+1)*U-3*D)*K+L*V+D-U]
        preg=[{a:4+x,b:2+y},{a:3,b:6+y}] if h else [{a:3+x,b:2+y}]
        greg=[{a:3+x+y,b:3+x,L:3+x+y},{a:3+x,b:3+x+y,L:3+x+y},{a:3+x,b:2,L:3+x}]
        for polys,regs in ((P,preg),(G,greg)):
            for sub in regs:
                for f in polys:
                    p=S.Poly(f.subs(sub),x,y)
                    assert all(c>=0 for c in p.coeffs()) and p.eval({x:0,y:0})>0
                    count+=1
    assert count==27
    return count


def main():
    print('positive symbolic polynomials:',symbolic())
    seeds=[(2,13),(3,7),(4,6),(5,5)]
    for s,L in seeds:
        assert rectangle_count(s,L)>=threshold(s,L)
    count=0;least=None
    for s,seed in seeds:
        for L in range(s,seed):
            for a,b in sorted({(s,L),(L,s)}):
                for kind in ('one','horizontal','vertical','mixed'):
                    if a==2 and kind in ('horizontal','vertical'):continue
                    if kind=='mixed' and a>b:continue # transpose duplicates
                    K,f=residual(a,b,kind)
                    ep=endpoints(f,K)
                    assert min(ep)>=(len(f)-1)*(K-1),(a,b,kind,ep)
                    count+=1
    print('exact finite residual conductors:',count)
    comparisons=0;values=0
    for a,b in product(range(2,6),repeat=2):
        for kind in ('one','horizontal','vertical','mixed'):
            if a==2 and kind in ('horizontal','vertical'):continue
            if kind=='mixed' and a>b:continue
            lam=shape(a,b,kind);N=sum(lam)-1;F=full_polynomial(a,b,kind)
            assert len(F)==N+1
            for t in range(1,N+1):
                assert sum(c*t**i for i,c in enumerate(F))==factorial(N)*determinant_value(lam,t)
                values+=1
            assert F[0]==0
            comparisons+=1
    print('independent determinant polynomial comparisons:',comparisons,'evaluations:',values)


if __name__=='__main__':
    main()
