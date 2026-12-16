#!/usr/bin/env python3
"""Exact diagnostics for the sorted-window range/weight rigidity theorem.
Enumerate ternary Laplacian *outputs*, not bounded guesses for potentials.
For each output solve the reduced integer Laplacian using exact rationals.
"""
import argparse
from fractions import Fraction
from functools import lru_cache
from itertools import product
from math import lcm


def permutations(k,h,K):
    a=[];b=[]
    for i in range(k):
        for j in range(h):
            c=K if i+1==k else 0
            a.append(((i+1)%k)*h+(j+c)%h)
            b.append(((i+1)%k)*h+(j+c+1)%h)
    return a,b


def girth(k,h,K):
    return next(k*t for t in range(1,h+1) if (-K*t)%h<=k*t)


def lap(f,a,b):
    return tuple(2*x-f[y]-f[z] for x,y,z in zip(f,a,b))


def inverse(a,b):
    n=len(a)-1
    M=[]
    for i in range(1,n+1):
        row=[Fraction(2*(i==j)-(a[i]==j)-(b[i]==j)) for j in range(1,n+1)]
        row.extend(Fraction(i==j) for j in range(1,n+1)); M.append(row)
    for j in range(n):
        i=next(i for i in range(j,n) if M[i][j]); M[i],M[j]=M[j],M[i]
        v=M[j][j]; M[j]=[x/v for x in M[j]]
        for i in range(n):
            if i==j or not M[i][j]:continue
            v=M[i][j];M[i]=[x-v*y for x,y in zip(M[i],M[j])]
    I=[r[n:] for r in M]; D=lcm(*(x.denominator for r in I for x in r))
    return D,[[int(x*D) for x in r] for r in I]


@lru_cache(None)
def outputs(d):
    # z0 determined by remaining d-1 coordinates; output zero excluded.
    return [(-sum(z),)+z for z in product((-1,0,1),repeat=d-1) if abs(sum(z))<=1 and any(z)]


def solve(z,D,I):
    f=[0]
    for r in I:
        t=sum(x*y for x,y in zip(r,z[1:]))
        if t%D: return None
        f.append(t//D)
    m=min(f); return tuple(x-m for x in f)


def bound(d,g,W):
    return sum(min(j*g,d-j*g,W) for j in range(1,d//g+1))


def check_window(f,g,W):
    d=len(f); M=max(f); a=sorted(f)
    assert a[:g]==[0]*g and a[-g:]==[M]*g
    a=[0]*g+a+[M]*g
    for p in range(d+1):
        G=sum(a[p+g:p+2*g])-sum(a[p:p+g])
        assert G<=min(p,d-p,W),(f,g,W,p,G)
    B=bound(d,g,W)
    assert g*M<=B
    if g*M==B:
        assert d%g==0 and W%g==0
    if M>=5: assert d>=5*g
    return g*M==B


def phase_possible(k,h,K,q):
    return (2*h)%(2*q)==0 and (k+2*K)%(2*q)==0


def colours(k,h,q,shift):
    wave=(0,)+tuple(range(q))+(q-1,)+tuple(range(q-2,0,-1))
    assert len(wave)==2*q
    return tuple(wave[(i-2*j+shift)%(2*q)] for i in range(k) for j in range(h))


def extremal(k,h,K,g):
    d=k*h; q=d//g
    if d%g or q<3 or not phase_possible(k,h,K,q): return set()
    out=set()
    for W in range(1,q//2+1):
        levels=[0]
        for j in range(1,q): levels.append(levels[-1]+min(j,q-j,W))
        for shift in range(2*q):
            out.add(tuple(levels[c] for c in colours(k,h,q,shift)))
    assert len(out)==2*q*(q//2)
    return out


def highfive(k,h,K,g,full):
    if k*h!=5*g or not phase_possible(k,h,K,5):return set()
    out=set()
    for shift in range(10):
        c=colours(k,h,5,shift)
        mid=[i for i,x in enumerate(c) if x==2]; assert len(mid)==g
        out.add(tuple((0,1,3,5,6)[x] for x in c))
        choices=product((2,3),repeat=g) if full else [(2,)*g,(3,)*g,tuple(2+i%2 for i in range(g))]
        for row in choices:
            f=[(0,1,2,4,5)[x] for x in c]
            for i,x in zip(mid,row): f[i]=x
            out.add(tuple(f))
    if full: assert len(out)==10*(2**g+1)
    return out


def check_graphs(limit,brute):
    graphs=constructs=checks=valid=eqs=fives=0
    for k in range(1,limit+1):
        for h in range(1,limit//k+1):
            d=k*h
            for K in range(h):
                graphs+=1;g=girth(k,h,K)
                if d%g and d>brute: continue
                if 2*g>d and d>brute:continue
                a,b=permutations(k,h,K)
                exp=extremal(k,h,K,g)
                five=highfive(k,h,K,g,d<=brute)
                for f in exp|five:
                    z=lap(f,a,b);assert all(abs(x)<=1 for x in z)
                    eq=check_window(f,g,z.count(1))
                    if f in exp:assert eq
                    if f in five:assert max(f)>=5 and z.count(1)==2*g
                    constructs+=1
                if d>brute or d==1:continue
                D,I=inverse(a,b);got=set();gotfive=set()
                for z in outputs(d):
                    checks+=1;f=solve(z,D,I)
                    if f is None:continue
                    valid+=1;assert lap(f,a,b)==z and 2*g<=d
                    eq=check_window(f,g,z.count(1))
                    if eq:
                        eqs+=1
                        if d//g>=3:got.add(f)
                        else:assert max(f)==1 and z.count(1)==g
                    if d==5*g and max(f)>=5:gotfive.add(f);fives+=1
                assert got==exp,(k,h,K,g,len(got),len(exp))
                assert gotfive==five,(k,h,K,g,len(gotfive),len(five))
    print(f'PASS: {graphs} presentations through d={limit}; {constructs} explicit extremal/high-five potentials')
    print(f'exhaustive through d={brute}: {checks} balanced nonzero ternary outputs, {valid} integral potentials, {eqs} saturated, {fives} high-five boundary')


def presentation_class(q,m):
    if m<=q:return set(range(m))
    return set(range(1,max(1,2*q-m)))|{q}


def check_parameters(qmax,mmax):
    count=0
    for q in range(3,qmax+1):
        for m in range(1,mmax+1):
            got=set()
            for K in range(m):
                short=any(2*q*t+2*((-x*t)%m)<2*m
                          for t in range(1,(2*m-1)//(2*q)+1)
                          for x in (K,(2*q-K)%m))
                if not short:got.add(K)
                count+=1
            assert got==presentation_class(q,m),(q,m,got,presentation_class(q,m))
    print(f'PASS: {count} equality-group parameters, 3<=q<={qmax}, m<={mmax}')


if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--limit',type=int,default=128);p.add_argument('--brute',type=int,default=11);p.add_argument('--qmax',type=int,default=20);p.add_argument('--mmax',type=int,default=200)
    a=p.parse_args();check_graphs(a.limit,a.brute);check_parameters(a.qmax,a.mmax)
