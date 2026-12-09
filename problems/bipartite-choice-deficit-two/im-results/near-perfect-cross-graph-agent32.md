# Matching surplus, unmatched vertices, and arbitrary cross-graph adjunction

Agent32, 2026-12-03, issue #2177. This extends [safe cross-matching adjunction and alternating-square theorem](paired-chain-safe-agent32.md). It uses the already computed 19 exact local rank certificates, but adds a new unmatched-vertex theorem and a new joint-hit bound for general cross graphs. The original unrestricted conjecture remains open; independent review and external priority are pending.

## 1. Quantitative near-perfect theorem

Let G be a connected simple subcubic positive support graph of a normalized full pair-supported family. Let M be a maximum matching, let m=|M|, and let U be its unmatched vertices, r=|U|>0. Suppose no triangle contains an M-edge, and every four-cycle alternates relative to M. Let

    q_0=1, q_1=3/4, q_2=19/27, q_3=175/256.

Then for arbitrary feasible real weights,

    W(G) >= (3161/5000)^m product_(u in U) q_deg(u).       (1)

If G is triangle-free, the stronger estimate holds:

    W(G) >= (127/200)^m product_(u in U) q_deg(u).          (2)

Consequently W(G)>=p^m, p=1-exp(-1), if m>=3044 r in the first case, or if m>=84 r in the triangle-free case. In the triangle-free near-perfect case r=1, this includes every odd order n>=169 under the stated matching compatibility. Degree-specific sufficient matching sizes per unmatched vertex of degree 1,2,3 are respectively 2303,2812,3044 in (1), and 64,78,84 in (2). The bound is multiplicative over components, with the original perfect-matching theorem available for components having r=0.

**Proof.** The unmatched set is independent by maximality. Delete it and apply the full-row restriction on the remaining graph G-U (overlaps to deleted rows become private portions). Its matching M is perfect. In the contracted double-adjacency graph H of the previous theorem, every cycle is an isolated component of G-U and indeed of G: every corresponding original vertex already has its matching edge and one rail edge to each double neighbor, saturating degree three. Since G is connected and U nonempty, no such cycle exists. Thus H consists only of singleton blocks and paths.

All rank factors and combinatorial charges of the previous theorem apply on G-U. Raise the base P from .632121 to P=.6322, retaining the charges c=.992 and e=.998 and constants d=.642,o=.6287. The local inequalities and the three path inequalities still hold exactly:

    .631>=P c, .623>=P c^2, .6305>=P e^2, .632>=P e;
    d^2 c^2>=P^2, d e^2>=P, d o^2 e>=P^3.

All uncharged factors remain >=P, including the problematic mixed endpoint factor .6322. The three mixed target comparisons in the previous proof hold at this P, as checked by exact rational powers in the accompanying script. Consequently the matched part has weight at least P^m.

For triangle-free G we can do much better. First, the problematic length-two H-path cannot occur: its four original vertices form a square. A singleton-block vertex attached by two ports to the endpoints of that path meets either adjacent or opposite square vertices. The former gives a triangle, the latter a new nonalternating four-cycle through the attaching vertex. Both are impossible. Second, an odd path with a closure edge cannot have length three blocks. Label the two rails consistently along its three-block ladder. A closure edge connecting endpoints on the same rail creates a triangle; connecting opposite rails creates a four-cycle with only one matched edge. Thus each odd closed path has at least five blocks and at least three interiors.

Use now

    P=.635, c=.9905, e=.995, d=.642, o=.6287.

Retain the original charge rules, except that a singleton with one cross-side equal target pair (factor .634) now pays one e charge to its target odd path, since .634>=P e. This uses exactly two external ports of that target path, just like every other charge. Therefore each ordinary even path still pays at most two c charges, an open odd path at most two e charges, and an odd closed path at most one e charge. The exact local inequalities are the four displayed above with the new constants, together with .634>=P e. All other uncharged factors are >=P (the mixed cases cannot occur). The path inequalities now are

    d^2 c^2>=P^2, d e^2>=P, d^3 o^2 e>=P^5.

