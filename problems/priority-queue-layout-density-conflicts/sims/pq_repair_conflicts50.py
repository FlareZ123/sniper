#!/usr/bin/env python3
"""Exact abstract signed-demand repair with bounded conflict neighborhoods.

Variables are positive integers 1..n. A signed 2-CNF literal is +/- variable.
An optional edge is (nonzero cycle-column integer, positive inactivity CNF).
The repair solver requires each chosen edge to admit a compatible unit bundle
whose open incompatibility neighborhood has size <= budget. No bundle-size bound.
"""
from collections import defaultdict
from itertools import combinations, product
from functools import reduce
from operator import xor
from random import Random
import sys


def implication(n, F):
    g=[[] for _ in range(2*n)]; rev=[[] for _ in g]
    def ix(a):return 2*(abs(a)-1)+(a<0)
    for C in F:
        if not C:return None,None
        assert 1<=len(C)<=2 and all(0<abs(a)<=n for a in C)
        a,b=ix(C[0]),ix(C[-1])
        for u,v in ((a^1,b),(b^1,a)):
            g[u].append(v);rev[v].append(u)
    return g,rev


def sat(n,F,units=()):
    g,rev=implication(n,list(F)+[(x,) for x in units])
    if g is None:return None
    seen=set();order=[]
    for root in range(2*n):
        if root in seen:continue
        seen.add(root);stack=[(root,0)]
        while stack:
            u,j=stack[-1]
            if j<len(g[u]):
                v=g[u][j];stack[-1]=(u,j+1)
                if v not in seen:seen.add(v);stack.append((v,0))
            else:order.append(u);stack.pop()
    cs=[-1]*(2*n);k=0
    for root in reversed(order):
        if cs[root]>=0:continue
        cs[root]=k;stack=[root]
        while stack:
            u=stack.pop()
            for v in rev[u]:
                if cs[v]<0:cs[v]=k;stack.append(v)
        k+=1
    if any(cs[2*i]==cs[2*i+1] for i in range(n)):return None
    a={i+1 for i in range(n) if cs[2*i]>cs[2*i+1]}
    assert all(any((x>0)==(abs(x) in a) for x in C) for C in F) and all((x>0)==(abs(x) in a) for x in units)
    return a


def reach(g,root):
    seen={root};stack=[root]
    while stack:
        u=stack.pop()
        for v in g[u]:
            if v not in seen:seen.add(v);stack.append(v)
    return seen


def conflict_graph(n,F,variables):
    """For satisfiable F, p incompatible with q iff p reaches not q."""
    assert sat(n,F) is not None
    g,_=implication(n,F); rr={}
    for u in sorted(set(variables)):
        r=reach(g,2*(u-1))
        if 2*(u-1)+1 not in r:rr[u]=r
    U=set(rr)
    K={u:frozenset(v for v in U if v!=u and 2*(v-1)+1 in rr[u]) for u in U}
    assert all(u in K[v] for u in K for v in K[u])
    return K


def unit_conflict(n,F,units):
    """F satisfiable, F+units unsatisfiable; return one or two conflicting pins."""
    units=sorted(set(units));g,_=implication(n,F)
    for u in units:
        r=reach(g,2*(u-1))
        if 2*(u-1)+1 in r:return (u,)
        for v in units:
            if v!=u and 2*(v-1)+1 in r:return (u,v)
    raise AssertionError('unit extension lemma violation')


def neighborhood(K,B):
    return frozenset().union(*(K[u] for u in B))


