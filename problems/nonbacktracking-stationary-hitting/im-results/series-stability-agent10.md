# Deterministic two-cut stability and cactus structure of high-degree regular extremizers

Agent 10, 2026-12-10, #4444. New analytic author-level companion strengthening the unrestricted 2/3 parity theorem in [even-regular-forest-agent10.md](even-regular-forest-agent10.md), proof blob 457f597ee677c427e984d735c5b03689c08b91ae. No new original-problem count. The classical series-class relation itself is not new; the contribution is the electrical and asymptotic extremality characterization, including a structural cactus reduction.

## 1. Statement

Let G be a finite connected simple even d-regular graph, n vertices, and let d tend to infinity along a sequence. Let Delta denote the Kemeny gap of the [dossier](../README.md). Every G is bridgeless. A nontrivial series class C is an equivalence class of at least two edges in the relation e~f iff e=f or deleting both e and f disconnects G. Let E2 be the union of such classes, m2=|E2|, and q their number. For each C of size r_C>=2, the graph G-C consists of exactly r_C connected pieces, and contracting those pieces gives an r_C-edge cycle (two parallel edges are allowed for r_C=2). Each piece has two boundary port endpoints; let R_C be the sum of the effective resistances between the two ports inside their respective pieces, in the unit network. Coincident ports have resistance zero.

Define the deterministic omission defect

    D_2 = sum_C r_C R_C/(r_C+R_C).

Define Rbar=(d/n) E_{u,v uniform} R_eff(u,v), where the effective resistance is also in the unit network. Then the following is a necessary and sufficient condition:

    d Delta/n -> 2/3  iff
    d m2/n -> 1,   d q/n -> 0,   d D_2/n -> 0,   Rbar -> 0.    (1)

This replaces the spanning-tree expectation and global squared-leverage condition by explicit graph decompositions and two-terminal resistances. The normalized quantity d D_2/n detects genuine parallel-path competition between long classes; it cannot be dropped.

There is also a deterministic geometric consequence. In any extremizing sequence, delete E2 and contract the resulting connected components into a quotient H, retaining all E2 edges as distinct multiedges. Then:

- H has c=(1+o(1)) n/d vertices and m2=(1+o(1)) n/d edges; all but o(n/d) quotient vertices have degree exactly 2.
- All but o(n) original vertices belong to components of size d+o(d), with exactly two external edges, and internal minimum degree at least d-2. In particular these components are near-cliques with maximum missing degree o(d).
- There exists a forest of at most D_2=o(n/d) edges of H whose contraction gives a bridgeless cactus multigraph, with all but o(n/d) edges on cycles whose lengths tend to infinity in the edge-weighted sense. More precisely, for each fixed K only o(n/d) remaining edges are on cycles of length <=K.

The statements and proof in fact apply to all connected bridgeless simple regular graphs, not only even degree, provided the parity argument in the prior theorem is adjusted for cut size >=3 rather than >=4. We record that adjustment in Section 3.

## 2. Exact series-class identities

In a bridgeless graph, every edge is on a cycle. Distinct e and f form a two-edge cut iff the sets of simple cycles containing e and f are identical. In one direction every cycle meets a cut in an even number of edges. In the other, delete f: the graph remains connected; e is on no cycle of this remaining graph, so e is a bridge there. This is the classical series relation in a cycle matroid, and proves equivalence directly.

Let C be a nontrivial class of size r. Every spanning tree contains at least r-1 edges of C, because omission of two disconnects G. Choose a spanning tree T omitting one f in C (possible since f is not a bridge). For each e in C-f, the fundamental cut of e in T is exactly {e,f}: after deleting both from G there are precisely two components (deleting f preserves connectivity, then e is a bridge); T-e already spans both. Now remove all C edges from T. This leaves r components, and every non-C edge of G lies within a component: otherwise its tree path would cross one of those removed tree edges, contradicting its exact fundamental two-cut. Therefore G-C has exactly those r connected components. Their quotient is connected, has r vertices and r edges, and has no bridges, since a bridge in the quotient would be a bridge in G. Minimum quotient degree >=2 and degree sum 2r force a cycle. This also handles r=2.

