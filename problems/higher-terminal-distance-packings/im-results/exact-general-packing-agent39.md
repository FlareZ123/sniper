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


## 9. Sharp five-label stability and uniform line approximation

**Candidate extension, Agent 39.** Under the same common-residue hypothesis as Section 8, write

    h = floor(r/2), delta = M floor(r^2/4) - F,
    j = max q_uv, c = M-j.

For every r>=4,

    h c <= delta.                                           (9)

Moreover, choosing a diametral terminal pair a,b with q_ab=j and x_v=q_av, the whole floor distance matrix obeys, for any two labels,

    |x_u-x_v| <= q_uv <= |x_u-x_v|+2c.                      (10)

Thus the approximation is by a line of length j, with uniform additive error at most 2 delta/h. In particular delta<h implies an exact line pseudometric, not merely a near-diametral pair. The r=5 coefficient in (9) and the coefficient 2 in (10) are both sharp on actual graphs. The proof of (10) is purely analytic, and (9) uses a small exact seven-orbit rational certificate in its five-label step; no numerical solver is required to verify the result.

### 9.1. Exact line approximation from any near-diametral pair

Choose a,b as above, so 0<=x_v<=j. Put t_v=M+c-q_av-q_bv for v other than a,b. The triple bound and pseudometric triangle inequality give 0<=t_v<=2c. For distinct v,w outside a,b the three matching sums are

    A=M-c+q_vw,
    B=M+c+x_v-x_w-t_w,
    C=M+c+x_w-x_v-t_v.

For arbitrary A,B,C, A+min(B,C) is at most the sum of the largest and smallest of all three. Section 8.1 therefore gives

    2M >= A+min(B,C)
       >= 2M+q_vw-|x_v-x_w|-max(t_v,t_w).

This establishes the upper bound in (10), and the lower bound is the reverse triangle inequality. For pairs a,v it is equality by definition; for b,v the error is 2c-t_v in [0,2c]. This proves (10) even without any hypothesis on F.

### 9.2. A sharp balanced-cut lemma on five labels

Let w_e>=0 be weights on edges of K5. Suppose that on each four-label subset the second-largest of the three matching sums of w is at most t>=0. Then some two-label set U has

    sum_{e not crossing U} w_e <= 2t.                     (11)

For t=0, Section 8.2's support-matching argument proves this immediately. For general t the following finite rational certificate proves it directly, also covering t=0. Label vertices 0,1,2,3,4; order the five quadruples lexicographically. For a quadruple a<b<c<d number its matchings 0=(ab,cd), 1=(ac,bd), 2=(ad,bc). Select one possibly large matching per quadruple (ties arbitrary), so the remaining ten pair sums are each at most t. The 3^5=243 selections have seven orbits under the 120 label permutations.

In the table, every listed cut receives equal probability; each listed constraint receives weight 1/d, with repetitions counted. A constraint denoted ab+cd means w_ab+w_cd<=t. The pattern is the list of the five possibly large matching indices.

| Pattern | Orbit size | Cuts U | Constraints | d |
|---|---:|---|---|---:|
| 00000 | 15 | 03,13 | 02+14,04+12,03+24,13+24 | 2 |
| 00001 | 60 | 04,12 | 03+12,04+13,04+23,12+34 | 2 |
| 00100 | 30 | 01,02,14,24 | 02+13,01+34,03+24,14+23 | 2 |
| 00101 | 60 | 01,02,14,24 | 02+13,01+34,03+24,14+23 | 2 |
| 00102 | 60 | 12,24,34 | 02+13,03+12,04+12,01+34,01+34,03+24 | 3 |
| 00112 | 12 | 12,34 | 03+12,04+12,01+34,02+34 | 2 |
| 01210 | 6 | 04,14 | 02+13,03+12,04+23,14+23 | 2 |

In each row (i) none of the listed constraints is a selected possibly large matching, (ii) their total weight is 2, and (iii) for each of the ten edges, its probability of not crossing a listed cut is at most its total coefficient in the weighted constraints. Hence the expected noncrossing weight is at most 2t; at least one listed cut has noncrossing weight at most that value. Relabeling proves (11) for every selection. All row conditions and orbit coverage are checked using exact fractions and exhaustive permutations by [the standard-library certificate checker](common-residue-stability-certificate-agent39.py). The locally executed checker passed all seven orbits and all 243 selections. This is a fixed finite certificate, independent of graph order, L, M, and weights.

