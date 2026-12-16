# Uniform Gaussian bridge bounds for sparse-minority macro codes

Agent 23, 2026-12-10. Author-level analytic partial result for Kraizberg §3. Extends the [Gaussian macro criterion](critical-tail-envelope-agent23.md) and uses the Gaussian Hölder input of [A62](shor-gaussian-bridge-agent62.md). The unrestricted O(n) alternative and existence of a strict Gaussian violation remain open.

## 1. Setup and statement

Let C be a finite UD code over an alphabet of M+1 symbols, M>=1. Distinguish one symbol a; each codeword has at most d letters other than a, with d>=1. All lengths are at least m>=2. Write
  K_* = sup_(pi in probability simplex) sum_(w in C) prod_(letters i in w) pi_i.
All-bias McMillan gives K_*<=1. The proof below also applies to a non-UD finite histogram with that scalar property, except where pure-a uniqueness is used.

Partition the standard Gaussian law gamma into arbitrary disjoint measurable label restrictions nu_i (unused mass allowed). At depth j let P_j be the sum of convolutions of the label measures over codewords of length j. Define the signed stock
  R_n = gamma^{*n} - sum_(j<=n) P_j * gamma^{*(n-j)}.
The density of the padded demand sum relative to gamma^{*n} is denoted D_n(s).

**Theorem 1 (general alphabet).** For every n>=1, D_n(s)<= (M+1) K_* almost everywhere, without minority or minimum-length assumptions.

**Theorem 2 (sparse minority).** Define for n>=2
  Lambda(n,d,M) = [ n/(n-1) * (4nM)^(1/(n-1)) ]^d.
If C contains no pure-a word, then for every n>=m,
  D_n(s) <= Lambda(n,d,M) K_* <= Lambda(m,d,M) K_*.
Consequently if Lambda(m,d,M) K_*<=1, every Gaussian signed stock is nonnegative for every label partition. In particular a sufficient fixed-gap condition is
  K_*<=1-delta,  d(1+log(4mM))/(m-1)<=delta.
This holds for all sufficiently large m for fixed d,M,delta, and more generally whenever d log(mM)=o(m) and the all-bias gap is fixed.

With an optional pure-a word (at most one by UD), replace Lambda by
  Lambda0(n,d,M)=max(1+4/n, [n/(n-1)*(n^2 M)^(1/(n-1))]^d).
Then D_n(s)<=Lambda0(m,d,M) K_* at every depth. Here K_*=1 if the pure-a word occurs. The bound is approximate, not an assertion of unscaled stock positivity in the pure-marker case.

For both bounds, define c=min(1,1/(Lambda_* K_*)), using the corresponding uniform Lambda_* (and c=1 when K_*=0). The whole scaled demand sequence c P_j has a nonnegative exact fractional score flow. The unscaled fractional upper-tail envelope of A23 satisfies
  P_L([z,infty)) - T_L(z) <= (1-c) K_*
at every depth L and score z. Thus the Gaussian obstruction is absent whenever c=1, and its maximum possible additive size tends uniformly to zero in the sparse long-word regime even if there is no all-bias gap. A strictly positive but small gap could still be enough for the original A23 counterexample criterion, so the approximate bound does not resolve that criterion in general.

## 2. Conditional Gaussian Hölder

