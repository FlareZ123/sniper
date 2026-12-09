#!/usr/bin/env python3
"""Exact Bernstein certificate on the equal-rare diagonal, [9/100,13/50].
Requires Python 3 and SymPy. No floating point or optimizer is used.
Coordinates: common sum, then two rare coordinates per block (dominant=s-x-y).
Data: base85(zlib(UTF-8 JSON)), integer rays and support lists.
"""
import json, base64, zlib
from itertools import product, permutations
from fractions import Fraction as F
from math import comb, prod, lcm
from pathlib import Path
from sympy import ZZ
from sympy.polys.matrices import DomainMatrix


def comps(n, k):
    if k == 1:
        yield (n,)
    else:
        for i in range(n + 1):
            for tail in comps(n-i, k-1):
                yield (i,) + tail


def orbit(e):
    pairs = [e[1+2*i:3+2*i] for i in range(3)]
    return tuple(sorted({(e[0],) + tuple(x for i in p for x in pairs[i][::(-1 if sw[i] else 1)])
                         for p in permutations(range(3)) for sw in product(range(2),repeat=3)}))


def bern_power(j, k, n=8, a=F(9,100), b=F(13,50)):
    return sum(F(comb(k,h)*comb(j,h),comb(n,h))*a**(k-h)*(b-a)**h
               for h in range(min(j,k)+1))


def target(orbits):
    nodes = [(1,) + tuple(int(x==j) for x in v for j in (0,1)) for v in product(range(3),repeat=3)]
    layers = [sum(v[1:]) for v in nodes]
    multipliers = [F(1),F(3,10),F(7,50),F(0)]
    result=[]
    for o in orbits:
        p=[F(0)]*9
        for e in o:
            # [z^2] monomial(v+z*w)
            for beta in comps(2,7):
                if any(b>x for b,x in zip(beta,e)): continue
                alpha=tuple(x-b for b,x in zip(beta,e))
                c=prod(comb(x,b) for x,b in zip(e,beta))
                # 0**0=1 here; all node coordinates are 0 or 1
                for v,k in zip(nodes,layers):
                    if not all(not a or x for a,x in zip(alpha,v)): continue
                    for w,m in zip(nodes,layers):
                        if m==3 or not all(not b or x for b,x in zip(beta,w)): continue
                        p[2*k+m] += c*multipliers[m]
        result.append(p)
    return result


def independent_rows(A,p):
    # Row elimination modulo prime; only used to choose a square minor.
    R=[];piv=[];indices=[]
    for i,row in enumerate(A):
        a=[x%p for x in row]
        for r,j in zip(R,piv):
            z=a[j]
            if z:a=[(x-z*y)%p for x,y in zip(a,r)]
        j=next((j for j,x in enumerate(a) if x),None)
        if j is not None:
            q=pow(a[j],-1,p);R.append([x*q%p for x in a]);piv.append(j);indices.append(i)
    return indices


def solve_and_check(A,b):
    n=len(A[0]);rows=independent_rows(A,1000033)
    assert len(rows)==n
    d=lcm(*(x.denominator for x in b))
    L=DomainMatrix.from_list([A[i] for i in rows],ZZ)
    R=DomainMatrix.from_list([[int(b[i]*d)] for i in rows],ZZ)
    X,den=L.solve_den(R)
    assert den
    x=[F(int(z[0]),int(den)*d) for z in X.to_list()]
    assert all(v>=0 for v in x)
    assert all(sum(a*v for a,v in zip(row,x))==y for row,y in zip(A,b))
    return x


def main():
    path=Path(__file__).with_name('full_diagonal59_data.txt')
    data=json.loads(zlib.decompress(base64.b85decode(path.read_text().strip())));rays=data['rays'];supports=data['supports']
    orbits=sorted(set(orbit(e) for e in comps(6,7)))
    assert len(orbits)==62 and len(supports)==9
    assert all(len(v)==7 and any(v) and all(type(x)==int for x in v) for v in rays)
    assert all(all(v[1+2*i]*v[2+2*i]*(v[0]-v[1+2*i]-v[2+2*i])==0 for i in range(3)) for v in rays)
    assert len(supports[3])==len(supports[8])==42  # full invariant-face rank, by the minor check below
    T=target(orbits)
    cols=[[sum(prod(x**k for x,k in zip(v,e)) for e in o) for o in orbits] for v in rays]
    ncoeff=0;npositive=0
    for j,S in enumerate(supports):
        b=[sum(c*bern_power(j,k) for k,c in enumerate(p)) for p in T]
        A=[[cols[k][i] for k in S] for i in range(len(orbits))]
        weights=solve_and_check(A,b)
        ncoeff+=len(weights);npositive+=sum(x>0 for x in weights)
        print('control',j,'PASS',len(orbits),'identities',sum(x>0 for x in weights),'positive weights')
    print('PASS:',len(orbits)*len(supports),'identities;',npositive,'positive /',ncoeff,'nonnegative weights;',len(rays),'distinct rays')

if __name__=='__main__':main()
