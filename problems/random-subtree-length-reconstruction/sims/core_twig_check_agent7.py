#!/usr/bin/env python3
"""Exact terminal-twig signature and one-extra-row identities.

Mass is scaled to integer leaf counts. Enumeration uses labelled extra samples,
including a duplicate terminal, and exact rational weights. No random draws.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import permutations, combinations
from math import factorial, comb


def add(a,b): return tuple(x+y for x,y in zip(a,b))
def sub(a,b): return tuple(x-y for x,y in zip(a,b))
def nz(c): return {k:v for k,v in c.items() if v}
def shift(c,x): return Counter({add(k,x):v for k,v in c.items()})
def scale(c,k): return Counter({x:v*k for x,v in c.items()})


class Core:
    def __init__(self, reduced_edges, mass):
        # Expand integral edge lengths into unit paths, keeping reduced endpoints.
        self.g=defaultdict(list)
        self.reduced=defaultdict(list)
        self.paths={}
        self.c=Counter(mass)
        for a,b,h in reduced_edges:
            self.reduced[a].append(b); self.reduced[b].append(a)
            path=[a]+[f'{a}:{b}:{i}' for i in range(1,h)]+[b]
            self.paths[a,b]=path; self.paths[b,a]=path[::-1]
            for x,y in zip(path,path[1:]):
                self.g[x].append(y); self.g[y].append(x)
        assert set(self.c)<=set(self.g)
        self.T=sorted(t for t in self.reduced if len(self.reduced[t])==1)
        assert len(self.T)>=4 and all(self.c[t]>0 for t in self.T)
        self.q=len(self.T)
        self.tw={t:self.paths[t,self.reduced[t][0]][:-1] for t in self.T}
        self.L={t:(len(self.tw[t]),sum(self.c[x] for x in self.tw[t])) for t in self.T}
        assert len(set(self.L.values()))==self.q
        self.w={v:F(c,2 if v in self.T else 1) for v,c in self.c.items() if c}
        self.W=sum(self.w.values())
        self.B={t:sum(self.w.get(v,0) for v in self.tw[t]) for t in self.T}
        self.R={}
        for t in self.T:
            for i,v in enumerate(self.tw[t]):
                self.R[t,v]=(i,sum(self.c[x] for x in self.tw[t][:i]))
        self.vertices=list(self.g)
        self.bit={v:1<<i for i,v in enumerate(self.vertices)}
        self.pathbits={}
        for u in self.g:
            stack=[(u,None,self.bit[u])]
            while stack:
                v,p,mask=stack.pop(); self.pathbits[u,v]=mask
                for z in self.g[v]:
                    if z!=p: stack.append((z,v,mask|self.bit[z]))
        self.hull_cache={}
        self.labels={v:i for i,v in enumerate(self.vertices)}
        self.value_cache={}

    def value(self, pts):
        fs=frozenset(pts)
        if fs not in self.value_cache:
            a=next(iter(fs)); mask=0
            for b in fs: mask|=self.pathbits[a,b]
            self.value_cache[fs]=(mask.bit_count()-1,sum(c for v,c in self.c.items() if mask&self.bit[v]))
        return self.value_cache[fs]

    def distance(self,u,v): return self.pathbits[u,v].bit_count()-1

    def terminal_check(self):
        T,q=self.T,self.q
        full=self.value(T)
        rows=defaultdict(Counter)
        avoid=defaultdict(Counter)
        single=defaultdict(Counter)
        hist=Counter()
        for order in permutations(T):
            i,j=order[-1],order[-2]
            a=sub(full,self.value(order[:-1])); b=sub(full,self.value(order[:-2]))
            assert a==self.L[i]
            rows[i][sub(b,a)]+=1
            d=self.distance(*order[:2]); hist[d]+=1
            single[i][d]+=1; avoid[i,b][d]+=1
        # Decode exceptional partner and pair-omission vectors.
        X={}
        for i in T:
            observed=scale(rows[i],F(1,factorial(q-2)))
            baseline=Counter(self.L[j] for j in T if j!=i)
            observed.subtract(baseline)
            missing=[v for v,c in observed.items() if c==-1]
            extra=[v for v,c in observed.items() if c==1]
            assert len(missing)==len(extra)<=1
            for j in T:
                if j!=i:
                    X[i,j]=add(self.L[i],extra[0] if missing and self.L[j]==missing[0] else self.L[j])
                    assert X[i,j]==sub(full,self.value([x for x in T if x not in (i,j)]))
        # For each omission vector, recover the pair-avoidance histogram by leaf peeling.
        decoded={}
        for x in set(X.values()):
            adj={i:set(j for j in T if j!=i and X[i,j]==x) for i in T}
            vertex={i:scale(avoid[i,x],F(comb(q-2,2),factorial(q-2))) for i in T}
            while any(adj.values()):
                i=next(i for i in T if len(adj[i])==1); j=next(iter(adj[i]))
                decoded[frozenset((i,j))]=vertex[i].copy()
                vertex[j].subtract(vertex[i]); vertex[i].clear()
                adj[j].remove(i); adj[i].clear()
            assert all(not nz(c) for c in vertex.values())
        H=scale(hist,F(comb(q,2),factorial(q)))
        for i,j in combinations(T,2):
            h=H.copy()
            h.subtract(scale(single[i],F(comb(q-1,2),factorial(q-1))))
            h.subtract(scale(single[j],F(comb(q-1,2),factorial(q-1))))
            h.update(decoded[frozenset((i,j))])
            assert nz(h)=={self.distance(i,j):1}
        return len(decoded)

    def one_extra(self):
        q=self.q; T=self.T; full=self.value(T)
        # Observed submeasure, multiplied by q(q+1).
        rows=defaultdict(Counter)
        first=defaultdict(Counter)
        for v,w in self.w.items():
            k=w/F(factorial(q-1))
            for order in permutations(T+[v]):
                last=sub(full,self.value(order[:-1])); pen=sub(self.value(order[:-1]),self.value(order[:-2]))
                rows[last][pen]+=k
                first[last][self.distance(*order[:2])]+=k
        return rows,first

    def check_rows(self, rows):
        T,q,L=self.T,self.q,self.L
        base=Counter(L.values()); collisions=defaultdict(F)
        recovered={}
        for r,obs in rows.items():
            if r[0]<=0 or r in L.values(): continue
            total=sum(obs.values())/q
            diff=obs.copy(); diff.subtract(scale(base,total))
            coeff={}
            for s in sorted(T,key=lambda s:L[s],reverse=True):
                if L[s][0]<=r[0]: continue
                z=-diff[L[s]]
                if z:
                    coeff[s]=z; diff[L[s]]+=z; diff[sub(L[s],r)]-=z
            assert not nz(diff)
            assert sum(coeff.values())==total
            for s,z in coeff.items():
                v=self.tw[s][r[0]]
                assert self.R[s,v]==r and self.w[v]==z
                recovered[s,v]=z
        for s in T:
            for v in self.tw[s][1:]:
                if not self.w.get(v): continue
                r=self.R[s,v]
                if r in L.values():
                    t=next(t for t in T if L[t]==r); collisions[s,t]+=self.w[v]
                else: assert recovered[s,v]==self.w[v]
        # Absolute normal-row formula, including both ends of a degree-three cherry.
        for t in T:
            N=self.W-self.B[t]; expected=Counter({(0,0):N})
            assert sum(rows[L[t]].values())/q-N==sum(collisions[s,t] for s in T)
            w=self.reduced[t][0]
            sib=[s for s in T if s!=t and self.reduced[s][0]==w]
            unsafe=len(self.reduced[w])==3 and len(sib)==1
            for s in T:
                if s==t: continue
                for v in self.tw[s]: expected[self.R[s,v]]+=self.w.get(v,0)
                if unsafe and s==sib[0]:
                    a=next(x for x in self.reduced[w] if x not in (t,s))
                    path=self.paths[w,a]; chain=path[:-1]
                    beta=sum(self.c[v] for v in chain)
                    for i,v in enumerate(chain):
                        r=(i,sum(self.c[x] for x in chain[:i]))
                        expected[add(L[s],r)]+=self.w.get(v,0)
                    expected[add(L[s],(len(chain),beta))]+=N-self.B[s]-beta
                else: expected[L[s]]+=N-self.B[s]
            for s in T:
                m=collisions[s,t]
                if m:
                    expected.update(scale(base,m))
                    expected[sub(L[s],L[t])]+=m; expected[L[s]]-=m
            assert nz(expected)==nz(rows[L[t]]),(t,nz(expected),nz(rows[L[t]]))
        return len(recovered),{k:v for k,v in collisions.items() if v}


def collision_fixture(swap=False):
    E=[('a','u',1),('s','u',4),('u','v',3),('b','v',2),('t','v',5)]
    c={'a':2,'b':3,'s':2,'t':2,'u':2,'u:v:1':1,'u:v:2':2}
    for x,option in [('s',swap),('t',not swap)]:
        c[f'{x}:{"u" if x=="s" else "v"}:1']=1 if option else 4
        if option: c[f'{x}:{"u" if x=="s" else "v"}:2']=3
    return Core(E,c)


def tied_fixture():
    E=[('a','u',4),('b','u',4),('u','o',2),('c','v',5),('d','v',5),('v','o',3),('e','w',6),('f','w',6),('w','o',4)]
    c={x:2 for x in 'abcdef'}
    c.update({'b:u:2':2,'d:v:2':2,'f:w:2':2,'v:o:1':2,'w:o:2':2})
    return Core(E,c)


def equal_length_collision_fixture():
    E=[('a','u',1),('b','v',1),('s','u',5),('t','v',5),('u','v',2)]
    c={'a':2,'b':3,'s':2,'t':3,'s:u:1':3,'t:v:1':4,'u:v:1':2,'u':1}
    return Core(E,c)


if __name__=='__main__':
    f0=collision_fixture(); f1=collision_fixture(True)
    fixtures=[f0,f1,tied_fixture(),equal_length_collision_fixture()]
    outputs=[]
    for f in fixtures:
        pairs=f.terminal_check()
        rows,first=f.one_extra()
        known,m=f.check_rows(rows)
        outputs.append((rows,m))
        print(f'q={f.q}, pair distances={pairs}, noncollision atoms={known}, collision atoms={len(m)}, normal rows={f.q}: PASS')
    # The first two fixtures agree in all signatures, terminals, noncollision
    # twigs and collision row/column totals, but paired normal rows separate them.
    assert f0.L==f1.L and f0.W==f1.W and f0.B==f1.B
    a,b=outputs[0][1],outputs[1][1]
    for t in f0.T:
        assert sum(a.get((s,t),0) for s in f0.T)==sum(b.get((s,t),0) for s in f0.T)
        assert sum(a.get((t,s),0) for s in f0.T)==sum(b.get((t,s),0) for s in f0.T)
    assert a!=b
    separated=sum(nz(outputs[0][0][r])!=nz(outputs[1][0][r]) for r in f0.L.values())
    assert separated>0
    print(f'Collision-deck ambiguous pair separated by {separated} normal penultimate rows: PASS')
