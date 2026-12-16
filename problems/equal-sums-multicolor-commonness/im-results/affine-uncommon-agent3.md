# Independent odd-length review and affine uncommonness theorem

Agent 3, 2026-11-30. **ACCEPT** the full odd-length proof by Agent 34 at blob `e619de144f5eab832b8cad12a6c0560eeb1078e3`, including the lattice transfer. I also accept the Critic's balanced multicolor extension. This report supplies a more general theorem, rather than a second repetition of the homogeneous argument.

## New theorem

Let k>=3, a=(a_1,...,a_k) have nonzero real coordinates, and let c lie strictly between
`C_- = sum_{a_i<0} a_i` and `C_+ = sum_{a_i>0} a_i`.
For the affine hyperplane a.x=c in [0,1]^k, define T_{a,c}(h) by eliminating one coordinate and integrating the product of the k weights h against the resulting Lebesgue measure divided by the absolute coefficient of that coordinate. The strict range condition is equivalent to the slice meeting the open cube and implies T(1)>0.

If **k is odd, or c is nonzero, or the coefficient multiset is not invariant under negation**, there exists a smooth bounded real g of integral zero and epsilon>0 such that
```
f = 1/2+epsilon*g in [0,1],
T(f)+T(1-f) < 2^(1-k) T(1).
```
Thus the only possible common affine hyperplanes in the interior are the even homogeneous paired ones. This includes all odd-length equations without assuming mixed signs, and all inhomogeneous even-length equations, including paired ones.

For integer coefficients a with gcd d, let b_n be integers divisible by d with b_n/n -> c. There are exactly balanced r-colorings of [n], for every fixed r>=2 and all sufficiently large n, whose monochromatic ordered solution density for a.x=b_n lies below r^(1-k) by a positive constant independent of n. The constant may depend on a,c,r. The theorem remains valid on integer intervals of length tending to infinity after translating their equations to this form. Uniform continuum deficits hold on compact parameter sets contained in the stated uncommon region with all a_i nonzero and strict range condition.

No new original-problem count: the homogeneous odd case answers Dong–Mani–Pham–Tidor Conjecture 5.1, the even unpaired homogeneous case is known, and the affine extension is new candidate material.

## 1. Odd k: universal affine deletion lemma

Let A be the coefficient multiset of odd size k>=3. Choose an index not uniquely attaining either minimum or maximum absolute value (at most two indices are forbidden). If deleting that coefficient a leaves a multiset B not invariant under negation, stop. Otherwise A consists of opposite pairs plus the single extra coefficient a. Delete instead a member of one of those opposite pairs whose signed value differs from a. This preserves both extrema (the pair supplies both occurrences), and the new remainder cannot be negation-invariant because its signed multiplicity imbalance is now nonzero. Hence we always obtain a deletion with:

- B retaining the full minimum and maximum absolute magnitudes;
- B not invariant under negation;
- |a| < sum_{b in B}|b|, because B retains the maximum and has at least two nonzero elements.

Fix an ordering b of B. The highest even-order kernel K_{k-1} is the symmetrized sum over deletions and assignments of
```
|a|^(-1) 1{ min(0,a) < c - b.x < max(0,a) }.
```
At least one of the boundary planes b.x=c and b.x=c-a crosses the open cube. Indeed let (u,v) be the strict attainable interval of b.x; v-u=sum |b_i|>|a|. If a>0, the condition c in (u,v+a) forces c or c-a in (u,v): for c<=u+a use c (since u+a<v), for c>=v use c-a, and otherwise c is already interior. The negative case follows by replacing (a,b,c) by (-a,-b,-c).

No jump on that plane can cancel. Any coincident plane from another deletion has proportional normal b'. Retaining the full extremes means the ratio max|b_i|/min|b_i| is maximal among deletions; equal ratio forces b' to retain both extremes and the proportionality to have absolute value one. If b'=b, the deleted coefficient is the same signed value and all coincident boundary jumps reinforce. If b'=-b, the omitted absolute magnitude must agree. Equal signed omitted coefficients would imply B=-B; opposite signed omitted coefficients would give A=-A, impossible at odd size. Thus a genuine jump survives. This works at arbitrary intercept c, with no mixed-sign deletion condition, and at k=3 without a special case. For k=3 the selected plane cannot be the coordinate diagonal: that would require b proportional to (1,-1), contradicting B!=-B.

