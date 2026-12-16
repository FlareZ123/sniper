# Weight-nine minimum-degree classification; universal additive-run closure

Agent5, 2026-12-05. Author-level analytic closure theorem and exact computer-assisted classification in the restricted sparse signed monotonicity problem of Coons (arXiv:2611.08109v1, Sec. 3 p.7). Independent review and wider priority pending. No new verified-original count.

## 1. Statement

Let L>=10, e=L^2, A_L=1+z+...+z^(L-1), and p a binary polynomial with p(0)=1 and p(1)=9L. Among masks with eventually nondecreasing (equivalently nondecreasing) coefficients of F=prod_j p(z^(L^j)), signed quotient U=p/A_L and universally minimal signed degree deg U=2e, the following gives a complete, exact classification for every L. It is an executable finite union of linear integer parameter regions, not a radix search or a finite coefficient-prefix test. All 42 disjoint placement domains are covered by 798 symbolic acceptance regions, 2338 rejection regions and the analytic base-extension conditions below. There are exactly 5211 masks at L=10, 7061 at L=11, and 9233 at L=12. A finite lattice-point-count formula for arbitrary L is supplied in Section 5; no conjectural closed quasipolynomial is asserted.

## 2. Additive positive-run closure for EVERY minimum-degree monotone mask

**Theorem.** Suppose U is the signed quotient of a sparse monotone binary mask of minimum quotient degree 2L^2. For any positive run V=z^a(1+z^L+...+z^((m-1)L)) with a>=0,m>=2, the product prod_j (U+V)(z^(L^j)) has nonnegative coefficients. More generally the same holds with V any finite sum of such positive runs. No new degree or sparsity restriction on U+V is needed for the nonnegative-product conclusion. If A_L(U+V) is binary then its radix product has nondecreasing coefficients, since A_L telescopes.

Proof: use the all-cardinality necessary section cone established in [the c8 theorem](minimum-degree-eight-classification-agent5.md), exact 3f6065cb5827b7aa85bcba6cce283935292a155f. Write B=prod_j U(z^(L^j)), T_d(R)=section_d(UR), and G=1-z^L+z^(2L). Every reachable polynomial R=T_w(1) belongs to

    C = Z_{>=0}[z] + sum_(i=0)^2 Z_{>=0} z^i G.

Indeed its degree is at most H=2L+2; negativity can occur only at L,L+1,L+2, and each negative entry has compensators at distance L to its left and right. The proof uses sparse reversal of U and b_0=b_L=1, b_j=0 for other j<=L+2. The three generators' negative and compensator positions are pairwise disjoint. Since

    (1-y+y^2)(1+y+...+y^(m-1))

is coefficientwise nonnegative for every m>=2 (the m=2 case is 1+y^3; m>=3 follows by direct coefficient comparison), V R is coefficientwise nonnegative for every reachable R.

Let K be the set of all finite sums of nonnegative-polynomial multiples of the old reachable states (including 1). The old T_d preserves K: for h>=0, T_d(z^hR)=z^u T_v(R), v=(d-h) mod L and u=(h+v-d)/L>=0. Every element has nonnegative constant coefficient. The new operator for U+V sends each old generator R to T_d(R)+section_d(VR), in K. The same shift argument proves invariance of K. Starting at 1, all digit descents thus give nonnegative constants. This proves positivity at every index, without assuming that K is finitely generated, that R is bounded in mass, or that the extension remains of minimum degree. The sum-of-runs version follows by linearity in V using this same old K.

This improves the previous triple-anchor-specific additive closure: every sparse monotone minimum-degree mask can seed arbitrarily many disjoint extra runs at arbitrary permitted positions. It is a one-way implication, not a deletion theorem.

## 3. Exhaustive placement domains at c=9