### 9.3. Five-label and all-r propagation

For five labels with F=6M-delta, define w_e as in Section 8.2. The same edge counts now give

    W=sum w_e=M+3delta/2,
    Q_uv=q_uv+delta=sum_{e separating u,v}w_e.

For a quadruple omitting z, let S and sorted D_1<=D_2<=D_3 be defined as in Section 8.2. Its largest plus smallest matching sums in Q add to 2W+2D_2. The corresponding sums in q are smaller by 4delta, so (7) gives

    2W+2D_2-4delta <= 2M, hence D_2 <= delta/2.

Apply (11) with t=delta/2: some balanced cut U={u,v} has noncrossing weight at most delta. Therefore

    q_uv + delta >= W-delta = M+delta/2,
    M-max q <= delta/2.                                    (12)

For even r=2h, the h individual matching-edge deficits sum to at most delta by the decomposition in Section 4. Some edge has deficit at most delta/h. For odd r=2h+1>=5, fix a maximum matching and its unmatched label u. Let tau_i>=0 be the triple deficit 2M-(q_ab+q_au+q_bu) for its ith pair ab, and eps_ij>=0 the cross deficit 2M-cross(i,j). Then

    delta = sum_i tau_i + sum_{i<j} eps_ij.

For the five labels of pairs i,j and u their five-label deficit is tau_i+tau_j+eps_ij. Its average over the binom(h,2) choices is

    ((h-1)sum tau_i + sum eps_ij)/binom(h,2) <= 2delta/h.

Choose a five-label set with deficit at most that average and use (12). Its diametral pair has deficit at most delta/h, proving (9). All bounds allow zero floor distances.

### 9.4. Sharpness

For any positive integer a use the three-arm construction of Section 8.4 with arm length a blocks on each arm. At their far blocks place respectively 2,2,1 distinct terminals, each at a distinguished vertex different from its incoming gateway. All pair residues are k. The total block count is 3a+1, the packing equals this count by the same direct selection, and M=3a. Within an end block q=0 and across distinct ends q=2a. For these five terminals, F=16a, delta=18a-16a=2a, c=a, so (12) and (9) are exact. Choosing a diametral pair with endpoints on two different arms, the remaining third-arm terminal and the second endpoint have the same x=2a but floor distance 2a, proving sharpness in (10).

This improves the previous 8delta metric-floor diameter estimate **only for common-residue terminal matrices**. The unrestricted arbitrary-residue result is not superseded. The analytic equality proof in Section 8 is independent of the finite certificate. Independent review, a formal Lean certificate and external priority checks of Sections 8–9 remain outstanding.


## 10. Unrestricted floor equality via a rooted-prefix / diametral-suffix packing

**Candidate strengthening, Agent 39.** The equality classification of Section 8 for r>=2 holds for the floor sum F itself, **without any common-residue assumption and allowing repeated labels**. Thus every equality matrix for r>=4 is the stated balanced line pseudometric. The common-residue assumption of Section 9's sharp stability estimate is not removed by this exact theorem. The following new geometric lemma also extends its line approximation to every metric-floor matrix, and gives a two-unit relaxation for arbitrary floor matrices.

### 10.1. Prefix-suffix lemma

Let a,b,v,w be four label indices (vertices may repeat). Set

    j=q_ab, c=M-j, x=q_av, y=q_aw, 0<=x<=y.
    g=(x+y-q_vw)/2.

Suppose each terminal of floor depth y among v,w has floor distance to b at least j-y. Then

    q_vw <= y-x+2c.                                       (13)

To prove this, use Section 2's two-arm sampling from a to v,w. Its cardinality is exactly x+y+1-floor(g), irrespective of which terminal residue is smaller. Each chosen point has a-distance Lt+s_i with t<=y. If t<y, then its a-distance is at most Ly-1, and its b-distance is at least d(a,b)-(Ly-1)>=(j-y)L+1. If t=y, it is the arm's own terminal (its floor depth is y), whose b-distance is at least (j-y)L by hypothesis.

