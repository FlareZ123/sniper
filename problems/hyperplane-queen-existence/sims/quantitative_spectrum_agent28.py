"""Finite exact checks for the sparse low-array and elementary Selberg inequality.

This does not enumerate lifted queen placements or numerically validate an asymptotic.
"""
from collections import Counter
from fractions import Fraction
from itertools import product
from math import gcd, prod, lcm
from density_index_agent28 import signed_index_one


def signed_normals(d):
    return [v for v in product((-1,0,1), repeat=d)
            if any(v) and next(a for a in v if a) == 1]


def block_basis(d, i):
    b = (2*d).bit_length()-1
    others = [j for j in range(d) if j != i]
    vectors = [tuple(int(j == i) for j in range(d))]
    for t in range(0,d-1,b):
        block = others[t:t+b]
        vectors.append(tuple(2**block.index(j) if j in block else 0
                             for j in range(d)))
    return vectors


def dot(v,u):
    return sum(a*b for a,b in zip(v,u))


def check_sparse_low(m,d,enumerate_array=False):
    F = signed_index_one(m,d)
    W = max(map(abs,F.values()))
    A = 1 + 2**d * 4**d
    assert W <= A*m**(2*d-2)
    assert sum(map(abs,F.values())) <= A*m**(2*d-1)
    normals = signed_normals(d)
    bases = [block_basis(d,i) for i in range(d)]
    r = len(bases[0])-1
    assert all(len(bs)==r+1 for bs in bases)
    for bs in bases:
        for v in normals:
            assert any(gcd(dot(v,b),m)==1 for b in bs)
    shifts = {0,1,m-1}
    assert all(any(all(u[j] in shifts for j in range(d) if j != i)
                   for i in range(d)) for u in F)
    L = d*3**(d-1)*m**r
    if enumerate_array:
        A0 = Counter()
        for i,bs in enumerate(bases):
            images = [tuple(sum(t*b[j] for t,b in zip(ts,bs))%m
                            for j in range(d))
                      for ts in product(range(m), repeat=r+1)]
            assert len(set(images))==m**(r+1)
            for sh in product((-1,0,1),repeat=d-1):
                shift = list(sh); shift.insert(i,0)
                for u in images:
                    A0[tuple((x+y)%m for x,y in zip(u,shift))]+=1
        assert all(A0[u]>0 for u in F)
        for v in normals:
            fibers = [0]*m
            for u,w in A0.items(): fibers[dot(v,u)%m]+=w
            assert fibers == [L]*m
        s=len(normals); D=1+s*(2**(s-1)-2)
        K=L*((L-1+D)*W+1)
        for k in (K,K+1,K+L-1,K+2*L+L//2):
            a,c=divmod(k,L)
            assert all(a*A0[u]+c*F[u]>=D*abs(F[u]) for u in F)
            assert a*L+c==k
    print('low',m,d,'r',r,'support',len(F),'L',L,'OK')


def divisors_squarefree(primes,R):
    D={1:1}
    for p in primes:
        D.update({d*p:-mu for d,mu in list(D.items()) if d*p<=R})
    return D


def check_selberg(T, R, residue_sets):
    primes=list(residue_sets)
    D=divisors_squarefree(primes,R)
    def ff(n):
        return prod(Fraction(len(residue_sets[p]),p) for p in primes if n%p==0)
    def hh(n):
        return prod(1/ff(p)-1 for p in primes if n%p==0)
    G=sum(Fraction(1,1)/hh(d) for d in D)
    y={d:Fraction(mu,1)/hh(d)/G for d,mu in D.items()}
    lam={d:sum(D[r//d]*yr for r,yr in y.items() if r%d==0)/ff(d) for d in D}
    assert lam[1]==1 and all(abs(lam[d])*ff(d)<=1 for d in D)
    quadratic=sum(lam[d]*lam[e]*ff(lcm(d,e)) for d in D for e in D)
    assert quadratic == 1/G
    count=0; majorant=Fraction(0)
    for a in range(1,T+1):
        bad=prod(p for p in primes if a%p in residue_sets[p])
        count += (bad==1)
        majorant += sum(lam[d] for d in D if bad%d==0)**2
    assert count <= majorant
    assert abs(majorant-T/G)<=R**6
    print('sieve',T,R,'count',count,'G',G,'OK')


if __name__=='__main__':
    for m,d in [(5,2),(7,3),(11,4),(13,5),(17,6),(49,3),(77,3),(121,4)]:
        check_sparse_low(m,d,enumerate_array=(m,d) in [(5,2),(7,3),(11,4),(49,3)])
    check_selberg(500,20,{2:{0},3:{0,1},5:{0,1},7:{0}})
    check_selberg(1000,30,{3:{2},5:{1,3},7:{2,4},11:{1,6}})
    check_selberg(200,20,{})
