#!/usr/bin/env python3
"""Exact diagnostics for all-rank local Frobenius representation counts.

Uses integer orbit counts, sparse noncommutative operator arithmetic and an
independent literal representation check of small multiplication algebras.
No external libraries. These finite checks are not the asymptotic proof.
"""
from fractions import Fraction
from collections import defaultdict
from itertools import product
from check_radical34 import gauss_rows, matmul


def count_table(r, q, N):
    B, G, D = [], [1], [1]
    for n in range(N+1):
        if n:
            G.append(G[-1]*(q**n-1)*q**(n-1))
            D.append(D[-1]*(1-q**n))
        total = 0
        for t, g in enumerate(gauss_rows(n, q)):
            u = n-t
            if u > r*t:
                continue
            onto = 1
            for ell in range(u):
                onto *= q**(r*t)-q**ell
            total += g*onto
        B.append(total)
    d = r+2
    A = []
    for n in range(N+1):
        total = 0
        for f in range(n//d+1):
            m = n-d*f
            den = G[m]*G[f]*q**((d-1)*f*f+2*f*m)
            term, rem = divmod(G[n]*B[m], den)
            assert not rem
            total += term
        A.append(total)
    return A, B, D


def vp(a, p):
    assert a != 0
    if p == 2:
        return (a & -a).bit_length()-1
    count = 0
    while a % p == 0:
        a //= p
        count += 1
    return count


def alpha(r):
    return Fraction(r*r, 2*(r*r+2*r-1))


# A monomial (j,a,b) denotes q^b z^j T^a, T(z^j)=q^j z^j.
def clean(a):
    return {k:v for k,v in a.items() if v}


def add(*args):
    out = defaultdict(int)
    for arg in args:
        for k,v in arg.items():
            out[k] += v
    return clean(out)


def mon(j=0, a=0, b=0, c=1):
    return {(j,a,b):c}


def mul(x, y, maxj=None):
    out = defaultdict(int)
    for (j,a,b),c in x.items():
        for (k,h,l),d in y.items():
            if maxj is None or j+k <= maxj:
                out[j+k,a+h,b+l+a*k] += c*d
    return clean(out)


def neg(x):
    return {k:-v for k,v in x.items()}


def sub(x,y):
    return add(x,neg(y))


def s_operator(r):
    # Twice S_1 and S_r, each expressed as an operator on S_0.
    left = add(mon(),mon(a=1),mon(j=2,a=r,b=r,c=-1))
    right = mul(mon(j=-1),sub(mon(c=2),left))
    for i in range(1,(r+1)//2):
        right = add(right,mul(mon(j=1,a=r-i,b=r-i),left))
        left = sub(left,mul(mon(j=1,a=i,b=i),right))
    if r % 2 == 0:
        op = sub(right,mul(add(mon(),mon(j=1,a=r//2,b=r//2,c=-1)),left))
    else:
        op = sub(right,left)
    return mul(mon(j=1),op)


def b_operator(r, maxj=None):
    s = s_operator(r)
    assert {(j,a,b):c for (j,a,b),c in s.items() if not a} == {(0,0,0):1,(1,0,0):-1}
    out = mon()
    for (j,a,b),c in s.items():
        if a == 0:
            continue
        m = mon(j,a,b,c)
        for k in range(1,a):
            m = mul(add(mon(),mon(j=1,b=k,c=-1)),m,maxj)
        out = add(out,m)
    return out


def check_support(r):
    d = r+2
    S = s_operator(r)
    A = r*(r+1)//2
    if r >= 2:
        top = [(j,a,b,c) for (j,a,b),c in S.items() if a == A]
        assert len(top) == 1 and top[0][0] == d and abs(top[0][-1]) == 1
    else:
        assert S == {(0,0,0):1,(1,0,0):-1,(0,1,0):-1,(1,1,0):-1,
                     (2,1,1):1,(3,1,1):1}
    B = b_operator(r)
    deg = {}
    for (j,a,b),c in B.items():
        u = d*a-r*j
        assert u >= 0
        deg[u] = max(deg.get(u,-1),j)
    D0 = d*(r+1)//2
    U = d*(A-r) if r >= 2 else 3
    assert deg[0] == D0 and max(deg) == U
    assert all(r*j+u <= r*D0 for u,j in deg.items())
    assert r*deg[U]+U == r*D0
    return len(S),len(B)


def check_recurrence(r, q, N):
    """B recurrence exact at q; A recurrence exact when q=Q^d."""
    A, B, D = count_table(r,q,N)
    op = b_operator(r,N)
    for n in range(N+1):
        assert sum(c*q**(b+a*(n-j))*(D[n]//D[n-j])*B[n-j]
                   for (j,a,b),c in op.items() if j <= n) == 0
    return N+1


def check_twisted_recurrence(r, Q, N):
    d = r+2
    q = Q**d
    A, B, D = count_table(r,q,N)
    # Twist and change z to -z, then conjugate by P(z^d).
    # Store coefficients as rational Q-powers. Truncate in degree only.
    grouped = defaultdict(lambda:defaultdict(Fraction))
    for (j,a,b),c in b_operator(r,N).items():
        u = d*a-r*j
        assert u >= 0
        if j <= N:
            e = d*b-r*j*(j-1)//2
            grouped[u][j] += c*(-1)**j*Fraction(Q)**e
    for u,poly in grouped.items():
        for h in range(u):
            old = dict(poly)
            for j,c in old.items():
                if j+d <= N:
                    poly[j+d] -= c*q**h
    for n in range(N+1):
        total = Fraction(0)
        for u,poly in grouped.items():
            for j,c in poly.items():
                if j <= n and c:
                    m = n-j
                    e = u*m+r*(n*(n-1)-m*(m-1))//2
                    total += c*Q**e*(-1)**m*A[m]*(D[n]//D[m])
        assert total == 0, (r,Q,n,total)
    return N+1


def literal(r,p,n,form):
    """Count Xi and Z for Xi Xj=form[i][j] Z; all XiZ=ZXi=Z^2=0.
    The chosen nondegenerate form has form[0][0]=1, so Z=X0^2."""
    zero = (0,)*(n*n)
    mats = list(product(range(p),repeat=n*n))
    count = 0
    for X in product(mats,repeat=r):
        Z = matmul(X[0],X[0],n,p)
        if matmul(Z,Z,n,p) != zero:
            continue
        if any(matmul(x,Z,n,p)!=zero or matmul(Z,x,n,p)!=zero for x in X):
            continue
        if all(matmul(X[i],X[j],n,p) == tuple(form[i][j]*z%p for z in Z)
               for i in range(r) for j in range(r)):
            count += 1
    return count


def main():
    count_cases = b_cases = a_cases = lit_cases = 0
    for r in range(1,9):
        s,b = check_support(r)
        print('operator support:',r,s,b,flush=True)
        for p,q,v in [(2,2,1),(3,3,1),(2,4,2)]:
            A,B,D = count_table(r,q,60)
            vals = [Fraction(vp(a,p),v) for a in A]
            err = [vals[n]-alpha(r)*n*(n-1) for n in range(61)]
            # Diagnostic of the predicted sharp constant, not an induction.
            assert min(err) >= -4 and max(err) <= 61
            count_cases += len(A)
            print('r',r,'q',q,'alpha',alpha(r),'n=60 val',vals[-1],
                  'error range',min(err),max(err),flush=True)
        b_cases += check_recurrence(r,2,20)
    for r in range(1,6):
        a_cases += check_twisted_recurrence(r,2,16)
    for r,p,n in [(1,2,1),(1,2,2),(1,2,3),(1,2,4),(2,2,1),(2,2,2),
                  (2,3,2),(3,2,2),(4,2,2)]:
        A,_,_ = count_table(r,p,n)
        # Identity form and one nonsymmetric invertible upper triangular form.
        for noncomm in range(2 if r >= 2 else 1):
            form = [[int(i==j or (noncomm and j==i+1)) for j in range(r)] for i in range(r)]
            assert literal(r,p,n,form) == A[n]
            lit_cases += 1
    print('PASS',count_cases,'exact valuations;',b_cases,'B recurrence coefficients;',
          a_cases,'twisted A recurrence coefficients;',lit_cases,'literal algebra counts',flush=True)

if __name__ == '__main__':
    main()
