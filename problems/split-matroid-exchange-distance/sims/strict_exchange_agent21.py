#!/usr/bin/env python3
"""Literal swap replay for strict elementary-split hyperedges, disjoint rows.
All tests are deterministic diagnostics, not the proof of the unbounded theorem.
"""
from collections import defaultdict, Counter
from itertools import combinations
import random


def legal(B, hs, r):
    return len(B) == r and all(len(B & h) <= u for h, u in hs)


def tight(B, hs):
    hits = [(h, u) for h, u in hs if len(B & h) == u]
    assert len(hits) <= 1, (B, hits)
    return hits[0][0] if hits else None


class State:
    def __init__(self, x, y, hs):
        self.x = [set(b) for b in x]
        self.y = [set(b) for b in y]
        self.hs = [(set(h), u) for h, u in hs]
        self.r = len(x[0]); self.k = len(x)
        self.moves = []
        assert len(set.union(*self.x)) == self.k * self.r
        assert len(set.union(*self.y)) == self.k * self.r
        assert set.union(*self.x) == set.union(*self.y)
        assert all(len(h & g) <= u + v - self.r - 1
                   for (h, u), (g, v) in combinations(self.hs, 2))
        assert all(legal(b, self.hs, self.r) for b in self.x + self.y)

    def owner(self):
        return {a:i for i,b in enumerate(self.x) for a in b}

    def swap(self,i,a,j,b):
        assert i != j and a in self.x[i] - self.x[j] and b in self.x[j] - self.x[i]
        A = (self.x[i]-{a})|{b}; B = (self.x[j]-{b})|{a}
        assert legal(A,self.hs,self.r) and legal(B,self.hs,self.r), (i,a,j,b,self.x,self.hs)
        self.x[i],self.x[j]=A,B
        self.moves.append((i,a,j,b))

    def wrong(self):
        return sum(len(a-b) for a,b in zip(self.x,self.y))

    def good(self, i, a):
        h=tight(self.x[i],self.hs)
        return h is None or a in h

    def good_cycle(self, cyc):
        own=self.owner()
        return any(self.good(own[a],a) for a in cyc)

    def cycle_legal(self,cyc):
        own=self.owner()
        return all(legal((self.x[own[a]]-{a})|{cyc[j-1]},self.hs,self.r)
                   for j,a in enumerate(cyc))

    def get_cycle(self, universal=False):
        own=self.owner(); incoming=defaultdict(list); outgoing=defaultdict(list)
        tar={a:i for i,b in enumerate(self.y) for a in b}
        for a,i in own.items():
            if i != tar[a]:
                outgoing[i].append(a); incoming[tar[a]].append(a)
        succ={}
        for i in range(self.k):
            inc=sorted(incoming[i]); out=sorted(outgoing[i]); h=tight(self.x[i],self.hs)
            if h is not None:
                in_h=[a for a in inc if a in h]; out_h=[a for a in out if a in h]
                assert len(in_h)<=len(out_h)
                for a,b in zip(in_h,out_h):
                    succ[a]=b; inc.remove(a); out.remove(b)
            succ.update(zip(inc,out))
        if not succ:return None
        starts=[a for a in sorted(succ) if not universal or self.good(own[a],a)]
        if not starts:return None
        cyc=[starts[0]]; a=succ[cyc[0]]
        while a!=cyc[0]:cyc.append(a); a=succ[a]
        # Cross transitions at a repeated row. When the marked good walk's
        # half is forbidden, the other legal half has a tight outgoing label.
        while len({own[a] for a in cyc}) < len(cyc):
            seen={}; p=q=None
            for j,a in enumerate(cyc):
                i=own[a]
                if i in seen:p,q=seen[i],j;break
                seen[i]=j
            parts=[cyc[p:q],cyc[q:]+cyc[:p]]
            opts=[c for c in parts if len(c)>=2 and self.cycle_legal(c)
                  and (not universal or self.good_cycle(c))]
            assert opts,(cyc,parts,universal,self.x,self.y,self.hs)
            cyc=opts[0]
        assert self.cycle_legal(cyc)
        return cyc

    def star(self, rows, labels):
        i=rows[0]; a=labels[0]
        for j,b in zip(rows[1:],labels[1:]):
            self.swap(i,a,j,b);a=b

    def rotate(self, cyc):
        own=self.owner(); rows=[own[a] for a in cyc]; s=len(cyc)
        assert len(set(rows))==s and s>=2 and self.cycle_legal(cyc)
        expect=[b.copy() for b in self.x]
        for j,(i,a) in enumerate(zip(rows,cyc)):
            expect[i].remove(a);expect[i].add(cyc[j-1])
        n=len(self.moves)
        pivots=[j for j,(i,a) in enumerate(zip(rows,cyc))
                if all(legal((self.x[i]-{a})|{b},self.hs,self.r) for b in cyc)]
        if pivots:
            j=pivots[0];rows=rows[j:]+rows[:j];cyc=cyc[j:]+cyc[:j]
            self.star(rows,cyc)
            assert len(self.moves)-n==s-1
        else:
            i=rows[0]; a=cyc[0];z=cyc[-1]; h=tight(self.x[i],self.hs)
            assert h is not None and a not in h and z not in h
            j=next(j for j in range(1,s-1) if cyc[j] in h)
            dest=rows[j+1]; outgoing=cyc[j+1]; K=tight(self.x[dest],self.hs)
            options=sorted(b for b in self.x[i]&h if K is None or outgoing in K or b not in K)
            assert options
            b=options[0]
            self.star([i]+rows[j+1:],[b]+cyc[j+1:])
            assert all(legal((self.x[i]-{a})|{c},self.hs,self.r) for c in cyc[:j+1])
            self.star(rows[:j+1],cyc[:j+1])
            self.swap(i,cyc[j],dest,b)
            assert len(self.moves)-n==s
        assert self.x==expect
        return len(self.moves)-n


