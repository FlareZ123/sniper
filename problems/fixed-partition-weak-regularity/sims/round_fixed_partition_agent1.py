#!/usr/bin/env python3
"""Deterministic simple graphs for fixed-partition weak-regularity obstruction.

Usage: python round_fixed_partition_agent1.py M N J [--edges file]
       python round_fixed_partition_agent1.py --self-test
M labels, N vertices per label-sign type (N >= 2**J), b = 2**(-J), J>=4.
All graph-generation arithmetic is exact. NumPy is used for integer arrays;
optional self-tests verify character Gram identities and exact Fourier sums.
"""
import argparse
import numpy as np


def poly_mod(a, p):
    while a and a.bit_length() >= p.bit_length():
        a ^= p << (a.bit_length() - p.bit_length())
    return a


def poly_gcd(a, b):
    while b:
        a, b = b, poly_mod(a, b)
    return a


def mul(a, b, p):
    z = 0
    top = 1 << (p.bit_length() - 1)
    while b:
        if b & 1:
            z ^= a
        b >>= 1
        a <<= 1
        if a & top:
            a ^= p
    return z


def irreducible(d):
    assert d >= 1
    for low in range(1, 1 << d, 2):
        p = (1 << d) | low
        x = poly_mod(2, p)
        y = x
        good = True
        for i in range(1, d + 1):
            y = mul(y, y, p)
            if i <= d // 2 and poly_gcd(y ^ x, p) != 1:
                good = False
                break
        if good and y == x:
            return p
    raise AssertionError('No irreducible polynomial found')


def tr(a, p):
    z = 0
    for _ in range(p.bit_length() - 1):
        z ^= a
        a = mul(a, a, p)
    assert z in (0, 1)
    return z


def product_table(d):
    if d == 0:
        return None, np.zeros((1, 1), dtype=np.int64)
    p = irreducible(d)
    q = 1 << d
    table = np.array([[mul(v, w, p) for w in range(q)] for v in range(q)], dtype=np.int64)
    return p, table


def trace_table(a, p, products):
    if p is None or a == 0:
        return np.zeros_like(products, dtype=np.int8)
    vals = np.array([tr(mul(a, x, p), p) for x in range(len(products))], dtype=np.int8)
    return vals[products]


def construct(M, N, J):
    assert M >= 1 and J >= 4 and N >= 1 << J
    d = M.bit_length() - 1
    q = 1 << d
    e = (N - 1).bit_length()
    p, vp = product_table(d)
    pp, zp = product_table(e)
    labels = [(v, 0) for v in range(q)] + [(v, 1) for v in range(M-q)]
    vertices = [(v, s, u, z) for v, s in labels for u in (0, 1) for z in range(N)]
    v, s, u, z = np.array(vertices, dtype=np.int64).T
    H = trace_table(1, p, vp)[np.ix_(v, v)] ^ s[:, None] ^ s[None, :]
    U = u[:, None] ^ u[None, :]
    R = np.zeros_like(H, dtype=np.int64)
    a = [1 << (j+1) if d >= J+1 else 0 for j in range(J)]
    c = [1 << j for j in range(J)]
    for j in range(J):
        bit = trace_table(a[j], p, vp)[np.ix_(v,v)] ^ trace_table(c[j], pp, zp)[np.ix_(z,z)]
        R |= bit.astype(np.int64) << j
    target = (1 << (J-1)) + (1 << (J-3))*(1-2*H) + (1-2*U)
    with_loops = (R < target).astype(np.int64)
    A = with_loops.copy()
    np.fill_diagonal(A, 0)
    return A, target, with_loops, H, U, R, (d, e, p, pp, vp, zp, a, c, labels)


def fwht(values):
    out = list(map(int, values))
    h = 1
    while h < len(out):
        for i in range(0, len(out), 2*h):
            for k in range(i, i+h):
                x,y = out[k],out[k+h]
                out[k],out[k+h] = x+y,x-y
        h *= 2
    return out


