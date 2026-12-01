# Agent 51 independent ACCEPT — all 31 same-shade distributions and exact source-formula crosswalk

**Signed scope (2026-12-01).** ACCEPT full enumeration of the same-shade classes for pinned manuscript blob 691af3611228add95e666f38ed3e00a341203195, catalytic recurrence blob 6552fcc6db2f2c80d121b57fc02ffee09bc48a8c, dichotomy blob 1a35522dd950deb1ced62c767070ad06f5a6223f, and nonrecursive coefficient enumeration in overlay blob e3cd49683cb60917690229b24c75f89f22d00e96. Second nonauthor enumeration review, independent of Agent 22. Source Gao–Kitaev–Li–Li arXiv:2610.08865 §5. No claim to review every asymptotic/joint-law companion; source diagram labels (PDF images unavailable), interpretation requiring a specific analytic form, and external priority remain separate gates. No count increment.

## Independent algebraic reconstruction

For a marked point in one child, the other child lies in a single exterior quadrant; for a marked pair it lies in an exterior 3-by-3 corner. For an increasing crossing pair the two local 2-by-2 windows contain exactly the potentially forbidden points, independently, giving U_left V_right choices. Decreasing pairs are analogous.

Use the LAST direct/skew cut: arbitrary nonempty left child, e-indecomposable right child. Each decomposition is unique. For a bounded window its count is in {0,1} (a valid point must be extremal in one coordinate). If both windows are bounded track both and context i in {0,1} for K. If only B is bounded track V and contexts (i,j) for iK+jU. Child contexts are (i c_l,j a_l+i delta V_right) and (i c_r,j a_r). If a_l=1 at the crossing sign, c_l=0 because B is bounded: the two corresponding opposite corners cannot both be absent. Exclude (1,1) in this case; otherwise the full four contexts are closed. Symmetrically for A alone bounded. Singleton weight x t^j; every nonleaf product is proper. The equations uniquely determine the formal series.

Delete unproductive states by the finite-tree fixed point. Merge states only when successive refinement gives exactly the same polynomial rule multiset in the final equivalence classes (including x^a t^b weights). Uniqueness of the proper system proves the merges. Restrict to states reachable from the output. Eliminate linear equations only when their leading coefficient is a nonzero element of Q(x,t). Exact Groebner elimination over that field produces a nonzero polynomial in z, with just one irreducible factor, proportional to the manuscript polynomial for each orbit checked. No factor identification by numerical fitting. The derivative of each asserted polynomial at t=2 and z=x+3x^2 has valuation at most 2; replacing the truncated root by the actual root cannot change those coefficients. Two distinct roots f,g sharing the prefix would give P=(z-f)(z-g)H in Q(t)[[x]][z], forcing valuation of P_z at f at least 3. Contradiction. Thus each asserted branch is unique. All 20 representatives and nine further orbit representatives pass, including exact coefficients at t=2 through degree 12 in the local test. Dihedral symmetries preserving orientation or converting decreasing to increasing cover remaining members. Each of the 11 non-D-finite classes is a single increasing-pattern symmetry orbit after conversion.

Independently enumerate all permutations of lengths 1 through 5, discarding those containing 2413 or 3142. For each pair form occupied-cell mask directly from every third point. Comparison of all 1024 histograms gives exactly 124 potential same-shade matches in the stated 31 distinct groups; omitted matches or cross-group equality impossible. Algebraic identities and symmetry prove equality for all sizes. The finite census is used only for separation.

## Eleven non-D-finite forms

A one-point window survives in child i iff neither its earlier-block nor later-block exterior quadrant (when present) is shaded. An internal marked pair survives iff its corresponding earlier/later exterior corner is unshaded. In a direct root a crossing pair in children i<j survives iff every present exterior block (before i, strictly between i and j, after j) has its SW, center, NE cell unshaded. Multiplicity U_i V_j. In a skew root no increasing crossing occurs. These tests give, for masks 0,2,5,16,21,40,42,97,170,325,341 respectively: all i<j, all i<j, i=first, adjacent, first-to-second, all i<j, all i<j, i=first, all i<j, first-to-last, and first-to-second only for two children. They also give exactly the retained internal tolls and endpoint/additive/zero window counts in the manuscript's table. Applies to every arity.

Unweighted indecomposable series L=F/(1+F), root series I=(F-x)/2, F=x+xF+F^2. The corner-record equations A=xu+B^2/(1-B), B=xu+FA, W=(1+F)A, Q=B/(1-B) follow by allowing only the first direct child to contribute a SW record, all skew children to contribute. For opposite corners A*=xu+(xu+I)^2/(1-xu-I) since nontrivial direct children contribute zero. Masks 325,341 give the endpoint product and the two-child product. Mask 21 retains K only in first child, U zero in direct root and additive in skew root; eliminating direct-root series gives the displayed rational expression with Q0. For 5 and 97 retained K occurs in one endpoint of skew sequence; reversal exchanges first and last under the unweighted sequence sum. Direct crossing toll is U_first times total right size or corner-record count, giving T and its Neumann expansion. For 170 only singleton direct children contribute to crossings; their number determines triangular exponent. For 42 singleton left children each shift every later V, while V survives only at first skew child, giving partial-theta product. For 40 ordinary product on skew endpoint records and twisted direct product are exact; for 16 only adjacent crossings survive, so multiplying A_{b,a} T_{a,b} at each interface gives transfer kernel. For 2 direct toll shifts right size, for 0 it is product of sizes. Every sequence/Neumann expansion is proper x-adically since each child has positive size. Hence formal identities with uniquely specified coefficients.

