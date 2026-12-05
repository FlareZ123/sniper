#!/usr/bin/env python3
"""Exact coefficient/limiting Pareto DP for bounded-deficit terminal grammars.
Uses the pinned Agent45 p<=8 ear census (terminal_deficit_678.py).
Each dictionary maps (D, total atomic paths, active-tail flag) to a Pareto frontier of
(U,V,Z,F,E,K,U-E,V-E) with one grammar witness. All internal probabilities are exact dyadic integers at scale 2^128.
"""
from collections import Counter, defaultdict
from fractions import Fraction as Q
import terminal_deficit_678 as ear

BITS = 128
ONE = 1 << BITS
ZERO = 0
FULL = False
EMPTY = (ONE, ONE, ONE, ZERO, ONE)
RAW = defaultdict(list)


def flood(adj, mask, seeds):
    seen = seeds
    front = seeds
    while front:
        bit = front & -front
        front ^= bit
        new = adj[bit.bit_length() - 1] & mask & ~seen
        seen |= new
        front |= new
    return seen == mask


def atom_state(adj):
    r = len(adj) - 2
    count = [0] * 4
    for s in range(1 << r):
        for k, (roots, seeds) in enumerate(((1, 1), (2, 2), (3, 3), (3, 1))):
            count[k] += flood(adj, (s << 2) | roots, seeds)
    counts = count + [1]
    if FULL:
        j = sum(flood(adj, s << 2, (s & -s) << 2) for s in range(1,1<<r))
        counts += [j-r,count[0]-1,count[1]-1]
    return tuple(x << (BITS-r) for x in counts)


def adjacency(edges):
    adj = [0] * (1 + max(max(a, b) for a, b in edges))
    for a, b in edges:
        assert a != b and not adj[a] >> b & 1
        adj[a] |= 1 << b
        adj[b] |= 1 << a
    return adj


def expanded_edges(edges, lengths):
    n = 1 + max(max(a, b) for a, b in edges)
    out = []
    for (a, b), l in zip(edges, lengths):
        for _ in range(l - 1):
            out.append((a, n))
            a = n
            n += 1
        out.append((a, b))
    return out


def atom_tables(Mmax, Dmax=8):
    """All positive atoms with r<=Mmax, grouped by (r,D,p)."""
    out = [defaultdict(dict) for _ in range(Mmax + 1)]
    count = Counter()

    def add(d, p, adj, label):
        r = len(adj) - 2
        assert r <= Mmax and not (adj[0] & 2)
        state = atom_state(adj)
        put(out[r][d, p, 0], state, ('atom', d, p, label))
        count[d, p, r] += 1
        if not FULL and d == 8:
            RAW[d,p,r].append((state,label))

    # D=3: Wheatstone. D=4: two series cycles sharing a vertex or connected.
    diamond = [(0, 2), (0, 3), (1, 2), (1, 3), (2, 3)]
    if Dmax >= 3:
        for r in range(2, Mmax + 1):
            for ls in ear.comp(r - 2 + 5, 5):
                add(3, 4, adjacency(expanded_edges(diamond, ls)), ('diamond', ls))
    if Dmax >= 4 and not (FULL and Dmax == 6):
        # Suppressed skeleton: two parallel arms on each side of the junction.
        for connector in (0, 1):
            base = [(0, 2), (0, 2), (1, 2 + connector), (1, 2 + connector)]
            if connector:
                base.append((2, 3))
            b = 1 + connector
            for r in range(3 + connector, Mmax + 1):
                for ls in ear.comp(r - b + len(base), len(base)):
                    if ls[0] > ls[1] or ls[2] > ls[3]:
                        continue
                    if ls[0] + ls[1] < 3 or ls[2] + ls[3] < 3:
                        continue
                    add(4, 4, adjacency(expanded_edges(base, ls)), ('series', connector, ls))
    if Dmax >= 6:
        for p, d, a in ear.census():
            if d > Dmax or sum(a[0]) < 2 or sum(a[1]) < 2:
                continue
            es = ear.edges_of(a)
            n, m = len(a), len(es)
            rmin = n - 2 + sum(mult if e == (0, 1) else mult - 1 for e, mult in Counter(es).items())
            for r in range(rmin, Mmax + 1):
                for ls in ear.comp(r - (n - 2) + m, m):
                    if any(es[k] == es[k-1] and ls[k] < ls[k-1] for k in range(1, m)):
                        continue
                    if any(e == (0, 1) and l == 1 for e, l in zip(es, ls)):
                        continue
                    direct = [e for e, l in zip(es, ls) if l == 1]
                    if len(set(direct)) != len(direct):
                        continue
                    add(d, p, ear.subdiv(a, ls), ('ear', es, ls))
    print('atom subdivision cases', sum(count.values()), 'frontier records', sum(len(f) for t in out for f in t.values()), flush=True)
    for k in sorted(count):
        d, p, r = k
        print('atom', k, count[k], 'frontier', len(out[r][d, p, 0]), flush=True)
    return out