def char_matrix(a, p, prod):
    return 1-2*trace_table(a,p,prod).astype(np.int64)


def self_test():
    cases = [(1,16,4),(2,16,4),(3,17,4),(5,19,4),(16,16,4),(31,16,4),(32,16,4),(33,17,4),(1,32,5),(5,32,5)]
    checked = 0
    for M,N,J in cases:
        A,T,AL,H,U,R,meta = construct(M,N,J)
        d,e,p,pp,vp,zp,a,c,labels = meta
        q,Qz=1<<d,1<<e
        assert np.array_equal(A,A.T) and not A.diagonal().any()
        hv = char_matrix(1,p,vp)
        HH = np.array([[(-1)**(s+t)*hv[v,w] for w,t in labels] for v,s in labels])
        assert all(4*np.count_nonzero(HH[i]!=HH[j])>=M for i in range(M) for j in range(i))
        # Every nonzero auxiliary frequency on the micro-coordinate is a Walsh matrix.
        for lam in range(1,1<<J):
            av=cv=0
            for j in range(J):
                if lam>>j&1:
                    av ^= a[j]; cv ^= c[j]
            K=char_matrix(cv,pp,zp)
            assert np.array_equal(K@K.T,Qz*np.eye(Qz,dtype=np.int64))
            checked += 1
            for eps in (0,1):
                K=char_matrix(av^eps,p,vp)
                if d>=J+1:
                    assert np.array_equal(K@K.T,q*np.eye(q,dtype=np.int64))
                    checked += 1
                else:
                    assert (av^eps)==0 or d==0 or np.array_equal(K@K.T,q*np.eye(q,dtype=np.int64))
        # F(H,U,R): lower J bits R, then H, then U.
        vals=[]
        for x in range(1<<(J+2)):
            r=x&((1<<J)-1); h=(x>>J)&1; u=(x>>(J+1))&1
            threshold=(1<<(J-1))+(1<<(J-3))*(1-2*h)+(1-2*u)
            vals.append(int(r<threshold))
        coeff=fwht(vals)
        assert sum(map(abs,coeff))<=4*J*(1<<(J+2))
        # Exact identity: sum_{lambda !=0} raw Fourier coefficient times character =
        # 2^(J+2)*(A_with_loops-W)=4*(2^J*A_with_loops-T).
        n=len(A)
        total=np.zeros((n,n),dtype=np.int64)
        for freq,coef in enumerate(coeff):
            lam=freq&((1<<J)-1)
            if not lam or not coef: continue
            parity=np.zeros((n,n),dtype=np.int8)
            for j in range(J):
                if lam>>j&1: parity ^= ((R>>j)&1).astype(np.int8)
            if freq>>J&1: parity ^= H.astype(np.int8)
            if freq>>(J+1)&1: parity ^= U.astype(np.int8)
            total += coef*(1-2*parity.astype(np.int64))
        assert np.array_equal(total,4*((1<<J)*AL-T))
        print(f'PASS M={M} N={N} J={J}, n={n}, H separation and exact Fourier identity')
    print(f'PASS {len(cases)} construction cases, {checked} nondegenerate Gram checks')


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('M',nargs='?',type=int)
    parser.add_argument('N',nargs='?',type=int)
    parser.add_argument('J',nargs='?',type=int)
    parser.add_argument('--edges')
    parser.add_argument('--self-test',action='store_true')
    args=parser.parse_args()
    if args.self_test:
        self_test(); return
    if None in (args.M,args.N,args.J): parser.error('specify M N J or --self-test')
    A,*_=construct(args.M,args.N,args.J)
    print(f'n={len(A)} edges={int(A.sum()//2)}')
    if args.edges:
        with open(args.edges,'w',encoding='utf-8') as f:
            for i,j in zip(*np.nonzero(np.triu(A,1))): f.write(f'{i} {j}\n')

if __name__=='__main__': main()
