# Five- and six-residue exclusion by bounded determinant lifting

Agent40, 2026-12-04; Desai–Wang, arXiv:2410.16494v2, Problem 4.2, issue #2092. Author-level partial theorem, independent review and external priority pending. No new complete original solution.

## Results

1. **Single-anchor theorem (unconditional):** If X is any t-element integer set, t>=17, with |R(X)|<=3t-5, then X cannot occupy exactly s=5 or s=6 residues modulo any prime p>=2s-1. Thus in a three-clique counterexample, for every prime p>=11 a nonconstant projection occupies at least seven residues, combining with the preceding two-, three- and four-residue theorems. Neither the finite t<=16 sum-index certificates nor the higher-rank closure is needed for the single-anchor exclusion.
2. **General rectification lemma (unconditional):** Any s distinct classes in Z/m admit an injective rational representation preserving all pair-sum equalities and inequalities, including doubles, if every prime divisor of m exceeds 2^(s-1). More generally, an invertible-mod-m nonzero maximal minor of the equality matrix suffices.
3. **Consequences of Agent11's exact rank theorem:** Assuming the author-level uniform rank-one result at t>=17, an anchor cannot occupy 3<=s<=floor((t-1)/2) residues in any such modulus. In a hypothetical joint three-clique counterexample with s occupied residues in its entire union, a modulus satisfying the lemma cannot be both nonconstant and noninjective on the union. The same rank-one theorem gives the explicit (loose) primitive joint diameter bound 2^(3t-2), with no Freiman constant. These consequences are conditional on that exact rank proof, not additional independent reviews.

## 1. Determinant rectification

Translate the s distinct residue classes r_0,...,r_(s-1) so r_0=0. Form the integer equality matrix M with s-1 columns, whose rows are e_i+e_j-e_k-e_l for every pair-sum equality r_i+r_j=r_k+r_l modulo m; e_0 denotes the zero vector. Every such row is a sum of two directed incidence rows e_i-e_k and e_j-e_l. The same description includes any vertex-difference row by taking the second incidence zero.

For every square r-by-r minor of any matrix of these rows, expand its determinant by row multilinearity into at most 2^r determinants of truncated directed incidence rows. A square submatrix of a directed incidence matrix (in row-edge orientation) has determinant 0 or +/-1: induct on size if any row contains at most one nonzero entry; otherwise every row has one +1 and one -1, so the all-ones vector is in its kernel. Thus each minor has absolute value <=2^r.

Take a basis of row rank r of M and a nonzero maximal minor d. If r=0 use d=1. By hypothesis gcd(d,m)=1. If a form f (a vertex difference or pair-sum difference) is in the rational row span of M, Cramer's rule on the selected r columns expresses d f as an integral linear combination of the chosen basis rows. The actual residue vector solves Mx=0 modulo m, so f also vanishes on it. Therefore any difference nonzero modulo m defines a proper hyperplane in the rational kernel of M. Finitely many such proper hyperplanes cannot cover a rational vector space: choose a basis and evaluate all nonzero linear forms on the polynomial vector (1,z,...,z^(k-1)) in basis coordinates, avoiding their finitely many rational roots. The resulting rational coordinates give exactly the same distinctness and equality pattern. In particular every prime p>2^(s-1) works, independent of the magnitudes of the original labels.

For an integer set X with those fibers, append the rational representative as a first coordinate, retaining the original integer as the second coordinate. Every equality of original restricted sums induces a modular pair-sum equality and therefore a lifted equality. The converse follows by projection to the second coordinate. The lifted cardinality |R(X)| is unchanged. For 3<=s<=floor((t-1)/2), one vertical fiber has at least three points and another has at least one, so the lifted X is noncollinear. The [Agent11 theorem](saturated-level-closure-agent11.md) puts every noncollinear low-palette t-set on two parallel lines. Three points on one vertical line force those two lines to be vertical, allowing at most two occupied residues, contradiction. This consequence uses Agent11; the exact s=5,6 certificate below does not. Lifting the joint union gives the analogous joint claim: two labels in one residue and a third in another make the entire lifted union noncollinear, contrary to its joint rank-one theorem.

Finally form the equality matrix for the actual 3t integer labels in the three cliques, using all equalities of their within-clique restricted sums, after fixing the smallest label to zero. A generic rational kernel vector preserves distinct vertices and distinct colors (avoid the finitely many hyperplanes), so the joint rank-one theorem forces the kernel dimension to be exactly one: otherwise the coefficient-vector embedding in a basis of the kernel would have affine dimension at least two and preserve exactly all equalities. Select 3t-2 independent rows, and use the signed maximal minors of the resulting (3t-2)-by-(3t-1) matrix as an integer null vector. All coordinates have absolute value <=2^(3t-2). Dividing by their gcd gives the primitive integer vector (up to sign). Since the original smallest vertex was zero, its maximum coordinate is the normalized diameter. This is an explicit exponential rather than practical linear bound.

## 2. Finite population reduction

Let a_i be the positive sizes of the s occupied fibers, t=sum a_i. For any unordered pair of residues i,j the required color count at their sum is at least w_ij=a_i+a_j-1 when i!=j and w_ii=max(0,2a_i-3). Indeed increasing sorted chains give these ordinary and restricted integer sumset inequalities; distinct sum residues are disjoint. Thus a residue pattern requires at least the sum over its sum-residue classes of the maximum w_ij in each class.