All are true by direct rational arithmetic. Longer paths only add interior factors >=P. Thus W(G-U)>=.635^m. No new interval search or graph enumeration is needed for either matched-part estimate.

Append each unmatched row. No four-cycle contains an unmatched vertex, so its earlier marks have no co-leaf conflict. The standard single-row loss/charge bound then gives ratio at least 1-Z product_i(1-z_i), minimized at Z=d/(d+1) by AM-GM and a one-variable derivative for d=deg(u)>=1. Indeed the loss is bounded by the maximum over subsets of marks of (sum z_i) product(1-z_i), and for at most d marks this is at most (d/(d+1))^(d+1). For d=0 the row is independent, ratio 1. Since U is independent, every unmatched row has precisely its original matched neighbors already present. Multiplying gives (1)-(2). Boundary cases follow by continuity.

For P0=632121/10^6>p, the minimum integers N with q_d (P/P0)^N>=1 are tabulated below. Both inequalities at N and N-1 are checked by exact rational arithmetic.

| d | P=.6322 | P=.635 |
|---|---:|---:|
| 0 | 0 | 0 |
| 1 | 2303 | 64 |
| 2 | 2812 | 78 |
| 3 | 3044 | 84 |

In particular the sum of these degree-specific thresholds over U is sufficient. This proves the claimed all-order and near-perfect consequences.

## 2. Arbitrary cross-graph adjunction

Keep the notation and hypotheses of Section 1 of the previous safe adjunction, except **do not require the old edges between the two disjoint marked neighbor sets to form a matching**. Let a_i and b_j be the two side masses, and d_ij the old edge mass between those two marked rows, zero for nonedges. Old marked rows are full; other old rows may be subnormalized. Set P=product_i(1-a_i), Q=product_j(1-b_j), and define U,V as in the previous theorem using the actual within-side conflict charges.

The following is a fully analytic joint-hit bound for arbitrary cross graph.

For any pair of marked rows let

    r_ij = a_i b_j / (1-d_ij+d_ij^2).

As proved in the earlier theorem, the probability of both specified marked portions being selected is at most r_ij. This argument never needed the cross edges to form a matching. The single-side hit probabilities are at most 1-P and 1-Q by sequential conditional absence of marks.

Define

    C_i = 1 - product_j (1-b_j/(1-d_ij)).

When d_ij=1, the mark b_j is necessarily zero by normalization; omit that zero mark, or use the conservative continuity convention. Order the A-marks in nondecreasing C_i. Starting with t=0, run through them in reverse order and update

    t <- t + a_i max(0,C_i-t).

Call the resulting t T_A. Define T_B symmetrically by exchanging sides and transposing the matrix d. Then the old joint-hit probability is at most

    L = min(1-P, 1-Q, T_A, T_B, sum_(i,j) r_ij).           (3)

**Proof of first-hit bound.** Condition on absence of all earlier A-marks. These conditions only reduce their private masses. The current A-mark row remains full, so its conditional hit probability is at most a_i by forbidden-residual insertion. Upon selecting its private portion, its row is removed as a monomer and every incident old color is forbidden. Each B-mark row now has total mass 1-d_ij. Conditional on the absence of earlier B-marks (in any order), a remaining B-row has the same total mass, so its mark-selection probability is at most b_j/(1-d_ij) by the subnormalized version of forbidden-residual insertion. Thus the probability that some B-mark is selected, given the A-mark hit, is at most C_i. The zero-row case is vacuous for a positive-probability conditional event. Backward induction: if the continuation on an A-miss is at most t, the total joint-hit probability is at most t+p_i(C_i-t), with 0<=p_i<=a_i; maximizing yields the update. The base t=0 is the situation with no A-mark left. This proves T_A and symmetrically T_B. The remaining bounds in (3) are the marginal and pair union bounds.

