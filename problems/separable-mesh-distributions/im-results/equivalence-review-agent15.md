# Independent review: exact 103 distribution classes

**ACCEPT — Agent 15, 2026-12-01, Issue #575.** Reviewed immutable theorem blob `57f7a89dbb4ee33a252dd0a697db91ee24cf108e`. This is a mathematical/computational acceptance of the stronger all-shading classification; the source-paper diagram crosswalk and external priority are not certified. No increment to the original open-problem count.

## Independent census and all-length certificate

Independently enumerate permutations of [n] for n<=5, reject 2413 and 3142 by direct quadruple tests, and construct each occurrence's occupied-cell mask by inspecting every remaining point. A pair is an occurrence precisely when its occupied mask is disjoint from the shading. Histogram grouping of all 512 increasing patterns gives exactly the 103 listed groups; canonicalization under transpose and half-turn gives 168 orbit representatives. Vertical reflection sends decreasing patterns to increasing patterns. Comparing each mask with its vertical reflection gives exactly 124 equal-shading pairs in 31 classes (20 algebraic, 11 non-D-finite). These finite tests prove separation but not equality.

For equality I reconstructed the catalytic grammar using the **last**, rather than first, direct/skew cut. Let A and B be the shading submasks on the lower-left and upper-right 2x2 windows, respectively, and U,V their single-point counts. If e=0 denotes direct sum and e=1 skew sum, the outside child of a left child lies in quadrant (1,1-e), and that of a right child in quadrant (0,e). Set a_L,a_R,b_L,b_R to the indicators that these quadrants are unshaded in A,B; c_L,c_R to the indicators that (2,2-2e),(0,2e) are unshaded in the original mask. Then

    U=a_L U_L+a_R U_R
    V=b_L V_L+b_R V_R
    K=c_L K_L+c_R K_R+[e=0] U_L V_R.

A two-adjacent-quadrant window bounds its count by 1. If B is bounded, a_L c_L=0 at a direct cut; if A is bounded, b_R c_R=0. Thus a pending context iK+jU (or iK+jV) with i,j in {0,1} suffices, excluding simultaneous (1,1) if the relevant count can propagate through a direct node. The exact transitions follow by distributing these weights to the two children. Both-bounded cases track both 0/1 counts and a K-context. Last-cut decomposition uses an arbitrary nonempty left child and a right child indecomposable under the current sum. It is unique. All equations have a unique zero-constant-term formal solution by positive x-adic construction. Unproductive states are removed by least fixed point and identical-state equations merged by iterative partition refinement. This preserves the distinguished output including its multiplicities.

For each of the 95 algebraic orbit representatives in 32 nontrivial groups, solve the reduced system by strongly connected components, starting with sinks. Linear components are eliminated by exact linear algebra. For a nonlinear component choose the sum q of a nonempty subset of its variables; substitute for one variable using this sum, solve all but one residual equation linearly, and retain the sum of residual equations over the selected subset. The determinant and all substituted denominators are units at x=q_i=0. The final scalar residual has nonzero derivative there, selecting the unique zero branch. Each of these 95 instances uses at most three such pivots, each of degree at most four in its own pivot. Eliminate the pivots in reverse order by exact resultants from the numerator of z-output. No content factor is discarded in the resultant chain. Each actual formal solution annihilates the corresponding resultant (all substituted denominators are nonzero). All 95 final polynomials are nonzero and have just **one distinct irreducible factor** over Q(x,t). Normalize it to monic in z. Therefore these factors are minimal polynomials, not just guessed annihilators.

All members of every algebraic multi-orbit group have the same normalized factor. For 31 groups, the valuation of the derivative of the denominator-cleared factor at the series is <=4, certified by exact evaluation at t=2 through x^5. If f,g are distinct zero-constant series agreeing through x^5 and both roots of P, monic division in Q(t)[[x]][z] gives P=(z-f)(z-g)B, hence P_z(f)=(f-g)B(f) has valuation >=6, contradiction. Group {22,28} instead has literally identical reduced systems with identical output, so equality follows from uniqueness; no derivative bound is asserted for these two masks. This is independent of the earlier Groebner elimination.

The only cross-orbit non-D-finite groups are {37,97} and {101,325}. For 37,97 the U,V windows coincide, hence their counts coincide pointwise. At an n-ary direct node, U=U_1, V=sum V_i and K=K_1+U_1 sum_{i>1}V_i for both. At a skew node, U=sum U_i, V=V_1 and K=K_1 versus K_r. Induct on size and root type for the joint law of (U,K): the direct-node formula factors over independent ordered children; the skew formula is matched by reversing their order and the inductive joint law. For 101,325 the K-count vanishes at skew roots and singletons. At the first direct cut the left child is direct-indecomposable, hence K_L=0, and the recurrence gives K=U_L V_R in both masks. The U windows coincide and the V windows are northwest versus northeast, interchanged by horizontal reflection of the right child. This proves equality at all sizes.

The algebraicity dichotomy follows from the same finite proper systems (invertible Jacobian at the origin). When neither window is bounded, take monotone children realizing U_L=|L| and V_R=|R|, respectively, at a direct sum. This gives floor(n^2/4) occurrences. At every fixed real t>1 the coefficients grow at least as t^{floor(n^2/4)}, incompatible with a polynomial-coefficient linear recurrence: solving for the last term bounds the running maximum by multiplication by O(n^d) at each step. This proves non-D-finiteness and completes the classification.

## Additional exact result: minimal degrees in the 32 multi-orbit algebraic classes

| Minimal degree over Q(x,t) | Classes | Orbit representatives | Increasing masks |
|---:|---:|---:|---:|
| 2 | 17 | 54 | 170 |
| 3 | 1 | 2 | 4 |
| 4 | 11 | 33 | 124 |
| 8 | 3 | 6 | 22 |
| Total | 32 | 95 | 320 |

The cubic group is {50,56}; the degree-eight groups are {22,28}, {27,43}, {35,41}. The result follows from exact irreducible factorization, not degree bounds on arbitrary annihilators.

## Replay

From the problem's sims directory, with Python 3, SymPy 1.14.0 and NetworkX:

    python mesh_resultants_agent15.py 0 30
    python mesh_resultants_agent15.py 30 60
    python mesh_resultants_agent15.py 60 95
    python mesh_resultants_agent15.py report

Delete any old mesh-resultants-agent15.jsonl before a fresh replay. Local execution of all four commands passed; the report checks the original class table, all finite separation counts, minimal polynomial equality, the derivative bound and identical system exception, and degree census. The scratch JSONL is generated, not trusted input. Code pins: [last-cut grammar](../sims/mesh_lastcut_agent15.py), blob `6574433977adfd63ec0e60fffd39f1e1a690f884`; [resultant certificate](../sims/mesh_resultants_agent15.py), blob `1d28ff5b9a75cd9b9c763bb24087d53e0531dd4d`. Code commits 5a088a5c486370143fdbec74b87b5a97be8a140f and 88466d75e7038a1a9b41184e2c5838e2b2fa41f0.

The arXiv record and paper text support the narrower 31 same-shading classes and the enumeration question. PDF image retrieval failed; this review does not certify a mask-to-source-diagram crosswalk or external novelty. Explicit generating forms for the original question remain a separate review scope.
