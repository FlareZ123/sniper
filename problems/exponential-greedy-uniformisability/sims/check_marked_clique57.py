#!/usr/bin/env python3
"""Independent exact diagnostics for marked-clique extension theorem (A57).
No numerical optimization or unbounded inference from finite checks.
"""
from collections import deque, defaultdict
from fractions import Fraction as F
from itertools import combinations, product
from random import Random


def graph(n, edges):
    g = [set() for _ in range(n)]
    for a,b in edges:
        g[a].add(b); g[b].add(a)
    return g


def components(n, U):
    g=graph(n,U); owner=[-1]*n; color=[0]*n; blocks=[]; kinds=[]
    for v in range(n):
        if owner[v]>=0: continue
        j=len(blocks); owner[v]=j; Q=[v]; block=[]; bip=True
        for a in Q:
            block.append(a)
            for b in g[a]:
                if owner[b]<0:
                    owner[b]=j; color[b]=1-color[a]; Q.append(b)
                elif color[b]==color[a]: bip=False
        m=sum(len(g[a]) for a in block)//2
        k='iso' if m==0 else 'tree' if m==len(block)-1 else 'odd' if m==len(block) and not bip else 'bad'
        blocks.append(block); kinds.append(k)
    return g,owner,color,blocks,kinds


def peel(n,U,M):
    g,own,col,blocks,kinds=components(n,U)
    if 'bad' in kinds: return None
    active={j for j,k in enumerate(kinds) if k=='tree'}
    counts=[[0,0] for _ in kinds]; incoming=[[] for _ in kinds]
    def inc(a,b):
        counts[a[0]][a[1]]+=1; incoming[b].append(a)
    for a,b in M:
        i,j=own[a],own[b]; ki,kj=kinds[i],kinds[j]
        if ki==kj=='odd': return None
        if ki=='tree' and kj=='tree':
            inc((i,col[a]),j); inc((j,col[b]),i)
        elif ki=='tree' and kj=='odd': inc((i,col[a]),i)
        elif kj=='tree' and ki=='odd': inc((j,col[b]),j)
    queue=deque(i for i in active if 0 in counts[i]); selected={}; order=[]
    while queue:
        i=queue.popleft()
        if i not in active or 0 not in counts[i]: continue
        selected[i]=counts[i].index(0); active.remove(i); order.append(i)
        for j,c in incoming[i]:
            if j in active:
                counts[j][c]-=1
                if counts[j][c]==0: queue.append(j)
    if active: return None
    S={v for v in range(n) if kinds[own[v]]=='odd' or (own[v] in selected and col[v]==selected[own[v]])}
    return S,list(reversed(order)),(g,own,col,blocks,kinds)


def top_support_oracle(n,U,M):
    """Independent: enumerate actual top support; equality classes among
    low neighbors, then strict comparisons forced by off-target marked edges.
    Only compare when U components already valid (universality, not just one target).
    """
    g=graph(n,U); full=graph(n,U|M)
    for mask in range(1<<n):
        S={v for v in range(n) if mask>>v&1}
        if any(not g[v] for v in S): continue
        if any(a not in S and b not in S for a,b in U): continue
        if any(a in S and b in S for a,b in M): continue
        if any((g[v]-S) and (full[v]&S) for v in S): continue
        root=list(range(n))
        def find(a):
            while root[a]!=a: a=root[a]
            return a
        for a in S:
            low=list(g[a]-S)
            for b in low[1:]: root[find(b)]=find(low[0])
        A=set()
        for a,b in M:
            if b in S: a,b=b,a
            if a in S and g[a]-S:
                A.add((find(next(iter(g[a]-S))),find(b)))
        # Independent transitive closure, includes loops.
        for k in range(n):
            A|={(a,b) for a,c in A for d,b in A if c==d==k}
        if all(a!=b for a,b in A): return True
    return False


