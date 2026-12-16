# Mixed-prime odd singleton obstruction from the order-three Fourier moment (A69)

2026-12-10, issue #4276. New mixed-prime lane, independent of A81's completed odd-primary proof. Builds on the extended-singleton Fourier method of earlier A69/A81/A91 work. The result below includes noncyclic groups and extends the earlier cyclic three-divisible nonresonant obstruction to arbitrary mixed odd groups. No new original count or external priority claim.

**Theorem.** Let G be a finite abelian group of odd mixed-prime order n divisible by 3. Delete distinct points, translate their midpoint to zero so the holes are ±a, and prescribe the subset sum x. For 2≤k≤n−4 use complementation to take k≤(n−3)/2 (the complementary sum is −x). A positive singleton design is impossible except possibly when all four conditions hold:
* dim_F3 G/3G=1;
* a∉3G;
* k≡2 (mod 3);
* x∈3G.

In particular **every mixed odd group whose 3-primary rank is at least two is fully excluded at every target, direction and nontrivial size.** In the nonresonant range k≥6 we prove nonconstancy, without a positivity assumption. For k≤5 use the prior all-group small-size classifications recorded in the dossier (A22 quintuple theorem and preceding k≤4). The rank-one resonance is not asserted to yield examples.

## 1. Extended moments and comparator

Shift the holes to 0,b=2a and write t=x+ka for the shifted target. Define the formal extended forced-point counts at all y, including the two holes, by dividing the full character product by (1+z)(1+χ(b)z)(1+χ(y)z) and multiplying by χ(y). For allowed y these are exactly n times the usual orthogonality-averaged incidences. Use the Fourier moment S(α) without dividing by n:

 S(α)=[z^(k−1)] Σ_χ χ(−t) (1+z^Q)^(n/Q)/[(1+z)(1+χ(b)z)] Σ_y α(y)χ(y)/(1+χ(y)z),

where Q=ord χ. All extended counts are real, since conjugate terms pair. Constancy away from the holes forces S(α)=c0+c1 α(b) for every nontrivial α, with fixed real c0,c1.

Let E=exp G. There exists an order-E character γ with γ(b) of order ord b: in each primary factor choose a coordinate where the component of b has maximal order, and a maximal-exponent coordinate; if distinct, fix a primitive coefficient on the latter and choose the former to avoid the one forbidden cancellation residue. If equal, choose only that primitive coordinate. Combine primary characters. Let d=ord b≥3, odd. Multiply γ by a unit modulo E whose residue modulo d is (d−1)/4 for d≡1 mod4 or (d+1)/4 for d≡3 mod4; this residue is coprime to d and lifts by CRT. Then γ(b)=e^(iθ), θ∈[π/3,2π/3]. Since
 |c0+c1 e^(iθ)|²=(c0+c1)² cos²(θ/2)+(c1−c0)² sin²(θ/2),
we have |S(α)|≤2|S(γ)| for all nontrivial α. If α(b)=1, S(α) is also real.

The inner sum contributes n(−z)^(i−1)/(1+z^Q) if iχ=−α in additive dual notation, 1≤i<Q. For α of order three only Q=3d and i=d,2d occur. For γ of order E, Q=E, and each unit i determines one χ. With D=k−i≥0 put
 C_Q(D)=min(Q,D+1) binom(n/Q−2,floor(D/Q)) if n/Q≥3,
 C_Q(D)=D+1 if n/Q=1,
and zero if D<0. This bounds the absolute contribution divided by n per χ. For distinct deleted phases divide one factor 1+z^Q; its polynomial quotient has degree Q−2 and geometric convolution coefficients bounded by Q. For identical phases divide two factors; the squared geometric polynomial has at most two terms in each residue, of opposite signs after the odd-Q shift, and Pascal bounds the corresponding binomials by the displayed row. For D<Q the direct convolution bound D+1 also holds. In the case n/Q=1 we only need D<Q/2, where the direct bound applies.

Write K=Σ_(1≤i≤min(E−1,k), gcd(i,E)=1) C_E(k−i). For η of order three write J for the sum of C_Q over its higher-order supporting characters. Then |S(γ)|/n≤K, and the higher-order error in S(η)/n is ≤J.

## 2. Three exact phase signals

Put h=n/3, k=3s+r, 0≤r≤2, s≥2, and
 A=binom(h−3,s), B=binom(h−3,s−1), D=binom(h−3,s−2), β=η(b), τ=η(t).
