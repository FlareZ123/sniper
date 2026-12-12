#!/usr/bin/env python3
"""Exact scalar certificate for the exponent-seven BGGH theorem.
Generate with SciPy (proposal only); verify with stdlib integer arithmetic.
Usage: python ExponentSeven53.py generate cert.json
       python ExponentSeven53.py check cert.json
"""
import itertools as it
import json
import sys

P = 7
C = (901, 624, 223)
BASE = 1000
SCALE = 10**10
TYPES = ((1,1,1), (2,4,4), (2,4,2), (3,9,5)) # size, P, P0
F = lambda m: (m+1)**2//4+1


def triples(n):
    for b in range(n+1):
        for c in range(n-b+1):
            v = (b,c,n-b-c)
            if v == min(v,v[1:]+v[:1],v[2:]+v[:2]):
                yield v


def profiles(m,A):
    for a in range(A+1):
        for v in triples(m-a):
            yield a,v


def ranges():
    for d in range(2,13):
        M=7**d
        for m in range(1,150):
            if d>m or 2**d>=F(m) or 2*m>=M or (d==2 and m>11):
                continue
            A=max((a for a in range(m) if min(7,m-a+1)*F(a)<F(m)
                   and F(a)<7**(d-1) and 2*a<7**(d-1)),default=-1)
            if d==2: A=min(A,3)
            if d==3: A=min(A,11)
            if A<d-1 or (d==2 and 8*A<m): continue
            K=m-A
            if (M-1)*C[0]**K<BASE**K:continue
            if M*BASE**(2*K)>(F(m)-1)*(BASE**(2*K)+(M-1)*C[0]**(2*K)):continue
            yield m,d,A


