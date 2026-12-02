# Cographic activation packing for saturated subcubic pair groups

**Candidate analytic companion, 2 December 2026.** Unleased research packet for issues #1810/#1834, isolated on a research branch because the interactive execution cannot guarantee the normal 70-minute lease lifetime. No identity or Issue claim, no change to the authoritative results or original-problem count. Independent review and external priority are outstanding.

## Result

Let G be a finite simple subcubic graph, S a maximal zero-forcing irredundant set, k=|S|, C=cl(S), and D the residual strong supports. Assume saturation |D|=k and that every residual R component has exactly two terminal incidences (a pair group). Use the established definitions and structural lemmas in [saturated incidence](saturated-incidence-agent22.md) and [even frontier](even-zir-frontier-agent22.md). Let M be the multigraph on the connected components of G[C] obtained by suppressing each degree-two R node of the incidence multigraph; each edge is one group, including loops and parallel edges. Thus h=|E(M)|=k/2, and its cycle rank beta=h-|V(M)|+c(M) equals the cycle rank of the unsuppressed incidence graph.

For every vertex z of G, compute the set A(z) of groups active after ordinary zero-forcing closure of N[D union {z}]. Call a set Q of two distinct group edges eligible if Q is contained in A(z) for some z. An activation packing is a family of eligible pairs with disjoint edge sets and such that deleting their union from M does not increase its number of connected components.

**Theorem 1.** If an activation packing has p pairs, then

    gamma_P(G) <= k + beta(M) - p.

The bound applies to any maximal saturated S, and hence to zir when S is minimum. More generally, if disjoint nonempty group-edge sets Q_1,...,Q_p can each be activated by one seed and deleting their union preserves the component count, then

    gamma_P(G) <= k + beta(M) - sum_i (|Q_i|-1).

Both statements remain true when some groups were already active from D alone.

**Theorem 2 (structural sufficient condition).** Suppose M is loopless. Let T be a set of pairwise nonadjacent core nodes, each of degree at least three, and suppose deleting T leaves each original connected component connected and nonempty. Then

    gamma_P(G) <= k + beta(M) - |T|.

In particular, for a connected M with v core nodes and h group edges, the sharp 5/4 upper inequality holds whenever

    |T| >= ceil(h/2) - v + 1.

No upper limit on the number of terminals of a core component is required. In particular every saturated all-pair realization with M=K_(5,5) satisfies gamma_P<=62=floor(5k/4), k=50, even with arbitrary internal cores; beta=16 and four of the five nodes on one side give |T|=4. The unmodified cycle-rank bound would give 66. This condition is distinct from the existing four-terminal theorem: all ten cores here have five terminals.

## Proof of Theorem 1

Start power domination from D, so all P terminals, D supports and their private leaves are blue. For each pair in the packing, select one witnessing seed and add it; duplicate seeds only reduce the cost. By monotonicity every group in the union F of the packed pairs is now active. This uses at most p additional seeds. Because all P terminals are already blue, an inactive residual group can always be activated by seeding one of its R vertices.

Let I be the remaining inactive edges. Retain all original core nodes, including isolated nodes. Then M[I] is a spanning subgraph of M-F. Since c(M-F)=c(M), its cycle rank is beta(M)-2p; hence beta(M[I])<=beta(M)-2p.

For completeness the inherited peeling fact is especially simple for pair groups. Every terminal is good: the two-good-terminals lemma supplies both terminals of every pair. If M[I] is a nonempty forest, a leaf core node has exactly one inactive incidence p, and the good-terminal exchange chronology can be reversed with all other terminal external neighbors blue; p is singleton in that chronology and never needed as a reverse source. This observes its C-neighbor and activates its group, contradicting closedness. Thus in any closed state with some inactive group there is a cycle in M[I]. Seed any group on that cycle. Its deletion lowers cycle rank by at least one, and any extra activations cannot increase cycle rank. Repeat. At most beta(M)-2p extra seeds are needed. Once every group is active, reverse the original chronology to complete C. Total cost is at most k+p+beta(M)-2p. The same calculation gives the version with larger Q_i, replacing 2p by sum_i |Q_i|.

## Local two-group lemma

This localizes the initial all-pair lemma in [even frontier, section 4](even-zir-frontier-agent22.md), rather than assuming the unresolved late-state greedy rule.

