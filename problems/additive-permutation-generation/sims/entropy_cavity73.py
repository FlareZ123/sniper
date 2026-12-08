"""Exact small checks for the entropy-slack cavity proof; stdlib only."""
from fractions import Fraction as Q
from itertools import combinations, product
from math import factorial


def matchings(edges, used=frozenset(), start=0):
    yield ()
    for i in range(start, len(edges)):
        if not (used & edges[i]):
            for tail in matchings(edges, used | edges[i], i + 1):
                yield (i,) + tail


def main():
    # Affine transversal triples: three tagged copies of Z/3Z.
    n, k = 3, 3
    V = frozenset(range(k*n))
    E = [frozenset((i, n+j, 2*n+(i+j)%n)) for i in range(n) for j in range(n)]
    assert all(len(e & f) <= 1 for e, f in combinations(E, 2))
    w = Q(1,n)
    assert all(sum(w for e in E if v in e) == 1 for v in V)
    drift_checks = cavity_checks = augment_checks = bad_checks = 0
    for d in range(3):
        for deleted in combinations(V,d):
            R = V-set(deleted)
            F = [e for e in E if e <= R]
            W = len(F)*w
            if W:
                deg = {v:sum(w for e in F if v in e) for v in R}
                for v in R:
                    direct = sum(w*sum(w for f in F if v in f and f & e)
                                 for e in F if v not in e)/W
                    formula = sum(w*sum(deg[u]-w for u in f-{v})
                                  for f in F if v in f)/W
                    assert direct == formula
                    drift_checks += 1
            for s in (Q(1,4),Q(1),Q(4),Q(16)):
                J = [(frozenset().union(*(F[i] for i in h)), (s*w)**len(h))
                     for h in matchings(F)]
                Z = sum(a for _,a in J)
                for v in R:
                    Z0 = sum(a for U,a in J if v not in U)
                    rhs = 1+s*sum(w*sum(a for U,a in J if not (U & e))/Z0
                                   for e in F if v in e)
                    assert Z/Z0 == rhs
                    cavity_checks += 1
            N = len(R)
            # Exact auxiliary weights, pair weights, and completion count identity.
            for m in range(N//k+1):
                b = N-k*m
                tau = Q(k*m,N)
                p = 1-tau
                if not b:
                    continue
                pools = [tuple(range(k*n+j*b,k*n+(j+1)*b)) for j in range(k-1)]
                aux = [(e,tau*w) for e in F if tau]
                aux += [(frozenset((v,)+a),p/Q(b**(k-1))) for v in R for a in product(*pools)]
                A = R | frozenset(x for pool in pools for x in pool)
                assert len(A)==k*(m+b)
                deg = {v:sum(a for e,a in aux if v in e) for v in A}
                assert all(x<=1 for x in deg.values())
                assert all(deg[v]==1 for pool in pools for v in pool)
                def pair(u,v):
                    return sum(a for e,a in aux if u in e and v in e)
                assert all(pair(u,v)==Q(1,N) for u in R for pool in pools for v in pool)
                assert all(pair(u,v)==Q(1,b) for u in pools[0] for v in pools[1])
                # Explicit completion of every feasible real matching; bad-root weight bound.
                for h in matchings(F):
                    if len(h)!=m:
                        continue
                    U=frozenset().union(*(F[i] for i in h))
                    H=[F[i] for i in h]+[frozenset((v,)+a) for v,a in zip(sorted(R-U),zip(*pools))]
                    assert len(H)==m+b and frozenset().union(*H)==A
                    assert sum(len(e) for e in H)==len(A)
                    pair_budget=sum(pair(u,v) for f in H for u,v in combinations(f,2))
                    bad=sum(k*a for e,a in aux if any(len(e&f)>=2 for f in H))
                    assert bad<=k*pair_budget
                    assert factorial(b)**(k-1)*(p/Q(b**(k-1)))**b > 0
                    bad_checks += 1
                augment_checks += 1
    print('PASS:',drift_checks,'drift identities,',cavity_checks,'cavity identities,',
          augment_checks,'auxiliary degree/pair checks,',bad_checks,'bad-weight budgets')

if __name__=='__main__':
    main()
