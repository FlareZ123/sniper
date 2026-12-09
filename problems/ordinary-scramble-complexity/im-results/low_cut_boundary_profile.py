#!/usr/bin/env python3
"""Exact structural and directional regression for bounded low-cut boundary profiles.

No third-party packages. Edges are (u,v,capacity), with positive capacities
inside W and optional zero-capacity exterior adjacencies.
"""
from collections import defaultdict
from functools import lru_cache
from itertools import combinations
import json, random


def subsets_of(mask, size):
    bits = [1 << i for i in range(mask.bit_length()) if mask >> i & 1]
    return (sum(c) for c in combinations(bits, size))


def graph_data(n, edges):
    adj = [0]*n
    for u,v,w in edges:
        adj[u] |= 1<<v
        adj[v] |= 1<<u
    @lru_cache(None)
    def comps(mask):
        ans=[]
        while mask:
            todo=mask&-mask; seen=0
            while todo:
                x=todo&-todo; todo^=x
                if seen&x: continue
                seen|=x; todo |= adj[x.bit_length()-1]&mask&~seen
            ans.append(seen); mask^=seen
        return tuple(ans)
    costs = [sum(w for u,v,w in edges if ((x>>u)^(x>>v))&1)
             for x in range(1<<n)]
    return comps, costs


class Region:
    def __init__(self,n,edges,p,b,r):
        self.n,self.edges,self.p,self.b,self.r=n,tuple(edges),p,b,r
        self.full=(1<<n)-1; self.T=(1<<p)-1; self.B=(1<<b)-1
        self.comps,self.costs=graph_data(n,edges)
        assert len(self.comps(self.full))==1 and p<=b<=n
        self.groups=defaultdict(list)
        for d in self.comps(self.full^self.B):
            sig=tuple(min(r,sum(w for u,v,w in edges
                           if (u==i and d>>v&1) or (v==i and d>>u&1)))
                      for i in range(b))
            self.groups[sig].append(d)
        self.groups=sorted((sig,tuple(sorted(ds))) for sig,ds in self.groups.items())
        self.M=r+2*p
        self.tight=[]; self.mono=defaultdict(list)
        for x,c in enumerate(self.costs):
            if c>=r: continue
            mono=all(not (d&x and d&~x) for _,ds in self.groups for d in ds)
            if mono: self.mono[x&self.B].append(x)
            if 0<(x&self.T)<self.T and c<min(p,r) and all(
                d&self.T for d in self.comps(x)+self.comps(self.full^x)):
                self.tight.append((x,mono))
        self.qualifies=all(mono for _,mono in self.tight)
        self.bb=tuple(min(r,sum(w for u,v,w in edges if {u,v}=={i,j}))
                      for i in range(b) for j in range(i+1,b))
        self.mu=tuple(min([r]+[c for x,c in enumerate(self.costs) if x&self.T==q])
                      for q in range(1<<p))
        self.deletion_types=[]; self.traces={}
        cheap_by_T=defaultdict(list)
        for x,c in enumerate(self.costs):
            if c<r: cheap_by_T[x&self.T].append((x,c))
        for j in range(p):
            types=set()
            for H in subsets_of(self.full^self.T,j):
                typ=[]
                for S in range(1,1<<p):
                    cs=tuple(d for d in self.comps(self.full&~H&~(self.T^S)) if d&S)
                    C=sum(cs); R=C&self.B
                    pi=tuple(sorted(d&S for d in cs))
                    nu=tuple(min([r]+[c for x,c in cheap_by_T[Q] if C&~x==0])
                             for Q in range(1<<p) if S&~Q==0)
                    support=[]
                    for sig,ds in self.groups:
                        if len(ds)<=2*(p-1):
                            support.append(sum(1<<i for i,d in enumerate(ds) if C&d))
                        else:
                            eligible=any(sig[i] and R>>i&1 for i in range(b))
                            touched=sum(bool(C&d) for d in ds)
                            assert (not eligible and touched==0) or (eligible and 0<=len(ds)-touched<=p-1)
                            support.append(len(ds)-touched if eligible else -1)
                    st=(pi,nu,R,tuple(support)); typ.append(st)
                    self.traces[(H,S)]=(C,st)
                types.add(tuple(typ))
            self.deletion_types.append(tuple(sorted(types)))
        self.profile=(p,b,r,self.bb,self.mu,tuple((sig,min(self.M,len(ds))) for sig,ds in self.groups),tuple(self.deletion_types))

    def formula(self, L, R, P):
        # st[2] is B intersection; st[3] the support data.
        if L[2]&~P or R[2]&P: return self.r
        b,r,p=self.b,self.r,self.p
        z=0; idx=0
        for i in range(b):
            for j in range(i+1,b):
                if ((P>>i)^(P>>j))&1: z+=self.bb[idx]
                idx+=1
        for g,(sig,ds) in enumerate(self.groups):
            n=min(self.M,len(ds)); a=L[3][g]; d=R[3][g]
            cl=min(r,sum(sig[i] for i in range(b) if not P>>i&1))
            cr=min(r,sum(sig[i] for i in range(b) if P>>i&1))
            if n<=2*(p-1):
                if a&d: return r
                lcount,rcount=a.bit_count(),d.bit_count()
            else:
                if a>=0 and d>=0: return r
                lcount=n-a if a>=0 else 0
                rcount=n-d if d>=0 else 0
            z+=lcount*cl+rcount*cr+(n-lcount-rcount)*min(cl,cr)
        return min(r,z)

    def check_pair(self,k1,k2):
        C,L=self.traces[k1]; D,R=self.traces[k2]
        if k1[1]&k2[1]: return 0,0
        checks=0; mono_min=self.r
        for P in range(1<<self.b):
            f=self.formula(L,R,P)
            actual=min([self.r]+[self.costs[x] for x in self.mono[P] if not C&~x and not D&x])
            assert f==actual,(self.edges,k1,k2,P,f,actual)
            checks+=1; mono_min=min(mono_min,f)
        true_min=min([self.r]+[c for x,c in enumerate(self.costs) if not C&~x and not D&x])
        tight=0
        if self.qualifies and true_min<min(self.p,self.r):
            assert true_min==mono_min,(self.edges,k1,k2,true_min,mono_min)
            tight=1
        return checks,tight


