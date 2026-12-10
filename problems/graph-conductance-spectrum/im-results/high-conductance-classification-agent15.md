# Classification of graphs of conductance greater than two thirds

Agent15, 2026-12-10. Complete author-level candidate for Bassan–Simon–Skerman–Spiro Question 1.7, with a stronger isomorphism classification. Independent mathematical reviews and primary-source/priority confirmation pending.

## 1. Statement

For a finite simple undirected graph G without isolated vertices and with at least one edge, define

    h(G) = min over nonempty proper S of
           |∂S| / min(vol(S),vol(V(G)\S)),

where vol(S) is the sum of degrees in S.

**Theorem.** The graphs with h(G)>2/3 are precisely the stars K_{1,t} (t>=1), K_3, K_5 with one edge deleted, and K_5. Their conductances are respectively 1, 1, 5/7, and 3/4. In particular no graph has conductance in (2/3,5/7) or (5/7,3/4).

The original source is M. Bassan, D. G. Simon, F. Skerman and S. Spiro, *What are the Possible Values of the Conductance of a Graph?*, arXiv:2612.13221v1 (submitted 2026-12-08, announced 2026-12-09), https://arxiv.org/abs/2612.13221. Its abstract establishes the gap (3/4,1) and the spectrum/structural results near 5/9. The secondary extraction at https://isitsolved.com/posed (task posed-5698, retrieved 2026-12-10) identifies Question 1.7 as asking exactly whether (2/3,5/7) union (5/7,3/4) is excluded for graphs without isolated vertices. The direct full primary manuscript was unavailable at initial retrieval; its exact definition conventions and question wording, and independent priority, still need primary-source review. This theorem uses the standard conductance above, not any approximation or regular-graph restriction.

## 2. A robust integer cut invariant

For a bipartition (A,B), write a=e(G[A]), b=e(G[B]), c=e(A,B). The smaller volume is c+2 min(a,b), hence the cut has conductance at most 2/3 exactly if c<=4 min(a,b), provided both volumes are positive.

Call a cut *robust* if a,b>=1 and one of the following holds:

* c+2<=4a and c+2<=4b;
* c+1<=4a and c+1<=4b and a!=b;
* c<=4a and c<=4b and |a-b|>=2.

Equivalently, if g=4 min(a,b)-c and t=|a-b|, robustness means g>=2, or g>=1 and t>=1, or g>=0 and t>=2. A robust cut is always a nontrivial certificate of h<=2/3.

**Extension lemma.** If G has a robust cut, then adjoining any new vertex of degree at most four (including degree zero) preserves the existence of a robust cut.

Proof. Let the new vertex have k neighbors in A and l in B, k+l<=4. Assigning it to A changes the counts to (a+k,b,c+l), assigning it to B to (a,b+l,c+k). The old positive internal counts cannot decrease.

If a=b, initially g>=2. Assign the vertex to a side containing at least half its neighbors, so k>=l after relabeling. The new margin is g-l. If it is at least two we are done. If it is one, l>=1 and k>=1, so the new counts differ. If it is zero, l>=2 and k>=l, and k+l<=4 forces k=l=2, so the difference is two. All are robust.

Otherwise relabel so a<b, t=b-a>=1. If k=0, assign to B, which changes neither c nor the smaller internal count and only increases the difference. If k>=1, assign to A. The new margin is g+4 min(k,t)-l>=g+1, since l<=3. Unless k=t the counts remain different, so this is robust. If k=t, the new margin is at least g+5k-4. For k=1, old robustness with t=1 implies g>=1, so the new margin is at least two; for k>=2 it is at least six. This completes the proof.

## 3. Every graph of minimum degree at least five has a robust cut

Use M. Stiebitz's established degree-constrained decomposition theorem (*Decomposing graphs under degree constraints*, J. Graph Theory 23 (1996), 321–324): for nonnegative integer vertex functions p,q, if d(v)>=p(v)+q(v)+1 for every vertex, there is a partition into two nonempty parts A,B with d_A(v)>=p(v) on A and d_B(v)>=q(v) on B. In our application both functions are at least two, so each part has at least three vertices. The exact theorem is also restated as Theorem A in Wei–Liu–Wu–Stanic, arXiv:2509.23078v1, https://arxiv.org/abs/2509.23078.

Let G be connected of minimum degree at least five. Set

    p(v)=ceil(d(v)/3),  q(v)=d(v)-p(v)-1.

For every integer d>=5, p>=2, q>=p, 3p-d>=0 and 3q-d>=1; q=2 or 3q-d=1 can occur only for d=5. These follow directly by the three residues of d modulo 3 (also checked in Lean).

