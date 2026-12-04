#!/usr/bin/env python3
"""Independent exact finite/symbolic certificate for mixed reciprocal Rado P5.1.

Uses only supports with at most three distinct input denominators and explicit
sets of coordinate pairs for additive forcing. No imports from author code.
"""
from fractions import Fraction as F

MOD = 60
# k: (affine offset/constant limit, least eventual threshold)
PARAMS = {2: (18, 6), 3: (18, 6), 4: (10, 8), 5: (10, 10), 6: (12, 12)}


def unsat(k, V, edges, max_slope):
    """Exhaustive color branching; V contains coordinate pairs (a,b)."""
    edges = sorted(edges, key=lambda e: (len(e), tuple(sorted(e))))
    nodes = 0

    def impossible(R, B):
        nonlocal nodes
        nodes += 1
        while True:
            old = len(R), len(B)
            for e in edges:
                if e & R:
                    continue
                u = e - B
                if not u:
                    return True
                if len(u) == 1:
                    R.update(u)
            sums = [{(0, 0)}]
            for _ in range(k):
                sums.append({(a+c, b+d) for a,b in sums[-1] for c,d in R
                             if a+c <= max_slope})
            if sums[k] & R:
                return True
            B.update(sums[k] & V)
            for m in range(1, k+1):
                for a,b in R:
                    for c,d in sums[k-m]:
                        if a >= c and (a-c) % m == 0 and (b-d) % m == 0:
                            w = ((a-c)//m, (b-d)//m)
                            if w in V:
                                B.add(w)
            if R & B:
                return True
            if old == (len(R), len(B)):
                break
        best = None
        for e in edges:
            if e & R:
                continue
            u = e - B
            if not u:
                return True
            if best is None or len(u) < len(best):
                best = u
            if len(best) == 2:
                break
        if best is None:
            return False  # all remaining vertices can be blue
        v = min(best)
        return impossible(R | {v}, B.copy()) and impossible(R.copy(), B | {v})

    return impossible(set(), set()), nodes


def symbolic(k, D):
    V = {(0,b) for b in range(1,D+1)} | {
        (a,b) for a in range(1,k+2) for b in range(-D,D+1)
        if a < k+1 or b <= 0}
    edges = [set() for _ in range(MOD)]

    def emit(y, z, s, X, Y, alpha, beta):
        a,u = X; b,v = Y
        assert X in V and Y in V and alpha > 0 and beta >= 0
        assert beta or X == Y
        assert alpha*a+beta*b == 1 and alpha*u+beta*v == -s
        assert alpha+beta+F(s,z) == F(1,y)
        if (alpha*a*MOD).denominator != 1 or (beta*b*MOD).denominator != 1:
            return
        e = frozenset({(0,y), X, Y} | ({(0,z)} if s else set()))
        assert e <= V
        for r in range(MOD):
            if (alpha*(a*r+u)).denominator == 1 and (beta*(b*r+v)).denominator == 1:
                edges[r].add(e)

    for y in range(1,k+2):
        # s copies of one constant z, or no constant input.
        opts = [(y+1,0)] + [(z,s) for z in range(y+1,D+1)
                  for s in range(1, min(6,z//y)+1)
                  if F(1,y)-F(s,z) >= F(1,k+1)]
        for z,s in opts:
            R = F(1,y)-F(s,z); c = 1/R
            if c.denominator == 1:
                X = (int(c),-int(c)*s)
                if X in V:
                    emit(y,z,s,X,X,R,F(0))
            for a in range(1,k+2):
                for b in range(a,k+2):
                    if a == b:
                        if c != a:
                            continue
                        for u in range(-D,-a*s):
                            for v in range(-a*s+1,D+1):
                                X,Y = (a,u),(b,v)
                                if X in V and Y in V:
                                    alpha = F(v+a*s,a*(v-u))
                                    emit(y,z,s,X,Y,alpha,R-alpha)
                    elif a < c < b:
                        alpha = (b*R-1)/(b-a); beta = R-alpha
                        if (alpha*a*MOD).denominator != 1 or (beta*b*MOD).denominator != 1:
                            continue
                        for u in range(-D,D+1):
                            v = (-s-alpha*u)/beta
                            if v.denominator == 1:
                                X,Y = (a,u),(b,int(v))
                                if X in V and Y in V:
                                    emit(y,z,s,X,Y,alpha,beta)
    count = 0
    for r,E in enumerate(edges):
        ok,nodes = unsat(k,V,E,k+1)
        assert ok, (k,D,r)
        count += nodes
    print('symbolic',k,'D',D,'vertices',len(V),'edge range',min(map(len,edges)),
          max(map(len,edges)),'residues',len(edges),'nodes',count,flush=True)


def finite(k,l):
    N = (k+1)*l; V = {(0,x) for x in range(1,N+1)}; E = set()
    for y in range(1,k+2):
        opts = [(y+1,0)] + [(z,s) for z in range(y+1,N+1)
                    for s in range(1,min(l-1,(z-1)//y)+1)]
        for z,s in opts:
            rn,rd,t = z-s*y,y*z,l-s  # positive residual rn/rd, t inputs left
            if rn*N < t*rd or rn*(y+1) > t*rd:
                continue
            def emit(X,Y,m):
                assert y < X <= Y <= N and 0 < m <= t
                assert F(s,z)+F(m,X)+F(t-m,Y) == F(1,y)
                E.add(frozenset({(0,y),(0,X),(0,Y)} | ({(0,z)} if s else set())))
            if t*rd % rn == 0:
                x = t*rd//rn
                if y < x <= N:
                    emit(x,x,t)
            for X in range(y+1,min(N,t*rd//rn)+1):
                if X*rn >= t*rd:
                    break
                for Y in range(max(X+1,t*rd//rn+1),N+1):
                    num,den = X*(rn*Y-t*rd),rd*(Y-X)
                    if 0 < num < t*den and num % den == 0:
                        emit(X,Y,num//den)
    ok,nodes = unsat(k,V,E,0)
    assert ok, (k,l)
    return nodes,len(E)


if __name__ == '__main__':
    for k,(D,L) in PARAMS.items():
        symbolic(k,D)
        stats = [finite(k,l) for l in range(L,D+1)]
        print('finite',k,'range',L,D,'instances',len(stats),'nodes',
              sum(n for n,e in stats),'edges',sum(e for n,e in stats),flush=True)
    print('PASS: all 300 symbolic residue systems and all finite bridge cases')
