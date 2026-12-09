#!/usr/bin/env python3
"""Exact shared-triangle unrestricted union test; stdlib-only diagnostic."""
from itertools import combinations, product
from collections import Counter
from random import Random
from dataclasses import dataclass


def ix(mask):
    return [i for i in range(mask.bit_length()) if mask >> i & 1]


@dataclass(frozen=True)
class Fiber:
    T: int
    C: int
    H: int
    base: int
    F: int
    D: int
    caps: tuple

    def accepts(self, z):
        return (not z & ~self.H and z & self.F == self.F and not z & self.D
                and all((z & c).bit_count() <= 1 for c in self.caps))

    def masks(self):
        a = free = self.H & ~(self.F | self.D)
        while True:
            z = self.F | a
            if self.accepts(z):
                yield self.base ^ z
            if not a:
                break
            a = (a-1) & free


class System:
    def __init__(self, n, blocks, extra=()):
        self.n = n
        self.blocks = tuple(blocks)
        self.E = sorted(set(extra) | {e for u,m in blocks for e in combinations(m,2)})
        self.all = (1 << len(self.E))-1
        self.B = [sum(1 << self.E.index(e) for e in combinations(m,2)) for u,m in blocks]
        bags = [set((u,*m)) for u,m in blocks]
        assert n > 4 and n-len(self.E)-1 != 0
        assert all(len(b)==4 and b <= set(range(n)) for b in bags)
        assert len({frozenset(b) for b in bags})==len(bags)
        assert all(tuple(sorted((u,x))) not in self.E for u,m in blocks for x in m)
        assert all(len(a&b)<=1 or tuple(sorted(a&b)) in self.E for a,b in combinations(bags,2))

    def valid(self,T,P):
        return all(0 <= (P&b).bit_count()-sum(T>>x&1 for x in m)+(T>>u&1) <= 1
                   for (u,m),b in zip(self.blocks,self.B))

    def cross(self,T):
        return sum(1<<i for i,(a,b) in enumerate(self.E) if (T>>a ^ T>>b)&1)

    def fiber(self,T,C):
        X=self.cross(T); H=self.all^X
        assert not C&~X
        base=C|sum(1<<i for i,(a,b) in enumerate(self.E) if (T>>a & T>>b)&1)
        F=D=0; caps=[]
        for (u,m),b in zip(self.blocks,self.B):
            t=sum(T>>x&1 for x in m); s=T>>u&1
            if t in (0,3):
                if s==t//3: caps.append(b)
                else: D|=b
            else:
                maj=int(t==2); h=b&H
                assert h.bit_count()==1
                r=(b&X&(self.all^C if maj else C)).bit_count()
                lo,hi=1-(s^maj)-r,2-(s^maj)-r
                if lo>1 or hi<0:return None
                if lo==1:F|=h
                if hi==0:D|=h
        if F&D or any((F&c).bit_count()>1 for c in caps):return None
        return Fiber(T,C,H,base,F,D,tuple(caps))

    def fibers(self,T):
        X=self.cross(T);C=X
        while True:
            f=self.fiber(T,C)
            if f is not None:yield f
            if not C:break
            C=(C-1)&X


def options(fs,i):
    e=1<<i; o=[]
    for p in ((0,0,0),(1,0,1),(0,1,1)):
        z=[]
        for f,v in zip(fs,p):
            b=int(bool(f.base&e))
            if f.H&e:
                w=v^b
                if (f.F&e and not w) or (f.D&e and w):break
                z.append(w)
            elif v==b:z.append(0)
            else:break
        else:o.append(tuple(z))
    return [a for a in o if not any(a!=b and all(x>=y for x,y in zip(a,b)) for b in o)]


def union_test(S,f,g,h):
    """Returns a compatible triple of actual pair masks, or None."""
    if f.T&g.T or f.T|g.T != h.T:return None
    fs=(f,g,h); opts=[options(fs,i) for i in range(len(S.E))]
    if any(not o for o in opts):return None
    reg=lambda x:0 if f.T>>x&1 else 1 if g.T>>x&1 else 2
    rs=[reg(a) if reg(a)==reg(b) else None for a,b in S.E]
    for r,o in zip(rs,opts):
        if r is None:assert len(o)==1
        else:
            assert len(o)<=2 and len({z[r] for z in o})==1
            assert all(z[r]==max(z) for z in o)
    for k,F in enumerate(fs):
        for c in F.caps:
            I=ix(c);R=[rs[i] for i in I]
            if R[0] is not None and R.count(R[0])==3:
                if sum(opts[i][0][R[0]] for i in I)>1:return None
            else:
                J=[i for i in I if rs[i] is not None]
                assert len(J)<=1
                s=sum(opts[i][0][k] for i in I if rs[i] is None)
                if s>1:return None
                if J:
                    i=J[0];opts[i]=[o for o in opts[i] if s+o[k]<=1]
                    if not opts[i]:return None
    zs=[sum(o[0][k]<<i for i,o in enumerate(opts)) for k in range(3)]
    assert all(F.accepts(z) for F,z in zip(fs,zs))
    ps=tuple(F.base^z for F,z in zip(fs,zs))
    assert not ps[0]&ps[1] and ps[0]|ps[1]==ps[2]
    assert all(S.valid(F.T,p) for F,p in zip(fs,ps))
    return ps


def brute(f,g,h):
    return any(not p&q and (p|q)&~h.H==h.C and h.accepts((p|q)^h.base)
               for p,q in product(f.masks(),g.masks()))


def main():
    rng=Random(190712)
    systems=[System(5,[(3,(0,1,2))]),System(7,[(4,(0,1,2)),(5,(0,1,3))]),
             System(8,[(4,(0,1,2)),(5,(0,1,3)),(6,(0,2,3))]),
             System(8,[(4+i,tuple(j for j in range(4) if j!=i)) for i in range(4)]),
             System(8,[(4,(0,1,2)),(5,(0,1,3))],[(6,7)])]
    total=Counter()
    for S in systems:
        FS=[list(S.fibers(T)) for T in range(1<<S.n)]
        count=0
        for T,L in enumerate(FS):
            got={p for f in L for p in f.masks()}
            assert got=={p for p in range(1<<len(S.E)) if S.valid(T,p)}
            count+=len(got)
        for _ in range(25000):
            a=b=0
            for i in range(S.n):
                c=rng.randrange(3)
                if c==1:a|=1<<i
                if c==2:b|=1<<i
            if not all(FS[t] for t in (a,b,a|b)):continue
            f,g,h=[rng.choice(FS[t]) for t in (a,b,a|b)]
            w=union_test(S,f,g,h)
            assert (w is not None)==brute(f,g,h)
            total['compatible' if w is not None else 'incompatible']+=1
        total['literal_states']+=count
    S=System(9,[(5,(0,1,2)),(6,(0,1,3)),(7,(0,2,4))])
    a,b=39,136
    fs=(S.fiber(a,S.cross(a)),S.fiber(b,0),S.fiber(a|b,S.cross(a|b)))
    assert all(fs) and all(options(fs,i) for i in range(len(S.E)))
    assert union_test(S,*fs) is None and not brute(*fs)
    print('21-element cap contradiction PASS;',dict(total))

if __name__=='__main__':main()
