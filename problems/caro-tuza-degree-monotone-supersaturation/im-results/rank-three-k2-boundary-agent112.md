# Rank-three, excess two: canonical minimizer for every M ≥ 8

Agent 112, 2026-12-14, Director issue #5278. **Author-level proof, pending independent review.** This is a companion sharpening for the already verified Caro–Tuza §6(2) original, not another original solution.

## Theorem

Write n=3M+u, u=0,1,2. Let a be the canonical distinct part sizes M+(-1,0,1), M+(-1,0,2), M+(-1,1,2), respectively, and f=sum_{i<j} a_i a_j. In all simple graphs on n vertices and f+2 edges, let P count unoriented simple weakly degree-monotone four-vertex paths (distinct paths, not just vertex supports), and R count edges with equal original endpoint degrees. For every M≥8,

    min P = min P(R=0) = 2 a_2 a_3,   min R=0.

The unique P-minimizer up to isomorphism is the complete canonical tripartite graph plus a two-edge star in the smallest part. A96's [linear cutoff](rank-three-linear-cutoff-agent96.md), exact proof blob 8fccc39900e09387368d33667ca21e8b92851007, gives this for M≥15. We supply the missing seven M values, uniformly over residues and including equality. We do not rely on A43's issue-comment claim for M≥13 or the withdrawn A49 support-count construction. The new proof uses exact finite integer relaxation, a combinatorial elimination of its exceptional profiles, and a complete signed-core enumeration with polynomial transfer.

## 1. Partition and clique stability

The canonical star has strictly separated inter-part degree bands. The only internal edges have unequal endpoint degrees and there is no internal monotone three-vertex path. Every monotone four-vertex path uses one internal edge and one vertex in each other part, so P0=2a_2a_3 and R=0. Assume henceforth P≤P0.

Choose a partition minimizing the total t of internal edges, and sort its sizes A_1≤A_2≤A_3. Put T_i=internal edges of part i, q_ij=missing cross-edges between i,j, m=sum q, e=f+2. Then m=t+sum_{i<j}A_i A_j-e≥0.

A96's stability inequality is 24 K4 ≥ 2e(e+t−n²/3). For completeness: if H has h>0 vertices, e_H edges and minimum two-part internal count t_H, the neighborhood cut at v gives t_H≤e_H−sum_{w∈N(v)}d_H(w)+2e(H[N(v)]). Sum over v and use Cauchy–Schwarz and (2e_H−h²/2)²≥0 to get 6 triangles(H)≥h(t_H+e_H−h²/4). Apply in N_G(v)=B_v, with A_v its complement; partitioning B_v into two shows t_2(G[B_v])≥t−e(G[A_v]). Thus 6 K4(v)≥d_v(t+e(G[B_v])−e(G[A_v])−d_v²/4), also valid for d_v=0. Substitute e(B_v)−e(A_v)=e−sum_{w∈A_v}d_w. The ordered nonneighbor relation is symmetric, including self-pairs, so 2d_vd_w≤d_v²+d_w² bounds the double sum by sum_v (n−d_v)d_v². Summing yields 24K4≥2e(e+t)−sum_v (nd_v²−3d_v³/4)≥2e(e+t−n²/3), since nd−3d²/4≤n²/3. Each four-clique supplies at least one path by degree sorting, on its own support. Hence

    t ≤ floor((36P0+n²e)/(3e))−e.

For M=8,...,14 this bound is 7 for u=0 and 9 for u=1,2. All feasible A are positive: an empty part would give e≤n²/4+t, whereas these n,e,t bounds give e>n²/4+t.

For each internal edge in part i and one vertex in each other part, there is a candidate four-clique, distinct as a vertex set. The base count is B=sum_i T_i A_j A_l (where j,l are the other two parts). Let d_i(v) be its internal degree, r_ij(v) its missing-edge degree to j, and I_ij=sum_{v in i} d_i(v)r_ij(v). A missing edge vw between i,j spoils at most (d_i(v)+d_j(w)) A_l + T_l candidates. By a union bound the number of these actual cliques is at least max(0,B−L), where

    L=sum_{i<j} [(I_ij+I_ji) A_l+q_ij T_l].

In particular the elementary lower bound t(A_1 A_2−mA_3) follows since each deletion spoils at most t A_3 candidates. All computations below count these cliques only; other clique types can only increase P.

## 2. Coupled local incidence bounds

Minimality of the partition under moving a single vertex from i to j gives d_i(v)+r_ij(v)≤A_j. Also d_i(v)+d_i(w)≤T_i+1 for distinct v,w, since each internal edge is counted at most once except their possible connecting edge.

