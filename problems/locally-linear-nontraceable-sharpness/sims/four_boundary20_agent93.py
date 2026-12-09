#!/usr/bin/env python3
"""Necessary CNF for nontraceable locally linear graphs with 4 boundary cycles.
Generalizes A24's five-boundary encoder and A37's four-boundary splice criteria.
All path and cycle implications express explicit concatenations/splices. No
converse or completeness of the path constructors is assumed. The local
incidence/rank conditions are exact. A global orbit minimum satisfies symmetry.
"""
from itertools import combinations, product
from pathlib import Path
import argparse, hashlib

class Formula:
    def __init__(self): self.n=0; self.clauses=[]
    def var(self): self.n+=1; return self.n
    def add(self,*lits):
        assert all(0<abs(x)<=self.n for x in lits)
        self.clauses.append(tuple(lits))
    def both(self,*xs):
        y=self.var()
        for x in xs: self.add(-y,x)
        self.add(y,*(-x for x in xs)); return y
    def either(self,*xs):
        y=self.var()
        for x in xs: self.add(-x,y)
        self.add(-y,*xs); return y
    def write(self,path):
        with open(path,'w',encoding='ascii',newline='\n') as out:
            out.write(f'p cnf {self.n} {len(self.clauses)}\n')
            for c in self.clauses: out.write(' '.join(map(str,c))+' 0\n')