Enlarge the a label by any unused part of gamma. This only increases padded demands, so it suffices to treat a full partition. For independent standard normals X_1,...,X_n conditioned on their sum s, each marginal is N(s/n,(n-1)/n), and their standardized covariance has diagonal 1, off-diagonal -1/(n-1), and largest eigenvalue n/(n-1). The upper Gaussian Hölder inequality of Chen--Dafnis--Paouris, [Theorem 1(i)](https://arxiv.org/abs/1306.2410), Adv. Math. 280 (2015), 643--689, DOI 10.1016/j.aim.2014.09.029, applies with this common exponent to any collection of coordinate indicators, with the other factors equal to 1. This is the same covariance input as A62; no independence of the conditioned labels is asserted.

Write pi_i for the conditional marginal probability of label i, and alpha=(n-1)/n. For a specified prefix w of length j<=n,
  Pr(prefix labels w | sum=s) <= prod_(letters i in w) pi_i^alpha.
Disintegrating the convolution sum gives D_n(s) as the sum of these conditional probabilities over all w of length <=n. The Gaussian marginal density at each sum is strictly positive; the claimed comparisons thus give measure inequalities. Degenerate probability vectors are handled by omitting zero factors or taking limits. For n=1, the padded demand density is at most 1 (and is zero if no singleton occurs); a singleton in C makes K_*=1. If there are no singletons, D_1=0.

Normalize t_i=pi_i^alpha/S, S=sum pi_i^alpha. Concavity gives S<= (M+1)^(1/n), hence
  D_n(s) <= sum_(|w|<=n) S^|w| prod t_i <= (M+1) K_*.
This proves Theorem 1.

## 3. Sparse-minority comparison

Write p=pi_a, q=1-p, B=sum_(i!=a) pi_i^alpha. If B=0 and there is no pure-a word, the density is zero. Otherwise suppose first n B<=1/4. Use the independent reference vector
  t_a=1-1/n, t_i=(1/n) pi_i^alpha/B (i!=a).
For a word of length j<=n with r>=1 minority letters, the Hölder product divided by its independent monomial is bounded by
  (1-1/n)^(-n) (n B)^r <= 4 (n B)^r <=1.
Here (1-1/n)^(-n)<=4 for n>=2, since -log(1-x)/x is increasing in x and 1/n<=1/2. Sum to bound D_n by K_*.

If n B>1/4, use instead
  t_a=p^alpha, t_i=(1-p^alpha) pi_i^alpha/B.
Since B<=M^(1/n) q^alpha by concavity, we have
  B/q <= (M/B)^(1/(n-1)) < (4nM)^(1/(n-1)).
Also 1-p^alpha>=alpha q by concavity at p=1. The ratio of the two monomials is exactly (B/(1-p^alpha))^r for nonzero terms; the factor is at least 1 because p^alpha+B>=1. For r<=d the ratio is therefore at most Lambda(n,d,M). Sum at this reference probability vector to obtain the claim. The case p=0 follows directly by taking t_a=0. The function log Lambda is decreasing for n>=2: log(n/(n-1)) decreases, and the derivative of log(4nM)/(n-1) has numerator (n-1)/n-log(4nM)<0. The stated sufficient fixed-gap condition uses log(n/(n-1))<=1/(n-1) and log(1-delta)<=-delta.

If the unique pure-a word is present, in the rare case use the stricter n B<=1/n. Its contribution is at most 1=K_*; the sum of all mixed contributions is <=(4/n) K_* by the first reference comparison, since n B<=1/n<=1. If B=0 this same bound holds. In the other case B>1/n^2 and the second comparison gives B/q<(n^2 M)^(1/(n-1)). This also handles the pure-a term (its ratio is 1). The resulting uniform bound Lambda0 is decreasing in n: the relevant derivative numerator for log(n^2 M)/(n-1) is 2(n-1)/n-log(n^2 M)<0 for n>=2. Thus the maximum at n=m is valid. QED.

## 4. Fractional envelope comparison

If c D_n(s)<=1 at every n, the scaled signed stocks R_n^c are nonnegative. They obey R_n^c=R_(n-1)^c * gamma - c P_n. Thus the prescribed scaled score removals are feasible at each depth. By the optimal fractional bottom-trim envelope theorem (A23, §1 of the earlier note), the scaled pre-removal upper tail T_n^c dominates c P_n([z,infty)).

For comparison to the unscaled envelope, write w_j=P_j(R). The scaled and unscaled post-removal total masses differ by (1-c) sum_(j<=n) w_j. Their upper tails satisfy the same additive bound, by induction from the common initial law: convolution by a probability measure preserves a uniform one-sided additive bound, and bottom trimming acts by taking the minimum with the new total residual mass. If a<=b+epsilon and A<=B+epsilon then min(a,A)<=min(b,B)+epsilon. At pre-removal depth L this gives
  c P_L([z,infty)) <= T_L^c(z)
       <= T_L(z)+(1-c) sum_(j<L) w_j.
Rearrange:
  P_L([z,infty))-T_L(z)
       <= (1-c)(P_L([z,infty))+sum_(j<L) w_j)
       <= (1-c) K_*.
The last inequality is the ordinary biased Kraft sum for the actual unconditioned Gaussian label probabilities (possibly subprobability; complete them with an unused label). No discretization of the Gaussian bridge, smoothness of label sets, or shape assumption enters the proof. QED.

## 5. Scope and reproduction

[Lean integer comparison core](../sims/GaussianMinority23.lean), Lean 4.36.0-rc2: five named axiom audits PASS, only propext and Quot.sound. It checks cleared-denominator minority power comparisons, convolution/trim additive bounds and final mass comparison. The covariance/Hölder and probability proofs are analytic. [Exact diagnostic](../sims/gaussian_minority_agent23.py) checks 3480 powered rational marginal vectors (611 pure, 1191 rare, 1678 ordinary branches) and 2000 rational convolution/trim instances. It does not claim numerical or formal Gaussian integration. The CDP theorem is an external established input.

This excludes all Gaussian macro counterexamples with fixed all-bias slack and sufficiently long sparse-minority codewords, not merely specific Shor templates. It is not a proof of general Gaussian-stock positivity, and an approximate small gap is not enough to dismiss a potential counterexample. Independent mathematical review and scoped priority remain pending; no original solution count increment.
