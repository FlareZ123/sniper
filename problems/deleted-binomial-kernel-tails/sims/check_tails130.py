#!/usr/bin/env python3
"""Exact cross-checks for the all-order deleted-binomial-tail proof.

No external packages, numerical quadrature, or floating-point arithmetic.
This computation checks identities and finite instances. The manuscript's
all-parameter proof does not depend on these finite ranges.
"""
from fractions import Fraction as Q
from math import comb, factorial, prod
import argparse
import hashlib
import json
from pathlib import Path


def source_B(N, a, b):
    """Literal two-case source definition, including C_N."""
    if not (N >= 1 and 0 <= a < b <= N + 1):
        raise ValueError((N, a, b))
    C = comb(2 * N, N)
    if b <= N:
        return Q(C * 2 ** (2*N-a-b+1) * (b-a)**2 * comb(N,a) * comb(N,b),
                 (N+1-a) * (N+1-b))
    return Q(C * 2 ** (N-a) * comb(N,a) * (N+1-a), N+1)


def uniform_B(N, a, b):
    L = N + 1
    return Q(comb(2*N,N) * 2 ** (2*L-1-a-b) * (b-a)**2 * comb(L,a) * comb(L,b),
             L*L)


def source_Y(N, a, ell):
    b = a + ell
    if ell < 1 or b > N + 1:
        return Q(0)
    return source_B(N,a,b) * prod(2*N+2-i for i in range(N+2) if i not in (a,b))


def normalization_K(N, a):
    L = N + 1
    return Q(comb(2*N,N) * 2**(2*L-1-a) * comb(L,a) *
             prod(2*L-i for i in range(L+1)), L*L*(2*L-a))


def normalized_tail(L, a, k, q):
    return sum(((-1)**(b-a-k) * Q((b-a)**2*comb(L,b), 2*L-b) * q**b
                for b in range(a+k,L+1)), Q(0))


def normalized_bernstein(L, a, k, ell):
    s = a + k
    r = 2*L-s
    return sum(((-1)**j * Q(comb(ell,j)*(k+j)**2, (r-j)*comb(s+j,j))
                for j in range(ell+1)), Q(0))


def boundary_bernstein(L, ell):
    r = 2*L-2
    return Q(2, (r+1)*(ell+1)) * (1 + Q((-1)**ell * (r+2), comb(r,ell+1)))


def positive_factorial_certificate(L, a, k, ell):
    """Manuscript (6.1), expressed only as a sum of nonnegative integers."""
    s = a + k
    if not (s >= 3 and 0 <= ell <= L-s and k >= 2 and a >= 0):
        raise ValueError((L,a,k,ell))
    r = 2*L-s
    h = r-ell-1
    assert h >= 2
    coefficients = ((k-1)**2, (s-1)*(2*k-3), (s-1)*(s-2))
    epsilon = 2 if ell % 2 == 0 else 0
    total = 0
    terms = 0
    for e, c in enumerate(coefficients):
        d = s-1-e
        assert d >= 0 and h-e >= 0 and c > 0
        for p in range(e+1):
            subtotal = epsilon * factorial(h+e-p) * factorial(ell+p) * factorial(d)
            if epsilon:
                terms += 1
            for i in range(h-e+1):
                for j in range(d+1):
                    if i == 0 and j == 0:
                        continue
                    A, B, C = h+e-p-i, ell+p+i+j, d-j
                    assert min(A,B,C) >= 0
                    assert A+B+C+2 == r+s == 2*L
                    term = (comb(h-e,i) * comb(d,j) *
                            factorial(A) * factorial(B) * factorial(C))
                    assert term > 0
                    subtotal += term
                    terms += 1
            assert subtotal > 0
            total += c * comb(e,p) * subtotal
    assert total > 0
    return Q(s*total, factorial(r+s)), terms


def bernstein_evaluation(L,a,k,q):
    s = a+k
    M = L-s
    return q**s * comb(L,s) * sum(
        (normalized_bernstein(L,a,k,ell) * comb(M,ell) * q**ell * (1-q)**(M-ell)
         for ell in range(M+1)), Q(0))


