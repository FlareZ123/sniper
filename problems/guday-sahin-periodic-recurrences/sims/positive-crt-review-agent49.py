"""Independent exact regression for the positive-integer periodic recurrence theorem.
Python standard library only.  The proof does not depend on these finite tests.
"""
from itertools import product
from math import gcd, factorial, isqrt


def prime(n):
    return n >= 2 and all(n % d for d in range(2, isqrt(n)+1))


def primitive_root(p):
    return next(g for g in range(1, p) if len({pow(g, k, p) for k in range(p-1)}) == p-1)


def characteristic(M):
    """Integer Faddeev-LeVerrier coefficients, descending and monic."""
    m = len(M)
    Q = eye(m)
    traces = [m]
    for _ in range(m):
        Q = mul(Q, M)
        traces.append(sum(Q[i][i] for i in range(m)))
    coeff = [1]
    for k in range(1, m+1):
        numer = -sum(coeff[j]*traces[k-j] for j in range(k))
        assert numer % k == 0
        coeff.append(numer//k)
    return coeff


def eye(m):
    return [[int(i == j) for j in range(m)] for i in range(m)]


def mul(A, B):
    m = len(A)
    return [[sum(A[i][k]*B[k][j] for k in range(m)) for j in range(m)] for i in range(m)]


def companion(a):
    m = len(a)
    return [list(a)] + [[int(j == i-1) for j in range(m)] for i in range(1, m)]


def monodromy(a):
    r, m = len(a), len(a[0])
    M = eye(m)
    for n in range(m, m+r):
        M = mul(companion(a[n % r]), M)
    return M


def seq(a, q, count):
    r, m = len(a), len(a[0])
    q = list(q)
    for n in range(m, count):
        q.append(sum(a[n % r][j-1]*q[n-j] for j in range(1, m+1)))
    return q


def rankmod(A, p):
    A = [[x % p for x in row] for row in A]
    s = 0
    for j in range(len(A[0])):
        i = next((i for i in range(s, len(A)) if A[i][j]), None)
        if i is None:
            continue
        A[i], A[s] = A[s], A[i]
        v = pow(A[s][j], -1, p)
        A[s] = [(x*v) % p for x in A[s]]
        for i in range(s+1, len(A)):
            v = A[i][j]
            if v:
                A[i] = [(x-v*y) % p for x, y in zip(A[i], A[s])]
        s += 1
    return s


def bounded_witness(r, m):
    N = r*m
    p = next(p for p in range(N+1, 2*N) if prime(p))
    g = primitive_root(p)
    lam = [pow(g, k, p) for k in range(m)]
    assert len({pow(x, r, p) for x in lam}) == m
    P = [1]
    for x in lam:
        new = [0]*(len(P)+1)
        for j, v in enumerate(P):
            new[j] = (new[j]-x*v) % p
            new[j+1] = (new[j+1]+v) % p
        P = new
    b = [-P[m-j] % p for j in range(1, m+1)]
    s = [2]+[1]*(r-1)
    # The parity support admits precisely one lag-r tuple, which is invalid.
    t = [1]*r
    t[1], t[3] = 0, 2
    a = []
    for i in range(r):
        row = []
        for j in range(1, m+1):
            x = (b[j-1]*s[i]*pow(s[(i-j) % r], -1, p)) % p or p
            if x % 2 != int(j == t[i]):
                x += p
            row.append(x)
        a.append(row)
    q = [(s[n % r]*sum(pow(x, n, p) for x in lam)) % p or p for n in range(m)]
    assert all(1 <= x <= 2*p < 4*N for row in a for x in row)
    assert all(1 <= x <= p for x in q)
    return p, a, q, t


def valid(t):
    r = len(t)
    return len({(i-x) % r for i, x in enumerate(t)}) == r


def star(t):
    r = len(t)
    return all((i-t[i]) % r != -t[0] % r for i in range(1, r))


def sign(t):
    r = len(t)
    assert valid(t)
    sigma = [(i-x) % r for i, x in enumerate(t)]
    K = sum(x > 0 for x in t)
    inv = sum(sigma[i] > sigma[j] for i in range(r) for j in range(i+1, r))
    return (-1)**(1+K+inv)


def signed_count(a):
    r, m = len(a), len(a[0])
    weights = [[1]+list(row) for row in a]
    result = [0]*(m+1)
    signs = [set() for _ in range(m+1)]
    counts = [0]*(m+1)
    for t in product(range(m+1), repeat=r):
        d = sum(t)
        if d % r or not valid(t):
            continue
        k = d//r
        counts[k] += 1
        if not k:
            continue
        sg = sign(t)
        signs[k].add(sg)
        v = sg
        for i, j in enumerate(t):
            v *= weights[i][j]
        result[k] += v
    return result, signs, counts


def bareiss(A):
    A = [list(row) for row in A]
    n = len(A)
    d, s = 1, 1
    for k in range(n-1):
        i = next((i for i in range(k,n) if A[i][k]), None)
        if i is None:
            return 0
        if i != k:
            A[i], A[k] = A[k], A[i]
            s = -s
        p = A[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                x = p*A[i][j]-A[i][k]*A[k][j]
                assert x % d == 0
                A[i][j] = x//d
            A[i][k] = 0
        d = p
    return s*A[-1][-1]


def eulerian(r):
    a = [1]
    for n in range(2,r+1):
        a = [(k+1)*(a[k] if k<len(a) else 0)+(n-k)*(a[k-1] if k else 0) for k in range(n)]
    return a


def conv(a,b):
    c = [0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            c[i+j] += x*y
    return c


def gap_count(r,m):
    return sum(1 for mask in range(1,1<<r) if max((b-a) for a,b in zip([i for i in range(r) if mask>>i&1], [i for i in range(r) if mask>>i&1][1:]+[next(i for i in range(r) if mask>>i&1)+r])) <= m)


def main():
    tested = 0
    for r in range(4,10):
        for m in range(2,9):
            N = r*m
            p,a,q,t = bounded_witness(r,m)
            assert sum(t)==r and star(t) and not valid(t)
            parity_tuples = [u for u in product(*[(0, j) if j else (0,) for j in t]) if sum(u)==r]
            assert parity_tuples == [tuple(t)]
            assert sum(star(u) for u in parity_tuples)%2==1
            assert sum(valid(u) for u in parity_tuples)%2==0
            Q = seq(a,q,2*N+8)
            for shift in (0,1,7):
                H = [[Q[i+j+shift] for j in range(N)] for i in range(N)]
                assert rankmod(H,p)==N
            coeff = characteristic(monodromy(a))
            assert coeff[1]%2==0
            assert coeff[-1]!=0
            assert all(Q[n]+sum(coeff[k]*Q[n-r*k] for k in range(1,m+1))==0 for n in range(N,len(Q)))
            tested += 1
    print('positive CRT witnesses:',tested,'; all 3 shifted Hankel ranks full; exact monodromy recurrences passed')
    tested = 0
    for r in range(2,7):
        for m in range(1,6):
            a = [[1+((i+2)*(j+3))%7 for j in range(m)] for i in range(r)]
            signed,signs,counts = signed_count(a)
            assert signed[1:] == [-x for x in characteristic(monodromy(a))[1:]]
            assert signs[1]=={1}
            assert signs[-1]=={(-1)**(1+gcd(r,m))}
            assert all(x=={-1,1} for x in signs[2:-1])
            assert counts==counts[::-1]
            assert counts[1]==gap_count(r,m)
            if (m+1)%r==0:
                q=(m+1)//r
                expected=eulerian(r)
                for _ in range(r):
                    expected=conv(expected,[1]*q)
                assert counts==expected
            tested += 1
    print('signed expansion vs monodromy, exact signs, gap counts and symmetry:',tested,'pairs')
    tested = 0
    for m in range(1,16):
        for d in range(0,3*m+1,3):
            T = [t for t in product(range(m+1),repeat=3) if sum(t)==d]
            W=len(T); Ws=sum(len(set(t))==3 for t in T)
            Ss=sum(len(set(t))==3 and len({j%3 for j in t})==1 for t in T)
            N=sum(valid(t) for t in T)
            assert 2*N==2*W-Ws+Ss
            assert all(star(t)==valid(t) for t in T)
            possible=any((m-c)//3>=2 and 3<=d//3-c<=3*((m-c)//3)-3 for c in range(3))
            assert (Ss>0)==possible
            if m==6 and d==9:
                assert (W,Ws,Ss,N)==(37,30,6,25)
            tested+=1
    print('corrected three-phase counts and failure range:',tested,'pairs')
    a=[[0]*5 for _ in range(4)]
    for row in a: row[4]=1
    a[1][2]=a[3][0]=1
    q=seq(a,[1,0,0,0,0],39)
    assert q[:21]==[1,0,0,0,0,1,0,0,0,0,1,1,0,1,0,1,1,0,1,1,1]
    assert bareiss([[q[i+j] for j in range(20)] for i in range(20)])==2
    assert characteristic(monodromy(a))==[1,0,-1,0,-1,-1]
    print('Agent 48 explicit example: exact 20x20 Hankel determinant 2, characteristic and parity passed')
    for r in range(2,7):
        accepted=0
        for sigma in product(range(r),repeat=r):
            if sum(sigma)%r==r*(r-1)//2%r and all(sigma[i]!=sigma[0] for i in range(1,r)):
                accepted+=1
        assert accepted==(r-1)**(r-1)+(r-1 if r%2 else 1)
        assert accepted>=factorial(r)
    print('balanced-residue proposed support formula: periods 2..6 passed')


if __name__=='__main__':
    main()
