#!/usr/bin/env python3
"""Exact rational-polynomial certificate for the b=3 restricted-sum inverse.
Requires SymPy. Run with --lean to emit coefficient tables for the independent
Lean polynomial checker. The normalization is explained in the proof note.
"""
import sympy as sp
from functools import lru_cache
import argparse
A,U=sp.symbols('a u')
E=A*A-8*A+20
D=210*sp.prod(A+k for k in range(-4,3))

def weight(j,s,l,side):
    n=A+2-j; i=A-1-s; y=3-j+s
    return sp.factor(sp.rf(n,l)*(i-y+(l if side==0 else -l))/sp.rf((i if side==0 else y)+1,l))

def matrix(j,rows,labels):
    return sp.Matrix([[weight(j,s,j,0) if z=='a' else weight(j,s,j,1) if z=='b' else A-4+j-2*s for z in labels] for s in rows])

def modE(expr):
    p,q=sp.fraction(sp.cancel(expr));r=sp.rem(p,E,A);s=sp.rem(q,E,A)
    return sp.factor(sp.rem(sp.expand(r*sp.invert(s,E,A)),E,A))

def equations(j,rows,C):
    @lru_cache(None)
    def red(l,deficit,side):
        if l==0:return sp.S.One
        if l<deficit:return sp.S.Zero
        return sp.expand(sum(c*red(l-k,deficit,side) for k,c in enumerate(C[side]) if 0<k<=l))
    out=[]
    for s in rows:
        val=(A-4+j-2*s)*C[2][j]
        for l in range(1,j+1):
            for side,deficit in enumerate([s+1,j-s]):
                if l>=deficit:val+=C[2][j-l]*weight(j,s,l,side)*red(l,deficit,side)
        out.append(sp.factor(val))
    return out

def extend(j,C,reduce=sp.factor):
    rows=list(range(max(0,j-3),j))
    labels=[];syms=[]
    for side,sz,z in [(0,99,'a'),(1,3,'b'),(2,99,'f')]:
        if j<=sz and len(C[side])<=j:
            x=sp.Symbol(z+str(j));C[side].append(x);labels.append(z);syms.append(x)
    eqs=equations(j,rows,C)
    M,rhs=sp.linear_eq_to_matrix(eqs,syms); M=M.applyfunc(reduce);rhs=rhs.applyfunc(reduce)
    n=len(syms);piv=list(range(n));det=reduce(M[piv,:].det());assert det!=0
    values=[]
    for k in range(n):
        Z=M[piv,:].copy(); Z[:,k]=rhs[piv,:];values.append(reduce(Z.det()/det))
    for z,x in zip(labels,values):C['abf'.index(z)][j]=x
    return [reduce((M[i,:]*sp.Matrix(values))[0]-rhs[i]) for i in range(len(rows))]