def exact_directional(n, edges, h, r, retained):
    if n<h: return False
    full=(1<<n)-1; comps,costs=graph_data(n,edges)
    cheap=[x for x in range(1,full,2) if costs[x]<r]
    @lru_cache(None)
    def term(C):
        l=rr=0
        for i,x in enumerate(cheap):
            if not C&~x: l|=1<<i
            elif not C&x: rr|=1<<i
        return l,rr
    clauses=set()
    for H in subsets_of(full,h-1):
        options=set(term(C) for C in comps(full^H) if C&retained)
        if not options: return False
        if (0,0) in options: continue
        minimal=tuple(sorted((a,b) for a,b in options if not any(
            (c,d)!=(a,b) and c&~a==0 and d&~b==0 for c,d in options)))
        clauses.add(minimal)
    clauses=tuple(sorted(clauses,key=len))
    @lru_cache(None)
    def sat(L,R):
        best=None
        for opts in clauses:
            if any(a&~L==0 and b&~R==0 for a,b in opts): continue
            viable=[(a,b) for a,b in opts if not (a&R or b&L)]
            if not viable: return False
            if best is None or len(viable)<len(best): best=viable
            if len(best)==1: break
        if best is None: return True
        return any(sat(L|a,R|b) for a,b in best)
    return sat(0,0)


def random_region(rng,p,b,r,n,thick):
    es={}
    # Connected core, plus arbitrary positive components of W-B.
    for i in range(1,b): es[(rng.randrange(i),i)]=rng.randint(1,r)
    for i in range(b):
        for j in range(i+1,b):
            if rng.random()<.20: es[(i,j)]=rng.randint(1,r)
    for i in range(b,n):
        j=rng.randrange(i)
        es[(j,i)]=r if thick and j>=b else rng.randint(1,r)
        for j in range(i):
            if rng.random()<.12: es[(j,i)]=r if thick and j>=b else rng.randint(1,r)
    return Region(n,[(u,v,w) for (u,v),w in sorted(es.items())],p,b,r)


def star_region(p,r,counts,attachments):
    es=[(i-1,i,1) for i in range(1,p)]; n=p
    for count,ports in zip(counts,attachments):
        for _ in range(count):
            for i,w in ports: es.append((i,n,w))
            n+=1
    return Region(n,es,p,p,r)


def thick_component_region(p,r,m,ports,kind):
    es=[(i-1,i,1) for i in range(1,p)]
    if kind=='clique': es += [(p+i,p+j,r) for i,j in combinations(range(m),2)]
    elif kind=='wheel':
        es += [(p,p+i,r) for i in range(1,m)]
        es += [(p+i,p+1+(i%(m-1)),r) for i in range(1,m)]
    elif kind=='path': es += [(p+i,p+i+1,r) for i in range(m-1)]
    elif kind=='star': es += [(p,p+i,r) for i in range(1,m)]
    else: raise ValueError(kind)
    es += [(a,p+i,w) for a,i,w in ports]
    return Region(p+m,es,p,p,r)