def run(x,y,hs,force=None):
    S=State(x,y,hs);W=S.wrong();T=S.r*S.k-W;r=S.r;k=S.k
    snapshots=[];cycles=[]
    while True:
        C=(force[len(cycles)] if force is not None and len(cycles)<len(force)
           else S.get_cycle(universal=True))
        if C is None:break
        snapshots.append(([b.copy() for b in S.x],S.moves.copy()))
        cycles.append(C)
        w=S.wrong(); assert S.rotate(C)==len(C)-1; assert S.wrong()==w-len(C)
    g=len(cycles); residual=[b.copy() for b in S.x]
    rc=[];active=[i for i in range(k) if S.x[i]!=S.y[i]]
    if active:
        assert all(tight(S.x[i],S.hs) is not None for i in active)
        assert all(not S.good(i,a) for i in active for a in S.x[i]-S.y[i])
    while S.wrong():
        C=S.get_cycle();assert C is not None;rc.append(C)
        w=S.wrong();S.rotate(C);assert S.wrong()==w-len(C)
    assert S.x==S.y
    pair_sums=[u+v for (_,u),(_,v) in combinations(S.hs,2)]
    universal_bound=r*(k-1) if not pair_sums else max(r*(k-1), W-max(0,(min(pair_sums)-T+1)//2))
    assert len(S.moves)<=universal_bound,(S.moves,universal_bound)
    # Strict paving equality repair. The initial run may already be sharp.
    branch='ordinary'
    if all(u==r-1 for _,u in S.hs) and len(S.moves)>r*(k-1):
        assert T==0 and g==r-1 and len(active)==k and all(len(c)==k for c in cycles)
        H=[tight(b,S.hs) for b in residual]
        residual_out=[next(iter(b-S.y[i])) for i,b in enumerate(residual)]
        initial_owner={a:i for i,b in enumerate(x) for a in b}
        # Outgoing tokens in exact difference rotations retain original owners.
        ts=[t for t,c in enumerate(cycles) if any(a not in H[initial_owner[a]] for a in c)]
        if ts:
            t=max(ts); state, moves=snapshots[t]
            S=State(state,y,hs);S.moves=moves
            for C in rc:S.rotate(C)
            for C in cycles[t:]:assert S.rotate(C)==len(C)-1
            branch='reorder'
        else:
            S=State(x,y,hs); hamilton=cycles[0]
            rows=[initial_owner[a] for a in hamilton]
            idx={i:j for j,i in enumerate(rows)}
            target={a:i for i,b in enumerate(y) for a in b}
            core=[a for i,b in enumerate(x) for a in b if a!=residual_out[i]]
            off=[a for a in core if target[a]!=rows[(idx[initial_owner[a]]+1)%k]]
            if off:
                a=off[0];i=initial_owner[a];j=target[a]
                short=[a]
                while j!=i:
                    short.append(hamilton[idx[j]]);j=rows[(idx[j]+1)%k]
                assert 2<=len(short)<k
                S.rotate(short)
                # Restrict target temporarily to the final core plus old residual.
                saved=S.y;S.y=[(b-{next(iter(b-residual[i]))})|{residual_out[i]} for i,b in enumerate(saved)]
                # Wait: b-residual is exactly the missing final residual element.
                while S.wrong():
                    C=S.get_cycle(universal=True);assert C is not None
                    assert S.rotate(C)==len(C)-1
                S.y=saved
                for C in rc:S.rotate(C)
                branch='short-core'
            else:
                assert all(h==H[0] for h in H)
                raise AssertionError('all residual cycles should already be cheap')
        assert S.x==S.y and len(S.moves)<=r*(k-1),(branch,S.moves,r,k)
    return branch,len(S.moves),g


def fixture(r,k,shift=1,overlap=False):
    # X_i has the whole core of its next target and a residual x_i.
    cores=[set(range(i*(r-1),(i+1)*(r-1))) for i in range(k)]
    residual=list(range(k*(r-1),k*r))
    x=[cores[(i+shift)%k]|{residual[i]} for i in range(k)]
    y=[cores[i]|{residual[(i-shift)%k]} for i in range(k)]
    hs=[(cores[i]|{residual[(i+shift)%k]},r-1) for i in range(k)]
    if overlap and r>=4:
        hs[0][0].add(min(cores[1]))
    assert all(legal(b,hs,r) for b in x+y)
    # Plan the core cycles in advance to exercise the equality repair.
    force=[]
    for pos in range(r-1):
        c=[];i=0
        while True:
            a=sorted(cores[(i+shift)%k])[pos];c.append(a);i=(i+shift)%k
            if i==0:break
        if len(c)!=k:raise ValueError('shift not coprime')
        force.append(c)
    return x,y,hs,force


def short_core_fixture(r,k):
    # k prime, k >= 2r-1: the r-1 directed cyclic shifts are
    # Hamiltonian and use distinct unordered pairs of rows.
    a=lambda i,t:i*(r-1)+t-1
    z=lambda i:k*(r-1)+i
    x=[{a(i,t) for t in range(1,r)}|{z(i)} for i in range(k)]
    y=[{a((i-t)%k,t) for t in range(1,r)}|{z((i-1)%k)} for i in range(k)]
    hs=[((x[i]-{z(i)})|(y[i]-{z((i-1)%k)})|{z((i+1)%k)},r-1) for i in range(k)]
    force=[]
    for t in range(1,r):
        c=[];i=0
        while True:
            c.append(a(i,t));i=(i+t)%k
            if i==0:break
        assert len(c)==k;force.append(c)
    return x,y,hs,force

def main():
    rng=random.Random(20261206);counts=Counter();total=0;overlapping=0
    for r,k in [(4,7),(5,11),(6,11),(7,13),(8,17)]:
        x,y,hs,f=short_core_fixture(r,k)
        branch,n,g=run(x,y,hs,force=f);assert branch=='short-core';counts['forced-'+branch]+=1;total+=1
    for r in range(3,8):
        for k in range(3,9):
            for ov in [False,True]:
                try:x,y,hs,f=fixture(r,k,overlap=ov)
                except AssertionError:continue
                branch,n,g=run(x,y,hs,force=f);counts['forced-'+branch]+=1
                total+=1
    for r in range(3,9):
        for k in range(2,9):
            E=list(range(r*k))
            for it in range(100):
                # Generate both strict paving and varying quotas, with overlaps
                # permitted up to the exact pairwise intersection bound.
                hs=[]
                for _ in range(rng.randrange(2,8)):
                    u=r-1 if it%2==0 else rng.randrange(1,r)
                    h=set(rng.sample(E,min(len(E),u+rng.randrange(1,r+1))))
                    if all(len(h&g)<=u+v-r-1 for g,v in hs):hs.append((h,u))
                if not hs:continue
                states=[]
                for _ in range(80):
                    rng.shuffle(E);a=[set(E[i*r:(i+1)*r]) for i in range(k)]
                    if all(legal(b,hs,r) for b in a):states.append(a)
                    if len(states)==2:break
                if len(states)<2:continue
                x,y=states
                branch,n,g=run(x,y,hs);counts[branch]+=1;total+=1
                if any(h&g for (h,u),(g,v) in combinations(hs,2)):overlapping+=1
    print('PASS',total,'instances; random nonempty overlaps',overlapping,'branches',dict(counts))

if __name__=='__main__':main()
