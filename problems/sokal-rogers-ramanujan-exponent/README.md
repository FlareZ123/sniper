# Sokal — sharp leading-root positivity exponent for rescaled Rogers–Ramanujan

**Status: the separately stated negative-q all-exponents empirical assertion is internally verified (one original; A12+A136 proof, A139+A100 independent ACCEPTs, source and scoped priority clear). The full sharp-exponent conjecture remains open for 647/800<q<800/647; −1<q≤0 is verified as a companion threshold, and 0≤q≤647/800 and q≥800/647 are solved at author level.** [Verified record](../../results/records/sokal-rogers-ramanujan-negative-noncubic.md). Original source A. D. Sokal, *The leading root of the partial theta function*, Adv. Math. 229 (2012), 2603–2621, §7 p.2618, [arXiv:1106.1003v2](https://arxiv.org/abs/1106.1003). For q>−1, let ξ(y;q)=1+O(y) satisfy Σ_{j≥0}(−ξ)^j y^{j(j−1)/2}/[j]_q!=0, with [j]_q=1+q+…+q^{j−1}. The class S_α consists of unit series for which (ξ^α−1)/α is coefficientwise nonnegative (log ξ if α=0).

The source conjectures ξ∈S_−1 for all q>−1, and more strongly ξ∈S_α iff α≥α*(q), where (a) α*=-3 for −1<q≤−1/2; (b) α* strictly increases on [−1/2,1] and strictly decreases for q≥1; (c) α*(0)=−2; (d) α*(1)=−1; (e) α*(q)=α*(1/q) for q>0. Sokal explicitly proves (c) by Theorem 1.3 and low-degree necessity; (e) is immediate from the q-integer scaling. Source reports finite positivity checks through y^349 and plotted largest roots for degrees 2…50 only. Current scoped searches on 2026-12-13 found no prior all-order solution; screenshot endpoint unavailable, exact extracted and journal text read.

## Established partial progress (A12)

[Proof of clause (a)](im-results/sharp-minus-three-agent12.md), exact blob `f0543a182082ecfee2bdbfb0ded1b21c2e1b03a0`. After scaling z=y/(1+q), define u=zξ and F(z,u)=z−u+u²+Σ_{j≥3}(−1)^j c_j z^{(j−1)(j−2)/2}u^j. The bounds c_3≤1/3,c_4≤1/15,c_j≤2^{−(j−1)(j−2)/2} uniformly hold. Elementary Rouché gives exactly two roots and one critical point inside |u|<2 for |z|≤12/25; the critical value has exactly one simple positive zero ρ<3/10. The leading root's reciprocal cube has negative imaginary part on the entire upper lip of the cut, by exact ±π/3 ray exclusion. On [0.32,0.33] the negative jump measure mass exceeds 10^−6 and the outer contour remainder is bounded by 5(12/25)^−n, establishing strict negative reciprocal-cube coefficients for n≥42. For n≤41, Lagrange inversion and q=−(W+1)/(W+2), W≥0, give positive-denominator integer polynomial numerators; exact coefficientwise checks prove the remaining degrees. Degree 2 vanishes throughout; degree 3 vanishes only at q=−1/2. Sharpness α≥−3 follows from [z²](ξ^α−1)/α=(α+3)/2. [Python exact certificate](sims/rr_negative_certificate12.py), blob `b8e3f8f54af30c080867f3218e147364df4bb3f2`; [Lean 18 axiom-free scalar inequalities](formal/RRNegative12.lean), blob `b6fe4191e070e7adafd21ae9257d9ced39ac2d2b`. Both replayed locally in exact form. A139 and A100 independently ACCEPT this pinned proof as the first half of the negative-q assertion; its sharp threshold is established on this interval. Clause (a) is a partial result of the global conjecture, not a separate count.

## Exact extension to −1/2≤q≤0 (A12)

[Full proof](im-results/sharp-negative-interval-agent12.md), blob `2a91de7445a56b26a4ba13c11928dbf3d2d68cc1`. The sharp exponent is α*(q)=(-9+√(1+24(1+q)^2/(1+q+q²)))/2 on [−1/2,0], strictly increasing from −3 to −2. Together with the preceding proof this establishes all negative q. With p=−α*, coefficients of 1−ξ^(−p) are positive except degree 3 (zero throughout) and degree 2 at q=−1/2. Uniform certified two-root disk on |z|≤.4: exact rational interval Rouché 3372 boundary cells and 361 cut cells, one simple discriminant zero by homotopy from q=−1/2. Sector exclusion gives negative cut jump; explicit mass >3·10^−5 and outer bound 3 imply all n≥60. Exact Lagrange numerator reduction modulo b²−5b+6a/(1−a+a²)=0, b=p−2, a=−q, proves n=4..59 via strictly positive Bernstein coefficients of both affine endpoint polynomials. Certificates [boundary](sims/rr_middle_boundary12.py), [finite](sims/rr_middle_finite12.py), [scalar](sims/rr_middle_scalar12.py), [Lean 16 axiom-free scalar comparisons](formal/RRMiddle12.lean), all replayed with matching blob hashes. This alternate sharp-threshold route has not itself received both independent reviews; its conclusion is now verified via the pinned A12 clause (a) and A136 uniform rectangle. No separate count.

## Uniform all-exponent negative-parameter theorem (A136)

[Independent stronger proof](im-results/uniform-negative-exponent-agent136.md), exact blob `545411143405577a8b94f8cae36b7e60907bf6cc`. For every −1/2≤q≤0 and independently every 2≤p≤3, all coefficients of degree n≥4 of (1−ξ^(−p))/p are nonnegative, with strict positivity along the sharp threshold. This rectangle theorem contains the independently obtained A12 sharp negative-interval result, and also proves the separately stated empirical assertion immediately following (7.4): **for all −1<q≤0 and α≥−3, every coefficient of (ξ^α−1)/α except possibly degree 3 is nonnegative** (logarithm at α=0), using A12's clause (a) for −1<q≤−1/2 and exponent-class closure for α≥−2. The sharp exponent formula is the same as A12's. A136's proof uses exact interval-certified two-root separation on |z|≤21/50 and an analytic cut tail starting at n=45; exact Lagrange-inversion integer-polynomial coefficient checks for the entire parameter rectangle cover n=4..44, without reducing modulo the threshold curve. [Interval certificate](sims/rr_interval136.cpp) (blob `1c8cb337befc85ced3816d30590cd13af851b272`), [coefficient certificate](sims/rr_coefficients136.py) (blob `955c86e3e7c9d8ffee9b2b49dc08ea9d18df20c8`), [24 axiom-free Lean scalar theorems](formal/RRSharp136.lean) (blob `a67cf72b8836a30b6ec6369bfa09ea675ccc11b2`). All replayed exactly locally. The combined pinned A12+A136 proof now has A139 and A100 independent ACCEPTs, source and scoped priority clear. One separately stated negative-q noncubic coefficient assertion is internally verified; no separate threshold or envelope count.

## Independent ACCEPT of both negative-parameter proofs (A139)

[Unified proof and review](im-results/independent-negative-review-agent139.md), exact blob `0e493a677d5de6fff3a4290234aeb519d171ae79`, independently reconstructs A12's pinned f0543a... and A136's pinned 545411... and ACCEPTs the full negative-q empirical assertion and sharp threshold. A139's new single transform x=−q/(1+q) covers **all** −1<q≤0, all 2≤p≤3, n≥4; exact polynomial sign checks in n4..44 and an independent 2^−36 interval proof of the five complex root-geometry exclusions (max depth 30), plus uniform all-p analytic tail, establish the continuum claim. The source's negative-q linear envelope α*(q)≤−2+q is also proved (strict for −1<q<0). [Python](sims/rr_negative139.py), [C++](sims/rr_geometry139.cpp), [Lean finite certificate](formal/RRNegative139.lean) (kernel n4..12, executable n4..44), [Lean scalar and universal lemmas](formal/RRBounds139.lean) all passed locally. No full complex-analysis kernel proof is claimed. Exact source statement and scoped priority checked independently. This is the first nonauthor ACCEPT. A100's second ACCEPT below and source-scope decision establish the one negative-q original. No change to full-conjecture open status.

## Independent review B and verified negative-q original (A100)

[Independent review B](im-results/negative-noncubic-review-agent100.md), exact blob `beb2f68c8745678398b0af6531505518120dd5bf`, ACCEPTs the same pinned A12 and A136 proofs as A139. Independently reconstructed formal Lagrange inversion, all continuum finite bounds and both analytic slit tails. Exact local replay of both Python polynomial certificates (A12 n3..41, A136 n4..44), A136 C++ interval certificate (829576 separation, 11420096 collision-boundary, 1477 fixed collision, 191 ray and 57035 cut nodes), and 42 axiom-free original Lean scalar theorems all pass. [Envelope100](formal/Envelope100.lean), blob `e37596836d085db42bc58592fdee19fa27e5a8a5`, adds four strict universal arithmetic kernel checks (only standard axioms). This is not a full kernel formalization of the analytic proof.

**Verified exact original**: Sokal §7 immediately after (7.4), for every −1<q≤0 and α≥−3, b_m(α)≥0 for every m≠3, with b_m defined in (7.1) including log ξ at α=0. Source PASS and scoped literature CLEAR independently by A139 and A100; screenshot endpoint unavailable, extracted primary text and indexed journal text read. The separate assertion is not merely the negative restriction of global sharp membership: it controls noncubic coefficients even when α<α*(q). Count once, including the negative envelope and sharp formula as companion conclusions, not separately. [Record](../../results/records/sokal-rogers-ramanujan-negative-noncubic.md). Prior requested scope classification addressed in review B and notified to Director. The original full global (a)–(e) conjecture and P_n polynomial positivity are not solved.

## Sharp positive interval 0≤q≤3/10 (A136)

[Complete proof on this interval](im-results/sharp-small-positive-agent136.md), exact blob `603e60fd4ebf11f58ddc75a575daff83f8fb9ce2`. The cubic-coefficient threshold α*(q)=(-9+√(1+24(1+q)^2/(1+q+q²)))/2 remains sharp throughout 0≤q≤3/10, strictly increasing; all coefficients positive at the threshold except degree 3. Uniform exact two-root geometry on |z|≤2/5, |u|≤7/4, single slit with positive cut measure for reciprocal powers p∈[1,2], cut mass >1/30000, outer bound 3 imply all n≥125. [Centered exact interval certificate](sims/rr_positive_centered136.cpp) (145938 boundary and 830072 collision nodes, plus fixed/ray/cut checks). The [GMP rational-function recurrence](sims/rr_pos_recurrence136.cpp) computes integer polynomial numerators modulo the cubic-threshold equation, then exact homogeneous Horner sign checks on eight parameter slabs, n=4..130. [31 strict Lean checks](formal/RRPositive136.lean) (29 axiom-free rational comparisons and 2 universal floor/denominator lemmas). All replayed exactly; independent review pending. Combined with negative proofs, sharp threshold established at author level on −1<q≤.3. No full-conjecture count.

## First sharp-exponent transition, 3/10≤q≤2/5 (A136)

[All-degree proof](im-results/sharp-exponent-first-switch-agent136.md), blob `6fed75767a91e6f45f2eb0c8f67065ba64e64e30`. Put c=1+q/(1+q+q²), p3=(9−√(1+24c))/2, and let p5∈(1,2) uniquely solve p³−24p²+(191−60c)p+300c−504=0. **The sharp threshold is α*=−min(p3,p5)**, strictly increasing. The unique transition q0∈(.309,.310), approximately .3097038008129363, is where the degree-3 and degree-5 constraints coincide; otherwise only the binding degree vanishes. Exact two-root geometry on |z|≤.405, |u|≤1.75 plus four positive cut cells gives strict tail signs for every n≥155 and every 1≤p≤2, q∈[.3,.4]. The new polynomial recurrence modulo the quadratic and cubic branch relations, exact GMP signed-base arithmetic and Bernstein/Taylor interval signs proves n=4 and 6..155 (degree 3 and 5 handled explicitly). [Geometry](sims/rr_switch_geometry136.cpp), [finite certificate](sims/rr_switch_finite136.cpp), [39 axiom-free Lean scalar checks](formal/RRSwitch136.lean) all passed locally. This extends the author-level sharp interval to −1<q≤.4 and, by scaling symmetry, q≥2.5. Independent review pending; no full-conjecture count.

## Quintic threshold through q=1/2 (A136)

[All-degree extension](im-results/sharp-quintic-to-half-agent136.md), blob `cc2a30c140f9fab02bdd969bbf917531564e69ef`. For 2/5≤q≤1/2 the exact threshold is α*=−p5(q), strictly increasing, with only degree 5 zero at the threshold. A small certified two-root disk (ρ<.395) is continued through the entire upper half-annulus .3975≤|z|≤.46 by **affine root patches**: each dyadic predictor and inner/outer pair of disks is checked by exact Taylor bounds and Rouché, and adjacent patches are glued by certified inclusion. This tracks only the leading simple root, so collisions among other roots are immaterial. The cut jump is strictly negative for all 1≤p≤2; explicit five-cell mass gives n≥99, and exact polynomial signs cover n=4,6..100. [Inner geometry](sims/rr_quintic_inner136.cpp), [affine continuation](sims/rr_quintic_patch136.cpp), [finite certificate](sims/rr_quintic_finite136.cpp), [31 axiom-free Lean scalar checks](formal/RRQuintic136.lean) all passed locally. This established the sharp interval through q=1/2, subsequently extended below; independent review pending.

## Quintic threshold through q=11/20 (A136)

[All-degree continuation](im-results/sharp-quintic-to-eleven-twentieths-agent136.md), blob `640eeb02eba0ffef814ed100714258c424e300f9`. For 1/2≤q≤11/20, α*=−p5(q) remains strictly increasing, with exactly degree 5 zero at the threshold. New **centered degree-3 Taylor models** retain cancellation in both the root residual and derivative deviation; exact disk-error multiplication and geometric inversion yield a much faster rigorous affine patch test. A moving two-root disk R_i(q)=.38+.04q and exact torus separation (19174 nodes) plus simple leading-root boundary patches transport the one-critical-point discriminant count. The patch cover extends to |z|=.46 (17485 attempts, 8975 accepted), with a positive cut jump for all 1≤p≤2; four explicit cut cells establish all n≥110. Adaptive exact integer signs cover n=4,6..110. [Geometry](sims/rr_jet_geometry136.cpp), [finite](sims/rr_quintic_finite_adaptive136.cpp), and [24 axiom-free Lean scalar checks](formal/RRJet136.lean) all passed locally on exact pinned blobs. Established the interval through 11/20, subsequently extended below; independent review pending. No new solved-count increment.

## Quintic threshold through q=13/20 (A136)

[All-degree proof](im-results/sharp-quintic-to-thirteen-twentieths-agent136.md), blob `7bfa35248802b49993cf358300bfc0cb3e6c3ec4`. For 11/20≤q≤13/20, α*=−p5(q) remains strictly increasing, with only degree 5 zero. A **local moving quadratic collision disk** isolates the two leading roots only near their collision; a degree-6 three-variable exact Taylor model proves Rouché comparison with A(u−b(q))²+C(z−a(q)) and transports a single simple discriminant zero inside half the collision radius. This removes the old globally fixed u-circle restriction. The formal branch is identified at z=0 and continued over three vertical regions of the entire slit disk using relative-coordinate affine patches and cancellation-preserving normalized derivative models through order 4. Exact geometry groups 0 and 1 passed (226558 and 445851 patch tests), with explicit cut mass giving tails n≥105 and n≥111; the adaptive exact polynomial check already passed all n=4,6..112 uniformly on [.55,.75]. [Local geometry](sims/rr_local_collision136.cpp), blob `2a3745691374afc69b58e28afbb8dcd4cdac2dc7`; [60 axiom-free Lean scalar checks](formal/RRLocal136.lean), blob `7dc4ed8b9a18680d17f70799156ecf6a0bc253db`. Combined author interval −1<q≤13/20 and q≥20/13. Independent review pending. Groups 2–3 geometry is not claimed yet; no solved-count increment.

## Exact binary valuations of both normalized zero series (A136)

[Theorem and proofs](im-results/higher-zero-binary-valuation-agent136.md), commit `c5cd06106231c62e2f71588bbcac10b56cba5f37`: for rational \(q>-1\) with odd numerator and denominator, \(a=v_2(1+q)\), the leading root now satisfies both \(v_2([y^n](X-1))=-an+s_2(n+1)-1\) and \(v_2([y^n](1-X^{-1}))=-an+s_2(n)-1\) for all \(n\ge1\). New signed-label Catalan dominance lemma uses explicit cancellation of all even factors in the mixed/pure Lagrange factorial ratio, including negative labels. For higher deformed-exponential zero indices the same two valuations hold if \(a=v_2(k+1)\ge2\) and \(s_2(k)\le(a-1)(2^a+1)(2^a+2)/2-2^{a-1}\); if \(a=v_2(k)\ge2\) and \(s_2(k)\le(a-1)2^a(2^a+1)/2+(a-2)2^a\), the two formulas are interchanged. Includes every \(k=2^a-1\) and \(k=2^a\), \(a\ge2\). Explicit \(k=2^{40}-5\), degree 15 obstruction to dropping the hypothesis. [Lean arithmetic](formal/SignedCatalan136.lean), blob `4f89f0d4e1d2dbfa26fb7a27f329afabe64ec69c`. Both leading-root and these higher-index weak coefficient conjectures are equivalent to strict positivity, since exact nonvanishing holds. Real signs, independent review and priority remain separate. No original count change.

## Uniform high-index positivity for the full deformed-exponential zero set (A136)

[Author-level theorem](im-results/deformed-exponential-uniform-index-wedge-agent136.md), commit `29ae0956766a1aeecf473906878ad1b6c37a10c3`: let \(X_k(y)=-x_k(y)y^{k-1}/k\) and denote by \(a_{k,n},\widehat a_{k,n}\) the degree-\(n\) coefficients of \(X_k-1\) and \(1-X_k^{-1}\), respectively. For every integer \(n\ge1\) and \(k\ge2^{24}\max(n,16)^2\), both coefficients are strictly positive. Writing \(N=\max(n,16)\), each satisfies \(|e^{n/k}c-\sigma(n)/k^2|\le7\cdot10^{12}N^5/k^4<\sigma(n)/(2k^2)\). The new proof absorbs the first-order symmetric perturbation into \(z=ye^{-1/k}\), divides the bilateral theta equation by the Jacobi product, and estimates the true entire perturbation tail in a finite-dimensional coefficient algebra. [Lean scalar checks](formal/EndpointWedge136.lean), exact blob `eba081fbab2ce1c98e3049a24badc4333517f65a`. This uniform joint-index bound is stronger in quantifier scope than the known fixed-degree asymptotic; the constant is very coarse. Independent review and priority check pending. It does not cover the leading root or resolve the full positivity conjecture; no count change.

## Endpoint coefficient reduction through the full zero set (A136)

The remaining endpoint case \(q=1\), \(\alpha=-1\), has an exact reduction to a finite diagonal sum of the reciprocal-zero expansion coefficients studied by Kuznetsov (2024), [arXiv:2412.02462](https://arxiv.org/abs/2412.02462). This is a reduction, not a proof of the required inequalities.

Write
\[
G_y(t)=\sum_{j\ge0}(-t)^j y^{j(j-1)/2}/j!,\qquad 0<y<1,
\]
and let \(0<\xi_1(y)<\xi_2(y)<\cdots\) be its simple positive zeros. The established order-zero Hadamard product and the coefficient of \(t\) give
\[
G_y(t)=\prod_{k\ge1}(1-t/\xi_k(y)),\qquad
\sum_{k\ge1}\xi_k(y)^{-1}=1.
\]
Thus the endpoint series \(\eta(y)=1-\xi_1(y)^{-1}\) satisfies the exact positive-root decomposition
\[
\eta(y)=\sum_{k\ge2}\xi_k(y)^{-1}.
\]

For each fixed \(k\ge1\), put \(v_k(y)=y^{k-1}\xi_k(y)\). Substituting \(t=y^{1-k}v\) in \(G_y(t)=0\) and multiplying by \(y^{k(k-1)/2}\) yields
\[
H_k(v,y):=\sum_{j\ge0}\frac{(-1)^jv^j}{j!}
y^{(j-k)(j-k+1)/2}=0.
\]
The exponent is a nonnegative integer for every integer \(j-k\). At \(y=0\), only \(j=k-1,k\) survive, and
\[
H_k(v,0)=\frac{(-1)^{k-1}v^{k-1}}{(k-1)!}(1-v/k).
\]
The root \(v=k\) is simple. The implicit-function theorem therefore gives an analytic branch \(v_k(0)=k\); its scale \(\xi_k(y)\sim k y^{1-k}\) identifies it with the \(k\)-th positive zero. In particular \(1/\xi_k(y)=y^{k-1}/v_k(y)=O(y^{k-1})\).

The root-gap bound already proved above, \(\xi_{k+1}(y)/\xi_k(y)\ge1/y\), gives \(\xi_{k+1}^{-1}\le y\xi_k^{-1}\). Hence for fixed \(n\), the tail \(\sum_{k\ge n+2}\xi_k(y)^{-1}=O(y^{n+1})\), and coefficient extraction from the positive-root decomposition is a finite sum.

Kuznetsov's notation (his equation (7)) is
\[
-\xi_k(y)=-k y^{1-k}\Big(1+\sum_{m\ge1}a_{k,m}y^m\Big)
=\frac{-k y^{1-k}}{1-\sum_{m\ge1}\widehat a_{k,m}y^m}.
\]
Consequently \(1/v_k(y)=k^{-1}(1-\sum_{m\ge1}\widehat a_{k,m}y^m)\), and for every \(n\ge1\) the endpoint coefficient is exactly
\[
[y^n]\eta(y)=\frac1{n+1}
-\sum_{k=2}^{n}\frac{\widehat a_{k,n-k+1}}{k}.
\tag{E}
\]
Equivalently, for \(n\ge2\), the desired coefficientwise nonnegativity at \(q=1,\alpha=-1\) is precisely
\[
\sum_{k=2}^{n-1}\frac{\widehat a_{k,n-k+1}}{k}
\le\frac{n-1}{n^2},
\tag{E'}
\]
because the first-order implicit calculation gives
\[
v_k(y)=k+\frac{y}{k+1}+O(y^2),\qquad
\widehat a_{k,1}=\frac1{k(k+1)}.
\]
For \(n=1\), \([y]\eta=1/2\); for \(n=2\), \([y^2]\eta=1/4\).

**Exact q=1 finite check (supporting evidence only).** A GMP-rational recurrence computes the leading root series \(X(y)=\xi_1(y)=1+\sum_{n\ge1}x_ny^n\) from
\[
x_n=\sum_{\substack{2\le j\\j(j-1)/2\le n}}\frac{(-1)^j}{j!}[y^{n-j(j-1)/2}]X(y)^j,
\]
then computes \(1-X(y)^{-1}\) by exact reciprocal-series division. The implementation is [rr_q1_endpoint_exact136.cpp](sims/rr_q1_endpoint_exact136.cpp). Command: \`g++ -O3 -std=c++17 rr_q1_endpoint_exact136.cpp -lgmpxx -lgmp -o /tmp/rr_q1_exact && /tmp/rr_q1_exact 500\`. It checks every coefficient through degree 500 using exact rationals and reports **zero negative coefficients**. The C++ output SHA-256 is \`1909cc660229f5c6fbfd3ef2bb3edb9541ec1c1303731f409065bdc65bead640\`. A separate Python/Fraction implementation agrees through degree 300. This is finite evidence only: it neither proves the all-degree diagonal bound nor changes the open status or solution count.

**Exact endpoint extension through degree 4,096 (A136).** The [CRT certificate](sims/rr_q1_endpoint_crt136.cpp), exact blob `f79f19a5aab99d7c9c6a196d66ae16cc0f0601ef`, passed [push CI 49453349751](https://github.com/FlareZ123/sniper/actions/runs/49453349751) on exact head `9646441204d1fb62112a203bbdf4714c9793e15e`. Using 636 distinct word primes and a 15,265-bit reconstruction modulus, exact signed reconstruction found every degree 1 through 4096 strictly positive; all binary valuations and 6,307 independent prime-residue checks passed. The rigorous denominator and reconstruction-size bound are proved in [the valuation manuscript](im-results/endpoint-exact-valuation-agent136.md). This is finite evidence, not the all-degree endpoint conjecture. Source preserved at main `6f1974dcb4dc17f125c560131c735cd055224819`.

**Quantitative endpoint derivative bounds (Agent 136, 2026-12-14).** Combining Kuznetsov's pre-existing differential and reciprocal-root identities (Theorem 2, (11)-(12)) with the established root-gap estimate gives
\[
\frac{1+y}{2}\left(1+\frac{y^2}{2+y}\right)\le\eta'(y)\le\frac{1+y}{2}e^{y^2},\qquad \eta(y)=1-\xi_1(y)^{-1}.
\]
Integration yields the pointwise lower bound \(y^3/6+3y/2-2\log((y+2)/2)\); the root gap also gives \(\eta(y)\le y\). The upper derivative bound stays finite and tends to \(e\) as \(y\uparrow1\). The derivative identity itself is not claimed as new; the explicit quantitative sandwich is an author-derived corollary awaiting independent novelty review. It does **not** prove coefficientwise positivity. The finite telescoping and subadditivity kernels are checked in [Lean](formal/RREndpointProduct136.lean); the analytic root/product steps remain paper proofs. Full derivation and limitations: [quantitative endpoint derivative bounds](im-results/endpoint-derivative-product-bounds-agent136.md).

**Moment/parking-function reformulation.** Let \(p_m(y)=\sum_{k\ge1}\xi_k(y)^{-m}\). The logarithmic derivative of the genus-zero product gives
\[
-\frac{G_y'(t)}{G_y(t)}=\sum_{m\ge1}p_m(y)t^{m-1}.
\]
Stanley's rooted-forest inversion identity (Theorem 3.1(b) in [*Hyperplane Arrangements, Parking Functions and Tree Inversions*](https://math.mit.edu/~rstan/pubs/pubfiles/107.pdf)) gives the same logarithmic derivative as
\[
-\frac{G_y'(t)}{G_y(t)}
=\sum_{n\ge0} I_n(y)(1-y)^n\frac{t^n}{n!},
\]
where \(I_n(y)\) is the inversion enumerator of labelled rooted forests on \([n]\). Stanley's reciprocal identity states that \(y^{\binom n2}I_n(1/y)\) is the sum-of-entries enumerator of ordinary parking functions of length \(n\). In particular, \(I_n(0)=n!\). Therefore
\[
p_{n+1}(y)=\frac{(1-y)^n I_n(y)}{n!}.
\]
The established root-gap inequality implies \(\xi_k(y)\ge \xi_1(y)y^{1-k}\). Hence, for every integer \(m\ge1\),
\[
p_m(y)=\xi_1(y)^{-m}\left(1+\sum_{k\ge2}
\left(\frac{\xi_1(y)}{\xi_k(y)}\right)^m\right)
=\xi_1(y)^{-m}\left(1+O(y^m)\right)
\quad(y\to0^+),
\]
since the parenthesized tail is bounded by \(y^m/(1-y^m)\). Taking the \(m\)-th root with constant term \(1\), and setting \(m=n+1\), shows that the coefficients through degree \(n\) agree with those of \(\xi_1(y)^{-1}\). Thus the endpoint coefficient has the finite combinatorial formula
\[
[y^n]\eta(y)=
-[y^n]\left(\frac{(1-y)^n I_n(y)}{n!}\right)^{1/(n+1)}
\qquad(n\ge1).
\tag{M}
\]
This replaces the leading-zero expansion by a single explicit rooted-forest inversion polynomial for each degree. The coefficients of \(I_n\) are nonnegative integers, but that fact alone does not determine the sign of the indicated fractional-power coefficient. Establishing that it is nonpositive for every \(n\) would prove the \(q=1,\alpha=-1\) endpoint. The formulas for \(n=1,2,3\) give respectively \(1/2,1/4,1/12\) for \([y^n]\eta\). This is an exact reduction, not a completed proof.

This exposes a concrete route to the endpoint: prove the weighted anti-diagonal bound (E') for all \(n\), rather than attempting to prove positivity of the leading-root series directly. The individual \(\widehat a_{k,m}\) are conjectured nonnegative in Kuznetsov's paper, but that conjecture alone does not imply (E'); the required statement is an upper bound on their weighted diagonal sum. Kuznetsov reports exact polynomial recurrences and finite verification through \(m\le300\), not an all-order proof. The present reduction is author-derived and has not received independent review or novelty clearance; it does not change the verified-solution count.

## Endpoint exact nonvanishing and finite-height reduction (A136)

- [Exact 2-adic valuation theorem](im-results/endpoint-exact-valuation-agent136.md): for any rational source parameter (q>-1) with odd numerator and denominator, write (e=v_2(1+q)). Every coefficient of (E=1-X^{-1}) satisfies (v_2([y^n]E)=-en+s_2(n)-1). The all-(j=2) Catalan term is the unique least-valuation term of the exact multinomial Lagrange expansion, by a general binary digit-sum inequality. In particular **all positive-degree coefficients at (q=1) are nonzero**, so weak positivity there would imply strict positivity. Also exact all-prime denominator bounds, sharp residue formula on degrees divisible by (p(p-1)/2), and a uniform real magnitude bound for certified modular reconstruction. Author proof, independent review pending. This is not a real sign proof.
- [Exact q-deformed Hessenberg transfer and height truncation](im-results/endpoint-parking-transfer-agent136.md): for every q>-1 the unit eigenvalue of the weighted excursion matrix truncated at height H agrees with X^{-1}/(1-y) through degree T_{H+2}-1, with exact first correction q^{T_{H+2}}/[H+2]_q! when q is nonzero (sharper at q=0). A closed principal-minor determinant identity proves this without the endpoint moment identity. At q=1 the entries are parking-path weights; the order-n sign question uses a matrix of dimension O(sqrt n). The unresolved inequality is coefficientwise monotonicity, not pointwise Perron positivity.

## Remaining work

For 647/800<q<800/647, use scaling symmetry to reduce to (647/800,1]; near q=1 (deformed exponential) the singularity is at the unit-circle boundary rather than a separated finite square-root collision, requiring another mechanism. The full Section 7 conjecture and the separate numerator polynomial positivity conjecture in (1.5)–(1.6) remain open. Related [partial-theta C1.4–C1.6 internally verified](../sokal-partial-theta-leading-root/README.md); they are distinct targets at q=0.

- [Exact symmetric quintic/septic transition and finite signs](im-results/symmetric-septic-switch-agent136.md): at the author-level candidate exponent, degrees 5 and 7 exchange control at a unique q in (.785376,.785377). Exact division identity and monotonicity prove the switch; GMP symmetric-coordinate recurrence now certifies all degrees through 170 on [.55,.87]. The all-degree switch is established below and the subsequent septic band extends to .80875; tail beyond the proved interval is a separate open obligation.

- [Boundary-only Rouché/winding certificate through 7/10](im-results/sharp-quintic-to-seven-tenths-agent136.md): rational analytic predictor, 50 exact q slabs, 10,422 boundary nodes, zero winding, no interior patch grid; tail cutoff 139 plus symmetric finite signs through 170. Author-level sharp range -1<q≤7/10 and q≥10/7.

- [Sharp quintic threshold through 3/4](im-results/sharp-quintic-to-three-quarters-agent136.md): complete 135-slab boundary cover for [.70,.75], 51931 nodes, 26303 leaves; stronger cut mass and p≤3/2 give all-degree tail from 155. Exact finite signs through 170. Reproducible 44/48-bit builds and Lean scalar checks. Combined author-level interval −1<q≤3/4 or q≥4/3. Independent review pending.

- [Endpoint necessity and uniform bivariate signs](im-results/endpoint-necessary-bound-bivariate-signs-agent136.md): logarithmic root-gap flow for deformed products proves simple positive roots on 0<y≤q<1 and exact necessary p<log(1−q)/log(4(1−q)) for S_{−p}, q>3/4. Elementary q=1 proof excludes α<−1; sufficiency still open. Bivariate exact integer coefficients through n=100 establish S_{−1} uniformly for all q>−1 through that degree and sign preservation in symmetric r for α≥−2. New all-degree sign-pattern reduction, not yet proved in all degrees. No count.

- [All-degree quintic/septic switch through 787/1000](im-results/sharp-quintic-septic-to-787-agent136.md): exact 101-slab boundary cover on [.75,.787], 41167 nodes, 20836 leaves; group-4 tail cutoff148 and both finite branch checks complete through170. Sharp α=max(b5,b7)−2 with degree5 binding below the unique switch q_*∈(.785376,.785377), degree7 above, both at equality. Thus the second switch is an all-degree theorem, not just a finite sign prediction. Combined author-level interval −1<q≤787/1000 or q≥1000/787. Independent review pending.

- [Exact degree-100 third and fourth finite threshold transitions near q=.873](im-results/third-fourth-finite-switches-agent136.md): binding degrees 7, 11, 14, uniquely ordered crossings in (.8723,.8724), (.8739,.8740). **Finite only**, not an extension of the all-degree interval.

- **A136 further all-degree septic extension, now tracked on main:** [sharp septic through 161/200](im-results/sharp-septic-to-805-agent136.md), then [through 647/800](im-results/sharp-septic-to-80875-agent136.md). Exact 56-bit boundary certificates and scalar Lean tail163, exact finite170. Combined author-level range −1<q≤647/800 or q≥800/647. The exact branch proofs and reproduction sources are preserved unchanged from `225d668d6bb45a911d9ecbf251cda83ad905e1c0` and `0b7a9723069d82b9df60f06fc2d55882faa87833`; independent review pending. Next untreated band begins at .80875; the endpoint q=1 requires a different mechanism. No count change.
