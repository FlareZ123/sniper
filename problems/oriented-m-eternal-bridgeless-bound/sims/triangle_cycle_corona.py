"""Exact finite checks for the all-order cycle-windmill-corona theorem.

No dependencies. Uniform multiplicity one uses rotation symmetry; arbitrary
small multiplicities are checked directly. No reversal symmetry assumption.
The fixed point is the greatest winning family: start with all dominating
k-subsets, repeatedly delete configurations missing a legal defense to any
unoccupied vertex. Local transfer enumeration generates every legal injective
simultaneous move along directed arcs or stays, including core transfers.
"""
import functools
import itertools


def bits(x):
    while x:
        b = x & -x
        yield b.bit_length() - 1
        x ^= b


class Block:
    def __init__(self, m):
        self.n = 2*m+1
        self.full = (1 << self.n)-1
        out = [1 << i for i in range(self.n)]
        inc = [0]*self.n
        for j in range(m):
            a, b = 2*j+1, 2*j+2
            for u, v in ((0,a),(a,b),(b,0)):
                out[u] |= 1 << v
                inc[v] |= 1 << u
        self.states = [s for s in range(1 << self.n)
                       if all(inc[v] & s for v in bits(self.full ^ s) if v)]
        self.need = {s: not (s&1 or inc[0]&s) for s in self.states}
        good = set(self.states)
        self.trans = {}
        for s in self.states:
            for incoming, outgoing in itertools.product(range(2), repeat=2):
                if outgoing and not s&1:
                    continue
                dest = {incoming}
                for v in bits(s):
                    if v == 0 and outgoing:
                        continue
                    dest = {d | (1 << w) for d in dest for w in bits(out[v] & ~d)}
                self.trans[s,incoming,outgoing] = sorted(dest & good)


def solve(ms, k):
    blocks = [Block(m) for m in ms]
    t = len(ms)
    # Rotations are automorphisms only for uniform multiplicities.
    uniform = len(set(ms)) == 1
    def canon(s):
        return min(s[i:]+s[:i] for i in range(t)) if uniform else s
    def valid(s):
        return all(not b.need[x] or s[i-1]&1 for i,(b,x) in enumerate(zip(blocks,s)))
    def gen(s,w):
        i = len(s)
        if i == t:
            if w == k and valid(s) and s == canon(s):
                yield s
            return
        b = blocks[i]
        for x in b.states:
            if i and b.need[x] and not s[-1]&1:
                continue
            q = w+x.bit_count()
            if q+sum(ms[i+1:]) <= k <= q+sum(z.n for z in blocks[i+1:]):
                yield from gen(s+(x,),q)
    S = set(gen((),0))
    total = sum(b.n for b in blocks)
    full = (1 << total)-1
    offsets = tuple(itertools.accumulate([0]+[b.n for b in blocks[:-1]]))
    def mask(s):
        return sum(x << j for x,j in zip(s,offsets))
    def succ(s):
        def rec(a,prev,first):
            i = len(a)
            if i == t:
                if prev == first and valid(a):
                    yield a
                return
            b = blocks[i]
            for outgoing in range(2):
                if i == t-1 and outgoing != first:
                    continue
                for d in b.trans.get((s[i],prev,outgoing),()):
                    if i and b.need[d] and not a[-1]&1:
                        continue
                    yield from rec(a+(d,),outgoing,first)
        for f in range(2):
            yield from rec((),f,f)
    R = {}
    for s in S:
        reached = {}
        for u in succ(s):
            v = canon(u)
            if v in S:
                reached[v] = reached.get(v,0) | mask(u)
        R[s] = reached
    passes = [len(S)]
    while S:
        T = {s for s in S if functools.reduce(int.__or__,
             (m for v,m in R[s].items() if v in S),mask(s)) == full}
        passes.append(len(T))
        if T == S:
            break
        S = T
    return bool(S), passes


def run():
    cases = [(1,)*t for t in range(3,13)]
    cases += [(2,1,1),(1,2,2),(3,1,1),(2,2,2),(2,1,1,1),
              (1,2,1,2),(2,2,1,1),(2,1,1,1,1)]
    for ms in cases:
        k = sum(ms)+(len(ms)+1)//2
        # The analytic domination bound excludes every smaller count than k.
        lo, p = solve(ms,k)
        hi, q = solve(ms,k+1)
        assert not lo and hi, (ms,k,p,q)
        print(ms, "optimum", k+1, "lower", p, "upper", q, flush=True)
    print("All",len(cases),"exact fixed-point checks passed.")


if __name__ == "__main__":
    run()
