#!/usr/bin/env python3
"""Exact diagnostics for additive-subgroup incidence graph cube threshold."""
from itertools import combinations
from collections import Counter

# x^m + ... + 1, irreducible binary polynomials for 1 <= m <= 6.
POLYS = {1: 0b11, 2: 0b111, 3: 0b1011, 4: 0b10011,
         5: 0b100101, 6: 0b1000011}

class Field:
    def __init__(self,m):
        self.m=m; self.q=1<<m; self.poly=POLYS[m]
        q=self.q
        self.mul=[[self._mul(a,b) for b in range(q)] for a in range(q)]
        self.inv=[0]+[self.mul[a].index(1) for a in range(1,q)]
        self.trace=[]
        for a in range(q):
            v=a; t=0
            for _ in range(m):
                t ^= v; v=self.mul[v][v]
            assert t in (0,1)
            self.trace.append(t)
        assert sum(self.trace)==q//2
    def _mul(self,a,b):
        r=0
        while b:
            if b&1: r ^= a
            b >>= 1; a <<= 1
            if a&self.q: a ^= self.poly
        return r
    def div(self,a,b):
        assert b
        return self.mul[a][self.inv[b]]

def subspaces(q):
    seen={frozenset((0,))}; layer=list(seen)
    while layer:
        nxt=[]
        for S in layer:
            for v in range(1,q):
                if v not in S:
                    T=S|frozenset(s^v for s in S)
                    if T not in seen:
                        seen.add(T); nxt.append(T)
        layer=nxt
    return sorted(seen-{frozenset((0,))},key=lambda S:(len(S),tuple(sorted(S))))

def adjacency(f,S,p,b):
    x,y=p; w,t=b
    return (y^t^f.mul[x][w]) in S

# point rows: anchor, pair 01, pair 0r, pair 1r
# block cols: 0,1,r,top. Cube = K4,4 minus this perfect matching.
OMIT=(3,2,1,0)

def check_cube(f,S,points,blocks):
    assert len({p[0] for p in points})==4
    assert len({b[0] for b in blocks})==4
    for i,p in enumerate(points):
        for j,b in enumerate(blocks):
            if j!=OMIT[i]: assert adjacency(f,S,p,b)
    return all(not adjacency(f,S,points[i],blocks[j]) for i,j in enumerate(OMIT))

def canonical(f,S):
    count=induced=0
    keys=set()
    for h in sorted(S-{0}):
        T={f.div(a,h) for a in S}
        local=0
        for u in range(2,f.q):
            z=f.mul[u][u]^u
            if z not in T: continue
            r=f.div(u^1,u); w=u^1
            points=[(0,0),(h,0),(f.div(h,r),0),(f.mul[h][u],f.mul[h][u])]
            blocks=[(0,0),(1,0),(r,0),(w,f.mul[h][w])]
            is_induced=check_cube(f,S,points,blocks)
            assert is_induced==(u not in T and f.inv[u] not in T and f.inv[u^1] not in T)
            assert (h,r) not in keys
            keys.add((h,r)); local+=1; count+=1; induced+=is_induced
        assert local==2*(sum(f.trace[z]==0 for z in T)-1)
        assert local>=len(S)-2
    assert count>0 if (len(S)>2 or f.m%2==0) else count==0
    return count,induced

def all_wedge_cubes(f,S):
    """Independent exact enumeration of all ordinary cubes on the wedge 0,1."""
    count=induced=0
    for r in range(2,f.q):
        for a in S-{0}:
            for b in S-{0}:
                x=f.div(b,r)
                if x==a: continue
                for c in S-{0}:
                    y=f.div(c,1^r)
                    if y in (a,x): continue
                    for w in range(f.q):
                        if w in (0,1,r): continue
                        t=f.mul[w][a]
                        if t^f.mul[w][x] not in S: continue
                        if t^f.mul[w][y]^y not in S: continue
                        points=[(0,0),(a,0),(x,0),(y,y)]
                        blocks=[(0,0),(1,0),(r,0),(w,t)]
                        count+=1; induced+=check_cube(f,S,points,blocks)
    return count,induced

def check_codegree(f,S):
    reps=sorted({min(a^s for s in S) for a in range(f.q)})
    V=[(x,y) for x in range(f.q) for y in reps]
    N=[{i for i,b in enumerate(V) if adjacency(f,S,p,b)} for p in V]
    for i,p in enumerate(V):
        assert len(N[i])==f.q
        for j in range(i):
            assert len(N[i]&N[j])==(len(S) if p[0]!=V[j][0] else 0)
    return len(V)