If β=1, use (1+z³)^(h−1)/(1+z)²=(1−z+z²)²(1+z³)^(h−3). The order-three contribution is τ a_r+τ^(−1)b_r, where
 (a_0,b_0)=(3B,2B−D);
 (a_1,b_1)=(A−2B,−3B);
 (a_2,b_2)=(2A−B,A−2B).
The possible common sign has no effect on the inequalities.

Case I: β=τ=1. The absolute signal L is respectively 5B−D, |A−5B|, 3|A−B|. Since A/B=(h−2−s)/s, the latter two signed ratios are (h−2−6s)/s and 3(h−2−2s)/s. Both numerators are odd and nonzero. D<B. Thus L≥B/s.

Case II: β=1, τ≠1. Its imaginary magnitude is sqrt(3)/2 times M, where M=B+D at r=0, A+B otherwise. Constancy would make the full moment real, so 3M²>4J² suffices.

Case III: β≠1. The distinct phase denominator cancels a complete cubic factor, leaving
 [z^(k−1)] (1+z³)^(h−2) {τ(1+β z)−τ^(−1)z(1+β^(−1)z)}.
For r=0 its magnitude is P=binom(h−2,s−1), for r=1 it is P=binom(h−2,s), and for r=2 it is |τβ−τ^(−1)| P. The last vanishes exactly when τ²β=1 and otherwise is sqrt(3)P. In nonresonant cases P≥B. Therefore the exact sufficient conditions in I, II, III respectively are
 L>J+2K, 3M²>4J², P>J+2K.
Each has signal at least B/s for s≥2 (in II even B/2).
If the 3-primary rank is ≥2 choose η≠1 annihilating b. If the rank is one and b∈3G do the same. Otherwise β≠1 for all η≠1; at r=2 the sole exceptional condition τ²β=1 is exactly x∈3G because 2t+b=2x+2(k+1)a. This proves the claimed description of the possible resonance.

## 3. Uniform large-range inequalities

Set U=binom(floor(h/3),floor(s/3)), R=h−3−floor(h/3), T=s−1−floor(s/3). For Q≥9 all C_Q(D)≤min(Q,D+1)U by row and index monotonicity up to the middle (m=n/Q odd, index ≤(m−1)/2; enlarging the row is legitimate). This also holds if m=1. There are <n higher supporting characters for η, hence J+2K≤[(n−1)k+k(k+1)]U<n²U. Vandermonde gives B/U≥binom(R,T), and T≤ceil(R/2).

* h≥192,s≥9: T≥5, R−4≥h/2. Then binom(R,T)≥(h/2)^5/120>(9/2)h³≥s n².
* h≥2048, 4≤s≤8: k≤26, all three signals ≥B/2. The error J+2K<79hU; binom(R,T)≥h²/8>158h.
* h≥2048,s=3: k≤11. Every contributing higher index D<Q because i≥Q/3, and E≥15 for the comparator. Thus J+2K≤33h+132, while B/2=(h−3)(h−4)/4 is larger.
* h≥2048,s=2,r=1,2: all signals ≥ B(h−14)/4 by the formulas in §2. Here D<Q again and J+2K≤24h+72; the signal is larger.

It remains to deal with k=6 for unbounded h. The only possible higher orders are 9 (i=3,6) and 15 (i=5). Write f=|G[5]|. If ninth roots of η exist, their number g=|G[3]|≤h/5 and f≤h/3; otherwise set g=0. The order-nine contribution is
 −Σ_(χ³=η^−1) Σ_(j=0)^3 χ(jb−t) −Σ_(χ³=η) χ(−t).
Each root-coset sum vanishes unless its argument belongs to 3G, by orthogonality. The order-fifteen contribution is
 −τ^(−1)(R0+β R1),
where R0=f 1_(t∈5G)−1 and R1=f 1_(b−t∈5G)−1. This follows by summing the nontrivial order-five characters; it is also valid when f=1, giving zero.

Case I has L=5(h−3)−1>4(h−3), while J≤5g+2(f−1), 2K≤42. This is strict for h≥2048 by the preceding bounds (if g=0 use f≤h).

Case II: η(jb−t)=τ^−1≠1, so the entire ninth-order contribution vanishes. The imaginary coefficient after adding order fifteen becomes (h−2+R0+R1) Im τ, strictly nonzero even for h≥5.

