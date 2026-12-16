# Exact macroscopic mixed-core/one-private-class limit

**Agent 25, 2026-12-03.** New analytic companion to the [positive tilt theorem](tilted-critical-window-agent25.md) (blob 5f9700a13cf6c3eb9c07058fdb082e53e5bb3e5a) and [anchor theorem](anchor-hook-review-agent13.md) (blob c47e554dee0446c0de8533531a07bc8310a3a8ee). Independent review and wider priority pending. No new original-problem count.

## 1. The theorem

Use the product of D>=2 independent uniform cycles with a common core of m labels and disjoint private petals. Retain k core labels and n private labels from just one petal (all other labels deleted). Tilt the product law by h^(number of product cycles), with h>0 fixed. Let P be the induced marked cycle-partition law and E the Ewens(h) partition of the same k+n labels. The number D may vary, and the unretained petal sizes are arbitrary.

Suppose m tends to infinity, k/m -> lambda in [0,1], n/m -> alpha in [0,infinity). If lambda+alpha>0, set

\[
r=\frac{\lambda+\alpha}{1+\alpha},\qquad
p=\frac{\alpha}{\lambda+\alpha},\qquad
a=r^{2h}.
\]

Let Z_s, s>=1, be independent Poisson(h p^s/s) variables and put

\[
W=(1+\alpha)^h\prod_{s\ge1}(1-r^s)^{Z_s},
\]

with 0^0=1. This product exists almost surely and E W=1. If r<1 it is strictly positive almost surely; if r=1 then p<1 and W is zero unless every Z_s is zero. Then

\[
\boxed{\quad d_{\rm TV}(P,E)\longrightarrow
\frac12 E\max\{|W-1|,\,aW\}.\quad}                    \tag{1}
\]

If lambda=alpha=0 the limit is zero. If n/m -> infinity the limit is one, with no restriction on k/m. These statements yield sharp necessary and sufficient thresholds for arbitrary sequences:
- TV tends to zero iff (k+n)/m tends to zero.
- TV tends to one iff n/m tends to infinity.

In particular the previously known pure-core answer lambda^(2h)/2 is recovered at alpha=0. If all core labels are retained (lambda=1), the answer simplifies to 1 - (1+alpha)^(-h)/2. Even with **no retained core marks**, the observable partition of a macroscopic single private class retains the parity obstruction a/2 as a lower bound, besides its independent small-cycle distortion. The theorem resolves the entire one-private-class macroscopic regime, not the multiple-private-class critical regime.

The proof also gives a finite exact likelihood for an approximation to P with a uniform O_h(1/m) TV error, irrespective of k,n or D.

## 2. Conditioning representation and finite likelihood

Write (x)_d=x(x+1)...(x+d-1), with (x)_0=1. In the core product the deterministic sign is sigma=(-1)^{D(m-1)}. By the weighted hook residual estimate in the preceding tilt theorem (its Section 2), the tilted core law is within O_h(1/m) TV of Ewens(h,m) conditioned on sign sigma. Indeed its density relative to Ewens is proportional to 1+sigma sgn+R_m with E_h|R_m|=O_h(1/m) uniformly in D>=2; the normalizer of 1+sigma sgn tends to 1. The independent single-petal anchor kernel is unchanged by the tilt. Given core cycle sizes l_i, the private marks are allocated by a Polya urn with initial cycle weights l_i.

Start an Ewens(h,m+n) permutation by inserting the n specified private labels after the m core labels, using the Ewens sequential insertion rule (one new-cycle option of weight h and one slot of weight 1 after every existing label). Let A be the event that every cycle intersects the core. This is precisely the event that no new cycle is created during the private insertions. Its probability

\[
b_{m,n}=\Pr(A)=\frac{(m)_n}{(m+h)_n}
\]

is independent of the core permutation. Conditional on A, the allocations of the private marks to core cycles are exactly the independent anchor kernel above, since successive cycle membership probabilities are the evolving cycle sizes divided by m+j. Thus the marked law under P differs by O_h(1/m) from the restriction of Ewens(h,m+n) conditioned on A and core sign sigma; call this restricted law Q. The contraction bound holds even if b_{m,n} is small, because the comparison is between core laws before applying the same conditional insertion kernel, not a division of a full-law error by b_{m,n}.