def encode(lengths,witnesses=(),symmetry=True,rank=True,exclude_separator=False,exclude_core=False):
    assert tuple(sorted(lengths))==tuple(lengths) and len(lengths)==4 and min(lengths)>=4 and sum(lengths)==20
    f=Formula(); V=range(20); K=range(4); full=15
    groups=[]; own={}; pred={}; succ={}; start=0
    for g,d in enumerate(lengths):
        group=tuple(range(start,start+d)); groups.append(group); start+=d
        for i,v in enumerate(group): own[v]=g; pred[v]=group[i-1]; succ[v]=group[(i+1)%d]
    pair=lambda u,v: (min(u,v),max(u,v))
    boundary={pair(v,succ[v]) for v in V}
    E=list(combinations(V,2)); e={}; poss=set()
    for u,v in E:
        x=f.var(); e[u,v]=e[v,u]=x
        if (u,v) in boundary: f.add(x); poss.add((u,v))
        elif own[u]==own[v] and lengths[own[u]]==4: f.add(-x)
        else: poss.add((u,v))
    t={uv:[] for uv in E}; triangles=[]
    for u,v,w in combinations(V,3):
        es=((u,v),(u,w),(v,w))
        if all(a in poss for a in es):
            z=f.both(*(e[a] for a in es)); triangles.append((u,v,w,z))
            for a in es: t[a].append(z)
    for uv in E:
        ts=t[uv]
        if uv in boundary:
            f.add(*ts)
            for a,b in combinations(ts,2): f.add(-a,-b)
        elif uv in poss:
            for i in range(len(ts)): f.add(-e[uv],*ts[:i],*ts[i+1:])
            for a,b,c in combinations(ts,3): f.add(-a,-b,-c)
    for q in combinations(V,4):
        es=list(combinations(q,2))
        if all(a in poss for a in es): f.add(*(-e[a] for a in es))
    if rank:
        ranks={}; parents={}
        for v in V:
            for w in V:
                if v==w or pair(v,w) not in poss: continue
                ranks[v,w]=[f.var() for _ in range(18)]; parents[v,w]=[]
                R=ranks[v,w]
                for i in range(17): f.add(-R[i+1],R[i])
                if w==pred[v]: f.add(-R[0])
        for a,b,c,tv in triangles:
            for v,u,w in ((a,b,c),(b,a,c),(c,a,b)):
                for p,q in ((u,w),(w,u)):
                    if q==pred[v]: continue
                    z=f.var(); parents[v,q].append(z); f.add(-z,tv)
                    R=ranks[v,p]; S=ranks[v,q]
                    f.add(-z,S[0]);f.add(-z,-R[-1])
                    for i in range(17): f.add(-z,-R[i],S[i+1])
        for (v,w),xs in parents.items():
            if w!=pred[v]: f.add(-e[v,w],*xs)
    for mask in range(1,full,2):
        f.add(*(e[u,v] for u,v in E if ((mask>>own[u])^(mask>>own[v]))&1))
    # The A24 closed-trail leaf lemma applies if both putative sole-neighbor
    # groups are quadrilaterals; no other leaf restrictions are imposed.
    for g,h in product(K,repeat=2):
        if g!=h and lengths[g]==lengths[h]==4:
            f.add(*(e[u,v] for u in groups[g] for k in K if k not in (g,h) for v in groups[k]))
    def lex_leader(p):
        q=None
        for u,v in E:
            x,y=e[u,v],e[p[u],p[v]]
            if x==y: continue
            if q is None: f.add(-x,y)
            else: f.add(-q,-x,y)
            r=f.var()
            if q is None: f.add(x,y,r);f.add(-x,-y,r)
            else: f.add(-r,q);f.add(-q,x,y,r);f.add(-q,-x,-y,r)
            f.add(-r,-x,y);f.add(-r,x,-y); q=r
    if symmetry:
        for group in groups:
            d=len(group)
            for sign in (-1,1):
                for shift in range(d):
                    if (sign,shift)==(1,0): continue
                    p=list(V)
                    for i,u in enumerate(group): p[u]=group[(sign*i+shift)%d]
                    lex_leader(p)
        for g,h in combinations(groups,2):
            if len(g)==len(h):
                p=list(V)
                for u,v in zip(g,h): p[u],p[v]=v,u
                lex_leader(p)
    # P(S,u,v): exists a Hamilton path on union of groups S, endpoints u,v.
    # For single groups, include all endpoint pairs, boundary cuts true,
    # and additional paths from exact single-chord rotations.
    members={S:tuple(v for v in V if S>>own[v]&1) for S in range(1,full+1)}
    paths={}
    for S,vs in members.items():
        for u,v in combinations(vs,2):
            x=f.var();paths[S,u,v]=paths[S,v,u]=x
            if S.bit_count()==1 and (u,v) in boundary: f.add(x)
            if S==full: f.add(-x)
    # Rotate any boundary Hamilton path at either endpoint using one chord.
    for g,group in enumerate(groups):
        d=len(group); S=1<<g
        for i in range(d):
            for sign in (-1,1):
                seq=[group[(i+sign*j)%d] for j in range(d)]
                for j in range(2,d-1):
                    # reverse prefix through seq[j-1]; chord seq[0]-seq[j]
                    f.add(-e[seq[0],seq[j]],paths[S,seq[j-1],seq[-1]])
    # Splices between original cycles.
    splices=[]
    for g,h in combinations(K,2):
        S=(1<<g)|(1<<h)
        bg=[uv for uv in sorted(boundary) if own[uv[0]]==g]
        bh=[uv for uv in sorted(boundary) if own[uv[0]]==h]
        for u,v in bg:
            for w,z in bh:
                for a,b in ((w,z),(z,w)):
                    cond=(-e[u,a],-e[v,b]); x=f.both(e[u,a],e[v,b])
                    retained=[uv for uv in bg+bh if uv not in ((u,v),(w,z))]+[(u,a),(v,b)]
                    for c,d in retained: f.add(*cond,paths[S,c,d])
                    splices.append((g,h,(u,v),(w,z),x,tuple(retained)))
    # Two distinct group-pair splices yield two covering cycles or one
    # 3-group cycle and a singleton. The original boundary edge in the
    # common group must be different (then retained after first splice).
    for a,b in combinations(splices,2):
        if a[:2]==b[:2]: continue
        common=set(a[:2])&set(b[:2])
        if not common:
            f.add(-a[4],-b[4]); continue
        g=next(iter(common)); ea=a[2] if a[0]==g else a[3]; eb=b[2] if b[0]==g else b[3]
        if ea!=eb: f.add(-a[4],-b[4])
    # Binary composition on disjoint group sets. Ordered endpoints are
    # enumerated for each of the two paths.
    for S in range(1,full+1):
        if S.bit_count()<2: continue
        A=(S-1)&S
        while A:
            B=S^A
            if A<B:
                for u,v in product(members[A],repeat=2):
                    p=paths.get((A,u,v))
                    if p is None: continue
                    for w,z in product(members[B],repeat=2):
                        q=paths.get((B,w,z))
                        if q is not None: f.add(-p,-q,-e[v,w],paths[S,u,z])
            A=(A-1)&S
    # Forbid the explicit two untouched C4 + six singleton obstruction.
    # If all cross-component edges after deleting an alternating 6-set
    # vanish, eight components remain, impossible for a Hamilton path.
    # A nontraceable graph with no such obstruction satisfies each clause.
    if exclude_separator:
        for g,h in combinations([i for i in K if lengths[i]==4],2):
            rest=[i for i in K if i not in (g,h)]
            if any(lengths[i]%2 for i in rest): continue
            for parity in product(range(2),repeat=2):
                Sdel={v for i,p in zip(rest,parity) for j,v in enumerate(groups[i]) if j%2==p}
                comps=[groups[g],groups[h]]+[(v,) for i in rest for v in groups[i] if v not in Sdel]
                assert len(Sdel)==6 and len(comps)==8
                f.add(*(e[u,v] for A,B in combinations(comps,2) for u in A for v in B))
    # Saturated four-cut obstruction: alternating vertices T of the C8,
    # four isolated opposite-parity vertices in G-T, and in each C4 an
    # opposite pair with no neighbors outside that C4 in G-T.
    if exclude_core:
        assert lengths==(4,4,4,8) or list(lengths)==[4,4,4,8]
        for p in range(2):
            T=set(groups[3][p::2]); ears=set(groups[3])-T; core=set(V)-set(groups[3])
            forbidden={pair(u,v) for u in ears for v in set(V)-T if v!=u}
            for choices in product(range(2),repeat=3):
                bad=set(forbidden)
                for g,j in enumerate(choices):
                    for u in groups[g][j::2]:
                        bad.update(pair(u,v) for v in core-set(groups[g]))
                f.add(*(e[u,v] for u,v in sorted(bad)))
    for line in witnesses:
        kind,*raw=line.split(); vs=list(map(int,raw))
        assert len(vs)==len(set(vs)) and all(v in V for v in vs)
        if kind=='C':
            assert len(vs)>=4; hub,*rim=vs
            f.add(*(-e[a,b] for a,b in [(hub,x) for x in rim]+list(zip(rim,rim[1:]+rim[:1]))))
        elif kind=='P':
            assert len(vs)==20
            f.add(*(-e[a,b] for a,b in zip(vs,vs[1:]) if pair(a,b) not in boundary))
        else: raise ValueError(line)
    return f

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('lengths',type=int,nargs=4);p.add_argument('output');p.add_argument('--witnesses');p.add_argument('--no-symmetry',action='store_true');p.add_argument('--no-rank',action='store_true');p.add_argument('--exclude-separator',action='store_true');p.add_argument('--exclude-core',action='store_true')
    a=p.parse_args(); ws=Path(a.witnesses).read_text().splitlines() if a.witnesses else []
    f=encode(a.lengths,ws,not a.no_symmetry,not a.no_rank,a.exclude_separator,a.exclude_core);f.write(a.output)
    print(f'{a.lengths}: {f.n} variables, {len(f.clauses)} clauses, {len(ws)} witnesses, SHA256 {hashlib.sha256(Path(a.output).read_bytes()).hexdigest()}')
if __name__=='__main__':main()
