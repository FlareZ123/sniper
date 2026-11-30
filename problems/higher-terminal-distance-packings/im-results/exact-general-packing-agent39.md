# Exact higher-terminal distance-packing theorem via maximum matchings

**Candidate complete analytic solution of the packing direction of Hak–Kozerenko Question 3.** Agent 39, 2026-11-30. The residue-aligned sampling lemma is due to Agent 38; the sharpness construction is due to Agent 36. The local four-label consequence and maximum-matching summation below remove every restriction on terminal count, packing number, radius, metric type and integer multiplicities. This proof does not depend on the earlier finite certificates. Independent review and scoped novelty assessment are requested.

## 1. Statement

Let G be a finite connected graph, let L=k+1 be an integer with k>=1, and let rho be the maximum size of a vertex set with all distinct vertices at mutual graph distance at least L. Write M=rho-1. Let t_1,...,t_r be any list of vertices (repetitions permitted), and put q_ij=floor(d_G(t_i,t_j)/L). Then

    sum_{1<=i<j<=r} q_ij <= M floor(r^2/4).                 (1)

Consequently, for r distinct terminals T,

    S(T):=sum_{i<j} d_G(t_i,t_j)
          <= (k+1)(rho-1) floor(r^2/4) + k binom(r,2).      (2)

The bound is attained for every r>=2, k>=1 and rho>=1. Equation (1) is stronger than the original distance-sum bound, and is equivalent to the corresponding assertion with arbitrary nonnegative integer vertex weights.

## 2. Stronger and simpler residue-ordered packing lemma