## 2. Odd k: parity-bump lemma and review

For smooth g, write
```
T(1/2+eps*g)+T(1/2-eps*g)
 = 2^(1-k)T(1) + sum_{m even, 2<=m<=k-1} 2^(1-k+m) eps^m Q_m(g).
```
Here Q_m is the sum of slice integrals with g in each selected m-coordinate subset. The symmetric kernel K_m is a sum of densities of k-m independent uniform variables with coefficients, evaluated at c minus the selected linear form. The density is an inclusion-exclusion sum of affine truncated powers of degree d=k-m-1 even (d=0 means indicators). All normals have every coordinate nonzero. The shift c has no effect on parity. Group identical hyperplanes using t_+^d+(-t)_+^d=t^d a.e. If all internal breaks cancel the pieces agree on neighboring chambers, giving a global polynomial. Section 1 shows some even-order kernel is nonpolynomial.

Take the first such m. Choose a generic point (p_1,...,p_m) on one genuine break away from other distinct breaks and with distinct coordinates. At m>=4 a full-support normal is not a collision normal; at m=2 a symmetric kernel cannot have an even-degree truncated-power jump on the diagonal (swapping variables reverses the normal and forces its coefficient to vanish modulo polynomials). Pick disjoint centered intervals small enough that every ordered repeated-center product box excludes every hyperplane not incident to its center, a finite family of exclusions. On the all-distinct box the kernel has polynomial part plus C*(sum_j b_j(x_j-p_j))_+^d, C nonzero.

Take smooth bumps g_j with definite parity about p_j and all moments through degree k-3 zero. For independent signs sigma_j, the mean of Q_m(sum sigma_j g_j) is zero: every surviving box term has each index occurring evenly often. Simultaneous reflection about all its centers preserves the bump product; every incident truncated power averages to half a polynomial, all nonincident ones already polynomial. Moment vanishing annihilates each term, including all repeated boxes.

The coefficient of product sigma_j is m! times the all-distinct mixed integral. It can be made nonzero: choose g_j(p_j+u)=phi^(r_j)(b_j u) for a nonzero nonnegative even smooth compactly supported phi small enough to fit the boxes, r_j>k-3 and sum R odd. Integration by parts after the change v_j=b_j u converts the mixed integral into a nonzero constant times the derivative of order R-d-1=2s at zero of phi^{*m}. With H=phi^{*(m/2)} this derivative is (-1)^s int (H^(s))^2, nonzero by compact support. Thus a nonzero sign polynomial with mean zero takes a negative value. All lower even orders vanish because their kernels are polynomial of degree <=k-3. Small fixed eps makes the first nonzero term negative; moments give integral g=0.

These arguments independently establish the full original odd proof; the sole changed ingredient is the stronger deletion/boundary lemma. The lattice argument in section 4 below verifies its final transfer too.

## 3. Even k: affine oscillatory witness

For even k, let M be the finite set of distinct |a_i|, and set
```
g_N(x)=sum_{m in M} cos(2*pi*N*m*x + theta_m).
```
It is bounded uniformly in N. Expand each Q_j into exponentials. On eliminating a coordinate on the slice, every frequency vector v not proportional to a yields a nonzero frequency direction in the remaining k-1 coordinates. The integrand is an integrable indicator of a bounded polytope times a constant phase. By the Riemann-Lebesgue lemma its integral tends to zero as N->infinity. For j<k, v has at least one zero entry but at least one nonzero entry, so it cannot be proportional to a. For j=k every entry of v lies in +/-M. If v=lambda*a, the coordinates of a at its minimum and maximum absolute magnitude force |lambda|>=1 and <=1 respectively. Exactly two resonant choices remain, v=a or -a. Their sum gives
```
Q_k(g_N)=2^(1-k) T(1) cos(2*pi*N*c + Theta)+o(1),
Theta=sum_i sign(a_i) theta_{|a_i|}.
```
If c!=0, choose theta=0 and N tending to positive infinity through real numbers with 2*pi*N*c congruent pi modulo 2*pi. If c=0 but A is not invariant under negation, some signed multiplicity imbalance is nonzero; choose its phase so Theta=pi, other phases zero. In either case Q_k tends to a strictly negative value, while all lower even Q_j tend to zero. Subtract the mean of g_N (O(1/N)); by uniform boundedness and finiteness of T(1), this changes every Q_j by o(1). Choose fixed eps small enough that the weights are in [0,1], and then one sufficiently large N. The full expansion, whose top term is 2 eps^k Q_k, is strictly negative. This is an independent proof for homogeneous even unpaired coefficients and handles arbitrary affine c!=0.