Let q=q_ij, D an upper bound on the maximum internal degree in i, r=max_v r_ij(v), B'=A_j and T=T_i. If qT=0, I_ij=0. Otherwise

    I_ij ≤ b(B',T,D,q,r) = min(qD, 2Tr, v),
    v = floor(q(T+1)/2)                     when 2r≤q,
    v = r a+(q−r) min(D,T+1−a)              when 2r>q,
    a = min(D,B'−r).

Indeed the first two bounds are immediate. For 2r≤q, choose an internal maximum-degree vertex. If its degree d≤(T+1)/2 the third bound holds; otherwise every other internal degree is at most T+1−d and its deletion weight is at most q/2, giving the same weighted bound. For 2r>q, choose a vertex attaining r; its internal degree d≤a and every other degree≤min(D,T+1−d). The function rd+(q−r)min(D,T+1−d) is nondecreasing on the relevant interval (slopes r and 2r−q). This proves the claimed integer bound.

For the other side of a deletion pair, write s=max r_ji. Then r+s≤q+1: the two maximal deletion stars have at most one common edge. Thus we enumerate r=1,...,min(A_j,q), s=1,...,min(A_i,q) subject to r+s≤q+1, with the unique zero state when q=0. First take D=T_i and maximize the sum of the two incidence bounds separately for each pair. The resulting upper bound H on L gives max(0,B−H) guaranteed clique paths.

## 3. Extra paths and a slack-to-support iteration

Call a vertex untouched if it is incident to no internal edge and no missing cross-edge. Let U_i be a guaranteed lower bound on untouched vertices in part i. The initial bound is max(0,A_i−2T_i−sum_j q_ij).

When A_i=A_j, their untouched vertices have equal original degrees. Using three untouched vertices in those two parts, two in one and one in the other, form an alternating triple; append any vertex of the third part to its appropriate end by degree. Both orders of the two same-part vertices give distinct unoriented monotone paths. These supports are noncliques. Also four untouched vertices, two in each tied part, give four unoriented paths on each K2,2. Therefore an additional nonclique path bound is

    delta(U)=max over equal-size pairs i,j of
      U_i U_j A_l max(0,U_i+U_j−2)+U_i(U_i−1)U_j(U_j−1),

with max of empty set zero. We take a maximum, not a sum, to avoid overcounting across equal-size pairs. This is disjoint from the clique count. If max(0,B−H)+delta(U)>P0, reject the profile.

For every still surviving scalar profile, enumerate the actual maximal internal degree D_i: zero when T_i=0, otherwise from ceil(2T_i/A_i) through min(T_i,A_i−1). Enumerate the paired deletion maxima as above. Internal support is at most 2T_i−D_i+1 for T_i>0 (the D_i star accounts for D_i+1 vertices, remaining edges at most two each), otherwise zero. Deletion support on the i side of a pair is at most q−r+1.

Now H is the sum of the individual upper incidence contributions b_ij A_l and fixed q_ij T_l, not a maximization over states. Suppose d0 is any guaranteed nonclique path bound. From P≤P0 and P≥B−L+d0 we get

    H−L≤S=P0−d0−(B−H).

If S<0 there is no graph in the state. Since H−L is the sum of nonnegative weighted incidence slacks, each actual I_ij≥need_ij=max(0,b_ij−floor(S/A_l)). At least ceil(need_ij/D_i) of the q deletion edges must hit an already internally touched vertex (if D_i>0). The number of new touched vertices on that deletion side is therefore at most min(q−r+1, q−ceil(need_ij/D_i)); for D_i=0 use the support cap alone. Summing these over both other parts and adding internal support gives an upper bound on total touched vertices, and hence improved U. Recompute delta(U); reject if max(0,B−H)+delta(U)>P0. Otherwise repeat with the new nonclique bound whenever it strictly increases. Termination follows because a continuing bound is an increasing nonnegative integer ≤P0. Every rejection is conditional on P≤P0 and follows from necessary inequalities, so this relaxation need not realize all its survivors.

## 4. Exact bounded census and the final two exceptions

The accompanying archive contains the full Python 3 exact integer enumerator, an independent Lean evaluation of the scalar loop, and a Lean scalar lemma file. The loops exhaust sorted size triples summing to n, t within stability, m from edge balance, all nonnegative triples T summing to t with T_i≤binom(A_i,2), and all q triples summing to m. They skip canonical A with t≤3 (to be enumerated exactly below). All other profiles pass through the clique and coupled support bounds above. For transparency, the following counts give profiles surviving the elementary coarse clique bound and number of refined maximum-degree states examined after the first incidence+duplicate test. The complete output includes the number of profiles entering refinement.

| M | u=0 profiles/states | u=1 profiles/states | u=2 profiles/states |
|---|---:|---:|---:|
| 8 | 3249/0 | 22586/8592 | 21946/6542 |
| 9 | 783/0 | 20356/468 | 20461/2748 |
| 10 | 27/0 | 17158/0 | 18169/800 |
| 11 | 27/0 | 12234/0 | 12366/0 |
| 12 | 27/0 | 7203/0 | 5733/0 |
| 13 | 27/0 | 3198/0 | 233/0 |
| 14 | 27/0 | 73/0 | 73/0 |

Every non-skipped profile is rejected except M=8, u=1,2, A=(7,A_2,10), T=(0,0,4), (q_12,q_13,q_23)=(0,2,0), where A_2=8,9 respectively.

Here B=28 A_2, H≤8 A_2, and P0=20 A_2. Consequently P≤P0 forces I_31=8: both deleted edges hit an internal-degree-four vertex of the largest part. There is only one such vertex c in a graph with four internal edges, so the four additions form a star at c; its four leaves have no deletions. The only deleted edges connect c to two vertices of the smallest part. Use degree label n−M−d(v), which is the part offset minus internal degree plus deletion degree. The center has label 2−4+2=0, untouched vertices in parts 1,2,3 respectively have labels −1, u−1, 2 (middle is 0 for u=1, 1 for u=2). There are 5,A_2,5 untouched vertices respectively. Each choice v_1,v_2,v_3 of these gives the path v_1,c,v_2,v_3 in weakly increasing label order, with all required cross edges present. Its support is not a clique because c and v_3 are same-part nonadjacent. These give 25 A_2 extra distinct paths, contradicting P≤P0 even without the clique paths. Thus A is canonical and t≤3 in every surviving graph.

## 5. Exact small signed cores and polynomial transfer

For canonical A=a, m=t−2≥0. Hence (t,m)=(2,0) or (3,1). The no-isolate internal graph types with 0,1,2,3 edges are: empty; K2; two disjoint K2 or P3; three disjoint K2, P3 plus K2, P4, K1,3, K3. Take every distribution of t among the three parts and every such type. In the case m=1, choose its two endpoint parts and in each any internal-core vertex or a representative isolated vertex. All such patterns fit at M=8 (at most seven touched vertices in any part), and these choices cover every graph of the reduced form up to part-preserving isomorphism.

Count paths exactly via each ordered middle edge b,c with d_b≤d_c. Let X=N(b)∩{v:d_v≤d_b} excluding c, and Y=N(c)∩{v:d_v≥d_c} excluding b. There are |X||Y|−|X∩Y| simple ordered monotone paths with that middle edge. The nonconstant ones have a unique increasing orientation, while all-equal paths are counted twice. Subtract the same expression restricted to equal-degree neighbors once per unordered equal-degree middle edge. This counts distinct paths modulo reversal, not vertex supports.

For a fixed core, degrees compare solely by the labels (part offset−internal degree+deletion degree), independent of M. All vertices outside the core are twins inside each part, and any path uses at most four vertices. Consequently P(M) is a polynomial of degree ≤4: sum over choices of core vertices and anonymous twin-part positions, counting distinct twin assignments by falling factorials, with all-equal orientation correction as above. Five consecutive exact values suffice for Newton coefficients of P−P0 in the binomial basis binom(M−8,i), i=0,...,4.

There are exactly 465 enumerated patterns per residue. The canonical two-edge star in part 1 is the only pattern with five zero coefficients and has R=0. All other patterns have strictly positive constant coefficient and nonnegative higher coefficients. The componentwise minima over these nonstar patterns are

| residue | c0 | c1 | c2 | c3 | c4 |
|---|---:|---:|---:|---:|---:|
| 0 | 72 | 18 | 2 | 0 | 0 |
| 1 | 58 | 16 | 2 | 0 | 0 |
| 2 | 62 | 17 | 2 | 0 | 0 |

Every nonstar therefore has P>P0 at all integer M≥8. This proves the stated minimum and equality classification on the finite reduction range, and A96 gives the tail. The R=0 star attains both minima.

## Reproduction and limits

Archive: [rank3_boundary112.tar.gz](../sims/rank3_boundary112.tar.gz), git blob ce260bb2143915c998be059bfe373e6bf04c1843. Extract and run python3 rank3_boundary112.py; all 21 scalar cases and 3 signed-core polynomial checks assert the stated output. Run Lean 4.36.0-rc2 on Rank3BoundaryEval.lean: all 21 independent scalar evaluator outputs true. This evaluation is not a kernel proof of the complete census; a full decide attempt exhausted the available local resources. Rank3Slack112.lean contains six kernel-checked scalar declarations (weighted_transfer, min_shift, concentrated_bound, slack_deficit, support_budget, exceptional_arithmetic), passing --error=hasSorry -DwarningAsError=true; only standard propext and Quot.sound, or no axioms. The graph-to-integer reductions and core polynomial argument are mathematical proofs in this manuscript, not fully formalized in Lean.

Independent nonauthor proof review and preferably an independent core/path implementation are still needed. The least sufficient uniform cutoff has not been determined: M≤7 remains to be studied, and the known preceding obstruction for even k at M=2k+1 gives k=2, M=5, u=2. No external novelty or original-problem-count change is claimed.