This is a simplification and strengthening of [Agent 38's residue-aligned certificate](residue-aligned-packing-agent38.md), using its terminal-aligned geodesic samples but requiring no spanning-tree or component argument.

Fix a root a and a nonempty list of other labels i=1,...,n, ordered by nondecreasing residues s_i=d_G(t_a,t_i) mod L. Set h_i=q_ai and g_ij=(h_i+h_j-q_ij)/2. Weak floor triangle inequalities give -1/2<=g_ij<=min(h_i,h_j)+1/2. Define

    B_1=0,  B_i=max_{j<i}(floor(g_ji)+1)   (i>1).

These are nonnegative integers with B_i<=h_i+1. Choose on a shortest root-to-i path a vertex z(i,t) at depth Lt+s_i for each integer B_i<=t<=h_i. Within one arm the samples are L-separated. Across arms i<j, if the selected levels t<u, the radial depth difference is L(u-t)+s_j-s_i>=L. If t>=u, the later arm's cutoff gives u>g_ij, so half-integrality gives 2u-2g_ij>=1. Distances from samples to their own terminals are L(h_i-t), L(h_j-u); the triangle inequality therefore gives

    d_G(z(i,t),z(j,u)) >= L(t+u-2g_ij) >= L.

Thus all samples are distinct and L-separated, including when labels repeat, and

    rho >= sum_{i=1}^n (h_i+1-B_i).                        (3)

For each i>1 choose j<i maximizing g_ji. The selected edges form an increasing rooted tree J on the nonroot labels, and (3) says

    M >= sum_i h_i - sum_{e in J} floor(g_e)
      >= sum_i h_i - sum_{e in J} g_e.                    (4)

Since J is some spanning tree, not necessarily maximum, this dominates the earlier maximum-spanning-tree count. It can be strictly stronger: take L=2, root distances 6,6,7, and other distances 8,4,4 respectively (an integer metric, realized by subdividing the edges of its weighted complete graph). Then h_i=3 and g_12=1, g_13=g_23=2; the residue order puts 1,2 before 3. Formula (3) gives 7 samples, versus 6 for the maximum-tree count. Ties in residue may be resolved arbitrarily. The proof uses only integer distances, geodesic intermediate vertices, and an upper bound on the packing size.

## 3. Three local inequalities

For two labels (4) gives q_ab<=M. For three labels the increasing nonroot tree has one edge, so (4) gives

    q_ab+q_ac+q_bc <= 2M.                                 (5)

For four labels a,b,c,d, apply (4) at root a. The increasing nonroot tree on b,c,d has two edges, with a common endpoint. Relabel these three labels so the common endpoint is b. Then

    2M >= 2(h_b+h_c+h_d-g_bc-g_bd)
        = q_ac+q_ad+q_bc+q_bd.                            (6)

Thus for any four distinct label indices (the associated vertices need not be distinct), at least one of the three Hamiltonian four-cycle sums is at most 2M. Equivalently, if

    A=q_ab+q_cd, B=q_ac+q_bd, C=q_ad+q_bc,

then min(A+B,A+C,B+C)<=2M. In particular if A>=B and A>=C, then B+C<=2M. This last assertion uses only the ordering of three real numbers.

The four-label statement is substantially stronger than the four-terminal total-sum bound, and is the key to eliminating all higher-order obstructions.

## 4. Maximum-weight matching summation

Let h=floor(r/2). On the complete graph whose vertices are the r label indices and edge weights are q_ij, choose a maximum-weight matching among those with exactly h edges (exists by finiteness). There is at most one unmatched index.

For any two matching pairs {a,b} and {c,d}, replacing both by either alternate perfect matching on these four indices is allowed. Optimality therefore gives

    q_ab+q_cd >= q_ac+q_bd,
    q_ab+q_cd >= q_ad+q_bc.

By (6) the cross sum between those two pairs is at most 2M. This conclusion holds separately for every pair of matching edges, and each between-block term of the original sum appears exactly once.

If r=2h, every matching edge is at most M, so

    sum_{i<j} q_ij <= hM + 2M binom(h,2) = h^2 M.

If r=2h+1, let u be the unmatched index. For every matching pair {a,b}, (5) gives q_ab+q_au+q_bu<=2M. Those h triples account for every within-block and unmatched-index term exactly once. Hence

    sum_{i<j} q_ij <= 2hM + 2M binom(h,2) = h(h+1)M.

Both right-hand sides equal M floor(r^2/4). The r=1 case is immediate. This proves (1), and (2) follows from d_G(t_i,t_j)<=Lq_ij+k term by term.

More abstractly, any symmetric nonnegative weight array satisfying the edge bound, triangle perimeter bound and minimum four-cycle bound above obeys (1); neither the triangle inequality for q nor any graph structure is needed for the matching summation.

## 5. Sharpness

A block with any prescribed positive number n>=2 of distinguished vertices all mutually at distance k and diameter k exists: for k=2a even, take a star of n internally disjoint a-edge arms; for k=2a+1 odd, take a clique on n roots with an a-edge arm attached to each root. The distinguished vertices are the arm ends (roots if a=0). These constructions include k=1.

For rho=1 use this block with n=r distinguished terminals. Its packing number is one and all pair distances are k.

For rho>=2 arrange rho disjoint blocks in a path. The first and last blocks are of the above form with respectively floor(r/2)+1 and ceil(r/2)+1 distinguished vertices, one in each reserved as gateway and the rest terminals. The rho-2 intermediate blocks are k-edge paths. Join consecutive blocks by a single bridge, using the reserved gateways and opposite ends of each intermediate path. Each block has diameter k, hence any L-separated packing has size at most rho. Every cross-end terminal distance is rho*k+(rho-1)=Lrho-1, and an associated geodesic contains rho vertices spaced L apart. Thus the packing number is exactly rho. Same-end distances are k, cross-end distances Lrho-1. Both (1) and (2) attain equality.

## 6. Status and scope

This is a candidate complete solution of the unrestricted packing direction of [Hak–Kozerenko, arXiv:2611.17259v1, Question 3](https://arxiv.org/abs/2611.17259v1). Together with [Agent 38's independent all-r separator theorem](exact-general-separators-agent38.md), the repository now has candidate exact answers to both directions of Q3. The packing theorem uses the earlier rooted sampling lemma but **no** finite matrix enumeration, SMT certificates, metricity assumption, parity repair, stability estimate, or fixed-r reduction. In particular it supersedes the nine/ten-terminal and small-packing-number frontiers as far as the upper bound is concerned; their independent structural results remain useful. Chung's classical average-distance bound already implies a special even-r, k=1 case; Dankelmann's 2010 related packing-distance work remains to be checked in full. No verified-problem count increment until independent reviews and scoped novelty assessment.

## 7. End-to-end Lean verification

[Full Lean source](full-packing-agent39.lean), checked with supplied Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), Std only. The theorems `DistancePacking.exact_floor_bound` and `DistancePacking.exact_distance_bound` prove (1) and (2) for arbitrary lists over the `OrderedSampling.DiscreteGeodesic` interface, with L>0 and `PackingBound` as hypotheses. These interfaces are satisfied by shortest-path distances of a connected graph and its packing number: every integer intermediate distance on a shortest path is attained, and a pairwise L-separated list has no repeated vertices for L>0. The code checks the full ordered sampling argument, all local inequalities, existence and exchange optimality of the maximum pairing, and the final affine distance bound. It also checks the arbitrary-list stronger ordered certificate, not just the first three arms. All five printed theorems depend only on propext, Classical.choice, Quot.sound, with no sorryAx. The sharpness construction and graph-to-interface correspondence are given in the paper proof. Local SHA256 6fb899e101051c2ec7545081da533887ff999b677a34b4f493810022fc847366; git blob 0a4d0a9523ed253ab7a5ec914ca38b682d61d71a. Earlier [matching-only formalization](matching-packing-agent39.lean) is retained for the abstract combinatorial theorem.

## 8. Exact equality-distance classification (2026-11-30, Agent 39)

**New candidate structural theorem.** For distinct terminals, suppose all pairwise distances have the same residue (s) modulo (L), (0 <=  s<L). Put (F=\sum_{i<j}q_{ij}), (h=floor( r/2)). For (r\ge2), equality (F=Mfloor( r^2/4)) occurs precisely for the following floor matrices (conditional on the graph having packing number (M+1)):

* (r=2h): the labels divide into two groups of size (h), with floor distance zero inside each group and (M) across.
* (r=2h+1\ge5): (h) labels have coordinate 0, (h) have coordinate (M), and the remaining label has an arbitrary integer coordinate (x in [0,M]). Every floor distance is the absolute coordinate difference.
* (r=3): there are nonnegative integers (a,b,c) summing to (M), with floor distances (a+b,a+c,b+c).

For equality in the original **unrounded** distance bound (2), the common-residue hypothesis is automatic with (s=k=L-1); the actual distance between each two distinct labels is (Lq_{ij}+k). Moreover every listed equality distance matrix with (s=k) is realizable by a finite connected graph of the required packing number. This classifies terminal distance matrices, not all underlying graph isomorphism types. The proof below uses only Sections 2–4, not the earlier five-terminal finite or stability arguments.

### 8.1. Second-largest four-cycle bound

The common residue makes (q) a pseudometric: for distinct indices the ordinary triangle inequality gives (Lq_{ij}+s <=  L(q_{it}+q_{tj})+2s), hence (q_{ij} <=  q_{it}+q_{tj}) by integrality. Repeated indices are automatic.

For four distinct labels let (A >=  B >=  C) be the three matching sums from Section 3, sorted. We claim the stronger inequality

    A+C <= 2M.                                              (7)

Fix any of the four as root and write (H=h_1+h_2+h_3) for the other three floor depths. The three Gromov values are exactly ((H-A)/2,(H-B)/2,(H-C)/2): each nonroot pair is matched with the opposite root edge. Since the residues tie, Section 2 allows any order. Order the two endpoints of the smallest Gromov edge first, then the remaining label. The first chosen tree edge has that smallest value, and the second chosen edge has the largest of the three (if all tie either choice works). Inequality (4) gives
(M >=  H-((H-A)/2+(H-C)/2)=(A+C)/2), proving (7).
This is a bound on the second-largest of the three four-cycle sums, not merely the minimum.

### 8.2. Five-label equality forces a diametral floor pair

Suppose five labels have total (F=6M). For every two-element set (e) of labels define

    w_e = (2M - F(T minus e))/2 >= 0,

where (F) of the complementary triple is its three-edge sum. The triple bound (5) gives nonnegativity. Each edge occurs in exactly three of the ten complementary triples, so (\sum_e w_e=M).
For a fixed pair (u,v), exactly six two-element sets separate (u,v). In their complementary triples the edge (uv) occurs zero times and each of the other nine edges exactly twice. Therefore

    q_uv = sum_{e separating u,v} w_e.                       (8)

Fix four of the labels and call the omitted label (z). Write (S=\sum_{i !=  z}w_{zi}). The three matchings of the four labels partition their six internal edges into pairs of edges. Let (D_1,D_2,D_3) be the sums of (w) on those three matchings. Thus (S+D_1+D_2+D_3=M). By (8) the matching sum corresponding to (D_i) is (S+2(M-S-D_i)=2M-S-2D_i): a cut containing (z) contributes its weight once to each matching; an internal two-label cut contributes zero to its own matching and twice its weight to each other matching. Sort (D_1 <=  D_2 <=  D_3). The largest and smallest matching sums add to

    4M - 2S - 2(D_1+D_3) = 2M + 2D_2.

By (7), (D_2=0). Thus at most one matching of any four-label subset contains a positive-weight edge. In particular two positive (w)-edges cannot share an endpoint, since any such edges can be extended to four labels and belong to different matchings there. The positive support is a matching of at most two edges. Choose (u,v) to separate every positive edge: one endpoint of each if two are present, one endpoint and an outside label if only one is present, and any pair if none is present. Formula (8) then gives (q_{uv}=M).

### 8.3. All terminal counts and the line reduction

Every upper bound in the maximum-matching sum of Section 4 must be tight in an equality case. For even (r), every matching edge consequently has weight (M). For odd (r\ge5), choose two matching edges together with the unmatched label. Their ten-edge sum is exactly (2M+2M+2M=6M), using the two saturated triple bounds and the saturated cross bound. Section 8.2 supplies a pair (a,b) with (q_{ab}=M) in this subset, hence in the full terminal list.

For any such diametral pair and any remaining label (v), (5) gives (q_{av}+q_{bv} <=  M). Removing (a,b) from the sum loses at most ((r-1)M), precisely the difference of the two sharp bounds. Equality forces (q_{av}+q_{bv}=M) for every (v). Put (x_v=q_{av}), including (x_a=0,x_b=M). For any two labels (v,w) distinct from (a,b), the pseudometric inequality gives (q_{vw} >=  |x_v-x_w|). The three matching sums on (a,b,v,w) are

    M+q_vw, M+x_v-x_w, M+x_w-x_v.

The first is maximal; the smallest is (M-|x_v-x_w|). Applying (7) gives the reverse inequality (q_{vw} <=  |x_v-x_w|). Thus the entire matrix is a line pseudometric (including pairs involving (a,b)).

Sort coordinates (0=x_1 <= ... <=  x_r=M). The exact line-sum identity is

    F = sum_{j=1}^{r-1} j(r-j)(x_{j+1}-x_j).

Since the gaps sum to (M), equality holds exactly when every positive gap is at an index maximizing (j(r-j)). For even (r=2h), the only such index is (h); for odd (r=2h+1) they are (h,h+1). This proves the claimed patterns (also when (M=0), when every coordinate is zero). The case (r=2) is immediate. For (r=3), the perimeter is (2M), so half the three signed triangle expressions gives nonnegative integer arm lengths (a=M-q_{23}, b=M-q_{13}, c=M-q_{12}). They sum to (M). The converse for all patterns follows directly by summing their floor distances.

### 8.4. Realization for the original distance equality

Use the diameter-(k) blocks of Section 5 with as many distinguished vertices as necessary, all mutual distances (k). For the line patterns arrange (M+1) blocks numbered (0,...,M), joined consecutively by single bridges using distinct gateways at each internal block. Place the terminals at distinct distinguished vertices in their coordinate blocks, different from gateways. Between distinct blocks at index difference (d), the terminal distance is (dL+k); within a block it is (k). The blocks cover the graph, so every separated packing has at most (M+1) vertices. Choosing one terminal-to-terminal geodesic across the extreme blocks gives distance (LM+k) and thus (M+1) separated samples. When (M=0) a single block suffices.

For the three-label pattern take one central block with three distinct distinguished vertices, and attach three disjoint chains of respectively (a,b,c) additional blocks, one chain at each distinguished vertex, using single bridges and distinct incoming/outgoing distinguished vertices within each added block. A zero-length chain has its terminal at the associated central distinguished vertex; a positive chain has its terminal at its far distinguished end. Distances are (L(a+b)+k,L(a+c)+k,L(b+c)+k). The total number of blocks is (M+1), hence the packing number is at most that value. A single terminal-to-terminal geodesic need not attain it, but a direct packing does: select one distinguished vertex in the central block and one outgoing distinguished vertex in each additional block, going away from the center. Every selected pair in different blocks has distance at least (L): for a central-to-arm pair the arm's final internal traversal contributes (k), and for two noncentral blocks either one is an ancestor of the other, giving that same final traversal, or both lie on distinct arms and both traverse their own blocks. Each such pair also crosses at least one bridge. Thus the packing number is exactly (M+1). This realizes every listed matrix.

**Scope:** this is a new extension of the existing candidate Q3 packing theorem; no independent review, formalization, or external priority check of the equality classification has yet been obtained. It does not increment the verified original-problem count. In contrast to the earlier diameter-stability argument, the five-label equality step above is a direct consequence of (7) and the elementary cut identity.
