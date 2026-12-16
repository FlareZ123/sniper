#!/usr/bin/env python3
"""Exact ternary phase certificate. Compile integer-only C++ companion then
propagate rational entropy intervals. No float, no third-party packages.
"""
from fractions import Fraction as Q
from pathlib import Path
from tempfile import TemporaryDirectory
from subprocess import check_call,check_output
from math import comb,factorial
from simple4_agent9 import lg,entropy_bit
from transpose20_agent9 import S,I,iv,em,B,pois,show

FULL=18; M=60; N=120

def load_stats():
    with TemporaryDirectory() as tmp:
        exe=str(Path(tmp)/'cert')
        src=str(Path(__file__).with_suffix('.cpp'))
        check_call(['g++','-O3','-std=c++17',src,'-o',exe])
        rows=check_output([exe],text=True).splitlines()
    scale=int(rows[0]);assert scale==2**56 and len(rows)==M
    J=[iv(0),iv(0)];E=[iv(0),iv(0)]
    def cv(a,b):return I(a*S//scale,-((-b*S)//scale))
    for line in rows[1:]:
        n,l,u,a,b,miss=map(int,line.split());assert n==len(J)
        J.append(cv(l,u));E.append(cv(a,b))
        if n in [2,3,10,18,19,25,40,60]:
            show('Jminus_'+str(n),J[-1])
            if n<=FULL:show('epsilon_'+str(n),E[-1])
    return J,E

def jbound(r,J):
    if r<=M:return J[r]
    # Union of minus-decomposable children, conditional on both positive.
    a=2*Q(5,6)**r/(1-Q(2,2**r))
    return I(0,(min(Q(1),a)*lg(r-1)).hi)

def ambiguity(n,J):
    p1=Q(3,3**n);p2=Q(3*(2**n-2),3**n);p3=1-p1-p2;pp=2*p2/3
    e=p1*lg(3)+pp*lg(2)+(p2/3)*jbound(n,J)
    for r in range(2,n):
        w=Q(comb(n,r)*(2**r-2),3**n)
        e+=w*jbound(r,J)
    extra=pp*lg(n-1)+entropy_bit(p1)+(pp+p3)*entropy_bit(pp/(pp+p3))
    return I(max(0,e.lo),e.hi+extra.hi)

def entropies(J,E):
    H=[iv(0),iv(0)]
    for n in range(2,N+1):
        p=[Q(comb(n,k)*2**(n-k),3**n) for k in range(n+1)]
        C=n*lg(3)-lg(factorial(n))+3*sum((p[k]*lg(factorial(k)) for k in range(n+1)),iv(0))
        eps=E[n] if n<=FULL else ambiguity(n,J)
        v=(C+3*sum((p[k]*H[k] for k in range(n)),iv(0))-eps)/(1-3*p[n])
        H.append(I(max(0,v.lo),min(v.hi,lg(factorial(n)).hi)))
        if n in [2,10,18,25,41,60,120]:show('H_'+str(n),H[-1])
    return H

def b(t,H):
    v=sum((pois(t,n)*H[n] for n in range(N+1)),iv(0))/t
    tail=t*pois(t,N-1)/(2*(1-t/N))
    return B(t)/t+I(v.lo,v.hi+tail.hi)

def j_poisson_upper(s,J):
    p=1-em(s);a=sum((pois(2*s,r)*(1-Q(2,2**r))*J[r] for r in range(2,M+1)),iv(0))
    # r>M, log(r-1)<=r; exponential tilting to Pois(5s/3).
    l=5*s/3;assert l<M+1
    tail=2*em(s/3)*l*pois(l,M)/(1-l/(M+1))
    return (a+I(0,tail.hi))/(p*p)

def crosscheck(J,E):
    # Independently enumerate the literal supported permutations through n=8.
    from collections import Counter
    from finite_pattern_agent9 import laws
    from simple4_agent9 import weighted_logs,mul_scaled_pair,split_stats
    D,W=laws((0,2,1),8);H=[iv(0),iv(0)]
    for n in range(2,9):
        j=split_stats(D,W,n)[0][1]
        v=lg(D[n])-lg(factorial(n))-mul_scaled_pair(weighted_logs(Counter(W[n].values())),factorial(n),D[n])
        H.append(v)
        p=[Q(comb(n,k)*2**(n-k),3**n) for k in range(n+1)]
        e=n*lg(3)-lg(factorial(n))+3*sum((p[k]*(lg(factorial(k))+H[k]) for k in range(n+1)),iv(0))-H[n]
        assert j.lo<=J[n].hi and j.hi>=J[n].lo and e.lo<=E[n].hi and e.hi>=E[n].lo
    print('Independent literal finite laws agree through n=8.')

def main():
    J,E=load_stats();crosscheck(J,E);H=entropies(J,E);u=Q(41);t=Q(25)
    bu=b(u,H);bt=b(t,H)
    tail=j_poisson_upper(t,J)/(3*t)+37*em(t)
    lo=bt-tail
    for name,x in [('b(41)',bu),('b(25)',bt),('Jminus Poisson(25)',j_poisson_upper(t,J)),('total loss upper',tail),('lower A(25)',lo)]:show(name,x)
    assert bu.hi*100000<118554*S
    assert lo.lo*100000>118557*S
    print('PASS: A(41) < 1.18554 < 1.18557 < A(25), arity 3.')
if __name__=='__main__':main()
