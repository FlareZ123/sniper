#!/usr/bin/env python3
"""Exact high-residue counts in a signed graph, using cycle-space Gauss sums.

A signed edge (u,v,s) has physical bit x at u and x XOR s at v.
Loops count twice, with the two potentially different incidence bits.
All computations are exact integers; no external packages are required.

For fixed vertex red parities, a constraint mask is a subset of vertices;
its output is the XOR of their high half-residue bits. Arbitrary constants
(e.g. baseline color gauges) belong in the requested output vector.
"""
from dataclasses import dataclass
from random import Random
from typing import Iterable, Sequence


def parity(x: int) -> int:
    return x.bit_count() & 1


def indices(x: int):
    while x:
        lsb = x & -x
        yield lsb.bit_length() - 1
        x ^= lsb


@dataclass(frozen=True)
class Quadratic:
    """c + linear.z + sum_{i<j} matrix[i,j] z_i z_j over F_2."""
    c: int
    linear: int
    rows: tuple[int, ...]  # symmetric, zero diagonal

    @property
    def n(self):
        return len(self.rows)

    def __xor__(self, other: 'Quadratic') -> 'Quadratic':
        assert self.n == other.n
        return Quadratic(self.c ^ other.c, self.linear ^ other.linear,
                         tuple(a ^ b for a,b in zip(self.rows, other.rows)))

    def evaluate(self, z: int) -> int:
        result = self.c ^ parity(self.linear & z)
        for i in indices(z):
            result ^= parity(self.rows[i] & z & ~((1 << (i+1))-1))
        return result

    def fix_first(self, bit: int) -> 'Quadratic':
        assert self.n > 0 and bit in (0,1)
        return Quadratic(self.c ^ (bit & (self.linear & 1)),
                         (self.linear ^ (self.rows[0] if bit else 0)) >> 1,
                         tuple(r >> 1 for r in self.rows[1:]))

    def gauss(self) -> tuple[int,int]:
        """Return (exact sum_z (-1)^q(z), alternating polarization rank)."""
        n = self.n
        rows = list(self.rows)
        lin = self.linear
        active = (1 << n)-1
        phase = self.c
        pairs = 0
        while active:
            ij = next(((i, (rows[i] & active & -(rows[i] & active)).bit_length()-1)
                       for i in indices(active) if rows[i] & active), None)
            if ij is None:
                break
            i,j = ij
            assert i != j
            rest = active ^ (1 << i) ^ (1 << j)
            a = rows[i] & rest
            b = rows[j] & rest
            li,lj = (lin >> i)&1, (lin >> j)&1
            phase ^= li & lj
            # Replace e_k by e_k + B(j,k)e_i + B(i,k)e_j.
            lin ^= (b if li else 0) ^ (a if lj else 0) ^ (a & b)
            for k in indices(rest):
                rows[k] ^= (a if (b >> k)&1 else 0) ^ (b if (a >> k)&1 else 0)
                rows[k] &= rest
            active = rest
            pairs += 1
        rank = 2*pairs
        if lin & active:
            return 0, rank
        return (-1 if phase else 1) * (1 << (n-pairs)), rank


def exact_counts(forms: Sequence[Quadratic], n: int | None=None) -> list[int]:
    """Number of cycle-coordinate assignments for each output bit vector."""
    m = len(forms)
    if n is None:
        if not forms:
            raise ValueError('provide dimension for an empty constraint system')
        n = forms[0].n
    zero = Quadratic(0,0,(0,)*n)
    sums = [zero]
    for q in forms:
        assert q.n == n
        sums += [old ^ q for old in sums]
    walsh = [q.gauss()[0] for q in sums]
    step = 1
    while step < (1 << m):
        for i in range(0,1 << m,2*step):
            for j in range(i,i+step):
                a,b = walsh[j],walsh[j+step]
                walsh[j],walsh[j+step] = a+b,a-b
        step *= 2
    assert all(w >= 0 and w % (1 << m) == 0 for w in walsh)
    result = [w >> m for w in walsh]
    assert sum(result) == 1 << n
    return result


def find_coordinates(forms: Sequence[Quadratic], target: int, n: int | None=None) -> int | None:
    """Deterministic self-reduction using exact counts (small number of constraints)."""
    if n is None:
        n = forms[0].n
    forms = list(forms)
    if not exact_counts(forms,n)[target]:
        return None
    z = 0
    for i in range(n):
        left = [q.fix_first(0) for q in forms]
        if exact_counts(left,n-i-1)[target]:
            forms = left
        else:
            forms = [q.fix_first(1) for q in forms]
            z |= 1 << i
    assert all(q.c == ((target >> i)&1) for i,q in enumerate(forms))
    return z