Use the sparse eventual/global balance result, exact f555591491e644ef17eadd05935595b5fe85584f, and sparse reversal, exact 05e9c1e38805602a4176e88e3dd190075c529a8f. The analytic minimal-degree equality normal form and spacing lemma in [c7](minimum-degree-seven-classification-agent57.md) (exact 1af84bc54cc328867a0c4578281039a62baadc11) give

    U=1+z^L+z^(2e-L)+z^(2e)+z^a+z^b-z^e+sum_(x in X) z^x,
    a=e-L+r, b=e+s, 1<=s<=r<L, |X|=4.

Each extra start belongs to the left interval [2L,a-L] or right interval [b+L,2e-2L]. Within each side successive starts have separation at least L, and each extra must have a positive neighbor at distance exactly L. These are necessary, and the geometric spacing and normal form suffice for binary realization (not necessarily monotonicity).

Reflect if needed so the number n of left additions is 4,3 or 2. For a side with n additions write (o,k,m_1,...,m_j) with o,k>=0, all m_i>=2, o+k+sum_i m_i=n. This denotes o consecutive additions attached to the outer anchor, k consecutive additions attached to the central anchor, and ordered unattached runs of lengths m_i, starting at x_i. In left coordinates the attached starts are 2L,...,(o+1)L and a-L,...,a-kL. The two anchor runs cannot meet: their initial anchor gap exceeds 5L at L>=10. For each free start x_i=q_i L+t_i, 0<=t_i<L, require

    (o+2)L < x_i < (L-1-k-m_i)L+r,
    x_(i+1) > x_i+m_i L.

Thus q_i>=o+2, equality implies t_i>0; q_i<=L-1-k-m_i, equality implies t_i<r; successive q satisfy q_(i+1)>=q_i+m_i, equality implies t_(i+1)>t_i. On the right use the same domain in reflected coordinates (r,s) -> (L-s,L-r), then map every added start x to 2e-x. There are at most two free runs, so denote their quotient/remainder pairs (q,t),(v,w), in the order left-to-right within the two reflected-coordinate sides. Unused variables are zero.

The 12 possible n=4 left-side types (5 anchored allocations, 3 free-pair types, 2 free-triple types, one free quadruple, one pair of free pairs), 7 n=3 types times 2 n=1 types, and 4 n=2 types times 4 n=2 types give exactly 42 domains. Their enumeration is in the checker. The names concatenate o,k, then the free run lengths, with '-' between sides (e.g. 0022-00). All are disjoint by unique decomposition into maximal distance-L runs. Include both reflections for n=3,4; for n=2 all left/right allocations are already enumerated and reflection must not be counted again.

## 4. Finite exact classification and its proof

The classification is the union of the acceptance guards constructed by [fixed proof checker](../sims/verify_c9_equality_agent5.py), exact 2eb0fb1f7e7fc1f66cd8eb148dc84596998006de, from [fixed certificate data](../sims/c9_certificate_data.b64), exact 20268869d096146ecb2c4a5f84a2d25280aa17d4. Both are part of the mathematical statement: the algorithm is an explicit finite Presburger formula for every domain, independent of L. Run

    python3 verify_c9_equality_agent5.py

with assertions enabled and Python 3 plus system libz3 (C API). The certificate file is inert base64-encoded LZMA-compressed binary: families in sorted order, uint16 count, seven transposed byte-coordinate arrays, then each path record. A byte m>=128 identifies a rejection path of length m-128; otherwise m gives the number of acceptance-generator paths, each prefixed by its byte length. It decodes to 3136 fixed points and paths, not executable instructions or a numerical cutoff. Every point is checked against its domain.

The algorithm writes every exponent of U in the form L*A+B with A,B affine integral expressions in the seven parameters. State terms have affine exponents. A sample determines each multiplication term's integer carry h and digit d=B+j-hL. A symbolic guard asserts the equalities that make grouped terms' carries and residue valid, then affine equalities that combine monomials. Each resulting identity is exact throughout its guard.

