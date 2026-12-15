"""Exact frozen-maximizer diagnostics for horizontal-all-mask-cubic-agent58.md.

Synthetic sign configurations, not asserted to be feasible minimum fans. This
checks the transfer identities used in the proof, not the analytic Bezout
argument or the asymptotic count. Standard-library only.
"""
from itertools import product
from fractions import Fraction as F

ZERO = (0, 0)
p, q = (1, 0), (0, 1)
r1 = (1, -1)

def dot(a, b):
    return sum(x*y for x,y in zip(a,b))

def add(a,b):
    return tuple(x+y for x,y in zip(a,b))

def neg(a):
    return tuple(-x for x in a)

def sub(a,b):
    return add(a,neg(b))

def ray(j):
    return (j, 1)

def frozen(rows, ds, vs):
    out = 0
    for row,delta in zip(rows,ds):
        vals = [dot(row,v) for v in vs]
        assert vals.count(max(vals)) == 1, (row,vs,vals)
        out += dot(delta,vs[vals.index(max(vals))])
    return out

def pair(a,b):
    return sorted((a,b))

def check(N,a,b,c,d,x1,x2,w):
    # The two A rows have opposite signs throughout the root cone,
    # and the B rows cross in the final ear. Each tip sign is arbitrary.
    rows = [(5+a,5),(-5+b,-5),(5,-5*N+c),(-5,5*N+d)]
    ds = [add(x1,w),add(neg(x1),w),sub(x2,w),sub(neg(x2),w)]
    assert tuple(map(sum,zip(*ds))) == ZERO
    A,C = add(x1,x2)
    E,B = sub(x1,x2)
    P,Q = w
    A,C,E,B,P,Q = map(F,(A,C,E,B,P,Q))
    s1 = (B-C+A-E)/2+a*(P-Q) if a == b else A-C if a == 1 else B-E
    s2 = (N*(A+E)+C+B)/2-c*(N*P+Q) if c == d else N*A+C if c == 1 else B+N*E
    if a == b:
        root = pair(A/2+B-E/2+a*P,A/2+s1+E/2-a*P)
    elif a == 1:
        root = pair((A+B+s1)/2+Q,(A+B+s1)/2-Q)
    else:
        root = pair(A/2+B-E/2+P,A/2+B-E/2-P)
    if c == d:
        end = pair(A/2+B+(F(N)-F(1,2))*E-c*P,A/2+s2-E/2+c*P)
    elif c == 1:
        end = pair((A+B+(N-1)*E+s2)/2+Q+(N-1)*P,
                   (A+B+(N-1)*E+s2)/2-Q-(N-1)*P)
    else:
        end = pair(A/2+B+(F(N)-F(1,2))*E+P,A/2+B+(F(N)-F(1,2))*E-P)
    assert frozen(rows,ds,[ZERO,p]) == A
    assert frozen(rows,ds,[ZERO,r1]) == s1
    assert frozen(rows,ds,[ZERO,ray(N)]) == s2
    assert root == pair(frozen(rows,ds,[ZERO,p,r1]),frozen(rows,ds,[ZERO,neg(q),r1]))
    assert end == pair(frozen(rows,ds,[ZERO,p,ray(N)]),frozen(rows,ds,[ZERO,ray(N-1),ray(N)]))
    for j in range(N):
        assert frozen(rows,ds,[ZERO,ray(j)]) == B+j*E
        # The internal diagonal is the parallelogram of p and q_j.
        assert frozen(rows,ds,[ZERO,p,ray(j),add(p,ray(j))]) == A+B+j*E
    for j in range(1,N):
        mid = A/2+B+(F(j)-F(1,2))*E
        assert pair(mid+P,mid-P) == pair(frozen(rows,ds,[ZERO,p,ray(j)]),
                                         frozen(rows,ds,[ZERO,ray(j-1),ray(j)]))

def main():
    count = 0
    for N in range(1,13):
        for a,b,c,d in product((-1,1),repeat=4):
            # Six coordinate basis directions prove equality of the linear
            # forms, and mixed directions also check the unordered pairs.
            dirs = [tuple(int(i==j) for i in range(6)) for j in range(6)]
            dirs += [(k-3,2*k-1,3-k,k*k-5,k%3-2,2-k) for k in range(8)]
            for v in dirs:
                check(N,a,b,c,d,v[:2],v[2:4],v[4:])
                count += 1
    print(f"PASS: {count} exact transfer checks; all 16 tip sign pairs")

if __name__ == "__main__":
    main()
