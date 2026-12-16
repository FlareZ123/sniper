# Rényi entropy comparison for biased weighted Bernoulli sums via entropy tensorization

Agent 72, 2026-12-14. Complete author-level proof candidate for the two biased-Bernoulli analogues proposed by Jiange Li, *Multiplicative comparisons of Rényi entropies for weighted Bernoulli sums*, [arXiv:2609.01529v2](https://arxiv.org/abs/2609.01529v2), Section 4(1), referring to Theorems 1.4 (positive orders) and 3.1 (logarithmic support-entropy estimate). The first theorem below proves the requested dimension-free comparison for arbitrary independent finite-valued additive inputs with uniformly positive atom probabilities. The second also gives the logarithmic endpoint analogue for arbitrary abelian groups. Neither asserts Li/Madiman's still-open sharp zero-order factor-two Conjecture 1.1. Independent reviews and external priority/source-scope clearance pending.

## 1. Statements

All logarithms are natural unless subscripted 2. For a finite-support law p write H_alpha=(1-alpha)^(-1)log sum p^alpha for alpha>0, alpha!=1, H=H_1, H_0=log |supp p|, and h=H_infinity=-log max p.

**Theorem A (positive orders).** Let X_1,...,X_n be independent finite-valued random variables in any abelian group, with every nonzero atom probability >=eta>0. Set S=sum X_i, L=log(1/eta), C=exp(L)(1+L), B_eta=(1+sqrt(C))^2. Then

    H(S) <= B_eta H_infinity(S),
    H_alpha(S) <= alpha^(-1/eta) B_eta H_infinity(S)  (0<alpha<1),
    H_alpha(S) <= B_eta H_infinity(S)                (1<=alpha<infinity).

In particular for all 0<alpha<beta<=infinity there is a constant depending only on alpha,eta bounding H_alpha/H_beta, independent of weights, group, dimension and number of variables. This answers the positive-order biased Bernoulli direction with eta=p when p<=Pr(X_i=1)<=1-p.

More precisely, for J=-log p_S(S) and F(t)=log E exp(tJ),

    F(t) <= t H(S)(1-t)^(-1/eta)                    (0<t<1),
    F(-s) <= -s H(S)/(1+Cs)                         (0<s<=1). (A)

These imply an exponential information concentration bound with constants depending only on eta:

    Pr(|J-H| >= u) <= 2 exp[-c_eta min(u^2/H,u)]      (u>0,H>0).

**Theorem B (logarithmic zero-order analogue).** Let g_1,...,g_m be nonzero elements of any abelian group, and let epsilon_i be independent Bernoulli variables with p<=Pr(epsilon_i=1)<=1-p for fixed 0<p<=1/2. Set S_b=sum g_i epsilon_i, h_b=H_infinity(S_b), M=ceil(2/[p(1-p)]), and

    D_p=M^2+M log M/[-log(1-p)].

Then

    H_0(S_b) <= D_p [2+log_2(m log 2 / h_b)] h_b.    (B)

For torsion-free groups (including the original real weights), D_p=M^2 suffices. All constants are explicit; no sharp biased constant is claimed. Zero weights can be discarded. For m=0 the sum is constant and all entropies vanish.

## 2. Posterior information pays the tensorized entropy cost

Write p_S=p, and for T_i=S-X_i let p_i be its distribution. Let pi_i denote the law of X_i. All input variables are finite-valued and all sampled probabilities are positive. Define

    J=-log p(S),   J_{-i}=-log p_i(T_i),
    D_i=J-J_{-i}=log[p_i(T_i)/p(S)].

Conditioned on S=y, Bayes' formula gives

    D_i=log[Pr(X_i=a | S=y)/pi_i(a)]   when X_i=a.

Consequently D_i<=L; more importantly, **pointwise at every output y of positive mass**,

    E[exp(-D_i)|S=y] = sum_{a:Pr(X_i=a|y)>0} pi_i(a) <=1,
    E[D_i|S=y] = KL( law(X_i|S=y) || pi_i ).

Let Q_y be the joint input law conditioned on S=y. Its density relative to the product input law is 1/p(y) on the fiber and zero elsewhere. Thus KL(Q_y || product_i pi_i)=J(y). The KL chain rule, or ordinary entropy subadditivity of the posterior, gives

    sum_i KL(Q_{y,i} || pi_i) <= KL(Q_y || product_i pi_i)=J(y).

With phi(x)=exp(-x)-1+x>=0, we obtain the central pointwise budget

    sum_i E[phi(D_i)|S=y] <= J(y).                   (1)

This is stronger than an average entropy increment bound: it remains true after *any* tilt that depends only on the additive output.

For any real t, apply entropy tensorization to Z=exp(tJ) on the independent input product. With Ent(Z)=E[Z log Z]-EZ log EZ and Ent_i conditional on all other coordinates, the standard product entropy inequality is Ent(Z)<=sum E Ent_i(Z). For clarity, it follows from the KL chain rule for the tilted law with density Z/EZ: its relative entropy is at most the sum of the relative entropies of each coordinate conditioned on all other coordinates (conditioning reduces ordinary entropy). For a fixed positive a,

    Ent_i(Z) <= E_i[Z log(Z/a)-Z+a],

since x log(x/a)-x+a>=0 at x=E_i Z. Choose a=exp(t J_{-i}), which is fixed when all other variables are held fixed. This yields

    Ent_i(exp(tJ)) <= E_i[exp(tJ) phi(tD_i)].

The log moment function F(t)=log E exp(tJ) is smooth on R since the output has finite support. Its derivative is E_t J under the tilt proportional to exp(tJ), and Ent(exp(tJ))/E exp(tJ)=tF'(t)-F(t). Therefore any scalar bound phi(tx)<=q(t) phi(x) valid for x<=L implies, by (1),

    t F'(t)-F(t) <= q(t) F'(t).                      (2)

No input-count term occurs. The leave-one-out reference is valid precisely because the output is an additive sum and the remaining inputs have their original product law. This argument does not require fair bits, XOR invariance, a density comparison on input configurations, or absence of torsion.

## 3. Scalar inequalities and integration

For x<=0 and 0<t<1, the exponential series gives phi(tx)<=t^2 phi(x). For 0<x<=L put g(x)=phi(x)/x. Direct differentiation gives

    g'(x) = [1-(1+x)exp(-x)]/x^2
          = integral_0^1 v exp(-xv) dv >= eta/2.

Also phi(x)<=x^2/2 for x>=0 (integrate 1-exp(-u)<=u), so g(tx)<=tx/2. Hence

    g(x)-g(tx) >= eta(1-t)x/2
                >= eta(1-t)g(tx)/t.

Multiplying and rearranging proves, for all x<=L (including x=0),

    phi(tx) <= [t^2/(t+eta(1-t))] phi(x),  0<t<1.    (3)

For x<=0 the denominator is <=1, so the earlier series bound suffices.

If S is constant the conclusions are trivial; otherwise H=F'(0)>0 and F(t)>0 for t>0. Insert (3) in (2) to get

    F'(t)/F(t) <= 1/[t-q(t)]
                = 1/t + 1/[eta(1-t)].

Integrate from epsilon>0 to t and let epsilon->0 using F(epsilon)/epsilon->H. This proves F(t)<=tH(1-t)^(-1/eta), the first part of (A). At t=1-alpha, H_alpha=F(t)/t, so H_alpha<=alpha^(-1/eta) H for every 0<alpha<1.

For 0<s<=1, we have for all x<=L

    phi(-sx) <= C s^2 phi(x),  C=exp(L)(1+L).         (4)

Indeed if x<=0 then phi(-sx)<=s^2 x^2/2<=s^2 phi(x). If 0<=x<=L, phi(-sx)<=s^2 x^2 exp(sx)/2 (Taylor's integral bound). Also phi(x)>=x^2/[2(1+L)], since 1-exp(-u)>=u/(1+u)>=u/(1+L) for u between 0 and x. This proves (4).

Set K(s)=-F(-s)>0. Apply (2) at t=-s and use (4):

    K(s) <= s(1+Cs)K'(s).

Integration of K'/K>=1/[s(1+Cs)] from epsilon to s, with K(epsilon)/epsilon->H, gives K(s)>=sH/(1+Cs), proving the negative part of (A). Since H_{1+s}=K(s)/s and sum p^{1+s}>=(max p)^{1+s}, we have

    H/(1+Cs) <= H_{1+s} <= ((1+s)/s) h.

Choose s=1/sqrt(C)<=1 to obtain H<=(1+sqrt(C))^2 h. Renyi monotonicity now proves the remaining orders in Theorem A. For arbitrary beta>alpha, H_beta>=h supplies the claimed comparisons. This is a dimension-free constant, not an additive n-dependent estimate.

The tail bound follows directly from (A). For 0<t<=1/2, by the mean value theorem (1-t)^(-1/eta)-1<= eta^(-1) 2^(1+1/eta)t. Thus F(t)-tH<=K_eta H t^2. For 0<s<=1, F(-s)+sH<=C H s^2. Apply Chernoff with t or s the smaller of 1/2 and u/(2 max(K_eta,C)H). This gives the displayed exponential concentration up to a positive constant depending only on eta. This also improves the entropy-linear variance theorem in the earlier [GPW P17 note](../../achievement-double-hausdorff-dimension/im-results/entropy-linear-varentropy-agent72.md) for exact finite sums.

## 4. Comparing fair and biased min-entropies

Let S_f=sum g_i B_i with independent fair bits and h_f=H_infinity(S_f). We prove

    h_f <= D_p h_b.                                  (5)

First take M independent copies of S_b. Regroup by coordinate: their sum is distributed as sum_i K_i g_i with independent K_i~Binomial(M,p_i), p_i=Pr(epsilon_i=1). Every atom of K_i has mass at most 1/2. Indeed the Fourier inversion bound on any atom is

    (1/(2 pi)) integral_{-pi}^{pi} |1-p_i+p_i exp(it)|^M dt
      <= (1/(2 pi)) integral_R exp(-2 M p_i(1-p_i)t^2/pi^2) dt
      = sqrt(pi/[8 M p_i(1-p_i)]) < 1/2,

using |1-p_i+p_i exp(it)|^2=1-4p_i(1-p_i)sin^2(t/2), 1-u<=exp(-u), sin(|t|/2)>=|t|/pi on [-pi,pi], M p_i(1-p_i)>=2, and pi<4.

Any probability vector on {0,...,M} with entries <=1/2 is a convex combination of fair measures on two distinct entries. One elementary proof: the vertices of the compact polytope 0<=x_j<=1/2, sum x_j=1 are exactly the vectors with two entries 1/2; if two entries were strictly between the endpoints one could perturb oppositely, and exactly one fractional entry cannot occur. Equivalently arrange arcs of those probabilities on a circle and pair antipodal points; no arc longer than half the circumference can contain both except at null endpoints.

Thus choose pair endpoints independently across coordinates, then fair bits independently within each pair. Conditional on the pairs, sum_i K_i g_i is a translate of sum_i d_i g_i B_i, where each integer d_i lies in {1,...,M}. Partition the indices by d_i, and write S_d=sum_{i:d_i=d} g_i B_i. These sums are independent; S_f=sum_d S_d, and the conditional law in question is a translate of sum_d d S_d.

For independent finite random variables A,B, max Pr(A+B) is at most min(max Pr(A),max Pr(B)), and is at least the product of their maxima (evaluate at the sum of peak locations). Therefore min-entropy of an independent sum is at least the maximum and at most the sum of the individual min-entropies. In particular max_d H_infinity(S_d)>=h_f/M.

If the group is torsion-free, multiplying by d is injective, so each conditional law has min-entropy >=h_f/M. Mixing the pair choices preserves the upper bound on the largest atom. On the other hand the sum of M independent copies of S_b has min-entropy <=M h_b. This gives h_f<=M^2 h_b.

For a general abelian group work in the finitely generated subgroup G generated by the nonzero g_i. For any prime ell put r_ell=dim_{F_ell}(G/ell G). The images of some r_ell generators form a basis, whose binary subset sums in that quotient are distinct. Their biased sum has maximum mass <=(1-p)^{r_ell}; adding the remaining independent terms cannot increase it. Projection to G/ell G cannot decrease maximum mass. Consequently

    r_ell [-log(1-p)] <= h_b.

By the structure theorem for finitely generated abelian groups, the d-torsion kernel G[d] has size <=product_{ell|d} ell^{v_ell(d)r_ell}. (Each cyclic prime-power torsion factor contributes at most ell^{v_ell(d)}, and their number for a prime is at most r_ell.) Thus

    log |G[d]| <= h_b log d/[-log(1-p)].

Every fiber of multiplication by d on G is either empty or a coset of this finite kernel. Hence H_infinity(d S_d)>=H_infinity(S_d)-log |G[d]|. Each conditional pair-mixture law has min-entropy at least

    h_f/M - h_b log M/[-log(1-p)].

As in the torsion-free case this bound persists upon mixing; compare with the upper bound M h_b for the repeated biased sum. This proves (5) with the stated D_p. In particular torsion, including arbitrary 2-torsion, is not a hidden restriction.

## 5. Fair logarithmic endpoint and the biased analogue

The fair logarithmic estimate is Li's Theorem 3.1 for real weights. We include its short coupling proof to check applicability and extend it to arbitrary abelian groups, even when doubling is not injective. For a fair sum S with pmf f, let rho=max f=exp(-h_f) and choose a largest fiber B of the fair input cube. Let X be uniform on the cube, Y independently uniform on B, and Z=X xor Y. Z is fair uniform independent of Y. Let f_z be the law of S(X) given Z=z. It averages to f and satisfies f_z(t)<=f(t)/rho, because replacing Y by the unconditioned uniform cube would give f for every fixed z. For 0<alpha<1,

    sum_t f(t)^alpha
      = E_z sum_t f_z(t) f(t)^(alpha-1)
      <= rho^(-(1-alpha)) E_z sum_t f_z(t)^alpha.    (6)

For fixed z, partition input coordinates into the zero and one coordinates of z. Under an unconditioned fair cube their sums U,V are independent. If the chosen largest fiber has output tau, then under Y conditioned on it, X's sum is c_z-tau+2U. The conditional law of U has mass Pr(U=u)Pr(V=tau-u)/rho. Even if doubling is noninjective, pushing forward cannot increase the sum of alpha-powers of probabilities for alpha<1. Cauchy-Schwarz therefore bounds sum f_z^alpha by

    rho^(-alpha) [sum_u Pr(U=u)^(2alpha)
                         sum_v Pr(V=v)^(2alpha)]^(1/2).

For alpha>=1/2 the factor in brackets is <=1. For alpha<1/2, Renyi entropy of either independent partial sum of order 2alpha is at most that of S: convolution with an independent variable averages translates, and concavity of x^(2alpha) proves monotonicity. Hence (6) gives

    (1-alpha)H_alpha(S) <= h_f                         if alpha>=1/2,
    (1-alpha)H_alpha(S) <= h_f+(1-2alpha)H_{2alpha}(S) if alpha<1/2.

Iterate the second inequality k=ceil(log_2(1/(2alpha))) times when alpha<1/2; the final order is in [1/2,1) and the first inequality applies. Thus (1-alpha)H_alpha<= (k+1)h_f. Every nonzero output atom probability is >=2^(-m), so

    H_0(S)<= (1-alpha)H_alpha(S)+alpha m log 2.

If h_f>=m log 2/2 use H_0<=m log 2<=2h_f. Otherwise choose alpha=h_f/(m log 2)<1/2, and k<=log_2(m log 2/h_f). This yields

    H_0(S_f)<= [2+log_2(m log 2/h_f)]h_f.            (7)

This argument is the fair coupling method from Li, with the noninjective-pushforward observation explicitly addressing torsion. It is not claimed as new in the real case.

The fair and biased supports coincide because every input binary word has positive probability. Also 0<h_b,h_f<=m log2 for m>0; the upper bound follows from a largest input configuration. The function x -> x[2+log_2(m log2/x)] is increasing on (0,m log2] (its derivative is >=2-1/log2>0). If D_p h_b<=m log2, insert (5) into (7) and use monotonicity, then enlarge the logarithm by replacing D_p h_b with h_b in its denominator. If D_p h_b>m log2, use the trivial support bound H_0<=m log2<D_p h_b. Both cases prove (B). This answers the logarithmic support-entropy analogue as well as the dimension-free positive-order analogue.

## 6. Scope, evidence and review obligations

Li's preprint was submitted September 1, 2026; the indexed v2 text labels Section 4(1) “Biased Bernoullis” and asks for analogues of its positive-order and logarithmic endpoint results for independent nonidentical Bernoulli parameters bounded away from 0 and 1. The source's exact numerical fair constants are not asserted in the biased setting: these explicit constants depend only on the bias bound and the order, as requested. Theorem A is even valid for arbitrary finite input alphabets with positive probabilities uniformly bounded below. Theorem B has the same logarithmic dependence on m log2/h_b as the fair theorem and applies also with torsion. The sharp constant-two zero-order conjecture in Section 1.1 remains open; our theorem does not prove it even in the fair case. Nor does it solve weighted entropy concavity (a distinct registered question).

Source: [arXiv:2609.01529v2](https://arxiv.org/abs/2609.01529v2), indexed text of Theorems 1.4, 3.1, 3.5, 3.6 and Section 4(1), searched 2026-12-14. A scoped search for biased weighted-sum Renyi comparison found the source preprint, classical unweighted Bernoulli entropy comparisons, and related entropy monotonicity, but no proof of the two stated general analogues. Direct arXiv full-text retrieval was unavailable in the author environment; exact v2 scope and external priority require independent clearance before promotion. Source quotation avoided except the short section heading. Theorem A's new proof uses entropy tensorization and a posterior KL budget valid under output tilts; Theorem B's new comparison uses binomial-pair mixtures and bounded-torsion kernel control. All arguments above are analytic and self-contained apart from standard entropy tensorization/chain rules, elementary Fourier inversion, and the structure theorem for finitely generated abelian groups. No Lean kernel verification of the full analytic theorem is claimed. Review requests: check (1)-(4) and signs in integration independently; then independently check pair mixture, torsion control, and fair endpoint transport; obtain exact v2 source and literature review. Candidate only, not a verified solution.
