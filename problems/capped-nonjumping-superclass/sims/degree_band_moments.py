"""Exact small wiring checks for degree-band conflict moments (Agent84)."""
from fractions import Fraction as F
from itertools import combinations
from random import Random


def wiring(q, rng):
    p = list(range(q)); orders = [tuple(p)]; crossings = [None]
    while True:
        choices = [i for i in range(q-1) if p[i] < p[i+1]]
        if not choices: break
        i = rng.choice(choices); crossings.append((p[i], p[i+1]))
        p[i], p[i+1] = p[i+1], p[i]; orders.append(tuple(p))
    return orders, crossings


def trap(orders, crossings, S, mark):
    j, gap = mark; order = orders[j]
    below = [w for w in order[:gap] if w in S]
    above = [w for w in order[gap:] if w in S]
    b = below[-1] if below else -1
    t = above[0] if above else -1
    events = [i for i, pair in enumerate(crossings) if i and
              set(pair) <= S and (b in pair or t in pair)]
    L = max((i for i in events if i <= j), default=0)
    R = min((i for i in events if i > j), default=len(orders))
    return (b,t,L,R), len(above)


def feature(orders, crossings, T):
    b,t,L,R = T
    D = {w for w in (b,t) if w >= 0}
    for i in (L,R):
        if 0 < i < len(orders): D.update(crossings[i])
    K = set()
    for O in orders[L:R]:
        lo = O.index(b)+1 if b >= 0 else 0
        hi = O.index(t) if t >= 0 else len(O)
        assert lo <= hi
        K.update(O[lo:hi])
    assert len(D) <= 4 and not D & K
    return frozenset(D), frozenset(K)


def run(q, rng):
    O,C = wiring(q,rng); U = frozenset(range(q))
    subsets = [frozenset(s) for i in range(q+1) for s in combinations(U,i)]
    marks = [(j,g) for j in range(len(O)) for g in range(q+1)]
    seen = {}; ball_checks = 0
    centers = [frozenset(w for w in U if rng.randrange(2)) for _ in range(8)]
    for S in subsets:
        local = {}
        for x in marks:
            T,d = trap(O,C,S,x)
            if T not in seen: seen[T] = x
            local.setdefault(T,x)
            D,K = feature(O,C,T)
            assert D <= S and not K & S
            b,t,L,R = T
            for e in (L,R):
                if 0 < e < len(O):
                    # At a crossing of consecutive full wires, the number
                    # strictly above in the sample excludes the two incident wires.
                    a,z = C[e]; assert a in S and z in S
                    order = O[e-1]; pos = max(order.index(a),order.index(z))
                    h = sum(w in S for w in order[pos+1:])
                    assert h <= d <= h+2
        for center in centers:
            zero_vertices = 0
            vertex_dist = {}
            for e in range(1,len(O)):
                a,z = C[e]
                if not {a,z} <= S: continue
                order = O[e-1]; pos = max(order.index(a),order.index(z))
                A = set(order[pos+1:]) & S
                mismatch = len((A ^ (center & S)) - {a,z})
                vertex_dist[e] = mismatch
                zero_vertices += mismatch == 0
            # The sampled sign cell for an arbitrary (possibly unrealized)
            # reference pattern has at most |S| vertices.
            assert zero_vertices <= len(S)
            for T,(j,g) in local.items():
                d = len((set(O[j][g:]) ^ center) & S)
                for e in T[2:]:
                    if 0 < e < len(O):
                        assert vertex_dist[e] <= d <= vertex_dist[e]+2
                        ball_checks += 1
    checks = 0
    for T,x in seen.items():
        D,K = feature(O,C,T)
        j,g = x; A = set(O[j][g:]); d = len(A)
        for S in subsets:
            actual,depth = trap(O,C,S,x)
            expected = D <= S and not (K & S)
            assert (actual == T) == expected
            checks += 1
        for t in (F(1,2),F(1,3),F(1)):
            prob = t**len(D)*(1-t)**len(K)
            exact = moment = second = F(0)
            for S in subsets:
                if not D <= S or K & S: continue
                wt = t**len(S)*(1-t)**(q-len(S))
                h = len(A & S)
                exact += wt; moment += wt*h; second += wt*h*h
            assert prob == exact
            if prob:
                u = len(A & D); v = len(A-D-K)
                mu = u+t*v
                assert moment == prob*mu
                assert second == prob*(mu*mu+v*t*(1-t))
                assert abs(mu-t*d) <= 4+t*len(K)
                assert v*t*(1-t) <= t*q
    return checks,len(seen),ball_checks

if __name__ == '__main__':
    rng=Random(84065); tests=features=balls=0
    for q in range(1,7):
        for _ in range(20):
            c,f,b=run(q,rng); tests+=c; features+=f; balls+=b
    print(f'PASS: 120 wirings, {features} trapezoids, {tests} exact feature/sample equivalences and 3 probability/conditional-moment checks per trapezoid; {balls} sign-ball vertex checks')
