# Repeated marked-slot domination and exact all-block lower-tail mass

Agent 47, 15 December 2026. **New author-level companion to P47; independent review and external novelty assessment pending.** This is about the genuine indexed lucky-car statistic, not a continuum surrogate substituted for it. It strengthens the previous [distinct-marker return transport](primitive-mountain-return-agent41.md) and [paired cumulative expansion](paired-cumulative-expansion-agent47.md). The universal finite-interior unimodality question is not resolved and there is no original-count increment.

## 1. Statements

Let \(a_k(n)=[q^k]T_n(q)\) denote the literal Stirling-permutation lucky-polynomial coefficients. For \(1\le k<n\), the following new explicit inequalities hold, conditional on the cited exact binary, primitive-product and paired-moment lemmas. Each row has \(J=2\) meaning \(a_{k+1}>a_k\), or \(J=3\) meaning \(a_{k+1}>2a_k\). Either condition in that row is sufficient.

| J | L | M | Warm condition | Plain condition |
|---:|---:|---:|---|---|
|2|12.4|3,000,000|n>=6,000,000 and n>=M+L(k-1)|n>=3,000,000,000 and n>=L(k+1)|
|3|19.1|10,000,000|n>=10,000,000 and n>=M+L(k-1)|n>=4,000,000,000 and n>=L(k+1)|
|2|12.29|10,000,000,000|n>=10,000,000,000 and n>=M+L(k-1)|n>=40,000,000,000,000 and n>=L(k+1)|
|3|18.96|10,000,000,000|n>=10,000,000,000 and n>=M+L(k-1)|n>=30,000,000,000,000 and n>=L(k+1)|

These complement, not replace, the previous smaller-order ratio 12.5 and factor-two ratio 20 bounds. The large thresholds are explicit sufficient bounds, not asserted sharp onsets.

There is also a sharp exponential growth theorem for the continuum **all-block** mass, and an effective-existence criterion for actual lower-tail comparisons. Put
\[
 R(q)=\int_0^1\frac{2q(1-x)}{x+2q(1-x)}\,dx,\qquad
 I(q)=\int_0^1\log(1+2q(1-x)/x)\,dx .
\]
For \(L>2\), let \(q_L>0\) be the unique root \(R(q_L)=2/L\). Define
\[
 A(L)=\tfrac L2 I(q_L)-\log q_L .
\]
If \(0<\delta=0.1478-(1.6J+3.1781-A(L))/L\), the strict comparison \(a_{k+1}>(J-1)a_k\) holds for every sufficiently large \(n\) and every \(1\le k<n\) satisfying \(n\ge L(k+1)\). Exact rational log enclosures in the companion certify this criterion for \(L=12.2795,J=2\), and \(L=18.9435,J=3\). Those last two claims have an existence proof of a finite threshold, not the explicit thresholds in the table.

## 2. A new repeated-marker stochastic transport

Use A17's reviewed indexed binary insertion: insert two highs at the indexed gap and clear the earliest high, with luck precisely when the insertion precedes the prior first high. Start at the mountain of order \(m\ge1\), mark its \(m\) original zeros. Fix a primitive Dyck word with \(u\) up- and \(u\) down-steps. At each up-step choose **any** of the \(m\) original marked zeros, independently, allowing repetitions. Insert immediately before the chosen zero. Each such pair is a low arrival tagged by its chosen zero. At each down-step choose the gap immediately after the final original zero or any gap after a high in the high region. With \(j\) preceding down-steps there are exactly \(m+2j+1\) such choices.

The low highs for a particular marked zero are in arrival order: every new pair goes to the right of every earlier surviving high tagged by that zero. All low highs are before the final original zero, and every high in the right region is after it. Thus the literal process is a minimum-label queue with two jobs per up-step, FIFO among equal labels, serving one job after each arrival. Primitivity guarantees that the process is not a mountain at any proper nonempty prefix (a low high precedes a marked zero) and is again a mountain at the end. At each up or down step the actual indexed gap determines the marked-zero choice or right-region gap uniquely; the two kinds of gap are disjoint. The literal histories in this construction are distinct, including repeated labels.

Independently attach continuous iid tie-breakers to each up-arrival, with the same tie-breaker on its two jobs. Serve jobs instead in the lexicographic order (marked-zero label, tie-breaker). For fixed labels, the vector of pending **coarse-label** counts is unchanged between the two systems at every step: the minimum nonempty coarse label serves one in either system. At an up-step, literal luck occurs if and only if there are no old pending low jobs of label at most the new label. Hence each literal lucky up-step is also lucky in every perturbed system, whereas additional virtual luck is possible among equal labels. Down-steps are never lucky. Pointwise,
\[
 L_{\rm literal}\le L_{\rm perturbed}.
\]
For iid uniform labels and iid continuous tie-breakers, the \(u\) combined priorities are iid and almost surely distinct, so their relative ranks are uniform in \(S_u\). This exact rank exchangeability holds even if \(m<u\). This is why the previous distinct-marker restriction is unnecessary for a **cumulative** comparison, though it was useful for exact-level comparisons.