def compute():
    # First branch: v=1, c_A2=U. Homogeneity restores arbitrary v.
    G=[[0,0,U],[0,sp.S.One],[sp.S.One]]
    # j1 uses c_A1=0,c_B1=1; j2 solves b2,f2, j3 a3,b3,f3.
    for j in range(1,4): assert not any(extend(j,G))
    P=54*(A-3)**2*U-A*(A*A-1)
    Q=54*(A-1)*(A-3)**2*U-A*(5*A**3-29*A*A+47*A+81)
    R4=-2*(A-4)*(A-2)*(A+2)*P*Q/(81*A*(A-3)**4*(A-1)*(A+1)*E**2)
    r=extend(4,G);assert sp.cancel(r[-1]-R4)==0 and not any(r[:-1])
    spur=A*(5*A**3-29*A*A+47*A+81)/(54*(A-1)*(A-3)**2)
    H=[[sp.factor(sp.sympify(x).subs(U,spur)) for x in c] for c in G]
    R5=-128*A*(A-5)*(A-2)*(A+1)*(A+2)*(A+3)/(567*(A-3)**4*(A-1)**3)
    r=extend(5,H);assert sp.cancel(r[-1]-R5)==0 and not any(r[:-1])
    # Singular branch E=0. U now denotes the free b2 deviation z, v=1.
    t=1/(3*(A-3));mean=(A-4)*t;d=A+1
    J=[[0,0,sp.factor(A*(A*A-1)*t*t/6)],
       [0,sp.S.One,sp.factor(4*t*t-sp.Rational(1,3)+U)],
       [sp.S.One,sp.factor(-d*mean),sp.factor(d*(d-1)*mean**2/2-d*(d*d-1)*t*t/6-weight(2,0,2,1)/(A-2)*U)]]
    assert all(modE(x)==0 for j in [1,2] for x in equations(j,list(range(j)),J))
    assert not any(extend(3,J,modE))
    T4=-U*(-192*A-1120+(1605*A-10575)*U)/675
    r=extend(4,J,modE);assert modE(r[-1]-T4)==0 and not any(r[:-1])
    T5=-U*(-44288*A+128320+(5805*A-417450)*U)/14175
    r=extend(5,J,modE);assert modE(r[-1]-T5)==0 and not any(r[:-1])
    # Determinants of the first rows used to solve the triangular system.
    expected=[(1,[0],['f'],A-3),(2,[0,1],['b','f'],A*(A+1)*E/12),
              (2,[0,1],['a','f'],-2*(A*A-2*A+2)/(A-1)),
              (3,[0,1,2],['a','b','f'],3*A*(A-3)*(A-1)**2*(A+1)/10),
              (4,[1,2],['a','f'],-4*(A-2)),(5,[2,3],['a','f'],-5*(A-3))]
    for j,rows,labels,det in expected:assert sp.cancel(matrix(j,rows,labels).det()-det)==0
    Pz=1605*A-10575;Qz=-192*A-1120;Rz=5805*A-417450;Sz=-44288*A+128320
    assert sp.resultant(E,Pz,A)==27568125
    assert sp.resultant(E,Pz*Sz-Qz*Rz,A)==75096590400000000
    for p in (13,29,53):
        sizes=[a for a in range(6,p-3) if (a*a-8*a+20)%p==0]
        for a in sizes:
            for v in range(p):
                for z in range(p):
                    if z*((-192*a-1120)*v*v+(1605*a-10575)*z)%p==0 and v*z*((-44288*a+128320)*v*v+(5805*a-417450)*z)%p==0:
                        assert z==0,(a,p,v,z)
    print('PASS: all exact symbolic residuals, determinant ranks, singular resultants and finite exceptional cases')
    return G,H,J,R4,R5,T4,T5,expected

def scaled(expr):
    # Denominators in A alone; find exponents for the explicit unit bases D,E.
    num,den=sp.fraction(sp.cancel(expr));pp=sp.Poly(den,A)
    e=0
    while sp.rem(pp,sp.Poly(E,A)).is_zero:
        pp=sp.exquo(pp,sp.Poly(E,A));e+=1
    for d in range(16):
        f=sp.cancel(expr*D**d*E**e)
        p,q=sp.fraction(f)
        if q==1 and all(c.is_Integer for c in sp.Poly(p,A,U).coeffs()):
            P=sp.Poly(p,U); out=[]
            for k in range(P.degree()+1 if not P.is_zero else 0):
                x=sp.Poly(P.nth(k),A);out.append([int(x.nth(i)) for i in range(x.degree()+1 if not x.is_zero else 0)])
            return f'\u27e8{out}, {d}, {e}\u27e9'
    raise ValueError(f'not a unit denominator {expr}')

def emit(data):
    G,H,J,R4,R5,T4,T5,expected=data
    with open('CriticalPairsB3Data52.lean','w') as f:
        f.write('import CriticalPairsB3Core52\n\nset_option maxRecDepth 100000\nset_option maxHeartbeats 0\nnamespace CriticalPairsB352\n')
        f.write('def coeffsG : List (List Scaled) := ['+',\n'.join('['+',\n'.join(map(scaled,c))+']' for c in G)+']\n')
        f.write('def coeffsH : List (List Scaled) := ['+',\n'.join('['+',\n'.join(map(scaled,c))+']' for c in H)+']\n')
        f.write('def coeffsJ : List (List Scaled) := ['+',\n'.join('['+',\n'.join(map(scaled,c))+']' for c in J)+']\n')
        for n,r in [('r4',R4),('r5',R5),('t4',T4),('t5',T5)]: f.write('def '+n+' : Scaled := '+scaled(r)+'\n')
        spur=A*(5*A**3-29*A*A+47*A+81)/(54*(A-1)*(A-3)**2)
        f.write('def spur : Scaled := '+scaled(spur)+'\n')
        vals=[]
        for j in range(1,6):
            for s in range(max(0,j-3),j):
                for l in range(1,j+1):
                    for side,deficit in enumerate([s+1,j-s]):
                        if l>=deficit:vals.append(f'(({j},{s},{l},{side}),{scaled(weight(j,s,l,side))})')
        f.write('def weights : List ((Nat × Nat × Nat × Nat) × Scaled) := ['+',\n'.join(vals)+']\n')
        f.write('end CriticalPairsB352\n')

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--lean',action='store_true');args=p.parse_args();d=compute()
    if args.lean:emit(d)
