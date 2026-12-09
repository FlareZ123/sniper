#!/usr/bin/env python3
"""Literal constructive proof diagnostics: two binding caps and free labels.

Python 3, standard library. Run: python3 two_binding_quota28.py
All cyclic endpoints, literal swaps and the global bound are asserted.
"""
from collections import Counter, defaultdict, deque
from itertools import combinations, product
from random import Random
import argparse


def count(row, colors, c):
    return sum(colors[a] == c for a in row)


class Solver:
    def __init__(self, x, colors, caps):
        self.x = list(map(set, x))
        self.colors = colors
        self.caps = caps  # colors 0,1 constrained; 2 unrestricted
        self.r = len(self.x[0])
        self.moves = []
        self.stats = Counter()
        assert sum(caps) >= self.r and all(0 < c <= self.r for c in caps)
        assert all(self.ok(row) for row in self.x)

    def ok(self, row):
        return len(row) == self.r and all(count(row, self.colors, c) <= self.caps[c] for c in (0, 1))

    def legal(self, i, a, b):
        return a in self.x[i] and b not in self.x[i] and self.ok(self.x[i] - {a} | {b})

    def swap(self, i, a, j, b):
        assert i != j and a != b
        assert self.legal(i, a, b) and self.legal(j, b, a), (i, a, j, b, self.x)
        self.x[i].remove(a); self.x[i].add(b)
        self.x[j].remove(b); self.x[j].add(a)
        self.moves.append((i, a, j, b))

    def rotate(self, slots):
        """Slots are (row, outgoing), receiving previous outgoing cyclically."""
        n = len(slots)
        assert n >= 2 and len({a for _, a in slots}) == n
        self.stats['local_calls'] += 1
        old = [row.copy() for row in self.x]
        expected = [row.copy() for row in self.x]
        visits = defaultdict(list)
        for j, (i, a) in enumerate(slots):
            b = slots[j-1][1]
            assert self.legal(i, a, b)
            visits[i].append((a, b))
        for i, moves in visits.items():
            assert len(moves) <= 2
            if len(moves) == 2:
                self.stats['double_slots'] += 1
                assert {self.colors[a] for a, _ in moves} == {0, 1}
                assert all(self.colors[a] == self.colors[b] for a,b in moves)
                assert all(count(self.x[i], self.colors, c) == self.caps[c] for c in (0,1))
            expected[i].difference_update(a for a, b in moves)
            expected[i].update(b for a, b in moves)
            assert self.ok(expected[i])
        start = len(self.moves)
        if n == 2:
            (i,a),(j,b) = slots
            self.swap(i,a,j,b)
        else:
            cs = [self.colors[a] for _,a in slots]
            mono = len(set(cs)) == 1
            chosen = None
            for j,(i,a) in enumerate(slots):
                if len(visits[i]) != 1 or (not mono and cs[j-1] == cs[j]):
                    continue
                q = slots[(j+1)%n][1]
                z = slots[j-1][1]
                if q in self.x[i]:
                    if self.legal(i,q,z):
                        chosen = j,True; break
                elif self.legal(i,a,q):
                    chosen = j,False; break
            assert chosen is not None, ('no forward chord', slots, self.x)
            j,present = chosen
            slots = slots[j:]+slots[:j]
            i,a = slots[0]; q = slots[1][1]
            head = slots[:2]
            tail = [(i,q)] + slots[2:]
            self.stats['present_chords' if present else 'absent_chords'] += 1
            if present:
                self.rotate(tail); self.rotate(head)
            else:
                self.rotate(head); self.rotate(tail)
        assert self.x == expected and len(self.moves)-start == n-1, (old, slots, expected, self.x)

    def graph(self, y, avoid=None, protected=None):
        adj = defaultdict(list)
        for i,(row,target) in enumerate(zip(self.x,y)):
            if i == avoid:
                continue
            protect_last = i == protected and count(row,self.colors,2) == 1
            for a in sorted(row-target):
                for b in sorted(target-row):
                    if protect_last and self.colors[a] == 2 and self.colors[b] != 2:
                        continue
                    if self.legal(i,a,b):
                        adj[a].append((b,i))
        return adj

    @staticmethod
    def shortest(adj, mark=None):
        """BFS from the head of each eligible arc back to its tail."""
        best = None
        for a, arcs in adj.items():
            for b,i in arcs:
                if mark is not None and not mark(a,b,i):
                    continue
                seen = {b:None}
                q = deque([b])
                while q and a not in seen:
                    u = q.popleft()
                    for v,j in adj.get(u,()):
                        if v not in seen:
                            seen[v] = (u,j)
                            q.append(v)
                if a not in seen:
                    continue
                back=[]; v=a
                while v != b:
                    u,j=seen[v]
                    back.append((j,u)); v=u
                # [marked source arc, path b -> ... -> a] follows
                # outgoing -> incoming, hence reverse for rotate's convention.
                cycle = list(reversed([(i,a)] + list(reversed(back))))
                if best is None or len(cycle) < len(best):
                    best=cycle
        return best

    def solve(self,y,p=None):
        y = list(map(set,y))
        assert all(self.ok(row) for row in y)
        assert Counter(a for row in self.x for a in row)==Counter(a for row in y for a in row)
        ds = [len(row-target) for row,target in zip(self.x,y)]
        W = sum(ds)
        M = max(Counter(a for row,target in zip(self.x,y) for a in row-target).values(), default=0)
        support=[i for i in range(len(y)) if count(y[i],self.colors,2)>0 or count(self.x[i],self.colors,2)>0]
        if p is None:
            p=max(support or list(range(len(y))),key=lambda i:ds[i])
        assert not support or p in support
        # Orient so target has free label at pivot, unless no free labels.
        if support and count(y[p],self.colors,2)==0:
            other=Solver(y,self.colors,self.caps)
            other.solve(self.x,p)
            self.stats.update(other.stats)
            for i,a,j,b in reversed(other.moves):
                self.swap(i,b,j,a)
            assert self.x==y
            return
        C=0
        def apply(cycle,kind):
            nonlocal C
            assert cycle is not None
            assert sum(i==p for i,a in cycle)<=1
            old=sum(len(row-target) for row,target in zip(self.x,y))
            self.rotate(cycle); C+=1
            assert sum(len(row-target) for row,target in zip(self.x,y))==old-len(cycle)
            self.stats[kind]+=1
        if support and count(self.x[p],self.colors,2)==0:
            self.stats['activations']+=1
            while True:
                cycle=self.shortest(self.graph(y,avoid=p))
                if cycle is None: break
                apply(cycle,'preactivation_cycles')
            cycle=self.shortest(self.graph(y),mark=lambda a,b,i:i==p and self.colors[b]==2)
            apply(cycle,'activation_cycles')
            assert count(self.x[p],self.colors,2)>0
        while self.x != y:
            cycle=self.shortest(self.graph(y,protected=p if support else None))
            apply(cycle,'protected_cycles' if support else 'binary_cycles')
            if support:
                assert count(self.x[p],self.colors,2)>0
        assert len(self.moves)==W-C and C>=max(ds[p],M)
        assert len(self.moves)<=W-max(ds[p],M)<=self.r*(len(y)-1)


