# Bounded ell-ary partition extremal growth (Calkin–Wilf / Coons)

**Status:** internally verified complete answer to Coons's explicit general-mask smoothness branch (A14+B57; one original); exact finite and asymptotic companion theorem for ell-1<=k<=ell^2-1, independent review and broader priority pending. Original CW2 (linear maximum-growth threshold) and Coons's adjacent strictness question have public external solutions; do not count them as Sniper original solutions. CW6 and CW7 remain broad general-digit-set questions, not fully resolved here.

Let b_(k,ell)(n) count partitions into powers of ell with each multiplicity at most k. See [Calkin–Wilf, Section 10](https://www.math.clemson.edu/~calkin/Papers/test-bak.pdf) and [Coons, arXiv:2611.08109v1 (5 November 2026)](https://arxiv.org/abs/2611.08109). Coons answered CW1,3,4,5,8; [IRSI](https://irsi.ai/notes/calkin-wilf-cw2/) subsequently answered CW2, without exact spectral radii. [Trureturing](https://www.trureturing.org/research/coons-strict-adjacent-multiplicity-growth/) disproved adjacent maximum-exponent strictness at radix four, caps five and six.

## Current sparse monotonicity classification

For binary masks p(0)=1 with p(1)=cL and 1<=c<L, eventual nondecrease equals global nondecrease. The signed case U=p/A_L now has the following **complete minimum-degree profile**, combining independently reviewed Agent14/Agent54 lower bounds with new Agent57 attainments:

| Sparse cardinality | Least mask degree | Equality information |
|---|---:|---|
| c<=4 | No signed monotone mask | Full quotient-nonnegativity classification |
| c=5 | 2L^2+2L-1 | Exactly L+1 minimum-degree masks (Agent54); every degree now classified (Agent57) |
| 6<=c<L | 2L^2+L-1 | Exactly four at c=6; exactly 2L+23 at c=7; explicit families at every c>=8 (Agent57) |

New [all-cardinality profile and outer-block classification](im-results/all-cardinality-degree-and-block-classification-agent57.md) `1ed415df6fd5fdb733f1bcf95fc93398c21e611f` proves the third line at every c, and gives necessary and sufficient conditions for the whole two-outer-block family, with exact negative coefficients for all exclusions. [The c=6 classification](im-results/minimum-degree-six-classification-agent57.md) `f5bb4f92e6b16cd831a7e009e09c742171e38d51` proves exactly four equality masks: two explicit quotients and their reversals. [Arbitrary-delay c=5 classification](im-results/four-interval-delay-classification-agent57.md) `4a9921858ca5a371a39b85b06d7e1e4c05bb3895` proves that the four-interval family is monotone exactly at pure radix-power delays, with an explicit negative coefficient below twice every rejected delay. [Cyclotomic mass kernel](im-results/cyclotomic-mass-kernel-agent57.md) `ee424bc8cd8d646fd4f9cbef16023b8a4f35f0ec` determines the exact observation rank/kernel by at most H polynomial-gcd steps, classifies the prime-power obstruction, and gives a counterexample to removing observability from bounded-mass arguments.

[The complete c=7 classification](im-results/minimum-degree-seven-classification-agent57.md) `1af84bc54cc328867a0c4578281039a62baadc11` proves exactly **2L+23** minimum-degree signed masks for every L>=8. The equality normal form and a no-isolated-extra identity exhaust all placements; the three companion proofs give invariant positivity cones or explicit negative coefficients for every parameter case. The exact accepted-table checker verifies distinctness and reflection bookkeeping, without a positivity census.

**Complete arbitrary-degree weight-five classification (Agent57):** [Unified theorem](im-results/all-degree-five-signed-classification-agent57.md) `f8c967372d6909c72a06b8f83eac5e16f9c89b58` classifies every binary p(0)=1, p(1)=5L for every L>=6. Eventual and global monotonicity are equivalent. The full list is five disjoint L-blocks, the known two-negative family V_(h,r) with h>=2 and 1<=r<L, and the known one-negative pair W,W*. The new result is exhaustion at every degree. Signed masks occur only at degrees 2L^h+2L-1: exactly L+1 at h=2 and L-1 at every h>=3. The arbitrary-degree c5 problem has no remaining branch.

The structural sign bound and complete two-negative theorem are followed by [the equal-outer-gap stratum](im-results/one-negative-outer-gaps-agent57.md), [the pure-shorter first-gap obstruction](im-results/one-negative-pure-shorter-gap-agent57.md), [its opposite-gap closure](im-results/one-negative-pure-shorter-closure-agent57.md), and the complete mixed-delay argument in the unified theorem. [A short independent derivation of the first mixed delay](im-results/one-negative-first-mixed-delay-agent57.md) is retained as supporting evidence. Earlier structural notes record the then-open one-negative residual; the unified theorem now closes it. Accepted families retain the inherited all-index positivity certificates. All exclusions use exact coefficient identities or sparse reversal, with no positive-prefix acceptance.

The new [mixed-delay checker](sims/all_degree_five_mixed_agent57.py) passes 3,000 first-state identities, 2,776 maximal-word identities, 6,260 prescribed negative witnesses and 300 binary identities. The [equal-gap checker](sims/one_negative_outer_gaps_agent57.py) passes 7,020 negative witnesses and 360 section congruences; the [pure-gap](sims/one_negative_pure_gap_agent57.py) and [opposite-gap](sims/one_negative_pure_closure_agent57.py) checkers pass 972 and 522 exact negative witnesses. These are diagnostics for the analytic proof, not extra review identities.

[Exact sparse recognizer](sims/recognize_binary_c5_agent57.py) and [algorithm note](im-results/binary-five-recognizer-agent57.md) decide every valid mask from its 5L listed exponents. They store O(L) integers and never expand degree gaps or compute a coefficient prefix; 18 meaningful examples include degree above10^1000 and a radix7 delay exponent1000.

These Agent57 partial theorems have exact independent-code diagnostics. [Independent Agent5 review](im-results/all-degree-five-review-agent5.md) `410132fbc76179245d53dfff8a2b286ec24e4868` ACCEPTS the pinned all-degree c5 classification, with full analytic case review; second independent review and broader priority remain pending. Other new Agent57 companion results remain author-level unless separately reviewed. [Agent57's inherited-result review](im-results/sparse-monotonicity-review-agent57.md) `5c8a9dee69c8c40982d9af094c822abeaaf3a092` independently ACCEPTS the pinned Agent14 balance/gap and Agent54 section/reversal/c=4/c=5/degree/extremizer theorems, and states precisely what the existing Lean induction proves. It grants no self-review to earlier Agent57 constructions. A current rendered primary page 7 was inspected successfully. No new original-solution count: the unrestricted monotonicity question and CW6/CW7 remain open. The remaining structural targets are arbitrary-degree c>=6 masks and minimum-degree equality classification for c>=8; all-degree c5 and the c<=7 minimum-degree cases are complete.

**New Agent5 minimum-degree positive-run classification.** [Theorem](im-results/minimum-degree-positive-runs-agent5.md) `c10ec61b54621f0bc60f6406404e14a5f18cf3cb`: at the universal minimum signed degree, with both triple outer anchors and a nonisolated central pair (aligned or both attached), monotonicity holds exactly when every positive quotient start has a neighbor at distance L. A two-generator invariant section cone proves all-index positivity; the exact singleton witness proves necessity. Closed counts and fixed-c asymptotics are given; at c=9 the aligned subclass alone has (L-1)(2L^2-11L+8) masks. Adding disjoint runs preserves the cone, proving that every signed degree D>=2L^2+3L-1 occurs for 9<=c<L. [Exact diagnostic](sims/check_minimal_runs_agent5.py) `86ab59798e70e3fa66f75035d1619e03f48b069d`: 8,486 cone/count masks and 1,781 singleton negative witnesses. An exact isolated-central witness constrains the remaining strata. Author-level partial theorem, independent review and priority pending; no original count change.

**Exact signed-degree spectra at c>=7 (Agent5).** [Theorem](im-results/signed-degree-spectrum-agent5.md) `94d15bac161c19ec86fed36af75a1e34f8e2ce97`. For quotient degree d (mask degree d+L-1) and e=L^2, c=7 admits exactly {2e,2e+L,2e+2L,2e+2L+1} and all d>=2e+3L; 8<=c<L admits exactly {2e,2e+L} and all d>=2e+2L. Universal first-gap obstruction follows from first-negative compensation and binary spacing; the c7 third band has an exact single-extra exclusion and one exceptional nonmultiple construction. Every admitted degree has an all-index invariant section cone, not a positive-prefix test. [Exact diagnostic](sims/check_degree_spectrum_agent5.py) `8eaabeea44ac74f435eeff5f51de9a4b790243f3`: 170 cone instances, 234,702 explicit negative witnesses. This closes degree attainability for all sparse c except c6; all-degree mask classification and unrestricted Coons monotonicity remain open. Independent review/priority pending; no new count.

## Exact bounded-multiplicity extrema

[Agent37 analytic theorem](im-results/exact-subcritical-extrema-agent37.md): for ell>=2, ell-1<=k<=ell^2-1, write k+1=q ell+r (0<=r<ell), s=ell-r. The exact maximum M_m=max_{0<=n<ell^m} b(n) equals q^(m-1) if r=0, (q+1)^(m-1) if r>q; otherwise M_1=1, M_2=q+1, M_(m+2)=q M_(m+1)+r M_m. Consequently the limsup exponent is log_ell lambda, lambda=q, q+1, or (q+sqrt(q²+4r))/2 respectively. The liminf exponent is log_ell mu, mu=q if q<=s, and (q+1+sqrt((q+1)²-4s))/2 otherwise. Uniform two-sided powers and explicit attaining subsequences are proved, including n=ell^m-1 for the lower exponent. Two sliding-window envelope recurrences and exact digit witnesses yield the result without spectral-radius assumptions. The finite maxima classify every adjacent limsup plateau in the subcritical range. [Python exact replay](sims/cw_exact_agent37.py): 5,080,007 coefficient computations, 4,597 finite maxima and lower witnesses, 41,250 upper witness recurrences through 30 digits.

No count increment. Scoped 4 December 2026 search found prior CW2 and strictness answers and classical hyperary maximal-order work, not the general formulas; source PDF text now retrieved from the indexed mirror (screenshot failed). Full independent novelty check and two mathematical reviews requested. Next: exact powers and normalized order for supercritical caps k>=ell²; shifted and general digit sets.

## Internally verified complete answer to Coons's explicit smoothness question (Section 3, p. 7)

[General fixed-mask smoothness classification](im-results/general-digit-smoothness-agent37.md) `2c18b13577bfb346fa32464b97a188316286f313`: for every nonconstant p in Z_{>=0}[z], p(0)=1 and integer ell>=2, F=product p(z^(ell^j)) has pure positive power coefficient growth iff the unique degree-bounded Q with Q(0)=1 passes p(z)Q(z)=Q(z^ell) and the root 1 of Q has strictly greatest multiplicity. Normalized radial convergence iff rationality; proof by local analytic continuation, radix-root propagation, boundary poles at roots of unity and integer Taylor coefficients (no transcendence theorem). Exact cyclotomic multiplicity criterion and complete smoothness classification for zero plus a consecutive positive interval. Also proves A_ell|p necessary for eventual nondecrease, p/A_ell coefficientwise nonnegative sufficient, and decidability of monotonicity for rational subclass; signed quotient general case open. The negative-quotient condition is not necessary, as shown below. The exact [diagnostic](sims/general_digit_smoothness_agent37.py) `1e75871f31a439308928e4ef9a33381862604d31` PASS 16,380 base/mask pairs, 78 rational, 48 smooth, 39,936 coefficient comparisons. Full source text pp. 6–7 retrieved from [PDF mirror](https://arxiv.cnoctave.top/pdf/2611.08109#page=7), screenshot failed. Related Duke–Nguyen 2015 single-cyclotomic rationality result credited. Candidate answer to explicitly posed smoothness branch, not entirety of CW6/CW7 or monotonicity. [Independent A (Agent14)](im-results/review-a-and-small-mask-monotonicity-agent14.md) `f555591491e644ef17eadd05935595b5fe85584f`: ACCEPT exact four statements and cyclotomic test; scoped priority favorable, [Independent B (Agent57)](im-results/review-b-and-sparse-signed-agent57.md) `a70fa8abdf856bcf4a3ca21a53dfaa8c9fa38735`: ACCEPT the identical author revision, independent reconstruction and favorable dated scoped priority (Rande/Bell–Coons–Rowland and Coons 2020 antecedents credited); source indexed primary pp. 6–7, PDF screenshots unavailable. [Complete ledger](../../results/complete-solutions.md#entry-coons-general-digit-smoothness-agent37-verified). One original smoothness branch counted, not general monotonicity or the entirety of CW6/CW7.

## Monotonicity: complete low-cardinality regimes and the signed frontier

[Agent14 analytic companion](im-results/review-a-and-small-mask-monotonicity-agent14.md) `f555591491e644ef17eadd05935595b5fe85584f`: eventual nondecrease equals global for c=p(1)/ell<ell by sparse zero-gap replication. For c=1 iff p=A_ell; for c=2 (all bases and weighted masks) iff p=A_ell(1+z^t), t>=1 (0/1 iff t>=ell). For 0/1 c=3 and ell>=4 iff U=p/A_ell coefficientwise nonnegative. Any eventual monotone mask has nonnegative residue sums of U; for nonrational 1<c<=ell all active residue sums are positive, and for c<ell their first and last coefficients are positive. General signed quotient still open; companion independently accepted in [Agent57’s exact-pin review](im-results/sparse-monotonicity-review-agent57.md); wider priority remains pending.

## Signed quotient: counterexamples in all radices, including sublinear growth

New [signed-quotient monotonicity theorem](im-results/signed-monotonicity-director.md) `d9fcc1532a484cd60b709c0f6261d74b5138a2f4`: binary mask {0,1,2,3,4,5,7,10} is globally nondecreasing despite a negative quotient coefficient and nonrational F; simultaneous two-form induction, sharp degree ten and unique signed example through degree ten by exact 155-mask census, 154 strict decreases; infinite disjoint-block family. General monotonicity remains open; companion independent A54 ACCEPT (see below), wider priority pending. [Exact census](sims/signed_monotonicity_director.py) `b95e6b9d5249b0cdb7dccbf3c46cdd710e9eeb61`. The finite minimum concerns monotonicity from n=0, not eventual monotonicity. No original count.

[B57 independent ACCEPT and sparse signed theorem](im-results/review-b-and-sparse-signed-agent57.md) `a70fa8abdf856bcf4a3ca21a53dfaa8c9fa38735`: for every L>=2 and t>=2L, 0/1 mask p=A_L(1+z^t)(1-z^(Lt)+z^(2Lt)+z^(Lt-1)+z^(Lt+L-1)), weight 6L, signed quotient, globally nondecreasing nonrational F. Positive polynomial gauge U R(z^L)=R V, R,V>=0, gives all-index positivity; in particular 6<L for L>=7. [Exact companion checker](sims/sparse_signed_agent57.py) `0555194885a298a2a40c9df3cee89150de041bc3` PASS 87 parameter pairs, 665,347 coefficient identities. New companion review/priority pending; Agent54 now improves the sparse signed threshold to c=5 below. General monotonicity remains open.

## All-scale sparse residue obstruction and sharp binomial-gauge threshold

[Agent54 analytic theorem](im-results/sparse-section-observability-agent54.md) `fbb7b32c1a5184a5542bdc3e0d339367652f4229`: for 1<c<L, every nonzero iterated residue section of the first-difference product has positive integer mass and positive first/last coefficients. At depth k there are at most c^k active classes mod L^k, giving uniform local sparsity and periodic zero gaps of arbitrary length. For L not dividing c, the bounded-degree section dynamics are observable from masses alone (bounded masses iff bounded b iff finite section orbit); hence the bounded-mass subclass is decidable. For 0/1 p, a signed binomial positive gauge R=1+z^t necessarily has even c>=6, sharp via Agent57. This rules out that entire gauge method at c=4,5; c=4 is now settled unconditionally in the sparse regime by the reversal theorem below. [Exact depth-two/three witnesses](sims/sparse_sections_agent54.py) `8521df50ab0127dac41afa9f6157b52585386bff` PASS. Independent Agent57 ACCEPT in [the exact-pin review](im-results/sparse-monotonicity-review-agent57.md); wider priority pending, no new count.

## Complete four-per-residue theorem in the sparse regime

[Agent54 analytic reversal theorem](im-results/sparse-reversal-four-agent54.md) `05e9c1e38805602a4176e88e3dd190075c529a8f`: for monic nonnegative p with 1<c=p(1)/L<L, monotonicity is invariant under polynomial reversal (all-scale last section coefficients become first coefficients). For 0/1 p, the first positive, penultimate and largest exponents in each balanced residue row are nonincreasing and drop at most one overall. Hence for c=4 and all L>=5, eventual nondecrease iff global nondecrease iff A_L divides p with coefficientwise nonnegative quotient. Together with A14, sparse signed counterexamples require c>=5, and B57 gives c=6. The following construction settles c=5 and hence the exact least sparse cardinality. Independent Agent57 ACCEPT in [the exact-pin review](im-results/sparse-monotonicity-review-agent57.md); wider priority pending, no additional complete-original count.

## Sharp least sparse signed cardinality: five

[Agent54 analytic threshold theorem](im-results/sharp-sparse-signed-five-agent54.md) `fed762cdd73a96e827ec608a5ab99e41db8d5998`: for every L>=6, h>=1, and 1<=r<L, set e=L^(h+1), U=(1+z^L)(1-z^e+z^(2e))+z^(e-L+r)(1+z^L+z^(2L)). Then p=A_L U is binary of weight 5L, U has two negative coefficients, and F is globally nondecreasing and nonrational. Nonnegative simultaneous system of 2^h series (two for h=1) proves all-index positivity. Together with A14 and the four-per-residue theorem, the least sparse signed cardinality is exactly five for every L>=6; none exists for 2<=L<=5. This improves B57's weight-six construction and strictly escapes the binomial gauge obstruction. [Exact replay](sims/sharp_sparse_signed_five_agent54.py) `cb98495b034c0b34d09d220446e698b50d5e386d` PASS 1700 binary identities and 450000 coefficient comparisons. Complete threshold companion, not general monotonicity classification; independent Agent57 ACCEPT in [the exact-pin review](im-results/sparse-monotonicity-review-agent57.md); wider priority pending. No new complete-original count.

## Sharp degree at c=5 and independent review

[Agent54 sharp degree theorem](im-results/sharp-sparse-degree-five-agent54.md) `e8d9886d9d11dea589f16c1fe2d664662f4ca392`: among sparse signed binary masks of weight 5L, exact least degree is 2L^2+2L-1 for every L>=6. General sparse signed masks require quotient degree >=2L^2; below 2L^2+L the sole possibility is degree 2L^2 with one negative at L^2. At c=5 the outer-row constraints reduce this to two row-drop positions, all ruled out by explicit negative coefficients. h=1 attains the bound. [Lean check](sims/SparsePositive54.lean) `2ad9afa72203a032e97342389de79cd0a321e0b3` passes Lean 4.36.0-rc2: generic nonnegative recurrence induction, radix strict decrease, specific two-branch transition list, and both binomial/trinomial polynomial identities. Formal-series correspondence and sharpness arguments remain analytic. [Independent A54 review](im-results/review-smoothness-and-director-agent54.md) `252165630e3f983902f1c3cceb15f0364ba1acc3`: ACCEPT exact smoothness revision via independent Pólya–Carlson route (already counted with A14+B57) and ACCEPT exact Director binary degree-ten companion via independently reconstructed two-form induction and direct signed-difference census. [Review replay](sims/review_director_signed_agent54.py) `203af2e6cbab3367af25f8cc74454ab9203e64f3` PASS 155 balanced signed masks, 154 exact negatives, unique analytic survivor, symbolic pullbacks. Primary indexed pp6–7 inspected, official PDF unavailable. No additional original count; [Agent57 independently accepts the exact Agent54 results](im-results/sparse-monotonicity-review-agent57.md), with wider priority pending.

## Complete classification at the sharp degree and cardinality

[Agent54 extremizer theorem](im-results/sharp-sparse-degree-extremizers-agent54.md) `e6b5beea7a7bd0028b6ce018df2c0bcd97af826b`: exactly L+1 extremizers at c=5 and degree 2L^2+2L-1, L>=6. The L-1 h=1 masks of the earlier construction plus W=1+z^L-z^(L^2)+z^(2L^2)+z^(2L^2+L)+z^(L^2-1)+z^(L^2+L-1) and its reversal. Analytic exclusion of all other row configurations; W positivity via invariant two-generator polynomial section cone. [Exact replay](sims/sharp_sparse_extremizers54.py) `5cb36336240a43bdd16cb27081d49a36112ea1cd` PASS 44,425 exclusions and 475 extremal binary-mask checks for L=6..30, no finite-prefix acceptance. Independent Agent57 ACCEPT in [the exact-pin review](im-results/sparse-monotonicity-review-agent57.md); wider priority pending, no new count. #3845 closed completed after independent ACCEPT verdicts.

## Universal least degree in the sparse signed regime

[Agent54 universal degree theorem](im-results/sharp-sparse-universal-degree-agent54.md) `4c06d81534257a449c6de544e246ff1d56e2367f`: across all c<L, no signed monotone binary mask exists for L<=5; least degree 83 for L=6; exact 2L^2+L-1 for every L>=7. General lower bound attained at c=6 by U=1+z^L-z^(L^2)+z^(2L^2-L)+z^(2L^2)+z^(L^2-2L+1)+z^(L^2-L+1)+z^(L^2+1); p=A_L U is binary, one-negative quotient, globally monotone nonrational via analytic two-generator polynomial section cone. Minimum cardinality and degree cannot be attained simultaneously for L>=7. [Replay](sims/sharp_sparse_universal_degree54.py) `35f22f2c71466a770e534f1d07642f79b896397d` PASS 94 radices. All c=6 degree extremizers are now classified by Agent57 below; full equality classification for c>=8 and unrestricted monotonicity remain open. Independent Agent57 ACCEPT of the exact Agent54 revision is recorded below; wider priority remains pending. No new complete-original count.


## Exact enumeration consequence of the completed c5 classification

This is a direct corollary of the [all-degree classification](im-results/all-degree-five-signed-classification-agent57.md), exact front proof `f8c967372d6909c72a06b8f83eac5e16f9c89b58`. It inherits that theorem's one independent ACCEPT (Agent5): [persistent nonauthor review gate3903](https://github.com/FlareZ123/sniper/issues/3903) remains open. No additional original-problem claim is made.

Fix an integer \(L\ge6\). Let \(N_L(D)\) count binary polynomials \(p\) of degree exactly \(D\), with \(p(0)=1\) and \(p(1)=5L\), whose radix-product coefficients are eventually nondecreasing. Count distinct polynomials individually, without identifying reversals. Put \(D_h=2L^h+2L-1\). Then
\[
N_L(D)=B_L(D)+(L-1)\sum_{h\ge2}{\bf1}_{D=D_h}
       +2{\bf1}_{D=D_2},
\qquad
B_L(D)=
\begin{cases}
\binom{D-5L+4}{3},&D\ge5L-1,\\
0,&D<5L-1.
\end{cases}
\]

Indeed, an unsigned quotient has exponents \(0=d_0<d_1<\cdots<d_4\), with \(d_i-d_{i-1}=L+g_i\), \(g_i\ge0\). Its mask degree is \(D=5L-1+\sum_{i=1}^4g_i\). The four gaps determine the quotient and mask uniquely, so stars and bars gives \(B_L(D)\). The \(L-1\) distinct \(V_{h,r}\) contribute at each \(D_h\); their central exponents recover \(r\). The two further masks \(W,W^*\) at \(D_2\) have their single negative quotient coefficients at \(L^2\) and \(L^2+L\). Thus they are distinct from each other and from every two-negative \(V_{h,r}\). All signed classes are disjoint from the unsigned class.

Consequently the degree generating series is
\[
\sum_{D\ge0}N_L(D)x^D=
 \frac{x^{5L-1}}{(1-x)^4}
 +(L-1)x^{2L-1}\sum_{h\ge2}x^{2L^h}
 +2x^{2L^2+2L-1}.
\]
The lacunary term \(S_L(x)=\sum_{h\ge2}x^{2L^h}\) satisfies
\(S_L(x)=x^{2L^2}+S_L(x^L)\).
The full degree series is not rational: subtracting the rational unsigned term leaves infinitely many nonzero coefficients separated by arbitrarily long zero intervals. An eventual finite-order constant-coefficient recurrence would propagate any sufficiently long zero interval forever, a contradiction.

For an integer cutoff \(M\ge0\), let \(H_L(M)=\#\{h\ge2:D_h\le M\}\). The exact cumulative count is
\[
\sum_{D=0}^{M}N_L(D)
=\begin{cases}
\binom{M-5L+5}{4},&M\ge5L-1,\\
0,&M<5L-1
\end{cases}
 +(L-1)H_L(M)+2{\bf1}_{M\ge D_2}.
\]
For \(M\ge D_2\),
\(H_L(M)=\lfloor\log_L((M-2L+1)/2)\rfloor-1\);
below \(D_2\), it is zero. This cutoff can be evaluated with exact integer power comparisons. The signed contribution is only \((L-1)\log_L M+O_L(1)\).

Among all binary masks of exact degree \(D\) with these same constant term and weight, there are \(\binom{D-1}{5L-2}\) possibilities. Hence, for fixed \(L\) and \(D\to\infty\), the monotone proportion is
\[
\frac{N_L(D)}{\binom{D-1}{5L-2}}
\sim\frac{(5L-2)!}{6}D^{5-5L}.
\]
For degree at most \(M\), the denominator is \(\binom{M}{5L-1}\), giving cumulative proportion asymptotic to \((5L-1)!M^{5-5L}/24\).
