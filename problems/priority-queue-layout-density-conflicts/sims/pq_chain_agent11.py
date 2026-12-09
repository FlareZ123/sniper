"""Exact chain-refinement list-3 coloring of represented one-sided grounded L graphs.
Integer ranks are enough; x and h distinct, x_i<r_i, no r_i=x_j.
This reference implementation decides small instances and is not optimized.
"""
from itertools import combinations, permutations, product
from functools import lru_cache

class Solver:
    def __init__(self, shapes):
        self.shapes = sorted(shapes)
        n = len(shapes)
        assert len({x for x,r,h in shapes})==len({h for x,r,h in shapes})==n
        self.N = [set() for _ in range(n)]
        self.h = [h for x,r,h in self.shapes]
        for i,(x,r,h) in enumerate(self.shapes):
            assert x < r
            for j in range(i+1,n):
                y,s,k=self.shapes[j]
                assert r!=y
                if y<r and h<k:
                    self.N[i].add(j); self.N[j].add(i)

    def propagate(self, L, forced):
        L=dict(L)
        for v,c in forced.items():
            if v not in L or not L[v] & c: return None
            L[v]=c
        if 0 in L.values(): return None
        todo=[v for v in L if L[v] in (1,2,4)]
        while todo:
            v=todo.pop()
            if v not in L: continue
            c=L.pop(v)
            assert c in (1,2,4)
            for w in self.N[v] & L.keys():
                L[w]&=~c
                if not L[w]: return None
                if L[w] in (1,2,4): todo.append(w)
        return L

    def good_maps(self, S, L):
        S=sorted(S,key=self.h.__getitem__)
        if not S:
            yield {}; return
        for c in (1,2,4):
            if all(L[v]&c for v in S): yield {v:c for v in S}
        for c,d in permutations((1,2,4),2):
            for t in range(1,len(S)):
                f={v:(c if i<t else d) for i,v in enumerate(S)}
                if all(L[v]&z for v,z in f.items()): yield f

    def refine(self, links, i, L):
        Q=links[i][1]; U=links[i-1][1]; W=links[(i+1)%len(links)][1]; m=len(Q)
        U,W=set(U),set(W)
        seen=set()
        def emit(t,f):
            R=self.propagate(L,f)
            if R is None: return
            P,Q2=set(Q[:t]) & R.keys(),set(Q[t:]) & R.keys()
            if any(self.N[v]&Q2 for v in U & R.keys()): return
            if any(self.N[v]&P for v in W & R.keys()): return
            # All other nonconsecutive edges were absent before refinement.
            new=links[:i]+((links[i][0],Q[:t]),(links[i][0],Q[t:]))+links[i+1:]
            new=tuple((a,tuple(v for v in B if v in R)) for a,B in new)
            key=(new,tuple(sorted(R.items())))
            if key not in seen:
                seen.add(key)
                yield new,R
        if i==0:
            def S(t): return {v for v in Q[t:] if self.N[v]&U}
            for f in self.good_maps(S(0),L): yield from emit(0,f)
            for t in range(1,m+1):
                for f in self.good_maps(S(t),L):
                    if Q[t-1] in S(t-1):
                        for c in (1,2,4): yield from emit(t,{**f,Q[t-1]:c})
                    else: yield from emit(t,f)
        elif i==len(links)-1:
            def S(t): return {v for v in U if self.N[v]&set(Q[t:])}
            for f in self.good_maps(S(0),L): yield from emit(0,f)
            for t in range(1,m+1):
                for f in self.good_maps(S(t),L):
                    # No witness needed if direct filtering already permits the split.
                    yield from emit(t,f)
                    for tri in combinations(sorted(S(t-1),key=self.h.__getitem__),3):
                        for cs in product((1,2,4),repeat=3):
                            if not (len(set(cs))==3 or cs[0]==cs[2]!=cs[1]): continue
                            if any(v in f and f[v]!=c for v,c in zip(tri,cs)): continue
                            yield from emit(t,{**f,**dict(zip(tri,cs))})
        else:
            def S(t): return {v for v in Q[:t] if self.N[v]&W}
            for f in self.good_maps(S(m),L): yield from emit(m,f)
            for t in range(1,m+1):
                for f in self.good_maps(S(t-1),L):
                    if Q[t-1] in S(t):
                        for c in (1,2,4): yield from emit(t,{**f,Q[t-1]:c})
                    else: yield from emit(t,f)

    def brute(self,L):
        L=self.propagate(L,{})
        if L is None: return False
        if not L: return True
        v=min(L,key=lambda v:(L[v].bit_count(),-len(self.N[v]&L.keys())))
        return any(self.brute({**L,v:c}) for c in (1,2,4) if L[v]&c)

    def solve(self,L=None,base=4):
        if L is None: L={v:7 for v in range(len(self.N))}
        L=self.propagate(L,{})
        if L is None: return False
        @lru_cache(None)
        def recurse(state):
            L=dict(state); V=sorted(L); n=len(V)
            if n<=base: return self.brute(L)
            a=n//3; b=2*n//3
            return chain(((0,tuple(V[:a])),(1,tuple(V[a:b])),(2,tuple(V[b:]))),state)
        @lru_cache(None)
        def chain(links,state):
            L=dict(state)
            if not L: return True
            gaps=[]
            for typ in range(3):
                inds=[i for i,(a,Q) in enumerate(links) if a==typ]
                i=min(inds,key=lambda j:len(links[j][1]))
                if links[i][1]:
                    return any(chain(new,tuple(sorted(R.items()))) for new,R in self.refine(links,i,L))
                gaps.append(i)
            assert gaps==sorted(gaps)
            g0,g1,g2=gaps
            groups=(links[g0+1:g1],links[g1+1:g2],links[g2+1:]+links[:g0])
            for grp in groups:
                sub=tuple(sorted((v,L[v]) for _,Q in grp for v in Q))
                if not recurse(sub): return False
            return True
        return recurse(tuple(sorted(L.items())))

if __name__=='__main__':
    import random
    rng=random.Random(13742)
    total=0; yes=0
    for n in range(3,14):
        for _ in range(180):
            h=list(range(n)); rng.shuffle(h)
            shapes=[(2*i,2*rng.randrange(i+1,n+1)-1,h[i]) for i in range(n)]
            S=Solver(shapes)
            L={v:rng.choices(range(1,8),weights=(1,1,1,2,2,2,10))[0] for v in range(n)}
            a=S.brute(L); b=S.solve(L)
            assert a==b,(shapes,L,a,b)
            total+=1; yes+=a
    print('PASS',total,'complete decision comparisons, yes',yes)
