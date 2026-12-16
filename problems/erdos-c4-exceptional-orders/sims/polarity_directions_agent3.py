#!/usr/bin/env python3
"""Exact small-field projection and symmetric completion checks.
Integer encodings a+bu for F9 use u^2=2, with a,b in F3.
No external packages or direction classification assumptions in the finite census.
"""
from collections import Counter, deque
from itertools import combinations

class Field:
    def __init__(self,p,extension=False):
        self.p=p;self.q=p*p if extension else p;self.extension=extension
        q=self.q
        def add(a,b):
            if not extension:return (a+b)%p
            return (a%p+b%p)%p+p*((a//p+b//p)%p)
        def mul(a,b):
            if not extension:return a*b%p
            return ((a%p)*(b%p)+2*(a//p)*(b//p))%p+p*(((a%p)*(b//p)+(a//p)*(b%p))%p)
        assert not extension or p==3
        self.A=[[add(a,b) for b in range(q)] for a in range(q)]
        self.M=[[mul(a,b) for b in range(q)] for a in range(q)]
        self.N=[row.index(0) for row in self.A]
        self.C=[a if not extension else self.M[self.M[a][a]][a] for a in range(q)]
        assert all(self.C[self.C[a]]==a for a in range(q))
        assert all(len(set(self.M[a]))==q for a in range(1,q))
    def b(self,i,k,u,herm):
        A,M,N,C=self.A,self.M,self.N,self.C
        return A[M[C[i] if herm else i][k]][N[C[u] if herm else u]]


def projection_columns(F,G,i,herm=False):
    """All possible columns at u=0 of residual E satisfying BE=BD."""
    q=F.q;G=tuple(sorted(G));S=tuple(k for k in range(q) if k not in G)
    b=F.b
    true=tuple(b(i,k,0,herm) for k in range(q))
    target=[sum(1<<b(k,l,true[k],herm) for k in S) for l in G]
    assert all(t.bit_count()==len(S) for t in target)
    opts={}
    for k in S:
        opts[k]=[]
        for y in range(q):
            z=tuple(1<<b(k,l,y,herm) for l in G)
            if all(a&t for a,t in zip(z,target)):
                opts[k].append((y,z))
    order=sorted(S,key=lambda k:len(opts[k]));v=list(true);out=[]
    def dfs(j,used):
        if j==len(order):
            assert used==target
            out.append(tuple(v));return
        k=order[j]
        for y,z in opts[k]:
            if any(a&t for a,t in zip(z,used)):continue
            v[k]=y;dfs(j+1,[a|t for a,t in zip(z,used)])
    dfs(0,[0]*len(G))
    assert true in out and len(set(out))==len(out)
    return out


def all_group_census(F,g,herm=False):
    q=F.q;hist=Counter();optionhist=Counter();example=None
    for G in combinations(range(q),g):
        groups={i:projection_columns(F,G,i,herm) for i in range(q) if i not in G}
        active=sum(len(x)>1 for x in groups.values())
        if F.extension and q==9 and g==3:
            x,y,z=G
            collinear=F.A[x][F.A[y][z]]==0
            assert bool(active)==collinear
        hist[active]+=1;optionhist.update(map(len,groups.values()))
        if active and example is None:
            i=next(i for i,cols in groups.items() if len(cols)>1)
            example=(G,i,groups[i])
    print('q',q,'g',g,'herm',herm,'active groups',dict(sorted(hist.items())),
          'column options',dict(sorted(optionhist.items())))
    if example:print(' first nontrivial G,i',example[:2])
    return hist,optionhist,example


def symmetric_completions(F,G,herm=False):
    """Exact CSP: all residual columns have allowed projection, then pairwise
    symmetry and Gram identities. Arc consistency + exhaustive branching.
    Good-good and good-residual identities are already fixed by projections.
    """
    q=F.q;G=set(G);S=set(range(q))-G;V=[(i,u) for i in sorted(S) for u in range(q)];n=len(V)
    b,A,N,C=F.b,F.A,F.N,F.C
    base={i:projection_columns(F,G,i,herm) for i in S}
    opts=[]
    for i,u in V:
        shift=N[C[u] if herm else u]
        opts.append([tuple(A[y][shift] for y in col) for col in base[i]])
    masks=[[[] for _ in range(n)] for _ in range(n)]
    for a,(i,u) in enumerate(V):
        for d,(j,v) in enumerate(V):
            if a==d:continue
            for row in opts[a]:
                m=0
                for k,row2 in enumerate(opts[d]):
                    if (row[j]==v)!=(row2[i]==u):continue
                    if sum(x==y for x,y in zip(row,row2))!=(i!=j):continue
                    m|=1<<k
                masks[a][d].append(m)
    def ac(D,queue):
        while queue:
            a=queue.popleft();d=D[a]
            if not d:return False
            for c in range(n):
                if a==c:continue
                m=0
                for k,mm in enumerate(masks[a][c]):
                    if d>>k&1:m|=mm
                dc=D[c]&m
                if dc!=D[c]:
                    if not dc:return False
                    D[c]=dc;queue.append(c)
        return True
    hist=Counter();nodes=0;solutions=[]
    def dfs(D):
        nonlocal nodes
        nodes+=1
        a=min((a for a in range(n) if D[a].bit_count()>1),key=lambda a:D[a].bit_count(),default=-1)
        if a<0:
            rows={(i,u):tuple(b(i,k,u,herm) for k in range(q)) for i in G for u in range(q)}
            rows.update({v:opts[a][D[a].bit_length()-1] for a,v in enumerate(V)})
            # Independently recheck ALL permutation block, symmetry, Gram conditions.
            for i in range(q):
                for j in range(q):
                    assert {rows[i,u][j] for u in range(q)}==set(range(q))
                    for u in range(q):assert rows[j,rows[i,u][j]][i]==u
            for (i,u),row in rows.items():
                for (j,v),row2 in rows.items():
                    assert sum(x==y for x,y in zip(row,row2))==(q if (i,u)==(j,v) else int(i!=j))
            fixed=1+sum(row[i]==u for (i,u),row in rows.items());hist[fixed]+=1
            solutions.append((fixed,rows));return
        for k in range(len(opts[a])):
            if D[a]>>k&1:
                E=D.copy();E[a]=1<<k
                if ac(E,deque([a])):dfs(E)
    D=[(1<<len(x))-1 for x in opts]
    if ac(D,deque(range(n))):dfs(D)
    print('full symmetric completions q',q,'G',sorted(G),'herm',herm,
          'nodes',nodes,'absolute-count histogram',dict(sorted(hist.items())))
    return hist,solutions


def prime_character_small():
    out={}
    for p in (3,5,7,11,13,17,19,23,29,31,37,41):
        Q={x*x%p for x in range(1,p)};M={t for t in range(1,p) if t!=1 and t*(t-1)%p in Q}
        best=max(len(({(c+x)%p for x in R}|{c})&M) for c in range(p) for R in (Q,set(range(1,p))-Q))
        out[p]=best
    print('prime character intersections',out)
    assert out=={3:0,5:1,7:2,11:4,13:5,17:5,19:6,23:8,29:9,31:10,37:11,41:13}


def main():
    prime_character_small()
    h,o,e=all_group_census(Field(13),5)
    assert h=={0:1209,2:78} and o=={1:10140,2:156}
    F=Field(3,True)
    for herm in (False,True):
        h,o,e=all_group_census(F,3,herm)
        assert h=={0:72,6:12} and o=={1:432,6:72}
        # All 12 collinear triples are equivalent under a simultaneous affine
        # change of group labels with matching symbol shifts (proof in note).
        h,s=symmetric_completions(F,{0,1,2},herm)
        assert h==({10:3,22:1} if not herm else {16:3,28:1})
        if herm:
            rows=next(rows for a,rows in s if a==16)
            print(' explicit a=16 residual rows (i,u order):')
            for i in range(3,9):
                print(i,' '.join(''.join(map(str,rows[i,u])) for u in range(9)))
    print('PASS')

if __name__=='__main__':main()