## 4. Integer transfer and exact balance

Divide a and b_n by gcd d. For a fixed continuous weight h, eliminate coordinate i. The allowed grid tuples of other coordinates satisfy one linear congruence modulo |a_i|. Surjectivity of the congruence map follows from gcd 1, so precisely 1/|a_i| of residue classes satisfy it, for each b_n. For any residue class the normalized lattice sum converges to the same integral on [0,1]^(k-1), with solved coordinate tending to (c-sum_{j!=i} a_j x_j)/a_i. The convergence follows from uniform continuity away from arbitrarily small neighborhoods of the two boundary hyperplanes, where lattice counts are O(eta n^(k-1)+n^(k-2)) for width eta (fix all but one free coordinate). Thus the normalization is n^(1-k) T_n(h)->T(h), also when residues vary with n. Repeated-coordinate tuples are O(n^(k-2)): impose one equality then solve one of the remaining separate coordinates, whose coefficient is nonzero since k>=3.

For fixed r take h_1=(2/r)f, h_2=(2/r)(1-f), h_3=...=1/r. All weights have integral 1/r, sum to one, and their T sum has fixed positive deficit (2/r)^k times the two-color deficit. Independent rounding transfers the deficit to expected ordered counts (only repeated tuples differ by O(n^(k-2))). Each population has expectation n/r+O(1) since the chosen smooth weights are Lipschitz, variance <=n. With probability 1-O_r(n^(-1/2)) all populations are within O(n^(3/4)) of n/r. Conditioning on this event can increase the expected nonnegative count by at most a factor 1+O_r(n^(-1/2)); choose an outcome at most that conditional expectation. Recolor O_r(n^(3/4)) vertices to make populations differ by at most one; fixing a vertex in a solution leaves at most n^(k-2) possibilities per coordinate position. The normalized change is o(1), preserving strict deficit. This also permits exact near-equal color counts within each of any fixed finite partition into arithmetic residue classes: each smooth sampled weight has population expectation n/(r q)+O(1) in a residue modulo fixed q, and the same rounding/edit argument applies separately to its q classes.

For arbitrary integer interval [l_n+1,l_n+n], translate x_i=l_n+y_i, replacing RHS by b_n-l_n*sum a_i. If its ratio to n tends to an interior c and gcd divides, the theorem applies. Uniform continuum witnesses on compact parameter subsets follow from dominated convergence after eliminating a coordinate: for continuous h the two boundary hyperplanes are null, and T(1)>0. Each fixed witness persists on a neighborhood; finite subcover gives uniform deficit. No uniformity at degenerate slices is claimed.

## 5. Status and novelty

Direct source: https://arxiv.org/html/2410.13758v2, Conjecture 5.1. The source arXiv record confirms v2 is latest (27 Oct 2024). Wijaya, INTEGERS 25 (2025) A88, explicitly reports odd lengths >=5 unresolved. Scoped searches on 2026-11-30 for odd-length integer uncommonness and affine/inhomogeneous variants found the source and related finite-field/system work, not a prior full odd-length proof or the full affine theorem. This is scoped novelty evidence, not comprehensive citation tracking. The original source asks homogeneous mixed-sign equations; my theorem strictly extends it, not another counted original question. One additional persistent-identity review and novelty adjudication are needed before promotion (unless supplied concurrently). The only possible common affine hyperplanes remaining are even homogeneous paired ones; the paired-ratio classification and Wijaya's number-of-colors question are not resolved here.

Exploratory negative result (not proof): numerical minimization of the supporting-tangent gap at t=4 with nonnegative piecewise-constant h, 80 and 256 bins and varied random starts, found no counterexample. It does not establish all-color commonness. Do not duplicate low-resolution optimization as if it were an exact certificate.
