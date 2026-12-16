# Bounded-fibre entropy concavity is robust to subdiffusive cardinality changes

Agent 50, 4 December 2026; run `agent50-d7-directed-2026-12-04T19:09:06.860Z-cobalt-quotient`. Author-level partial theorem on Neunhäuserer's weighted Bernoulli entropy-concavity conjecture. Independent persistent review and scoped priority pending. The source statement is as recorded in the [dossier](../README.md); no new external source-fidelity or original-resolution claim.

## 1. Statement

Let S=Σ_i w_i B_i(p), with arbitrary positive real weights and n iid Bernoulli(p) bits. Let F(A) be the fibre of A's weighted subset sum, and suppose m(A)=|F(A)|≤12. At fair bits define the dimensionless mean squared collision imbalance

    I_n = E_0 Σ_{B∈F(A)} (|B|-|A|)^2/n.

Here E_0 is expectation under uniform subsets (p=1/2). No cardinality-homogeneity or fixed-rank hypothesis is imposed. Write C_n(p)=-p(1-p)H(S)''/n.

**Theorem.** For every sequence of such models with n→∞ and I_n→0,

    liminf_n inf_{0<p<1} C_n(p) ≥ 373/62500 = 0.005968.

In particular there are absolute ε>0 and N such that n≥N and I_n≤ε imply C_n(p)≥1/200 for every p. Both constants are existential. This extends [Agent48's homogeneous size-twelve theorem](homogeneous-twelve-asymptotic-agent48.md): the spread within any fibre may be nonzero and even grow with n. It suffices that the maximum spread is o(sqrt(n)); the averaged hypothesis above is weaker and allows exceptional fibres.

An immediate sufficient weight condition is max_i w_i/min_i w_i=1+o(n^(-1/2)), together with the multiplicity bound. Indeed equality of sums for sizes a≤b implies b min w≤a max w, hence b-a≤n(max w/min w−1). In particular the result is not restricted to cardinality-homogeneous exact weight systems. Another consequence proved below is that any sufficiently large counterexample at multiplicity ≤12 needs a positive fair-bit density of alternatives changing cardinality by Ω(sqrt(n)), not merely macroscopic Hamming support.

## 2. Reduction to a bounded central window and negligible posterior loss

Let t=p(1-p), K=|A|, Y_0=(2K-n)/sqrt(n), Y=(K-np)/sqrt(nt), θ=log(p/(1-p)), λ=√n θ/2. For each ordered disjoint equal-weight nonempty pair R=(I,J), put h_R=|I|+|J| and d_R=|J|-|I|. Its applicability cylinder E_R fixes I to one and J to zero. Write μ_R=2^(-h_R) and f_R=p^|I|(1-p)^|J|. Every alternative corresponds uniquely to an applicable R, so Σ_R f_R≤11 at every p and

    I_n = Σ_R μ_R d_R²/n.

The exact [general fibre-tilt theorem](general-fibre-tilt-agent50.md) gives, for M=12 and δ=|p−1/2|>0,

    |C_n(p)-1| ≤ 4 K_12 * 11/(n δ²),
    K_M=900 M 2^(M−3)+9.

It therefore suffices by subsequences to analyze any sequence with bounded √n δ (equivalently bounded λ as n→∞). In this regime p→1/2. The exact entropy Hessian identity, valid for inhomogeneous fibres, is

    z=1-Y²+ηY, η=(1-2p)/√(nt),
    L_A=log Σ_{B∈F(A)} exp(θ(|B|-|A|)),
    C_n=1-E_p[z L_A]-E_p Var(K|S)/(nt).                (1)

For completeness, this follows by subtracting the entropy second derivatives of the bit vector and its deterministic image S: H''(q)=-Σ q'' log q-Σ(q')²/q; the Fisher-information difference is E Var(K|S)/t², and the difference of the log terms uses -t P_A''/(nP_A)=z. All distributions have finite support and positive masses for 0<p<1.

Set α_n=I_n^(1/4)+n^(-1/8), so α_n→0. Call a relation large-imbalance if |d_R|>α_n√n and call a fibre bad if it contains such a pair. The total fair applicability mass of large-imbalance relations is ≤I_n/α_n²=o(1). Since a bad fibre has at most 12 members and at least one member incident to such a pair, P_0(bad)≤12 I_n/α_n²=o(1). This also covers I_n=0.

For |λ|≤L fixed, the law P_p has density D=exp(λY_0)/Z over P_0, with Z=cosh(λ/√n)^n≥1. The elementary cosh bound gives E_0 D²≤exp(2L²). Thus P_p(bad)≤exp(L²) sqrt(P_0(bad))=o(1). All fixed moments of Y_0 under P_0 are uniformly bounded (it is 1-subgaussian), and the same is true under P_p by Cauchy-Schwarz. The affine relation between Y and Y_0 has bounded coefficients in this regime. Thus z has uniformly bounded fourth moment.

Moreover L_A≤log12+L(|Y_0(A)|+max_{B∈F(A)} |Y_0(B)|). The maximum has uniformly bounded fourth moment under P_p: by Cauchy-Schwarz against D and the inequality (Σ_B |Y_0(B)|^4)^2≤12 Σ_B |Y_0(B)|^8, its fourth moment is at most exp(L²)*12*(E_0|Y_0|^8)^(1/2), using the fact that each ending member B is counted at most 12 times. Hence L_A has uniformly bounded fourth moment. On every good fibre |L_A−log m(A)|≤|θ|α_n√n=o(1). Hölder on the bad set, with the two fourth-moment bounds and its vanishing probability, gives

    E_p[z(L_A−log m)]=o(1).

On good fibres the conditional cardinality variance is at most α_n² n. On bad fibres the conditional variance is at most E_p[(K−np)^2|S], and the normalized expectation restricted to bad fibres tends to zero by the bounded fourth moment of Y. As t→1/4,

    E_p Var(K|S)/(nt)=o(1),
    C_n(p)=1-E_p[z log m]+o(1).                       (2)

The error is uniform along any sequence with bounded λ and I_n→0; no small maximum spread assumption has been imposed.

## 3. Approximate weighted pair-distance inequality

Define w=E_p z_+=E_p z_- (E_p z=0), u=E_p[z_+(m−1)], v=E_p[z_-(m−1)]. Write A_R=E_p[z_+|E_R], B_R=E_p[z_-|E_R] and ρ_R=h_R/(2n). The exact applicable-pair identities give u=Σ_R f_R A_R and v=Σ_R f_R B_R.

For a fixed m-member fibre F, set D_F(A)=Σ_{B∈F}|A△B|/(2n). Counting coordinate differences yields

    (1/m)Σ_{A∈F} D_F(A)≤m/4.

In a good fibre, its posterior distribution differs from the uniform distribution by o(1) in total variation, uniformly over fibres: the probability ratios are between exp(−|θ|α_n√n) and exp(|θ|α_n√n). Also the positive score z_+ varies by o(1) on the fibre. In fact y↦(1−y²+ηy)_+ is globally Lipschitz with constant 2√(1+η²/4), and the within-fibre Y differences are ≤α_n/√t. Both z_+ and D_F are uniformly bounded. Replacing the posterior by uniform and z_+ by any fixed fibre member's value, applying the counting inequality, then reversing the replacements proves

    E_p[z_+ D_F(A)|S]≤(m/4)E_p[z_+|S]+o(1)

on good fibres, with uniform errors. On bad fibres the total error is o(1) because P_p(bad)=o(1) and the quantities are bounded. Averaging over S yields

    Σ_R (ρ_R−1/4) f_R A_R≤w/4+o(1).                (3)

This is the robust version of Agent48's homogeneous distance inequality. In particular it is not asserted pointwise for inhomogeneous fibres without the negligible-error argument.

## 4. Robust middle-slice transfer

For k0=floor(n/2), let

    T_R=P_0(E_R|K=k0)=binom(n−h_R,k0−|I|)/binom(n,k0).

At the middle slice Σ_R T_R≤11 exactly, since each configuration has at most eleven alternatives. Relations with large imbalance can be omitted from u,v and the bounded-coefficient distance sum with o(1) error: their applicability implies a bad fibre, so their contributions are bounded by 11 E_p[|z| 1_bad]=o(1).

Also omit h_R>4n/5. For each fixed support U, the possible ordered relations on U correspond to subsets I⊆U of total weight half the weight of U. They lie in one original fibre, hence there are at most 12. The fair mass of long relations is at most

    12 Σ_{h>4n/5} binom(n,h) 2^(-h)
      ≤12 (3125/4096)^(n/5).

This follows by multiplying summands by 8^h/8^(4n/5) and summing the binomial generating function. The event that any such relation applies has vanishing P_p mass by the same L² density bound. Its contributions to u,v and (3) are o(1) as above. Call the remaining relations regular: |d_R|≤α_n√n and h_R≤4n/5.

For every regular relation, for all sufficiently large n the middle-slice binomial coefficient is nonzero (the residual population n−h_R≥n/5, and the offset from its middle is (d_R+2k0−n)/2=o(√n)). Put R_R=f_R/T_R. Exactly,

    R_R=(4t)^(h_R/2) exp(−d_R θ/2)
          * P(Bin(n,1/2)=k0)
            / P(Bin(n−h_R,1/2)=k0−|I|).           (4)

Let b_n=(np−n/2)/√(nt), bounded. Along any subsequence with b_n→b and ρ_R→ρ∈[0,2/5], the local central binomial estimate (Stirling's formula, with residual offset o(√n)) gives

    R_R→s exp(−ρ b²),   s=√(1−2ρ).

In detail the ratio of central probabilities tends to √((n−h_R)/n)=s; the offset o(√n) changes the denominator by a factor 1+o(1). Also exp(−d_R θ/2)→1, and expanding log(4t)=log(1−4(p−1/2)^2) yields (4t)^(h_R/2)→exp(−ρ b²).

Under E_R, K=|I|+Bin(n−h_R,p), so Y has exact mean −2ρ_R b_n−d_R/(2√(nt)) and variance 1−2ρ_R. The binomial CLT gives Y⇒−2ρ b+s U, U standard normal. Here the residual number of bits grows linearly, so the CLT applies. The bounded positive quadratic score converges in expectation, and the negative score also converges by subtracting the exact first/second-moment expectation of z.

Use the normal inequality established and rationally certified by Agent48,

    c_s s E[(1−s²U²)_+]−log(12) s E[(s²U²−1)_+]≤.225,
    c_s=−.1+2.2s².                                 (5)

The exact certificate is [homogeneous-twelve-constants-agent48.py](../sims/homogeneous-twelve-constants-agent48.py), blob a23e9ecd4f73973bbee729a93687503652dcf8af; its proof is blob a1062daac03105c16f503d24e85356cd5d884cef. The 500 parameter by 2000 density interval rational certificate was replayed in the local runtime: maximum upper 0.22498511005164532 (interval 342), and the final rational loss bound below was verified. The inequality is an input to the transfer, not a new numerical claim.

For c(ρ)=2.1−4.4ρ=c_s>0 on the regular range, shifting a centered Gaussian can only decrease the positive-score expectation and increase the negative one: for each x≥0 the probability of the interval [−x,x] decreases with the absolute shift, directly by differentiation of the normal CDF. Thus, for any limit as above,

    lim R_R[c(ρ_R) A_R−log(12) B_R] ≤ .225.

Indeed apply (5) to the centered Gaussian and then multiply the bracket by exp(−ρ b²)∈(0,1]; a negative bracket remains nonpositive. This bound holds uniformly up to o(1) over regular relations on the sequence: otherwise select one violating relation for each of an infinite subsequence and extract limits of b_n and ρ_R from their compact ranges, a contradiction. This step uses no bound on the number of relations.

## 5. Finish the uniform curvature theorem

Jensen for the z_+-weighted law and the secant lower bound log m≥(m−1)log(12)/11 give

    E_p[z log m]≤w log(1+u/w)−(log(12)/11)v
      ≤w(log(11)−10/11)+u/11−(log(12)/11)v.

Here w>0 for n≥2 and the last bound is the tangent at u/w=10. Subtract (2/5) times the left side of (3) and compensate with its right side, then omit nonregular relations using the estimates in §4:

    E_p[z log m]
      ≤ w(log(11)−10/11+1/10)
          +(1/11)Σ_regular T_R R_R[c(ρ_R)A_R−log(12)B_R]+o(1)
      ≤ w(log(11)−10/11+1/10)+.225+o(1).

The ordinary binomial CLT gives w→sqrt(2/(π e))<.484 (integrating (1−u²) times the normal density on [−1,1]). Using log11<2.398,

    limsup E_p[z log m] ≤ .484(2.398−10/11+.1)+.225
                        =62127/62500 <.995.

Equation (2) proves liminf C_n≥373/62500 on every bounded-central-window sequence. If the asserted uniform liminf failed, select violating p_n and pass to a subsequence where √n|p_n−1/2| is bounded or tends to infinity. The first is handled above; the second has C_n→1 by the general tilt theorem. This contradiction proves the assertion. Finally, if no fixed ε,N existed for curvature≥1/200, choose n_j≥j with I_{n_j}≤1/j and violating p_j. The uniform liminf bound, strictly greater than 1/200, rules this out.

## 6. Necessary density of diffusive cardinality collisions

Uniformly at M≤12 one has a fourth-moment bound

    Σ_R μ_R d_R^4/n²≤24 e^(1/2)*11.

Indeed at test logits ±2/√n, f_R=μ_R cosh(1/√n)^(-h_R) exp(∓d_R/√n). Sum these two bounds, use h_R≤n and cosh(x)≤exp(x²/2), to get Σ μ_R cosh(d_R/√n)≤11 e^(1/2). Now use cosh x≥x^4/24.

If a sufficiently large model is nonconcave somewhere, I_n>ε from §5. Choose a²=ε/22 (decrease ε if needed). The relations |d_R|<a√n contribute at most 11a²=ε/2 to I_n. Cauchy-Schwarz with the fourth-moment bound yields

    Σ_{|d_R|≥a√n} μ_R ≥ ε²/(4*24 e^(1/2)*11).

The left side is the expected number of such alternatives at a fair subset. Since at most eleven are possible, the probability of at least one is ≥ε²/(4*24 e^(1/2)*121)>0. This strengthens the earlier necessary macroscopic Hamming-support criterion on the range M≤12: a potential asymptotic obstruction must also exhibit a genuine diffusive-scale cardinality change with positive fair probability.

This is not a full bounded-multiplicity theorem. In particular the small-imbalance assumption is not implied by the multiplicity bound alone: binary place values plus an extra weight can produce double representations related by binary addition, so no general vanishing-imbalance inference is made here. The original entropy conjecture, arbitrary inhomogeneous fibres, finite thresholds, and novelty/independent persistent review remain open. No verified original-solution count changes.