def random_target(x,colors,caps,rng,steps):
    solver=Solver(x,colors,caps)
    for _ in range(steps):
        i,j=rng.sample(range(len(x)),2)
        a=rng.choice(sorted(solver.x[i])); b=rng.choice(sorted(solver.x[j]))
        if solver.legal(i,a,b) and solver.legal(j,b,a):
            solver.swap(i,a,j,b)
    return solver.x


def run(seed=283017,trials=2600,exhaustive=True):
    rng=Random(seed); stats=Counter(); n=0
    def test(x,y,colors,caps):
        nonlocal n
        sol=Solver(x,colors,caps); sol.solve(y); stats.update(sol.stats); n+=1
    # Exhaustive endpoint pairs at rank 2/3 and three rows, with exact multiplicities.
    if exhaustive:
        for r,caps,sizes,k in [(2,(1,1),(2,2,1),3),(3,(1,2),(2,2,1),3),(3,(2,2),(2,2,1),3)]:
            colors=[c for c,size in enumerate(sizes) for _ in range(size)]
            rows=[frozenset(row) for row in combinations(range(len(colors)),r) if all(count(row,colors,c)<=caps[c] for c in (0,1))]
            groups=defaultdict(list)
            for x in product(rows,repeat=k):
                groups[tuple(sorted(Counter(a for row in x for a in row).items()))].append(x)
            for group in groups.values():
                for x in group:
                    for y in group:
                        test(x,y,colors,caps)
    exhaustive_n=n
    for _ in range(trials):
        r=rng.randint(2,10); k=rng.randint(2,8)
        u=rng.randint(1,r); v=rng.randint(max(1,r-u),r)
        caps=(u,v)
        # A/B/C each have enough actual labels to permit repeated occurrences.
        sizes=[r+2,r+2,r+2]; colors=[c for c,size in enumerate(sizes) for _ in range(size)]
        pools=[[i for i,c in enumerate(colors) if c==j] for j in range(3)]
        x=[]
        for i in range(k):
            a=rng.randint(0,u); b=rng.randint(0,min(v,r-a)); c=r-a-b
            x.append(set(rng.sample(pools[0],a)+rng.sample(pools[1],b)+rng.sample(pools[2],c)))
        if rng.randrange(3)==0:
            y=x.copy(); rng.shuffle(y)
        else:
            y=random_target(x,colors,caps,rng,5*r*k)
        test(x,y,colors,caps)
        # Force disjoint free supports, with every other row double-tight.
        if u+v==r and k>=2:
            x=[set(rng.sample(pools[0],u)+rng.sample(pools[1],v)) for i in range(k)]
            p=rng.randrange(k); x[p].remove(rng.choice(sorted(x[p]))); x[p].add(rng.choice(pools[2]))
            y=x.copy(); j=(p+1)%k; y[p],y[j]=y[j],y[p]
            test(x,y,colors,caps)
    print('PASS',n,'global instances;',exhaustive_n,'exhaustive;', 'seed',seed)
    print(dict(sorted(stats.items())))


if __name__=='__main__':
    ap=argparse.ArgumentParser(); ap.add_argument('--trials',type=int,default=2600); ap.add_argument('--no-exhaustive',action='store_true'); ap.add_argument('--seed',type=int,default=283017); a=ap.parse_args(); run(a.seed,a.trials,not a.no_exhaustive)
