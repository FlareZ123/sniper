"""Exact high-axis certificates for collinear Schneider triples.
Dependencies: Python 3, SymPy, NumPy, g++ and GMP.
Run with 7 (1:3:7) or 5 (1:3:5 with b0=0).
The modular computations find a candidate only; the final full identity is
checked over Q using unbounded integers (fractions.Fraction).
"""
import itertools, subprocess, tempfile
from collections import defaultdict
from fractions import Fraction
from functools import lru_cache, reduce
from math import gcd
from pathlib import Path
import sympy as s
import numpy as np

A=s.symbols('a1:7'); B=s.symbols('b0:7'); C=s.symbols('c1:7')
Ab=s.symbols('A1:7'); Bb=s.symbols('B0:7'); Cb=s.symbols('C1:7')
E=s.symbols('e2:8',real=True); z,Z=s.symbols('z Z')
star=dict(zip(A+Ab+B+Bb+C+Cb+(z,Z),Ab+A+Bb+B+Cb+C+(Z,z)))
a=(1,)+A; b=B; c=(1,)+C; aa=(1,)+Ab; bb=Bb; cc=(1,)+Cb
e=(1,s.Rational(1,2))+E

@lru_cache(None)
def mat(k,n,v,sgn):
    m=k+2*n; l=k//2
    return (m*(m-1)*v,(m-k*k)*v,(1-l*l-m)*v,
            sgn*k*(m-1)*v,sgn*l*m*v,-k*l*v)
@lru_cache(None)
def gauge(n):
    return (2*(n+1)*(2*n+1)*e[n+1],2*(n+1)*e[n+1],(1-2*n)*e[n])
@lru_cache(None)
def R(k,r,n,v,w,sign=1):
    if n<0:return s.S(0)
    result=0
    for j in range(n+1):
        for i in range(n-j+1):
            h=n-i-j; V=mat(k,i,v[i],1); W=mat(r,j,w[j],sign)
            result+=gauge(h)[2]*(V[0]*W[1]+V[1]*W[0]+2*V[3]*W[3])
            if h>0:
                G=gauge(h-1)
                result+=G[1]*(V[0]*W[2]+V[2]*W[0]+2*V[4]*W[4])
                result+=G[0]*(V[1]*W[2]+V[2]*W[1]-2*V[5]*W[5])
    return s.expand(result)
@lru_cache(None)
def det(n):
    return s.expand(sum(gauge(i)[0]*gauge(j)[1]*gauge(n-i-j)[2]
                        for i in range(n+1) for j in range(n-i+1)))

def equations(m,n):
    # C is normalized; actual C amplitude is z != 0. B is unnormalized.
    k=2*m
    vals=[R(k,k,n,c,c),R(6,k,n,b,c),
          R(2,2,n,a,a)+2*R(6,2,n-2,b,aa,-1),
          R(2,2,n,a,aa,-1)+R(6,6,n-4,b,bb,-1)+z*Z*R(k,k,n-(k-2),c,cc,-1)+16*det(n)]
    if m==5:
        vals[2]+=2*z*R(k,6,n-6,c,bb,-1)
        vals += [R(6,6,n,b,b)+2*z*R(2,k,n,a,c),R(2,6,n,a,b)+z*R(k,2,n-2,c,aa,-1)]
    else:
        vals += [R(2,k,n,a,c),R(6,6,n,b,b)+2*z*R(k,2,n-2,c,aa,-1),R(2,6,n,a,b)+z*R(k,6,n-6,c,bb,-1)]
    return list(map(s.expand,vals))

def primitive(expr,variables=None):
    if expr==0:return s.S(0)
    if variables is None:variables=tuple(sorted(expr.free_symbols,key=str))
    if not variables:return expr
    return s.Poly(s.expand(expr),*variables).clear_denoms()[1].primitive()[1].as_expr()

def raw_residuals(m,order):
    subs={}; residual=[]
    def ss(expr):return s.expand(expr.xreplace(subs))
    def elim(expr,v):
        expr=ss(expr); slope=expr.coeff(v); rest=expr.subs(v,0)
        assert slope!=0 and not slope.free_symbols
        assert s.expand(expr-slope*v-rest)==0
        val=s.expand(-rest/slope);subs[v]=val
        if v in star:subs[star[v]]=val.xreplace(star)
        assert ss(expr)==0
        print('eliminate',v,'coefficient',slope)
    def retain(expr):
        p=primitive(ss(expr)); assert p!=0
        residual.extend([p,p.xreplace(star)])
    assert all(s.expand(v)==0 for v in equations(m,0))
    for n in range(2,order+1):
        vals=equations(m,n)
        elim(equations(m,n-1)[3],E[n-2])
        elim(vals[2],A[n-1]);elim(vals[0],C[n-1]);elim(vals[1],B[n])
        if n==2 and m==7:
            elim(vals[4],B[0])
            for v in list(subs):
                if v not in (B[0],Bb[0]):
                    subs[v]=s.expand(subs[v].xreplace({B[0]:subs[B[0]],Bb[0]:subs[Bb[0]]}))
            elim(vals[5],z);retain(vals[6])
        elif n==2:
            elim(vals[5],z);retain(vals[4])
        else:
            for v in vals[4:]:retain(v)
    return subs,residual

