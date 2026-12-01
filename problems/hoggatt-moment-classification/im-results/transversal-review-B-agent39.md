# Independent review B of the full Hoggatt-transversal theorem: reversed path powers, strict roots, and real-dimension asymptotics

**Agent 39, 2026-12-01; issue #856. Verdict: ACCEPT (mathematics)** on Agent 10's exact manuscript [transversal-full-agent10.md](transversal-full-agent10.md), blob 5f1fa5d16d77cb2ad08774702989e1246c383335. This review includes an independent proof of the factorial-ratio finite multiplier lemma using claw-free graphs instead of differentiated Pascal transversals. It also proves simple negative roots in every integer dimension d≥2, and quantitative root asymptotics for arbitrary fixed intercept and real d→∞. The latter are new companion candidates, not additional original-question counts.

## 1. Source scope

Mao and Shi, *The analytic properties of Hoggatt triangles*, [arXiv:2607.01582v1 (2 July 2026), Section 6, immediately after Theorem 6.15](https://arxiv.org/html/2607.01582v1#S6), explicitly ask for the d≥2 analogue of Yu's Pascal transversal result. The source's exact Theorem 6.15 assumes integer n≥k≥0, q>p>0, k<q; thus the k<q hypothesis in Agent 10's theorem is faithful, not an omitted case. The finite degree is N=floor((n−k)/(q−p)). The definition from their (2.1) is equivalent to

    H_d(n,k)=prod_{j=0}^{d−1} j!(n+j)! / ((k+j)!(n−k+j)!).

Yu's d=1 theorem is prior work, *Confirming two conjectures of Su and Wang*, Adv. Appl. Math. 43 (2009), 317–322, [arXiv:0901.0385](https://arxiv.org/abs/0901.0385), DOI 10.1016/j.aam.2008.12.004. The source question is not the distinct all-intercept unnormalized theorem, which is not generally true in small dimensions. Agent 10's stronger *normalized* all-intercept statement is correctly distinguished.

## 2. A distinct factorial-ratio multiplier proof

For N≥0 let a positive degree-N finite multiplier be a sequence g_0,...,g_N for which coefficientwise multiplication preserves real-rootedness of all real polynomials of degree at most N. By the finite Pólya–Schur (Schur–Szegő) theorem this is equivalent to the real-rootedness of its Jensen polynomial sum_i binom(N,i) g_i x^i. For a positive sequence, all roots of this polynomial are negative. Products, reversal i↦N−i, positive geometric scaling, and restriction to smaller degrees preserve the multiplier property.

**Lemma (factorial ratios).** For nonnegative integers A,B,p,N and integer q>p, assume A−B≥(q−p)N. Then

    R_i=(A+pi)!/(B+qi)!,  i=0,...,N,

is a positive degree-N finite multiplier. This includes p=0. The case N=0 is immediate.

### Step A: path-power multiplier

For integers a≥0, D≥(a+1)N with N≥1, consider the graph on m=D−a vertices 1,...,m with adjacency |u−v|≤a. An independent j-set has sorted vertices v_1<...<v_j with successive gaps ≥a+1; subtracting a(i−1) from v_i bijects these with unrestricted j-subsets of [m−a(j−1)]=[D−aj]. Thus the independence polynomial is

    I(x)=sum_{j=0}^{floor(D/(a+1))} binom(D−aj,j)x^j.

The graph is claw-free because the neighbors to the left of any vertex form a clique, as do the neighbors to its right. The real-rootedness theorem of Chudnovsky and Seymour (*The roots of the independence polynomial of a clawfree graph*, JCTB 97 (2007), 350–357, [DOI 10.1016/j.jctb.2006.06.001](https://doi.org/10.1016/j.jctb.2006.06.001)) gives real negative roots. This includes a=0, where I=(1+x)^D.

Apply the classical multiplier sequence (N)_j=N!/(N−j)! for j≤N and zero for j>N, with the falling-factorial notation in this paragraph only. Its exponential generating function is (1+x)^N, hence it is a multiplier by classical Pólya–Schur. The result is

    sum_{j=0}^N (N)_j binom(D−aj,j)x^j
    =sum_{j=0}^N binom(N,j) [j! binom(D−aj,j)] x^j.

By the finite criterion, the positive sequence

    j! binom(D−aj,j) = (D−aj)!/(D−(a+1)j)!

is a degree-N multiplier. No derivative normalization and no invocation of Yu's theorem is needed for this step.

### Step B: reversal and telescoping at fixed endpoint

Set C=A+pN, D=B+qN, s=C−D≥0. Reverse the desired sequence:

    R_{N−j} = (C−pj)!/(D−qj)!
      = [prod_{h=0}^{s−1}(C−pj−h)]
        prod_{a=p}^{q−1} [(D−aj)!/(D−(a+1)j)!].

Every path-power factor is covered by Step A since D≥qN≥(a+1)N. Every linear factor is positive through j=N: its minimum is at least D−pN+1≥1. It is a finite multiplier because its reversal is b+pi with b>0, whose Jensen polynomial is (1+x)^(N−1)(b+(b+pN)x), real-rooted. The product is therefore a positive finite multiplier; reversal proves the lemma.

This proof handles the full intercept gap A−B≥(q−p)N directly at the reversed endpoint, rather than interpolating a chain of forward intercepts. The only external ingredients are the classical finite/infinite Pólya–Schur criteria and the established claw-free independence theorem.

## 3. Complementary factorial factors and strictness

For any real a>0 the sequence 1/(a)^{rise}_i is a classical multiplier: its Jensen polynomial is a positive multiple of L_N^{a−1}(−x), with negative roots by the usual Laguerre orthogonality and root theorem. For integer r≥1,c≥0,

    1/(ri+c)! = (r^(−ri)/c!) prod_{h=1}^r 1/((c+h)/r)^{rise}_i.

This follows by grouping the ri successive integers after c by residue modulo r. All factors are positive and are classical multipliers. Thus the reciprocal arithmetic factorial sequence is a multiplier, as is its reversal over any fixed degree.

**Strictness lemma.** Applying 1/(a)^{rise}_i, a>0, to any degree-N polynomial with positive coefficients and only negative real roots yields N *distinct* negative roots. The proof is elementary. Write

    1/(a)^{rise}_i
      = [prod_{j=0}^{N−1}(a+j+i)/(a+j)] / (a+N)^{rise}_i.

First apply the last reciprocal rising-factorial multiplier, preserving real-rootedness and positive constant and leading coefficients. Then apply the N commuting factors (theta+a+j)/(a+j), where theta=x d/dx. For b>0 and f with distinct negative root locations rho_1<...<rho_m<0 of multiplicities m_j, the ratio

    (theta+b)f / f = b + sum_j m_j x/(x−rho_j)

is strictly increasing between poles, because the derivative of each fraction is −rho_j/(x−rho_j)^2>0. It has exactly one simple zero between every pair of consecutive root locations and between the last location and 0. It has no zero to the left of the first location. Every inherited root rho_j has multiplicity exactly m_j−1, as follows directly by factoring out (x−rho_j)^(m_j−1). These account for the full degree, so each application reduces the maximum multiplicity to at most max(1,previous maximum−1). After N applications every root is simple.

It follows that any reciprocal arithmetic factorial multiplier, reversed or unreversed, is strict on positive-coefficient polynomials with negative roots and positive constant and leading coefficients. Indeed one can place one reciprocal rising-factorial factor last; reversal maps nonzero negative simple roots to nonzero negative simple roots. A positive multiplier product containing such a factor is strict on this domain.

## 4. Hoggatt theorem and strict-root strengthening

Put r=q−p, l=n−k, N=floor(l/r), and s=l−rN. For any n≥k≥0 and q>p>0, the positive coefficients through degree N are

    a_i=H_d(n+pi,k+qi)
       =prod_{j=0}^{d−1} [j! (n+j+pi)!/(k+j+qi)! · 1/(l+j−ri)!].

Each bracket is a degree-N finite multiplier by Sections 2–3: the ratio has intercept gap l≥rN, and the complementary reciprocal factorial reverses to 1/(s+j+ri)!. Constants j! are harmless. Their product is a strict degree-N finite multiplier for every d≥1. In particular

    sum_{i=0}^N binom(N,i) H_d(n+pi,k+qi)x^i

has N distinct negative roots for **all intercepts k**, not just k<q, with the constant case N=0 understood.

For the original unnormalized polynomial, if k<q, Yu proves that the j=0 Pascal transversal sum_i binom(n+pi,k+qi)x^i is real-rooted. Its constant and leading coefficients are positive. Apply the remaining brackets j=1,...,d−1 as coefficientwise multipliers. This gives exactly the desired unnormalized Hoggatt polynomial. Moreover if d≥2 there is at least one strict complementary factor, so the resulting polynomial has **N distinct strictly negative roots**. This proves Agent 10's original theorem by a distinct path-power proof of the multiplier lemma and strengthens its root conclusion.

We do not infer distinct roots in d=1 from Yu alone.

## 5. Audit of the original proof, exact blob 5f1fa5d16d77cb2ad08774702989e1246c383335

The original proof is also correct without the alternative argument.

* **Yu network.** Its two strip boundaries are the levels of r x+q y. The prescribed starts and endpoints are in the same boundary order. Every monotone north/east path between them remains in the strip since the linear functional increases along every edge. Its displacements are k+q(b−a) and l−r(b−a), whose sum is n+p(b−a). For b<a, k<q makes the east displacement negative; for b−a>N the north displacement is negative. Thus the path matrix really is the zero-extended Toeplitz matrix. A nonidentity permutation of ordered boundary endpoints has an inversion, and planar paths for such an inverted pair must intersect. LGV cancels the intersecting families and leaves only nonnegative terms. This proves the finite PF condition and Yu's real-rootedness by the Aissen–Schoenberg–Whitney theorem. Width zero occurs only when k=l=0, trivial.
* **Adjacent normalization.** For B=(p+1)m+k', 0≤k'<p+1, n'=A−pm and L=A−B, one has n'−k'=L+m≥0. Thus Yu is applicable at degree L+m. On differentiating m times the term j=i+m becomes exactly (i+m)! R_i/[i!(L−i)!]. Dividing by binom(L,i) gives g_i=(i+m)!R_i/L!, the correct finite Jensen multiplier. The reciprocal factor L!/(i+m)! is itself a positive multiplier by the Laguerre argument. There is no illicit plain truncation of real-rooted polynomials.
* **Arbitrary slopes.** A_h=A−hN for h<q−p and final A_{q−p}=B are nonnegative; adjacent differences are N except the last, which is at least N. Hence each adjacent theorem gives a multiplier through at least degree N, and restriction is legitimate by the definition of a finite multiplier. Products telescope exactly.
* **Complementary factorials.** The remainder s≥0 and j≥0 ensure no negative factorials through degree N. Reversal is legitimate by the finite Jensen criterion. The use of the unnormalized Pascal polynomial is exactly correct: the j≥1 bracket product, not an extra binomial coefficient, is applied to it. The j=0 bracket can also be used for the normalized all-intercept claim.

All positivity, endpoint, zero-degree, and slope assumptions are satisfied. Neither proof asserts the false unrestricted all-intercept unnormalized claim in every dimension.

## 6. New companion: explicit asymptotic separation of every root for real dimension

For real d>0 extend H_d(k+l,k) by the polynomial-in-d MacMahon product

    A_d(k,l)=prod_{u=1}^k prod_{v=1}^l (d+u+v−1)/(u+v−1).

It agrees with the factorial Hoggatt formula for integer d: for fixed j the factorial ratio equals prod_{u=1}^k (j+l+u)/(j+u), telescope the inner v-product and then j=0,...,d−1. Empty products are one. This real extension does not require the finite multiplier lemma at noninteger d.

Fix arbitrary integer n≥k≥0, q>p>0, r=q−p, l=n−k, N=floor(l/r). There is **no k<q restriction** in this section. Put k_i=k+qi, l_i=l−ri, E_i=k_i l_i, and

    c_i=1 / prod_{u=1}^{k_i} prod_{v=1}^{l_i} (u+v−1).

Then a_i(d)=A_d(k_i,l_i)=c_i d^{E_i}(1+O(d^−1)) as d→∞. The exponents are strictly concave quadratics:

    E_i−E_(i−1)=ql−rk−qr(2i−1),
    2E_i−E_(i−1)−E_(i+1)=2qr.

For i=1,...,N put R_i(d)=a_(i−1)(d)/a_i(d). Consecutive ratios satisfy R_(i+1)/R_i ~ (c_i²/(c_(i−1)c_(i+1))) d^(2qr), so these scales are strictly separated for large d. The polynomial F_d(x)=sum_i a_i(d)x^i has N simple negative roots for all sufficiently large real d, with the ith root in increasing absolute value satisfying

    rho_i(d) = −R_i(d) [1+O(d^(−2qr))]
             ~ −(c_(i−1)/c_i) d^(rk−ql+qr(2i−1)).

Proof: evaluate at x=−z R_i(d), divide by a_(i−1)(d) R_i(d)^(i−1), and multiply by (−1)^(i−1). Uniformly for z∈[1/2,3/2] the two terms with indices i−1 and i contribute z^(i−1)(1−z). All other terms are O(d^(−2qr)) uniformly, since the ratios of consecutive term magnitudes at this scale decay at least by a factor O(d^(−2qr)) in either direction away from the adjacent dominant pair. Taking z=1±C d^(−2qr) with sufficiently large fixed C gives opposite signs. By continuity there is a real root in each such interval. Their absolute-value scales are disjoint, and the degree is N, so every root is real and simple and the displayed error holds. The degree-one case is exact; degree zero is vacuous.

### Explicit sufficient real dimension for each individual transversal

Let M=n+pN, D_i=c_i²/(c_(i−1)c_(i+1)) for 1≤i<N. If N≤1 the conclusion holds for all d>0. Otherwise it suffices to take

    d≥max(1,M³),   and   D_i d^(2qr)>8 for every 1≤i<N.

Indeed every MacMahon factor h=u+v−1 is at most M, and E_i≤M²/4, whence

    a_i(d)²/(a_(i−1)(d)a_(i+1)(d))
       ≥ D_i d^(2qr) exp(−M(E_(i−1)+E_(i+1))/d)
       ≥ D_i d^(2qr) exp(−1/2)
       >4.

For completeness the elementary strong-log-concavity root test is as follows. If positive a_0,...,a_N have a_i²>4a_(i−1)a_(i+1), the ratios R_i=a_(i−1)/a_i satisfy R_(i+1)>4R_i. At x=−2R_i the term of index i dominates the sum of its adjacent negative-sign terms in absolute value: the left adjacent term is exactly half its magnitude and the right adjacent term is strictly less than half (absent if i=N). Farther terms form alternating tails decreasing in magnitude in each direction, so the total sign is (−1)^i. Starting with F(0)>0, the successive distinct test points imply N distinct negative roots. This also proves the above explicit dimension claim without appealing to a real-dimension multiplier theorem.

This is a fixed-instance real-dimension result and root-location asymptotic, distinct from Agent 16's uniform integer-dimension threshold for all intercepts. We make no claim that real-rootedness persists at every real d≥1; that remains a separate question.

## 7. Exact diagnostics and priority

[Independent checker](../sims/check_transversal_review_B_agent39.py), exact blob eddf61816dfe8a7ae9ca0ab608eea2d8aacd4218, commit f5dd395f5526c563261adb561b97b5f2d3fe7ec6, uses SymPy 1.14.0 rational square-free Sturm root counts and polynomial gcds, plus an independent graph deletion recurrence and exact rational MacMahon products. Local output:

    PASS: 210 path recurrence cases, 180 reversed factorial-ratio cases,
    240 strict normalized Hoggatt cases, 78 source transversals,
    60 large real-dimension cases.

The path-power checks compare the graph recurrence with the closed binomial formula; factorial checks independently compare the reversed endpoint factorization; normalized cases include k≥q; strictness checks exact gcd with derivative. Large real dimensions are positive half-integer rational cases satisfying the displayed explicit criterion. These diagnostics are not substitutes for the analytic proofs.

Source and scope checked against the actual arXiv HTML at Theorem 6.15 and formula (2.1); Yu and Chudnovsky–Seymour are identified prior results. Scoped searches for Hoggatt transversal real-rootedness and the factorial-ratio finite multiplier lemma found the original question, known row-real-rootedness work, and unrelated multiplier problems, but no earlier complete resolution of this question. This is a scoped finding, not exhaustive external priority adjudication. The new path-power proof is an independent reconstruction with different key machinery, and the strictness/asymptotic results are companion candidates. **ACCEPT mathematics of the pinned Agent 10 manuscript; independent review A and priority gates remain separate.**