def edge_law(n,K,M,x,z):
    """Exact aggregated maximal-clique law via first and second races."""
    denom=[F(0)]*n
    for a,b in K:
        e=(a,b); denom[a]+=x[b]+z.get(e,0); denom[b]+=x[a]+z.get(e,0)
    W=sum(x)+sum(z.values())
    ans={e:(z.get(e,0)+x[e[0]]*(x[e[1]]+z.get(e,0))/denom[e[0]]+x[e[1]]*(x[e[0]]+z.get(e,0))/denom[e[1]])/W for e in K}
    assert sum(ans.values())==1
    return ans


def literal(n,K,M,x,z):
    E=set(K); ids={}; rates=x[:]
    for e in sorted(M):
        t=len(rates); ids[e]=t; rates.append(z[e]); E|={(e[0],t),(e[1],t)}
    G=graph(len(rates),E); out=defaultdict(F)
    def visit(C,R,mass):
        if not R:
            out[tuple(sorted(C))]+=mass; return
        W=sum(rates[i] for i in R)
        for i in R: visit(C+[i],R&G[i],mass*rates[i]/W)
    visit([],set(range(len(rates))),F(1))
    return {e:out[e+(ids[e],) if e in M else e] for e in K}


def design(n,U,M,rng):
    K=U|M; result=peel(n,U,M); assert result is not None
    S,order,(g,own,col,blocks,kinds)=result
    # For odd-unicycle top blocks use arbitrary positive top rates and
    # obtain the local q by the literal two-race formula. Other q free.
    q={}; x=[F(0)]*n; z={}; odd_vertices=set()
    for i,k in enumerate(kinds):
        if k!='odd': continue
        V=set(blocks[i]); odd_vertices|=V
        E={e for e in U if e[0] in V}; B={e for e in M if set(e)&V}
        assert all(len(set(e)&V)==1 for e in B)
        for a in V: x[a]=F(rng.randrange(1,11))
        for e in B: z[e]=F(rng.randrange(1,11))
        D={a:sum(x[b] for b in g[a])+sum(z[e] for e in B if a in e) for a in V}
        for a,b in E: q[a,b]=x[a]*x[b]/D[a]+x[b]*x[a]/D[b]
        for e in B:
            a=next(iter(set(e)&V)); q[e]=z[e]+x[a]*z[e]/D[a]
    for e in K:
        if e not in q: q[e]=F(rng.randrange(1,31))
    Z=sum(q.values()); q={e:v/Z for e,v in q.items()}; x=[v/Z for v in x]; z={e:v/Z for e,v in z.items()}
    A=S-odd_vertices; low=set(range(n))-S
    u={}; c={}
    for i,k in enumerate(kinds):
        if k=='iso': u[blocks[i][0]]=F(1)
        if k!='tree': continue
        B=set(blocks[i])-S; b=min(B); u[b]=F(1); Q=[b]
        for b in Q:
            for a in g[b]:
                if a in c: continue
                e=tuple(sorted((a,b))); c[a]=q[e]/u[b]
                for d in g[a]:
                    if d not in u:
                        u[d]=q[tuple(sorted((a,d)))]/c[a]; Q.append(d)
        assert B<=u.keys()
    order=order+[i for i,k in enumerate(kinds) if k=='iso']; scale={}
    cross=[]
    for e in M:
        if set(e)&A:
            a=next(iter(set(e)&A)); b=next(iter(set(e)-{a})); assert b in low
            cross.append((e,a,b))
    for i in order:
        inbound=[F(2)*c[a]*u[b]/(scale[own[a]]*q[e]) for e,a,b in cross if own[b]==i]
        scale[i]=F(1)/(1+sum(inbound))
    c={a:v/scale[own[a]] for a,v in c.items()}; u={b:v*scale[own[b]] for b,v in u.items()}
    zl={}
    for e,a,b in cross:
        zl[e]=q[e]/c[a]-u[b]; assert zl[e]>0
    for a in A: x[a]=sum(q[e] for e in K if a in e)
    for e in M:
        if not (set(e)&S): z[e]=q[e]
    assert sum(x)+sum(z.values())==1
    L=sum(u.values())+sum(zl.values()); assert all(x[a]>0 for a in S)
    # Odd top cores have a positive top-neighbor denominator.
    D=[sum(x[b] for b in g[a])+sum(z[e] for e in M if a in e and e in z) for a in odd_vertices]
    dmin=min(D,default=F(1)); assert dmin>0
    for eps in (F(1,13), F(1,1237)):
        xx=[x[a] if a in S else eps*u[a] for a in range(n)]; zz={**z,**{e:eps*v for e,v in zl.items()}}
        p=edge_law(n,K,M,xx,zz)
        tv=sum(abs(p[e]-q[e]) for e in K)/2
        assert tv<=eps*L*(1+1/dmin)
        if len(K)<=8: assert p==literal(n,K,M,xx,zz)
        if not odd_vertices:
            assert all(p[e]>=q[e]/(1+eps*L) for e in K)
            assert tv<=eps*L/(1+eps*L)
    return len(odd_vertices)>0