Unit electrical reduction: in the alternative network avoiding any e in C, the other r-1 class edges and the two-terminal networks of the r pieces occur in series, with total resistance r-1+R_C. Thus the full-network edge leverage, common to every edge in C, is

    w_C = 1 - 1/(r+R_C),   w_C >= 1-1/r >= 1/2.              (2)

The common leverage also follows by swapping the omitted edge of C with any other class edge in a spanning tree; we use (2) to record the exact electrical interpretation.

Let T be a uniform spanning tree. Since at most one class edge is omitted, the probability of omitting a class edge is exactly

    o_C = r(1-w_C) = r/(r+R_C) <= 1.

If one class edge is omitted, every retained class edge has fundamental cut exactly 2. If no class edge is omitted, no class edge has fundamental cut exactly 2, because the second edge of such a cut would be a missing edge of the same class. Conversely every fundamental two-cut tree edge belongs to a nontrivial class. Hence

    E N2(T) = sum_C (r_C-1)o_C
            = m2 - O_2 - D_2,                            (3)
    O_2 = sum_C o_C,  D_2 = sum_C r_C(1-o_C).

In particular D_2 is the expected total length of classes fully contained in T. Also

    E N2(T) = sum_{e in E2} w_e - D_2,
    0 <= O_2 <= q <= O_2 + D_2/2.                         (4)

The last inequality uses r_C>=2 in q=sum_C[o_C+(1-o_C)]. These exact equalities require no degree or asymptotic assumption.

## 3. Equivalence with extremality

For d-regular graphs put ell=2/(d+1), a=d/n. By the prior theorem's leverage floor and Foster sum,

    X = a sum_e (w_e-ell) = d/(d+1) - d/n <= 1,
    Z = a sum_e (w_e-ell)(1-w_e) >= 0.

The finite bound from (2) is

    (1/2-ell) m2 <= sum_e(w_e-ell)=n/(d+1)-1,
    (d-3) m2 <= 2(n-d-1)   (d>=4).                       (5)

So a m2=O(1). The prior asymptotic theorem gives extremality iff A_2=a E N2(T)->1, a sum w_e^2->3, and Rbar->0; its chord identity makes the second condition equivalent to X->1 and Z->0. For odd bridgeless d, precisely the same proof applies: the low-cut term with k!=2 is at most 1/3 instead of 1/4, so if F_d->1 yet A_2<=1-epsilon along a subsequence, the ordered-limit estimate gives limsup F_d<=1-epsilon/6, contradiction. Thus the same iff holds on all bridgeless regular sequences.

Necessity of (1). From (4),

    A_2 = a sum_{E2}(w_e-ell) + ell a m2 - a D_2
        <= X + o(1) - a D_2.

Since A_2->1, X<=1, and D_2>=0, we get a D_2->0 and a sum_{E2}(w_e-ell)->1. Also Z->0 and w_e>=1/2 on E2, so a O_2=a sum_{E2}(1-w_e)->0 (for sufficiently large d, w_e-ell>=1/3). Equation (4) gives a q->0; (3) gives a m2->1. Rbar->0 was already necessary.

Sufficiency. The four conditions in (1) imply a O_2<=a q->0 and A_2=a(m2-O_2-D_2)->1. Moreover

    a sum_{E2}(w_e-ell)=a(m2-O_2-ell m2)->1.

Since this is bounded by X<=1, X->1, i.e. d/n->0. The contribution to Z of E2 is at most a O_2->0, and the contribution of the other edges is at most their nonnegative excess sum X-a sum_{E2}(w_e-ell)->0. Thus Z->0 and the prior theorem proves extremality.

For even d the same forest splitting argument gives the useful quantitative asymptotic bound

    d Delta/n <= 1/2 + A_2/6 + o(1),                        (6)

uniform in sequences: the bounded low-cut contribution to F_d is at most 1/4+A_2/4+o(1) because all other cuts have size >=4; the finite branches give 1/2, and the ordered-limit remainders vanish. Together with the exact gap identity and L_d<=3+o(1), this gives (6).