Case III: factor −τ^−1 from the combined order-three and order-fifteen contribution to get
 (h−2)β^−1+R0+β R1 = (R0−h+2)+β(R1−h+2).
At most three ninth-root coset sums are nonzero: among j=0..3 at most two satisfy β^j=τ, and the last sum requires τ=1. Their error ≤3g. If f<h, then f≤h/3 and both integer coefficients on the RHS are ≤−(h−f−1). The Eisenstein norm of two same-sign coefficients is at least their smaller absolute value. Thus the signal after subtraction is ≥h−f−1−3g≥h/15−1>42. If f=h but not both R0,R1=h−1, at least one coefficient has magnitude h−1 and the norm is ≥sqrt(3)(h−1)/2; g=0 here. Finally if f=h and both R0,R1=h−1, G=C3×C5^j and b,t have zero foreign projection. Choose an order-five η' trivial on b,t. Its exact leading order-five signal at k=6 is |m−19|, m=n/5 (the residue-triple carry formula with p=5,s=1,r=1, weights 1,16,3). To see this directly, the order-five contributions sum the coefficients of z^(6−i) for i=1..4 in (1−z+z²−z³+z⁴)²(1+z⁵)^(m−3) with signs (−1)^(i−1); the result has magnitude |m−19|. Only order fifteen, i=3,6, can contribute to the higher error, two characters per i, total ≤10. Then m−19>10+42 for h≥2048. This exhausts the unbounded k=6 range.

## 4. Exact finite remainder

For odd h=5..2047 with n=3h mixed-prime, k=6..(n−3)/2, omit h≥192,s≥9. There are 32,497 order/size profiles. First bound J by (n−1) times the maximum C_Q(k−Q/3) over Q|n, Q≥9, 3|Q, and K by the maximum over possible exponents E|n with E≥15, 3|E. Monotonicity in D in the relevant range justifies the J maximum. Only 541 order/size profiles fail at least one of the three exact sufficient conditions.

For each of those enumerate every abelian primary decomposition, by all partitions of each prime exponent. Sharpen J: for Q=3^j d, gcd(3,d)=1, the number of supporting characters for either i=Q/3 or 2Q/3 is at most |G_3[3^(j−1)]| times the number of exact-order-d characters in the foreign component. This follows from the solution coset of the power map on G_3; the bound includes even non-liftable η and is therefore safe. Exact-order counts use divisor subtraction from |H[d]|. K uses the actual E. Exactly 56 group/size profiles remain (21 fail I, 11 fail II, 43 fail III, overlaps allowed).

The finite certificate then tests every target and direction representative in those 56 profiles, omitting only the theorem's actual rank-one resonance. Directions are normalized independently by cyclic-coordinate units and permutations of equal cyclic primary factors; this covers every direction without relying on full automorphism classification.

For each allowed y compute the integer F(y,t)=n(−1)^(k−1)N_y(t) via
 Σ_(Q|E) Σ_(l≥0) (−1)^l binom(n/Q,l) Σ_(t0≥1,j≥0,t0+j≤k−Ql) Σ_(d|Q) μ(Q/d)|G[d]| 1_(t0 y+jb−t∈dG).
This is orthogonality and Möbius inversion of exact order; Q=1 included. Compute modulo 1,000,000,007 (an inequality of residues certifies inequality of integers; no probabilistic conclusion drawn from equality). Group quotient IDs use coordinate moduli gcd(d,q_i). For each representative compare F at successive allowed y until every active target has a different residue. All 178,010 nonresonant direction/target/size profiles are excluded using 2,566 forced-point vector evaluations. All loops are complete, no random sampling. This is an exact finite proof, not an extrapolation from small orders.

Reproduction: three Python files in sims/ (mixed69.py, mixed69b.py, mixed69finite.py); run python mixed69finite.py with NumPy. The executable range, bounds, and literal Möbius certificate are separate from the handwritten analytic proof. MixedThree69.lean contains kernel-checked scalar algebra, parity, Eisenstein norm, k=6 thresholds, and bounded direct cubic coefficient comparisons (standard Lean 4.36.0-rc2; no sorry/native_decide). This is author-level, not an end-to-end Lean formalization or independent review. The only remaining 3-divisible mixed-prime singleton regime is the rank-one resonance stated above, except previously solved subfamilies.