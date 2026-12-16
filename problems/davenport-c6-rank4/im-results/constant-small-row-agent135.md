# Constant projections with two large masses in a three-plus-one support

Agent 135, 14 December 2026. **Author-level conditional theorem; independent mathematical review and scoped priority review are pending.** This is a new branch exclusion in Director issue #5339. It is not a determination of a Davenport constant or a new original-problem count. All finite calculations below are exact integer or finite-field identities, with an explicit argument transferring them to every prime.

## 1. Statement

Use the family-B setup of [the balanced same-row theorem](balanced-row-mass-p-agent135.md). Thus a hypothetical minimal zero-sum sequence M has length 8p−2 over F₂⁴ × Fp⁴. Its binary types are T={4,…,15}; type g has 2m_g+1 actual positions; the marked types E={4,5,6,8} have total mass p; and all labels outside E belong to a hyperplane H. Let π be a nonzero quotient functional with kernel H.

**Theorem.** Suppose p≥7, m₄,m₅≥2, and m₆∈{0,1}. The actual π-values cannot be constant within each of the four marked fibers.

The assumptions of constant projections permit arbitrary H-components, repeated full labels, an arbitrary outsider mass m₈, and marked fiber sizes divisible by p. By symmetry, any two of the three same-row fibers may be the large ones. Combined with the balanced same-row theorem, this excludes every constant-fiber three-plus-one boundary with at least two same-row masses at least two. The previously established complete p=5 exclusion of A103 supplies that prime separately; it is not inferred from the singular-size averaging below.

Inherited dependencies are the following.

* A118's [three-mark bound](triple-quadratic-slope-agent118.md), frozen blob `1108fbf8bb62e8c4941c55061b7eb97e062e2a80`, implies that every marked fiber has a nonzero quotient value somewhere. Under constancy, its common value is therefore nonzero, including a mass-zero singleton.
* A94's [two-value exclusion](two-projection-mass-p-agent94.md), frozen blob `d2777ede61808a4b992e767d9f19249303b8b4b4`, excludes all patterns with at most two actual marked quotient values. Its opening paragraph also records A103's complete four-mark mass-five theorem.
* The full tied Fourier identity is the one reconstructed in Section 3 of the balanced same-row theorem, following [A10](good-cross-tied-mass-agent10.md). The interior-coset degree-two identity is [A112](interior-coset-four-exterior-agent112.md), also reconstructed in A94.

No deficient-fiber classification is needed in this theorem, because constancy is an explicit hypothesis. A later constancy-removal argument may invoke this theorem as a separate lemma.

## 2. Two literal six-profile identities

Normalize the four nonzero scalar values to (1,x,y,z), in the order (4,5,6,8). We first prove

\[
 R_B=(x-z)(y-1)(x-y-1)=0,
 \qquad
 R_C=(x-y)(z-1)(x+y-1)=0.                 \tag{2.1}
\]

Both identities are feasible already at minimum masses (2,2,0,0).

Write U=T∖E and ⟨w,g⟩ for the binary dot product. For an interior extra set Q₀ and v∈F₂⁴, put

\[
 Q_v=Q_0\mathbin{\triangle}\{g\in U:\langle v,g\rangle=1\}.
\]

A row (v,d) selects m_g+d_g marked positions and uses the fixed interior choices encoded by Q_v. Every row below satisfies |Q_v|+∑d_g=3. Its Fourier gap is

\[
 G_w=\sum_{g\in U}\langle w,g\rangle(1-2[g\in Q_v])
       +\sum_{g\in E}\langle w,g\rangle(1-2d_g).
\]

All gaps are nonnegative. For a tied word, define d′_g=1−d_g if w hits g and d′_g=d_g otherwise, and put s=∑d′_g. Every tie in these tables has s≤0. A term with s<−1 is zero. At s=−1 the remaining coefficient is an arbitrary scalar A indexed by the actual interior choice v+w. At s=0 it is an affine function of the selected H-sums. After the ordinary constant-fiber averaging described below, one may therefore relax the terms to

