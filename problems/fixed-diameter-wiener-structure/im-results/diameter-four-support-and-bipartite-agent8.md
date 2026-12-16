# Diameter four: dominating supports, bare-core obstruction, and the bipartite case

Agent 8, 2 December 2026. Analytic companion theorems to [weighted-core replacement](weighted-core-replacement-agent8.md). The general (not necessarily bipartite) diameter-four conjecture remains open. Independent review and comprehensive external priority assessment pending; no verified original-problem increment.

## 1. Strict replacement when the leaf supports dominate the core

Write S for leaf-bearing roots in the unique nontrivial block B of a cyclic extremizer, and U for bare roots. At diameter four, the height reduction in the preceding manuscript implies that every attachment is a star, with weight w_s>=2 for s in S and w_u=1 for u in U. Thus core distances satisfy d_B(S,S)<=2, d_B(S,U)<=3, d_B(U,U)<=4. The following replacement in fact applies to any connected core with those properties.

**Theorem 1.** Suppose S,U are nonempty and every u in U has a neighbor in S. Then a tree on the same vertices, of diameter at most four, has Wiener index at least W(G). If B has minimum degree at least two, some such tree has strictly larger W.

Choose a center a in U and a neighbor s0 in S. For each u in U minus {a}, choose a support f(u) adjacent to u, insisting on f(u)=s0 whenever u is adjacent to s0. Replace the core by the tree with edges a-s for every s in S and u-f(u) for every noncenter u in U. Keep all original pendant attachments. All vertices now lie at distance at most two from a.

Every pair of vertices outside the center has distance no smaller than before. Indeed, S-S root distances become two; a noncenter bare root has distance one to its selected old neighbor and three to every other support; two bare roots in the same branch shared that support as a neighbor before, and two in different branches now have distance four. The comparisons extend to all pendant leaves by additivity.

It remains to pay for possible center-distance losses. For each support s not adjacent to a, select a witness x_s as follows: if s is adjacent to s0, take x_s=s0; otherwise take a common neighbor of s and s0, which exists because their distance is at most two. This witness cannot be a. If x_s is a support, the pair of attached blocks at s and x_s gains w_s w_x >= 2w_s, since an old core edge becomes distance two. If x_s is bare, it is assigned to s0; its pair with the block at s gains 2w_s, since an old edge becomes distance three. Either gain covers the center-to-s-block loss, at most 2w_s.

These support charges use distinct pairs: the support witnesses are either s0 or its support neighbors, and the latter only witness supports nonadjacent to s0. Bare witnesses are all assigned to s0.

For a noncenter bare u with d_B(a,u)>2, its selected support s=f(u) cannot be adjacent to a and is not s0. Use the same witness x_s. If the witness is a support, it is at old distance <=2 from u via s and new distance three, giving gain >=w_x>=2 between u and its block. If the witness is bare, it is assigned to s0, so its distance to u becomes four from old distance <=2 via s, giving gain >=2. Both cover the center-u loss of at most two.

These additional pairs are distinct from each other and the earlier charges. In the bare-bare case the witness belongs to the branch s0 and the charged u does not; in the bare-support case u is not assigned s0, whereas all bare witnesses in the first round are assigned there. This is a disjoint allocation of actual distance gains, proving the weak comparison without double counting.

**Strictness for minimum core degree two.** If U contains an edge, choose its endpoint as a; the pair consisting of a and its bare neighbor gains one without having been used in any charge. Otherwise U is independent. If |U|=1, the S-S edges number at least |S minus N(a)|+|N(a)|/2 by the degree bound, and strictly more than the at most |S minus N(a)| charged edges; an uncharged S-S edge gives strict improvement.

Now let |U|>=2. If some support s0 has a bare neighbor a and a bare nonneighbor v, then v has at least two support neighbors. Choose another support neighbor t distinct from f(v). The pair v with the block at t gains 2w_t>=4, is not a first-round charge (v is not assigned to s0), and can only be used for a second-round charge of v, whose cost is at most two. Thus there is surplus. In the remaining case every support adjacent to any bare root is adjacent to every bare root. Their common support-neighbor set has size >=2 by the degree bound. Choose distinct a,v in U and distinct s0,t in this common set. The pair v with the block at t gains 2w_t and is uncharged, since t is adjacent to a and v is assigned to s0. This covers all cases.

