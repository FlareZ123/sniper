"""Finite diagnostics for the all-order constructions in Agent96's review.
Run python check_fixed_order96.py [max_n]; no external dependencies.
The theorem is analytic, not inferred from this finite diagnostic.
"""
import itertools
import sys


def edge(u, v):
    assert u != v
    return tuple(sorted((u, v)))


def clique(vertices):
    return set(itertools.combinations(vertices, 2))


def cycle(seq):
    assert len(seq) >= 3 and len(set(seq)) == len(seq)
    return {edge(u, v) for u, v in zip(seq, seq[1:] + seq[:1])}


def construct(n, r):
    assert 2 <= r < n and n*r % 2 == 0
    q = r-1
    a = min(q, n//2)
    b = n-a
    A, B = list(range(a)), list(range(a,n))
    if r == 2:
        H = cycle([A[0]] + B)
        F = H.copy()
    elif n >= 2*q:
        t = b-a
        H = cycle([v for i in range(a) for v in (A[i], B[i])] + B[a:])
        # The large-cluster internal edges of H form one length-t path,
        # running through B[a-1],...,B[b-1].
        L = {edge(B[i], B[(i+j)%b]) for i in range(b)
             for j in range(1, t//2+1)}
        if t % 2:
            assert b % 2 == 0
            if t == 1:
                remain = [v for v in B if v not in (B[a-1], B[a])]
                L = {edge(B[a-1],B[a])} | {edge(u,v) for u,v in zip(remain[::2],remain[1::2])}
            else:
                L |= {edge(B[i],B[i+b//2]) for i in range(b//2)}
        F = clique(A) | (clique(B)-L) | H
    elif n % 2 == 0:
        s = r-a+1
        C = {edge(A[i], B[(i+j)%a]) for i in range(a) for j in range(s)}
        H = cycle([v for i in range(a) for v in (B[i],A[i])])
        F = clique(A) | clique(B) | C
    else:
        d = 2*a-r
        assert d % 2 == 0 and d+2 <= a
        star = B[-1]
        L = {edge(A[i],B[(i+j)%a]) for i in range(a) for j in range(2,d+2)}
        for i in range(d):
            L.remove(edge(A[i],B[i+2]))
            L.add(edge(A[i],star))
        L |= {edge(B[i],B[i+1]) for i in range(2,d+2,2)}
        F = clique(list(range(n))) - L
        H = cycle([v for i in range(a) for v in (B[i],A[i])] + [star])
    return a, F, H


def check(n,r):
    a,F,H = construct(n,r)
    def crossing(e): return e[0] < a <= e[1]
    def degree(G):
        deg=[0]*n
        for u,v in G:
            assert 0<=u<v<n
            deg[u]+=1; deg[v]+=1
        return deg
    assert degree(F) == [r]*n
    assert degree(H) == [2]*n and H <= F
    assert sum(map(crossing,H)) == 2*a
    assert sum(map(crossing,F)) == a*(r-a+1)
    # This crosses lower bound follows from r-degree and at most a-1
    # neighbors on the small side; r=2 also has a=1.
    # Scale epsilon=1/D, delta=1/D^2, D>1; all triangle slack positive.
    # The base objective is monotonic in the number of crossing edges.
    D=n+1
    def w(e): return (D*D if crossing(e) else D)+(e not in F)
    if n<=12:
        for u,v,z in itertools.combinations(range(n),3):
            x,y,t=w(edge(u,v)),w(edge(v,z)),w(edge(z,u))
            assert 2*max(x,y,t)<x+y+t
    assert sum(w(e) for e in H)>=2*a*D*D


if __name__ == '__main__':
    count=0
    for n in range(3,int(sys.argv[1]) + 1 if len(sys.argv)>1 else 121):
        for r in range(2,n):
            if n*r%2==0:
                check(n,r)
                count+=1
    print(f'PASS: {count} admissible (n,r) pairs')
