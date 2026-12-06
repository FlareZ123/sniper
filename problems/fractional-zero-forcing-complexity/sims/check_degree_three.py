#!/usr/bin/env python3
"""Literal graph diagnostics for the subcubic fort realization.
No external dependency; exact finite diagnostics only.
The universal proof is analytic plus FortDegreeThree.lean, not extrapolation.
"""
from itertools import combinations, product
from collections import defaultdict, deque

class Graph:
    def __init__(self): self.adj=[]
    def vertex(self):
        x=len(self.adj); self.adj.append(set()); return x
    def edge(self,a,b):
        assert a!=b and b not in self.adj[a]
        self.adj[a].add(b); self.adj[b].add(a)
    def fort(self,S):
        return bool(S) and all(len(N&S)!=1 for v,N in enumerate(self.adj) if v not in S)
    def verify_structure(self,connected):
        assert max(map(len,self.adj),default=0)<=3
        col={}
        components=0
        for i in range(len(self.adj)):
            if i in col: continue
            components+=1; col[i]=0; q=deque([i])
            while q:
                x=q.popleft()
                for y in self.adj[x]:
                    if y in col: assert col[y]!=col[x]
                    else: col[y]=1-col[x]; q.append(y)
        if connected: assert components==1

def base_tree(g,leaves,extra=0):
    """Return all clone vertices and unordered tree edges, not graph edges."""
    h=len(leaves); assert h>=1
    block=list(leaves); E=[]
    if h==2:E=[tuple(leaves)]
    elif h==3:
        x=g.vertex();block.append(x); E=[(x,l) for l in leaves]
    elif h>=4:
        I=[g.vertex() for _ in range(h-2)];block+=I
        E=list(zip(I,I[1:]))+[(I[0],leaves[0]),(I[0],leaves[1])]
        E += [(I[i],leaves[i+1]) for i in range(1,len(I)-1)]
        E += [(I[-1],leaves[-2]),(I[-1],leaves[-1])]
    for _ in range(extra):
        v=g.vertex();block.append(v)
        if E:
            a,b=E.pop();E.extend([(a,v),(v,b)])
        else: E.append((leaves[0],v))
    assert len(E)==len(block)-1
    return block,E

def realize(checks, mode='fractional', L=None):
    assert all(2<=len(C)<=3 and len(set(C))==len(C) for C in checks)
    g=Graph(); occurrences=defaultdict(list); per=[]
    for C in checks:
        row=[]
        for v in C:
            x=g.vertex();occurrences[v].append(x);row.append(x)
        per.append(row)
    blocks={}; edges=[]
    def bsize(h): return 1 if h==1 else 2*h-2
    C0=max(bsize(len(l)) for l in occurrences.values())
    for v,l in occurrences.items():
        extra=C0-bsize(len(l)) if mode=='cardinality' else 0
        B,E=base_tree(g,l,extra);blocks[v]=B;edges.extend(E)
    ordinary=[]; protected=[]; baseline=[]; paths=[]
    for row in per:
        Q=[g.vertex() for _ in range(2 if mode=='fractional' else 1)]
        for q in Q:
            for x in row:g.edge(q,x)
        ordinary.extend(Q)
        if mode=='fractional':baseline.append(tuple(Q))
    for x,y in edges:
        c=g.vertex();g.edge(c,x);g.edge(c,y);protected.append(c)
        if mode=='fractional':
            r,a,b=[g.vertex() for _ in range(3)]
            g.edge(c,r);g.edge(r,a);g.edge(r,b);baseline.append((a,b));paths.append((c,r,a,b))
        else:
            assert L and L%2==0
            P=[c]+[g.vertex() for _ in range(L)]
            for a,b in zip(P,P[1:]):g.edge(a,b)
            paths.append(tuple(P))
    return g,blocks,ordinary,protected,baseline,paths

def powerset(items):
    items=list(items)
    for mask in range(1<<len(items)):
        yield {x for i,x in enumerate(items) if mask>>i&1}

def stop(checks,S):return bool(S) and all(len(set(C)&S)!=1 for C in checks)

def input_connected(checks):
    todo=set(x for C in checks for x in C)
    seen={next(iter(todo))}
    while True:
        new=seen|{x for C in checks if seen&set(C) for x in C}
        if new==seen:return seen==todo
        seen=new

def inspect_fractional(checks, exhaustive):
    g,B,ordinary,protected,pairs,P=realize(checks)
    g.verify_structure(input_connected(checks))
    charged=set(x for T in pairs for x in T)
    assert len(charged)==2*len(pairs)
    assert all(g.fort(set(T)) for T in pairs)
    clones=set(x for b in B.values() for x in b)
    assert not charged&clones
    lifts=0
    for S in powerset(B):
        F={x for v in S for x in B[v]}
        assert g.fort(F)==stop(checks,S)
        lifts+=1
    count=0
    if exhaustive:
        # Enumerate every low-charge fort, using only two locally necessary facts:
        # a selected cherry center forces two charged leaves; if an equality
        # checker is selected and its center is not, its cherry must contain a leaf.
        opts=[set()]+[{q} for q in ordinary]
        for c,r,a,b in P:
            opts.extend([{a},{b},{a,c},{b,c}])
        for S in powerset(clones):
            for R in opts:
                F=S|R
                if not g.fort(F):continue
                count+=1
                chosen={v for v,b in B.items() if S&set(b)}
                assert all(not S&set(b) or set(b)<=S for b in B.values())
                assert stop(checks,chosen)
    return lifts,count

def cover_system(n,E):
    # Critic's two-activation paired system, then ternary reduction.
    a,b=2*n,2*n+2; checks=[(2*i,2*i+1) for i in range(n+2)];nextv=2*n+4
    def gate(s,p,q):
        nonlocal nextv
        x,y=nextv,nextv+1;nextv+=2
        checks.extend([(p,p+1,x),(q,q+1,y),(s,x,y)])
    for v in range(n): gate(2*v,a,b)
    for u,v in E:
        gate(a,2*u,2*v);gate(b,2*u,2*v)
    return checks

def cardinal_system(n,E):
    # All activation variables equal, each vertex uses two, each edge one.
    a=list(range(n,n+2*n+len(E)));checks=list(zip(a,a[1:]))
    checks += [(v,a[2*v],a[2*v+1]) for v in range(n)]
    checks += [(a[2*n+j],u,v) for j,(u,v) in enumerate(E)]
    return checks,a

def path_checks():
    tested=0
    for L in range(2,18,2):
        for b in product((False,True),repeat=L+1):
            if not any(b):continue
            if any(not b[i] and b[i-1]!=b[i+1] for i in range(1,L)):continue
            if not b[L] and b[L-1]:continue
            assert all(b[i] or b[i+1] for i in range(1,L,2))
            tested+=1
    return tested

def main():
    count=lifts=small=0
    # Every nonempty subfamily of the distinct two/three-variable checks
    # on three variables; also repeated checks and four-variable examples.
    pool=list(combinations(range(3),2))+[(0,1,2)]
    for I in powerset(range(len(pool))):
        if not I:continue
        C=[pool[i] for i in I];x,y=inspect_fractional(C,True);count+=1;lifts+=x;small+=y
    for C in [[(0,1),(0,1)],[(0,1,2)]*3,[(0,1),(0,2),(0,3)],[(0,1,2),(1,2,3)]]:
        x,y=inspect_fractional(C,True);count+=1;lifts+=x;small+=y
    print('Exact stopping systems:',count,'clone lift checks:',lifts,'low-charge forts:',small)
    print('Exact pendant-path admissible nonzero patterns:',path_checks())
    print('PASS')
if __name__=='__main__':main()
