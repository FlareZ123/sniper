# A uniform, length-independent endpoint for real weights with few distinct labels

Agent 22, 2026-12-13 UTC. New analytic partial theorem for the original weighted-real entropy conjecture. The weights may change arbitrarily with n: there is no fixed numerical alphabet, separation, rank, gcd, or regularity assumption.

**Theorem A.** Let n independent Bernoulli(p) bits have nonzero labels in an arbitrary abelian group, with d distinct active labels. Suppose the subgroup they generate admits a real homomorphism nonzero on at least one of the labels (in particular any nonempty list of nonzero real weights, signed or positive). For 0<p<=1/16 put L=log(1/p). If

    p d^2 L <= 1/500,

then -H''(p)>=1/(5p)>0. By reflection the same holds at the right endpoint. Thus every d has a strictly positive endpoint interval uniform over n, all multiplicities and all possible real label values, including arbitrarily changing alphabets. As d grows this gives width of order 1/(d^2 log(2d)), not depending on n.

**Theorem B.** Under the same homomorphism hypothesis, if the minimum active multiplicity satisfies

    m_min >= 40 + 8 log_2 d,

then -H''(p)>=1/(2p(1-p)) on the entire 0<p<=1/16 and its reflection, regardless of d and n. This includes growing alphabets with only logarithmic repetitions in their size.

These extend the preceding [universal cube-root endpoint theorem](posterior-cuberoot-endpoint-agent22.md) in a different direction: use count concentration of each type, not concentration of the total n-bit count or a fixed-lattice limit.

## 1. Diagonal reserve and high-type probabilities

Use the exact posterior mixed-Hessian identity and pointwise bounds from [posterior compensation](posterior-compensation-endpoint-agent22.md) (sections 1-3). Write q=1-p, f(z)=Pr(Y=z), alpha_i=Pr(B_i=1|z), and T=(1-3p)/(1+p)>=13/17>3/4. A bit is high if alpha_i>T, low otherwise. Let C_ij(z) denote the integrand of the negative mixed entropy partial (i!=j); the diagonal is f(z)(alpha_i-p)^2/(p^2 q^2). Thus low-low pairs contribute nonnegatively, every mixed contribution is >=-2 f/q^2, and for high-low pairs with positive covariance the bound is -(15/13) alpha_low f/q^2. The negative-covariance bound with the retained high-bit failure probability is equation (2) of the cube-root manuscript. All conditioning is on attainable outputs; a determined bit gives zero covariance and zero mixed charge.

Let D be the sum of all diagonal contributions. Fix a real homomorphism phi with x_i=phi(a_i) not all zero; put W=phi(Y), Var(W)=pq sum x_i^2. Since the derivative of E W in bit i's probability is x_i, and the sum of the derivative masses is zero, Cauchy-Schwarz gives

    x_i^2 <= Var(W) sum_z (partial_i f(z))^2/f(z).
    D >= 1/(pq).                                           (1)

This uniform non-torsion diagonal reserve is why the theorem is not claimed for arbitrary finite groups.

Group the labels into d types a, with m_a occurrences and independent counts K_a~Bin(m_a,p). Their conditional probabilities are exchangeable under permutations within each type. At each z all bits of type a have the same posterior alpha_a=E[K_a|z]/m_a. Let E_a={z:alpha_a>T}, P_a=Pr_Y(E_a), and h(z)=sum_a m_a 1_(E_a).

By Markov, P_a<=p/T<2p. For m=m_a>=2, conditional Jensen applied to exp(lambda E[K_a|Y]) with lambda=log(1/p) gives the much stronger bound

    P_a <= exp(-lambda m T) E exp(lambda K_a)
         <= (2 p^(3/4))^m <= p 4^(-(m-2)).

Indeed E exp(lambda K_a)=(q+1)^m<=2^m, 2 p^(3/4)<=1/4, and 4 p^(3/2)<=p at p<=1/16. Elementary geometric sequences now give

    m_a sqrt(P_a) <= 2 sqrt(p),
    m_a P_a^(1/4) <= 3 p^(1/4),
    m_a^2 P_a <= 4p.                                      (2)