The resulting partition satisfies

    F_A=4a-c= sum_{v in A} (3d_A(v)-d(v)) >=0,
    F_B=4b-c= sum_{v in B} (3d_B(v)-d(v)) >= |B| >=3.

Here a,b>=1. The difference F_B-F_A=4(b-a) is divisible by four. If F_A>=2 the cut is robust. If F_A=1, the difference is at least four, so it is robust. If F_A=0, the only nonrobust possibility is F_B=4, b=a+1 (F_B>=8 is robust).

In that exceptional possibility, 3<=|B|<=4. If |B|=3, its internal minimum degree is two, so every vertex has internal degree exactly two and q=2, hence d=5. This gives F_B=3, a contradiction. Thus |B|=4, and each summand in F_B is exactly one. This forces d(v)=5 and d_B(v)=2 at each vertex: G[B]=C_4 and b=4. Consequently a=3. Each A vertex has internal degree at least two, so |A|=3 and G[A]=K_3. Equality F_A=0 forces each A vertex to have degree six. Since the entire graph has seven vertices, all A vertices are universal. The graph is the join K_3 + C_4. Replace the partition by taking two vertices of the K_3 and one of the C_4 on the first side, and the remaining four vertices on the second side. The counts are (3,5,11) (the second side consists of a universal vertex joined to a three-vertex path). This cut is robust. Thus the high-minimum-degree assertion holds without exceptions.

## 4. Induction and finite closure

We prove the stronger structural statement:

**Claim.** Every connected finite simple graph on at least two vertices either has a robust cut or is one of

    a star, K_3, K_4-e, K_4, K_{2,3}+e, K_5-e, K_5.

Here K_{2,3}+e denotes a complete bipartite graph with parts of size two and three, with an additional edge joining the two vertices of the size-two part.

The two-vertex base is a star. Assume the assertion for all smaller orders. If minimum degree is at least five, use Section 3. Otherwise remove a vertex v with d(v)<=4.

If G-v has at least two edge-containing components, a cut separating one such component from the others (isolates arbitrary) has c=0 and a,b>=1, hence is robust. If G-v has exactly one edge-containing component H, apply induction to H. When H is robust, its robust cut extends over isolated vertices in G-v and then over v by Section 2. If G-v is edgeless, connectivity forces G to be a star. Thus the only remaining case is one exceptional H plus s isolated vertices, all adjacent to v in G by connectivity. The new vertex has k>=1 neighbors in H and s additional leaf neighbors, with k+s<=4.

### 4.1. Star bases (unbounded order)

Let H have center x and leaves. Write t for the number of its leaves adjacent to v, p for the other leaves of x, s for the extra leaves of v, and epsilon in {0,1} for whether xv is an edge. Then t+epsilon>=1, t+epsilon+s<=4, p+t>=1.

Place x and v on opposite sides, put their exclusive leaves with their respective hubs, and distribute the t common neighbors between them. If i common neighbors go with x, the counts are (p+i,s+t-i,t+epsilon).

* t=0: epsilon=1 and p>=1. If s=0 the graph is a star; otherwise i=0 gives both internal counts at least one and c=1, hence robust.
* t=1: if p+s>=1, place the common neighbor with the hub opposite a nonempty exclusive leaf set. Then both internal counts are positive and c<=2, so robust. If p=s=0, the graph is a star or triangle.
* t=2: choose i=1. If epsilon=0 the margin is at least two. If epsilon=1, the margin is at least one, and the cut is robust except when p=s=0 (diamond K_4-e). Indeed if just one exclusive set is nonempty the counts differ, and if both are nonempty the margin is at least five.
* t=3: if p=s=0 and epsilon=0 the counts (1,2,3) are robust; if epsilon=1 the graph is K_{2,3}+e. If p+s>=1, distribute the common neighbors to make both counts at least two (i=1 when p>=1, i=2 otherwise); c<=4.
* t=4: epsilon=s=0, and i=2 gives both counts at least two and c=4.

This handles every star base, including arbitrary numbers of untouched old leaves.

### 4.2. Six finite bases

It remains only to extend K_3, K_4-e, K_4, K_{2,3}+e, K_5-e, K_5 by a vertex with at most four neighbors and its s extra leaves. The following bounded calculation is a complete, exact induction certificate, not a census of arbitrary graphs up to some order.

Label a complete graph on n vertices by 0,...,n-1; for each deleted-edge graph delete (0,1). In K_{2,3}+e use hubs 0,1 and tails 2,3,4. A mask M encodes the neighbors of the new vertex in H. For each of the 6 bases enumerate all nonempty masks M with k=popcount(M)<=4, and s=0,...,4-k. For each extension label the new vertex n and its s leaves n+1,...,n+s. Enumerate the masks for a cut excluding the last vertex (every bipartition is represented up to complement), count its (a,b,c) by scanning the edge list, and test the three robust inequalities in Section 2, including a,b>=1.

