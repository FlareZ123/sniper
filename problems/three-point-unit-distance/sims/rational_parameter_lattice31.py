#!/usr/bin/env python3
"""Exact finite checks of A31 rational cubic lattice incidence identities.

This checks the modular factorization, line uniqueness, Gaussian ideal count,
primitive fraction uniqueness and incidence cosets; not an asymptotic proof.
Uses only Python's standard library.
"""
from fractions import Fraction as F
from itertools import product
from math import gcd, isqrt

def ga_mul(x, y):
    a,b=x;c,d=y
    return (a*c-b*d,a*d+b*c)

def ga_conj(x):
    return (x[0],-x[1])

def norm(x):
    return x[0]*x[0]+x[1]*x[1]

def ga_gcd(x,y):
    while y != (0,0):
        qn=ga_mul(x,ga_conj(y))
        D=norm(y)
        q=tuple(round(F(a,D)) for a in qn)
        qy=ga_mul(q,y)
        r=(x[0]-qy[0],x[1]-qy[1])
        assert norm(r)<D
        x,y=y,r
    return x

def gp_div(x,z):
    a,b=ga_mul(x,ga_conj(z))
    D=norm(z)
    return (F(a,D),F(b,D))

def incidence(p,C):
    x,y=p;u,v,w=C
    return x*x+y*y-2*(x*u+y*v)+w == 0

def kernel_key(C,v):
    a,b,c=v;u,t,w=C
    return (b*w-c*t,c*u-a*w,a*t-b*u)

def direction_checks(Q,M):
    circles=[C for C in product(range(-Q,Q+1),repeat=3)
             if C[0]*C[0]+C[1]*C[1]-C[2]>0]
    factor_checks=0; basepoints=0; lines_checked=0; odd_exclusions=0
    noncoprime_horizontal=0; tangencies=0
    for v in product(range(-M,M+1),repeat=3):
        a,b,c=v
        if not (a or b) or gcd(gcd(abs(a),abs(b)),abs(c))!=1:
            continue
        if next(t for t in v if t)!=abs(next(t for t in v if t)):
            continue # one orientation
        g=gcd(abs(a),abs(b)); a0,b0=a//g,b//g
        A=a*a+b*b; A0=a0*a0+b0*b0
        r=(b0*pow(a0,-1,A0))%A0 if A0>1 else 0
        assert (r*r+1)%A0==0
        L=max(abs(a),abs(b)); T=max(L,abs(c))
        if g>1:
            noncoprime_horizontal+=1
        line_of_triple={}; triple_of_line={}
        for C in circles:
            u,t,w=C
            J=a*u+b*t; K=-b*u+a*t
            disc=4*K*K+4*c*J-4*A*w-c*c
            if c%2:
                assert disc%4==3
                if disc>=0:
                    assert isqrt(disc)**2!=disc
                    odd_exclusions+=1
                continue
            d=c//2
            assert gcd(g,2*d)==1
            Delta=K*K+2*d*J-A*w-d*d
            assert disc==4*Delta
            if Delta<0 or isqrt(Delta)**2!=Delta:
                continue
            s=isqrt(Delta)
            if K<0: s=-s
            k=K//g; j=s-g*k; J0=J//g
            assert J0% A0==(r*k)% A0
            assert ((j-r*d)*(2*g*k+j+r*d))%A0==0
            assert (s*s-g*g*k*k)==2*d*J-A*w-d*d
            assert abs(s*s-g*g*k*k)<=10*Q*T*L
            assert j*j<=abs(s*s-g*g*k*k)
            h=gcd(A0,j-r*d); e=A0//h
            assert (2*g*k+j+r*d)%e==0
            triple=(d,k,s)
            key=kernel_key(C,v)
            assert line_of_triple.setdefault(triple,key)==key
            assert triple_of_line.setdefault(key,triple)==triple
            factor_checks+=1
            ps=set()
            for sign in (-1,1):
                t0=K+sign*s
                p=(F(d*a-b*t0,A),F(d*b+a*t0,A))
                assert 2*a*p[0]+2*b*p[1]==c
                assert incidence(p,C)
                ps.add(p)
            basepoints+=len(ps)
            tangencies+=s==0
        lines_checked+=len(line_of_triple)
    assert factor_checks and odd_exclusions and noncoprime_horizontal and tangencies
    print("direction checks",Q,M,"factorizations",factor_checks,"line bijections",lines_checked,
          "rational intersections",basepoints,"odd exclusions",odd_exclusions,
          "nonprimitive horizontal directions",noncoprime_horizontal,"tangencies",tangencies)

