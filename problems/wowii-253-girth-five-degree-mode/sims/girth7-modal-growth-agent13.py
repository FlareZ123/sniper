"""Exact construction checks; no numerical assumptions in the proof."""
from collections import Counter, deque
from math import isqrt

def prime(p):
    return p >= 2 and all(p % d for d in range(2, isqrt(p) + 1))

def interval(a, l, L):
    return {(a + i) % L for i in range(l)}

def patterns(q):
    assert q >= 7 and q % 2 == 1
    L = q - 1
    removed = {}
    for ell in range(L // 2):
        removed[ell] = {0, 1}
        removed[L - ell] = {ell, (ell + 1) % L}
    removed[L // 2] = {0, L // 2}
    P = [frozenset({0} | {a + 1 for a in interval(i, ell, L)})
         for ell in range(L + 1) for i in range(L) if i not in removed[ell]]
    assert len(P) == q * (q - 3)
    assert Counter(map(len, P)) == Counter({r: q - 3 for r in range(1, q + 1)})
    assert Counter(a for A in P for a in A) == Counter({0: q*(q-3), **{a:q*(q-3)//2 for a in range(1,q)}})
    return P

def explicit(q):
    P = patterns(q)
    c = next(c for c in range(1,q) if pow(c,(q-1)//2,q)==q-1)
    # F_q^2 element (u,v), norm u^2-c*v^2.  omega=1+sqrt(c), trace 2.
    special = [(0,0),(1,0),(1,1),(2 % q,1)]
    xs = [(u,v) for u in range(q) for v in range(q)]
    unused = iter(x for x in xs if x not in special)
    A = {}
    full = iter(special)
    for a in P:
        x = next(full,None) if len(a)==q else None
        if x is None: x = next(unused)
        A[x] = a
    assert len(A)==len(P) and all(A[x]==set(range(q)) for x in special)
    def N(x):
        u,v=x; return (u*u-c*v*v)%q
    by_slope = {a:[x for x in A if a in A[x]] for a in range(q)}
    def neighbors(v):
        side,t,u,y,z,w = v
        if side==0:
            x=(t,u)
            for a in A[x]:
                yield (1,a,0,(y-a*t)%q,(z-a*u)%q,(w-a*N(x))%q)
        else:
            a=t
            for x in by_slope[a]:
                yield (0,*x,(y+a*x[0])%q,(z+a*x[1])%q,(w+a*N(x))%q)
    roots=[(0,*x,0,0,0) for x in A]+[(1,a,0,0,0,0) for a in range(q)]
    for root in roots:
        seen={root}
        frontier=[(root,None)]
        for _ in range(3):
            new=[]
            for v,par in frontier:
                for w in neighbors(v):
                    if w==par:continue
                    assert w not in seen,(q,root,v,w)
                    seen.add(w);new.append((w,v))
            frontier=new
    if q==7:
        root=roots[0]; seen={root}; Q=deque([root])
        while Q:
            v=Q.popleft()
            for w in neighbors(v):
                if w not in seen:seen.add(w);Q.append(w)
        assert len(seen)==(len(A)+q)*q**3
    mode=q*(q-3)//2
    freq=Counter()
    for a in A.values():freq[len(a)]+=q**3
    for a,x in by_slope.items():freq[len(x)]+=q**3
    assert freq[mode]==(q-1)*q**3 and all(freq[mode]>v for d,v in freq.items() if d!=mode)
    assert len(A)*q**3//max(map(len,by_slope.values()))==q**3
    assert q**4//max(map(len,A.values()))==q**3
    print(f'q={q}: n={(len(A)+q)*q**3}, k={2*q**3}, unique mode={mode}, {len(roots)} radius-three orbit checks')

if __name__=='__main__':
    for q in range(7,150):
        if prime(q):patterns(q)
    for q in (7,11,13):explicit(q)
    from fractions import Fraction
    for L in range(1,301):
        assert sum(Fraction(j*(L-j+1),L) for j in range(1,L+1))==Fraction((L+1)*(L+2),6)
    print('PASS: all prime pattern checks, 3 exact graph families, 300 slot identities')
