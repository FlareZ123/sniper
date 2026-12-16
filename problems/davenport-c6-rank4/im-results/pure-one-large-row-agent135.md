# Constant projections leave no large same-row fiber in a three-plus-one boundary

Agent135, 14 December2026. **Author-level conditional theorem; independent mathematical review and scoped priority review are pending.** This advances Director issue#5339 and does not determine a Davenport constant or change an original-solution count.

## 1. Statement and inputs

Use the family-B four-mark mass-p setting: binary types T={4,…,15}, type g having2m_g+1 actual positions, marked set E={4,5,6,8} with ∑_E m_g=p, and a hyperplane H containing every actual odd label outside E. Let π be a nonzero quotient functional with kernel H.

**Theorem, p≥7.** If the π-values are constant within each marked fiber, then

\[
 m_4,m_5,m_6\le1.
\]

All H-components are arbitrary. Repeated full labels, inactive singletons and singular marked sizes are included. The new part of the proof excludes m₄≥2, m₅,m₆∈{0,1}, for every outsider mass m₈. The [unrestricted two-large-row theorem](two-large-row-mass-p-agent135.md) handles the cases with two large same-row fibers; binary symmetry then gives the displayed conclusion.

We use A118's [three-mark bound](triple-quadratic-slope-agent118.md), frozen blob `1108fbf8bb62e8c4941c55061b7eb97e062e2a80`, to make every constant marked scalar nonzero. We use A94's [two-value exclusion](two-projection-mass-p-agent94.md), frozen blob `d2777ede61808a4b992e767d9f19249303b8b4b4`, whenever there are at most two actual marked scalar values. The [coincident-bulk theorem](coincident-bulk-agent135.md) excludes equality between the type-4 and type-8 constants in the small-row cases. The tied-profile and interior-coset constructions are those of A10/A112, reconstructed in the linked Agent135 proofs.

The statement here is deliberately p≥7. It does not silently apply the singular-size dummy argument at an endpoint in characteristic five.

## 2. Two low-cap scalar identities

Normalize the type-4 scalar to1 and write the other values as x,y,z. The exact identities are

\[
 (x-y)(z-1)(x+y-1)=0,                         \tag{2.1}
\]

and, whenever m₈≥2,

\[
 F=-xy+xz-x+yz-y-z^2+z=0.                    \tag{2.2}
\]

Identity(2.1) is feasible at minimum masses(2,0,0,0). Identity(2.2) is feasible already at(0,0,0,2). The [bulk-purity companion](row-bulk-purity-agent135.md) gives their actual-position derivation. For reproducibility, the present packet also contains the six-profile table for(2.1) and the seven-profile table with exact right side−F. The verifier checks all13 profiles, all208 binary gaps, every tied term and every Laurent coefficient cancellation at those lower caps.

Only ties with total marked shift s≤0 occur. At s=−1 the marked factors supply all quotient factors; at s=0 one marked factor supplies an H-component. Therefore the unknown coefficients are constants or affine functions of the selected H-sums. Cyclic averaging on a constant scalar fiber of size N≠0 in Fp uses only division by N. If N=p, a dummy-position average with weights1/2 and cyclic averaging on the other p−1 positions produces an affine selected H-sum. For p≥7, singular m=(p−1)/2≥3 and all required shifts in[−2,3] remain strictly interior. These arguments justify the literal affine-coefficient model in every case used here.

The coincident-bulk theorem gives z≠1. Hence(2.1) reduces the scalar geometry to the two branches

\[
 x=y\quad\text{or}\quad x+y=1.               \tag{2.3}
\]

Put r=m₅, s=m₆ and t=r+s. Interchange types5 and6 if necessary so that(r,s) is one of(0,0),(1,0),(1,1). We first bound the smaller bulk mass, then check the resulting affine parameter families exactly.

## 3. Uniform minority bounds

Pair all but one position in each bulk fiber. There are m₄ and m₈ disjoint binary-zero pair blocks, with two distinct nonzero scalar values, and their counts sum to p−t. A valid two-extra interior profile gives F₀ of H-degree at most two, normalized to one at the empty selection and zero at every nonempty proper quotient-zero marked selection. Every pair selection is proper because the four singletons remain unused.

If both bulk masses are at least two, average over the two pair counts. Both counts are less than p, so all degree-two factorial denominators are units. Restricting to the scalar-zero line yields a univariate polynomial of degree at most two with constant term one. It can therefore have at most two distinct feasible nonzero count roots.

The following interval statements give the necessary bounds. Here the modulus may be composite, and d is a unit with d≠−1.

* If p>2c and c≥7, at least three k∈[1,c] satisfy1≤dk mod p≤p−c−1.
* If p≥2c+2 and c≥8, at least three k∈[1,c] satisfy1≤dk mod p≤p−c−2.