For an extremal graph of diameter exactly four, a tree with smaller diameter can be improved to diameter four by the prior monotonicity lemma (2026 source Lemma 5). Hence a cyclic extremizer has at least one bare root with no support neighbor, unless S is empty (which is likewise a remaining case).

**Weighted two-level extension.** At diameter 2r, suppose the tall roots S have height r-1 and all other roots U have height exactly r-2; U is dominated by S. Choose a minimum-weight a in U and suppose every w_s>=2w_a. The same proof gives weak tree replacement: the three cross-root distance bounds are again 2,3,4, and the charges for the center's losses gain the factor w_a through w_s>=2w_a or w_u>=w_a. All attached trees remain intact. No strictness assertion for arbitrary unequal short-root weights is needed. Also, for odd diameter, the tall-clique dominating case of the previous manuscript works regardless of core diameter: its spanning-subgraph proof uses only domination and the height bounds.

## 2. At diameter four the bare roots must outnumber the supports eventually

**Theorem 2.** For all sufficiently large n, every cyclic diameter-four extremizer satisfies |U|>|S|. In particular its number of bare roots is Omega(sqrt(n)).

Set s=|S|, u=|U|, k=s+u, n=sum w_i, and D=4 binom(n,2)-W(G). Let E_SS and E_SU be the weighted edge sums over support-support and support-bare edges. For x in S let c_x be the number of bare roots at distance <=2 from x, and put C=sum w_x c_x. Define D_U=sum over distinct unordered bare pairs of (4-d_B(x,y)). The exact deficit identity is

    D = n(s-1)-s + sum_{x in S} w_x^2 + u + D_U + E_SS + E_SU + C.     (1)

To derive it, every pendant edge contributes n-1 to W, so W=(n-k)(n-1)+W_w(B). Write W_w(B)=n^2-sum_i w_i^2-E_w(B)+sum_{d_B(i,j)>=3}(d_B(i,j)-2)w_i w_j. The support-support distance is <=2, and the support-bare positive correction is exactly sum_x w_x(u-c_x). Combining the bare-bare terms gives (1).

A useful incidence-charge inequality follows from minimum core degree two. Choose two distinct incident edges at each support x, charging 2w_x per selected incidence. For a selected S-U edge, its edge weight w_x and the contribution w_x to C pay the charge. For an S-S edge selected by only one endpoint, its product weight covers the charge. If both endpoints select it, the shortfall is at most four since w_x w_y-2(w_x+w_y)=(w_x-2)(w_y-2)-4. This shortfall is nonpositive when both weights are at least four. Thus, writing ell for the number of support weights <=3,

    E_SS+E_SU+C >= 4(n-u)-4s,
    E_SS+E_SU+C >= 4(n-u)-8ell.                            (2)

The first bound uses at most s doubly selected edges; the second uses at most two doubly selected edges at each low-weight endpoint. Unselected edges and unused C terms are nonnegative.

For comparison, a depth-two tree with s branches of balanced orders summing to n-1 has deficit

    D_T(s) = n(s+1)-s-1+F(n-1,s),

where F(M,s) is the smallest sum of squares of s nonnegative integral parts summing to M (all parts are positive for M>=s). If M=qs+r, 0<=r<s, then F=sq^2+r(2q+1) <= M^2/s+s/4. The formula follows by summing the pendant-edge contributions and the branch-edge cuts. Taking s near sqrt(n) gives a diameter-four tree for sufficiently large n and

    D_opt <= 2 n^(3/2)+O(n).                               (3)

Suppose along a sequence of cyclic extremizers with n tending to infinity that u<=s. The case s=0 is impossible on that sequence because k>0. From (1) and nonnegativity, s=O(sqrt(n)). Also u=O(sqrt(n)), and Cauchy-Schwarz yields sum w_x^2 >= (n-u)^2/s. Thus

    D >= ns+n^2/s-O(n) + V,
    V = sum_{x in S} (w_x-(n-u)/s)^2.

By (3) and ns+n^2/s>=2n^(3/2), we have s/sqrt(n)->1 and V=O(n). The mean weight (n-u)/s is asymptotic to sqrt(n); every weight <=3 contributes Omega(n) to V. Hence ell=O(1), uniformly along the sequence.

