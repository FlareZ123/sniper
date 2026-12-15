"""Exact finite regression for Agent 74's nonclique gap extensions."""
from itertools import combinations
from math import comb
from random import Random


def subsets(X):
    X = tuple(X)
    for mask in range(1 << len(X)):
        yield frozenset(x for i, x in enumerate(X) if mask >> i & 1)


def connected(A, S):
    if not S:
        return False
    seen = {next(iter(S))}
    todo = list(seen)
    while todo:
        v = todo.pop()
        for w in S - seen:
            if A[v] >> w & 1:
                seen.add(w)
                todo.append(w)
    return seen == S


def path_connected(S, k):
    z = sorted(S)
    return bool(z) and all(y-x <= k for x, y in zip(z, z[1:]))


def path(n, k):
    return [sum(1 << j for j in range(n) if 0 < abs(i-j) <= k) for i in range(n)]


def attach(A, Q):
    n = len(A)
    B = A[:] + [sum(1 << i for i in Q)]
    for i in Q:
        B[i] |= 1 << n
    return B


def saturated(n, k):
    if n <= k+1:
        yield path(n, k)
    else:
        for A in saturated(n-1, k):
            for Q in combinations(range(n-1), k):
                yield attach(A, Q)


def rooted(s, k):
    ans = [0]*(s+1)
    for S in subsets(range(1, s+1)):
        if path_connected(S | {0}, k):
            ans[len(S)] += 1
    return ans


def window_check(m, k, Q):
    Q = frozenset(Q)
    if max(Q)-min(Q) <= k:
        return 0
    lo = min(Q)+1
    hi = lo+k-1
    B = frozenset(range(lo, hi+1))
    T = frozenset(range(m))-Q
    J = sorted(T & B)
    O = Q-B
    a = max(x for x in O if x < lo)
    b = min(x for x in O if x > hi)
    assert len(J) == len(O) >= 2
    bij = dict(zip(J, [a]+sorted(O-{a,b})+[b]))
    compress = {x:i for i,x in enumerate(sorted(T))}
    count = [0]*(len(T)+1)
    images = set()
    A = path(m,k)
    for X in subsets(T-{J[0],J[-1]}):
        S = X | {J[0],J[-1]}
        if not path_connected({compress[x] for x in S},k):
            continue
        count[len(S)] += 1
        if not path_connected(S,k):
            image = (0,S)
        else:
            marks = {bij[x] for x in S & B}
            assert a in marks and b in marks
            def reflect(x):
                if a < x < lo:
                    return a+lo-x
                if hi < x < b:
                    return hi+b-x
                return x
            R = frozenset(marks | {reflect(x) for x in S-B})
            assert len(R) == len(S) and not R & B
            assert not path_connected(R,k)
            assert connected(attach(A,Q),R|{m})
            image = (1,R)
        assert image not in images
        images.add(image)
    target = rooted(len(T)-2,k)
    assert all(count[r+2] >= z for r,z in enumerate(target))
    return sum(count)


def parents(A):
    return [A[i] & ((1<<i)-1) for i in range(len(A))]


def dir_equal(P,k):
    return all((P[i]&~P[v]).bit_count()==min(k,(((1<<i)-1)&~P[v]).bit_count())
               for v in range(len(P)) for i in range(v) if not P[v]>>i&1)


def good(P,S):
    z=0
    for i in sorted(S):
        if z and not P[i]&z:
            return False
        z |= 1<<i
    return bool(S)


def auxiliary(A,k,a,b,v):
    P = parents(A)
    W = (1<<a)|(1<<b)|(1<<v)
    deleted = P[b] | (1<<b)|(1<<v)
    T = [i for i in range(len(A)) if not deleted>>i&1]
    R = [0]*len(A)
    earlier = []
    for i in T:
        actual = P[i]&~deleted
        cap = min(k,len(earlier))
        assert actual.bit_count() <= cap
        if actual.bit_count()<cap:
            assert i>b and A[i]&W
            actual = sum(1<<j for j in earlier[:cap])
        R[i]=actual
        earlier.append(i)
    assert a in T
    count=[0]*(len(T))
    for X in subsets(set(T)-{a}):
        S=X|{a}
        if good(R,S):
            Y=S|{b,v}
            assert connected(A,Y) and not good(P,Y)
            count[len(X)]+=1
    assert all(x>=y for x,y in zip(count,rooted(len(T)-1,k)))
    return sum(count)


def C(n,j):
    return comb(n,j) if n>=j>=0 else 0


def p(n,k,j):
    return sum((-1)**q*comb(j-1,q)*C(n-k*q,j) for q in range(j))


def arm(n,k,r):
    return sum((-1)**q*comb(r,q)*C(n-k*q,r) for q in range(r+1))


def main():
    windows=images=0
    for m in range(4,11):
        for k in range(2,m-1):
            for Q in combinations(range(m),k):
                if Q[-1]-Q[0]>k:
                    images+=window_check(m,k,Q)
                    windows+=1
    rng=Random(7403)
    for _ in range(200):
        m=rng.randrange(10,19);k=rng.randrange(2,m-1)
        Q=sorted(rng.sample(range(m),k))
        if Q[-1]-Q[0]>k:
            images+=window_check(m,k,Q);windows+=1
    print('window parents, image checks:',windows,images,flush=True)
    systems=eqsystems=witnesses=extensions=0
    for n,k in [(7,2),(8,2),(7,3),(8,3),(8,4)]:
        for A in saturated(n,k):
            systems+=1;P=parents(A)
            if not dir_equal(P,k):continue
            eqsystems+=1
            for v in range(n):
                for a,b in combinations([i for i in range(v) if P[v]>>i&1],2):
                    if not A[a]>>b&1:
                        extensions+=auxiliary(A,k,a,b,v);witnesses+=1
    print('systems, directed equality systems, wedges, extensions:',systems,eqsystems,witnesses,extensions,flush=True)
    cases=0
    for k in range(2,10):
        for n in range(k+3,45):
            for j in range(3,n+1):
                D=C(n,j)-C(n-1,j)+p(n-1,k-1,j)-p(n,k,j)
                r=j-3;s=n-k-3
                assert D>=arm(s,k,r)-arm(s,k-1,r)
                cases+=1
    print('universal join gap coefficients:',cases,flush=True)
    print('PASS')

if __name__=='__main__':
    main()