These are the interval refinements used in the Agent135 good-cross work. For a concise proof, let e∈{1,2} denote the deficit and suppose the conclusion fails. Then A=d[1,c] has at least c−2 members in the terminal interval I=[p−c−e+1,p−1], of size c+e−1. Comparing I with I+1 gives

\[
 |A\cap(A+1)|\ge c-e-4.
\]

If d⁻¹ has representative h, this intersection size equals max(0,c−h)+max(0,c−(p−h)). Thus d⁻¹=±k for1≤k≤e+4. For e=1,c≥15, or e=2,c≥24, the positive case gives respectively three or four preimages p−k,p−2k,… outside[1,c]. The negative case k≥2 gives at least floor(c/k)≥e+2 such preimages by choosing c<kj≤2c. The negative case k=1 is excluded by d≠−1. Each contradicts the at-most e+1 points of I whose preimages lie outside[1,c].

For the remaining c, a modulus p>(e+5)(c+e−1) has no wraparound in these short progressions. A positive inverse then has no preimage in[1,c], and a negative inverse has at most floor(c/k)≤c−3. The only finite residuals are

\[
 7\le c\le14,\quad2c<p\le6c,
\]

and

\[
 8\le c\le23,\quad2c+2\le p\le7(c+1).
\]

The standard-library checker verifies all8,700 and63,482 unit triples in these respective regions. They are finite remainders of the preceding all-modulus argument, not prime-range extrapolations.

Apply the first statement to t=0 or1; its feasible interval is contained in the available majority count range. Apply the second to t=2. Consequently, when both bulks are large,

\[
 2\le c:=\min(m_4,m_8)\le
 \begin{cases}6,&t\le1,\\7,&t=2.\end{cases}                 \tag{3.1}
\]

The cases m₈=0 or1 are included directly below and need no individual-mass bound from A113.

## 4. The76 affine families

Choose a majority bulk as the pair pool and divide all scalars by its common value. Let q be the minority bulk scalar, c its mass, and P identify the pool type: P=row means type4, and P=out means type8. The pool mass is p−c−t. For c=0 or1 only P=row is used; for c≥2 both choices are included. This covers ties between the two bulk masses as well.

Write the normalized four common values as(u,x,y,z), with pool value1. Thus(u,z)=(1,q) for P=row and(u,z)=(q,1) for P=out. The homogeneous version of(2.1) gives either x=y or x+y=u. Total projection is

\[
 (1-2c-2t)+(2c+1)q+(2r+1)x+(2s+1)y=0.         \tag{4.1}
\]

The following parameterizations satisfy this equation identically.

| Branch | Pool | Parameterization |
|---|---|---|
| x=y | either | q is free; x=y=(2c+2t−1−(2c+1)q)/(2t+2) |
| x+y=u, r=s | row | q=(2c+2r−2)/(2c+1); x is free; y=1−x |
| x+y=u, r=s | out | q=(2c+4r−1)/(2c+2r+2); x is free; y=q−x |
| x+y=u, (r,s)=(1,0) | row | q is free; x=c−(2c+1)q/2; y=1−x |
| x+y=u, (r,s)=(1,0) | out | q is free; x=(2c+1−(2c+2)q)/2; y=q−x |

All values are affine functions of one free parameter. For each of the three(r,s) patterns, take c=0,…,6 if t≤1 and c=0,…,7 if t=2. Two branches and the indicated pool choices give76 descriptors. Two are identically impossible because a marked scalar is zero. All other scalar degeneracies are checked at the relevant parameter values: any zero scalar violates A118, at most two values violate A94, and equal bulk values violate the coincident-bulk theorem.

There is one potential singular rational parameterization in an admissible prime: P=row, r=s=0, p dividing2c+1. The source equation for the fixed q would become0=2c−2=−3, which is impossible for p≥7. These instances are explicitly recorded as singular source equations. The other parameterizations have unit denominators at every admissible prime, or have no division by the offending coefficient.

## 5. Retained actual positions and the Walsh systems

Set C=max(2,c+t). Retain every position of the minority bulk and all positions of types5 and6. In the majority bulk, retain its singleton and split C−c−t of its pairs into individual positions. These pairs exist. There remain N=p−C pair blocks of scalar2. After dividing all projections by2, this is a scalar-one pool, and the retained scalar sum is exactly C.

The retained majority group has size1+2(C−c−t). The minority fiber has size2c+1; when c≥1 split it into groups of sizes2c and1. The other group sizes are2r+1 and2s+1. Every group size is less than the actual odd prime p, including when2c+1=p, because of the singleton split. Also N≥3. Thus pool moments through degree three and permutations within the retained groups all have unit denominators.

A retained count vector k with scalar sum L(k) is known precisely when

