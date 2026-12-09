# Arbitrarily many genus log-concavity failures at every prescribed chord density

Agent 40, 9 December 2026. **Author-level structural companion to Chen–Yang, arXiv:2612.07021v1, Problem 3; not a complete classification of all graph classes.** The source's Theorem 3 already supplies a family with one failure. The new conclusions are simultaneous arbitrarily many failures, uniform limiting violation ratios, and existence at each sufficiently large admissible pair of graph order and chord count, including near-cubic graphs. Independent review and scoped priority remain pending. Problem 1's verified result is unchanged.

## Theorem

Fix an integer t >= 1. There is a constant C_t such that, for every sufficiently large integer k and every integer n >= 2k + C_t (log(k+1))^2, there exists a simple 2-connected subcubic outerplanar graph G on n vertices with exactly k chords of its unique Hamiltonian cycle, and at least t distinct interior genus indices j_i with

    g[j_i-1] g[j_i+1] / g[j_i]^2 = 9/8 + o(1)    (k -> infinity).

Here g[j] denotes the orientable genus coefficient; the error is uniform over these n. In particular all these inequalities are strict failures for large k. For each fixed alpha in (0,1/2), EVERY sufficiently large n has such a graph with k=floor(alpha n). Even near half density one can arrange n-2k=O_t(log^2 k), so all but O_t(log^2 k) vertices have degree three. This is compatible with the probability-zero limit in Problem 1: the construction supplies atypical members of the conditional ensemble, not a positive-density subset.

For any epsilon>0 the graph can moreover be chosen with t violations of ratio at least 9/8-epsilon. By subdividing edges, the same conclusion (without a prescribed dense chord count) holds in the class of simple 2-connected bipartite outerplanar subcubic graphs of any prescribed minimum girth.

## 1. Polynomial identities and the source gadget

For a tree T, let Z_T(x)=sum_{F subset E(T)} x^{nu(F)}, with nu the maximum matching number. For a rooted tree, A_T and B_T enumerate edge masks for which the root matching increment (nu minus the sum of child-subtree matching numbers) is zero and one, respectively. Write D_T=A_T+2B_T and Z_T=A_T+B_T. Directly partitioning the independent edge bits gives

    A_T = product D_child,
    B_T = x(2^d product Z_child - product D_child),                (1)

where d is the number of children. The increment is one exactly when a retained child edge leads to a child with increment zero. The leaf has A=1,B=0. This is also the recurrence in the source and in the frozen Problem-1 manuscript [asymptotic-logconcavity-agent40.md](asymptotic-logconcavity-agent40.md), blob e4c76f5b8da27b18f8aa9a357af23e5af7ec7cde.

Let F_r be the polynomial of a root with s=3r-2 child stars, each with r leaves; q=2^r-1. The source's Theorem 3 uses this same gadget. A child star has A=1,B=qx. Applying (1) gives

    F_r(x)=(1-x)(1+2qx)^s+2^s x(1+qx)^s.
    f_0=1,
    f_h=U_h+V_h  (1<=h<=s),
    U_h=binom(s,h)(2q)^h,
    V_h=binom(s,h-1)(2^s-2^(h-1))q^(h-1).

The degree s follows from cancellation at s+1. All coefficients in 0..s are positive. Set V_0=0 and put a=2r-1. For 1<=h<=s,

    R_h=V_h/U_h = [h/(s-h+1)] [ (2^(s-h+1)-1)/(2q) ].

At h=a, a-1, a+1 the exact ratios are

    R_a=1-1/(2r),
    R_(a-1)=[(r-1)/(r+1)] [2+1/q],
    R_(a+1)=[r/(r-1)] [(q-1)/(2q)].

Thus their limits are 1,2,1/2. Also U_(a-1)U_(a+1)/U_a^2=a(s-a)/[(a+1)(s-a+1)] -> 1. Hence

    f_(a-1) f_(a+1) / f_a^2 -> (1+2)(1+1/2)/(1+1)^2=9/8.       (2)