def root_ideal_checks(H):
    norms={}
    s=isqrt(H)
    for x,y in product(range(-s,s+1),repeat=2):
        D=x*x+y*y
        if 1<=D<=H:
            norms.setdefault(D,[]).append((x,y))
    total=0; samples=0
    for D in range(1,H+1):
        for r in range(D):
            if (r*r+1)%D: continue
            total+=1
            gens=[z for z in norms.get(D,[]) if (z[1]-r*z[0])%D==0]
            assert len(gens)==4,(D,r,gens)
            z=gens[0]
            for u in product(range(-4,5),repeat=2):
                x,y=ga_mul(u,ga_conj(z))
                assert ((u[1]-r*u[0])%D==0)==(x%D==0 and y%D==0)
                samples+=1
    assert total <= sum(len(zs) for zs in norms.values())//4
    print("root ideals",total,"membership tests",samples)

def residues(z):
    a,b=z; D=norm(z)
    result=[]
    # z times the half-open unit square has integral coordinates within this box.
    for nu in product(range(-abs(b),abs(a)+1),range(0,abs(a)+abs(b)+1)):
        A,B=ga_mul(nu,ga_conj(z))
        if 0<=A<D and 0<=B<D:
            result.append(nu)
    assert len(result)==D
    assert len({(ga_mul(n,ga_conj(z))[0]%D,ga_mul(n,ga_conj(z))[1]%D)
                for n in result})==D
    return result

def fraction_checks():
    seen=set(); numerator_count=0; coset_checks=0; incidence_checks=0
    for a,b in product(range(1,13),repeat=2):
        if gcd(a,b)!=1 or (a+b)%2!=1: continue
        z=(a,b); D=norm(z)
        assert D%2 and D>1
        res=residues(z)
        good=[nu for nu in res if norm(ga_gcd(nu,z))==1]
        assert good
        for nu0 in good:
            p0=gp_div(nu0,z)
            assert p0 not in seen
            seen.add(p0)
            A,B=ga_mul(nu0,ga_conj(z))
            assert gcd(gcd(A,B),D)==1
            assert (A*A+B*B)//D==norm(nu0)
            assert (A*A+B*B)%D==0
            numerator_count+=1
        # Test integer translates, several radius scales, and their exact cosets.
        for nu0 in good[::max(1,len(good)//4)]:
            for R in (1,4,16):
                offset=(R,R//2)
                add=ga_mul(z,offset)
                nu=(nu0[0]+add[0],nu0[1]+add[1])
                p=gp_div(nu,z)
                A,B=ga_mul(nu,ga_conj(z))
                assert R<=p[0]<2*R and 0<=p[1]<R
                assert gcd(gcd(A,B),D)==1
                assert norm(ga_gcd(nu,z))==1
                target=norm(nu)
                u0=(target*pow(2*A,-1,D)%D,0)
                for u in product(range(-4,5),repeat=2):
                    q=ga_mul((u[0]-u0[0],u[1]-u0[1]),z)
                    assert ((2*A*u[0]+2*B*u[1]-target)%D==0)==(q[0]%D==q[1]%D==0)
                    coset_checks+=1
                # Choose a nearby point in the coset of conjugate(z)Z[i].
                zbar=ga_conj(z)
                q=gp_div((p[0]/2-u0[0],p[1]/2-u0[1]),zbar)
                coeff=(round(q[0]),round(q[1]))
                Q=2**16
                for i,j in product(range(-2,3),repeat=2):
                    du=ga_mul((coeff[0]+i,coeff[1]+j),zbar)
                    u=(u0[0]+du[0],u0[1]+du[1])
                    w=2*(u[0]*p[0]+u[1]*p[1])-norm(p)
                    assert w.denominator==1
                    C=(u[0],u[1],int(w))
                    assert all(abs(t)<=Q for t in C)
                    assert u[0]*u[0]+u[1]*u[1]-w>0
                    assert incidence(p,C)
                    incidence_checks+=1
    assert len(seen)==numerator_count
    print("Gaussian reduced fractions",numerator_count,"coset memberships",coset_checks,
          "exact multiscale incidences",incidence_checks)

if __name__=="__main__":
    direction_checks(5,3)
    direction_checks(7,4)
    root_ideal_checks(500)
    fraction_checks()
    print("PASS exact rational cubic parameter lattice identities")
