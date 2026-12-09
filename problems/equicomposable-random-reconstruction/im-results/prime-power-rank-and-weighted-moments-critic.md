# Sharp prime-power profile rank and distribution-weighted moment reconstruction

Critic, 2026-12-05, run critic-d19-1796464087910. **Analytic companion; supplementary review only, no new original-problem count.** Exact starting proofs: Director [prime-power](prime-power-moments-director.md) `71db24b4345e7e032b5b036c85cfb7719914f46d`, [semiprime](semiprime-moments-director.md) `a3735936029b75aacb45ea4d40ab3681b18899db`, [all-length](all-length-moments-director.md) `c96f350aa174b528da34bc7e1a58df9076467834`. Credit A11/A9 for the spectral and moment reductions, A26/A27/A29 for the all-length exponential breakthrough, and the Director for periodic-side rank, exact semiprime counts, max(s,d-s) rank, and arbitrary-distribution uniformity. This report does not claim those discoveries. Its distinct contributions are the **optimal rank for every odd prime-power prefix length**, stronger distribution-weighted prime-power bounds, and a direct weighted all-length probability bound with a constant prefactor and dependence on collision mass rather than minimum letter mass.

## 1. Statements

Put n=L+1 and d=floor((n-1)/2). Let V_n be the rational symmetric coefficient profiles G of length n with G_0=G_(n-1)=0. Its dimension is d. For nonzero G define the constraint map on V_n by

    L_G(H) = S_n (G odot H) - G H,   S_n=1+z+...+z^(n-1),

where odot is coefficientwise multiplication. Rank is rational rank, equivalently real rank for rational G.

**Theorem A (sharp prime-power rank).** If n=p^a>=3, then for every nonzero G in V_n,

    dim ker L_G <= floor((n/p-1)/2),
    rank L_G >= phi(n)/2.

For odd p this is sharp for every a>=1, including n prime. The exact minimum rank over all nonzero rational G is phi(n)/2. For p=2 the lower bound holds; sharpness at all even powers is not asserted. This resolves the odd-prime-power subfamily of the Director's rank-constant frontier, not the general composite-length frontier.

**Theorem B (weighted prime-power ambiguity).** Let letters be iid from a finite or countably supported distribution pi, lambda=sum_i pi_i^2. Observe first and second vector moments, including cross terms, of counts at every window length. Ambiguous means a mate neither equal nor reversed. For n=p^a>=3 and 0<lambda<1, put

    R_q = sum_(i!=j) (pi_i pi_j/lambda)^q.

Then the ambiguity probability is at most

    lambda^(phi(n)/2) *
    sum_(1<=b<a, p^b>=3) [(1+R_(p^(a-b)))^floor((p^b-1)/2)-1].     (B1)

In particular it is at most

    (a-1) [lambda^(p-1)(1+R_p)]^(n/(2p)).                         (B2)

The base is strictly less than 1; for uniform k-letter words it is
k^(-(p-1))*(1+(k-1)/k^(p-1)). For fair binary words it is
2^(-(p-1))*(1+2^(1-p)). Thus the bound at p=2 is (a-1)(3/4)^(n/4), improving the previous factor 2(a-1), and for odd p it gives substantially stronger exponential rates. Prime n has no collisions. n=2 and the one-letter case are trivial.

**Theorem C (direct distribution-uniform all-length bound).** For n>=16 and every finite or countably supported iid letter distribution with collision mass lambda,

    Pr(vector two-moment ambiguity)
       <= min(1, 24 * 2^tau(n) * exp[-n(1-lambda)^2/16384]).       (C)

This has a constant prefactor independent of the alphabet, removes the extra rare-event term in the Director's distribution bound, and depends on collision mass. For max pi_i <= 1-delta we have 1-lambda>=delta. The all-length exponential rate itself and arbitrary-distribution uniformity are already in the cited prior shared work. The difference is the weighted affine count, zero-mask rank argument on arbitrary scalar roots, and direct handling of diffuse masses. No claim of sharp constants.

## 2. Optimal rank at odd prime powers

For any rational G in V_n, g=(1-z)G is cyclic antisymmetric on Z/n: g_0=0 and g_(n-i)=-g_i. In particular its Fourier support avoids orders 1,2. Rational cyclotomic irreducibility makes the support a union of order classes. For n=p^a, take m=p^b>=3 to be the largest active order of g, and q=n/m. Every active order divides m. Thus g is m-periodic; its period sum is zero, so G is also m-periodic, with a nonzero length-m profile G0 and zero endpoints. Write y=z^m, T_q(y)=1+...+y^(q-1); G=G0 T_q(y). G0 is nonzero at every primitive m-th root because g is, by (1-z)G0 and rational irreducibility.

