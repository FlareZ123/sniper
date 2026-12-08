#!/usr/bin/env python3
"""CNF necessary for a nontraceable locally linear graph on five boundary C4s.
All auxiliary path clauses are one-way sound implications, not a converse.
The optional C/P witnesses are explicit neighborhood cycles/Hamilton paths.
"""
from itertools import combinations, product
from pathlib import Path
import argparse, hashlib

class Formula:
    def __init__(self):
        self.n = 0
        self.clauses = []
    def var(self):
        self.n += 1
        return self.n
    def add(self,*lits):
        assert all(0 < abs(x) <= self.n for x in lits)
        self.clauses.append(tuple(lits))
    def both(self,*xs):
        y=self.var()
        for x in xs: self.add(-y,x)
        self.add(y,*(-x for x in xs))
        return y
    def write(self,path):
        with open(path,'w',encoding='ascii',newline='\n') as out:
            out.write(f'p cnf {self.n} {len(self.clauses)}\n')
            for c in self.clauses: out.write(' '.join(map(str,c))+' 0\n')

def encode(witnesses=(), symmetry=True, joins=True):
    f=Formula(); V=range(20); K=range(5)
    groups=[tuple(range(4*g,4*g+4)) for g in K]
    own=lambda v: v//4
    boundary={tuple(sorted((4*g+i,4*g+(i+1)%4))) for g in K for i in range(4)}
    E=list(combinations(V,2))
    e={}; poss=set()
    for u,v in E:
        x=f.var(); e[u,v]=e[v,u]=x
        if (u,v) in boundary: f.add(x); poss.add((u,v))
        elif own(u)==own(v): f.add(-x)
        else: poss.add((u,v))
    # Triangles must use only possible edges; same-boundary diagonals are absent.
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
    # Exact connectedness of every induced neighborhood via strictly
    # decreasing predecessor ranks. With triangle incidences the link has
    # degree 1 at the two boundary neighbors and degree 2 everywhere else;
    # connectedness therefore makes it a path.
    ranks={}; parents={}
    roots={v:4*own(v)+(v%4-1)%4 for v in V}
    for v in V:
        for w in V:
            if v==w or tuple(sorted((v,w))) not in poss: continue
            ranks[v,w]=[f.var() for _ in range(18)]
            parents[v,w]=[]
            R=ranks[v,w]
            for i in range(17): f.add(-R[i+1],R[i])
            if w==roots[v]: f.add(-R[0])
    for a,b,c,tv in triangles:
        for v,u,w in ((a,b,c),(b,a,c),(c,a,b)):
            for p,q in ((u,w),(w,u)):
                if q==roots[v]: continue
                z=f.var(); parents[v,q].append(z); f.add(-z,tv)
                R=ranks[v,p]; S=ranks[v,q]
                f.add(-z,S[0]);f.add(-z,-R[-1])
                for i in range(17): f.add(-z,-R[i],S[i+1])
    for (v,w),xs in parents.items():
        if w!=roots[v]: f.add(-e[v,w],*xs)
    # Connected quotient cuts. Leaf groups are impossible by the closed-trail lemma.
    for mask in range(1,31,2):
        f.add(*(e[u,v] for u,v in E if ((mask>>own(u))^(mask>>own(v)))&1))
    for g in K:
        for h in K:
            if g!=h:
                f.add(*(e[u,v] for u in groups[g] for k in K if k not in (g,h) for v in groups[k]))
    # Lex minimum in the orbit under dihedral changes and cycle permutations.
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
            f.add(-r,-x,y);f.add(-r,x,-y)
            q=r
    if symmetry:
        for g in K:
            for sign in (-1,1):
                for shift in range(4):
                    if (sign,shift)==(1,0): continue
                    p=list(V)
                    for i,u in enumerate(groups[g]): p[u]=groups[g][(sign*i+shift)%4]
                    lex_leader(p)
        for g,h in combinations(K,2):
            p=list(V)
            for u,v in zip(groups[g],groups[h]): p[u],p[v]=v,u
            lex_leader(p)
    # P(S,u,v): there exists a spanning path on the union of groups in S
    # with endpoints u,v. Only implications from explicit constructions.
    # For one group the only possible endpoints are adjacent; paths for any
    # other endpoint pairs are never used as premises.
    members={S:tuple(v for v in V if S>>own(v)&1) for S in range(1,32)}
    paths={}
    for S,vs in members.items():
        for u,v in combinations(vs,2):
            if S.bit_count()==1 and (u,v) not in boundary: continue
            x=f.var();paths[S,u,v]=paths[S,v,u]=x
            if S.bit_count()==1: f.add(x)
            if S==31: f.add(-x)
    # Every explicit two-cycle splice yields a spanning cycle; every edge
    # of that new cycle can be cut to give a path of the merged pair.
    for g,h in combinations(K,2):
        S=(1<<g)|(1<<h)
        bg=[uv for uv in sorted(boundary) if own(uv[0])==g]
        bh=[uv for uv in sorted(boundary) if own(uv[0])==h]
        for u,v in bg:
            for w,z in bh:
                for a,b in ((w,z),(z,w)):
                    cond=(-e[u,a],-e[v,b])
                    for c,d in [uv for uv in bg+bh if uv not in ((u,v),(w,z))]+[(u,a),(v,b)]:
                        f.add(*cond,paths[S,c,d])
    # Join two already constructed paths using an edge at their endpoints.
    # This includes the one-block-at-a-time path DP and splice-assisted paths.
    if joins:
        for S in range(1,32):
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
    for line in witnesses:
        kind,*raw=line.split(); vs=list(map(int,raw))
        assert len(vs)==len(set(vs)) and all(v in V for v in vs)
        if kind=='C':
            assert len(vs)>=4
            hub,*rim=vs
            f.add(*(-e[a,b] for a,b in [(hub,x) for x in rim]+list(zip(rim,rim[1:]+rim[:1]))))
        elif kind=='P':
            assert len(vs)==20
            f.add(*(-e[a,b] for a,b in zip(vs,vs[1:]) if tuple(sorted((a,b))) not in boundary))
        else: raise ValueError(line)
    return f

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('output');p.add_argument('--witnesses');p.add_argument('--no-symmetry',action='store_true')
    args=p.parse_args(); ws=Path(args.witnesses).read_text().splitlines() if args.witnesses else []
    f=encode(ws,not args.no_symmetry); f.write(args.output)
    print(f'{f.n} variables, {len(f.clauses)} clauses, {len(ws)} witnesses, SHA256 {hashlib.sha256(Path(args.output).read_bytes()).hexdigest()}')
if __name__=='__main__':main()