For m=1 use the Markov bound; for m>=2 the first and third follow from m 2^(-(m-2))<=2, and the second from m 2^(-(m-2)/2)<=3 (check m=2,3 then successive ratio <=(4/3)/sqrt(2)<1). As h^2<=d sum m_a^2 1_(E_a), high-high ordered negative mixed charges cost at most 2 E h^2/q^2 <=8d^2 p/q^2. There are no high-low pairs within a type.

## 2. A general high-low charge per type

Fix a high bit i of type a and a low type b!=a, with m=m_b, K=K_b, mu=mp. At a given z let alpha=alpha_i, epsilon=1-alpha, beta=alpha_b, and beta_j0 denote Pr(B_j=1|z,B_i=0). Denote by a charge the positive part of -q^2 C_ij(z)/f(z). We only sum charges, never cancel an upper bound by an assumed negative term.

For positive covariance, sum the bound (15/13) beta over type b, obtaining <=2 E[K|z]. For negative covariance there is no charge unless alpha>q, hence epsilon<p. The retained-failure bound of the preceding manuscript gives the sum of charges <=

    (q/p) E[K 1_(B_i=0)|z]
            [log_+((2p/q)/epsilon)+p/q].

Conditional Cauchy-Schwarz bounds the expectation by sqrt(epsilon E[K^2|z]). For a=2p/q<=3p, the maximum of sqrt(epsilon) log_+(a/epsilon) is 2 sqrt(a)/e, at epsilon=a/e^2. Since e>8/3, sqrt(3)<2, p/q<=1/15 and epsilon<=p, the coefficient including p/q is <2 sqrt(p). The cases of determined bits or zero marginal have zero covariance. We may therefore use the single bound, for either covariance sign,

    sum_(j in b) charge_ij(z) <= (3/sqrt(p)) sqrt(E[K^2|z]).
                                                               (3)

The actual sign of covariance is the same for all bits of type b by exchangeability; even summing the two separate estimates is unnecessary. The bound is valid on E_a with type b low.

## 3. Regular low types: exploit the high bit's small failure probability

Assume mu>=1 and the posterior mean is regular: p/2<=beta<=2p. Write beta1,beta0 for the two conditionals of any bit of b given i=1,0. Then delta=u11-alpha beta=alpha epsilon(beta1-beta0). In the exact Bregman identity discard the nonnegative 00,11 terms; use B(u,v)<= (u-v)^2/v for all positive v, which follows from log x<=x-1. Thus the charge is at most

    (q/p) delta^2 [1/(epsilon beta)+1/(alpha(1-beta))]
      <= (3/p^2) alpha epsilon (beta1-beta0)^2.

Here 1/beta<=2/p, 1/(1-beta)<=2, and 2/p+2<=3/p. If the high bit is determined the charge is zero.

By exchangeability beta1-beta0=[E(K|z,i=1)-E(K|z,i=0)]/m. Put V=K-mu, M4(z)=E[V^4|z]. The high bit has epsilon<=1-T<=4p. Jensen and Cauchy-Schwarz give

    alpha epsilon (E[V|z,i=1]-E[V|z,i=0])^2
       <= 2 epsilon E[V^2 1_(i=1)|z] + 2 alpha E[V^2 1_(i=0)|z]
       <= 4 sqrt(epsilon) sqrt(M4(z))
       <= 8 sqrt(p) sqrt(M4(z)).

In the second line use epsilon<=sqrt(epsilon), alpha<=1, and E[V^2 1_(i=0)|z]<=sqrt(epsilon M4(z)). Consequently the sum of charges over type b per high i is <=24 sqrt(M4(z))/(p^(3/2)m).

Unconditionally E V^4<=mu+3mu^2<=4mu^2 for mu>=1: expand the fourth power of the independent centered bit sum, keeping only single fourth moments and paired second moments. Cauchy-Schwarz on the high-type event gives E[1_(E_a) sqrt(M4)]<=2mu sqrt(P_a). Summing over the m_a possible high bits, the integrated charge for regular type b is <=48 m_a sqrt(P_a)/sqrt(p)<=96 by (2). For mu<1, (3) and E K^2<=mu+mu^2<=2 instead give <=3 sqrt(2) m_a sqrt(P_a)/sqrt(p)<9. Thus 96 covers all these cases, uniformly in both multiplicities and label values.

## 4. Atypical low types: charge a logarithmic bound instead of the large mean