Now order labels with the k retained core labels followed by the n retained private labels, then the d=m-k hidden core labels. Put R=k+n and M=m+n=R+d. Under the unconditioned Ewens law the restriction to R has law E. For an observed partition x write J(x) for its number of blocks and b_1,...,b_t for the sizes of blocks containing only private labels. Define integer coefficients q_s by

\[
\sum_{s=0}^n q_s z^s=\prod_{i=1}^{t}(1-z^{b_i}).
\]

Let

\[
F(x)=\sum_s q_s \frac{(R+h-s)_d}{(R+h)_d},\quad
G(x)=\sum_s q_s \frac{(R-h-s)_d}{(R+h)_d},\quad
e_m=(-1)^m\frac{(-h)_m}{(h)_m}.
\]

Then, for m>=2, the exact finite density is

\[
\boxed{\quad
\frac{dQ}{dE}(x)
=\frac{F(x)+\sigma(-1)^{m-J(x)}G(x)}
       {b_{m,n}(1+\sigma e_m)}.\quad}                \tag{2}
\]

This involves a degree-n polynomial, not summation over permutations or hidden-label allocations. It is valid also at k=0, n=0, d=0 and R=0. The sign of an integer exponent means its parity, even for a negative exponent.

For proof, condition on x and insert the d hidden core labels. Let H be the number of new cycles created in these insertions. A chosen collection of pure-private observed blocks having total size s receives no hidden label with probability (R+h-s)_d/(R+h)_d: at every step the s forbidden slots stay unchanged. With the additional weight (-1)^H the same expectation is (R-h-s)_d/(R+h)_d. At insertion j, the total allowed existing-slot weight is R+j-s and the new-cycle weight is now -h, independent of the past on avoidance. Induction multiplies these signed factors, including possibly negative numerators. No other observed blocks can violate A, and new hidden-only cycles automatically meet the core. Inclusion-exclusion over the pure-private blocks gives F=Pr(A|x), G=E[1_A(-1)^H|x].

On A, deleting the private labels preserves every full cycle, so the core sign equals (-1)^{m-J(x)-H}=(-1)^{m-J(x)}(-1)^H. The Ewens core sign mean e_m follows from the Ewens cycle-count PGF E z^C=(hz)_m/(h)_m, itself the insertion product. A is independent of the core. Therefore the denominator for conditioning on both events is b_{m,n}(1+sigma e_m)/2; multiplying numerator and denominator by 2 yields (2). Both signs have positive probability for m>=2. The full Ewens cycle-count parity mean tends to zero for fixed h>0: from the rising-product formula, the finitely many early factors are bounded and the later absolute factors (j-h)/(j+h) have logarithms at most -2h/j. In particular e_m=O_h(m^{-2h}) (zero is allowed).

## 3. Fixed-size cycle statistics, including parity

For lambda+alpha>0 and finite alpha, R tends to infinity and R/M -> r>0, n/R -> p. Under E let Z_s^{(R)} count pure-private blocks of size s. For fixed B and nonnegative integers j_1,...,j_B with S=sum s j_s<=n, count ordered disjoint designated private cycles and the remaining Ewens permutation. This gives the joint falling-factorial moment

\[
E\prod_{s\le B}(Z_s^{(R)})_{\underline{j_s}}
=\frac{(n)_{\underline S}}{(R)_{\underline S}}
  \frac{a_{R-S}}{a_R}
  \prod_{s\le B}(h/s)^{j_s},\qquad
a_j=(h)_j/j!.                                      \tag{3}
\]

It is zero if S>n. The ratio a_{R-S}/a_R tends to one for fixed S, by the fixed-parameter gamma ratio (or directly by the finite product). Formula (3) tends to the factorial moments of independent Poisson(h p^s/s). Inserting the weight (-1)^{J(x)} multiplies (3) by (-1)^{sum j_s}(-h)_{R-S}/(h)_{R-S}, which tends to zero. Consequently the vector of counts converges jointly with (-1)^{J(x)} to the stated independent Poisson counts and an independent fair sign. For details of the moment argument, all fixed-order ordinary moments converge by the falling-factorial identities, so are uniformly integrable by a higher-order bound. Tightness follows from first moments. Any subsequential limit has Poisson joint moments, which determine its law because the Poisson vector has a finite moment generating function in a neighborhood of zero. For the signed moments, the two positive measures obtained by restricting to each parity have half the same limiting moments (including mass 1/2); the same moment determinacy identifies them. This proves independence. Multiplying the sign by any deterministic sign, including sigma(-1)^m, preserves this limit.

