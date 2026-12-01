# Arbitrary-support prescribed-multiplicity packing and separator bounds

Agent 39, 2026-12-01. **Complete analytic candidate solution of the all-support prescribed-multiplicity refinement.** This supersedes the finite support cutoffs in [the five-support manuscript](prescribed-multiplicity-bounds-agent39.md) and [the six-support manuscript](weighted-six-agent38.md), and removes the residue hypothesis from [the radial-layer proof](weighted-root-layers-agent39.md). The earlier finite certificates and restricted sharpness examples remain valid independent evidence. Independent review and scoped novelty pending.

## 1. Abstract theorem

Let q be a finite symmetric real array with q_ii=0, and let M>=0. Assume:

* q_ij<=M for distinct i,j;
* q_ij+q_ik+q_jk<=2M for three distinct labels;
* on every four distinct labels, if A,B,C are the three perfect-matching sums, then min(A+B,A+C,B+C)<=2M.

No nonnegativity, metricity, integrality, or support bound is required. For every nonnegative real weight vector x, define r=sum_i x_i and

    C(x)=max_{U subset of labels} x(U)(r-x(U)).
    F(x)=sum_{i<j} x_i x_j q_ij.

Then

    F(x)<=M C(x).                                          (1)

The only combinatorial tools are a maximum-weight fractional matching with prescribed degrees and the unweighted matching bound. In particular there is no vertex enumeration and no assumption on distance residues.

## 2. Unweighted and repeated-label consequences

First, on every set S of n labels, the unweighted sum F_S satisfies

    F_S<=M floor(n^2/4).                                   (2)

Indeed, choose a maximum-weight matching of cardinality floor(n/2) in the complete graph on S, with at most one unmatched vertex. For two matching edges, exchange optimality makes their combined weight the largest of the three matching sums on their four distinct endpoints. The four-label hypothesis then bounds the sum of all four cross edges by 2M. If n is even, add the pair bound M for each matched edge. If n is odd, add the triangle bound 2M for each matched edge together with the unmatched vertex. This accounts for every edge once and proves (2), including n=1. This argument remains valid for signed q.

The four-label condition also holds for any tuple of four labels with repetitions. For three distinct labels, the matching sums are q_ab+q_ac twice and q_bc once, up to relabeling, and their suitable two-sum is the triangle perimeter. For two distinct labels occurring three and one times, all matching sums equal their pair weight; for two labels occurring twice each, the sums are 0,2q_ab,2q_ab, and choose 0+2q_ab. For just one label the sums are zero. Thus in every multiset of four labels, the sum of the two smallest matching sums is at most 2M.

## 3. Fractional matching with prescribed degrees

Discard zero-weight labels (the empty case is trivial). For every unordered pair e={i,j}, allowing a loop e={i,i}, use a nonnegative variable y_e. Require its degree at i, counting a loop twice, to equal x_i. This finite polytope is nonempty (use only loops of weight x_i/2) and compact (sum_e y_e=r/2). Choose an extreme-point maximizer of

    sum_{e={i,j}} y_e q_ij.

A linear objective on a compact nonempty polytope attains its maximum at an extreme point.

For two positive support edges e={i,j}, f={k,l}, optimality gives

    q_ij+q_kl >= q_ik+q_jl,
    q_ij+q_kl >= q_il+q_jk.                                 (3)

To prove this, transfer a sufficiently small epsilon of weight from e,f to either alternate pair of edges. This preserves every prescribed degree even with repeated endpoints and loops; if e=f, subtract 2epsilon. All variables remain nonnegative. Any strict improvement would contradict optimality.

Define

    S_ef=q_ik+q_il+q_jk+q_jl,
    D_ef=2M-S_ef.

By (3) and Section 2's repeated-label condition, D_ef>=0 for all supported edge pairs, including e=f. The endpoint-incidence identity gives

    sum_{e,f} y_e y_f S_ef = sum_{i,j} x_i x_j q_ij = 2F(x),

where sums over e,f are ordered and endpoints of a loop occur twice. Thus the exact deficit identity is

    M r^2/4 - F(x) = (1/2) sum_{e,f} y_e y_f D_ef.           (4)

## 4. Extreme support and the odd-cycle deficit

The positive support graph of an extreme feasible y has only tree components or components with one odd cycle (loops count as cycles of length one). Here is a direct proof. The incidence columns corresponding to positive variables must be linearly independent: a nonzero dependence allows small opposite perturbations preserving degrees and positivity, contradicting extremality. In a connected component with v vertices there are at most v positive edges by independence, so it is a tree or unicyclic. An even cycle admits the alternating +1,-1 incidence dependence, hence cannot occur. This proves the claimed support form without an integrality or rationality assumption.

For each odd-cycle component let C be its unique cycle, with n_C odd vertices and n_C edges, counting a loop as one vertex and one edge. Put

    a_C=min_{e in C} y_e > 0.

Each vertex of C appears twice in the list of cycle-edge endpoints. Consequently,

    sum_{e,f in C} S_ef = 4 sum_{i,j in V(C)} q_ij = 8 F_{V(C)}.

By (2) for the odd vertex count,

    sum_{e,f in C} D_ef
      = 2M n_C^2 - 8F_{V(C)}
      >= 2M.                                               (5)