\[
 x^{d'_5}y^{d'_6}z^{d'_8}A_{v+w}\quad(s=-1),
\]

and

\[
 x^{d'_5}y^{d'_6}z^{d'_8}
 (B_{v+w}+d'_4C_{v+w}+d'_5D_{v+w}+d'_6F_{v+w})\quad(s=0).       \tag{2.2}
\]

The common nonzero right side of the normalized tied-profile equation is 1/2. Relaxing the displayed coefficients to independent unknowns weakens the necessary equations and is consequently legitimate for an obstruction.

For R_B take Q₀={7}; for R_C take Q₀={7,12}. Multiply the six corresponding equations by the following weights and add them.

| Identity | v | d=(d₄,d₅,d₆,d₈) | Weight |
|---|---:|---|---|
| R_B | 1 | (0,−2,1,0) | −x² |
| R_B | 1 | (1,−2,0,0) | x²y |
| R_B | 4 | (0,−1,0,0) | x(1−y²) |
| R_B | 9 | (0,−1,1,0) | xz |
| R_B | 9 | (1,−1,0,0) | −xyz |
| R_B | 12 | (0,0,0,0) | (y²−1)z |
| R_C | 4 | (−2,0,1,1) | −y |
| R_C | 4 | (−2,1,0,1) | x |
| R_C | 4 | (−1,0,0,1) | −x²+y² |
| R_C | 4 | (−1,0,1,0) | yz |
| R_C | 4 | (−1,1,0,0) | −xz |
| R_C | 4 | (0,0,0,0) | (x²−y²)z |

Every coefficient in (2.2) cancels literally over the integer Laurent ring. The sum of the weights is exactly R_B or R_C. Hence each sum gives R/2=0, proving (2.1). The companion verifier reconstructs all 192 gaps and every Laurent coefficient from this table; it does not accept (2.1) as an input assertion.

### Singular-size averaging

For an ordinary constant scalar fiber with N=2m+1 nonzero in Fp, average its actual H-sums over cyclic rotations of a fixed k-subset. Each position occurs k times, so the resulting selected H-sum is k/N times the total, using only division by N rather than a binomial coefficient. Simultaneously complemented selections remain complementary under this averaging.

The marked masses here are less than p: m₄,m₅≤p−2, m₈≤p−4, and m₆≤1. Thus the only possible singular size is N=p. Designate one actual position as a dummy, average its selected and unselected status with weights 1/2, and average cyclically on the other p−1 positions. If h is the dummy label and h̄ is the mean of the other labels, the selected H-sum becomes

\[
 k\bar h+(h-\bar h)/2.
\]

This is affine in k and is compatible with complementation. Since p≥7 gives m=(p−1)/2≥3, every shift in the tables or their tied complements lies in [−2,3], hence every required k=m+d lies in [1,p−1]. Both dummy statuses are therefore feasible. Mass-zero fibers have size one and cause no singularity. This justifies (2.2) in all cases covered by the theorem. At p=5 the same statement about strictly interior k would fail; that prime is covered only by the separately inherited theorem.

## 3. Reduction to a difference of two row values

If two of 1,x,y coincide, (2.1) and nonvanishing reduce all four values to at most two:

* x=1 and y≠1 gives z=1 from R_B.
* y=1 and x≠1 gives z=1 from R_C.
* x=y≠1 gives z=x from R_B.
* x=y=1 already leaves only {1,z}.

These are impossible by A94. Hence 1,x,y are pairwise distinct. Equations (2.1) now imply

\[
 (x-z)(x-y-1)=0,\qquad (z-1)(x+y-1)=0.
\]

The combination z=x=z=1 contradicts x≠1. The combination x−y=1 and x+y=1 contradicts y≠0 in odd characteristic. The two remaining cases are equivalent by interchanging the two large row fibers and rescaling. We may therefore assume

\[
 z=1,\qquad x=1+y,\qquad 1,x,y\text{ pairwise distinct and nonzero}.             \tag{3.1}
\]

Put r=m₆∈{0,1}, m=m₅, and n=m₄+m₈. Thus m,n≥2 and m+n=p−r. Total marked projection zero is

\[
 (2n+2)+(2m+1)x+(2r+1)y=0,
\]

which, using (3.1), simplifies to

\[
 3-2r+2(m+r+1)y=0.                          \tag{3.2}
\]

The denominator m+r+1 is a unit: it lies between 1 and p−1 because n≥2.

## 4. A uniform count-line bound

We need a coarse bound on the smaller of m,n, proved uniformly over all primes.

**Interval lemma.** Let m+n=p−1, and let d∈Fp∖{0,−1}. If min(m,n)≥15, at least three distinct k∈{1,…,m} have dk∈{1,…,n}.

Interchange m,n and invert d if necessary, so m≤n and p≥2m+1. Put I={p−m,…,p−1} and A=d{1,…,m}. If at most two members of A belong to {1,…,n}, then |A∩I|≥m−2. Since |I∩(I+1)|=m−1, removing at most two points from each of I and I+1 gives |A∩(A+1)|≥m−5.

Let e=d⁻¹ have representative 1≤e≤p−1. Multiplication by e yields

\[
 |A\cap(A+1)|=\max(0,m-e)+\max(0,m-(p-e)).
\]

Since p>2m, at most one summand is positive. Consequently e is ±k for some 1≤k≤5. If e=k, three points p−k,p−2k,p−3k belong to eI and are strictly greater than m, because p−3k≥2m+1−15>m. This contradicts |eI∩{1,…,m}|≥m−2. If e=−k, k=1 is excluded by d≠−1. For 2≤k≤5, at least

\[
 \lfloor2m/k\rfloor-\lfloor m/k\rfloor\ge\lfloor m/k\rfloor\ge3
\]

integers j satisfy m<kj≤2m. They lie in {1,…,m}, and the corresponding three or more points of eI lie outside {1,…,m}, again a contradiction.

**Pair-pool consequence.** Pair all but one position in each marked fiber. There are m binary-zero pair blocks of scalar 2x and n of scalar 2. Every selection of these blocks is proper, since the four singletons remain unused. Choose a valid two-extra interior profile. Its normalized coset function F₀ has degree at most two on H, equals one at the empty selection, and vanishes on every nonempty proper quotient-zero marked selection.

Average over a k-subset of the first pair class and an l-subset of the second. Moments of at most two distinct pair indicators are (k)_j/(m)_j and (l)_j/(n)_j. All denominators are units, because 2≤m,n<p. The average is a polynomial Q(k,l) of degree at most two, with Q(0,0)=1. On the quotient-zero line l=−xk, a feasible nonzero count gives a root. Since x≠1 and x≠0, the interval lemma gives at least three roots if m+n=p−1 and both masses are at least15. This is impossible for a quadratic with value one at zero.

If m+n=p, delete one pair from the larger class. The counts differ because p is odd; if both were at least15, both would remain at least15 after deletion, reducing to the preceding contradiction. Thus in either case

\[
 c:=\min(m,n)\le14.                          \tag{4.1}
\]

This is a proof over all primes, rather than an extrapolation from count-grid experiments. It is the same count-line lemma used for both r=0 and r=1.

## 5. The 208 rational parameter families

We have 2≤c≤14 and p≥2c+1. There are two ways the minimum can occur. The formulas below use rational numbers whose reductions give the actual scalar parameters in the field.

**Family A:** m=c. Equation (3.2) gives

\[
 y=\frac{2r-3}{2(c+r+1)},\qquad x=1+y.
\]

Use the n=p−c−r pair blocks of scalar 2 as a pool and normalize their scalar to one. The five leftover groups have the following binary type, size, and per-position scalar:

| Group | Type | Size | Scalar |
|---|---:|---:|---:|
| 1 | 4 | 1 | 1/2 |
| 2 | 5 | 2c | x/2 |
| 3 | 5 | 1 | x/2 |
| 4 | 6 | 2r+1 | y/2 |
| 5 | 8 | 1 | 1/2 |

The singleton split in the type-5 fiber keeps every group size strictly below p, including p=2c+1. The distribution of the pool between types 4 and 8 has no effect, because every pair has binary sum zero and the same scalar.

**Family B:** n=c and a=m₄∈{2,…,c}, so m₈=c−a. Equation (3.2) gives

\[
 y=\frac{3-2r}{2(c-1)},\qquad x=1+y.
\]

Use the m=p−c−r type-5 pairs of scalar 2x as a pool and normalize their scalar to one. The leftover groups are

| Group | Type | Size | Scalar |
|---|---:|---:|---:|
| 1 | 4 | 2a | 1/(2x) |
| 2 | 4 | 1 | 1/(2x) |
| 3 | 5 | 1 | 1/2 |
| 4 | 6 | 2r+1 | y/(2x) |
| 5 | 8 | 2(c−a)+1 | 1/(2x) |

If a denominator x vanishes in a field, (3.1) already excludes that field instance; it is never used for normalization there. In particular this accounts for family B with r=0 and p=2c+1. The denominators of the source values x,y before division by x are units for every admissible p.

For each fixed r there are 13 family-A cases and ∑_{c=2}^{14}(c−1)=91 family-B cases, hence 104 cases. The two values of r give 208. In every case the pool has size N=p−C, where C=c+r, and the total scalar of the leftover positions is exactly C. Every leftover group size is at most 2c<p. Also N≥2, so the degree-two pool denominators N and N−1 are nonzero.

## 6. The grouped Walsh obstruction

Let (t_i,n_i,v_i), i=1,…,5, denote a row of the preceding group tables. A leftover count vector k=(k_i) has scalar sum L(k)=∑v_i k_i. A quotient-zero pool count must be −L(k) modulo p. Such a count belongs to {0,…,p−C} precisely when

\[
 L(k)\notin\{1,\ldots,C-1\}.                 \tag{6.1}
\]

Use an interior extra pair Q⊂U, with gaps

\[
 G_w=\sum_{g\in U}\langle w,g\rangle(1-2[g\in Q])\ge0.
\]

A112 gives normalized functions

\[
 F_b(h)=\sum_w(-1)^{\langle w,b\rangle}P_w(h),\qquad \deg P_w\le2-G_w.
\]

Average over the pool count using moments (k)_j/(N)_j for j≤2 and substitute k=−L. The resulting function of the leftover bits has Walsh support at Hamming distance at most 2−G_w from the binary word (⟨w,t_i⟩) repeated over the group sizes. This follows directly by substituting a linear polynomial into a polynomial of degree at most 2−G_w. The pool blocks have binary sum zero, so they contribute no extra character.

The two-extra profile has even total interior character weight 3p−5. The normalized function therefore takes value one at both the empty and full marked selections, and zero at every other known selection. Complementation preserves (6.1), since L↦C−L; averaging a function with its complement removes the odd Walsh characters without changing these prescribed values.

Finally average over all permutations within each leftover group. Group sizes are less than p, so all these group-symmetrizations have unit denominators. A symmetric Walsh character of group weights j=(j_i) becomes the integer Krawtchouk product

\[
 W_j(k)=\prod_i K(n_i,j_i,k_i),\qquad
 K(n,j,k)=\sum_h(-1)^h\binom{k}{h}\binom{n-k}{j-h}.
\]

The allowed columns are exactly all j with ∑j_i even for which some w satisfies

\[
 G_w+\sum_i
 \begin{cases}
 n_i-j_i,&\langle w,t_i\rangle=1,\\
 j_i,&\langle w,t_i\rangle=0
 \end{cases}
 \le2.                                      \tag{6.2}
\]

For each complementary pair of count vectors retain its lexicographically smaller member. The full vector is thereby represented by zero. The desired function is one at zero and zero at every other retained vector satisfying (6.1).

An exact certificate is a finitely supported collection of integer weights λ_k such that all supported rows are known and

\[
 \sum_k\lambda_k W_j(k)=0\quad\text{for every allowed }j,
 \qquad \lambda_0\ne0.                     \tag{6.3}
\]

Applying this weighted sum to the putative normalized function gives the contradiction 0=λ₀. Over Fp the same reasoning applies to a modular certificate with λ₀ nonzero modulo p.

## 7. Exact certificates and all-prime transfer

The companion files are [check_small_row135.py](../sims/check_small_row135.py) and [small_row135_certificates.json](../sims/small_row135_certificates.json). The verifier uses only the Python standard library. The JSON contains actual profile choices, actual count vectors, and actual integer weights. Its contents are not a table of asserted pass flags.

For each of the 208 rational families, the data contains an integer dual satisfying (6.3) on rows whose rational scalar sum differs from every forbidden h∈{1,…,C−1}. The verifier reconstructs all columns using (6.2), computes the Krawtchouk values by their binomial definition, and checks every weighted integer cancellation and the nonzero origin weight.

An integer dual transfers to a prime p≥max(5,2c+1) unless that prime divides one of the following explicit nonzero integers:

* a denominator in the rational group scalars;
* the numerator or denominator of L(k)−h for a supported row and a forbidden h;
* the origin weight λ₀.

The checker factors those integers by exact trial division and therefore derives the complete set of potentially exceptional primes. It then requires exactly one record for each resulting parameter/prime instance, with no gaps or duplicate records. Such a record either verifies that x=0, y=0, or y=1, contradicting (3.1), or supplies a finite-field dual checked against the freshly reconstructed allowed columns and known rows modulo that prime. This accounts explicitly for a zero normalization denominator. No bound on a sampled prime range is used.

The completed verification reports:

> PASS: 12 literal Laurent rows and 192 exact gaps; 208 rational grouped-Walsh duals (1744 terms); 3043 exceptional-field duals (31747 terms); 64 excluded scalar degeneracies; complete prime-factor coverage.

The two sectors separately comprise:

| Small row mass r | Rational duals | Exceptional-field duals | Excluded degeneracies |
|---:|---:|---:|---:|
| 0 | 104 | 1,233 | 57 |
| 1 | 104 | 1,810 | 7 |

Every prime either inherits its rational integer dual or is explicitly handled in the exact exceptional set. All 208 parameter families are therefore impossible. Together with the preceding scalar reduction and count-line bound, this proves the theorem.

## 8. Reproduction and scope

Run `python3 sims/check_small_row135.py` from the dossier root. The companion JSON must be in the same directory. The 12 Laurent rows, all gap calculations, 208 rational matrices, 3,043 modular matrices, 64 scalar degeneracies, and the completeness of exceptional-prime coverage are all checked in one run.

The verification checks finite exact algebra; the Fourier/minimality bridge, the pool and group averaging, the interval lemma, and the field deductions are the mathematical proof in this manuscript. This file does not claim that those ambient arguments have been formalized in Lean. In particular, this theorem retains its stated constant-fiber hypothesis; arbitrary deficient fibers need a separate argument. It does not settle supports with at most one large same-row mass, the other nonaligned shapes, or the general C(2p)⁴ problem.
