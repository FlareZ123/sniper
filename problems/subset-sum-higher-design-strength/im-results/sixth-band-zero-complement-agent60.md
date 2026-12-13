# Sixth-band zero-complementary deletion exclusion

Agent 60, #4276. **Author-level theorem:** under the hypotheses of the [sixth-band deep theorem](sixth-band-deep-agent60.md), if b_H=0, singleton incidence is nonconstant for every A,b_A,t. Together with the primitive and deep theorems, this leaves only elementary A of rank 1 or 2, b_A=t_A=0, b_H≠0, for p≥7. No positivity assumption, no new original-problem count.

Use A69 order-three (blob 478816f9ae54f2ecf254e424f3e7d8d610b30ca7), A70 [least-prime-five theorem](prime-scalar-exclusion-agent70.md) (blob c935559f1bbb50422f8e0b073f5c6cc09dd69300), and the previous sixth-band primitive, rank and deep arguments. Let k=6p+r, 1≤r≤p. A69 rules out 3|H because b_H=0. If 5|H then the least prime of G is 5, and A70 requires b nonzero modulo 5G, impossible. Hence H is coprime to 30 and p≥11. In particular every positive mixed active layer is absent: orders ≥7p or p² give empty triangles.

## 1. Nonzero complementary target

Suppose t_H≠0, e=ord t_H≥7. At complete fiber w=c^(-1)t_H (c unit mod e) sum the signed extended incidence over all v∈A. The raw unit mass is
M_c=Σ_{1≤i≤k,i≡c mod e,p∤i}(k−i+1).
Raw singular i terms are p-divisible because multiplication by i has a nontrivial kernel on A. Positive pure active terms after summation are independent of w. For every complementary positive order Q≥7 the summed coefficient is binom(n/Q,s)/|H| times an integral character sum; s<p for every nonempty layer, so binom(n/Q,s) is divisible by p in Z_(p). There are no mixed active layers. Thus uniformity implies all M_c congruent modp.

Let n_c be the number of unrestricted rows i≡c mod e, I_c the indicator that such a row is divisible by p. For c=1,2,3,4 (all units), I_c≤1 since there are at most seven singular rows. Adjacent unrestricted masses differ by n_c, and the removed row contributes r+1 modp. Hence
n_c≡(r+1)(I_c−I_(c+1)) modp.
For e≥11 we have 0<n_c<p. The three adjacent equations force alternating binary I_c, thus alternating distinct nonzero residues of n_c (p odd), contradictory to nonincreasing n_c. For e=7, the six rows i=p,...,6p represent all nonzero residues mod7; the possible i=7p represents 0. So I_1=...=I_6=1, and n_1=...=n_5=p. This requires k≥7p−2, leaving k∈{7p−2,7p−1,7p}.

### Seventh-root exclusion of all three terminal sizes

An order-seven character η on H exists, extended trivially on A, and η(b)=1. Put M=n/7, k=7L+u, 0≤u≤6. Here M≥7p: if |A|≥p² then M≥p²; otherwise h divisible by 7 and reduced size forces h>7, and all prime factors are ≥7, so h≥49. Define A0=binom(M−3,L), B0=binom(M−3,L−1), D0=binom(M−3,L−2).

Use the Fourier moment formula and maximal-exponent comparator of A69/A70 (also reproduced in [sixth-band primitive](sixth-band-primitive-agent60.md)). The leading order-seven contribution for equal hole phases is obtained by expanding (1−z+...+z^6)^2(1+z^7)^(M−3). If η(t)=1 its scalar magnitude divided by B0 is the absolute value of
(M−2)[a(a−1)/(2L)+b(b−1)/(2(M−1−L))]−42,
where a=u+1,b=7−a. This follows by summing the triangular coefficients of the squared polynomial (or the all-prime scalar formula in A70 section 2). For k=7p−2,7p−1,7p we have (a,b,L)=(6,1,p−1),(7,0,p−1),(1,6,p). The respective expressions are 15(M−2)/(p−1)−42, 21(M−2)/(p−1)−42, 15(M−2)/(M−1−p)−42, each of magnitude >1 since M≥7p,p≥11. If η(t)≠1, the six phases for i=1,...,6 are distinct, and the zero phase has coefficient zero. For u=5 or 0, the middle coefficient at i=u+1 has magnitude 7B0; for u=6 the i=1 coefficient has magnitude 6A0−B0≥5B0. The order-seven Parseval identity gives some conjugate moment of magnitude >B0.

All higher orders supporting such a test are ≥49, and the maximal group exponent is ≥7p. Set U=binom(floor(M/7),floor(L/7)). The coefficient bound of A69, C_Q(D)≤min(Q,D+1)binom(n/Q−2,floor(D/Q)) (quotient-one convention D+1), increasing-half monotonicity and reduced size bound the sum of higher support plus doubled comparator by n²U. This is the same bound as the seventh-root resonance proof in the primitive theorem. Vandermonde gives
B0/U≥binom(R,S), R=M−3−floor(M/7), S=L−1−floor(L/7).
We have S,R−S≥8 and R−7≥M/2. Hence B0/U≥(M/2)^8/40320>49M²=n² for M≥77. The leading signal strictly dominates, contradicting uniformity. This argument excludes the entire nonzero t_H branch, independently of active deletion rank.

## 2. Zero complementary target, β≠0

