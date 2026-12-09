#!/usr/bin/env python3
"""Independent encoding of the C5 proper-hat proof (Agent 97).
Only the author's 20 mask representatives are input; all clauses, symmetries,
worlds, and counters are rebuilt here. The soundness direction needs no
assumption that these representatives are feasible: UNSAT of stage 'mask'
proves the necessary inclusion used in the later stages.
"""
from itertools import product, permutations, combinations
from pathlib import Path
import sys

Q = tuple(range(5))
REPS = (85,332,327,86,204,92,1166,456,283,91,433,1079,369,465,279,1196,63,1132,344,2190)


def transform(mask, perm, flip):
    out = 0
    for k in range(16):
        if mask & (1 << k):
            a,b = divmod(k,4)
            if flip: a,b = b,a
            out |= 1 << (4*perm[a]+perm[b])
    return out


def orbit(mask, perms):
    return {transform(mask,p,f) for p in perms for f in (False,True)}


def mask_data():
    perms = list(permutations(range(4)))
    minimal = set().union(*(orbit(m,perms) for m in REPS))
    assert len(minimal)==630
    assert {k:sum(m.bit_count()==k for m in minimal) for k in (4,5,6)}=={4:198,5:360,6:72}
    assert not any(m!=n and m&n==m for m in minimal for n in minimal)
    # Boolean upward closure, computed by subset zeta propagation rather than
    # enumerating the complement's submasks separately for each seed.
    up = [False]*(1<<16)
    for m in minimal: up[m] = True
    for b in range(16):
        for m in range(1<<16):
            if (m>>b)&1: up[m] |= up[m^(1<<b)]
    bad = [m for m in range(1<<16) if not up[m] and
           all(up[m|(1<<b)] for b in range(16) if not (m>>b)&1)]
    assert sum(up)==57600 and len(bad)==369
    # A complete independent truth-table equivalence: cut conjunction iff
    # mask lies in upward closure (no appeal to a solver or witness list).
    down = [False]*(1<<16)
    for m in bad: down[m]=True
    for b in range(16):
        for m in range((1<<16)-1,-1,-1):
            if not (m>>b)&1: down[m] |= down[m|(1<<b)]
    assert all(g!=d for g,d in zip(up,down))
    return minimal,bad


def proper(w): return all(w[i]!=w[(i+1)%5] for i in Q)


class Formula:
    def __init__(self, colors):
        self.varmap={}; self.clauses=[]
        self.worlds=[w for w in product(Q, repeat=5) if w[0] in colors and proper(w)]
        self.rows=sorted({(i,w[(i-1)%5],w[(i+1)%5]) for w in self.worlds for i in Q})
        # Independent ordering: output color first, then reverse observed rows.
        for c in Q:
            for i,a,b in reversed(self.rows):
                if c not in (a,b): self.var((i,a,b,c))
        for i,a,b in self.rows:
            lits=[self.varmap[i,a,b,c] for c in Q if c not in (a,b)]
            self.add(lits)
            for x,y in combinations(lits,2): self.add([-x,-y])
        for w in self.worlds:
            self.add([self.varmap[i,w[(i-1)%5],w[(i+1)%5],w[i]] for i in Q])
    def var(self,k):
        if k not in self.varmap: self.varmap[k]=len(self.varmap)+1
        return self.varmap[k]
    def add(self,lits):
        if True in [x for x in lits if isinstance(x,bool)]: return
        self.clauses.append([x for x in lits if x is not False])
    def neg(self,x): return not x if isinstance(x,bool) else -x
    def hit(self,i,c):
        return [self.varmap[i,a,b,c] for a,b in product([x for x in Q if x!=c],repeat=2)]
    def cuts(self,i,c,bad):
        x=self.hit(i,c)
        for m in bad: self.add([x[b] for b in range(16) if not (m>>b)&1])
    def thresholds(self,key,inputs,limit):
        # Different ordering and a reverse recurrence. R[j,k] means at least
        # k true in suffix inputs[j:]. Boolean constants simplify clauses.
        n=len(inputs)
        D={(n,0):True}
        for j in range(n-1,-1,-1):
            D[j,0]=True
            x=inputs[j]
            for k in range(1,min(limit,n-j)+1):
                u=D.get((j+1,k),False); v=D[j+1,k-1]
                t=self.var(('threshold',key,j,k)); D[j,k]=t
                # t <=> u or (x and v)
                self.add([self.neg(u),t]);self.add([-x,self.neg(v),t]);
                self.add([-t,u,x]); self.add([-t,u,v])
        return {k:D.get((0,k),False) for k in range(limit+1)}
    def exact_mask_disjunction(self,x,masks):
        # An alternative encoding: one selector is true, each selector forces
        # all 16 observation bits. No exclusivity is needed.
        selectors=[]
        for m in sorted(masks):
            z=self.var(('mask',m)); selectors.append(z)
            for b in range(16): self.add([-z, x[b] if (m>>b)&1 else -x[b]])
        self.add(selectors)
    def write(self,stage):
        assert all(isinstance(x,int) and not isinstance(x,bool) and x!=0 for c in self.clauses for x in c)
        path=Path(f'review97_{stage}.cnf')
        with path.open('w') as f:
            f.write(f'p cnf {len(self.varmap)} {len(self.clauses)}\n')
            for c in self.clauses:f.write(' '.join(map(str,c))+' 0\n')
        print(stage,len(self.worlds),len(self.rows),len(self.varmap),len(self.clauses),flush=True)


