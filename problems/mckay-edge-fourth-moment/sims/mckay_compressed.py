#!/usr/bin/env python3
"""Finite orbital templates for degree-two edge monomials, arbitrary n>=8.
Uses only the fixed 8-vertex orbit classification and exact binomial counts.
"""
from itertools import combinations, combinations_with_replacement
from collections import Counter, defaultdict
from math import comb
from functools import lru_cache
from mckay_exact_triples import System, Interval


def C(n,k):return comb(n,k) if 0<=k<=n else 0

def vertices(z):return set().union(*map(set,z))

@lru_cache(None)
def patterns(u,t,full=True):
    E=list(combinations(range(u+t),2));outside=set(range(u,u+t));Z=combinations_with_replacement(E,2) if full else combinations(E,2)
    return [z for z in Z if outside<=vertices(z)]

class Templates:
    def __init__(self,full=True):
        self.ref=System(8);self.full=full;self.base=self.ref.base if full else self.ref.base[:2]
        self.reps=[(z,w) for z,w in self.ref.reps if full or (z[0]!=z[1] and w[0]!=w[1])]
        self.rows=[' '.join(''.join(map(str,e)) for e in (*z,*w)) for z,w in self.reps]
        self.ren={self.ref.idx(z,w):i for i,(z,w) in enumerate(self.reps)}
        self.no=len(self.reps);self.groups=[];self.orbren=[]
        for k in range(len(self.base)):
            G=self.ref.parts[k][1];ids=[i for i,g in enumerate(G) if full or g[0][0]!=g[0][1]]
            self.groups.append([G[i] for i in ids]);self.orbren.append({j:i for i,j in enumerate(ids)})
        self.blocks=[];self.sizetab=[];self.rowcache={};self.colorcache={}
        for k,base in enumerate(self.base):
            b=len(vertices(base));G=self.groups[k];sizes=[];block=[]
            for g in G:
                z=g[0];t=len(vertices(z)-vertices(base));num,rem=divmod(len(g),C(8-b,t));assert rem==0
                sizes.append((b,t,num))
                U=sorted(vertices(z)|vertices(base));u=len(U);arr=[]
                for t0 in range(5):
                    tab=Counter()
                    for w in patterns(u,t0,full):
                        # map relative labels to the actual union followed by fresh labels
                        labels=U+list(range(max(U)+1,max(U)+1+t0));ww=tuple(sorted(tuple(sorted((labels[a],labels[b]))) for a,b in w))
                        tab[self.orb(k,ww),self.idx(z,ww)]+=1
                    arr.append(tab)
                block.append((u,arr))
            self.blocks.append(block);self.sizetab.append(sizes)
        assert self.no==(40 if full else 28)
        assert [len(g) for g in self.groups]==([26,23,12] if full else [21,19])
    def normal(self,z,w):
        k=self.ref.kind(z);e,f=z
        if k==0:
            c=next(iter(set(e)&set(f)));fixed=[c]+sorted((set(e)|set(f))-{c})
        elif k==1:fixed=list(e)+list(f)
        else:fixed=list(e)
        rest=sorted(vertices(w)-set(fixed));p={v:i for i,v in enumerate(fixed+rest)}
        ww=tuple(sorted(tuple(sorted((p[a],p[b]))) for a,b in w))
        return k,ww
    def orbit_orig(self,z,w):
        k,ww=self.normal(z,w);return k,self.ref.parts[k][0][ww]
    def idx(self,z,w):return self.ren[self.ref.ren[self.orbit_orig(z,w)]]
    def orb(self,k,w):return self.orbren[k][self.orbit_orig(self.base[k],w)[1]]
    def sizes(self,n,k):return [num*C(n-b,t) for b,t,num in self.sizetab[k]]
    def restricted_counts(self,n,k):
        sizes=self.sizes(n,k);m=len(sizes);out=[]
        for i,(u,arr) in enumerate(self.blocks[k]):
            row=[[0]*self.no for _ in range(m)]
            for t,tab in enumerate(arr):
                mul=sizes[i]*C(n-u,t)
                for (j,a),cnt in tab.items():row[j][a]+=mul*cnt
            out.append(row)
        assert all(out[i][j]==out[j][i] for i in range(m) for j in range(m))
        assert sum(sizes)==C(C(n,2)+int(self.full),2)
        return out
    def colors(self,k,pattern):
        """For fixed base, count every second-coordinate orbit and edge-color pair.
        Returns tables indexed by (external count, count of B-colored externals).
        """
        key=k,tuple(pattern)
        if key in self.colorcache:return self.colorcache[key]
        z=self.base[k];u=len(vertices(z));assert vertices(z)==set(range(u));out={}
        for t in range(5):
            for b in range(t+1):
                B=set(pattern)|set(range(u,u+b));tab=Counter()
                for w in patterns(u,t,self.full):
                    a,c=sorted(sum(v in B for v in e) for e in w)
                    tab[self.orb(k,w),self.idx(z,w),a,c]+=1
                out[t,b]=tab
        self.colorcache[key]=out;return out
    def colored_counts(self,n,s,k,pattern):
        u=len(vertices(self.base[k]));v=len(pattern);out=Counter()
        for (t,b),tab in self.colors(k,pattern).items():
            mul=C(s-v,b)*C(n-s-u+v,t-b)
            if mul:
                for key,cnt in tab.items():out[key]+=mul*cnt
        return out
    def candidate_patterns(self,n,s,k):
        u=len(vertices(self.base[k]))
        return [p for j in range(u+1) if 0<=s-j<=n-u for p in combinations(range(u),j)]
    def kernel_eqs(self,n,s,el,A,B):
        x=[A,B,el(1)];out=[]
        for k in range(len(self.base)):
            for pattern in self.candidate_patterns(n,s,k):
                cnt=self.colored_counts(n,s,k,pattern);row=[el(0)]*self.no
                for (_,i,a,b),c in cnt.items():row[i]+=el(c)*x[a]*x[b]
                if row not in out:out.append(row)
        return out
    def projected(self,n,s,k,pattern,a,b):
        x=[a,b,Interval(1) if isinstance(a,Interval) else 1];sizes=self.sizes(n,k);out=[0]*len(sizes)
        for (j,_,u,v),c in self.colored_counts(n,s,k,pattern).items():out[j]+=c*x[u]*x[v]
        return [v/c for v,c in zip(out,sizes)]