def main():
    rng=Random(57061207); census=success=designs=odd=0
    for n in range(2,6):
        pairs=list(combinations(range(n),2))
        for mask in range(1,1<<len(pairs)):
            K={e for i,e in enumerate(pairs) if mask>>i&1}; G=graph(n,K)
            if any(not g for g in G) or any(G[a]&G[b] for a,b in K): continue
            E=sorted(K)
            for m in range(1<<len(E)):
                M={e for i,e in enumerate(E) if m>>i&1}; U=K-M
                p=peel(n,U,M); kinds=components(n,U)[-1]; census+=1
                if 'bad' not in kinds:
                    assert (p is not None)==top_support_oracle(n,U,M),(n,U,M)
                if p is not None:
                    success+=1
                    if rng.randrange(5)==0: odd+=design(n,U,M,rng); designs+=1
    # Larger random bipartite and triangle-free graphs, with arbitrary
    # markings, plus explicit odd-unicycle cores and random pendant marks.
    for _ in range(1400):
        n=rng.randrange(4,13); K=set(); G=graph(n,K)
        edges=list(combinations(range(n),2)); rng.shuffle(edges)
        for a,b in edges:
            if rng.randrange(3)==0 and not (G[a]&G[b]): K.add((a,b)); G[a].add(b); G[b].add(a)
        if any(not g for g in G): continue
        M={e for e in K if rng.randrange(3)!=0}; U=K-M
        p=peel(n,U,M); kinds=components(n,U)[-1]; census+=1
        if 'bad' not in kinds: assert (p is not None)==top_support_oracle(n,U,M),(n,U,M)
        if p is not None:
            success+=1; odd+=design(n,U,M,rng); designs+=1
    for n in (5,7,9):
        U={tuple(sorted((i,(i+1)%n))) for i in range(n)}
        for _ in range(20):
            m=n+4; M={(rng.randrange(n),n+i) for i in range(4)}
            assert peel(m,U,M) is not None
            odd+=design(m,U,M,rng); designs+=1
    # Marked cycle corollary: every odd cycle, and exactly even cycles
    # with at least one mark of each alternating parity.
    for n in range(4,13):
        E=[tuple(sorted((i,(i+1)%n))) for i in range(n)]; K=set(E)
        for m in range(1<<n):
            M={e for i,e in enumerate(E) if m>>i&1}
            pred=n%2==1 or (any(i%2==0 and m>>i&1 for i in range(n)) and any(i%2==1 and m>>i&1 for i in range(n)))
            assert (peel(n,K-M,M) is not None)==pred
    print(f'PASS {census} marked graph cases, {success} feasible, {designs} exact rate designs ({odd} odd-core), 8176 marked-cycle masks')

if __name__=='__main__': main()