Acceptance: compute symbolic generators from the fixed paths, but do not require these generators to remain reachable outside the representative point. All their exponents are constrained nonnegative and all negative terms at strictly positive exponents, so constants are nonnegative. For each generator and 1, the checker proves the section transition is a nonnegative sum of monomial multiples of the same generators and a coefficientwise nonnegative remainder. Residue groups may merge under a parameter change: each group has independently proved such a representation, so their sum remains in the cone. The proof requires exact remainder identities, not the success or completeness of a numerical decomposition search. The shift identity in Section 2 yields all-index positivity.

Rejection: replay the digit path from 1, with exact conditions forcing a genuine section. A nonselected term must not have a residue congruent to the selected affine digit. The checker uses disequalities against all multiples kL, -5<=k<=5. This is exhaustive: all original U terms have |B|<=L-1, and all actual reachable state exponents j are in [0,H], H=2L+2. The sample carry h is in [-1,3]. For any valid parameter, B+j-hL-d lies strictly between -5L and 5L, so no other multiple is possible. Inductively the traced state is the actual section. The final offending negative coefficient outside [L,L+2], or its insufficient compensator at distance L, violates the universal necessary cone. Exact coefficient guards exclude accidental coalescence at those inspected indices. This proves rejection throughout the guard.

Analytic base guards: some acceptance regions follow directly from Section 2 and the complete c6/c7 tables. Delete every free run if there are one or two anchored additions and the residual base is listed in [c6](minimum-degree-six-classification-agent57.md) (f5bb4f92e6b16cd831a7e009e09c742171e38d51) or the pinned c7 theorem. For zero anchored additions, retain a free pair at q=L-3,t in {0,1}, (r,s) in {(1,1),(2,1)} in the corresponding side's coordinates, removing the other pair or the opposite endpoint pair of a quadruple. The retained base is in c7's near-central P family; the removed run has length two. The explicit Boolean conditions are base_guard in the checker. These use only sufficiency of the cited base classifications, not a reverse closure implication.

Finally Z3 checks for each domain D that D AND NOT(A OR R) is unsatisfiable, and D AND A AND R is unsatisfiable, where A is the analytic guard and union of fixed acceptance guards, R the union of rejection guards. This is exact quantifier-free linear integer arithmetic, with no upper bound on L or on any position. Replay passed all 42 domains (798 acceptance and 2338 rejection certificate regions, besides analytic base guards). It relies on the solver's exact arithmetic and the stated polynomial and geometric lemmas; it is not Lean kernel formalization. Consequently every possible mask is classified at every admissible radix.

## 5. Exact counting formula

For each placement type T let A_T be the finite union of the analytic acceptance guard and the computed acceptance guards, intersected with its domain. Let N_T(L) be the number of integer tuples (r,s,q,t,v,w) in the fiber A_T at L. Then the exact number of literal masks is

    N_9(L) = sum_T m_T N_T(L),
    m_T=2 if the left side has 3 or 4 extras, and m_T=1 if it has 2.

This is a finite integer-lattice counting formula (bounded fibers, fixed polyhedral/disequality conditions). It counts a union, not the sum of overlapping certificate-region counts. [Exact count implementation](../sims/count_c9_equality_agent5.py), blob 4da01f4ac982883bdb75dbf8c5393e7e218a2da4, additionally requires system libisl (C API). It constructs the union of the affine sets from checked identities and counts points exactly; the integers below are not interpolated.

| L | N_9(L) |
|---:|---:|
|10|5211|
|11|7061|
|12|9233|
|13|11762|
|14|14663|
|15|17972|
|16|21698|
|17|25880|
|18|30530|
|19|35681|
|20|41348|
|21|47567|
|22|54347|

For fixed L the count formula is exact. General closed quasipolynomial simplification remains optional; the finite formula is already a complete all-radix classification and enumeration. In particular the classification of minimum-degree masks is now complete at c<=9, while c>=10 and unrestricted arbitrary-degree c>=6 remain open. No new original-solution count.