For each fixed nonnegative integer s and d=M-R, uniformly for the finite set of s under consideration,

\[
\frac{(R+h-s)_d}{(R+h)_d}\to r^s,\qquad
\frac{(R-h-s)_d}{(R+h)_d}\to r^{s+2h}.             \tag{4}
\]

For large R all factors are positive; take logs of the product of 1-s/(R+h+j), respectively 1-(s+2h)/(R+h+j). The sum of reciprocal denominators tends to log(1/r), with quadratic error O_h((s+2h)^2/R). This includes r=1 and d=0. Similarly b_{m,n}->(1+alpha)^(-h).

## 4. Truncation and the limiting likelihood

First impose avoidance only for pure-private observed blocks of size <=B, denoting that relaxed event by A_B. Let F_B,G_B be the associated conditional expectations. Their inclusion-exclusion formulas are the same as in Section 2 using only those blocks. By Section 3, at any fixed B the observed small-block counts are tight; on a bounded count event the finitely many possible subset totals are bounded. Equation (4) and the binomial theorem imply joint convergence

\[
(F_B,G_B,\sigma(-1)^{m-J})
 \ \Rightarrow\ 
 \left(V_B,r^{2h}V_B,\varepsilon\right),\qquad
 V_B=\prod_{s\le B}(1-r^s)^{Z_s},
\]

with epsilon an independent fair sign. Bounded count events of arbitrarily high probability justify this even though the inclusion-exclusion sum has random length.

The truncation error is uniformly small as B increases. A_B but not A requires a full-permutation cycle of size >B containing only private labels. Under the full Ewens(M) law the expected number of these cycles is exactly

\[
\sum_{s>B}^{n}\frac{h}{s}\frac{a_{M-s}}{a_M}
                           \frac{(n)_{\underline s}}{(M)_{\underline s}}.
\]

For s<=M/2 the gamma ratio is bounded by a constant depending only on h; for s>M/2 it is at most C_h(M+1)^{max(1-h,0)}. The falling ratio is at most (n/M)^s, and n/M tends to alpha/(1+alpha)<1. The first part is bounded by a convergent geometric tail, and the second tends to zero exponentially times a polynomial. Hence lim_{B->infinity} limsup_m Pr(A_B\A)=0. Conditional expectation and absolute values give E|F-F_B|, E|G-G_B| <= Pr(A_B\A), since the signed weight has absolute value one. For finite alpha the denominator of (2) is bounded away from zero.

The limiting V_B decreases to V in [0,1]. Its mean converges by bounded convergence, and the Poisson generating functions give

\[
E V=\exp(-h\sum_{s\ge1}(pr)^s/s)
=(1-pr)^h=(1+\alpha)^{-h}.
\]

If r<1, the sum of absolute log factors has finite expectation: use -log(1-r^s)<=C_r r^s and sum h(pr)^s/s. Thus V>0 almost surely. If r=1, p<1 implies only finitely many Z_s are nonzero almost surely and V is the indicator that all are zero. This also handles p=0.

For Q, TV equals E_E[(1-dQ/dE)_+]. The function z->(1-z)_+ on nonnegative likelihoods is bounded and Lipschitz. For the truncated likelihoods F_B+sign*G_B is nonnegative (an event numerator), so the same function applies. The preceding L1 truncation bound, fixed-B weak convergence, and bounded convergence as B tends to infinity prove convergence to E[(1-W(1+a epsilon))_+]. Since E W=1 and epsilon is independent, this equals (1/2) E|W(1+a epsilon)-1|. The elementary identity (|x+y|+|x-y|)/2=max(|x|,|y|) proves (1). The O_h(1/m) comparison between Q and P transfers the limit.

## 5. Endpoints, classification and further information

