#!/usr/bin/env python3
"""Exact one-short homotopy determinant, symbolic limit checks and finite ranks.
Requires Python 3 and SymPy; uses the two previously committed exact routines.
"""
import sympy as s
from math import comb,lcm
from full_blocks_jacobi_verify import bareiss,hpoly,exceptional
from three_full_block_verify import gamma,isolate
R,X,Y,z,t=s.symbols('R X Y z t')

def partial_E(q):
    ring=s.polys.rings.ring([R,X],s.ZZ)[0];r,x=ring.gens
    A=[]
    for i in range(1,q+1):
        delta=int(i==1);a=r+3-2*i-delta;YY=(x-delta)**2
        row=[]
        for j in range(1,q+1):
            v=ring.one
            for h in range(j-1):v*=YY-(a+2*h)**2
            for h in range(2*j-2,2*q-2):v*=a+h
            row.append(v)
        A.append(row)
    return bareiss(A,ring.one,ring.zero,lambda a,b:a.exquo(b))

def check_limit(q,E):
    K=q*(q-1)//2;p=q-2
    assert max(a+b for a,b in E)==3*K
    top=s.Poly(sum(int(v)*X**b for (a,b),v in E.items() if a+b==3*K),X)
    c=[s.binomial(p,j)*s.factorial2(2*j-1)*s.factorial2(2*p-2*j+1)/s.factorial2(2*p+1)
       for j in range(p+1)]
    f=sum(c[j]*X**(2*(p-j)) for j in range(p+1))
    want=s.Poly(X**(2*K-2*p-1)*(X+1)*f,X).monic()
    assert top.monic()==want

def homotopy(q,partial):
    if partial:
        E=partial_E(q);r,x=E.ring.gens;check_limit(q,E)
        Q=E.exquo(x+r-1);J=q*(q-1)-1
    else:
        Q=s.Poly(exceptional(q).as_expr().subs(Y,X**2),R,X).as_dict()
        J=q*(q-1)
    ring=s.polys.rings.ring([R,z,t],s.ZZ)[0];r,zz,tt=ring.gens
    W=zz*zz-1;alpha=2*r;beta=r*r-1
    rows=[(ring.one,ring.zero)]
    for i in range(J+1):
        a,b=rows[-1];rows.append((W*a.diff(zz)-beta*b,a+W*b.diff(zz)+alpha*zz*b))
    a,b,u,v=(ring.zero,)*4
    for (i,j),val in Q.items():
        assert (J-j)%2==0
        m=val*r**i*tt**(J-j)
        a+=m*rows[j][0];b+=m*rows[j][1]
        u+=m*rows[j+1][0];v+=m*rows[j+1][1]
    D=a*v-b*u
    assert all(j%2==0 and k%2==0 for (i,j,k) in D)
    return {(i,j//2,k//2):int(v) for (i,j,k),v in D.items()}

def bernstein_grid(D,dz,dt):
    mr,mz,mt=(max(k[i] for k in D) for i in range(3))
    assert dz>=mz and dt>=mt
    Lz=lcm(*(comb(dz,k) for k in range(mz+1)))
    Lt=lcm(*(comb(dt,k) for k in range(mt+1)))
    wz=[[comb(i,k)*(Lz//comb(dz,k)) if k<=i else 0
         for k in range(mz+1)] for i in range(dz+1)]
    wt=[[comb(i,k)*(Lt//comb(dt,k)) if k<=i else 0
         for k in range(mt+1)] for i in range(dt+1)]
    mid={}
    for (a,b,c),v in D.items():
        for i in range(b,dz+1):
            key=(i,c,a);mid[key]=mid.get(key,0)+v*wz[i][b]
    out=[[[0]*(mr+1) for j in range(dt+1)] for i in range(dz+1)]
    for (i,c,a),v in mid.items():
        if v:
            for j in range(c,dt+1):out[i][j][a]+=v*wt[j][c]
    return [p for row in out for p in row]

def shift_positive(p,N):
    a=p[:];d=len(a)-1
    for k in range(d-1,-1,-1):
        for j in range(k,d):a[j]+=N*a[j+1]
    return a[0]>0 and min(a)>=0

def symbolic(q,partial,cutoff,dz,dt):
    D=homotopy(q,partial)
    B=bernstein_grid(D,dz,dt)
    assert all(shift_positive(p,cutoff) for p in B)
    print('q',q,'partial',partial,'cutoff',cutoff,'coefficients',len(B),flush=True)

def finite(q,cutoff):
    roots=0
    for R in range(1,cutoff):
        g=gamma(hpoly(q,R,1));assert all(x>0 for x in g)
        assert isolate([(-1)**i*x for i,x in enumerate(g)])==len(g)-1
        roots+=len(g)-1
    print('q',q,'partial finite R 1..',cutoff-1,roots,'negative simple gamma roots',flush=True)

if __name__=='__main__':
    for q,cutoff,dz,dt in [(4,6,5,10),(5,8,9,18),(6,10,14,28)]:
        symbolic(q,True,cutoff,dz,dt);finite(q,cutoff)
    for q,cutoff,dz,dt in [(4,6,6,12),(5,8,10,20)]:
        symbolic(q,False,cutoff,dz,dt)