def ceildiv(a,b):
    return -((-a)//b)


def upper(m,d,A,t,ys):
    """Dual bound on T_t, scaled by SCALE. t=0 means zero objective (Farkas)."""
    y1,y2,y3=ys
    h=7**(d-2);q=7*h;N=(7**d-1)//6
    powers = [[c**(t*i) for i in range(m+1)] for c in C]
    den = [BASE**(t*i) for i in range(m+1)]
    y0 = None
    for a,v in profiles(m,A):
        b,c,e=v
        if t:
            Wnum=2*(powers[0][b]*powers[1][c]*powers[2][e]
                    +powers[0][c]*powers[1][e]*powers[2][b]
                    +powers[0][e]*powers[1][b]*powers[2][c])
            w=ceildiv(SCALE*Wnum,den[m-a])
        else:
            w=0
        z=w-y1*a-y2*a*a-y3*(b*b+c*c+e*e)
        y0=z if y0 is None else max(y0,z)
    y4=max(ceildiv(h*(pl*y2+(7*p0-2*pl)*y3),size) for size,pl,p0 in TYPES)
    assert (q-1)%6==0 and (h-1)%6==0
    return N*y0 + m*((q-1)//6)*y1 + m*m*((h-1)//6)*y2 + 2*m*m*h*y3 + m*y4


def excludes(m,d,t,U):
    if t==0:return U<0
    if t==1:return U<SCALE
    if t==2:return 7**d*SCALE>(F(m)-1)*(SCALE+U)
    raise ValueError(t)


def small_checks():
    # Elementary cyclic-line facts, including rank-one inequality and triple type.
    for n in range(1,7):
        for S in it.combinations(range(1,7),n):
            B={0}
            for x in S:B|={(y+x)%7 for y in B}
            if len(B)<7:
                assert n<=3 and len(B)>=F(n)
                if n==3:assert any((-x)%7 in S for x in S)
    # Root isolation: squared cosines are roots of 64x^3-80x^2+24x-1.
    poly=lambda u,v:64*u**6-80*u**4*v**2+24*u*u*v**4-v**6
    for a,b in ((900,901),(623,624),(222,223)):
        assert poly(a,BASE)*poly(b,BASE)<0
    assert 11*max(C)<10*BASE
    # Cutoff bases (unbounded induction in text).
    for m in range(150,155):
        K=3*m//5+1
        assert F(m)*10**K<=11**K
    # Exact small-k quotient estimates (unbounded induction in text).
    assert F(2)<=2*F(1)
    for k in range(1,6):
        a=(2*k+2)//3
        if k==1:a=2
        assert (a+k+1)**2<=(k+1)*(a+1)**2
    # Plane residue-fiber closure.
    for m,a,expected in ((9,2,28),(10,2,35),(11,2,40),(11,3,49)):
        lo=min(plane(a,ns) for ns in compositions(m-a,3))
        assert lo==expected and lo>=F(m),(m,a,lo)


def compositions(n,h):
    if h==1:yield (n,);return
    for k in range(n+1):
        for tail in compositions(n-k,h-1):yield (k,)+tail


def L(n,j):
    u=(n+1)//2;v=n//2
    return min(7,max(i*(u-i)+(j-i)*(v-j+i)+1
                     for i in range(max(0,j-v),min(u,j)+1)))


def plane(a,ns):
    best=[0]*7
    for rs in it.product(*(range(n+1) for n in ns)):
        q=sum((i+1)*r for i,r in enumerate(rs))%7
        best[q]=max(best[q],min(7,F(a)+sum(L(n,r)-1 for n,r in zip(ns,rs))))
    return sum(best)


def check(rows):
    small_checks()
    certs={(m,d):(t,ys) for m,d,t,*ys in rows}
    assert len(certs)==len(rows)
    residual=[];counts={0:0,1:0,2:0}
    for m,d,A in ranges():
        key=m,d
        if key not in certs:
            residual.append((m,d,A));continue
        t,ys=certs.pop(key)
        assert t in (0,1,2) and len(ys)==3 and all(type(y) is int for y in ys)
        U=upper(m,d,A,t,ys)
        assert excludes(m,d,t,U),(m,d,A,t,U)
        counts[t]+=1
    assert not certs,certs
    assert residual==[(9,2,2),(10,2,2),(11,2,3)],residual
    print('PASS: exact dual certificates',counts,'residual',residual)


def generate():
    import numpy as np
    from scipy.optimize import linprog
    rows=[]; residual=[]
    for m,d,A in ranges():
        M=7**d;N=(M-1)//6;h=7**(d-2);q=7*h
        prof=list(profiles(m,A));n=len(prof)
        vals=np.array([(a,a*a,sum(x*x for x in v)) for a,v in prof]).T
        P0=np.array([p0 for size,p,p0 in TYPES]);P=np.array([p for size,p,p0 in TYPES]);sizes=np.array([size for size,p,p0 in TYPES])
        eq=np.vstack([np.r_[np.ones(n),np.zeros(4)],np.r_[vals[0]/m,np.zeros(4)],
                      np.r_[vals[1]/m**2,-h*P/(N*m)],np.r_[vals[2]/m**2,-h*(7*P0-2*P)/(N*m)],np.r_[np.zeros(n),sizes]])
        b=np.array([1,(q-1)/(6*N),(h-1)/(6*N),2*h/N,1])
        cs=[c/BASE for c in C]
        ok=False
        for t in (1,2):
            obj=-np.r_[np.array([2*sum(cs[0]**(t*v[j])*cs[1]**(t*v[(j+1)%3])*cs[2]**(t*v[(j+2)%3]) for j in range(3)) for a,v in prof]),np.zeros(4)]
            r=linprog(obj,A_eq=eq,b_eq=b,bounds=(0,None),method='highs')
            if r.status==2:
                f=linprog(b,A_ub=-eq.T,b_ub=np.zeros(n+4),bounds=(-1,1),method='highs')
                assert f.success and f.fun<0,(m,d,f.message)
                yy=f.x
                tt=0
            else:
                assert r.success,(m,d,r.message)
                yy=-r.eqlin.marginals
                tt=t
            ys=[round(SCALE*yy[1]/m),round(SCALE*yy[2]/m**2),round(SCALE*yy[3]/m**2)]
            U=upper(m,d,A,tt,ys)
            if excludes(m,d,tt,U):
                rows.append([m,d,tt,*ys]);ok=True;break
            if tt==0:print('Farkas rounding failed',m,d,A,U,flush=True)
        if not ok:
            residual.append((m,d,A))
        print('row',m,d,A,'cert' if ok else 'RESIDUAL',flush=True)
    print('residual',residual)
    return rows

if __name__=='__main__':
    command,path=sys.argv[1:]
    if command=='generate':
        rows=generate()
        with open(path,'w') as f:json.dump(rows,f,separators=(',',':'))
    else:
        assert command=='check'
        with open(path) as f:rows=json.load(f)
    check(rows)