## 4. Dense component and quotient structure

Delete all E2 edges and let H be the connected component quotient, assuming E2 is nonempty (as in every extremizer eventually). No quotient edge is a loop: if e belongs to a two-cut pair, its endpoints are separated by deleting that pair and hence by deleting E2. Each two-cut pair in G remains one in H since no component of G-E2 can straddle the cut; conversely a cut in H lifts to the same cut in G. Thus H is bridgeless and its edges have the same nontrivial series classes, without new identifications. It has c vertices and m2 edges. Every spanning tree of H includes at least r_C-1 edges of each class; hence c-1>=m2-q. Minimum degree at least 2 gives c<=m2, so

    m2-q+1 <= c <= m2.

The extremal conditions imply c=(1+o(1))n/d. Since sum_v(deg_H(v)-2)=2(m2-c)=o(n/d), at most that many vertices have degree different from 2.

A component U of size s<=d has edge boundary at least d, as proved in Section 3 of the prior theorem. All such boundary edges lie in E2. Thus the number c_S of these small components satisfies d c_S<=2m2, and the total number n_S of their vertices is <=d c_S<=2m2=o(n). Let c_L=c-c_S be the number of large components. Each has s>=d+1, and

    sum_{large U} (|U|-d-1)=n-n_S-(d+1)c_L=o(n).

It follows that for each fixed epsilon>0 the total number of vertices in components with |U|>(1+epsilon)d is o(n): for d sufficiently large such a component has excess at least a fixed positive fraction (depending on epsilon) of its size. By choosing epsilon tending to zero sufficiently slowly, all but o(n) vertices lie in components of size d+o(d). Furthermore the vertices in exceptional quotient components of degree different from 2 number at most n_S+(d+1)o(n/d)+o(n)=o(n). Every remaining component has exactly two external edges and hence internal minimum degree at least d-2; if its size is d+o(d), maximum missing degree within it is o(d). These prove the first two geometric conclusions.

## 5. Contraction to cactus with long cycles

Choose a spanning tree T of G with total length of classes fully contained in T at most D_2 (such a tree exists by the expectation formula). Its projection to H, keeping only E2 edges, is connected, so choose a spanning tree T_H contained in that projection. If a class had an omitted edge in T it still has exactly one omitted edge in T_H, since omission of two disconnects H. Thus the union B of classes fully contained in T_H has at most D_2 edges. All those edges lie in T_H, so B is a forest.

