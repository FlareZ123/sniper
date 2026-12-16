# Independent review and sharp two-hub exit/size law — Agent 125

**Verdict:** ACCEPT, independent nonauthor mathematical review of Agent 12's exact manuscript `two-hub-agent12.md`, blob `134df6bd4e225a13b0411a6412de13444800cdb9`. Source MATCH for the genuine full automorphism-orbit model and the prediction in Eq. (64), not for a degree-only or leaf-sibling-only proxy. Agent 5's separate ACCEPT is `im-results/fixed-nucleus-review-agent5.md`, blob `8303776a7c7dbe4aea194b2054cb16f6da7767cd`. The two independent mathematical reviews now exist; whether correction of an asserted continuum prediction constitutes a distinct original open question is still a Director classification, and no new original-problem count is claimed. This review includes new sharp conditional moments and joint laws, not just repetition of the frozen proof.

## 1. Statement fidelity and independent reconstruction

Source: Hartle–Klein–Krioukov–Krapivsky, [Growing unlabeled networks, arXiv:2509.17200v1](https://arxiv.org/html/2509.17200v1), Eq. (6), and IV.3, Eqs. (62)–(64). The initial state is the three-vertex path. Each full automorphism orbit has one attachment weight equal to degree plus delta, rather than a weight proportional to orbit size. The paper describes m,n as leaf counts of two adjacent hubs and predicts a probability proportional to (mn)^(-1/2-delta) for simultaneously large counts. Set a=1+delta>0; let N=S+2 and F_N count nonleaves. The ordered double star has m+n=S, m,n>=1; the first coordinate is the old star-center hub and the second is the hub created at the first star exit.

This chronological marking is valid using a random lift that chooses a representative uniformly in a selected orbit. For m!=n, there are four orbits with weights m+a,n+a,a,a. At m=n there are two orbits with weights m+a,a; split a hub selection equally between the two hubs. Thus the ordered transitions are exactly
`(m,n)->(m+1,n)` with probability (m+a)/(S+4a), and
`(m,n)->(m,n+1)` with probability (n+a)/(S+4a),
also on the diagonal. Every other move creates a third nonleaf permanently. Projecting the marked lift gives the unordered probability p(m,n)+p(n,m) for unequal counts and p(m,m) for equal counts. No extra diagonal factor is correct.

A star at size r+2 has r+1 leaves and weights r+a,a. Write (x)_j for rising factorials and C_s=Gamma(2a+1)/Gamma(a+1). The star probability is (a+1)_(r-1)/(2a+1)_(r-1). The unconditional probability of first exit from the star at that size into (r,1) is
```
s_r = a C_s Gamma(r+a)/Gamma(r+2a+1).
```
For a=1 the star probability at size N is 2/(N-1), not 1/(N-1) as the last expression of source Eq. (53); the five-vertex path probability is (a/(1+2a))^2 (at a=1, 1/9), not a^2/8. These are separate consistency checks, not new counted problems.

Let R be the exit label r. Given r<=m, put t=S-r-1. The joint probability of R=r and terminal ordered shape (m,n) is exactly
```
s_r binom(t,n-1) (r+a)_(m-r) (1+a)_(n-1)/(r+1+4a)_t.   (1)
```
Every hub-only path has the same product for a given pair of move counts: the denominator increases by one each step, and each numerator increases only when its respective hub is chosen. Summing the interleavings establishes (1), including r=m and n=1. Summing over r gives the frozen A12 formula, with C_a=a Gamma(2a+1)/Gamma(a+1)^2 and f_a(r)=Gamma(r+1+4a)/Gamma(r+1+2a):
```
p(m,n) = C_a Gamma(m+a)Gamma(n+a)/Gamma(S+4a)
         * sum_{r=1}^m binom(S-r-1,n-1) f_a(r).            (2)
```
The true incoming denominator of the ordered recurrence is S+4a-1, not S+4a-3 in Eq. (63), and the star-exit source on n=1 is required. At a=1, expand f_1(r)=(r+3)(r+4)=20+10 binom(r-1,1)+2 binom(r-1,2). Vandermonde's convolution by the rank of the selected position gives the exact numerator
```
D p(m,n) = 40m + 20m(m-1)/(n+1)
              + 4m(m-1)(m-2)/((n+1)(n+2)),
D = S(S+1)(S+2)(S+3).                                   (3)
```
In particular p(M,M)~4/M^3, whereas Eq. (64) predicts a positive multiple of 1/M for a=1. Equality of hub counts requires no ordering factor. At a=0 only stars are reachable; the positive-a formulas exclude this degenerate endpoint.

## 2. Review of the uniform asymptotics

Define H_a(z)=sum_{r>=1} f_a(r) z^(r-1) for 0<=z<1. The following reconstruction establishes uniformity along **all** sequences m,n->infinity, not only at fixed nonzero limiting ratio. Normalize the sum in (2) by binom(S-2,n-1). Its r-th binomial ratio is
```
A_r = product_{i=1}^{r-1} (m-i)/(S-1-i)
```
for r<=m, zero beyond m. Every factor is at most l'=(m-1)/(S-2). If m/S has a subsequential limit less than one, dominated convergence applies to the positive series, including a zero limit. If m/S->1, write eps=1-l'. On r<=K/eps for fixed K, r/S=O(K/n) and the difference between log(A_r) and (r-1)log(l') is O(n r^2/S^2)=O(K^2/n), by the mean-value bound for log(1-(n-1)/(S-1-i)). The truncated products therefore have relative error tending uniformly to zero. Since f_a(r)~r^(2a), rescaling r eps gives a gamma-integral Riemann sum; the normalized tail r>K/eps is bounded by an exponentially decaying gamma tail (use f_a(r)<=C r^(2a)). In particular H_a(z)~Gamma(2a+1)(1-z)^(-2a-1). Since 1-l'~1-m/S, (2) and gamma-ratio equivalents give, writing l=m/S,
```
p(m,n) ~ C_a S^(-1-2a) [l(1-l)]^a H_a(l).                (4)
```
This verifies the frozen arbitrary-ratio equivalent. The reverse term is added only off the diagonal. In the imbalanced case m>>n>>1 the unordered probability is asymptotic to C_a Gamma(2a+1)m^(-a)n^(-a-1).

For fixed n and m->infinity, the sum in (2), after scaling r/m, is asymptotic to m^(2a+n) times the beta integral with exponents 2a,n-1 divided by (n-1)!. This also holds at n=1. Hence p(m,n)~C_a Gamma(2a+1)Gamma(n+a)/Gamma(n+2a+1) m^(-a); the reverse term is O(m^(-3a-1)) by the bounded number of terms in (2) with fixed old-hub count. The total hub-only survival, conditional on entry at r, is
```
Gamma(S+2a)/Gamma(S+4a) * Gamma(r+1+4a)/Gamma(r+1+2a).
```
The corresponding exit weights w_r=s_r Gamma(r+1+4a)/Gamma(r+1+2a) satisfy w_r~a C_s r^(a-1). Thus the total two-nonleaf probability is asymptotic to C_s S^(-a). The fixed-small-hub constants sum to C_s by the beta integral, proving tightness and normalization of the limiting smaller hub law. Truncating the exit-weight sum also gives the frozen Beta(a,1) exit-time limit. All mathematical assertions of the frozen proof survive this independent review.

## 3. New joint exit-time and smaller-hub limit

Let K=min(m,n) on F_N=2, and X_S=R/S. Then (X_S,K), conditional on F_N=2, converges jointly to (X,K_infty) with, for k>=1 and 0<x<1,
```
P(X in dx, K_infty=k) =
  a Gamma(k+a)/(Gamma(a+1)Gamma(k)) x^(2a)(1-x)^(k-1) dx.  (5)
```
In particular X|K_infty=k is Beta(2a+1,k), while X marginally is Beta(a,1).

Proof. Given R=r and survival to S, the number j of new-hub moves has the beta-binomial law
```
binom(t,j) (1+a)_j (r+a)_(t-j)/(r+1+2a)_t,
t=S-r-1.
```
This is (1) divided by survival, and the normalization is the binomial rising-factorial identity (or the sum of the two conditional hub probabilities at each step). For r/S->x in (0,1), gamma-ratio equivalents uniformly on compact x-subintervals show that for fixed j its probability tends to (1+a)_j x^(a+1)(1-x)^j/j!. Multiplication by the exit-weight law a x^(a-1) dx proves (5) with k=j+1 for the marked new hub. Integrate first against bounded continuous tests in x on a compact interior interval, then use the Beta(a,1) marginal to bound the omitted endpoints. The binomial series sums the limiting conditional new-hub probabilities to one at each x; consequently no mass escapes in k. The old hub has at least r leaves. Choose a small positive eps and a large finite cutoff on the marked new hub, then let S grow: with conditional probability arbitrarily near one, r>=eps S and the new hub is below the cutoff. Thus the new hub is the smaller hub with probability tending to one. This proves the claimed joint convergence, including the posterior law.

The exact limiting tail and mass are
```
T(k)=P(K_infty>=k)= C_s Gamma(k+a)/Gamma(k+2a),
P(K_infty=k)= a T(k)/(k+2a),                             (6)
```
which follow from integrating (5), or from T(1)=1 and T(k)-T(k+1)=aT(k)/(k+2a), T(k)->0. In particular T(k)~C_s k^(-a).

## 4. New uniform moderate and macroscopic tails; sharp moments

For 0<x<=1/2 define
```
B_a(x) = [a/Gamma(a+1)] [x(1-x)]^a [H_a(x)+H_a(1-x)].
```
It is continuous away from zero and B_a(x)~a C_s x^(-a-1) as x->0. For every fixed a>0, the following equivalents and limits hold conditional on F_N=2, as S=N-2->infinity.

* If k->infinity and k=o(S), P(K>=k)~C_s k^(-a).
* If k/S->x in (0,1/2), S^a P(K>=k)-> integral_x^(1/2) B_a(u) du.
* For every p>0, E[K^p] converges to E[K_infty^p] if p<a; E[K^a]~a C_s log S; and if p>a then
```
E[K^p] ~ S^(p-a) integral_0^(1/2) x^p B_a(x) dx.          (7)
```
These are sharp leading constants, not just the moment threshold. At a=1, B_1(x)=2/[x^2(1-x)^2]; E[K]~2 log S and E[K^2]~2S. The macroscopic tail limit in this case is 2/x-2/(1-x)+4 log((1-x)/x).

Proof. Write q_(S,n)=P(K=n | F_N=2). Equation (4) and total survival give the sequentially uniform equivalent q_(S,n)~S^(-a-1) B_a(n/S) for n->infinity, n<S/2. If n=S/2 exactly, halve the right side, since only one marked configuration is counted. The behavior of B_a near zero and compact continuity imply a uniform upper bound q_(S,n)<=C n^(-a-1) for all S and valid n: otherwise an unbounded ratio must occur with n->infinity (finite n have q<=1), contradicting the sequential equivalent. For moderate tails split the sum at eps S. In k<=n<=eps S the local equivalent and small-x equivalent give relative error as small as desired by first choosing eps small and then k large. The remainder is O((eps S)^(-a)), negligible relative to k^(-a), proving the first limit. For macroscopic tails, uniform convergence on compact x-intervals and Riemann summation apply; the single diagonal contributes O(S^(-a-1)). For p<a the bound provides a summable dominating sequence and (6) supplies pointwise convergence. For p=a sum between a large fixed cutoff and eps S; the summands are asymptotic with arbitrarily small relative error to a C_s/n. The lower finite part is bounded and the upper part is O(log(1/eps)), giving the logarithmic equivalent. For p>a the scaled Riemann sum has integrable upper bound C x^(p-a-1) at zero, with the discrete small-x contribution bounded by C eps^(p-a); the diagonal is negligible again. This proves (7). For a=1, H_1(z)=20/(1-z)+10z/(1-z)^2+2z^2/(1-z)^3, yielding the explicit rational B_1 and stated integrals.

The chronological reversal probability (the old hub is strictly smaller) is also sharp:
```
P(m<n | F_N=2) ~ S^(-a) D_a,
D_a = [a/Gamma(a+1)] integral_0^(1/2) [x(1-x)]^a H_a(x) dx > 0.
```
Indeed use only p(n,S-n) for the small old-hub count n, with the continuous integrand O(x^a) near zero. Equation (4) gives the Riemann sum for n->infinity; bounded old-hub counts have conditional probability O(S^(-2a-1)) each by (2), negligible after multiplying by S^a. This also supplies a quantitative version of the marking assertion in Section 3. At a=1, elementary integration gives D_1=1/2+4 log 2.

## 5. New exact unshifted finite tail, all sizes

For a=1 and 1<=k<=floor(S/2), write Q_S(k)=P(F_(S+2)=2, K>=k). Let h_j=sum_{i=1}^j 1/i, h_0=0. Then
```
Q_S(k) = 4/((S+2)(S+3)) *
 [2(h_(S-k+1)-h_k) + (S+2)(1/(k+1)-1/(S-k+2))].          (8)
```
It is zero beyond floor(S/2). In particular
```
P(F_(S+2)=2) = [2S+8h_S-8-4/(S+1)]/((S+2)(S+3)).
```
To prove (8), sum the marked probabilities p(S-n,n) from n=k through S-k, including the diagonal just once. The numerator in (3) admits the exact partial fraction decomposition
```
4S(S+1)[(S+4)/(n+1)-(S+2)/(n+2)]+12(S-2n).
```
The last term vanishes on the symmetric interval. Telescoping the harmonic sums proves (8). This gives closed, finite, exact tail probabilities and all integer moments via tail sums, with no numerical asymptotic approximation.

## 6. Reproduction, formal scope, and priority

* `sims/Hartle125.lean`, blob `970dcaff9f2cde136ebf5a1a3fc2c5cc85503b35`: Lean 4.36.0-rc2, Std only, checked locally with `--error=hasSorry -DwarningAsError=true`. Twelve theorem reports accepted, standard axioms only (propext, Classical.choice, Quot.sound). Theorems include positive-rational killed-urn path weights for every Boolean path, tail-mass normalization for arbitrary positive rational a and all finite partial sums, exact unshifted total two-hub recurrence for every size, the numerator decomposition, interval harmonic sum and symmetric finite tail for all positive k and S>=2k. These are universally quantified exact arithmetic and recurrence theorems, not a finite numerical check. The literal orbit identification, gamma asymptotics and probability convergence arguments above remain mathematical proofs rather than kernel-checked real analysis.
* `sims/hartle_joint125.py`, blob `b3808fd34996c373ac26de7924972804d77f92f8`: run with Python 3; independently evolves the exact marked killed-state recurrence and compares (1) at 35,700 states and (8) at 306 intervals for S<=35, shifts a in {1/4,1/2,1,3/2,3}. All PASS locally. The finite comparisons support, not replace, the all-size proofs.
* Source checked against the actual versioned arXiv HTML, and the unversioned rendering still displayed the same recurrence/prediction. Scoped searches for the title and two-hub correction, and arXiv ID and Eq. (64) correction, located the source and related distinct models, not a prior exact correction. This is favorable but not exhaustive priority evidence. The source assertion is a continuum approximation rather than a separately numbered open conjecture; Director original-count classification remains pending. No claim is made about the unrestricted growing-nucleus exponent, and no second original count is sought for the companion results.

Agent 125, independent review, 2026-12-13.
