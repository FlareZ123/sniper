"""Exact integer diagnostics for the compact-pressure generator proof.

Uses the A11 rational unit-degree weights. Exhaustively sums the finite
stationary law at rational t, clearing all denominators. These checks do
not establish convergence or the asymptotic chaos moment bound.
"""
from collections import defaultdict
from planted_hole30 import instance


def enumerate_matchings(n, edges, weights):
    rows = defaultdict(list)
    for i, e in enumerate(edges):
        rows[e[0] % n].append(i)
    def go(a, mask, J, prod):
        if a == n:
            yield mask, J, prod
            return
        yield from go(a+1, mask, J, prod)
        for i in rows[a]:
            emask = masks[i]
            if not mask & emask:
                yield from go(a+1, mask | emask, J+(i,), prod*weights[i])
    masks = [sum(1 << v for v in e) for e in edges]
    yield from go(0, 0, (), 1)


def check(r, a, b):
    n, den, E, V = instance(r)
    index = {v: i for i,v in enumerate(V)}
    edges = [tuple(sorted(index[v] for v in e)) for e in E]
    weights = list(E.values())
    masks = [sum(1 << v for v in e) for e in edges]
    q = a+b
    D = b**3*den
    births = [a*q*q*w for w in weights]
    Z = dsum = qsum = csum = lcsum = jumps = states = 0
    lsum = [0]*(3*n)
    def stats(x):
        T = [0]*(3*n)
        H = [0]*(3*n)
        Q = C = 0
        for (u,v,w), z in zip(edges, weights):
            xu,xv,xw = x[u],x[v],x[w]
            T[u] += z*(xv+xw)
            T[v] += z*(xu+xw)
            T[w] += z*(xu+xv)
            H[u] += z*xv*xw
            H[v] += z*xu*xw
            H[w] += z*xu*xv
            Q += z*(xu*xv+xu*xw+xv*xw)
            C += z*xu*xv*xw
        return T,H,Q,C
    for mask, J, prod in enumerate_matchings(n, edges, weights):
        m = len(J)
        mass = (a*q*q)**m*prod*D**(n-m)
        x = [-b if mask >> v & 1 else a for v in range(3*n)]
        T,H,Q,C = stats(x)
        assert sum(x[v]*T[v] for v in range(3*n)) == 2*Q
        assert sum(H) == Q
        assert sum(x[v]*H[v] for v in range(3*n)) == 3*C
        LX = [0]*(3*n)
        LC = 0
        moves = [(i,1,D) for i in J]
        moves += [(i,-1,births[i]) for i in range(len(edges)) if not mask & masks[i]]
        for i, sign, rate in moves:
            e = edges[i]
            for v in e:
                LX[v] += sign*q*rate
            jump = sign*q*sum(H[v] for v in e) + q*q*weights[i]*sum(x[v] for v in e) + sign*q**3*weights[i]
            LC += rate*jump
            # Independently recompute the polynomial after each jump for n=5,
            # and periodically for n=7, to check the linear-hypergraph identity.
            if r == 2 or (states % 97 == 0):
                xx = x[:]
                for v in e:
                    xx[v] += sign*q
                assert stats(xx)[3]-C == jump
                jumps += 1
        for v in range(3*n):
            assert LX[v] == (-b*b*den*q*x[v] - a*b*b*T[v]
                             - a*b*(x[v]*T[v]+H[v]) - a*x[v]*H[v])
            lsum[v] += mass*LX[v]
        lcsum += mass*LC
        Z += mass
        dsum += mass*(q*m-n*a)
        qsum += mass*Q
        csum += mass*C
        states += 1
    assert Z > 0 and not any(lsum) and lcsum == 0
    assert (q+2*a)*den*b*b*dsum == a*(b*qsum+csum)
    return states, jumps


if __name__ == '__main__':
    for r in (2,3):
        for a,b in ((1,2),(2,1),(4,1)):
            states,jumps = check(r,a,b)
            print('n=%d t=%d/%d: %d states, %d independent cubic jumps: PASS'
                  % (2*r+1,a,a+b,states,jumps), flush=True)
