#!/usr/bin/env python3
"""Exact polynomial component normal forms for a single forbidden label.

The input lattice is specified by its order relation (including bottom).
The diagnostics use intersection-closed families of subsets as lattices.
No external dependencies.  Run with Python 3.
"""
from collections import defaultdict
from itertools import combinations
import random

class OneForbidden:
    def __init__(self, elems, le, bottom, forbidden):
        """elems are in a linear extension; forbidden is not bottom."""
        assert forbidden != bottom
        self.rows = [x for x in elems if x != bottom]
        self.idx = {x:i for i,x in enumerate(self.rows)}
        self.z = forbidden
        self.le = le
        self.literal_ups = {x:sum(1<<self.idx[t] for t in self.rows if le(x,t)) for x in self.rows}
        self.zi = self.idx[forbidden]
        # All rows outside the forbidden ideal admit arbitrary singleton control.
        I = [x for x in self.rows if x != forbidden and le(x,forbidden)]
        # w_x = -mu(x,z); the sum over every principal proper upset is 1.
        w = {}
        for x in reversed(I):
            w[x] = 1 - sum(w[y] for y in w if le(x,y))
        self.w = w
        self.I = I
        B = [x for x in I if not any(x != y and le(x,y) for y in I)]
        self.B = B
        C = len(B)-1
        K = 0
        P = [x for x in I if x not in B]
        self.core = P[:]
        self.coremask = sum(1<<self.idx[x] for x in P)
        self.imask = sum(1<<self.idx[x] for x in I+[forbidden])
        self.up = {x:sum(1<<self.idx[t] for t in P if le(x,t)) for x in P}
        alpha = dict.fromkeys(P,0)
        beta = {x:sum(le(x,b) for b in B)-1 for x in P}
        self.levels = []
        # Empty core includes the two-element lattice.  No beta constraints
        # are then needed; C may be -1 in this exceptional case.
        while P:
            h = {x:sum(w[t] for t in P if le(x,t)) for x in P}
            assert all(h[x] == alpha[x]-beta[x] for x in P)
            assert all(0<=alpha[x]<=K and 0<=beta[x]<=C for x in P)
            Y = [y for y in P if not any(y!=t and le(y,t) for t in P)]
            y = min(Y,key=lambda x:(min(alpha[x],beta[x]),self.idx[x]))
            assert min(alpha[y],beta[y]) == min(min(alpha[x],beta[x]) for x in P)
            pmask = sum(1<<self.idx[x] for x in P)
            ups = {x:self.up[x]&pmask for x in P}
            guards = [(ups[x],-C+beta[x],K-alpha[x],h[x]) for x in P]
            self.levels.append((tuple(P),self.idx[y],tuple(guards)))
            wy = w[y]
            assert wy==h[y]
            for x in P:
                if x!=y and not le(x,y):
                    assert -C+beta[x]<=wy<=K-alpha[x]
            if wy>0:
                C += wy
                for x in P:
                    if le(x,y):beta[x]+=wy
            elif wy<0:
                K -= wy
                for x in P:
                    if le(x,y):alpha[x]-=wy
            P.remove(y)

    def invariant(self,state):
        return ((state>>self.zi)&1)-sum(self.w[x] for x in self.I if state>>self.idx[x]&1)

    def normal_form(self,state):
        """Canonical component ID (invariant, stop depth, isolated pattern)."""
        lam = self.invariant(state)
        mask = state & self.coremask
        s = lam+sum(self.w[x] for x in self.core if mask>>self.idx[x]&1)
        for i,(P,yi,guards) in enumerate(self.levels):
            active = False
            for u,lo,hi,h in guards:
                b = mask&u
                if (b==0 and lo<=s<=hi) or (b==u and lo<=s-h<=hi):
                    active=True
                    break
            if not active:
                return (lam,i,mask)
            if mask>>yi&1:
                y=self.rows[yi]
                s-=self.w[y]
                mask^=1<<yi
        return (lam,len(self.levels),0)

    def connected(self,a,b):
        return self.normal_form(a)==self.normal_form(b)

    def path(self,a,b):
        """Stream a guarded literal path from a to b; raises if disconnected."""
        if not self.connected(a,b):
            raise ValueError("different components")
        lam=self.invariant(a)
        zbit=1<<self.zi
        def weight(mask,P):
            return lam+sum(self.w[x] for x in P if mask>>self.idx[x]&1)
        def guard(mask,u,lo,hi,h,P,sgn):
            S=weight(mask,P)
            return ((mask&u)==0 and lo<=S<=hi) if sgn==1 else ((mask&u)==u and lo<=S-h<=hi)
        def corepath(i,s,t):
            if s==t:return
            assert i<len(self.levels)
            P,yi,guards=self.levels[i]
            y=self.rows[yi];yb=1<<yi
            G=dict(zip(P,guards))
            ps,pt=s&~yb,t&~yb
            for x,sgn in corepath(i+1,ps,pt):
                u,lo,hi,h=G[x]
                # Choose a legal original lift of the next reduced edge.
                r=next((v for v in (ps,ps|yb) if guard(v,u,lo,hi,h,P,sgn)),None)
                assert r is not None
                if s!=r:
                    assert s^r==yb
                    sig=1 if not s&yb else -1
                    assert guard(s,*G[y],P,sig)
                    yield y,sig
                    s=r
                assert guard(s,u,lo,hi,h,P,sgn)
                yield x,sgn
                s^=u;ps=s&~yb
            assert s&~yb==t&~yb
            if s!=t:
                sig=1 if not s&yb else -1
                assert guard(s,*G[y],P,sig)
                yield y,sig
        # First lift through the exact coatom fibers of the ideal.
        Iup={x:self.literal_ups[x]&self.imask for x in self.I}
        S=a&self.imask
        B=set(self.B)
        def bit(x):return bool(S>>self.idx[x]&1)
        def coatom_move(x):
            nonlocal S
            u=Iup[x];assert S&u in (0,u)
            S^=u
            yield x
        def prepare_coatoms(u,want):
            assert len(want)==u-weight(S&self.coremask,self.core)
            if bool(S&zbit)!=bool(u):
                x=next(x for x in self.B if bit(x)==bool(S&zbit))
                yield from coatom_move(x)
            old={x for x in B if bit(x)}
            assert len(old)==len(want)
            for x,y in zip(sorted(old-want,key=self.idx.get),sorted(want-old,key=self.idx.get)):
                if u:
                    yield from coatom_move(x);yield from coatom_move(y)
                else:
                    yield from coatom_move(y);yield from coatom_move(x)
        def idealpath():
            nonlocal S
            for x,sgn in corepath(0,a&self.coremask,b&self.coremask):
                u=int(sgn==-1)
                count=u-weight(S&self.coremask,self.core)
                inc={c for c in B if self.le(x,c)}
                if u:
                    want=inc|set(sorted(B-inc,key=self.idx.get)[:count-len(inc)])
                else:
                    want=set(sorted(B-inc,key=self.idx.get)[:count])
                yield from prepare_coatoms(u,want)
                v=Iup[x]
                assert S&v==(v if u else 0)
                S^=v;yield x
            yield from prepare_coatoms(int(bool(b&zbit)),{x for x in B if b>>self.idx[x]&1})
            assert S==b&self.imask
        # Restore arbitrary outside bits with descending singleton controls.
        T=a
        outside=[x for x in self.rows if not self.imask>>self.idx[x]&1]
        def tbit(x):return bool(T>>self.idx[x]&1)
        def move(x):
            nonlocal T
            v=self.literal_ups[x]
            assert x!=self.z and T&v in (0,v)
            T^=v;yield x
        def singleton(x):
            old=tbit(x)
            uppers=[y for y in outside if y!=x and self.le(x,y)]
            changes=[y for y in uppers if tbit(y)!=old]
            for y in changes:yield from singleton(y)
            yield from move(x)
            for y in uppers:
                if y not in changes:yield from singleton(y)
        for x in idealpath():
            old=tbit(x)
            for y in outside:
                if self.le(x,y) and tbit(y)!=old:yield from singleton(y)
            yield from move(x)
        for x in outside:
            if tbit(x)!=bool(b>>self.idx[x]&1):yield from singleton(x)
        assert T==b