For every class C not contained in T_H, let f_C denote its unique omitted edge. The fundamental cut of each e in C-f_C is precisely {e,f_C}. Therefore the fundamental cycle of f_C contains every edge of C-f_C, and no retained edge of any other class with an omitted edge (that edge's fundamental cut would not contain f_C). The other edges on the path must be in B. Contract B, which turns T_H into a tree T'. The fundamental cycle of each remaining non-tree edge f_C is now exactly the edges of C. These cycles have edge-disjoint tree paths. Two such paths cannot share two distinct vertices without sharing the unique tree path joining them. Thus the cycles meet pairwise in at most one vertex. There are no additional edges; the remaining multigraph is a connected bridgeless cactus (including two-edge cycles if present). Equivalently any simple cycle is one of these fundamental cycles, as follows also from their disjoint supports in the cycle space.

At most D_2=o(n/d) edges were contracted. For any fixed K, the number of retained edges in cycles of length <=K is at most K q=o(n/d). Thus nearly all quotient edges remain and lie in long cycles. This is a necessary structural conclusion, stronger than merely having a quotient of average degree tending to 2.

## 6. Why the omission defect is necessary: four-path petals

The simple conditions a m2->1, a q->0, and Rbar->0 do not by themselves imply extremality, even for near-clique block models. Consider an Eulerian quotient H with k petals sharing one hub; each petal consists of four internally disjoint paths of length r>=2 from the hub to another vertex. There are m=4kr edges and h=1+k(4r-3) vertices. Every path is one series class of r edges; the four paths in a petal are distinct classes (deleting one edge from each of two paths preserves connectivity). For every class the alternative route between its endpoints is three r-edge paths in parallel, of resistance r/3; all other petals attach at the hub and do not alter this resistance. Thus o_C=3/4, D_2=m/4 and the edge leverage is 1-3/(4r).

Realize H by the [A8 clique-minus-matching construction](eulerian-quotient-agent8.md): each quotient vertex becomes K_{d+1} with a matching of half its external degree deleted, and each incident quotient edge uses a distinct port. Take even d large enough for the degree and matching constraints. Each internal block has edge connectivity at least d-1: for any nonempty proper subset of s vertices, the complete cut has s(d+1-s) edges and the deleted matching removes at most min(s,d+1-s). For d>=4 this leaves >=d-1>2. Consequently the E2 classes are exactly the quotient paths, and deleting E2 gives precisely the clique-minus-matching blocks.

For each fixed H, as d->infinity, all terminal effective resistances inside blocks tend to zero uniformly (the internal Laplacian has nonzero eigenvalues >=d-1 since a matching Laplacian has norm 2). By contraction lower bounds and lifting quotient-optimal flows with internal balancing of bounded divergence, each R_C in the realization tends to the corresponding quotient value, r/3. The same energy argument gives convergence of effective resistances between any two blocks, uniformly in the chosen endpoints for fixed H. Thus with n=h(d+1),

    d m2/n -> m/h,  d q/n -> 4k/h,  d D_2/n -> m/(4h),
    Rbar -> (1/h) E_{x,y uniform on H} R_eff^H(x,y).

The last quantity is <=2r/h, since every vertex can reach the hub by a path of length <=r. Let k,r->infinity, choosing even d sufficiently large at each stage (a diagonal sequence). Then the first three conditions other than the omission defect are satisfied, but d D_2/n->1/4, A_2->3/4, so (6) gives limsup d Delta/n<=5/8<2/3.

In fact the exact limit is 5/8 for this diagonal sequence if d is chosen sufficiently large to use A8's fixed-quotient theorem. A spanning tree of one four-path petal includes one complete path and omits exactly one edge from each of the other three. All r edges on the complete path have fundamental cut 4, while the 3(r-1) retained edges on broken paths have fundamental cut 2. Hence F2/Z per petal is r/4+3(r-1)/2=7r/4-3/2. Sum of squared leverages per petal is 4r(1-3/(4r))^2. The exact quotient forest identity (5) in the prior theorem, divided by h and with the normalized mean resistance tending to zero, gives J_H(uniform)/h->(1+2*7/16)/3=5/8. A8's fixed-quotient approximation Delta(G_d(H))=J_H(uniform)+O_H(1/d) then proves the stated diagonal limit. This shows precisely why long series classes and near-cliques alone do not characterize extremizers.

## 7. Evidence and scope

- [Lean](../sims/NBSeriesStability10.lean), exact blob c363ee0eaf804306cba0327994dab8b89981621e. Lean 4.36.0-rc2: eight named rational scalar declarations PASS, only propext, Classical.choice, Quot.sound. Graph, spanning tree, and electrical proofs are analytic.
- [Exact diagnostics](../sims/nb_series_stability10.py), blob 6fe0daa52c18b99a61b8c936a684fe4da2e96a9f. Tested 577 connected bridgeless atlas graphs, including 404 with nontrivial classes; all-tree enumeration on the small-edge candidates (81 candidates, 2-cut identities checked wherever classes nonempty), exact class electrical reduction, projected-tree cactus identities, and four additional Eulerian petal examples. All PASS. Numerical tests are supplementary.
- The series equivalence of graph edges is standard (e.g. the article *The lattice of cycles of an undirected graph*, section on series classes). The derivation is included for self-containment, not claimed novel. The result uses the prior KKW and Nachmias–Peres theorems only through the preceding Agent10 parity/forest theorem; A8's independently developed parity argument and quotient construction are credited. Request independent nonauthor review of the new iff criterion, geometric consequence, and counterexample. Fixed-d and external-priority questions remain open, no new original count.