def oracle(n,F,clauses,K,budget,excluded=(),stats=None):
    """Find a feasible bundle hitting clauses, N(B) <= budget, N(B) disjoint excluded.
    Permanently remove unavailable candidates. Search on the allowed conflict
    neighborhood S, not on the number of selected variables.
    """
    excluded=set(excluded)
    P={u for u in K if not K[u]&excluded and len(K[u])<=budget}
    C=[tuple(sorted(set(A)&P)) for A in clauses]
    if any(not A for A in C):return None
    assert all(len(A)<=2 for A in C)
    G=list(F)+C
    if sat(n,G) is None:return None
    variables=set().union(*(set(A) for A in C)); seen=set()
    def go(S):
        if len(S)>budget or S in seen:return None
        seen.add(S)
        if stats is not None:stats['oracle_nodes']=stats.get('oracle_nodes',0)+1
        available={u for u in variables if K[u]<=S}
        forced={}; choices=None
        for A in C:
            ok=[u for u in A if u in available]
            if not ok:choices=A;break
            if len(A)==2 and len(ok)==1:
                u=ok[0]; forced[u]=A[0] if A[1]==u else A[1]
        if choices is None:
            model=sat(n,G,forced)
            if model is not None:
                B=frozenset(next(u for u in A if u in available and u in model) for A in C)
                assert neighborhood(K,B)<=S and not neighborhood(K,B)&excluded
                assert sat(n,F,B) is not None
                return B
            conflict=unit_conflict(n,G,forced)
            if stats is not None:stats['unit_conflicts']=stats.get('unit_conflicts',0)+1
            choices=tuple(forced[u] for u in conflict)
        for u in choices:
            assert not K[u]<=S
            result=go(S|K[u])
            if result is not None:return result
        return None
    return go(frozenset())


def compress(K,B):
    """At most |N(B)| witness variables preserve the entire neighborhood."""
    N=neighborhood(K,B); left=set(N); small=set()
    for u in sorted(B):
        if K[u]&left:small.add(u);left.difference_update(K[u])
    assert not left and neighborhood(K,small)==N and len(small)<=len(N)
    return frozenset(small)


def representative_oracle(n,F,edges,K,ids,budget,query_budget,stats=None):
    """Each representative is (edge id, actual bundle, neighborhood, compressed bundle)."""
    reps={};seen=set()
    def visit(excluded):
        if excluded in seen:return
        seen.add(excluded)
        if stats is not None:stats['rep_queries']=stats.get('rep_queries',0)+1
        for j in ids:
            B=oracle(n,F,edges[j][1],K,budget,excluded,stats)
            if B is not None:break
        else:return
        N=neighborhood(K,B)
        reps[(j,B)]=(j,B,N,compress(K,B))
        if len(excluded)<query_budget:
            for x in sorted(N):
                assert x not in excluded
                visit(excluded|{x})
    visit(frozenset());return list(reps.values())


def repair(n,F,edges,r,syndrome,budget,stats=None):
    """Constructive budget-constrained cycle repair. Return (chosen ids, y model)."""
    F=list(F);edges=list(edges)
    model=sat(n,F)
    if model is None:return None
    if syndrome==0:return [],model
    assert r>0 and 0<syndrome<1<<r
    K=conflict_graph(n,F,(u for col,C in edges for A in C for u in A))
    if budget==0:
        # All eligible bundles have no incompatibility neighborhood, so
        # linear span is sufficient, with no restriction on the rank.
        basis={}; bundles={}
        for j,(col,C) in enumerate(edges):
            B=oracle(n,F,C,K,0,stats=stats)
            if B is None:continue
            bundles[j]=B; witness={j};x=col
            while x:
                i=x.bit_length()-1
                if i not in basis:basis[i]=(x,witness);break
                y,W=basis[i];x^=y;witness=witness^W
        x=syndrome;witness=set()
        while x:
            i=x.bit_length()-1
            if i not in basis:return None
            y,W=basis[i];x^=y;witness^=W
        used=set().union(*(bundles[j] for j in witness))
        model=sat(n,F,used);assert model is not None
        return sorted(witness),model
    bycol=defaultdict(list)
    for j,(col,C) in enumerate(edges):
        assert 0<col<1<<r
        bycol[col].append(j)
    reps={}
    for col,ids in bycol.items():
        rr=representative_oracle(n,F,edges,K,ids,budget,budget*(r-1),stats)
        if rr:reps[col]=rr
    if stats is not None:stats['rep_max']=max([stats.get('rep_max',0)]+[len(rr) for rr in reps.values()])
    for k in range(1,min(r,len(reps))+1):
        for T in combinations(reps,k):
            if reduce(xor,T,0)!=syndrome:continue
            def choose(i,selected,used):
                if i==len(T):return selected,used
                for item in reps[T[i]]:
                    j,B,N,small=item
                    if N&used:continue
                    result=choose(i+1,selected+[item],used|B)
                    if result is not None:return result
                return None
            ans=choose(0,[],frozenset())
            if ans is not None:
                selected,used=ans;model=sat(n,F,used);assert model is not None
                ids=[item[0] for item in selected]
                assert all(all(any(u in model for u in A) for A in edges[j][1]) for j in ids)
                assert reduce(xor,(edges[j][0] for j in ids),0)==syndrome
                return ids,model
    return None