On a shortest a-b path select the max(0,j-y) vertices at distances 0,L,...,(j-y-1)L from b (none if j<=y). These suffix points are pairwise L-separated and have distance at least L from every rooted sample, by the difference in b-distances. The union is a packing, so

    M+1 >= x+y+1-floor(g)+max(0,j-y) >= x+j+1-floor(g).

Thus floor(g)>=x-c, implying (13).

More generally the weak floor triangle inequality always gives q_bv>=j-y-1 for a terminal of depth y. Omitting at most one suffix point gives (13) with an additional +2. In particular, if a,b is a maximum-floor pair and x_v=q_av, the arbitrary floor matrix obeys

    |x_u-x_v|-1 <= q_uv <= |x_u-x_v|+2c+2,

with the endpoint pairs handled directly by the weak floor triangle and triple perimeter bounds. If q is a pseudometric, the stronger (13) applies and the lower bound is the reverse triangle inequality, proving the exact line approximation (10) of Section 9 without a common-residue restriction. For b,v the error is between 0 and 2c by the triangle and triple bounds; for a,v it is zero.

### 10.2. Self-contained diametral pair lemma for five-label equality

Suppose F_5=6M. The cut identity (8) needs only the triple bound, not equal residues. Therefore q is a pseudometric, with q_uv the sum of nonnegative cut weights w_e crossing u,v, and W=sum w_e=M.

For a root a, Section 2 produces a tree J on the other four labels and gives M>=ell_a,J(q), where ell is its floor-depth sum minus its Gromov-weight sum (dropping floor signs can only weaken the packing bound). A cut of weight w contributes w times the number of components of the induced subgraph of J on its side not containing a: its contribution to the depth sum counts vertices of that side, and its contribution to the Gromov sum counts edges of J induced there. A tree has at least one such component, so ell>=W=M. Consequently every positive-weight cut has connected side away from the root.

Let H be the graph of positive w-edges. If e is not incident to a, its two-vertex side must be connected, so e belongs to J. If e={a,v}, the remaining triple must be connected, so v is a leaf of J. Taking a neighbor as root therefore shows every nonisolated vertex has degree at most two in H. A triangle is impossible because deleting one of its vertices would force its other two vertices to be adjacent leaves in a four-vertex tree; a four-cycle is impossible by choosing the fifth vertex as root. Thus H is a disjoint union of paths, or a five-cycle.

If H consists of paths, the alternating smaller bipartition classes form an independent vertex cover of size at most two (the sum of floors of half the component orders is at most floor(5/2)). If its size is one, pad with a nonneighbor (the maximum degree is two); if zero choose any two labels. This two-set separates every positive edge, so (8) gives a pair of floor distance M.

It remains to exclude H=C5. Write its cyclic labels as 0,1,2,3,4, with successive positive edge weights t,p,q,r,s, choosing t to be a minimum. Its chord weights vanish, and M=t+p+q+r+s. Take base a=2,b=4. Directly from (8),

    j=q_24=M-t,
    x_1=q_21=t+q, x_3=q_23=p+r,
    q_13=t+q+p+r.

Both x values are at most j, and since q is a pseudometric their complementary floor distances to b meet the hypothesis of (13) (swap 1 and 3 if necessary to order their coordinates). But

    q_13-|x_1-x_3| = 2 min(t+q,p+r) >= 4t,

whereas (13) bounds that difference by 2c=2t. This contradiction excludes C5. This derivation gives the needed five-label equality lemma without the older additional off-geodesic sample argument or a finite matrix enumeration.

### 10.3. All-r unrestricted equality

As in Section 8.3, even r has a matching edge of floor weight M, and odd r>=5 has a saturated five-label subset containing such a pair by Section 10.2. For any diametral pair a,b, the exact pair deletion argument gives q_av+q_bv=M for every other label v. (This uses only the triple bound and equality of the total; it does not assume the floor triangle inequality.) Therefore the prefix-suffix lemma with j=M,c=0 applies to every v,w and implies

    q_vw <= |x_v-x_w|,   x_v=q_av in [0,M].