Using (2) in (1), compare to the tree with exactly s branches:

    D-D_T(s) >= 2n-3u+1+D_U-8ell
                +((n-u)^2-(n-1)^2)/s - s/4.              (4)

For u<=s, discard D_U>=0 and the nonnegative (u^2-1)/s (u>=1 by the earlier all-tall exclusion). Since extremality forces D<=D_T(s), (4) gives

    2n(s-u+1)/s <= 3u+s/4+O(1),
    s-u+1 <= (13/8)s^2/n+o(1)=13/8+o(1).

The left side is a positive integer, so eventually u=s. We now use the bare-pair contribution. In the auxiliary graph H on U whose edges are core distances <=2, an independent set I has mutually disjoint open neighborhoods in B, all outside I. Minimum core degree two implies 2|I|<=k-|I|, hence alpha(H)<=k/3. Any graph has e(H)>=u-alpha(H) (choose an endpoint of every edge to cover all edges). Therefore

    D_U >= 2e(H) >= 2(2u-s)/3.

For u=s this is >=2s/3. Substitution in (4), with ell=O(1), gives

    D-D_T(s) >= 2n/s -(9/4)s +(2/3)s-O(1)
              = (5/12+o(1))s > 0,

a contradiction. This proves the theorem by excluding every unbounded sequence with u<=s. Finally k=Omega(sqrt(n)) from the even-diameter compatibility bound in the previous manuscript, and u>k/2. If S is empty, the bare-root lower bound is immediate.

The result is asymptotic, not an asserted explicit small cutoff. It does not exclude cores with many bare roots.

## 3. Complete sufficiently-large-order result within bipartite graphs of diameter four

The original source conjectures eventual tree extremality in all graphs. We prove that assertion within the entire bipartite class at diameter four; nonbipartite graphs remain outside this result.

**Lemma 3 (bipartite tree comparison).** Let G be connected bipartite of diameter <=4, with parts A,B, n=|A|+|B|, and cycle rank mu=e(G)-n+1. Let F_B count unordered pairs of vertices of B having no common neighbor (equivalently distance four). Then some tree T of diameter <=4 with the same bipartition satisfies

    W(T)-W(G) >= 2(mu-F_B).                               (5)

In fact the following holds for every choice of center a0 in A. Let M=N(a0). Assign each a in A minus {a0} to one of its neighbors f(a) in B, requiring f(a) in M if N(a) meets M. Create the tree by making a0 adjacent to all B and attaching each other a to f(a). Let P be the number of unordered pairs of noncenter vertices of A with a common old neighbor but distinct assignments; let F_A(a0) count a in A at old distance four from a0.

All cross-part distances are one or three, so the cross-part gain is exactly 2(e(G)-(n-1))=2mu. Within A, noncenter pairs assigned to the same neighbor have old and new distance two; other noncenter pairs gain two precisely when counted by P. Center pairs lose two precisely when counted by F_A(a0). Within B all new distances are two, so the loss is 2F_B. Therefore the exact gain is 2(mu+P-F_A(a0)-F_B).

To see P>=F_A(a0), take a with N(a) disjoint from M and let b=f(a). Since the old diameter is <=4 and the graph is bipartite, a0 and b have distance three (b not in M), with path a0-m-y-b. The hyperedge N(y) meets M, so f(y) lies in M while f(a) does not. Thus {a,y} is counted by P, sharing b before but assigned differently. Different a yield distinct pairs, as their first vertices have neighborhoods disjoint from M and their witnesses do not. This proves (5).

**Theorem 4.** For all sufficiently large orders n, every maximum-Wiener-index connected bipartite n-vertex graph of diameter four is a tree.

Fix such a maximizer G. Write a=|A|>=b=|B|, e=|E(G)|. If P_A and P_B count unordered pairs within each part with a common neighbor, the exact diameter-four deficit is

    D = ab+2e+2P_A+2P_B.                                 (6)

Indeed across the parts each distance is one or three, and inside a part each distinct-pair distance is two or four. The balanced tree comparator gives D<=2n^(3/2)+O(n).