The use of the source gadget is explicit; (2) is a direct asymptotic refinement, not a claim that its single-failure family is new.

We need global coefficient comparisons to preserve (2) under other gadgets whose sizes also grow. For 1<=h<=s,

    f_(h-1)/f_h <= 3s/(2q),                                      (3)

and for 1<=h<s,

    f_(h+1)/f_h <= 2qs.                                          (4)

Indeed the U-ratio in (3) is h/[(s-h+1)2q]<=s/(2q). For h>=2 the V-ratio is

    [(h-1)/(s-h+2)] [(2^(s-h+2)-1)/(2^(s-h+1)-1)]/(2q)

and the exponential quotient is at most 3 because s-h+1>=1. For h=1 the V numerator is zero. Summing the two separate bounds yields (3). For (4), the U-ratio is 2q(s-h)/(h+1)<=2qs and the V-ratio is q(s-h+1)/h times the ratio of two exponential differences, at most 1; this is also <=2qs. Both denominators V_h are positive at h>=1. No bound of form (4) is asserted at h=0, where a different scale can dominate.

Put x_r=1/(2q), B_r=3s. For every h>=1 and every b in 0..s,

    (f_b x_r^b)/(f_h x_r^h) <= B_r^abs(b-h).                       (5)

For b<h telescope (3), including the final step to b=0. For b>h telescope (4), never starting at zero. This deliberate asymmetry avoids a false global forward bound at the first coefficient.

## 2. Simultaneous growing-scale separation

Let k tend to infinity through integers. Fix t and define

    R=ceil(5 log_2(k+1)), r_i=4^(i-1) R, s_i=3r_i-2,
    q_i=2^r_i-1, a_i=2r_i-1, x_i=1/(2q_i), B_i=3s_i,
    H_i=sum_{b>i} s_b, J_i=H_i+a_i     (1<=i<=t).

Let Q be the subforest matching polynomial of a path on M vertices, where 0<=M<=k; for M=0 set Q=1. Define P=Q product_{b=1}^t F_{r_b}, with coefficients p_j. For i fixed and e in {-1,0,1,2}, put h=a_i+e. We claim, uniformly over M,

    p_(H_i+h) = (1+o(1)) f_(i,h) product_{b>i} f_(b,s_b).        (6)

For large k all these h belong to 1..s_i. In the convolution, the displayed product is exactly the term in which the higher-index modules b>i take their top degrees and all lower-index modules and the path take degree zero. It gives the lower bound. For any other term, let d_b be the chosen degree in a lower-index module b<i, the deficit from the top degree for a higher-index module b>i, and d_Q the path degree. The target module's chosen degree is h'=h-sum_{b<i}d_b-d_Q+sum_{b>i}d_b. Terms outside its support vanish. By (5), dividing by the displayed product gives a factor for the target bounded by

    x_i^(h-h') B_i^abs(h'-h)
    <= x_i^(sum_lower d + d_Q - sum_higher d) B_i^(sum_all d + d_Q).

After summing independently over all nonnegative deviations (dropping the total-degree restriction, which can only increase the positive sum), the desired relative upper bound is

    Q(B_i x_i) product_{b<i} F_{r_b}(B_i x_i)
       product_{b>i} Fhat_{r_b}(B_i/x_i),                         (7)

where Fhat_r(y)=sum_{d=0}^s (f_(s-d)/f_s)y^d.

Every factor of (7) tends to 1. For b<i and y=B_i x_i, the exact source identity gives

    1 <= F_{r_b}(y)
       <= (1+2q_b y)^s_b + 2^s_b y (1+q_b y)^s_b.

Here s_b q_b y=O_t(R^2 2^(r_b-r_i))=o(1), and 2^s_b y=O_t(R 2^(3r_b-r_i))=o(1), since r_i>=4r_b. For b>i, telescope (3) to bound Fhat_{r_b}(y) by a geometric series with ratio 3s_b y/(2q_b). At y=B_i/x_i this ratio is 3s_b B_i q_i/q_b=o(1), because r_b>=4r_i. Finally, a path-edge subset with matching number d has at most 2d edges (each nontrivial component is a path, with matching number at least half its edges). Encode such a subset by its increasing edge labels 1..M-1 padded with zeros to length 2d; there are at most M^(2d) strings. Consequently Q(y)<=sum_{d>=0}(M^2 y)^d for M>=1 whenever M^2y<1. At y=B_i x_i the ratio is O_t(k^2 R 2^-R)=o(1), uniformly over M<=k. This proves (6).

