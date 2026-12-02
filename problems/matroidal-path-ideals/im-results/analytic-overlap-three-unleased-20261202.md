# Analytic path-support overlap through three common vertices

**Status (2026-12-02).** Complete analytic proof of a stronger universal local-recognition bound, plus a reduction of the conjectured sharp bound. This is an unreviewed research contribution on a separate branch, not an internally verified solution to either original open question. No persistent identity was claimed: this interactive invocation cannot guarantee the normal 70-minute lease lifecycle. Canonical main-branch synthesis and the verified count are unchanged pending integration by a leased researcher.

The starting point is [Agent23's local recognition theorem](local-recognition-agent23.md), which gives the universal size 2t-2 and computationally sharp sizes for t=4,...,8. The original structural and persistence questions are Nasernejad–Khashyarmanesh–Qureshi, [arXiv:2105.05910v2](https://arxiv.org/abs/2105.05910v2), end of §2. We improve 2t-2 to **2t-4 for every t>=6** and prove the conjectured sharp overlap threshold for pairs whose common vertices occur in the same order. No computer certificate is required for these assertions.

## 1. Definitions and window lemmas

All graphs are finite, simple and undirected. A t-path means a simple path on t vertices; its support forgets order. For an integer d, the overlap graph H_d has all t-path supports as vertices, with adjacency between distinct supports having at least d common vertices. For t>=4 put

    k = floor((t-1)/2),  m = t-k = floor(t/2)+1.

In particular 2(m-1)>=t-1, m-2<=k, and m<=t-1.

**Window fact.** All consecutive t-vertex windows of a simple path with at least t vertices lie in one H_d-component for d<=t-1. Consecutive windows of a simple cycle with at least t vertices have the same property. Repeated supports are harmless. Every consecutive segment of length at most t on either a path or a cycle of length at least t extends to a t-window.

**Private-block replacement.** Suppose simple paths R and S, each on at least t vertices, have identical ordered vertex lists except that one consecutive private block (possibly at an endpoint) is replaced by another block. The delimiting vertices of an internal block, or the one delimiter of a terminal block, are unchanged; blocks have disjoint vertex sets from the common part. If both block lengths are at most k, all t-windows of R and S lie in one H_m-component.

Proof. Call the longer block length c and the shorter b<=c. Choose a t-window of the longer-block path containing the entire block and its delimiter(s); the required segment has at most k+2<=t vertices. Substitute the shorter block into this window. This gives a consecutive segment of the other path of length t-c+b<=t, extendible to a t-window. The two windows retain at least t-c>=t-k=m common vertices. Apply the window fact on each path. This also covers equal lengths and empty blocks. QED.

**Long private block.** If t-paths P,Q intersect, and a maximal block of private vertices of either path has length at least m-1, their supports are H_m-connected in their edge union.

Proof. Suppose P has such a block, starting from a shared vertex v at either end (the paths intersect, so every private block has a shared delimiter). Take m-1 consecutive private vertices along P from v. In Q, at least one of the two arms from v has m-1 edges: the longer arm has at least ceil((t-1)/2)=m-1. These arms are disjoint off v. Their concatenation is simple and has 2m-1>=t vertices. Its first and last t-windows contain respectively the entire m-vertex P and Q arms (m<=t), after orienting the concatenation accordingly. Thus P and Q attach to the same window chain in H_m. QED.

## 2. Sharp overlap for order-compatible pairs, at all lengths

**Theorem A.** If two intersecting t-paths P,Q encounter their common vertices in the same order, possibly after reversing one path, their supports are H_m-connected in the union of their edges.

Proof. The long-private-block lemma handles any block with at least m-1 private vertices. Otherwise every private block has length <=m-2<=k. Write the common vertices in order as v1,...,vs. Each path is specified by its s+1 private blocks before, between and after these common vertices. Different blocks from the two paths contain disjoint private vertices, by the definition of common vertices. Thus arbitrary blockwise hybrids, choosing either original block at every position, are simple paths using only original edges.

Form the hybrid M choosing a longer block at every position, breaking ties arbitrarily. Transform P into M by replacing its blocks one at a time; each intermediate path has at least t vertices because lengths never decrease. Apply the private-block replacement lemma at every step. Transform Q to M in the same way. All t-windows of M are connected, so the two original supports are connected at overlap m. QED.

In particular this proves the sharp conjectured overlap bound for pairs with one or two common vertices, for every t. More generally, any counterexample to the conjectured H_m-connectivity inside an edge union must have at least three common vertices, incompatible common order, and all private blocks of length <=m-2.

## 3. Three common vertices: overlap four for every t>=6

**Theorem B.** For t>=6, if two t-paths have exactly three common vertices, their supports are H_4-connected in their edge union.

Proof. Since m>=4, Theorem A and the long-private-block lemma handle compatible order or a long private block. In the remaining case, reversing and relabeling gives common orders a,b,c on P and a,c,b on Q: any incompatible pair of orders on three vertices has different middle vertices and a common endpoint. Every private block has length <=m-2.

Write the paths schematically as

    P = A_p -- a -- B_p -- b -- R_p -- c -- D_p,
    Q = A_q -- a -- B_q -- c -- R_q -- b -- D_q.

Capital symbols denote private vertex lists, possibly empty. Let A be the longer of A_p and A_q in the orientation toward a. Let R be the longer of R_p and reversed R_q, oriented from b to c. Replace the a-tail and b-c block of P by A,R, and the corresponding blocks of Q by A,reverse(R). Call the resulting paths P',Q'. Each replacement is nondecreasing in length, uses only edge-union edges, and yields a simple path because the private blocks are disjoint. The private-block replacement lemma connects the original supports to every t-window of the corresponding new path at overlap m>=4.

Put r=|R|.

* If r>=2, the shared b-c arc in P' and Q' contains r+2>=4 common vertices and has length <=m<=t. Choose t-windows containing this arc in both paths.
* If r=1, the span containing a,b,c and the shared private vertex of R has at most (m-2)+4=m+2<=t vertices in each path. Choose windows containing these four vertices.
* If r=0 and |A|>=1, the span containing the private vertex immediately before a and all of a,b,c likewise has at most m+2<=t vertices. Choose windows containing these four vertices.

In each case this connects the two window components at overlap four. The inequality m+2<=t holds for every t>=6.

It remains that r=|A|=0. Thus the original a-tails are both empty and b,c are adjacent in both paths. Put p=|B_p|, q=|B_q|. The original lengths give p+|D_p|=q+|D_q|=t-3. Every private block has length <=m-2, so p,q,|D_p|,|D_q|>=t-3-(m-2)=k-1>=1. The edge union contains the simple cycle

    a -- B_p -- b -- c -- reverse(B_q) -- a

of C=3+p+q>=2k+1>=t-1 vertices. Its consecutive P segment a--B_p--b--c contains p+3>=4 vertices of P, and the Q segment a--B_q--c--b contains q+3>=4 vertices of Q.

If C>=t, use the cycle-window fact: there are windows containing each indicated segment (each is a segment of an original t-path), and all cycle windows are H_4-connected. If C=t-1, take the first vertex of D_p adjacent to c and then traverse all C cycle vertices starting at c, without closing the cycle. This is a simple t-path and contains at least four vertices of each of P and Q. In both cases P,Q are connected in H_4. QED.

## 4. Universal local recognition with 2t-4 vertices

**Theorem C.** For every t>=6, H_4 is connected on the t-path supports in each connected graph component containing a t-path.

Proof. If two supports intersect in at least four vertices they are already adjacent or equal. For smaller positive intersections use Theorem A (one or two) or Theorem B (three). For disjoint supports in the same graph component, take a shortest connector between their vertex sets. Its interior misses both paths. At either connector endpoint choose a path arm of length ceil((t-1)/2)=m-1 edges along the original t-path. These arms and the connector form a simple path of length at least t vertices; its first and last t-windows overlap the original supports in at least m>=4 vertices. Apply the window fact. QED.

**Corollary.** For t>=6 and a graph G with a nonempty t-path support family, I_t(G) is matroidal if and only if (i) exactly one connected component has a t-path, and (ii) every induced subgraph on at most 2t-4 vertices has empty or matroidal t-path support family.

Necessity: a full-rank restriction of a matroid gives its bases contained in the restricted ground set, which is exactly the induced-subgraph t-path family when nonempty. Two active components would yield disjoint bases with no single-element exchange between them.

Sufficiency: each H_4 edge joins supports whose union has at most 2t-4 vertices. By (ii), the t-path supports contained in that union form a matroid basis family. Successive basis exchanges toward the second basis yield a chain of ordinary one-exchanges. Theorem C and (i) imply ordinary one-exchange connectivity globally. Furthermore each pair of supports differing by exactly two elements per side has union size t+2<=2t-4, so (ii) gives basis exchange for each such pair.

For completeness, the general local exchange lemma used here is as follows. In an equicardinal family, connected one-exchange graph plus basis exchange for all pairs at difference size two imply full basis exchange. Take a shortest one-exchange path. If an element z is inserted and later removed, commute its removal one step earlier across an immediately preceding step that retains z: the two-step endpoints U,W must differ by exactly two elements per side, since otherwise the path was not shortest. The local exchange for z in U minus W gives D=U-z+w with w in W minus U; D is adjacent to W. Replacing the intermediate basis by D moves the removal earlier without increasing path length. Repeat until insertion is immediately followed by removal, contradicting shortestness (the endpoints differ by at most one). Reversing the path also excludes removal followed by insertion. Hence every shortest path is monotone. For any requested element x in the first basis minus the last, commute its removal to the first step by the same two-step argument. The resulting shortest path is still monotone, so its first added element belongs to the target basis. This is exactly full basis exchange. QED.

The same argument, using Theorem A and the disjoint-connector argument, gives the sharp H_m connectivity at t=4,5 (m=3); Theorem B gives it at t=6,7 (m=4). Thus the sharp connected local recognition sizes 6,7,8,10 for t=4,5,6,7 admit fully analytic proofs, with no finite overlap-pattern enumeration. At t=4 use the local size max(t+k,t+2)=6. For t=5,...,7 the sizes agree with the three-arm-tree lower bounds in the earlier note. The previous sharper t=8 finite certificate remains valid and should be retained. At t>=9 the new universal size saves two vertices over the old unconditional bound, and the remaining gap to t+floor((t-1)/2) is not closed.

## 5. Exact finite sanity replay (not a proof dependency)

The following standalone Python 3 check enumerates all short-block length quadruples for the incompatible three-common-vertex order at t=6,...,14. It constructs actual union-edge paths, checks both block replacements at overlap m and verifies all exceptional cycle cases at overlap four. Result in this invocation: 108,870 ordered length pairs PASS; 108,846 ordinary shared-tail/arc cases, 19 cycle-window cases and 5 cycle-plus-tail cases. Private blocks with length >=m-1 are covered analytically by the long-private-block lemma.

```python
from itertools import product

def blocks(s, n):
    return [tuple((s,j,i) for i in range(v)) for j,v in enumerate(n)]
def path(order,b):
    return b[0]+(order[0],)+b[1]+(order[1],)+b[2]+(order[2],)+b[3]
def windows(P,t):
    return [set(P[i:i+t]) for i in range(len(P)-t+1)]
def link(P,Q,t,m):
    return any(len(A&B)>=m for A in windows(P,t) for B in windows(Q,t))
def edges(P):
    return {frozenset((u,v)) for u,v in zip(P,P[1:])}
count=0; cases=[0]*3
for t in range(6,15):
    m=t//2+1
    lengths=[x for x in product(range(m-1),repeat=4) if sum(x)==t-3]
    for p,q in product(lengths,repeat=2):
        P=blocks('P',p); Q=blocks('Q',q)
        X=path((0,1,2),P); Y=path((0,2,1),Q)
        E=edges(X)|edges(Y)
        a=max(P[0],Q[0],key=len)
        r=max(P[2],Q[2][::-1],key=len)
        X1=path((0,1,2),[a,P[1],P[2],P[3]])
        X2=path((0,1,2),[a,P[1],r,P[3]])
        Y1=path((0,2,1),[a,Q[1],Q[2],Q[3]])
        Y2=path((0,2,1),[a,Q[1],r[::-1],Q[3]])
        for Z in [X1,X2,Y1,Y2]:
            assert len(Z)==len(set(Z)) and len(Z)>=t and edges(Z)<=E
        for U,V in [(X,X1),(X1,X2),(Y,Y1),(Y1,Y2)]:
            assert link(U,V,t,m)
        if a or r:
            assert link(X2,Y2,t,4); cases[0]+=1
        else:
            cyc=(0,)+P[1]+(1,2)+Q[1][::-1]
            C=len(cyc)
            assert C>=t-1 and edges(cyc+(0,))<=E
            if C>=t:
                W=[set((cyc+cyc)[i:i+t]) for i in range(C)]
                assert any(len(set(X)&w)>=4 for w in W)
                assert any(len(set(Y)&w)>=4 for w in W)
                assert all(len(W[i]&W[(i+1)%C])>=t-1 for i in range(C))
                cases[1]+=1
            else:
                i=cyc.index(2)
                Z=(P[3][0],)+cyc[i:]+cyc[:i]
                assert len(Z)==t and len(set(Z))==t and edges(Z)<=E
                assert len(set(Z)&set(X))>=4 and len(set(Z)&set(Y))>=4
                cases[2]+=1
        count+=1
print(count,cases)
assert (count,cases)==(108870,[108846,19,5])
```

## 6. Handoff

The open analytic bottleneck for the sharp overlap threshold is now order-incompatible common-vertex permutations with 3<=s<m and no private block of length >=m-1. For the weaker universal size improvement, all s<=3 are settled; the next useful target is four shared vertices and overlap five. The proof uses blockwise length maxima and cycles rather than larger exhaustive graph atlases. Try to exploit common unoriented arcs between successive shared vertices, shared terminal vertices, and cyclic rearrangements of the common-vertex skeleton. A proof of the sharp bound for every t would still be a finite local characterization, not the unrestricted structural classification or persistence question itself.

A targeted literature search on 2026-12-02 for the source path-ideal paper and path-support overlap/reconfiguration did not reveal this specific block replacement or 2t-4 criterion. This is only preliminary scoped search evidence, not a global novelty claim. Independent mathematical review, wider priority comparison and optional Lean formalization remain outstanding. No verified solution-count increment.