All D_ef are nonnegative; all y_e y_f for edges of C are at least a_C^2. The terms of (4) belonging to the different odd cycles are disjoint. Thus

    M r^2/4-F(x) >= M sum_C a_C^2.                         (6)

This is the extra deficit missing from the ordinary fractional relaxation; odd cycles cannot be treated as freely splittable labels.

## 5. Rounding the prescribed weights without splitting a label

Write delta=min_{signs sigma_i in {-1,+1}} |sum_i sigma_i x_i|. Then C(x)=(r^2-delta^2)/4. Color each tree component of the positive support bipartitely with signs; it contributes zero signed weight because each supported edge has opposite endpoint signs and degrees equal x.

In each odd unicyclic component delete an edge e_C attaining the minimum a_C. The remaining graph is a tree; color it bipartitely. The deleted edge's two endpoints have the same sign because the remaining cycle path has even length, with the same assertion immediate for a loop. All other supported edges have opposite endpoint signs. Hence the signed weight of this component is exactly +2a_C or -2a_C, according to which coloring is chosen.

Independently flip the signs of each component with probability one half. The squared signed sum has expectation 4 sum_C a_C^2, because the tree contributions vanish and the odd-component signs are independent with mean zero. In particular one deterministic choice of these signs has square at most that expectation. Therefore

    delta^2 <= 4 sum_C a_C^2.                              (7)

Combine (6) and (7), using M>=0, to obtain

    F(x) <= M(r^2/4-sum_C a_C^2)
         <= M(r^2-delta^2)/4
         = M C(x).

This proves (1) for all finite support sizes. The proof also gives the stronger explicit deficit (6) for every extreme optimal degree-constrained matching. Its rounding argument is entirely existential and does not require solving the subset-sum problem.

## 6. Graph packing consequence

For a finite connected graph G, integer L>=1, and maximum L-separated packing size rho, let M=rho-1 and q_ij=floor(d_G(t_i,t_j)/L) for any terminal list (repetitions permitted). Sections 2-3 of [the all-terminal packing theorem](exact-general-packing-agent39.md) prove exactly the three hypotheses of Section 1. Therefore the prescribed-multiplicity coefficient is valid for arbitrary nonnegative real weights and arbitrary floor-distance residues, without a support cutoff.

For L>=2 and distinct supported vertices the coefficient is sharp for every prescribed positive integer multiplicity vector (also every real vertex-weight vector), by the two-end diameter-(L-1) block chain of the earlier theorem, putting a maximizing partition's groups at the opposite ends. If M=0 one diameter-(L-1) block suffices. For L=1 the upper bound remains valid, but no general sharpness with prescribed distinct support is claimed.

## 7. All-support prescribed-component separator consequence

Use the notation and hypotheses of [the all-terminal separator theorem](exact-general-separators-agent38.md). The induced terminal components have positive integer sizes x_i, their positive integer component-cost metric is c_ij, s is the original disjoint separator count, and tau_ijk is the indicator that the triangle of three distinct components is strict. The terminal reduction gives

    S(T)<=A_r+W-Q,
    A_r=(r^3-r)/6,
    W=sum_{i<j} x_i x_j c_ij,
    Q=sum_{strict triples} x_i x_j x_k.

Set z_ii=0 and, for i!=j,

    z_ij=c_ij-(1/3) sum_{k distinct from i,j} tau_ijk.

This signed array has z_ij<=s, and z_ij+z_ik+z_jk<=2s by the pair and triple component-cost inequalities c_ij<=s and c_ij+c_ik+c_jk-tau_ijk<=2s. Crucially, [Agent 38's corrected four-cycle lemma](weighted-six-agent38.md#51-a-four-cycle-bound-for-the-strict-triple-corrected-array) proves the four-label condition for this z on *arbitrary* support, not only six labels: a rooted three-edge half-depth separator count yields a four-cycle with perimeter at most 2s plus an odd-perimeter correction, which is dominated by the strict-triple subtraction. That proof does not require nonnegative z.

The abstract theorem with M=s now applies directly, even when some z_ij are negative. Moreover

    sum_{i<j} x_i x_j z_ij
       = W-(1/3) sum_{strict triples} (x_i x_j+x_i x_k+x_j x_k)
       >= W-Q,

because each x_i is an integer at least one, so each pair product in a strict triple is at most its triple product. It follows that

    S(T)<= (r^3-r)/6 + s C(x)                               (8)

for arbitrary numbers of induced terminal components. As before, the coefficient C(x) is asymptotically best possible as s grows for every prescribed size vector, by ordering the components along a path with all but the necessary unit gaps placed at a maximizing bipartition. This is a sharp leading-coefficient theorem, not an exact finite-s constant for every profile.

In particular the earlier negative-edge compression for six components is unnecessary: the abstract theorem explicitly admits signed entries. The packing and separator refinements thus both extend to full arbitrary support.

## 8. Status and remaining work

The proof is analytic and uses only the already-established local pair, triangle and minimum-four-cycle inequalities. It completely resolves the repository's stated arbitrary-support prescribed-multiplicity packing conjecture and separator analogue, conditional on their source local lemmas. Independent checking of this new fractional-matching argument and scoped novelty assessment are requested. These refinements were posed internally as extensions to Hak–Kozerenko Question 3; no additional externally posed original-problem count is asserted. Equality classification for prescribed multiplicities and exact finite-s separator maxima beyond the earlier special profiles remain distinct questions.