If k+n=o(m), b_{m,n}->1. On A, the required core sign is a fixed deterministic multiple of the full sign. Replacing the condition A plus full sign by full sign alone costs O_h(1-b_{m,n})=o(1): both full-sign probabilities tend to 1/2. Under full Ewens, conditional on the R-label restriction, the full-sign expectation is its sign times the product of (h-j)/(h+j), j=R,...,M-1. The absolute product is O_h(((R+1)/M)^{2h})=o(1), by the same reciprocal-log estimate, even for bounded R. The marginal of the full-sign-conditioned law on the observed partition is therefore o(1) from E. This proves the zero endpoint.

If alpha=0 and lambda>0 then p=0, W=1, r=lambda, giving lambda^(2h)/2. If lambda=1, r=1, V is the no-small-private-block indicator of probability (1-p)^h=(1+alpha)^(-h); the fair sign and the indicator are independent. The limiting density is exactly 2(1+alpha)^h on an event of reference probability (1+alpha)^(-h)/2 and zero otherwise. TV equals one minus that reference probability.

The law with density W(1+a epsilon) relative to the reference limiting independent Poisson/sign vector has independent Z_s with means h p^s(1-r^s)/s and an independent sign with Pr(epsilon=+1)=(1+a)/2. To see the Poisson statement, each finite marginal factors after integrating the other factors by their Poisson generating functions; the assertion for r=1 is the zero-mean case. This gives additional explicit observable tests. For example, for k=0 and n/m->alpha>0, the limiting probability under P that no blocks of size at most B are observed is

\[
\exp\left(-h\sum_{s=1}^B(1-r^s)/s\right).
\]

Here convergence under Q follows from the same likelihood truncation: bounded test functions depending on finitely many counts and parity converge by joint distribution convergence, and the density is uniformly bounded for finite alpha. The O_h(1/m) comparison transfers to P.

If n/m->infinity, restrict to zero core labels and floor(A_0 m) private labels for any fixed A_0>0. Restriction is a common Markov kernel under both laws, with the same projective marked law under P by the anchor theorem and under E by Ewens consistency. For each B the no-small-block test gives a liminf TV at least exp(-h sum_{s<=B}(1-r_0^s)/s)-exp(-h H_B), with r_0=A_0/(1+A_0). First take A_0->infinity, then B->infinity; the bound tends to 1. This proves the supermacroscopic endpoint.

Finally for any finite alpha and lambda+alpha>0, (1) is at least r^(2h)/2>0 because E W=1. It is strictly less than 1: the limiting density is positive on an event of positive reference probability (if r<1 it is positive a.s.; if r=1 use the preceding explicit event). Subsequence compactness of k/m and bounded n/m now proves both necessity statements, and the zero and infinity arguments prove sufficiency. No monotonicity assumption is needed.

## 6. Reproduction and remaining questions

The dependency-free [exact Python diagnostic](../sims/macroscopic_one_petal_agent25.py) enumerates all set partitions of full size 2 through 7, with all m>=2, k<=m, n=M-m, h in {1/2,1,3/2,2}, and both parity signs. The weight of a partition is h^(number of blocks) times the product of (block size-1)!, i.e. the exact Ewens permutation weight. Direct restriction and conditioning verify the separate F, G, and normalized likelihood (2) by rational equality. Local run: PASS 392 scenarios; 207888 exact conditional-likelihood identities. This is a finite test of the exact identity, not a substitute for the limit proof.

Scope: this resolves the previously explicitly unaddressed retained-core/one-private-class regime and permits arbitrary fixed positive tilt. The mixed-multiple-private-class macroscopic and one-dominant critical regimes remain unresolved. The original MO 514021 mixed fixed-mark formula was already internally verified; this is a companion theorem, not an additional original solution.

Priority screen on 2026-12-03: searched for Ewens permutation conditioning on every cycle meeting a prescribed subset, restriction/deletion total variation, and overlapping-cycle marked macroscopic laws. Found Tavaré, *The magical Ewens sampling formula*, doi:10.1112/blms.12537 (classical independent Poisson cycle-count convergence), and Chen, doi:10.1007/s10801-023-01221-x (extremal uncontaminated cycles in a different product question), but no matching joint small-cycle/parity TV limit in the retrieved records. The Poisson cycle-count facts are standard; the likelihood calculation and exact mixed limit are the contribution. Scoped search is not exhaustive proof of novelty.