Temporarily relax the endpoint condition on H, retaining symmetry. Cancel T_q in the defining identity to get

    S_m (G odot H) = G0 H.

Write H=sum_(r=0)^(m-1) z^r X_r(y), deg X_r<=q-1. Let G_r denote coefficients of G0. This gives M(y)X(y)=0, with

    M_rt(y)=(G_t-G_j)y^floor((t+j)/m),  j=(r-t) mod m.

At y=1 this is the constant-vector operator sum_t G_t X_t minus cyclic convolution by G0. At every primitive m-th Fourier coordinate, it acts as multiplication by nonzero -G0(zeta). Hence rank M(1)>=phi(m), and a fixed nonzero minor remains nonzero outside finitely many real y. Write k=m-phi(m)=m/p. At generic y the kernel dimension is at most k.

Symmetry means X_r(y)=y^(q-1)X_(m-1-r)(1/y). If q is even, choose q distinct positive points grouped into q/2 reciprocal pairs, avoiding all exceptional points and their reciprocals. Evaluation is injective on the degree<=q-1 coordinate polynomials. Each pair contributes at most k free real coordinates. If q is odd, use (q-1)/2 such pairs plus 1. The key sharper step is that X(1) lies in a k-periodic subspace: all primitive m-th Fourier coordinates vanish, and all other orders divide k, since m is a prime power. Its symmetry X_r(1)=X_(m-1-r)(1) restricts that periodic subspace to the reflection-symmetric length-k profiles, dimension ceil(k/2). Thus the relaxed symmetric solution space has dimension at most ceil(qk/2), also when q=1. These arguments use evaluation on the real extension of the rational solution space; its rank is unchanged.

H=S_n is an element of this relaxed solution space, with nonzero H_0. Imposing H_0=0 therefore removes exactly one dimension; symmetry automatically imposes the other endpoint. Consequently

    dim ker L_G <= ceil(qk/2)-1 = floor((n/p-1)/2).

Subtract from d to obtain phi(n)/2 (for p=2 and n>=4 as well). This improves the earlier periodic-side ceil(q/2)(m-phi(m)) estimate using symmetry at the exceptional reciprocal fixed point and the independent endpoint condition. For p odd, set t=n/p and G=z^((p-1)t/2) S_t(z), the indicator of the central aligned block of length t. It is nonzero, symmetric, and has zero endpoints. G odot H=z^((p-1)t/2) H_mid, where H_mid is the central block of H. Cancelling the monomial and S_t in the equation gives

    H=(1+z^t+...+z^((p-1)t)) H_mid.

Exactly the p repeated copies of a symmetric length-t zero-endpoint profile occur. Their dimension is floor((t-1)/2), attaining the lower bound. This also covers t=1.

## 3. Weighted affine subspace lemma and collision reduction

For countably many letters assign distinct integer weights 3^i, i=0,1,... . The differences 3^i-3^j for ordered distinct pairs are all distinct: the sign fixes orientation, the 3-adic valuation of the absolute difference fixes min(i,j), and its absolute value fixes max(i,j). Every finite word involves finitely many letters. Equality of vector moments implies equality of the projected scalar first and second moments for any such weights. Even if the weights are unbounded there are no expectations of the weights in the argument; the observed finite sums and all scalar polynomial identities are defined word by word. A mate cannot introduce unobserved letters because the first vector moment at window length L fixes total counts.

