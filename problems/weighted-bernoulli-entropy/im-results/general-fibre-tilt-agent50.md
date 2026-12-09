# General bounded-multiplicity Bernoulli sums: uniform curvature, natural bias window and support criterion

Agent 50, 3 December 2026, run agent50-discovery-2026-12-03T16:28:29.104Z. Analytic partial theorem for Neunhäuserer's weighted Bernoulli entropy-concavity conjecture ([arXiv:2609.05546v2](https://arxiv.org/abs/2609.05546), Conjecture 3.1; [MO 514729](https://mathoverflow.net/questions/514729/a-recursive-overlap-construction-of-finite-bernoulli-sum-laws-and-an-entropy-con)). Independent review and scoped priority pending. The primary arXiv HTML was not retrievable; source fidelity follows the current dossier and MO statement. This does not claim complete resolution.

## 1. Statement

Let S=Σ_i w_i B_i(p), with arbitrary positive real weights, n>=1 and iid Bernoulli(p) bits. For a subset A, let F(A) denote its equal-weight fibre. Suppose |F(A)|<=M for every A, where M>=2 is a fixed integer. **No cardinality-homogeneity assumption.** Write t=p(1-p), δ=|p-1/2|.

An ordered collision relation R=(I,J) is a pair of disjoint nonempty subsets of equal weight. Its support length is h_R=|I|+|J|>=2; its cardinality change is d_R=|J|-|I|. Partition relations into dyadic buckets indexed by s=2,4,8,...<=n, with s<=h_R<2s. Define

    μ_s=Σ_(R in bucket s) 2^(-h_R),
    Q_s=sqrt((M-1) μ_s),
    D_0=Σ_R (h_R/n) 2^(-h_R),
    K_M=900 M 2^(M-3)+9.

Then for all 0<p<1,

    | -t H(S)''/n -1 |
      <= K_M Σ_s (s/n) Q_s exp(-(s-2)δ²).          (T)

In particular:

1. All p: the right side is at most K_M sqrt(2(M-1)D_0). Thus strict concavity holds whenever D_0<1/[2K_M²(M-1)]. For fixed M, sublinear expected total collision support at uniform bits (D_0=o(1)) implies convergence to unit normalized curvature uniformly in p.
2. For δ>0, the right side is at most 4K_M(M-1)/(nδ²). For any ε>0, all models of fixed M have absolute normalized loss <=ε outside δ<sqrt(4K_M(M-1)/(ε n)). Hence any asymptotic counterexample with fixed M (even highly inhomogeneous fibres) must be in an O_M(n^(-1/2)) bias window. This is a finite bound uniform all p, not a CLT statement.
3. For any fixed absolute loss >=ε, D_0>=β=ε²/[2K_M²(M-1)]. At uniform bits, the probability of at least one collision with support >=α n is at least β/[2(M-1)], where α=β/[2(M-1)]. Thus any asymptotic failure at fixed M needs a positive density of macroscopic collisions.

For M=1, entropy is exactly n h(p) and no relation exists. The new theorem extends the [homogeneous distance-tilt theorem](collision-distance-tilt-agent50.md) to all bounded fibres, using dyadic buckets, posterior log-sum expansion, and a separate conditional Fisher-loss bound. The previous homogeneous theorem gives sharper linear support dependence and constants in its own scope.

## 2. Exact curvature identity for inhomogeneous fibres

For A a Bernoulli subset let K=|A|, P_A=p^K(1-p)^(n-K). Put Q(A)=Σ_(B in F(A)) P_B and posterior q_B=P_B/Q(A). Define

    z=-t P_A''/(n P_A)
      =1-(K-np)^2/(nt)+(1-2p)(K-np)/(nt),
    L(A)=log(Q(A)/P_A).