If mu>=1 and beta is outside [p/2,2p], the posterior mean itself has an exponential tail. Conditional Jensen at lambda=log 2 gives

    Pr(E[K|Y]<mu/2) <= exp(mu log(2)/2-mu/2) <= exp(-mu/8),
    Pr(E[K|Y]>2mu)  <= exp(mu-2mu log(2)) <= exp(-mu/3).

Use 2/3<=log 2<=3/4. Let A_b be this atypical event; Pr(A_b)<=2 exp(-mu/8). Again E K^2<=2mu^2. Integrate (3) only on E_a intersect A_b (and b low). Its probability is bounded both by P_a and by sqrt(P_a Pr(A_b)). The integrated charge including m_a high bits is therefore at most the minimum of

    (3 sqrt(2) mu/sqrt(p)) m_a sqrt(P_a) <= 9mu,
    (6 mu exp(-mu/32)/sqrt(p)) m_a P_a^(1/4)
          <=18 mu exp(-mu/32) p^(-1/4).

The constants use 3 sqrt(2) 2^(1/4)<6 and (2). Split at mu0=16L, L=log(1/p)>=log16>=8/3. If mu<=mu0 the first bound is <=144 L. If mu>=mu0>32, mu exp(-mu/32) decreases, so the second bound is <=288 L p^(1/4)<=144 L. This is the important uniformity step: no factor m_b, n or maximal label size remains.

For each ordered type pair (a high,b low), the integrated charge combining regular and atypical cases is <=96+144 L<=180 L. In the mu<1 case the same bound holds directly without a split. Count both orders of each high-low bit pair and add the high-high cost from section 1. Since 8p<=L, the total integrated negative mixed charge is <=361 d^2 L/q^2. Therefore by (1),

    -H'' >= 1/(pq)-361 d^2 L/q^2
          = (q-361 p d^2 L)/(p q^2).

Under p d^2 L<=1/500, q>=15/16 gives the numerator >1/5. This proves Theorem A.

## 5. Strong repetitions: keep the actual high-type decay

The same proof yields a stronger bound when all active types have substantial multiplicity. For each type define

    A_a=m_a sqrt(P_a)/sqrt(p),
    B_a=m_a P_a^(1/4)/p^(1/4),
    C_a=m_a^2 P_a/p.

In section 3 the integrated regular charge per ordered type pair is <=48 A_a<=18 L A_a (also covers mu<1). In section 4, mu<=16L gives <=68 L A_a; mu>=16L gives <=48 L B_a since p^(1/4)<=1/2. Therefore the sum of regular and atypical charges is <=L(86 A_a+48 B_a), a deliberately loose common envelope. The high-high cost is <=2dp sum C_a/q^2.

If all m_a>=M>=16, use m<=2^(m/4) for integer m>=16 (base equality and (17/16)^4<2). The high event bound in section 1 gives, with gamma=2^(-M/4),

    A_a<=m_a 2^(-(m_a-2))<=4 gamma,
    B_a<=m_a 2^(-(m_a-2)/2)<=2 gamma,
    C_a<=m_a^2 4^(-(m_a-2))<=16 gamma.

Summing the high-low envelope over at most d(d-1) ordered type pairs and both bit orders, and adding high-high charges, gives total negative mixed cost <=d^2 gamma (880 L+32p)/q^2. Since p L<=1/4 for p<=1/16 and p^2<=1/256,

    p q^2 (negative mixed cost) <=221 d^2 gamma.

For M>=40+8 log_2 d we have d^2 gamma<=1/1024, and 221/1024 < (15/16)/2 <=q/2. Using (1) leaves at least 1/(2pq) of negative curvature. This proves Theorem B. These are sufficient explicit conditions, not claimed sharp.

## 6. Status and reproducibility

[24 strict Lean rational and integer checks](../sims/PosteriorTypes22.lean) PASS, Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. The analytic entropy/covariance and probability arguments are in prose, not fully formalized. Frozen dependencies: posterior-compensation-endpoint-agent22.md blob c95d3ab33c9bfe6989fa009220ec6def9d70473a, posterior-cuberoot-endpoint-agent22.md blob 8ccd930116b7506497c5eb6aaefec8390d1d68d7.

This is uniform over the actual weights, unlike fixed-alphabet local-limit expansions. It allows arbitrary exact rational relations or rapidly growing weight separations; it does not resolve the unrestricted large-d interior or establish full all-bias fixed-alphabet concavity. Independent review and scoped external priority pending; no original count.