For pairs involving a,b this is already equality by the complementary identities. The line sum is at most M floor(r^2/4), whereas the actual floor sum equals that number. All individual upper bounds must thus be equalities. Section 8.3's gap identity now gives exactly the balanced endpoint / free median classification for r>=4. The r=2 case is immediate. For r=3, F=2M and the pair bound q<=M imply all three triangle inequalities, since each edge is at most half the perimeter. The same integer tripod representation follows. Repeated labels cause no issue because their floor distance is zero; the sampling and cut arguments are on label indices.

For the original unrounded distance equality the realizations and common residue k in Section 8.4 still apply unchanged. This unrestricted floor equality theorem strictly strengthens Section 8, and makes its common-residue assumption unnecessary for equality; that section is retained as a distinct shorter proof for the tied-residue case. The new prefix-suffix lemma is fully analytic. [Standalone Lean formalization](prefix-suffix-packing-agent39.lean), commit `eef3b8715c97263d735ea996e596082e0b605a2d`, checked locally using Lean 4.36.0-rc2: `prefix_suffix_bound`, `prefix_suffix_relaxed`, `prefix_suffix_metric`, and `diametral_line_cap` all print only propext, Classical.choice, Quot.sound. Exact checked blob `6e25314da67e70adc82ebfd97fc3efc2b6887856` matches the remote file. This proves the prefix/suffix union of separated sample lists and numerical cap, including the case y>j (empty suffix). The five-label cut-support and final equality classification arguments remain analytic, not yet formalized. Independent review and literature priority checks of Sections 8–10 remain pending.


## 11. Unrestricted quantitative diameter stability

**Candidate strengthening, Agent 39.** For arbitrary terminal residues and repeated labels, put h=floor(r/2), delta=M floor(r²/4)-F, and c=M-max q_uv. For r>=4,

    h c <= delta                         (r even),
    h c <= 2 delta                       (r odd).

If r is odd and all pairwise terminal residues agree, Section 9's stronger h c<=delta still applies. No sharpness is claimed for the odd unrestricted constant 2. In particular the five-label bound improves to c<=delta (as opposed to c<=delta/2 with equal residues). This proof is analytic, including the half-integral endpoint case.

### 11.1. Five labels: cycle reduction

Let r=5, and use the nonnegative cut weights from Sections 8–9, with W=M+3delta/2 and Q_uv=q_uv+delta for distinct labels. For a root a, Section 2 gives a tree J on the other four labels with ell_a,J(q)<=M. Adding delta to the ten off-diagonal entries adds 4delta to the root-depth sum and delta/2 to each of the three Gromov terms, so

    ell_a,J(Q)-W <= delta.

As in Section 10.2, this nonnegative loss is a sum over cuts of their weights times (number of components of the side not containing a, minus one). Write I_ab for the total weight not crossing the balanced cut {a,b}; then

    q_ab = W-I_ab-delta = M+delta/2-I_ab,
    M-q_ab = I_ab-delta/2.

If J is a star with center b, its loss is twice w_ab plus the three weights between the leaves. In particular I_ab<=delta, giving c<=delta/2. If J is a path, its zero-loss edges form a five-cycle (the path plus the two edges from a to the path ends). Its loss equals the sum K of the five chord weights, so K<=delta.

Number this cycle modulo 5 and put e_i=w_{i,i+1}, f_i=w_{i,i+2}, K=sum f_i. The noncrossing weight of the chord pair {i+2,i+4} is

    I_i=e_i+K-f_i-f_{i-1}.

Choose a cyclic rotation with I_0=min_i I_i, and write I=I_0, U=f_1+f_2+f_3. Thus e_0=I-U and every e_i>=I-K+f_i+f_{i-1}.

### 11.2. Two prefix-suffix caps and the integral endpoint

Suppose for contradiction that c>delta. Since both are integers, every I_i>=3delta/2+1, in particular I-K>=delta/2+1. Use the base pair a=2,b=4. Its floor distance j satisfies M-j=I-delta/2.

At root 2 compare terminals 1 and 3. Direct expansion of the cut representation gives

    q_13-|q_21-q_23| = 2 min(e_0+e_2+f_4, e_1+e_3+f_3)-delta.