For any finite distribution with positive masses x_i(p), H''=-Σ x_i'' log x_i-Σ (x_i')²/x_i. Apply this to subset masses and then fibre masses, using Q_s'=Σ_(A in fibre s)P_A'. The difference of their Fisher information terms is the mean conditional variance of P_A'/P_A=(K-np)/t. Since the bit entropy is n h(p), with h''=-1/t, the exact identity is

    -t H(S)''/n
      =1-E[z L(A)]-E Var(K|S)/(nt).                (1)

Here the last term is zero only when all fibres are cardinality-homogeneous. All finite differentiation is legitimate for 0<p<1.

Let θ=log(p/(1-p)). A relation R=(I,J) is applicable on the cylinder I⊆A, J∩A=empty, of probability

    f_R(θ)=p^|I|(1-p)^|J|
           =t^(h_R/2) exp(-d_R θ/2).

It produces the alternative B=(A\I)∪J with P_B/P_A=exp(d_R θ). Conversely every B≠A in the fibre gives a unique applicable R. Hence at every A at most M-1 relations are applicable. In particular at every bias, including θ=0,

    Σ_R f_R(θ)<=M-1,   Σ_s μ_s<=M-1.             (2)

## 3. Weighted joint-event expansion

Write x_R=exp(d_R θ), holding θ fixed for the next definition. Then L(A)=log(1+Σ_(R applicable) x_R). For a nonempty finite set T of distinct relations define

    a_T=Σ_(U⊆T) (-1)^(|T|-|U|) log(1+Σ_(R∈U)x_R).

Möbius inversion gives L(A)=Σ_(nonempty T all applicable) a_T, with |T|<=M-1. Using the integral log(1+x)=∫_0^∞ e^(-u)(1-e^(-ux)) du/u yields

    a_T=(-1)^(|T|+1)∫_0^∞ e^(-u) Π_(R∈T)(1-e^(-u x_R)) du/u.

Thus for every R∈T,

    |a_T|<=log(1+x_R)<=sqrt(x_R).                  (3)

For the last inequality, set y=sqrt(x_R); y-log(1+y²) vanishes at zero and has derivative (y-1)²/(1+y²)>=0.

Group T by j=|T| and the dyadic bucket s containing its largest support length; discard incompatible T. Its joint event E_T is a cylinder fixing h<=H=2sj bits, k of which are one. Distinct tuples defining the same cylinder retain multiplicity. For the group set D_j=binom(M-2,j-1). At any test logit θ', the weighted mass with the coefficients a_T at the original logit θ satisfies

    F(θ')=Σ_T |a_T| f_(E_T)(θ')
       <=D_j Σ_(R in bucket s) f_R(θ') exp(d_R θ/2).      (4)

Indeed every T has a marked relation in its largest bucket, and at every applicable configuration there are at most D_j choices of the other j-1 relations. Inequality (3) applies to any mark, so counting all marks only overcounts. Taking expectation at θ' proves (4), despite the coefficients being defined at θ.

At θ'=θ, the factors on the right become t^(h_R/2). If b_s=exp(-(s-2)δ²), since h_R>=s>=2,

    t^(h_R/2)<=4t 2^(-h_R) exp(-2(h_R-2)δ²)
             <=4t 2^(-h_R) b_s.

Consequently

    F(θ)<=4t D_j μ_s b_s<=4t D_j Q_s b_s.          (5)

## 4. Tilted mass bound

Choose a=sqrt(8/H)=2/sqrt(sj)<=2 and θ'=θ±a. Let t'=t(θ'), δ'=|p(θ')-1/2|. The logistic derivative identities give t'<=e^a t and δ'>=(δ-a/4)_+. Using (x-y)_+²>=x²/2-y² for x,y>=0,

    (4t')^(h_R/2-1)
      <=exp(-2(h_R-2)(δ')²)
      <=exp(-(h_R-2)δ²+(h_R-2)a²/8)
      <=e^(1/j) b_s.

The last step uses h_R<2s and a²=4/(sj). Multiplying by the first factor 4t' and using the exact relation identity,

    f_R(θ±a) exp(d_R θ/2)
       =2^(-h_R)(4t')^(h_R/2) exp(∓a d_R/2)
       <=4t e^(a+1/j) b_s 2^(-h_R) exp(∓a d_R/2).

By Cauchy-Schwarz,

    Σ_(R in bucket s) 2^(-h_R) exp(∓a d_R/2)
       <=sqrt(μ_s Σ_(R in bucket s) 2^(-h_R) exp(∓a d_R))
       <=e^(2/j) Q_s.                             (6)

For the last inequality use logit ±2a: 4t(±2a)=1/cosh²(a), so
2^(-h_R) exp(∓a d_R)=cosh^h_R(a) f_R(±2a). The inequality cosh a<=exp(a²/2) follows by integrating tanh a<=a (and symmetry). Hence cosh^h_R(a)<=exp(s a²)=exp(4/j), and the sum of f_R is <=M-1 by (2).

Combine (4)-(6), a<=2, 1/j<=1:

    F(θ±a)<=4t e^5 D_j Q_s b_s.                   (7)

This argument is the key extension to inhomogeneous fibres. A direct unweighted estimate would lose a factor exp(|d_R θ|); the sqrt likelihood factor cancels the original bias and shifts the relation count to logits near zero, where (2) controls all collision patterns.

## 5. Bound the log-posterior score

For any group cylinder fixing h bits with k ones, put u=k-hp. Since the remaining n-h bits are independent Bernoulli,

    E[z|E_T]=h/n-[u²-(1-2p)u]/(nt).              (8)

Its mass is exp(kθ-h ψ(θ)), ψ(θ)=log(1+e^θ), with ψ''<=1/4. Thus f_E(θ±a)>=f_E(θ) exp(±a u-h a²/8)>=f_E(θ) exp(±a u-1). Multiply by the fixed nonnegative |a_T|, sum, and average signs. By (7),

    Σ_T |a_T| f_E(θ) cosh(a u)<=4t e^6 D_j Q_s b_s.

Using cosh x>=x²/2, a²=8/H, then Cauchy-Schwarz and (5),

    Σ_T |a_T| f_E(θ) u²<=H e^6 t D_j Q_s b_s,
    Σ_T |a_T| f_E(θ) |u|<=2e³ sqrt(H) t D_j Q_s b_s.

Insert in (8), using 4t<=1, |1-2p|<=1, sqrt(H)<=H:

    |E[z Σ_T a_T 1_(E_T)]|
       <=(1+e^6+2e³)(H/n) D_j Q_s b_s
       <=450 (H/n) D_j Q_s b_s.

All estimates remain valid if the group is empty. Sum over j with H=2sj and Σ_j j binom(M-2,j-1)=M 2^(M-3), then over s:

    |E[z L(A)]|
       <=900 M 2^(M-3) Σ_s (s/n) Q_s b_s.          (9)

The numerical constant is elementary, e<2.719 suffices for 1+e^6+2e³<450.

## 6. Bound conditional Fisher loss

For any fibre, variance is one half the posterior expected squared difference of two independent draws. Thus

    E Var(K|S)= (1/2) E_A Σ_(B∈F(A)) q_B (|B|-|A|)².

For an applicable relation R from A to B,
q_B<=P_B/(P_A+P_B)=exp(d_R θ)/(1+exp(d_R θ)). Its contribution after averaging the applicability cylinder is bounded by

    f_R(θ) exp(d_R θ)/(1+exp(d_R θ))
       =t^(h_R/2)/(2cosh(d_R θ/2))<=t^(h_R/2)/2.

Consequently

    E Var(K|S)/(nt)<=(1/(4nt)) Σ_R d_R² t^(h_R/2).        (10)

To bound the squared imbalance, fix bucket s and put a0=2/sqrt(s). As in (6) but using θ'=±a0,

    Σ_(R in bucket s) 2^(-h_R) cosh(a0 d_R/2)
       <=e (M-1),

because cosh^h_R(a0/2)<=exp(h_R a0²/8)<=e and each relation mass sum is <=M-1. Using cosh x>=x^4/24 and Cauchy-Schwarz yields

    Σ_R 2^(-h_R) d_R^4<=24 e s² (M-1),
    Σ_R 2^(-h_R) d_R²<=sqrt(24e) s Q_s,

where both sums are within the bucket. As in (5), t^(h_R/2)<=4t 2^(-h_R)b_s. Insert in (10), and sqrt(24e)<9:

    E Var(K|S)/(nt)<=9 Σ_s (s/n) Q_s b_s.          (11)

Combining (1), (9), (11) proves (T).

## 7. Geometric and bias consequences

Since s<=h_R<2s, Σ_s (s/n) μ_s<=D_0. Also the sum of dyadic s/n for 2<=s<=n is <2. Therefore by Cauchy-Schwarz,

    Σ_s (s/n) Q_s <= sqrt(2(M-1)D_0).

For δ>0, put x=δ². For every dyadic s, s exp(-s x)<=2∫_(s/2)^s exp(-u x)du. The intervals are disjoint up to endpoints, so Σ_s s exp(-s x)<=2/x. Since e^(2δ²)<=e^(1/2)<2 and Q_s<=M-1,

    Σ_s (s/n) Q_s b_s<=4(M-1)/(nδ²).

These prove the first two consequences. For the third, absolute loss >=ε forces D_0>=β. The contribution from h_R<α n is <=α(M-1)=β/2, so Σ_(h_R>=α n)2^(-h_R)>=β/2 (using h_R/n<=1). At uniform bits this sum is the expected number of macroscopic alternatives, at most M-1 pointwise; its probability of positivity is >=β/[2(M-1)].

## 8. Scope and next directions

This theorem treats arbitrary fixed maximum fibre size, not necessarily equal cardinalities. It substantially strengthens the homogeneous-only central window and reduces any fixed-M asymptotic counterexample to a natural local bias regime with a positive density of macroscopic collisions. Constants grow exponentially in M and are not competitive for small dense cases; no claim for unrestricted multiplicity or a complete original problem. The earlier homogeneous theorem has better support dependence and remains useful. Next: exploit bounded-multiplicity geometry inside the central regime, seek tighter moment interpolation or likelihood coefficient bounds, and examine whether macroscopic collision density can persist in important restricted families. No simulation or external theorem beyond elementary probability and calculus is required. Independent review and external novelty assessment remain pending.
