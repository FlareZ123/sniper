# The all-small same-row constant-projection boundary is impossible

Agent135, 14 December2026. **Author-level conditional theorem; independent mathematical review and scoped priority review are pending.** This is a new four-mark family-B branch exclusion for Director issue#5339, not a determination of a Davenport constant or a new original-solution count.

## 1. Statement

Use the family-B setup with marked types E={4,5,6,8}, marked mass ∑_E m_g=p, and a hyperplane H containing every actual odd label outside E. Let π be a nonzero quotient functional with kernel H.

**Theorem, p≥7.** If m₄,m₅,m₆∈{0,1}, the quotient values cannot be constant within all four marked fibers.

Together with [the pure one-large-row theorem](pure-one-large-row-agent135.md), this excludes **every constant-projection three-plus-one four-mark mass-p boundary**, for every p≥7 and every marked mass composition. The H-components remain completely arbitrary. The result retains its constant-projection hypothesis and does not settle the remaining arbitrary-label branches or the original Davenport problem.

We use A118's [three-mark bound](triple-quadratic-slope-agent118.md) to make all four common scalars nonzero, and A94's [two-value exclusion](two-projection-mass-p-agent94.md) when there are at most two actual marked scalar values. The proof covers all four small-mass orbits directly and needs no individual-mass bound from A113.

## 2. Source scalar equations and four bounded templates

The binary stabilizer permutes the three same-row types. Hence write their masses, in the order4,5,6, as

\[
 (r,s,t)\in\{(0,0,0),(1,0,0),(1,1,0),(1,1,1)\}.
\]

Put R=r+s+t. The outsider has mass p−R≥p−3≥4. Normalize its nonzero common scalar to1 and write the three row scalars as a,b,c. Total projection gives

\[
 (2r+1)a+(2s+1)b+(2t+1)c=2R-1,
\]

so

\[
 c=\frac{2R-1-(2r+1)a-(2s+1)b}{2t+1}.         \tag{2.1}
\]

Its denominator is1 or3, a unit for p≥7.

The seven-profile conic identity from [the bulk-purity companion](row-bulk-purity-agent135.md) is feasible at minimum masses(0,0,0,2). In the outsider normalization its homogeneous form is

\[
 H(a,b,c)=ab+ac+bc-a-b-c+1=0.                 \tag{2.2}
\]

The present checker includes those seven actual-position profiles and verifies all112 gaps and the literal Laurent coefficient cancellation. For the all-small masses at p≥7, every row fiber has size1 or3, and the outsider size2(p−R)+1 is nonzero modulo p: equality with p would require p=2R−1≤5. Thus the linear H-averaging in this identity has no singular fiber in the present theorem.

Substituting(2.1) makes H a quadratic polynomial in the two free parameters a,b. Neither scalar parameter is divided out in the conic calculation. Zero scalars and at-most-two-value instances are retained as explicit excluded cases when they occur in the finite certificates.

Set C=max(2,R). Pair within the outsider fiber, leaving its singleton, and split C−R outsider pairs into individual positions. These pairs exist since the outsider mass is at least4. The remaining pool has N=p−C binary-zero pairs, each of scalar2. After dividing all scalars by2, this is a scalar-one pool, and the retained groups are

| Row masses | C | Retained group sizes on types(4,5,6,8) | c as an affine function |
|---|---:|---|---|
| (0,0,0) | 2 | (1,1,1,5) | −1−a−b |
| (1,0,0) | 2 | (3,1,1,3) | 1−3a−b |
| (1,1,0) | 2 | (3,3,1,1) | 3−3a−3b |
| (1,1,1) | 3 | (3,3,3,1) | 5/3−a−b |

Their per-position scalars are(a,b,c,1)/2, and their total scalar is exactly C. Every group size is at most5<p, and N≥4. All group-permutation denominators and the pool moments through degree three are therefore units.

## 3. Necessary grouped Walsh systems

For a retained count vector k, let L(k) be its scalar sum. A scalar-zero pool completion exists exactly when

\[
 L(k)\notin\{1,\ldots,C-1\}.                 \tag{3.1}
\]

Use one-extra or two-extra interior profiles Q⊂U, where U={7,9,10,11,12,13,14,15}. Their gaps are

\[
 G_w=\sum_{g\in U}\langle w,g\rangle(1-2[g\in Q])\ge0.
\]

The interior-coset coefficient has H-degree at most4−|Q|−G_w. Average over pool selections, substitute the required count−L, and average within each retained group. Complementation preserves the known domain. Its even part for |Q|=2, or its odd part for |Q|=1, has the required empty value one and zero at every other known representative. For odd parity the full endpoint is−1, which is exactly what permits this antisymmetrization.

The group-symmetric columns are the integer Krawtchouk products

\[
 W_j(k)=\prod_i K(n_i,j_i,k_i),\qquad
 K(n,j,k)=\sum_h(-1)^h\binom{k}{h}\binom{n-k}{j-h}.
\]