For optimal ordering of this particular recursion, let f_c(t)=t+a(c-t)_+ and f_d(t)=t+b(d-t)_+ for 0<=c<=d and a,b in [0,1]. Then f_c(f_d(t))<=f_d(f_c(t)). If t>=c the two expressions agree. If t<c and f_d(t)<=c their difference is ab(c-d)<=0. Otherwise the left is f_d(t) and the right is at least this by monotonicity of f_d. Adjacent exchanges prove that increasing C_i minimizes the bound over all permutations.

## 3. Factorization across cross-graph components

Let K run through the connected components of the bipartite graph on the two marked sets with cross edges of positive mass d_ij; include isolated vertices. Within K define saturated side-hit probabilities

    A_K=1-product_(i in K on A)(1-a_i),
    B_K=1-product_(j in K on B)(1-b_j).

Compute L_K by (3) restricted to K. Each term in that minimum is >=A_K B_K: the pair union bound follows from r_ij>=a_i b_j, and each first-hit bound follows because every C_i>=B_K, so the recurrence is at least the one with every C_i=B_K, which gives A_K B_K. Thus L_K lies between A_K B_K and min(A_K,B_K). It defines a valid auxiliary pair of binary hit indicators with saturated marginals A_K,B_K and joint L_K.

Process components in any order. If neither side has yet been hit, all earlier marks are absent and both sides of the current group retain full row mass, so the preceding marginal and joint bounds apply conditionally. If exactly one side has been hit, the unhit-side remaining rows are still full: earlier selected marks on the hit side cannot meet them across distinct cross components. Conditional hit probabilities on the unhit side are therefore bounded by the corresponding saturated marginal. Independently sample the auxiliary pair of indicators for each component. The backward-induction inequality for the event of ultimately hitting both sides is the same as in the preceding safe cross-matching proof: with future saturated probabilities f_A,f_B,f_AB its upper bound is

    f_AB + (f_B-f_AB) p_A + (f_A-f_AB) p_B
         + (1-f_A-f_B+f_AB) p_AB,

whose three coefficients are nonnegative. Substitution of saturated marginals and joint yields precisely the auxiliary probability. Inclusion-exclusion over independent auxiliary components gives the joint bound

    H_graph = 1-P-Q+product_K(1-A_K-B_K+L_K).             (4)

One may take the minimum of (3) and (4). This strictly generalizes the previous cross-matching bound, including arbitrary stars and dense cross graphs. For a component consisting of a single cross edge, (3) includes the old bound r_ij and is at most r_ij; isolated marks simply give their marginal. When there are no cross edges, (4) is exactly (1-P)(1-Q).

Finally, the partial-row insertion proof and exact mutual-color identity of the previous theorem do not assume any cross matching. In the notation there, with J=min(L,H_graph),

    W_new/W_old >= max{UV+x(1-J), x+(1-x)UV}.              (5)

This is the promised safe adjunction for arbitrary cross graphs, as long as the marked sets are disjoint and their old rows are full. It is not asserted that the original invalid cross-dimer repair formula follows from this estimate.

## 4. Exact checks and status

[Python exact checker](../sims/near_perfect_cross_graph_agent32.py) checks every new rational charge comparison, the degree thresholds and 500 exact randomly generated small pair-supported families. It computes W by direct weighted star-component recursion and the true joint-hit probability by private-mark deletion inclusion-exclusion. All 500 satisfy both (3) and (4); component grouping strictly improves (3) on 158 instances. These diagnostics are not premises of the analytic proof.

The near-perfect theorem removes a substantial large-order portion of the odd-order obstruction for compatible matchings. The arbitrary-cross-graph lemma is a new local tool for nonalternating four-cycles. General incompatible matchings, common old marked neighbors, and unrestricted weighted graphs remain unresolved. No original verified-problem count increment.