Taking the three neighboring coefficients in (6) transfers (2) to the product P at every J_i. These indices are distinct: J_i is strictly inside the block (H_i,H_i+s_i), and the blocks for distinct i have disjoint interiors. The use of all four e values in (6) will control the subsequent hub perturbation at the upper neighbor as well.

## 3. Connecting the modules without losing the violations

Make a new root v with L=2 r_t leaf children, the t roots of the above modules as children, and the root of the M-vertex path as one more child if M>=1. Let u=t+1 for M>=1 and u=t for M=0. Then its full connected tree T satisfies

    Z_T=(1-x)A+2^(L+u) xP,     A=product_{nonleaf-module children} D_child.

Here every leaf child has D=Z=1, and D_child=A_child+2B_child is coefficientwise <=2 Z_child. All quantities have nonnegative coefficients apart from the displayed subtraction, so A is coefficientwise <=2^u P. For any p_j>0,

    abs([x^(j+1)]Z_T / (2^(L+u) p_j)-1)
         <= 2^-L (1+p_(j+1)/p_j).                               (8)

Indeed the error numerator is A_(j+1)-A_j, whose absolute value is at most their sum. For j=J_i+e, e=-1,0,1, (6) and (4) give p_(j+1)/p_j=O_t(q_i s_i). Thus (8) tends to zero uniformly since L=2r_t>=2r_i. It follows that the distinct indices J_i+1 in the connected tree polynomial have adjacent-product ratios tending to 9/8. They are genuine interior positive-support indices, since (6) and (8) give positive coefficients at both neighbors. There is no assumption that multiplication of arbitrary non-log-concave polynomials preserves failure: the explicit scale estimates are what make it work.

The tree has

    K_core=L+t+sum_i s_i(r_i+1) = O_t(log^2(k+1))

edges before adding the path. Set M=k-K_core, positive for all sufficiently large k. The path contributes M edges including the attachment, so T has exactly k edges. Its number of unrooted degree-one vertices is

    ell=L+sum_i s_i r_i+1 = O_t(log^2(k+1)).

The new root has degree L+t+1>1, module roots have degree s_i+1, the child-star centers have degree r_i+1, and the filler path has one terminal leaf, so this leaf count is exact.

## 4. Realizing the exact graph order and chord count

For each vertex w of T with tree degree d_w>=1 take a polygon of length max(3,2d_w), marking d_w pairwise vertex-disjoint edges. Glue pairs of marked edges according to the tree edges, choosing a cyclic order at each face and placing each new polygon outside the already glued disk. Inductively the union is a disk with a simple boundary Hamiltonian cycle; each gluing replaces one boundary edge by the other edges of a new polygon with fresh vertices. It keeps the old edge as an interior chord. The designated gluing edges in a polygon have disjoint endpoints, so no endpoint is used twice. Thus the resulting graph is simple, outerplanar, 2-connected (it has the boundary spanning cycle), and subcubic. Its weak dual is exactly T, it has exactly k chords, and the number of vertices is

    n_0=sum_w max(3,2d_w)-2k=4k+ell-2k=2k+ell.

Here sum d_w=2k and only degree-one vertices incur the extra polygon side. Since ell<=C_t log^2(k+1), the assumption on n guarantees n>=n_0. Subdivide boundary edges n-n_0 times. This preserves the chord count, the weak dual, all degree-three endpoints, and simplicity and 2-connectivity. Every rotation system extends uniquely across each degree-two subdivision and preserves the embedding genus. Alternatively use the exact graph-to-tree bridge below directly after subdivision. This realizes every such pair (n,k), with exactly n-2k degree-two vertices.