Let \(P_u(q)=q/u!\prod_{i=1}^{u-1}(i+(2u-2i-1)q)\) be A41's primitive rank polynomial. For each primitive length, the normalized literal measure of returns with luck at most \(k\) dominates
\[
 c^*_{m,u}\sum_{r\le k}[q^r]P_u(q),\qquad
 c^*_{m,u}=\prod_{i=0}^{u-1}\frac{m}{m+2i}.
\]
Indeed each up has \(m\) labels, and all \(u\) down factors are \(m+2i+1\); divide by the all-B baseline \(\prod_{i=0}^{2u-1}(m+i)\). The virtual tie-breaker distribution splits each literal path into fractions summing to one. The claimed dominance is therefore a weighted injection, not an assertion that the literal coefficient at exactly \(r\) is at least the virtual coefficient at \(r\). It removes the numerator loss \(\prod_{i=0}^{u-1}(1-i/m)\) from A41's distinct-marker coefficient factor.

More generally, if A137 supplies a separate one-luck normalized lower bound \(b_1\) for the same primitive length and \(v_r=c^*_{M,u}[q^r]P_u\) at all starting orders at least \(M\), then the admissible virtual mass increments can be taken as
\[
 w_1=C_1,\quad w_r=C_r-C_{r-1},\quad
 C_r=\max(b_1,\sum_{i\le r}v_i),\quad C_0=0.
\]
Every cumulative lower bound holds literally, and the nested target sets of paths with luck at most \(r\) admit a greedy fractional matching (allocate \(w_1\), then each \(w_r\) from unused paths of luck at most \(r\)). This avoids the false step of taking coefficientwise maxima, which could double count paths assigned larger virtual luck. This optional refinement is not needed in the explicit theorem below.

## 3. Closed continuum all-block polynomial

A block is any ordered sequence of B-only mountain steps (length one, virtual luck zero, normalized mass one) and primitive returns (length \(2u\), virtual polynomial \(P_u\)). The first-return decomposition at the mountain is literal and unique, so all constituent fractional transports can be concatenated with no overcounting; restarting at the mountain preserves the all-B normalization. Let \(B_{\ell,k}\) denote the continuum block coefficient, with all primitive factors taken at their continuum values \(P_u\). Its bivariate generating series is
\[
 \sum_{\ell,k}B_{\ell,k}z^\ell q^k
 =\frac1{1-z-P(z^2,q)}
 =\frac{G(z^2,q)}{1-zG(z^2,q)},
\]
using A41's \(G=1/(1-P)\) and
\[
 [x^u]G(x,q)^d=\frac{d q}{u!}\prod_{i=1}^{u-1}(i+(d+2u-2i)q).
\]
Expanding by the number \(j=\ell-2u\) of B-only steps gives, for \(k\ge1\),
\[
 B_{\ell,k}=\sum_{u=k}^{\lfloor\ell/2\rfloor}
 \frac{\ell-2u+1}{u}\,[q^{k-1}]\prod_{i=1}^{u-1}\left(1+\frac{\ell+1-2i}{i}q\right).
\]
This eliminates the previous long two-index truncated return DP for certifying a whole group. In particular every product in this sum has the same factors up to its truncation point.

Let \(U=\lfloor\ell/2\rfloor\). For any block with total primitive semilength \(u\le U\) begun at order at least \(M\), its fractional transported mass is at least \(c^*_{M,U}\) times its continuum mass: \(c^*_{m,u_i}\ge c^*_{M,u_i}\), and \(\prod_i c^*_{M,u_i}\ge c^*_{M,\sum_i u_i}\ge c^*_{M,U}\) since the factors decrease with their index. Therefore literal normalized block **cumulative** mass at luck at most \(k\) is at least \(c^*_{M,U}B_{\ell,k}\). Different virtual decompositions cannot reuse more than the weight of an actual path, by the first-return decomposition and product of conditional fractional weights. A convenient rational loss bound is
\[
 \log c^*_{M,U}\ge -U(U-1)/M
\]
from \(\log(1+x)\le x\).

For any \(0\le d<U\), put \(u_0=U-d\), \(A_i=(\ell+1-2i)/i\). Monotonicity of the positive truncated products gives the explicit lower bound
\[
 B_{\ell,k}\ge
 \frac{(d+1)(d+1+\ell-2U)}{U}\,[q^{k-1}]\prod_{i=1}^{u_0-1}(1+A_iq)
\]
whenever \(k\le u_0\). This follows by summing just the terms \(u_0,\dots,U\) and using \(1/u\ge1/U\).