def cover_solve(n,F,demands,N):
    """Exact full signed demands with small unit-conflict vertex cover.
    demands=(orientation endpoint i,j, bit, tuple positive antecedent vars).
    Return y model and orientation list or None. Find minimum K cover by search.
    """
    F=list(F);demands=list(demands)
    if sat(n,F) is None:return None
    K=conflict_graph(n,F,(u for i,j,b,A in demands for u in A))
    KE={(u,v) for u in K for v in K[u] if u<v}
    def vc(E,k):
        if not E:return set()
        if k==0:return None
        u,v=next(iter(E))
        for x in (u,v):
            a=vc({(i,j) for i,j in E if x not in (i,j)},k-1)
            if a is not None:return a|{x}
        return None
    for k in range(len(K)+1):
        cover=vc(KE,k)
        if cover is not None:break
    cover=sorted(cover);out=set(K)-set(cover)
    for mask in range(1<<len(cover)):
        S={u for i,u in enumerate(cover) if mask>>i&1}
        if any(K[u]&S for u in S):continue
        M=S|{u for u in out if not K[u]&S}
        a=sat(n,F,M);assert a is not None
        g=[[] for _ in range(N)]
        for i,j,b,A in demands:
            if any(u in a for u in A):continue
            g[i].append((j,b));g[j].append((i,b))
        xx=[None]*N;ok=True
        for i in range(N):
            if xx[i] is not None:continue
            xx[i]=0;todo=[i]
            for j in todo:
                for t,b in g[j]:
                    if xx[t] is None:xx[t]=xx[j]^b;todo.append(t)
                    elif xx[t]!=(xx[j]^b):ok=False
        if ok:return a,xx
    return None


def all_sets(xs):
    xs=list(xs)
    for k in range(len(xs)+1):
        for a in combinations(xs,k):yield frozenset(a)


def models(n,F):
    return [A for A in all_sets(range(1,n+1)) if all(any((x>0)==(abs(x) in A) for x in C) for C in F)]


def independent_K(n,F,vars):
    A=models(n,F); U={u for u in vars if any(u in M for M in A)}
    return {u:frozenset(v for v in U if u!=v and not any(u in M and v in M for M in A)) for u in U}


def brute_oracle(n,F,C,K,budget,excluded=()):
    A=models(n,F);variables=set().union(*(set(a) for a in C))&set(K)
    for B in all_sets(variables):
        if all(B&set(a) for a in C) and any(B<=M for M in A):
            N=neighborhood(K,B)
            if len(N)<=budget and not N&set(excluded):return B
    return None


def brute_repair(n,F,edges,r,syndrome,budget):
    A=models(n,F);U={u for col,C in edges for a in C for u in a};K=independent_K(n,F,U)
    for M in A:
        reachable={0}
        for col,C in edges:
            if any(all(B&set(a) for a in C) and len(neighborhood(K,B))<=budget
                   for B in all_sets(M&set(K)&set().union(*(set(a) for a in C)))):
                reachable|={x^col for x in reachable}
        if syndrome in reachable:return True
    return False


def random_formula(rng,n,m):
    return [tuple((1 if rng.randrange(2) else -1)*rng.randrange(1,n+1) for _ in range(rng.randrange(1,3))) for _ in range(m)]


def random_pos(rng,n,m):
    return [tuple(sorted(set(rng.randrange(1,n+1) for _ in range(rng.randrange(1,3))))) for _ in range(m)]