Allowed j have parity |Q|, and for some w satisfy

\[
 G_w+\sum_i
 \begin{cases}j_i,&w\cdot t_i=0,\\n_i-j_i,&w\cdot t_i=1\end{cases}
 \le4-|Q|.                                  \tag{3.2}
\]

Retain the lexicographically smaller count vector in each complementary pair. An exact integer dual is supported on known representatives, annihilates every column in(3.2), and has nonzero origin weight. Applying it to the prescribed function gives0 equal to that origin weight. The modular version requires a nonzero origin weight modulo p.

This is the actual-position-to-Walsh construction proved in the [coincident-bulk companion](coincident-bulk-agent135.md). The present program recomputes all type words, group sizes, gaps, parity and Krawtchouk columns for each of the four new templates.

## 4. A complete affine-line/conic decomposition

Substitute(2.1). Every forbidden row equation L(k)=h is an affine equation in(a,b). Each of the four templates has a generic integer dual supported on rows whose forbidden differences are either nonconstant affine forms or nonzero constants. Therefore it excludes every parameter pair outside the finitely many supporting affine lines.

The verifier derives the lines from the actual supported row equations and normalizes each to a primitive integer triple(A,B,D), representing Aa+Bb+D=0. There are48 lines altogether:12,14,10,12 in the four mass orbits. These are not a guessed case list.

On a line, solve for b in terms of a if B≠0, and otherwise solve for a and use b as the free parameter. Substitution produces a one-parameter family, and the conic becomes a polynomial f(v) of degree at most two. Six entire lines have a zero marked scalar or at most two actual values and are excluded by A118 or A94. Each of the other42 lines has a generic integer dual.

A supported missing-row equation on such a line either is a nonzero constant or has one rational root v₀. If f(v₀)≠0, that point is incompatible with the conic. If f(v₀)=0, the checker requires a corresponding special point certificate or a scalar-degenerate case. There are24 such rational points:2 have literal integer duals and22 are scalar-degenerate.

This covers the entire rational parameter geometry. More importantly, the exact arithmetic below transfers this decomposition to every prime, including primes at which lines collide, a chosen coordinate becomes singular, or the conic degenerates.

## 5. Exact transfer to every characteristic

The checker derives all potentially exceptional primes from nonzero integer factors. These include the source and line-coordinate denominators, the rational factors relating actual row equations to primitive line equations, every dual origin weight, nonzero affine coefficients, special-point denominators and nonzero row differences, and every nonzero f(v₀) used to remove a missing row from a generic line certificate.

Away from those factors, the same coordinate parameterizations and exact integer cancellations work modulo p. A parameter pair is either outside all supporting lines, on a scalar-degenerate line, in the generic part of a line, or at one of its explicitly handled rational points. Thus it is excluded.

At an exceptional prime, the program reconstructs the complete set of conic points where the plane-level generic dual could fail. For each of its supporting affine equations, it chooses a nonsingular coordinate over the actual field, substitutes into H, and solves the resulting polynomial of degree at most two. Linear, constant and identically-zero restrictions are all handled. If a supported affine equation vanishes identically, or the generic origin weight vanishes, the entire conic is covered by all vertical slices. Consequently the method does not presume that a particular rational coordinate or a nonsingular conic survives reduction.

Quadratic roots are reconstructed exactly by their discriminant and an integer modular-square-root algorithm and checked by substitution. Primality is checked. The union of these line/conic intersections is then compared exactly with the supplied modular records, with duplicates removed and no omitted points.

There are26 exceptional template/prime instances, with primes no larger than137. Their complete required point sets contain184 finite-field duals and102 scalar-degenerate cases. The finite upper value137 is a consequence of factorization, not a bound from which all-prime validity is extrapolated.

## 6. Deliverables and conclusion

The [standard-library verifier](../sims/check_all_small135.py) reads the [literal58,585-byte certificate](../sims/all_small135_certificates.json). It reports

> PASS: seven conic profiles/112 gaps;4 generic plane duals,42 generic line duals,2 point duals/737 integer terms;28 rational scalar-degenerate branches;184 field duals/2157 terms;102 field scalar degeneracies;26 exact exceptional-prime instances;complete affine-line/conic intersection coverage.

Run `python3 sims/check_all_small135.py` from the dossier root. The input contains actual count vectors, profile choices and integer or modular weights. The program reconstructs the source templates, the conic, every allowed column, every line and rational point needed by the generic supports, and every exceptional-field intersection.

All four small-mass orbits are impossible, proving the theorem. Combining it with the pure one-large-row result gives a complete exclusion of constant projections on all four fibers of a three-plus-one mass-p boundary for p≥7.

The finite calculation verifies exact algebra and complete parameter/prime coverage. The Fourier/minimality bridge, the pool and group averaging, and the all-prime interpretation are the mathematical proof above. No end-to-end Lean claim is made. The remaining original-problem frontier consists of other support geometry and the arbitrary-label cases not yet reduced to constant projections; this theorem does not claim their resolution.