class SignedParityGraph:
    def __init__(self, n: int, edges: Sequence[tuple[int,int,int]],
                 red_parity: Sequence[int], offsets: Sequence[int] | None=None):
        self.n = n
        self.edges = list(edges)
        self.m = len(edges)
        self.offsets = list(offsets if offsets is not None else [0]*n)
        self.p = list(red_parity)
        assert len(self.p) == len(self.offsets) == n
        assert all(0<=u<n and 0<=v<n and s in (0,1) for u,v,s in edges)
        # Undo incidence signs for the GF(2) parity equations.
        demand = self.p.copy()
        for u,v,s in edges:
            demand[v] ^= s
        dsu = list(range(n))
        def root(v):
            while dsu[v] != v:
                dsu[v] = dsu[dsu[v]]
                v = dsu[v]
            return v
        tree = [[] for _ in range(n)]
        extra = []
        for i,(u,v,s) in enumerate(edges):
            a,b = root(u),root(v)
            if a == b:
                extra.append(i)
            else:
                dsu[a]=b
                tree[u].append((v,i)); tree[v].append((u,i))
        parent = [-2]*n
        path = [0]*n
        base = 0
        for root_v in range(n):
            if parent[root_v] != -2:
                continue
            parent[root_v] = -1
            pedge = {}
            order = [root_v]
            for u in order:
                for v,i in tree[u]:
                    if parent[v] == -2:
                        parent[v] = u
                        pedge[v] = i
                        path[v] = path[u] ^ (1 << i)
                        order.append(v)
            for v in reversed(order[1:]):
                if demand[v]:
                    base ^= 1 << pedge[v]
                    demand[parent[v]] ^= 1
            if demand[root_v]:
                raise ValueError('incompatible red parity prescription')
        self.base = base
        self.cycles = []
        for i in extra:
            u,v,s = edges[i]
            self.cycles.append((1<<i) ^ path[u] ^ path[v])
        self.g = len(self.cycles)
        assert [x&1 for x in self.red_counts(base)] == self.p

    def red_counts(self, x: int) -> list[int]:
        r = [0]*self.n
        for i,(u,v,s) in enumerate(self.edges):
            b = (x >> i)&1
            r[u] += b
            r[v] += b ^ s
        return r

    def high_bits(self, x: int) -> int:
        return sum((((b+r)//2)&1) << v for v,(b,r) in enumerate(zip(self.offsets,self.red_counts(x))))

    def cut(self, mask: int) -> int:
        return sum((1<<i) for i,(u,v,s) in enumerate(self.edges)
                   if ((mask >> u) ^ (mask >> v)) & 1)

    def cycle_assignment(self, z: int) -> int:
        x = self.base
        for i in indices(z):
            x ^= self.cycles[i]
        return x

    def form(self, mask: int) -> Quadratic:
        c = parity(self.high_bits(self.base) & mask)
        linear = sum(((parity(self.high_bits(self.base^z)&mask)^c) << i)
                     for i,z in enumerate(self.cycles))
        cut = self.cut(mask)
        projected = [z & cut for z in self.cycles]
        rows = [sum(parity(a&b) << j for j,b in enumerate(projected))
                for a in projected]
        assert all(not ((rows[i]>>i)&1) for i in range(self.g))
        return Quadratic(c,linear,tuple(rows))

    def counts(self, masks: Sequence[int]) -> list[int]:
        return exact_counts([self.form(a) for a in masks],self.g)

    def solve(self, masks: Sequence[int], target: int) -> int | None:
        z = find_coordinates([self.form(a) for a in masks],target,self.g)
        return None if z is None else self.cycle_assignment(z)


def self_test(seed=84013):
    rng = Random(seed)
    # Pure quadratic tests are independent of graph construction.
    for n in range(9):
        for _ in range(40):
            rows = [0]*n
            for i in range(n):
                for j in range(i+1,n):
                    if rng.randrange(2):
                        rows[i] |= 1<<j; rows[j] |= 1<<i
            q=Quadratic(rng.randrange(2),rng.randrange(1<<n),tuple(rows))
            got,rank=q.gauss()
            want=sum((-1 if q.evaluate(z) else 1) for z in range(1<<n))
            assert got==want,(q,got,want)
            assert rank%2==0 and (got==0 or abs(got)==1<<(n-rank//2))
    tests=0
    for _ in range(500):
        n=rng.randrange(2,8)
        # Keep small dimension but include loops, multiedges and signs.
        edges=[(v,rng.randrange(v),rng.randrange(2)) for v in range(1,n)]
        edges += [(rng.randrange(n),rng.randrange(n),rng.randrange(2))
                  for _ in range(rng.randrange(7))]
        x0=rng.randrange(1<<len(edges))
        p=[0]*n
        for i,(u,v,s) in enumerate(edges):
            b=(x0>>i)&1
            p[u]^=b; p[v]^=b^s
        g=SignedParityGraph(n,edges,p,[rng.randrange(4) for _ in range(n)])
        masks=[rng.randrange(1<<n) for _ in range(rng.randrange(1,5))]
        forms=[g.form(mask) for mask in masks]
        want=[0]*(1<<len(masks))
        for z in range(1<<g.g):
            x=g.cycle_assignment(z)
            h=g.high_bits(x)
            out=sum(parity(h&mask)<<i for i,mask in enumerate(masks))
            assert all(q.evaluate(z)==((out>>i)&1) for i,q in enumerate(forms))
            want[out]+=1
        got=exact_counts(forms)
        assert got==want,(edges,p,masks,got,want)
        target=rng.randrange(len(got))
        answer=g.solve(masks,target)
        assert (answer is not None)==bool(got[target])
        if answer is not None:
            assert [r&1 for r in g.red_counts(answer)]==p
            assert sum(parity(g.high_bits(answer)&mask)<<i for i,mask in enumerate(masks))==target
        tests+=1
    # Edge-disjoint path rank lower bound, including shared interior vertices
    # (parallel length-one paths are enough for sharpness).
    for lam in range(2,14):
        edges=[(0,1,i%2) for i in range(lam)]
        p=[0,sum(s for _,_,s in edges)&1]
        g=SignedParityGraph(2,edges,p)
        assert g.form(1).gauss()[1]==2*((lam-1)//2)
    print(f'PASS: 360 quadratic sums, {tests} signed graph counts/witnesses, 12 sharp path ranks')


if __name__=='__main__':
    self_test()