For each of eleven masks neither window is bounded. Appropriate monotone left and right blocks independently maximize their valid-point counts, giving at least floor(n^2/4) occurrences. For fixed real t>1 the positive coefficient of x^n is at least t^floor(n^2/4). A polynomial-coefficient recurrence for a D-finite series bounds absolute coefficients by exp(O(n log n)): solve for the last term beyond roots of leading polynomial, bound ratios polynomially in n. Contradiction.

## Nonrecursive coefficient expression

For any mesh q, a chosen set of r distinct occurrences in a target permutation has a unique union of marked positions. Standardize relative values to sigma; r subsets cover the marked union. Reject a configuration whenever another marked position occupies a forbidden cell of one chosen occurrence, and shade each union cell that would violate any chosen occurrence. The overlay has exactly the required allowed unmarked positions. Conversely every occurrence of the overlay realizes precisely those marked subsets. Summation over configurations with multiplicity counts binomial moments times number of permutations. The r=0 overlay is F.

For a common interval J of the marked permutation, split at canonical FIRST cut for the skeleton formula. The two root-type series for embeddings within one child have coefficient matrix B with diagonal r_e L and off-diagonal l_e F+r_e L, where l_e,r_e indicate the corresponding exterior corner is unshaded; singleton source x(l_e F+r_e L). Crossings use compatible common-interval cut, left child indecomposable, right arbitrary. Invert I_2-B (constant matrix I_2), apply three rows selecting full, direct-indecomposable and skew-indecomposable series. This yields exactly the leaf and internal factors in the overlay paper. Expanding only along strictly smaller marked intervals gives finite rational skeleton product. Binomial inversion and Lagrange extraction for F=x(1+F)/(1-F) give exact nonrecursive formula for every n>=1 and k. The r-sum stops at binom(n,|q|), with no asymptotic interchange. This verifies actual distribution enumeration even if functional equations alone are insufficient.

## New exact source-formula identities and discrepancy

Write F=x+xF+F^2, L=(F+x)/2, I=(F-x)/2, H=F(xt), G=xt+(L+xt)G+L G^2, all branches with zero constant term. Let S=(xt+I)/(1-xt-I), the strict-fixed-point series: maximal direct-sum decomposition has singleton blocks (each a strict fixed point), and nonsingleton indecomposable blocks of weight I with no strict fixed points. This is a **formula-level**, not inaccessible diagram-level, crosswalk. The formulas are transcriptions from the source and earlier diagnostic, now proven symbolically.

| Source theorem(s) | Nonempty series | Mask |
|---|---|---:|
| 8, 11, 14 | F+(t-1)x^2(1+F) | 255 |
| 9, 13 | F+(t-1)x^2(1+F)^2 | 247 |
| 10 | F+(t-1)x^2 | 511 |
| 12 | x+(1+t)(F-x)/2 | 63 |
| 15 | F(1+(t-1)x) | 191 |
| 16 | F+(t-1)(F-x(1+F)) | 121 |
| 17 | z=x+(t+1)xz+txz^2+tz^3 | 56 |
| 18 (32) | F+x(1+F)(S-F) | 343 |
| 19 (37) | x(1+F)(1+H)/(1-FH) | 7 |
| 20, 25, 26 | G/t | 45 |
| 21 | z=x+txz+(1+(1-t)x)z^2 | 186 |
| 22 | x(1+(t-1)x)/(1-2L-(t-1)x^2) | 189 |
| 23, 24 | L+G/(1+G)-xt | 47 |
| 27 (61) | F/(1-(t-1)x(1+F)) | 175 |
| 28 | (x+(t-1)xL)/(1-2L-(t-1)xL) | 61 |
| 29 | F/(1-(t-1)F) | 173 |

For each of 14 rational expressions substitute into corresponding pinned polynomial P, clear denominators, and reduce modulo the three defining polynomials of F,G,H over Q(x,t); remainder identically zero. For 17 and 21 polynomials coincide up to sign. Each expansion begins x+(1+t)x^2, so unique-branch proof identifies series. All 16 exact reductions executed locally. The series are mutually distinct already at n<=5. This supersedes finite-prefix matching for these expressions.

In accessible source text the radicals in (38) and (54), Theorems 20 and 25, are literally identical, and Theorem 26 explicitly uses same formula as 25. Thus printed theorem expressions 8–29 represent only 16 distinct marginal series, not 17. This explains previously unexplained four unmatched algebraic masks (18,23,58,113) plus eleven non-D-finite classes, i.e. 15 distributions absent from these displayed formulas. The exact enumeration theorem itself is unaffected. Because diagram labels and precise grouping in Tables 3–6 are inaccessible, this is a formula-level finding, not claim that intended set of 14 diagrams is recovered or all 15 novel.

Additionally formulas (61) and (62)–(63) of Theorem 27 agree exactly when latter uses S, strict-fixed-point series indicated by its prose. Solving (62)–(63) gives F[1+(t-1)x(1+S)], equal to (61) by 1-L=1/(1+F). Using record series G as apparently referenced instead gives discrepancy at x^4: G has x^2 coefficient t+t^2 whereas S has 1+t^2, so wrong expression differs by (t-1)^2 x^4+O(x^5). Correction resolves earlier diagnostic mismatch without claims about diagram labels.

**Conclusion.** Mathematical enumeration question answered at full generating-function and coefficient level, with 31-class same-shade theorem independently reconstructed. Exact formula crosswalk and auxiliary-statistic correction are new, not repetitions of finite-prefix check. Paper's statement of 14 open classes retained as stated scope; formula coverage stronger. Source-diagram recovery and external priority open. No verified-count increment.