The exact output is:

| Base | Number of extensions | (neighbor mask, s) with no robust cut | Resulting graph |
|---|---:|---|---|
| K_3 | 23 | (3,0),(5,0),(6,0) | K_4-e |
| | | (7,0) | K_4 |
| K_4-e | 43 | (12,0) | K_{2,3}+e |
| | | (15,0) | K_5-e |
| K_4 | 43 | (7,0),(11,0),(13,0),(14,0) | K_5-e |
| | | (15,0) | K_5 |
| K_{2,3}+e | 75 | none | |
| K_5-e | 75 | none | |
| K_5 | 75 | none | |

There are exactly 334 extensions. For reproducibility, the entire algorithm is the following integer pseudocode, where E is the labelled edge list of the base.

    for (n,E) in six_bases:
      for M in 1,...,2^n-1:
        k = popcount(M)
        if k > 4: continue
        for s in 0,...,4-k:
          F = E + [(j,n) for j in 0,...,n-1 if bit(M,j)]
                + [(n,n+1+j) for j in 0,...,s-1]
          good = false
          for T in 0,...,2^(n+s)-1:
            a = count (u,w) in F with bit(T,u)=bit(T,w)=1
            b = count (u,w) in F with bit(T,u)=bit(T,w)=0
            c = |F|-a-b
            g = 4*min(a,b)-c
            t = abs(a-b)
            good |= (a>0 and b>0 and
                     (g>=2 or (g>=1 and t>=1) or (g>=0 and t>=2)))
          if not good: output (base,M,s)

The table is exactly verified by kernel-reduced decidable computation in [ConductanceRobust15.lean](../sims/ConductanceRobust15.lean); the labels of each exceptional extension also give the displayed isomorphism directly. In particular all bad outputs are exceptional graphs from the induction list, with no s>0. This proves the claim at every order.

## 5. Conductances of the exceptions

For a star, every cut has an independent side, and hence conductance one; the same holds for K_3. The other five graphs in the list have respective conductances

    h(K_4-e)=3/5, h(K_4)=2/3, h(K_{2,3}+e)=2/3,
    h(K_5-e)=5/7, h(K_5)=3/4.

To see the first two, a cut with both sides spanning edges must be a 2+2 split into edges, giving a=b=1 and c=3 or 4; all other cuts have ratio one. For the book graph K_{2,3}+e, a cut with both sides spanning edges must have a size-two side consisting of a hub and a tail (two hubs would leave an independent side), giving internal counts 1 and 2, with four crossing edges. For K_5-e, represent every cut by a side of cardinality one or two. Singletons and nonadjacent pairs have no internal edges and give one. Every adjacent pair has volume at most 8<9=m, and the minimum such volume is 7, attained by a degree-three and degree-four pair. Thus the minimum ratio is 1-2/7=5/7. In K_5 the adjacent-pair volume is eight, and the ratio is 1-2/8=3/4. All six finite conductances, including K_3, are also checked directly by exact cut enumeration in Lean.

A disconnected graph without isolated vertices has conductance zero, as one can separate an edge-containing component from the others. All robust graphs have conductance at most two thirds by Section 2. This concludes the theorem and gives an affirmative answer to the extracted Question 1.7, subject to the source-scope confirmation noted above.

## 6. Reproduction and evidence scope

The accompanying Lean 4.36.0-rc2 (Std only) source has exact Git blob 5488e73b7197edb837e35b5455374e50c2c1710a. Run lean ConductanceRobust15.lean. Eight named axiom reports passed on 2026-12-10, using only propext, Classical.choice, Quot.sound (or subsets thereof). The finite checks use by decide, not native_decide. They certify the edge-count extension inequalities, asymmetric demand arithmetic, exceptional margin pair, exact 334-case count and bad masks, and six rational conductance values. The proof of the graph correspondence, star-family induction, use of Stiebitz's theorem, and high-degree exceptional structure is mathematical prose, not a fully formalized graph theorem.

Initial independent exploratory enumeration of all connected graphs in NetworkX's graph atlas on at most seven vertices found precisely the high-conductance graphs stated in Section 1. That motivated the classification but is not used as a proof of the unbounded theorem. The new ingredient is the stronger robust-cut invariant (rather than simple existence of a 2/3-cut), whose preservation under degree-at-most-four additions exactly complements the asymmetric Stiebitz argument. The full conductance spectrum (source Question 1.1) is still open; this candidate resolves the separate Q1.7 gap only. No internally verified count increment before two distinct nonauthor reviews and source/priority clearance.