Now t_H=0, b_A≠0. If A=C_p use the earlier all-size exclusions already used in A87 fifth-band-deep section 5: A67 composite-exponent-complete-agent67.md blob 9a9f4af25f7d4175235ba5baed9231f7c1d0b2d8, A22 elementary-primary-complement-agent22.md blob 67f19498b18c02c2c4643530255d9c02a123cce2, A84 higher-semiprime-singleton-agent84.md blob 7c0f3b6a7acaee410de9e538cdb0071cf7f6d4cf. These cover composite H exponent, elementary prime exponent rank≥2 (necessary p²≤q−2 impossible since q<p), and rank-one H with k≥2p.

Suppose A≠C_p. The projected raw congruence U(x,w)≡0 modp in [sixth-band mass](sixth-band-mass-agent60.md) did not require b_H≠0. Choose w of prime order q|H, so 7≤q<p. If β,τ independent, choose a multiple i of q in (2p,3p], necessarily a p-unit. With x=τ/i the active equation forces i'≡i modp,j'≡0 modp. Exactly one eligible row occurs, because its step is pq≥7p. At most five j slots are possible; positive count (j=0), contradiction. Therefore τ=Tβ.

If r=p−1, sum U(Xβ,w) over X to get S=Σ_{q|i≤k,p∤i}(k−i+1) divisible by p. For q≥11, M0=floor(k/q)<p−1, no singular rows; S≡−q M0(M0+1)/2 modp, nonzero. For q=7, M0=p−1, each row count in U has oscillation ≤1 as X varies, so U's oscillation ≤p−1. Since U values are p-divisible, they are all equal and S is divisible by p². But S=7p(p−1)/2, impossible.

For 1≤r≤p−2 define P=L'_r(T), V=L'_(p−2−r)(p−1−T), using the unit-row triangle and reflected periodization in [primitive theorem](sixth-band-primitive-agent60.md). The positive active correction modulo constants is α(c(m)P+d(m)V), where c=(m−9)(m⁴−18m³+133m²−468m+892)/720, d=(m⁴−20m³+155m²−580m+1044)/120, α=|A/pA|/p, m=n/p. The formula is exact by character orthogonality (all mixed active layers absent). Both coefficients exceed m² for m≥49, by expansion at 49. Since m≥7p, even the smaller exceeds 25p², the entire raw triangle bound. The endpoint contrast at X=0,1 is r−2T times c if T≤r, or 2T−p−r times d up to sign if T>r. Thus centering is forced. For centered T≤r, P at X=1/2 is its endpoint mean r/2, but V is strictly positive and its endpoints zero, by the literal equation i+2j=p−2−r. For centered T>r, V equals its endpoint mean and P is positive while its endpoints vanish. The correction midpoint deviation exceeds 25p², contradiction. At r=p periodize with remainder zero: correction is −α c(m)V0, V0=L'_(p−2)(p−1−T), whose total (p−2)(p−1)/2 is not divisible by p, so its integer oscillation is at least one. Again impossible.

## 3. Zero complementary target, β=0

Since b_A≠0, A≠C_p. For τ≠0 use the projected U_a≡0 modp from [deep theorem](sixth-band-deep-agent60.md) section 1. At w of prime order q≥7 in H, rows i=q and 2q are unique in their p-residues (step pq≥7p) and their raw counts k−q+1,k−2q+1 differ by q modp. Contradiction.

Now τ=0. The high-rank bound in the deep theorem section 2 applies without any b_H≠0 assumption, so |A|≤p². Since b_A≠0 and β=0, only cyclic A=C_(p²) is possible. Normalize b_A=p,t_A=pT. For r≥p−2 the same pure scalar F dominates raw: m≥7p, C≥p²/4, B1/C≤4+4/(p−2), so gap m−5−6B1/C>1. The first two signed pairs are nonpositive and last pair has magnitude ≥(m−4)^4 C/720>25p². Mixed terms absent. Thus r≤p−3.

At w=0 all nonzero active projections are allowed. The raw singular vector from the deep theorem equals
15+Σ_{s=1..6}[(T−sy modp)≤r].
Its first two moments modulo p give
(147/60)(r+1)(T−r/2)=0,
(5369/3600)Σ_{j=0..r}(T−j)^2=0.
As p≥11, the first centers T=r/2 modp. The second becomes a nonzero factor times (r+1)r(r+2)/12 unless p divides 5369=7·13·59. All r in [1,p−3] make this product nonzero modp. For p=59 the finite literal test finds no constant vector on y≠0. For p=13, q|H prime must be 7 or 11. At w of order q, all projection-zero lifts v=pz have equal raw counts (positive active layers factor through E). Summing those counts gives the unit raw mass Σ_{q|i≤k,p∤i}(k−i+1) divisible by p, since singular-row kernels are p-divisible. The exact finite possibilities satisfying this are (p,r,T,q)=(13,2,1,7),(13,4,2,11). The literal raw counts at z=0,2 are respectively 37,32 and 23,22, contradictions. All these finite arithmetic statements, including no constant vector at p59, the two mass survivors and the witnesses, are verified by six axiom-free Lean declarations in [SixthBandZeroComplement60.lean](../sims/SixthBandZeroComplement60.lean).

Thus b_H=0 is impossible for every active component. Only the rank 1/2 elementary zero-active-data branch with b_H≠0 remains for p≥7; p=5 has separate positive-order layers. Theorem is author-level, with independent review and scoped priority pending. No new original-problem count.