def bfs_partition(elems,le,bottom,forbidden):
    rows=[x for x in elems if x!=bottom]
    N=1<<len(rows)
    U=[sum(1<<j for j,t in enumerate(rows) if le(x,t)) for x in rows if x!=forbidden]
    comp=[-1]*N
    counts=[]
    for i in range(N):
        if comp[i]!=-1:continue
        c=len(counts);comp[i]=c;q=[i]
        for s in q:
            for u in U:
                if s&u in (0,u):
                    t=s^u
                    if comp[t]==-1:
                        comp[t]=c;q.append(t)
                    else:assert comp[t]==c
        counts.append(len(q))
    return comp,counts


def check(elems,z):
    le=lambda x,y:x&y==x
    M=OneForbidden(elems,le,0,z)
    C,sizes=bfs_partition(elems,le,0,z)
    fwd={};rev={}
    for s,c in enumerate(C):
        key=M.normal_form(s)
        assert fwd.setdefault(c,key)==key,(elems,z,s,c,key,'split')
        assert rev.setdefault(key,c)==c,(elems,z,s,c,key,'merge')
    # Stream three independently selected connected pairs; replay all guards.
    rng=random.Random(70173532+len(elems)+z)
    groups=defaultdict(list)
    for i,c in enumerate(C):groups[c].append(i)
    for _ in range(3):
        g=rng.choice(list(groups.values()));a,b=rng.choice(g),rng.choice(g)
        r=a
        for x in M.path(a,b):
            u=M.literal_ups[x]
            assert x!=z and r&u in (0,u)
            r^=u
        assert r==b
    return len(C),len(sizes),max(sizes)


def all_closures(n):
    top=(1<<n)-1
    S=range(1,top)
    for mask in range(1<<len(S)):
        X=[0]+[x for i,x in enumerate(S) if mask>>i&1]+[top]
        if all(x&y in X for x,y in combinations(X,2)):
            yield X


def random_closure(n,rng):
    top=(1<<n)-1
    F={0,top}
    F.update(rng.randrange(1,top) for _ in range(rng.randrange(2,13)))
    while True:
        H=F|{x&y for x in F for y in F}
        if H==F:break
        F=H
    return sorted(F)


def main():
    f=zcount=states=comps=maxcomp=0
    for n in range(1,5):
        for X in all_closures(n):
            f+=1
            # All choices through 3 ground points, all greatest-row cases on 4.
            Z=X[1:] if n<=3 else [X[-1]]
            for z in Z:
                s,c,m=check(X,z);zcount+=1;states+=s;comps+=c;maxcomp=max(maxcomp,m)
        print('exhaustive through',n,'families',f,'forbidden cases',zcount,'states',states,'components',comps,'max component',maxcomp,flush=True)
    rng=random.Random(70173532)
    f2=cases2=states2=comps2=0
    for _ in range(400):
        X=random_closure(rng.randint(4,8),rng)
        if len(X)>18:continue
        f2+=1
        for z in rng.sample(X[1:],min(3,len(X)-1)):
            s,c,m=check(X,z);cases2+=1;states2+=s;comps2+=c
    print('random',f2,'families',cases2,'forbidden cases',states2,'states',comps2,'components; PASS',flush=True)

if __name__=='__main__':main()