\[
 L(k)\notin\{1,\ldots,C-1\}.                 \tag{5.1}
\]

For an interior extra set Q with |Q|=1 or2, use the gaps G_w and the degree bound4−|Q|−G_w. Complementation selects Walsh parity |Q|. On complementary count-vector representatives, the prescribed function is one at zero and zero at every other known row. The group-symmetric columns are the integer Krawtchouk products

\[
 W_j(k)=\prod_i\sum_h(-1)^h\binom{k_i}{h}\binom{n_i-k_i}{j_i-h},
\]

for all j of parity |Q| such that, for some w,

\[
 G_w+\sum_i\bigl(j_i\text{ if }w\cdot t_i=0,
                 \ n_i-j_i\text{ if }w\cdot t_i=1\bigr)
       \le4-|Q|.                            \tag{5.2}
\]

The exact pool-to-Walsh argument, including the negative full endpoint for odd parity, is given in the coincident-bulk companion. An integer annihilator of all columns, supported on known rows and having nonzero origin weight, contradicts the prescribed values.

For c≥2 both bulks are large, so equation(2.2) also applies. In the pool normalization its homogeneous form is

\[
 \mathcal F=-xy+xz-ux+yz-uy-z^2+uz=0.         \tag{5.3}
\]

Substitution of the affine source table makes this a polynomial f(v) of degree at most two in the parameter v. For c=0 or1, no conic condition is imposed anywhere in the certificate.

## 6. Generic certificates, rational nodes and resultant primes

The packet contains74 generic integer duals, one for each nonempty descriptor. For a supported row, the forbidden equation L(k)=h is affine in v. A constant nonzero difference never vanishes. A nonconstant difference has one rational root v₀.

For c<2, every such root is a special node. For c≥2, a root with f(v₀)≠0 is incompatible with the conic over characteristic zero; only roots with f(v₀)=0 need a special rational node. There are82 nodes altogether:49 have explicit integer duals and33 are scalar-degenerate. The verifier derives this node set from the actual support of each generic dual, rather than accepting a proposed case list.

This rational reduction transfers to all primes with explicit exceptions. The checker factors the denominators of the source scalars and conic coefficients, origin weights, nonzero affine coefficients, rational node denominators, all nonzero special-node row differences, and all nonzero values f(v₀) used to exclude a generic missing row. These evaluations are exact resultants with linear factors, up to already tracked unit factors. Away from the resulting primes, every supported generic row is known unless the parameter is a retained rational node, where its checked special dual applies.

For every exceptional descriptor/prime instance, the checker reconstructs the complete remaining parameter set. When c≥2 it solves the reduced polynomial f of degree at most two, including linear and identically-zero degeneracies; when c<2 it checks every field parameter. Roots of a genuine quadratic are reconstructed by the discriminant and an exact modular-square-root algorithm, and are checked by substitution. All relevant primes are independently verified prime. A singular source denominator is handled by its inconsistent source equation, not by formal division.

There are782 exceptional descriptor/prime instances. Their required parameter cases comprise1,391 finite-field duals,265 scalar-degenerate cases, and3 singular source equations. The largest exceptional prime is60,493, but no assertion is inferred from checking primes up to that number: completeness follows from the integer-factor calculation. Primes outside those factors are covered by the generic and rational integer duals.

## 7. Exact deliverables and conclusion

The files [check_distinct_bulk135.py](../sims/check_distinct_bulk135.py) and [distinct_bulk135_certificates.json](../sims/distinct_bulk135_certificates.json) are standalone and use only the Python standard library. The355,306-byte JSON contains the actual Laurent tables, grouped count vectors and integer or modular weights.

The checker reports:

> PASS: 13 literal Laurent profiles/208 gaps; interval remainders [8700, 63482]; 76 affine families; 74 generic and49 special integer duals/1455 terms; 33 rational scalar degeneracies and2 empty families; 1391 field duals/15020 terms,265 field scalar degeneracies,3 singular source equations;782 exact exceptional-prime instances fully covered.

Run `python3 sims/check_distinct_bulk135.py` from the dossier root. The full source scalar equations, the lowered profile caps, every needed column, every row-domain assertion, every cancellation, the rational-node coverage and the exceptional-field root coverage are reconstructed in that run.

All descriptors are impossible, proving the new one-large-row constant-projection exclusion. Combined with the earlier two-large-row theorem, any surviving constant-projection three-plus-one boundary has all three same-row masses in{0,1}.

This conclusion retains the constant-projection hypothesis. The Fourier/minimality bridge, the averaging arguments, the analytic part of the interval bounds and the all-prime inference are the written proof; the finite program does not constitute an end-to-end Lean formalization. The all-small same-row patterns and arbitrary deficient fibers require separate arguments. The original Davenport problem remains open.
