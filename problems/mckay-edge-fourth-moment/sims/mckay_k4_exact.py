#!/usr/bin/env python3
"""Exact degree-four Gram certificates for k=4 (no floating-point arithmetic)."""
from mckay_compressed import Templates, C, vertices
from mckay_exact_triples import Interval,echelon,interval_pd,interval_nonsingular
from itertools import permutations
from collections import Counter
from math import comb,factorial
from fractions import Fraction
import sympy as sp
from sympy.polys.domains import QQ
from sympy.polys.polyclasses import ANP
import sys
BRACKETS={(8,4,4):6749086,(9,4,4):3083166,(10,4,4):1773191,(11,4,3):343891,(12,4,3):262608,(13,4,3):206318,(14,4,3):165766,(15,4,3):135635,(16,4,3):112680,(17,4,3):94825,(18,4,3):80691,(19,4,3):69331,(20,4,3):60081}
FREE={
 (8, 4, 4):[19080573, 1164991221, 306689449, -38766237, -44225352, -111243124],
 (9, 4, 4):[6064851, 888776976, 207270957, 82446204, -118465935, -4151651],
 (13, 4, 3):[-143168705, 779322581, 467734712, -374593067, 24636608, 94872975],
 (14, 4, 3):[148807190, 15080884, -87872752, 6812381, 65966422, 242425148],
 (15, 4, 3):[75453249, -88123697, 419902, 23501906, 147997804, 213088043],
 (16, 4, 3):[86382492, -187518790, -41589658, -6833185, 149750644, 221364761],
 (17, 4, 3):[46115746, 42246141, 3591492, 37120748, 79401208, 145323151],
 (18, 4, 3):[-1880152, 359746049, 6373303, 52507666, -16738131, 35473529],
 (19, 4, 3):[-8687411, 514654709, 50803099, 1032263, -27120930, 1754598],
 (20, 4, 3):[-16069465, 571908822, 39734981, 6554045, -11714069, 1345908],
}
KERNEL={
 (8, 4, 4):[([14, 3, 19, 23, 7, 10], [(0, 1, 2), (1, 2), (0, 1), (), (0,), (1,)]), ([0, 22, 1, 20, 14, 3], [(0, 1, 2, 3), (0, 1), (), (0, 1, 2), (0, 2), (0,)]), ([0, 5, 9], [(0, 1), (0,), ()])],
 (9, 4, 4):[([14, 3, 7, 23, 1, 19], [(0, 1, 2), (1, 2), (0, 2), (0,), (), (1,)]), ([0, 9, 20, 1, 14, 16], [(0, 1, 2, 3), (0, 1, 2), (0, 1), (), (0, 2), (1,)]), ([0, 9, 5], [(0, 1), (0,), ()])],
 (13, 4, 3):[([14, 0, 3, 7, 17, 23], [(0, 1, 2), (1, 2), (0, 1), (0,), (1,), ()]), ([0, 6, 7, 20, 12], [(0, 1, 2), (0, 1), (1, 2), (), (3,)]), ([0, 3, 9], [(0, 1), (0,), ()])],
 (14, 4, 3):[([14, 0, 3, 7, 17, 23], [(0, 1, 2), (1, 2), (0, 1), (0,), (1,), ()]), ([0, 6, 1, 20, 12], [(0, 1, 2), (0, 1), (1, 2), (), (3,)]), ([0, 3, 9], [(0, 1), (0,), ()])],
 (15, 4, 3):[([14, 0, 3, 7, 17, 23], [(0, 1, 2), (1, 2), (0, 1), (0,), (1,), ()]), ([0, 6, 1, 20, 12], [(0, 1, 2), (0, 1), (0, 2), (), (3,)]), ([0, 3, 9], [(0, 1), (0,), ()])],
 (16, 4, 3):[([14, 0, 3, 7, 17, 23], [(0, 1, 2), (1, 2), (0, 1), (0,), (1,), ()]), ([0, 6, 7, 20, 12], [(0, 1, 2), (0, 1), (0, 2), (), (3,)]), ([0, 3, 9], [(0, 1), (0,), ()])],
 (17, 4, 3):[([14, 0, 3, 7, 17, 23], [(0, 1, 2), (1, 2), (0, 2), (0,), (1,), ()]), ([0, 6, 1, 20, 12], [(0, 1, 2), (0, 1), (0, 2), (2,), ()]), ([0, 3, 9], [(0, 1), (0,), ()])],
 (18, 4, 3):[([14, 0, 3, 7, 17, 23], [(0, 1, 2), (1, 2), (0, 1), (0,), (1,), ()]), ([0, 6, 1, 12, 20], [(0, 1, 2), (0, 1), (0, 2), (2,), ()]), ([0, 3, 9], [(0, 1), (0,), ()])],
 (19, 4, 3):[([14, 0, 3, 7, 17, 23], [(0, 1, 2), (1, 2), (0, 1), (0,), (1,), ()]), ([0, 6, 1, 12, 20], [(0, 1, 2), (0, 1), (0, 2), (2,), ()]), ([0, 3, 9], [(0, 1), (0,), ()])],
 (20, 4, 3):[([14, 0, 3, 7, 17, 23], [(0, 1, 2), (1, 2), (0, 2), (0,), (1,), ()]), ([0, 6, 1, 12, 20], [(0, 1, 2), (0, 1), (0, 2), (2,), ()]), ([0, 3, 9], [(0, 1), (0,), ()])],
}