def generate(stage,minimal,bad):
    if stage=='mask':
        F=Formula({0}); x=F.hit(0,0)
        for m in sorted(minimal): F.add([-x[b] for b in range(16) if (m>>b)&1])
        assert (len(F.worlds),len(F.rows),len(F.varmap),len(F.clauses))==(204,66,212,1140)
    elif stage=='budget':
        F=Formula({0,1,2})
        for c in (0,1,2): F.cuts(0,c,bad)
        # Count 48 bits grouped by color (not by variable ID).
        T=F.thresholds('budget',[x for c in (0,1,2) for x in F.hit(0,c)],14)
        F.add([-T[14]])
        perms=[p for p in permutations(range(4)) if set(p[:2])=={0,1}]
        representatives={min(orbit(m,perms)) for m in minimal if m.bit_count()==4}
        assert len(representatives)==30
        F.exact_mask_disjunction(F.hit(0,0),representatives)
        assert len(F.worlds)==612
    elif stage in ('uniform','mixed'):
        F=Formula(set(Q)); T={}
        for i,c in product(Q,repeat=2):
            F.cuts(i,c,bad)
            T[i,c]=F.thresholds((i,c),F.hit(i,c),7)
            F.add([T[i,c][4]]); F.add([-T[i,c][7]])
        for i in Q:
            for a,b in combinations(Q,2): F.add([T[i,a][5],T[i,b][5]])
        if stage=='uniform':
            for i,c in product(Q,repeat=2):
                F.add([T[i,c][5]]); F.add([-T[i,c][6]])
            F.add([F.varmap[0,0,0,1]]); F.add([F.varmap[0,0,1,2]])
        else:
            F.add([-T[0,0][5]]); F.add([T[0,1][6]])
            perms=[p for p in permutations(range(4)) if p[0]==0]
            representatives={min(orbit(m,perms)) for m in minimal if m.bit_count()==4}
            assert len(representatives)==19
            F.exact_mask_disjunction(F.hit(0,0),representatives)
        assert (len(F.worlds),len(F.rows))==(1020,125)
    else: raise ValueError(stage)
    F.write(stage)


def lower():
    for a,c in product(range(4),repeat=2):
        losses=[b for b in range(4) if b not in (a,c) and a!=(b+1)%4 and c!=(b+2)%4]
        assert len(losses)<=1
    for w in product(range(4),repeat=5):
        if proper(w):
            a,b,c=w[:3]
            r=[t for t in range(4) if t not in (a,c) and a!=(t+1)%4 and c!=(t+2)%4]
            center=r[0] if r else next(t for t in range(4) if t not in (a,c))
            assert a==(b+1)%4 or c==(b+2)%4 or center==b

if __name__=='__main__':
    lower()
    M,B=mask_data()
    for stage in sys.argv[1:] or ('mask','budget','uniform','mixed'): generate(stage,M,B)
