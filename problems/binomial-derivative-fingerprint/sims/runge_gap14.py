#!/usr/bin/env python3
# Adapted from problems/binomial-derivative-fingerprint/sims/runge_gap_bound.py
# (Agent 49). Short rational kernel vectors rather than full lattice reduction.
import sys,math,time
import sympy as s
from sympy.polys.domains import QQ,ZZ
from sympy.polys.rings import ring
from sympy.polys.matrices import DomainMatrix
from math import gcd,lcm

def runge(g,h):
    n=g+h;d=gcd(g,h);assert d>1
    k=n//d;D=2*k-1
    R,t=ring('t',QQ)
    Q=t**(h//d)*(1+t)**(g//d)-1
    Ft=-(t**h*(1+t)**g).diff(t)
    inv,_,gg=Ft.gcdex(Q);assert gg==1;inv%=Q
    zero=R.zero;one=R.one
    def mul(x,y,N):
        out=[zero]*(N+1)
        for i,a in enumerate(x[:N+1]):
            if not a:continue
            for j,b in enumerate(y[:N+1-i]):
                if b:out[i+j]=out[i+j]+a*b
        return [a%Q for a in out]
    L=[one]
    for i in range(n):L=mul(L,[one,R(i)],D)
    ts=[t]
    for j in range(1,D+1):
        ts.append(zero)
        a=[one]
        for i in range(h):
            b=ts.copy();b[1]=b[1]-i;a=mul(a,b,j)
        for i in range(1,g+1):
            b=ts.copy();b[0]+=1;b[1]+=i;a=mul(a,b,j)
        ts[j]=((a[j]-L[j])*inv)%Q
    print('series',D,flush=True)
    powers=[[one]+[zero]*D]
    for j in range(1,D+1):powers.append(mul(powers[-1],ts,D))
    mons=[(i,j) for i in range(D+1) for j in range(D+1-i)]
    M=[[QQ.zero]*len(mons) for _ in range((D+1)*k)]
    for col,(i,j) in enumerate(mons):
        for z in range(i+j+1):
            for (p,),c in powers[j][z].items():
                M[(D-i-j+z)*k+p][col]=c
    MI=[]
    for row in M:
        den=lcm(*(int(v.denominator) for v in row));MI.append([int(v*den) for v in row])
    dm=DomainMatrix.from_list(MI,ZZ)
    print('matrix',dm.shape,flush=True)
    NS=dm.nullspace().to_Matrix()
    print('kernel',NS.shape,flush=True)
    assert s.Matrix(MI)*NS.T==s.zeros(len(MI),NS.rows)
    a,r=s.symbols('a r')
    Gs=[]
    for row in NS.tolist():
        G=s.Poly(sum(v*a**i*r**j for v,(i,j) in zip(row,mons) if v),a,r).primitive()[1]
        Gs.append(G)
    Gs.sort(key=lambda P:(P.total_degree(),max(abs(x) for x in P.coeffs())))
    G=Gs[0].as_expr()
    F=s.prod(a+i for i in range(n))-s.prod(r-i for i in range(h))*s.prod(a+r+i for i in range(1,g+1))
    print('G degree',s.total_degree(G),'coeff digits',len(str(max(abs(x) for x in Gs[0].coeffs()))),'terms',len(Gs[0].terms()),flush=True)
    assert s.gcd(F,G)==1
    return a,r,F,G

def cutoff(a,r,F,G):
    Rs=[]
    for v in [-1,0,1]:
        R=s.Poly(s.resultant(F,G-v,r),a);print('res',v,R.degree(),flush=True)
        assert not R.is_zero
        p=[int(c) for c in R.all_coeffs()[::-1]]
        if p[-1]<0:p=[-c for c in p]
        Rs.append(p)
    def positive(p,A):
        q=[]
        for c in reversed(p):
            rr=[0]*(len(q)+1)
            for i,v in enumerate(q):rr[i]+=A*v;rr[i+1]+=v
            rr[0]+=c;q=rr
        return min(q)>0
    A=1
    while not all(positive(p,A) for p in Rs):A*=2
    print('cutoff',A,'power',A.bit_length()-1,flush=True)
    return A
if __name__=='__main__':
    g=int(sys.argv[1]);h=int(sys.argv[2]);arfg=runge(g,h)
    cutoff(*arfg)