def run_checks(tail_max=50, identity_max=16):
    counts = dict(source_B_pairs=0, source_Y_terms=0, original_nonempty_tails=0,
                  original_empty_tails=0, bernstein_coefficients=0,
                  boundary_coefficients=0, factorial_certificates=0,
                  positive_factorial_terms=0, evaluation_identities=0)
    zero_coefficients = []
    for N in range(1,tail_max+1):
        L=N+1
        for a in range(N+1):
            K=normalization_K(N,a)
            assert K>0
            ys=[]
            for b in range(a+1,L+1):
                assert source_B(N,a,b)==uniform_B(N,a,b)
                counts["source_B_pairs"] += 1
                ell=b-a
                y=source_Y(N,a,ell)
                direct=K*Q((b-a)**2*comb(L,b),2*L-b)*Q(1,2)**b
                assert y==direct and y>0
                counts["source_Y_terms"] += 1
                ys.append(y)
            tail=Q(0)
            for k in range(len(ys),1,-1):
                tail=ys[k-1]-tail
                assert tail>0
                assert tail==K*normalized_tail(L,a,k,Q(1,2))
                counts["original_nonempty_tails"] += 1
            assert normalized_tail(L,a,L-a+1,Q(1,2))==0
            counts["original_empty_tails"] += 1
    samples=(Q(0),Q(1,3),Q(1,2),Q(1))
    for L in range(2,identity_max+1):
        for a in range(L-1):
            for k in range(2,L-a+1):
                s=a+k
                M=L-s
                for ell in range(M+1):
                    b=normalized_bernstein(L,a,k,ell)
                    assert b>=0
                    counts["bernstein_coefficients"] += 1
                    if b==0:
                        zero_coefficients.append([L,a,k,ell])
                    if s==2:
                        assert b==boundary_bernstein(L,ell)
                        counts["boundary_coefficients"] += 1
                    else:
                        certificate, terms=positive_factorial_certificate(L,a,k,ell)
                        assert b==certificate and b>0
                        counts["factorial_certificates"] += 1
                        counts["positive_factorial_terms"] += terms
                for q in samples:
                    lhs=normalized_tail(L,a,k,q)
                    rhs=bernstein_evaluation(L,a,k,q)
                    assert lhs==rhs
                    expected_zero=(q==0 or (q==1 and (L,a,k)==(3,0,2)))
                    assert (lhs==0)==expected_zero
                    assert lhs>=0
                    counts["evaluation_identities"] += 1
    assert zero_coefficients==[[3,0,2,1]]
    # Isolated larger parameters exercise each boundary away from the finite cube.
    selected=((70,0,2,35),(80,1,2,41),(80,0,80,0),
              (100,70,2,27),(100,0,3,97),(100,17,5,39))
    for L,a,k,ell in selected:
        b=normalized_bernstein(L,a,k,ell)
        if a+k==2:
            assert b==boundary_bernstein(L,ell) and b>0
        else:
            c,terms=positive_factorial_certificate(L,a,k,ell)
            assert b==c and b>0
    return {
        "status":"PASS",
        "scope":"Exact finite identity and source-correspondence checks; not an all-order proof",
        "arithmetic":"fractions.Fraction and arbitrary-precision integers only",
        "source_url":"https://mathoverflow.net/questions/511146/alternating-tails-of-a-deleted-binomial-kernel",
        "original_N_range":[1,tail_max],
        "Bernstein_L_range":[2,identity_max],
        "evaluation_q":["0","1/3","1/2","1"],
        "counts":counts,
        "unique_zero_Bernstein_coefficient":[3,0,2,1],
        "selected_larger_parameters":[list(x) for x in selected],
        "source_sha256":hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
    }


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--tail-max",type=int,default=50)
    parser.add_argument("--identity-max",type=int,default=16)
    parser.add_argument("--output",type=Path)
    args=parser.parse_args()
    report=run_checks(args.tail_max,args.identity_max)
    text=json.dumps(report,indent=2,sort_keys=True)+"\n"
    if args.output:
        args.output.write_text(text)
    print(text,end="")


if __name__=="__main__":
    main()