def test():
    rng=Random(504244);stats={};oracle_count=0;repair_count=0;cover_count=0
    for _ in range(3200):
        n=rng.randrange(1,9);F=random_formula(rng,n,rng.randrange(12));A=models(n,F)
        assert (sat(n,F) is not None)==bool(A)
        if not A:continue
        K=conflict_graph(n,F,range(1,n+1));assert K==independent_K(n,F,range(1,n+1))
        # Exhaustive pin set equivalence on each small instance.
        for B in all_sets(range(1,n+1)):
            assert any(B<=M for M in A)==(B<=set(K) and all(not K[u]&B for u in B))
        C=random_pos(rng,n,rng.randrange(1,10));d=rng.randrange(n+1);Q=set(rng.sample(range(1,n+1),rng.randrange(n+1)))
        a=oracle(n,F,C,K,d,Q,stats);b=brute_oracle(n,F,C,K,d,Q)
        assert (a is None)==(b is None),(n,F,C,d,Q,a,b)
        oracle_count+=1
    for _ in range(1300):
        n=rng.randrange(1,8);r=rng.randrange(1,5);F=random_formula(rng,n,rng.randrange(8))
        E=[(rng.randrange(1,1<<r),random_pos(rng,n,rng.randrange(1,5))) for _ in range(rng.randrange(1,9))]
        d=rng.randrange(n+1);D=rng.randrange(1<<r)
        ans=repair(n,F,E,r,D,d,stats);b=brute_repair(n,F,E,r,D,d)
        assert (ans is not None)==b,(n,F,E,r,D,d,ans,b)
        repair_count+=1
    for _ in range(700):
        # More densely feasible branches with a specified negative conflict
        # graph, plus positive binary edge formulas; tests the representative
        # oracle beyond random formulas that already reject at preprocessing.
        n=rng.randrange(3,9);r=rng.randrange(2,5)
        F=[(-u,-v) for u,v in combinations(range(1,n+1),2) if rng.random()<0.22]
        E=[(rng.randrange(1,1<<r),random_pos(rng,n,rng.randrange(1,5))) for _ in range(rng.randrange(3,10))]
        d=rng.randrange(0,4);D=rng.randrange(1<<r)
        ans=repair(n,F,E,r,D,d,stats);b=brute_repair(n,F,E,r,D,d)
        assert (ans is not None)==b,(n,F,E,r,D,d,ans,b)
        repair_count+=1
    # Explicit forced-unit conflict: a naive allowed-neighborhood search that
    # only branches on empty clauses can incorrectly reject here.
    F=[(-1,-2),(-3,-4)];K=conflict_graph(4,F,range(1,5));st={}
    B=oracle(4,F,[(1,3),(2,4)],K,3,stats=st)
    assert B is not None and st.get('unit_conflicts',0)>0,(B,st)
    for _ in range(900):
        n=rng.randrange(1,7);N=rng.randrange(2,7);F=random_formula(rng,n,rng.randrange(7));D=[]
        for j in range(rng.randrange(1,12)):
            u,v=rng.sample(range(N),2);b=rng.randrange(2);A=tuple(rng.sample(range(1,n+1),min(n,rng.randrange(3))))
            D.append((u,v,b,A))
        ans=cover_solve(n,F,D,N)
        brute=any(all(any(y in M for y in A) or ((u in X)^(v in X))==b for u,v,b,A in D)
                  for M in models(n,F) for X in all_sets(range(N)))
        assert (ans is not None)==brute,(n,N,F,D,ans,brute)
        cover_count+=1
    print('PASS',oracle_count,'bundle-oracle and exhaustive pin tests;',repair_count,'full repair tests;',cover_count,'cover solver tests',stats,flush=True)
    # Long bundles but conflict-neighborhood size 1: adjacent classes share
    # one conflicting marker, every optional edge has many free required pins.
    for t in (8,40,120,400):
        r=4;n=2;F=[(-1,-2)];E=[]
        for i in range(r):
            for j in range(2):
                B=[1+j] if i<2 else []
                B+=list(range(n+1,n+t+1));n+=t
                E.append((1<<i,[(v,) for v in B]))
        s={};ans=repair(n,F,E,r,(1<<r)-1,1,s)
        assert ans is not None and len(ans[0])==r
        print('long bundles',t,'variables',n,'budget 1',s,flush=True)


if __name__=='__main__':test()