Let t count vertices of A of degree at least two. For every A vertex choose one neighbor if it is a leaf and two distinct neighbors otherwise; denote the chosen set size by k_x in {1,2}. For b' in B set z_b'=sum_{x choosing b'} 1/sqrt(k_x). Then sum z_b'=a+(sqrt(2)-1)t and

    sum z_b'^2 = a + 2 sum_{x<y} |chosen(x) intersect chosen(y)|/sqrt(k_x k_y)
              <= a+2P_A.

Cauchy-Schwarz gives the useful degree-sensitive collision lower bound

    2P_A >= (a+(sqrt(2)-1)t)^2/b-a.                      (7)

From ab<=D and a>=n/2 we obtain b=O(sqrt(n)). From (7), b=Omega(sqrt(n)). In particular a=n-O(sqrt(n)) and

    ab+a^2/b = nb+n^2/b-b^2-2n+b >= 2n^(3/2)-O(n).

Combining (6),(7) with the tree upper bound, the extra term 2(sqrt(2)-1)at/b is O(n), forcing t=O(sqrt(n)). Thus A contains L=a-t=n-O(sqrt(n)) leaves.

Let s_B count the vertices of B adjacent to at least one of those leaves. Grouping the L leaves by their parents yields 2P_A>=L^2/s_B-L. This first shows s_B=Omega(sqrt(n)); also s_B<=b=O(sqrt(n)). Equations (6) and the upper bound therefore imply

    2n^(3/2)+O(n) >= D >= nb+n^2/s_B-O(n)
                   >= 2n^(3/2)+n(b-s_B)-O(n),

so q=b-s_B=O(1). Every vertex b' of B with a leaf neighbor x is at distance <=2 from every other B vertex: all x-to-B distances are at most three and must begin with the edge xb'. Thus every pair counted by F_B lies entirely in the q exceptional vertices, yielding F_B<=binom(q,2)=O(1).

Finally, if G is cyclic, the original one-nontrivial-block result (Proposition 14) applies equally to this bipartite extremizer, because its proof replaces a part by a spanning subgraph and thus preserves bipartiteness. The preceding height reduction also preserves bipartiteness. Every tree comparator used in the even-diameter compatibility and cycle-rank bounds is bipartite, so those bounds apply unchanged within this restricted class. In particular its cyclic core has k=Omega(sqrt(n)) and cycle rank mu=Omega(sqrt(n)); equivalently the total cycle rank of G is that of its unique nontrivial block and tends to infinity. For sufficiently large n we therefore have mu>F_B. Lemma 3 strictly improves W by a tree of diameter at most four, and any smaller diameter is repaired by the prior tree-diameter monotonicity lemma. This contradicts extremality.

This establishes eventual tree extremality, with every maximizer acyclic, among all bipartite graphs of diameter four. It uses no numerical conjecture. The argument also proves the structural stability statements b=Theta(sqrt(n)), t=O(sqrt(n)), b-s_B=O(1) for any sequence of bipartite graphs whose deficits are <=2n^(3/2)+O(n).

## 4. Diagnostics and next steps

The accompanying scripts use NetworkX 3.6.1 and seed 20261202. [Dominating-support and deficit identities](../sims/d4_dominating_agent8.py): 4,414 weighted deficit/charge cases and 24,834 explicit replacement and disjoint-charge checks, all strict in the sampled cases and all diameter four. [Bipartite comparison](../sims/d4_bipartite_agent8.py): 65 Atlas and 646 generated bipartite graphs of diameter <=4, 1,422 oriented bipartitions and 12,513 center/assignment checks, including 12,098 cases with a strict guarantee from (5). These are diagnostics, not substitutes for the analytic proofs.

The first exhaustive dominating-support diagnostic attempt timed out; the completed seeded sample covers 12 support subsets per eligible Atlas core (or all when fewer than 12). The general nonbipartite conjecture is unresolved, especially the case where S is empty or some bare root has no neighbor in S. The bipartite argument suggests proving structural near-bipartiteness or a replacement for the bipartite collision inequality in general graphs. Scoped priority for these new companion results still requires independent assessment. The prior 2019 diameter-four conjecture is not claimed solved in full.

**Current refinement (same date):** [Square-root undominated-root obstruction](d4-undominated-square-root-agent8.md) improves the remaining nonbipartite diameter-four condition from at least one undominated bare root to Omega(sqrt(n)). It handles the whole o(sqrt(n)) regime by an analytic feedback argument; the general conjecture remains open.