def main():
    nspace=ncube=nind=0
    for m in POLYS:
        f=Field(m); spaces=subspaces(f.q)
        by_size=Counter(map(len,spaces)); cc=ci=exact=0
        for S in spaces:
            count,induced=canonical(f,S); cc+=count; ci+=induced
            if m<=3:
                full,fullind=all_wedge_cubes(f,S)
                assert full>=count and fullind>=induced
                assert bool(full)==(len(S)>2 or m%2==0)
                if len(S)==2: assert (full,fullind)==(count,induced)
                exact+=full
            if m<=3: check_codegree(f,S)
        print(f'm={m} q={f.q} subgroups={len(spaces)} sizes={dict(sorted(by_size.items()))} '
              f'canonical_cubes={cc} induced={ci} exhaustive_wedge_cubes={exact if m<=3 else "not run"}')
        nspace+=len(spaces); ncube+=cc; nind+=ci
    print(f'PASS: {nspace} nonzero subgroups, {ncube} canonical cubes, {nind} induced.')
if __name__=='__main__': main()

# Odd-characteristic polynomial fields. Elements are coefficient vectors encoded base p.
class OddField:
    def __init__(self,p,m,poly):
        self.p=p; self.m=m; self.q=p**m; self.poly=poly
        self.digits=[tuple(a//p**i%p for i in range(m)) for a in range(self.q)]
        self.add=[[self.enc([(u+v)%p for u,v in zip(a,b)]) for b in self.digits] for a in self.digits]
        self.neg=[self.enc([(-u)%p for u in a]) for a in self.digits]
        self.mul=[[self._mul(a,b) for b in self.digits] for a in self.digits]
        self.inv=[0]+[self.mul[a].index(1) for a in range(1,self.q)]
    def enc(self,a): return sum(v*self.p**i for i,v in enumerate(a))
    def _mul(self,a,b):
        p,m=self.p,self.m
        c=[0]*(2*m-1)
        for i,u in enumerate(a):
            for j,v in enumerate(b): c[i+j]=(c[i+j]+u*v)%p
        for i in range(2*m-2,m-1,-1):
            for j,v in enumerate(self.poly): c[i-m+j]=(c[i-m+j]-c[i]*v)%p
        return self.enc(c[:m])
    def sub(self,a,b): return self.add[a][self.neg[b]]
    def div(self,a,b): return self.mul[a][self.inv[b]]

def odd_subspaces(f):
    seen={frozenset((0,))}; layer=list(seen)
    while layer:
        nxt=[]
        for S in layer:
            for v in range(1,f.q):
                if v not in S:
                    T=frozenset(f.add[s][f.mul[c][v]] for s in S for c in range(f.p))
                    if T not in seen: seen.add(T); nxt.append(T)
        layer=nxt
    return seen-{frozenset((0,))}

def odd_checks():
    total=0
    for p,m,poly in [(3,2,(1,0)),(3,3,(2,2,0)),(5,2,(2,0)),(7,2,(1,0))]:
        f=OddField(p,m,poly); spaces=odd_subspaces(f); count=ind=0
        for S in spaces:
            for h in S-{0}:
                for r in range(p,f.q):
                    w=f.neg[f.div(r,f.sub(r,2))]
                    x=f.div(f.mul[2][h],r); y=f.div(h,f.sub(r,1))
                    P=[(0,0),(h,0),(x,0),(y,y)]
                    B=[(0,0),(1,0),(r,0),(w,f.mul[h][w])]
                    assert len({a for a,b in P})==len({a for a,b in B})==4
                    extra=0
                    for i,(a,b) in enumerate(P):
                        for j,(c,d) in enumerate(B):
                            edge=f.sub(f.add[b][d],f.mul[a][c]) in S
                            if j!=OMIT[i]: assert edge
                            else: extra+=edge
                    if len(S)==p: assert extra==0
                    count+=1; ind+=extra==0
        assert count==sum((len(S)-1)*(f.q-p) for S in spaces)
        total+=count
        print(f'p={p} m={m} q={f.q} subgroups={len(spaces)} canonical_cubes={count} induced={ind}')
    print(f'PASS: {total} odd-characteristic explicit cubes.')

if __name__=='__main__': odd_checks()