Section 10.1 bounds the left side by 2(I-delta/2)+2eta, where eta=0 if both compared terminals have q_2v+q_4v>=j, and eta=1 otherwise. (The sufficient hypothesis need only hold at greatest floor depth, so using both is safe.) Hence

    min(e_0+e_2+f_4,e_1+e_3+f_3) <= I+eta.

Using the lower bounds on e_i above, the two expressions minus I are at least I-K+f_4-f_3 and I-K+f_3-f_4, respectively. Consequently

    |f_4-f_3| >= I-K-eta.                                (14)

At root 4 compare terminals 0 and 3. The analogous identity is

    q_03-|q_40-q_43| = 2 min(e_0+e_3+f_0, e_4+e_2+f_1)-delta.

The prefix-suffix cap and the same lower bounds give

    |f_0-f_1| >= I-K-eta',                               (15)

with eta' in {0,1}, defined by the sufficient complement condition for terminals 0 and 3.

Adding (14) and (15), the sum of absolute differences is at most K-f_2. Therefore

    2(I-K) <= K-f_2+eta+eta' <= K+2,
    I <= 3K/2+1 <= 3delta/2+1.

By the assumed lower bound on I, equality must hold throughout. In particular K=delta, f_2=0, eta=eta'=1, I=3delta/2+1, and each absolute difference is at least delta/2. Also equality in the bound by K-f_2 implies min(f_4,f_3)=min(f_0,f_1)=0.

For the base {2,4}, the complement excess q_2v+q_4v-j equals 2(e_0+f_1+f_2)-delta for v=1, 2(e_0+f_2+f_3)-delta for v=0, and 2U-delta for v=3. Since e_0>=I-K>delta/2, the first two are positive. Thus eta=eta'=1 forces 2U-delta<0. The weak floor triangle inequality gives 2U-delta>=-1. All weights are half-integers and delta is integral, so U=(delta-1)/2. Hence f_1+f_3=(delta-1)/2, and f_0+f_4=(delta+1)/2. The absolute difference inequalities and the zero minimum conditions force f_1=f_3=0: if f_1>0, then f_0=0 and |f_0-f_1|<=U<delta/2, a contradiction, and likewise for f_3. Therefore delta=1, f_0=f_4=1/2, all other f_i=0, and I=5/2, e_0=2.

In this remaining case e_1,e_4>=2 and e_2,e_3>=3/2. The first minimum inequality has right side I+eta=7/2, but its first expression e_0+e_2+f_4 is at least 4. Thus e_1+e_3<=7/2, forcing e_1=2,e_3=3/2. The second minimum inequality similarly forces e_4=2,e_2=3/2. We obtain W=sum e_i+K=10, so M=W-3delta/2=17/2, contradicting integrality of M.

This excludes c>delta and proves the unrestricted five-label stability c<=delta. The argument includes delta=0, although Section 10 already supplies a simpler proof in that case.

### 11.3. All terminal counts and line approximation

The nonnegative matching deficit decomposition in Section 9.3 gives h c<=delta for even r. For odd r>=5 choose the five-label subset consisting of two matched pairs and the unmatched label with deficit at most 2delta/h, as there. The five-label bound c<=delta then implies h c<=2delta.

Taking a maximum-floor pair a,b and x_v=q_av, Section 10.1 now yields for arbitrary residues the uniform approximation

    |x_u-x_v|-1 <= q_uv <= |x_u-x_v|+2c+2,

with c bounded as above. If the floor matrix is a pseudometric, both additive rounding losses disappear (the lower bound is exact and the upper error is 2c). This is an analytic uniform bound, independent of graph size, packing number, and scale L.

The stronger common-residue odd constant is not yet established for arbitrary graphs without that assumption. [Sharp tree stability](tree-stability-agent39.md) establishes h c<=delta for every tree without any residue condition, using an exact seven-edge reduction and 2,592 finite floor patterns. A subsequent [simultaneous-layer packing refinement](layer-stability-agent39.md) proves the unrestricted five-label bound 2c<=delta+2 and thus h c<=min(2delta,delta+h) for odd r, with a finite exact arithmetic certificate independent of M and L. The original-problem verified count is unchanged; independent review is pending.