Let K be one core component incident to at least two distinct pair groups. If none of its groups is active at a closed state containing N[D], then a single seed in K activates at least two distinct groups incident to K.

Proof. Suppose no such seed exists. Every terminal p of K has a unique C-neighbor v(p), which is white (otherwise its group activates); in particular no adjacent pair of terminals is possible. Fix an original legal chronology S to C, restricting its directed forcing paths to K. Each nontrivial path ends with v(p)->p; singleton paths consist of a terminal in S. Paths are induced: a chord to a later nonconsecutive vertex would block the earlier forward force.

For every nontrivial path ending at p, the opposite terminal p' in its pair group supplies a genuine maximality witness: for some s in S and C0=cl(S minus {s}), p' and its C-neighbor are blue, p is white, and adding p inert to C0 recovers the missing seed by C-only nonterminal forces. (This is the two-good-terminals witness, not mere port redundancy.) Because p is not originally a seed and is inert, the first newly enabled C force must originate at v(p). Consequently v(p) is blue in C0, and, if v(p) is not in S, it has exactly two white C-neighbors before adding p, namely p and the first newly forced vertex. Since v(p) was itself forced in C0, it has a third, blue neighbor. Its C-degree is three.

If any v(p) of a nontrivial original path is not a seed, choose one of maximum original coloring time among the nontrivial path port neighbors in K. Its third neighbor x, besides its path predecessor and p, is on another original forcing path (the induced-path property). If x precedes that path's last nonterminal v(q) strictly, the forward force by x requires v(p) blue, and v(q) is colored strictly later than v(p), contradiction. Therefore x is either another nontrivial path port neighbor v(q), or a singleton terminal q. If q belongs to a different group, seeding v(p) observes the two port neighbors (for singleton q, its port neighbor is v(p) itself), activating both groups. If q is the opposite terminal of p's own pair group, use the witness supplied by q. In C0, x is blue, and the path predecessor of v(p) must be white to permit the first force after adding p. Therefore x was the only possible source that colored the nonseed v(p). When x=q singleton, it is inert, impossible. When x=v(q), the nonseed q is already blue in C0 and must have been forced by its sole C-neighbor v(q); that source has already used its one force, also impossible.

Hence every nontrivial port neighbor is a seed. Every nontrivial forcing path in K now has length one; its nonterminal is v(p). Assign each nonterminal the group of its terminal, and each singleton terminal its own group. Because K is connected and has at least two group labels, there is an edge between different labels. It cannot join two terminals (both would already be active). If it joins two nonterminals, seeding either observes both port neighbors. If it joins a singleton terminal to a nonterminal, that nonterminal is the singleton's port neighbor and also the other group's port neighbor. Both cases activate two groups. Contradiction.

This lemma is valid when other core components already have active groups, provided the selected K has no active incidences; it does not assert a two-group seed in an arbitrary partially active core.

## Proof of Theorem 2

Take the baseline closed state from D. For each K in T choose two distinct incident groups that are both active after at most one extra seed, as follows. If two are already active, use any seed (or none). If exactly one is active, seed any other incident group. If none is active, apply the local lemma. Thus obtain one eligible pair for each K; the pairs are disjoint because T is independent and M has no loops. Remove the chosen two edges per K from M. The induced complement M-T remains connected in each original component. Each K retains at least one edge to that complement since its degree is at least three, so the removal preserves the number of components. Theorem 1 gives the bound.

For connected M, beta=h-v+1, k=2h and floor(k/4)=floor(h/2). Substitution gives the stated sharp-ratio condition. More generally one can apply it componentwise or use the global beta formula.

## Computation and next steps

The eligible-pair family is computable by one ordinary closure per candidate seed (polynomial time in G). A deterministic greedy packing repeatedly selects an unused eligible pair whose deletion preserves the component count; each test is a connectivity check. The exact optimization is a cographic matroid matching problem: make one parallel copy of every edge occurrence in the list of eligible pairs, so that each listed pair becomes disjoint at the copy level. Independence of a selected collection means that no original edge is repeated and deleting the represented edges preserves component count. Thus maximizing the number of selected eligible pairs is precisely linear matroid parity on these copies. This observation is a formulation, not an implemented optimum solver; the elementary greedy algorithm already yields a certified bound.