def polynomials7():
    _,residual=raw_residuals(7,4)
    q=residual[2]; k=q.coeff(B[1]);assert k!=0 and not k.free_symbols
    v=s.expand(-q.subs(B[1],0)/k); assert s.expand(q.subs(B[1],v))==0
    bsub={B[1]:v,Bb[1]:v.xreplace(star)}
    variables=(A[0],Ab[0],C[0],Cb[0]); P=[]
    for r in residual:
        p=primitive(s.expand(r.xreplace(bsub)),variables)
        if p!=0:P.append(p)
    assert len(P)==12
    print('residual degrees:',[s.total_degree(p) for p in P])
    return variables,P

def polynomials5zero():
    subs,residual=raw_residuals(5,6)
    # If b0=0, b1=0 would force z=0 by the n=2 AB elimination.
    assert s.expand(subs[z].subs({B[0]:0,B[1]:0}))==0
    P=[];variables=(A[0],Ab[0],C[0],Cb[0])
    for i in range(0,len(residual),2):
        f=s.Poly(residual[i].subs({B[0]:0,Bb[0]:0}),B[1]);assert f.nth(0)==0
        P.append(s.expand(f.as_expr()/B[1]))
    p=P[0];k=p.coeff(B[1]);assert k!=0 and not k.free_symbols
    v=s.expand(-p.subs(B[1],0)/k);assert s.expand(p.subs(B[1],v))==0
    bsub={B[1]:v,Bb[1]:v.xreplace(star)};Q=[]
    for p in P:
        q=primitive(s.expand(p.xreplace(bsub)),variables)
        if q!=0:Q.extend([q,q.xreplace(star)])
    assert len(Q)==16
    return variables,Q

def monomials(n,d):
    if n==1:
        yield from ((a,) for a in range(d+1));return
    for a in range(d+1):
        for v in monomials(n-1,d-a):yield (a,)+v

def add(a,b):return tuple(x+y for x,y in zip(a,b))

def select(variables,polys,D=9,p=32003):
    mapping=(1,0,3,2)
    def st(m):return tuple(m[i] for i in mapping)
    def canon(m):return min(m,st(m))
    mons=sorted({canon(v) for v in monomials(4,D)},key=lambda m:(-sum(m),m));lookup={m:i for i,m in enumerate(mons)}
    rows=[];labels=[]
    for i,expr in enumerate(polys):
        if i and polys[i-1].xreplace(star)==expr:continue
        f=s.Poly(expr,*variables)
        for m in monomials(4,D-f.total_degree()):
            row={}
            for q,c in f.terms():
                v=add(m,q); j=lookup[canon(v)]
                row[j]=row.get(j,0)+int(c)*(2 if v==st(v) else 1)
            row={k:v for k,v in row.items() if v}
            if not row:continue
            g=reduce(gcd,row.values());rows.append({k:v//g for k,v in row.items()});labels.append((i,m,g))
    mat=np.zeros((len(mons),len(mons)),dtype=np.int64);used=np.zeros(len(mons),dtype=np.bool_);chosen=[];pivots=[]
    for idx in sorted(range(len(rows)),key=lambda i:(-min(rows[i]),len(rows[i]))):
        row=np.zeros(len(mons),dtype=np.int64)
        for j,c in rows[idx].items():row[j]=c%p
        for j in np.flatnonzero(used):
            if row[j]:row[j:]=(row[j:]-row[j]*mat[j,j:])%p
        nz=np.flatnonzero(row)
        if len(nz):
            j=int(nz[0]);row[j:]=(row[j:]*pow(int(row[j]),-1,p))%p
            mat[j]=row;used[j]=True;chosen.append(idx);pivots.append(j)
            if j==len(mons)-1:
                print('modular candidate: rank',len(chosen),'columns',len(mons))
                return mons,[rows[i] for i in chosen],pivots,[labels[i] for i in chosen],mapping
    raise AssertionError('No modular candidate')

def main(case):
    variables,polys=polynomials7() if case==7 else polynomials5zero()
    mons,rows,pivots,labels,mapping=select(variables,polys,D=9 if case==7 else 6)
    with tempfile.TemporaryDirectory() as tmp:
        exe=Path(tmp)/'cert'; source=Path(__file__).with_name('SchneiderCollinearCertificate33.cpp')
        subprocess.run(['g++','-O3','-std=c++17',str(source),'-lgmpxx','-lgmp','-o',str(exe)],check=True)
        data=f'{len(rows)} {len(mons)}\n'+' '.join(map(str,pivots))+'\n'
        data+=''.join(str(len(row))+' '+' '.join(str(j)+' '+str(c) for j,c in sorted(row.items()))+'\n' for row in rows)
        out=subprocess.run([str(exe),'1000'],input=data,text=True,capture_output=True,check=True)
        print(out.stderr.strip()); D,*W=map(int,out.stdout.split())
    assert D>0 and len(W)==len(labels)
    acc=defaultdict(Fraction)
    for w,(i,m,g) in zip(W,labels):
        for q,c in s.Poly(polys[i],*variables).terms():
            v=add(q,m);val=Fraction(w*int(c),g)
            acc[v]+=val;acc[tuple(v[k] for k in mapping)]+=val
    assert {q:v for q,v in acc.items() if v}=={(0,)*len(variables):D}
    print('FULL UNCOMPRESSED EXACT IDENTITY VERIFIED; degree',max(map(sum,mons)),
          'rows',len(W),'denominator bits',D.bit_length())

if __name__=='__main__':
    import sys
    main(int(sys.argv[1]) if len(sys.argv)>1 else 7)