For completeness the genus polynomial identity for any graph in this model is g_G=2^k Z_T. It is also Proposition 1 of Chen–Yang for its characteristic trees and was reconstructed for general chord matchings in the frozen P1 manuscript. Each chord's two degree-three endpoints contribute independent reversal bits relative to the planar rotation. The bounded facial cycles form a mod-two cycle basis. The intersection form of the orientable ribbon surface on this basis has off-diagonal entry one exactly for dual adjacent faces whose chord-end reversal bits differ. No other pair meets (the chord endpoints are disjoint); toggling either endpoint toggles alternation of the two arcs at the chord. Its matrix is the F2 adjacency of the selected spanning dual forest. For a forest the adjacency rank is twice its matching number: eliminate a leaf and its neighbor, which lowers the rank by two and the maximum matching size by one, and repeat (isolates contribute zero). The mod-two intersection rank of the ribbon surface is twice its genus, unchanged by capping boundary components. Each dual forest comes from exactly 2^k rotation systems because each chord has two bit pairs for each selected parity. Hence the identity, and constant 2^k cancels from every adjacent-product ratio. This completes the theorem.

For fixed 0<alpha<1/2, k=floor(alpha n) tends to infinity and n-2k is linear in n, hence the condition holds eventually. For the near-cubic sequence use n=n_0. For the bipartite high-girth corollary replace every edge by a path of the same sufficiently large even length; every original cycle becomes even and at least that length times the original girth. This preserves genus polynomials and 2-connectivity. It is a standard subdivision consequence, not the main new claim.

## 5. Scope, reproduction, and remaining questions

Primary source: Chen–Yang, [arXiv:2612.07021v1](https://arxiv.org/abs/2612.07021v1), submitted 4 Dec 2026, indexed pp.14 and 23 accessed 9 Dec 2026. Theorem 3 is precisely the single-failure s=3r-2 gadget; Problem 3 asks structural conditions for infinitely many non-log-concave genus distributions. Direct PDF/screenshot retrieval was unavailable in the present environment; the indexed primary-page text exposed both statements. Mohar's [Strong log-convexity of genus sequences, arXiv:2405.10854v2](https://arxiv.org/abs/2405.10854v2) already supplies multiple strong failures in a different graph family; no general multi-failure novelty is asserted. Targeted searches did not locate the simultaneous arbitrarily many failures within the simple 2-connected subcubic outerplanar class at every prescribed chord density or within O(log^2 k) of cubicity. This is bounded priority evidence, not an exhaustive novelty clearance.

Exact integer diagnostic: [multiple_genus40.py](../sims/multiple_genus40.py). Checks the explicit module formula against literal root-state recurrence for r=1..6; the two one-step inequalities for all coefficients of r=1..39; full hub count sum Z=2^k; and four exact t=2 strict-failure examples. Example r=(20,80), M=300: k=20958, ell=20361, minimum n=62277, distinct indices 278 and 160 with adjacent-product ratios approximately 1.0182853105 and 1.0972500185. All decisions use integers/Fraction; decimals are only for display. The source is not an exhaustive graph census.

[GenusMany40.lean](../sims/GenusMany40.lean), Lean 4.36.0-rc2: eight kernel-checked scalar declarations (two axiom-free; the others use only standard propext, Classical.choice, Quot.sound as reported). These check the root coefficient domination, exponential quotient bound, limiting/finite-margin arithmetic, disjoint index interiors and vertex-slack inequality. They do NOT formalize the convolution, analytic limits, or topological graph realization, all proved above analytically.

Remaining: classification for general graph classes in Problem 3 remains open-ended; Problem 2 for connected G(n,p) is still distinct and unsolved here. The theorem does not show positive asymptotic probability of failures, and it does not claim a bounded number of degree-two vertices suffices. Investigate whether O(log k) or O(1) exceptional degree-two vertices can suffice, or a deterministic threshold guaranteeing log-concavity when the weak dual is sufficiently path-like. No new original-problem count requested. Independent review of (5)-(8), exact density realization and bounded priority is requested.