def algebraic(n,k,s,j):
    a,b=sp.symbols('a b');J=range(max(0,k-n+s),min(k,s)+1)
    m=[comb(s,i)*comb(n-s,k-i) for i in J]
    t=[comb(k-i,2)*a+i*(k-i)*b+comb(i,2) for i in J]
    F=sum(c*x*x for c,x in zip(m,t));Q=sum(c*x**4 for c,x in zip(m,t))
    P=sp.expand(sp.diff(Q,a)*F-2*Q*sp.diff(F,a));R=sp.expand(sp.diff(Q,b)*F-2*Q*sp.diff(F,b))
    G=sp.groebner([P,R],b,a,order='lex');pa=next(g.as_expr() for g in G.polys if g.degree(b)==0)
    lo=Fraction(j,10**7);hi=lo+Fraction(1,10**7)
    def frac(q):return Fraction(int(q.numerator),int(q.denominator))
    def val(c,t):
        v=0
        for w in c:v=v*t+w
        return v
    opts=[]
    for pp,_ in sp.factor_list(pa)[1]:
        p=sp.Poly(pp,a,domain=QQ);coeff=[frac(c) for c in p.all_coeffs()]
        if val(coeff,lo)*val(coeff,hi)<0:opts.append((p,coeff))
    assert len(opts)==1; p,coeff=opts[0]
    initial=Interval(Interval(lo).lo,Interval(hi).hi)
    assert val([c*(len(coeff)-1-i) for i,c in enumerate(coeff[:-1])],initial).sign()!=0
    low_sign=val(coeff,lo)>0
    for _ in range(270):
        t=(lo+hi)/2;v=val(coeff,t);assert v!=0
        if (v>0)==low_sign:lo=t
        else:hi=t
    root=Interval(Interval(lo).lo,Interval(hi).hi)
    mod=[QQ.convert(x) for x in p.monic().all_coeffs()]
    def el(x):return ANP([QQ.convert(x)],mod,QQ)
    def poly(x):return ANP([QQ.convert(c) for c in sp.Poly(x,a,domain=QQ).all_coeffs()],mod,QQ)
    A=poly(a);g=next(q.as_expr() for q in G.polys if q.degree(b)==1);B=-poly(g.subs(b,0))/poly(g.coeff(b))
    def eval_ab(expr):
        out=el(0)
        for (i,j),c in sp.Poly(expr,a,b).terms():out+=el(c)*A**i*B**j
        return out
    assert eval_ab(P)==el(0) and eval_ab(R)==el(0)
    Fv=eval_ab(F);Qv=eval_ab(Q);C=Qv/Fv**2
    def interval(x):return Interval(val([frac(c) for c in x.to_list()],root))
    assert interval(Fv).sign()==1
    print('n,k,s',n,k,s,'degree',p.degree(),'a',root,'b',interval(B),'C',interval(C),flush=True)
    return el,A,B,C,interval