def dominates(a, b):
    return a[0]>=b[0] and a[1]>=b[1] and a[2]>=b[2] and a[3]>=b[3] and a[4]>=b[4] and (not FULL or a[5]>=b[5] and a[6]>=b[6] and a[7]>=b[7])


def put(front, state, witness):
    """Coordinatewise Pareto pruning: no statistic used negatively by any parent."""
    if state in front or any(dominates(old, state) for old in front):
        return
    for old in list(front):
        if dominates(state, old):
            del front[old]
    front[state] = witness


def merge_into(dst, src):
    for k, f in src.items():
        for a, witness in f.items():
            put(dst[k], a, witness)


def parallel(a, b):
    u, v, z, f, e = a[:5]
    U, V, Z, F, E = b[:5]
    raw = (u*U, v*V, z*Z, f*(Z-F)+z*F, e*E)
    if FULL:
        k,l,h = a[5:]
        K,L,H = b[5:]
        raw += (k*E+e*K, l*U+e*L, h*V+e*H)
    assert all(not (x & (ONE-1)) for x in raw)
    return tuple(x >> BITS for x in raw)


def tail(a, side):
    u, v, z, f, e = a[:5]
    if side == 0:
        u,v=v,u
    raw = (u+f, e+v, u+z, f, e)
    if FULL:
        k,l,h = a[5:]
        if side == 0:
            l,h=h,l
        raw += (k+h, l+f, v)
    assert all(x % 2 == 0 for x in raw)
    ans = tuple(x // 2 for x in raw)
    if side == 0:
        ans = (ans[1], ans[0], ans[2], ans[3], ans[4]) + ((ans[5],ans[7],ans[6]) if FULL else ())
    return ans


def tail_table(src):
    out = defaultdict(dict)
    for k, f in src.items():
        for a, witness in f.items():
            for side in (0, 1):
                put(out[k[:2]+(1,)], tail(a, side), ('tail', side, witness))
    return out


def join_tables(dst, a, b, Dmax, Pmax=8):
    for (d, p, t), af in a.items():
        for (D, P, T), bf in b.items():
            if d+D > Dmax or p+P > Pmax:
                continue
            for x, wx in af.items():
                for y, wy in bf.items():
                    put(dst[d+D, p+P, t|T], parallel(x, y), ('parallel', wx, wy))


def root_table(aggregates, direct, empty=False):
    out = defaultdict(dict)
    for k, f in aggregates.items():
        for a, witness in f.items():
            u, v, z, F, E = a[:5]
            m = int(empty and not direct)
            den = 1 << m
            assert all(x%den == 0 for x in (z-F,E))
            base=(u,v,z,z if direct else z-(z-F)//den,E//den)
            inf=(u,v,z,z,ZERO)
            if FULL:
                K,L,H=a[5:]
                assert K%den == 0
                base+=(K//den,L+E-E//den,H+E-E//den)
                inf+=(ZERO,u,v)
            put(out[k], base, ('node', direct, m, witness))
            if FULL or not direct:
                put(out[k], inf, ('node', direct, 'inf', witness))
    return out


def compute(Mmax, Dmax=8):
    atoms = atom_tables(Mmax, Dmax)
    aggregates = [defaultdict(dict) for _ in range(Mmax+1)]
    branches = [defaultdict(dict) for _ in range(Mmax+1)]
    direct = [defaultdict(dict) for _ in range(Mmax+1)]
    missing = [defaultdict(dict) for _ in range(Mmax+1)]
    aggregates[0][0,0,0][EMPTY+((ZERO,ZERO,ZERO) if FULL else ())] = ('empty',)
    direct[0] = root_table(aggregates[0], 1, True)
    for m in range(1,Mmax+1):
        missing[m] = root_table(aggregates[m-1], 0, m == 1)
        mtails = tail_table(missing[m])
        # At a direct root, its single tail-child cannot itself have a direct edge
        # in a compressed grammar. Multiple active children always have smaller cost.
        multi = defaultdict(dict)
        for k in range(1,m):
            join_tables(multi, branches[k], aggregates[m-k], Dmax)
        allowed = defaultdict(dict)
        for t in (multi, atoms[m], mtails):
            merge_into(allowed, t)
        direct[m] = root_table(allowed, 1)
        dtails = tail_table(direct[m])
        for t in (atoms[m], mtails, dtails):
            merge_into(branches[m], t)
        for t in (multi, branches[m]):
            merge_into(aggregates[m], t)
        print('marker',m,'missing',sum(map(len,missing[m].values())), 'direct',sum(map(len,direct[m].values())), 'aggregate',sum(map(len,aggregates[m].values())),flush=True)
    return direct, missing, aggregates


def score_state(a, s, direct, m):
    u,v,z,f,e=a[:5]
    if not FULL:
        return Q(u+z,ONE)+Q(v,ONE*(1<<s))
    k,l,h=a[5:]
    den=1<<m
    assert all(x%den == 0 for x in (z-f,e,k))
    F=z if direct else z-(z-f)//den
    return Q((1<<s)*(u+F)+v+(k+6*e)//den,ONE)


def optimum(dp, D, delta, s, m, finite_only=False, tailflag=None):
    direct,missing,aggregates=dp
    best=None
    for M in range(len(direct)):
        P=M-delta-1
        if P<0:continue
        # Already expanded direct root states: choose the extra root group >=m.
        for table,d in ((direct[M],1),(missing[M],0)):
            for t in (0,1):
                if tailflag is not None and t!=tailflag:continue
                for a,wit in table.get((D,P,t),{}).items():
                    # Root may have been given a coefficient corner at min 0/1
                    # or inf. Multiplication by a further group of m twins is exact.
                    if finite_only and not a[4]:continue
                    val=score_state(a,s,d,m)
                    if best is None or val>best[0]:best=val,a,wit
    return best

def literal_check():
    from upper_endpoints_agent73 import adjacency, connected_count, simple_cycles, twins, subdiv
    base=[(0,2),(0,3),(0,4),(1,3),(1,4),(2,3),(2,4)]
    for C in range(6,13):
        m=C-4
        e=base[:];twins(e,0,1,5,m);e += [(0,C+1),(0,C+2),(C+1,C+2)]
        g=adjacency(C+3,e)
        assert connected_count(g)==71*2**m+C-3
        assert simple_cycles(g)==C*(C+1)//2+C-6
        e=base[:];e=subdiv(e,e.index((0,3)),5);e=subdiv(e,e.index((0,4)),6)
        twins(e,0,1,7,m);g=adjacency(C+3,e)
        assert connected_count(g)==74*2**m+C-2
        assert simple_cycles(g)==C*(C+1)//2+C-7
        e=[];twins(e,0,1,2,C-2);e += [(2,3),(4,5)]
        e += [(0,z) for z in range(C,C+3)];g=adjacency(C+3,e)
        assert connected_count(g)==17*2**(C-2)+C-5
        assert simple_cycles(g)==C*(C+1)//2+C-5
    print('21 literal whole-graph comparisons PASS')


def check_limiting():
    dp=compute(8,8)
    expected={
        0:['3'],3:['21/8','5/2','9/4'],4:['5/2','17/8'],
        6:['17/8','17/8','17/8','17/8','33/16'],
        7:['65/32','31/16','31/16','59/32'],
        8:['37/16','71/32','71/32','135/64']}
    for d,vals in expected.items():
        for s in range(5):
            best=optimum(dp,d,-s-1,s,0)
            active=optimum(dp,d,-s-1,s,0,tailflag=1)
            if s>=len(vals):
                assert best is None
                continue
            val,a,wit=best
            assert val==Q(vals[s])
            print('LIMIT',d,-s-1,'w',Q(1,1<<s),'score',val,'active',active[0] if active else None,'witness',wit,flush=True)
            if d==8 and s==0:assert active[0]==Q(71,32)
    # Raw subdivision maxima, before Pareto pruning: verify equality counts.
    cases=[(6,3,Q(1,4),2,Q(71,32),1), (6,4,Q(1,4),14,Q(131,64),2),
           (8,6,Q(1,4),1,Q(109,64),1), (6,5,Q(1),56,Q(37,16),2),
           (6,6,Q(1),168,Q(63,32),6), (8,7,Q(1),11,Q(31,16),4),
           (8,8,Q(1),68,Q(57,32),4)]
    for p,r,w,count,target,ties in cases:
        raw=RAW[8,p,r]
        scores=[(Q(a[0]+a[2],ONE)+w*Q(a[1],ONE),wit) for a,wit in raw]
        best=max(score for score,wit in scores)
        winners=[wit for score,wit in scores if score==best]
        assert len(raw)==count and best==target and len(winners)==ties
        print('RAW',p,r,w,count,best,ties,winners,flush=True)
    assert not RAW[8,8,5]
    literal_check()


def check_full():
    dp=compute(8,6)
    bases=[Q(539,256),Q(259,64),Q(263,32),Q(17)]
    for s in range(4):
        best=optimum(dp,6,-s-1,s,1)
        val,a,wit=best
        finite=optimum(dp,6,-s-1,s,1,True)
        target=Q(17,8)*(1<<s)
        assert val==target and finite[0]==bases[s]
        print('FULL COEFF',s,'root minimum extra 1',val,'target',target,'constant maximum',finite[0],'witness',wit,flush=True)


if __name__=='__main__':
    import argparse
    ap=argparse.ArgumentParser()
    ap.add_argument('--full',action='store_true',help='D=6 full-coefficient certificate')
    args=ap.parse_args()
    FULL=args.full
    if FULL:check_full()
    else:check_limiting()