The literal replay embedded below constructs saturated maximal-ZIr realizations of K_(5,5) and K_(4,5), checks every deletion and extension of S, chooses the structural packing, verifies its connectivity and all activations, and finishes by actual zero forcing. Output:

    n=275, k=50, h=25, beta=16, packed=4, PDS=54, bound=62
    n=220, k=40, h=20, beta=12, packed=3, PDS=43, bound=49

The examples use the earlier seed-group model, so their small actual PDSs are diagnostics, not separate novel graph families. The new claim is the packing bound for arbitrary internal cores and the structural sufficient condition. No claim that every loopless M admits a sufficiently large T, that every pair-group graph satisfies 5/4, or that the universal late-state greedy lemma is true. The most useful next target is to prove a cographic packing lower bound or find a genuine obstruction for incidence patterns where beta exceeds floor(h/2) by more than the obtainable packing size.

### Standalone Python 3 replay

```python
from itertools import combinations

def make_graph(n, edges):
    g=[]
    def vertex():
        g.append(set()); return len(g)-1
    def edge(a,b):
        g[a].add(b);g[b].add(a)
    ports=[[] for _ in range(n)];S=[];D=[];R=[];core=[[] for _ in range(n)]
    for i,(u,v) in enumerate(edges):
        r=vertex();R.append(r)
        for a in (u,v):
            s,p,d,l1,l2=[vertex() for _ in range(5)]
            edge(s,p);edge(p,r);edge(p,d);edge(d,l1);edge(d,l2)
            S.append(s);D.append(d);ports[a].append((i,s,p));core[a].extend((s,p))
    for row in ports:
        ss=[s for _,s,_ in row]
        if len(ss)>1:
            for a,b in zip(ss,ss[1:]+ss[:1]): edge(a,b)
    return g,set(S),set(D),R,ports,core

def closure(g,B):
    B=set(B)
    while True:
        new=set()
        for u in B:
            w=g[u]-B
            if len(w)==1:new.update(w)
        if not new:return B
        B.update(new)

def pd(g,A):
    return closure(g,set(A).union(*(g[v] for v in A)))

def components(n,edges,removed):
    adj=[set() for _ in range(n)]
    for i,(u,v) in enumerate(edges):
        if i not in removed:adj[u].add(v);adj[v].add(u)
    seen=set();c=0
    for u in range(n):
        if u in seen:continue
        c+=1;todo=[u];seen.add(u)
        while todo:
            for v in adj[todo.pop()]-seen:seen.add(v);todo.append(v)
    return c

def replay(n,edges,T):
    g,S,D,R,ports,core=make_graph(n,edges)
    assert max(map(len,g))<=3
    C=closure(g,S);assert C==set().union(*map(set,core))
    for s in S:assert s not in closure(g,S-{s})
    deletion={s:closure(g,S-{s}) for s in S}
    for x in set(range(len(g)))-C:
        assert any(s in closure(g,B|{x}) for s,B in deletion.items())
    pds=set(D);packed=set();c=components(n,edges,set());beta=len(edges)-n+c
    for u in T:
        inc={i for i,_,_ in ports[u]}
        for z in core[u]:
            active={i for i,r in enumerate(R) if r in pd(g,D|{z})}
            choices=list(combinations(sorted((active&inc)-packed),2))
            if choices:
                e,f=choices[0];packed.update((e,f));pds.add(z);break
        else:raise AssertionError('no pair')
    assert len(packed)==2*len(T) and components(n,edges,packed)==c
    assert all(R[i] in pd(g,pds) for i in packed)
    while len(pd(g,pds))<len(g):
        active={i for i,r in enumerate(R) if r in pd(g,pds)}
        cc=components(n,edges,active)
        for i in range(len(edges)):
            if i not in active and components(n,edges,active|{i})==cc:
                pds.add(R[i]);break
        else:raise AssertionError('nonempty forest failed to peel')
    assert len(pds)<=len(D)+beta-len(T)
    print(f'n={len(g)}, k={len(S)}, h={len(edges)}, beta={beta}, packed={len(T)}, PDS={len(pds)}, bound={len(D)+beta-len(T)}')

if __name__=='__main__':
    replay(10,[(a,b) for a in range(5) for b in range(5,10)],[0,1,2,3])
    replay(9,[(a,b) for a in range(4) for b in range(4,9)],[0,1,2])
```