def affine(M,piv,no,el):
    free=[j for j in range(no) if j not in piv]
    def solve(v):
        x=[el(0)]*no
        for i,q in zip(free,v):x[i]=q
        for row,j in reversed(list(zip(M,piv))):x[j]=row[-1]-sum((row[t]*x[t] for t in range(j+1,len(x))),el(0))
        return x
    x0=solve([el(0)]*len(free));X=[]
    for j in range(len(free)):
        x=solve([el(int(i==j)) for i in range(len(free))]);X.append([v-w for v,w in zip(x,x0)])
    return free,x0,X,solve

def coeff_eqs(T,n,k):
    def H(*edges):
        u=len(set().union(*map(set,edges)));return C(n-u,k-u)
    seen={};out=[];N=C(n-2,k-2)
    for z,w in T.reps:
        edges=(*z,*w);row=[0]*T.no;cc=0
        for e,f,g,h in set(permutations(edges)):
            if e>f or g>h:continue
            row[T.idx((e,f),(g,h))]+=1
            cc+=(N if e==f else 2*H(e,f))*(N if g==h else 2*H(g,h))
        q=factorial(4)*H(*edges)
        for cnt in Counter(edges).values():q//=factorial(cnt)
        key=tuple(row)
        if key in seen:assert seen[key]==(cc,q)
        else:out.append((row,cc,q));seen[key]=(cc,q)
    return out

def certify(T,n,k,s):
    key=(n,k,s);el,A,B,c,interval=algebraic(n,k,s,BRACKETS[key]);co=coeff_eqs(T,n,k);ker=T.kernel_eqs(n,s,el,A,B)
    rows=[[el(v) for v in row] for row,_,_ in co]+ker;rhs=[el(cc)*c-el(q) for _,cc,q in co]+[el(0)]*len(ker)
    M,piv=echelon(rows,rhs,el);free,x0,X,solve=affine(M,piv,T.no,el);print('Gram rank',len(piv),'free columns',free,flush=True)
    raw=[T.restricted_counts(n,i) for i in range(len(T.groups))];a,b=interval(A),interval(B)
    fr,ks=FREE[key],KERNEL[key]
    x=solve([el(QQ(q,10**8)) for q in fr]);assert all(sum((u*v for u,v in zip(row,x)),el(0))==y for row,y in zip(rows,rhs))
    iv=[interval(y) for y in x];checks=[]
    for k0,groups in enumerate(T.groups):
        m=len(groups);K=[[sum((c*v for c,v in zip(raw[k0][i][j],iv) if c),Interval(0)) for j in range(m)] for i in range(m)]
        I,bs=ks[k0];assert len(set(I))==len(I)==len(bs);J=[i for i in range(m) if i not in I]
        V=[T.projected(n,s,k0,B0,a,b) for B0 in bs]
        rank=interval_nonsingular([[V[j][i] for j in range(len(I))] for i in I]);dim=interval_pd([[K[i][j] for j in J] for i in J]);assert rank+dim==m
        checks.append((m,rank,dim));print('stabilizer',k0,'dimension',m,'independent kernel',rank,'positive pivots',dim,'PASS',flush=True)
    print('n,k,s',key,'C',interval(c),'all',len(co),'coefficient and',len(ker),'kernel representative equations PASS',checks,flush=True)
    return True

def obstruction(T):
    n,k,s=10,4,4;key=(n,k,s);el,A,B,c,interval=algebraic(n,k,s,BRACKETS[key]);co=coeff_eqs(T,n,k);ker=T.kernel_eqs(n,s,el,A,B)
    rows=[[el(v) for v in row] for row,_,_ in co]+ker;rhs=[el(cc)*c-el(q) for _,cc,q in co]+[el(0)]*len(ker)
    try:echelon(rows,rhs,el)
    except AssertionError as e:
        assert str(e)=='inconsistent Gram equations';print('n=10 candidate quartic is NOT SOS: exact invariant Gram/kernel system inconsistent',flush=True);return
    raise AssertionError('expected inconsistency not found')

if __name__=='__main__':
    T=Templates();ns=list(map(int,sys.argv[1:])) or [8,9,10]+list(range(13,21))
    for n in ns:
        if n==10:obstruction(T)
        else:certify(T,n,4,4 if n<=9 else 3)