def run():
    rng=random.Random(141201)
    regions=[]; rejects=0; checks=tight_checks=0; low_tight=0; large_groups=0; caps=0
    for _ in range(360):
        p=rng.choice([2,3,4]); b=p+rng.randrange(2); r=rng.randint(2,5)
        n=b+rng.randint(0, min(5,10-b)); W=random_region(rng,p,b,r,n,rng.random()<.65)
        if not W.qualifies: rejects+=1; continue
        regions.append(W)
    # A path with a genuinely nonmonochromatic terminal-tight low cut.
    for p,r in [(3,3),(3,4),(4,4)]:
        es=[(0,p,1),(p,p+1,1),(p+1,1,1)]+[(i-1,i,1) for i in range(2,p)]
        W=Region(p+2,es,p,p,r)
        assert not W.qualifies
        rejects+=1
    # Distinct internal topologies and sizes with the same unary/capped profile.
    for p,r in [(2,2),(2,3),(3,3),(3,4),(4,4)]:
        for ports in [[(0,0,1)],[(0,0,1),(1,1,1)],[(0,0,1),(1,0,1)]]:
            for m in [p+1,p+2]:
                for kind in ['clique','wheel']+(['path','star'] if len(ports)==1 else []):
                    W=thick_component_region(p,r,m,ports,kind)
                    assert W.qualifies; regions.append(W)
    # Same capped group counts above M, and many small/large groups.
    for p,r in [(2,2),(2,3),(3,2),(3,3)]:
        M=r+2*p
        for m in [0,1,2*(p-1),2*(p-1)+1,M,M+1]:
            W=star_region(p,r,[m],[[(0,1)]])
            assert W.qualifies; regions.append(W)
    buckets=defaultdict(list)
    for W in regions:
        low_tight+=len(W.tight)
        large_groups+=sum(len(ds)>2*(W.p-1) for _,ds in W.groups)
        caps+=sum(len(ds)>W.M for _,ds in W.groups)
        keys=list(W.traces)
        # Forced opposite root sets, including multi-root traces.
        byS=defaultdict(list)
        for k in keys: byS[k[1]].append(k)
        S_pairs=[(S,Q) for S in byS for Q in byS if not S&Q]
        for _ in range(90):
            S,Q=rng.choice(S_pairs); a=rng.choice(byS[S]); b=rng.choice(byS[Q])
            z,t=W.check_pair(a,b); checks+=z; tight_checks+=t
        buckets[W.profile].append(W)
    # Full exact decisions for distinct region sizes/structures sharing a profile.
    pairs=[]
    for ws in buckets.values():
        for a,b in combinations(ws,2):
            if a.edges!=b.edges: pairs.append((a,b))
    rng.shuffle(pairs)
    decisions=yes=zero=0; distinct_sizes=0
    for W,V in pairs[:90]:
        distinct_sizes+=W.n!=V.n
        for case in range(6):
            p,r=W.p,W.r; extra=rng.randint(0,2)
            # Exterior indexing: 0..p-1 terminals, p..p+extra-1 new vertices.
            A=[]
            for j in range(p,p+extra): A.append((rng.randrange(j),j,rng.randint(1,r)))
            for i,j in combinations(range(p+extra),2):
                if rng.random()<.22: A.append((i,j,rng.randint(0,r)))
            q=sum(w==0 for i,j,w in A); h=r+q+rng.randrange(2)
            R0=sum(1<<i for i in range(p+extra) if rng.random()<.75)
            if not R0: R0=1
            if case==0:
                # Explicit positive cases when the retained set has enough vertices.
                h=r; extra=max(0,r-p); q=0
                A=[(i,j,r) for i,j in combinations(range(p+extra),2)]
                R0=(1<<(p+extra))-1
            elif case==1:
                # A singleton retained set is itself a hitter.
                R0=1; h=max(h,2)
            def glue(U):
                def f(i): return i if i<p else U.n+i-p
                return U.n+extra, list(U.edges)+[(f(i),f(j),w) for i,j,w in A], sum(1<<f(i) for i in range(p+extra) if R0>>i&1)
            n,e,R=glue(W); n2,e2,R2=glue(V)
            if max(n,n2)>14 or h>6: continue
            a=exact_directional(n,e,h,r,R); b=exact_directional(n2,e2,h,r,R2)
            assert a==b,(W.edges,V.edges,A,h,r,R0,a,b)
            decisions+=1; yes+=a; zero+=bool(q)
    print(json.dumps(dict(seed=141201,qualifying=len(regions),rejected=rejects,terminal_tight_low_shores=low_tight,
        large_groups=large_groups,capped_groups=caps,mono_pair_partition_checks=checks,tightening_checks=tight_checks,
        profiles=len(buckets),distinct_region_pairs=len(pairs),pairs_with_distinct_sizes=distinct_sizes,
        exact_directional_decisions=decisions,yes=yes,no=decisions-yes,zero_contexts=zero),indent=2))

if __name__=='__main__': run()