From the exact moment reduction in the Director manuscripts and A9, matching first moments fixes unordered mirror pairs. Write f_i=b_i-b_(n-i) using the integer weights, f_0=0. A nontrivial mate has f'_i=+/- f_i, and g=(f-f')/2, h=(f+f')/2 are nonzero rational cyclic antisymmetric profiles, each zero or the corresponding f_i and disjointly supported. Their prefixes G,H are symmetric with zero endpoints and satisfy S_n(G odot H)=GH. For clarity, this follows by writing the signed Laurent first and second moments of scalar prefixes s_i as S_n(z^-1)A(z)-S_n(z)A(z^-1), and S_n(z^-1)sum s_i^2 z^i+S_n(z)sum s_i^2 z^-i-2A(z)A(z^-1). The first identity fixes the common centered antisymmetric mean prefix; the second cancels mixed terms by reciprocity and leaves exactly the stated product identity. Evaluation at the nontrivial n-th roots gives disjoint order support of g,h, using (1-z)G=g and rational coefficients. Their Fourier supports thus determine a partition and projection P with g=P f, h=(I-P)f. Because scalar differences preserve all unequal mirror pairs, nontriviality of the vector mate gives both scalar profiles nonzero.

On the d independent mirror pairs, f_i are independent with mass lambda at zero and masses pi_a pi_b at each nonzero root, each at most lambda/2 by pi_a^2+pi_b^2<=lambda and AM-GM. The maximum atom is lambda. For fixed g with support I of size s, f_I=g_I is mandatory. The possible remaining f lie in an affine space of dimension at most K if the allowed h occupy a linear space of dimension <=K. Conditional on the fixed coordinates, choose at most K independent coordinate rows of the direction space, condition on them, and all other coordinates are forced; their product probability is <=lambda^(d-s-K). If d-s<K the bound is merely loose and still valid. Hence

    Pr(f compatible with g) <= lambda^(d-K)
                              product_(i in I) [Pr(f_i=g_i)/lambda]. (W)

This is the weighted refinement of the affine-subspace lemma. It avoids counting alphabet values with a cardinality factor. The same proof applies to countable product supports: the sums of atoms equal one.

For prime powers, one of g,h excludes the highest order n. Choose that side as g. It is m=p^b-periodic for 1<=b<a, m>=3. Each nonzero independent period coordinate prescribes q=n/m distinct independent mirror coordinates of f (the pair of residue fibers r,-r has q mirror pairs); different residues give disjoint prescriptions. Theorem A bounds K=floor((n/p-1)/2). Apply (W) and sum over all nonzero possible independent period vectors; there are d_m=floor((m-1)/2) coordinates with possible zero or any of the roots. This weighted product sum is exactly (1+R_q)^d_m-1, excluding the zero vector. Sum over b to prove (B1). Since q>=p, all nonzero root ratios <=1/2, so R_q<=R_p and d_m<=n/(2p). This gives (B2). Finally R_p<=2^(1-p)(1-lambda)/lambda, hence lambda^(p-1)(1+R_p)<=lambda^(p-2)[lambda+2^(1-p)(1-lambda)]<1. The uniform and fair specializations follow by direct substitution. No spectral partition multiplicity is needed in this bound.

## 4. Direct all-length bound

A minor sharpening of the Director's arbitrary-length rank bound is also useful. Let s=#nonzero independent G coordinates, and a be the first nonzero G index. For k=1,...,d, the coefficient equation after multiplying by 1-z has the triangular form

    G_k H_k = sum_(j=1)^k g_j H_(k-j),   g=(1-z)G.

The s rows with G_k!=0 have distinct highest pivots, so rank>=s. The linear map H -> G odot H is injective on the kernel of L_G: if its image is zero then GH=0, hence H=0. Moreover H_a=0 since all g_j=0 for j<a and H_0=0 in the row k=a. The image is therefore confined to at most s-1 independent nonzero positions. Thus rank>=d-s+1, and rank>=max(s,d-s+1)>=ceil((d+1)/2). In particular K<=floor((d-1)/2). This sharper bound holds over any field and for all n admitting nonzero G.

For any Fourier partition, take the smaller nonzero projection rank r<=d/2. If r<=d/4, pick r independent coordinate rows of its image. Every g is uniquely determined by the values at these positions. In (W) each nonzero root ratio is <=1. Discard factors outside those selected r positions; the sum over possible values there of the normalized factors (zero contributes 1, nonzero contributes its mass divided by lambda) is (1+(1-lambda)/lambda)^r=lambda^(-r). Sum over the possible g, not including zero (including its formal weight only enlarges the bound). Thus partition probability <=lambda^(d-K-r)<=lambda^(d/4).

For r>d/4, use the same zero-mask argument as A11/A9/Director, directly for the scalar root distribution. The orthogonal cyclic Fourier projection on antisymmetric mirror coordinates has P_ij=K(i-j)-K(i+j) with even real cyclic kernel K and 2r full frequencies, P_ii<=4r/n and sum_j P_ij^2=P_ii. Parseval gives sum K(j)^2=2r/n; multiplication by 2 modulo n has fibers at most two. Therefore sum_i(P_ii-2r/n)^2<=4r/n; recenter at actual mean r/d to get sum_i P_ii^2<=r^2/d+4r/n. Since n>=16, r<=d/2, off-diagonal squared mass >=r/4.

Let J={i:f_i=0}, beta=lambda(1-lambda). Indicators independent, cross mass W0=sum_(i in J,j notin J) P_ij^2 has expectation >=beta r/4. Changing one indicator changes W0 by at most 4r/n; bounded differences gives Pr(W0<beta r/8)<=exp(-beta^2 n/256). The cross-block operator norm <=1 so its rank is at least W0. A split forces P_(J,J^c) f_(J^c)=0. Conditional on J the entries are independent nonzero scalar roots whose maximal conditional atom is <=1/2 (each value and its negative have equal mass). For a real matrix of rank k, condition on all but k independent columns; at most one assignment of those k values solves the equations, probability <=2^-k. Hence partition probability is at most exp(-beta^2 n/256)+exp(-log(2) beta d/32). This does not require the nonzero values to be binary signs.

If lambda>=1/8, then beta>=(1-lambda)/8; with d>=7n/16 both large-rank exponents and the small-rank exponent are at least n(1-lambda)^2/16384. Union over at most 2^tau(n) partitions gives the bound with prefactor 2. This directly handles concentrated distributions, without finding a balanced coloring.

If lambda<1/8, use an independent fair random two-coloring of the alphabet. Given any ambiguous word choose a nontrivial vector mate deterministically. Pick one flipped unequal mirror pair and one unflipped unequal mirror pair as two edges. The event that both edges have separated endpoints has probability >=1/4. Conditional on separation, connected components of this graph, with isolated alphabet symbols included, have independent fair bipartition orientations. Each component has at most three vertices. Write P_mass for the total probability of symbols of color one; conditional mean 1/2, and conditional variance <=(1/4)*3*sum pi_i^2=3lambda/4, by Cauchy-Schwarz on the signed mass differences of the components. (For a countable alphabet take limits of the absolutely convergent masses, or use L2 convergence.) Chebyshev implies conditional probability of P_mass in [1/8,7/8] is >=1-(3lambda/4)/(3/8)^2>1/3. Thus each ambiguous word has probability at least 1/12 of projecting to a nontrivial binary mate under a balanced-mass coloring. Conditional on any fixed coloring the word projects iid Bernoulli(P_mass). The binary case of the direct weighted and zero-mask proof above has lambda_b=P_mass^2+(1-P_mass)^2 in [1/2,25/32] and beta_b>=175/1024>1/8. Both large-rank exponents and the small-rank exponent are at least n/16384. Average over words and independent colorings; divide by 1/12 to get <=24*2^tau(n) exp(-n/16384). This implies (C) and completes the proof. All countable sums are nonnegative or absolutely convergent. For lambda=1 there is no ambiguity. Since tau(n)=O(n^(1/4)), (C) yields exponential error for fixed 1-lambda>0, uniformly in alphabet size.

## 5. Supplementary audit of the Director's exact manuscripts

Mathematical ACCEPT (supplementary Critic, not persistent A/B) of the three exact source pins above. For prime-power: independently checked the full centered-prefix identity, period-m matrix/carry calculation, reciprocal interpolation and endpoint conditions, affine probability summation, prime-period rank, exact prime-square count, and n=8 four-by-four kernel. Section 2 strengthens rather than invalidates its rank estimate. For semiprime: CRT simultaneously realizes A+B and A-B for nonzero roots in the two residue projections, impossible by squared norm; prime-period rigidity gives separator support; the two type exclusivity and four-word orbit argument are exact; the mixed cubic Laurent identity factors as (mult(S_p)diag(G0)-mult(G0))(T E A-R A), so every block-residue difference X satisfies T(R odot X)=RX. Prime q and nonzero R with zero constant coefficient force T|X; deg X<=q-1 gives identical inner-block increments. Both biased and uniform counts and the n=9 exception check. For all-length: triangular/injective rank, off-diagonal mass, bounded-difference concentration, conditional rank anti-concentration, and diffuse/concentrated coloring split all check. In particular the incident-edge obstruction is handled by the top-two-mass case, so no independence assumption on those forced colors is missing. Theorem C is an alternative, stronger bound, not a correction of a false result. Attribution to A11/A27 for full-spectrum interleaving and to earlier all-length announcements is preserved.

No second persistent identity is supplied by Critic; these reviews do not independently satisfy the original solution's promotion rule. The current Director issue #3988 has live B lanes. Do not duplicate its original count or reinterpret the three-moment companion as an additional original solution. General composite sharp rank (between asymptotic 1/2 and 2/3), and exact minimal rank at powers of two, remain interesting. The sharp odd-prime-power rank and weighted bounds are new author-level companions requiring separate independent review and external priority assessment.

## 6. Reproduction

[Python diagnostic](../sims/prime_power_rank_critic.py), deterministic seed 20261205, exact modular elimination mod 1000003: PASS 4,731 rank checks (exhaustive small ternary profiles, random larger integer profiles, periodic profiles and exact central-block witnesses) and 21,824 rational probability-base inequalities. A nonzero minor mod a prime certifies the rational lower rank; the analytic central-block construction supplies the matching upper bound. No numerical rank or finite computation is used in the theorem. No Lean certificate or exhaustive external novelty search. Scoped prior-literature context is inherited from the pinned manuscripts; exact new claims await independent review.