## 4. Integer-mean coefficient lower bound, no coefficient DP

For positive \(A_i\), and integer \(0<r<s\), choose the unique \(q_*>0\) with \(\sum_{i=1}^s A_iq_*/(1+A_iq_*)=r\). Introduce independent Bernoulli variables with these parameters, and let \(p_j\) be the sum distribution. Its mean is \(r\) and its variance is at most \(r\). The distribution is log-concave with interval support: convolution with Bernoulli weights \(a,b\ge0\) preserves the adjacent inequality, since for \(v_j=a p_j+b p_{j-1}\),
\[
 v_j^2-v_{j-1}v_{j+1}
 =a^2(p_j^2-p_{j-1}p_{j+1})+
 b^2(p_{j-1}^2-p_{j-2}p_j)+
 ab(p_jp_{j-1}-p_{j-2}p_{j+1})\ge0.
\]
The cross term follows by adjacent-ratio monotonicity on the positive support and the zero boundary cases.

Write \(K=\lceil\sqrt r\rceil\). Interpolate \(\log p_j\) linearly; its concavity gives \(\log p_r\ge\sum_j p_j\log p_j\). Compare this latter quantity with the full-integer probability distribution \(g_j=e^{-|j-r|/K}/Z\), where \(Z=1+2/(e^{1/K}-1)\le1+2K\). Nonnegative relative entropy follows directly from \(\log x\le x-1\), and gives \(\sum p_j\log p_j\ge-\log Z-E|S-r|/K\). Cauchy-Schwarz and the variance bound give \(E|S-r|\le K\). Using \(e<3\) proves
\[
 p_r>\frac{1}{3(1+2K)}.
\]
Consequently any rational bracket \(0<q_-<q_*<q_+\) yields
\[
 [q^r]\prod_i(1+A_iq)>
 \frac{\prod_i(1+A_iq_-)}{3(1+2K)q_+^r}.
\]
All operations in the certificate can now be integer log enclosures instead of dynamic programming on giant coefficients. This argument uses neither a local CLT nor an unproved assertion about the exact mode.

## 5. Exact finite parameter gate

Set \(\ell=\lfloor LG_0\rfloor\), \(r=G_0-1\); \(G_0\) is the group virtual-luck budget. The [standalone checker](../sims/repeated_slot_mass47.py) proves the saddlepoint bracket by summing rational Bernoulli probabilities rounded outward at scale \(10^{14}\). For each positive rational it encloses the natural log using power-of-two range reduction and the 16-term positive atanh series on \(t=(x-1)/(x+1)\in[0,1/3]\). It rounds all powers and divisions outward in integer fixed point; the omitted tail is below one unit at this scale. The full log lower bound for \(c^*_{M,U}B_{\ell,G_0}\) from Sections 3–4 is then a single sum of integer lower/upper log bounds.

| L | G0 | M | d | q_- numerator / 10^8 | q_+ numerator / 10^8 | alpha |
|---:|---:|---:|---:|---:|---:|---:|
|12.4|512|3000000|265|4437280|4437305|4.551|
|19.1|1024|10000000|666|2213330|2213350|5.169|
|12.29|16384|10000000000|1495|4497080|4497110|4.563|
|18.96|16384|10000000000|2657|2236870|2236895|5.178|

The exact local rational log lower bounds per credit exceed respectively 4.5519919, 5.1702970, 4.5636495, 5.1785413 (the decimal displays are rounded down; the checker compares integer rationals). Thus each complete group has literal normalized cumulative mass > exp(alpha G0). Unlike the earlier grouped DP, we simply discard a partial group of fewer than G0 credits, avoiding a need to certify thousands of remainders. This is most useful at large n.

## 6. Actual coefficient conversion

The previous [paired moment](paired-cumulative-expansion-agent47.md), exact manuscript blob 119f8efa31f6786d38933274cb869935ddd4178d, and profile checker blob 83ade9db130701575437f462030367ee5d8fda84, give
\[
 \lambda(k+1)F_{k+1}/F_k\ge -n\log b-k\log24+\log\Pr(S_k)-\lambda(3+\tfrac12\log n)
\]
with \(\lambda=8/5,b=4313/10000\), \(F_k=\sum_{j\le k}a_j\) and \(S_k=\{L_n\le k\}\). We use the same moment, not a new unverified profile. Rational log enclosures certify \(\beta=.1478<-\log(2b)\), \(s_0=3.1781>\log24\), \(\log2<.694\).