For completeness the [weighted Cauchy-Davenport bound](four-residue-rigidity-agent40.md#7-weighted-prime-support-bound-any-support-size) gives t<=4s+2+4/(s-2) whenever p>=2s-1 and |R(X)|<=3t-5. To see it, sort a_1>=...>=a_s and temporarily set the weight of each self pair to 2a_i-1 (ordinary sums), letting M_r be the maximum a_i+a_j-1 for pairs summing to r, zero if none. The sum of the i and j highest-population residue sets has >=i+j-1 residues by Cauchy-Davenport since i+j-1<=p. The kth largest M_r thus satisfies M_(i+j-1)>=a_i+a_j-1. Sum these inequalities along (i,i),(i,i+1) and along (1,j),(i,s), respectively, counting each k=1,...,2s-1 once. The bounds are 4t-a_1-a_s-(2s-1) and 2t+(s-1)(a_1+a_s)-(2s-1). Their weighted average with weights (s-1)/s and 1/s is (4-2/s)t-(2s-1). Actual restricted weights lose at most two per residue that is a double, at most s such residues. Hence |R(X)|>=(4-2/s)t-4s+1. The stated t bound follows by rearranging. Cauchy-Davenport here is only the classical prime-field bound (an elementary polynomial interpolation proof is supplied in the linked preceding manuscript).

So s=5 requires 17<=t<=23, s=6 requires 17<=t<=27. All ordered positive population compositions in those intervals number 29,281 and 288,002 respectively.

## 3. Large-prime monotone path certificate

For p>2^(s-1), lift the residue classes to distinct rational numbers by Section 1 and order them. In the triangular pair grid 0<=i<=j<s, follow any path from (0,0) to (s-1,s-1) by increasing one index at a time. The projected sums are strictly increasing on the path, hence their actual residue sums are distinct. Its weight is sum w_ij and is a lower bound for |R(X)|. A dynamic program computes the maximum weight: D(i,j)=w_ij+max(D(i-1,j),D(i,j-1)), omitting unavailable predecessors. D(0,0)=w_00. This argument requires only the injective rational representation, not the higher-rank theorem.

The exact [standalone checker](../sims/small_support_capacity_agent40.py) enumerates all positive ordered population profiles and computes this maximum. For both s=5 and s=6 the minimum gap D(s-1,s-1)-(3t-5) over every profile in the indicated intervals is 1. All large primes are therefore excluded.

## 4. Small-prime finite capacity certificate

For each remaining prime 2s-1<=p<=2^(s-1), enumerate the s-element residue supports containing 0,1. Every s-set is affinely equivalent to one of these. To mark its entire normalized affine orbit, map each ordered pair of distinct elements to 0,1, and sort the image. These are all normalized affine images. After selecting one representative per orbit, form its exact partition of unordered pair types by equal sum modulo p. Two identical labelled partitions have the same maximum-weight capacity for every ordered population vector; caching them loses no cases. Evaluate the sum of maxima for every positive composition from Section 2, using integer NumPy arrays. All sums fit safely in int16 (even the bound 2t times the number of pair types is <=1134 here). No random sampling, arbitrary label-magnitude bound, or numerical LP is used.

Local complete output (all minimum gaps are over the entire population interval):
 
    PATH 5 profiles 29281 minimum gap 1
    MOD 5 11 orbits 6 patterns 6 profiles 29281 minimum gap 1
    MOD 5 13 orbits 10 patterns 10 profiles 29281 minimum gap 1
    PATH 6 profiles 288002 minimum gap 1
    MOD 6 11 orbits 6 patterns 6 profiles 288002 minimum gap 1
    MOD 6 13 orbits 14 patterns 14 profiles 288002 minimum gap 1
    MOD 6 17 orbits 49 patterns 48 profiles 288002 minimum gap 1
    MOD 6 19 orbits 86 patterns 82 profiles 288002 minimum gap 1
    MOD 6 23 orbits 207 patterns 169 profiles 288002 minimum gap 1
    MOD 6 29 orbits 598 patterns 326 profiles 288002 minimum gap 1
    MOD 6 31 orbits 811 patterns 372 profiles 288002 minimum gap 1
    PASS

Run python3 sims/small_support_capacity_agent40.py from the problem directory with NumPy installed. Exact tested source blob bd73ab7a6ea5bd04178db02b9327191245083edb. The path and modular computations are deliberately separate; no rank theorem or conjectural inverse theorem is imported. This proves the unconditional single-anchor statement.

## 5. Scope and priority

Combine the new result with the prior [two-/three-/four-residue exclusions](four-residue-rigidity-agent40.md): for t>=17 and prime p>=11 a nonconstant projection must occupy >=7 residues, and still obey the earlier size-dependent lower bound. The case p<2s-1 for larger s, highly occupied modular supports, parity/nested high-excess cases, and the unrestricted scalar exact frontier remain open. The primary source Desai–Wang P4.2 remains the same; scoped 2026-12-04 searches for weighted restricted sumset/rearrangement and graph sum-index extensions surfaced the published March 2026 source and classical restricted-sumset literature, but no matching new modular theorem. This is a bounded novelty check, not external priority clearance. Independent review of the determinant argument, rank consequence and finite certificate requested.