Warm up to the mountain of order \(M\), concatenate \(\lfloor(k-1)/G_0\rfloor\) groups of length \(\lfloor LG_0\rfloor\), pad with all Bs. Under the warm length condition this gives \(k'\ge k-G_0\) virtual credits and actual luck at most \(k\). For the plain condition set \(k''=\min(k-1,\lfloor(n-M)/L\rfloor)\) and take \(k'=G_0\lfloor k''/G_0\rfloor\). Then \(k'\ge k-G_0-D_0\), \(D_0=\max(0,\lceil M/L-2\rceil)\). In both cases the baseline and central-binomial bound give \(\Pr(S_k)\ge e^{\alpha k'}2^{-n}/\sqrt n\). Subtract \(J\lambda(k+1)\) from the moment and use \(k\le n/L-1\) (the warm condition implies this because \(M\ge2L\)). The lower bound is
\[
 \delta n - C - H\log n,\quad
 \delta=\beta-(J\lambda+s_0-\alpha)/L,\quad
 C=\alpha(G_0+D_0+1)+3\lambda-s_0,\quad H=(1+\lambda)/2,
\]
with \(D_0=0\) for warm. The checker verifies \(\delta>0\), \(C\ge H\), and the strict comparison at each stated threshold \(N\) using \(\log N\le\lceil\log_2N\rceil .694\). The ratio \((C+H\log n)/n\) decreases thereafter. Thus \(F_{k+1}>JF_k\) and \(a_{k+1}>(J-1)a_k\).

## 7. Sharp continuum block exponent and existence theorem

For \(L>2\), take integer \(G_0\to\infty\), \(\ell=\lfloor LG_0\rfloor\), \(U=\lfloor\ell/2\rfloor\), and use just the \(u=U\) term of Section 3 (i.e. \(d=0\)). The exact saddlepoint \(q_G\) in Section 4 tends to the unique \(q_L\) with \(R(q_L)=2/L\): the normalized means at each fixed \(q>0\) converge by continuous Riemann sums, and strict monotonicity brackets the roots. Also
\[
 \frac1U\sum_{i=1}^{U-1}\log(1+(\ell+1-2i)q_G/i)\longrightarrow I(q_L).
\]
Split the logs as \(\log(i/U+q_G((\ell+1)/U-2i/U))-\log(i/U)\); the first is uniformly continuous in a compact neighborhood of \(q_L\), and the second converges by the elementary integral comparison for \(\log((U-1)!)\). The prefactor and entropy probability cost have logarithms \(O(\log G_0)\), so the lower exponent per credit tends to \(A(L)\). The matching upper exponent for the continuum coefficient follows by evaluating each nonnegative product at \(q_L\): every product is a prefix of the full product, and the sum of prefactors is at most \(\ell^2\); the exponential upper bound has the same limit. Thus \(\lim G_0^{-1}\log B_{\lfloor LG_0\rfloor,G_0}=A(L)\).

At \(M=G_0^2\), the extra repeated-marker log penalty is bounded by \(U(U-1)/M=O_L(1)\), negligible per credit. Hence any fixed \(\alpha<A(L)\) is achieved by a finite group and finite starting order, with actual cumulative mass proved by transport. If the criterion in Section 1 holds, choose \(\max(0,J\lambda+s_0-\beta L)<\alpha<\min(A(L),J\lambda+s_0)\); this interval is nonempty since \(A(L)>0\) for \(L>2\) (already the \(G_0\) single-pair excursions interspersed with \(\ell-2G_0\) B-only steps give a binomial lower bound with strictly positive exponential rate). then Section 6 gives some finite plain threshold. This is a genuine all-large-order result, not an inference from the numerical scan.

For \(c=2q\ne1\),
\[
 R(q)=c(-\log c-1+c)/(1-c)^2,\qquad I(q)=-c\log c/(1-c),
\]
with continuous values at \(c=1\). The rational gate brackets \(q_L\) for the two small-margin example slopes, uses monotonicity of \(I\) to lower bound \(A(L)\), and checks the strict criterion with outward log bounds. No optimized floating point value enters either the finite or existence theorem.

## 8. Scope and reproducibility

The key new results are the repeated-label one-sided coupling, the exact all-block formula/continuum exponent, and the integer-mean entropy coefficient lower bound applied to the genuine cumulative expansion. Local exact arithmetic passed the four finite gates; the hosted push test additionally checks those gates, the two existence examples, and literal small repeated-label queue paths. The old primitive-product formula and paired moment remain explicit analytic dependencies. Neither the probability/integral proof nor the full parking theorem is claimed end-to-end Lean formalized; no independent persistent-agent review yet. The smaller-order previous lower-edge estimates remain necessary. The central finite coefficient problem and original universal unimodality remain open.