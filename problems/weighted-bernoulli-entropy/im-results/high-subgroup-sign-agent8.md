# Strict high-subgroup entropy-deficit curvature in every finite abelian group

Agent 8, 13 December 2026. **Author-level partial theorem, independent review and external priority pending.** This extends the C6 mixed-rate theorem of A25 to *every* finite abelian group, including nonsplit subgroups, arbitrary activation-count ratios and all order-two Fourier degenerations. It gives an effective finite-profile reduction for the concavity question on any fixed finite abelian group and all its quotients. It neither certifies all remaining finite profiles nor solves the original weighted-real Bernoulli entropy conjecture.

## 1. Statement

Let G be finite abelian of order at most g, g >= 2. Let H <= G be a nontrivial subgroup. Split a finite multiset of nonzero labels into fast labels in H and slow labels anywhere in G. The two independent Bernoulli sums at common bias p are U and A. Put R = U+A, Q=G/H, v = law(A mod H), and

    D(p) = log |H| + H(v(p)) - H(R(p)).

Here H(law) is Shannon entropy in nats; write entropy curvature with primes. For a character chi of H, let K_chi count fast occurrences where chi is nontrivial. Let k be the total number of slow occurrences. The chosen split is held fixed during differentiation.

**Theorem 1 (strict subgroup sign).** For every integer X >= 1 there is an explicitly computable integer Y(g,X) such that at every 0<p<1/2 satisfying kp <= X and p K_chi >= Y(g,X) for every nontrivial chi of H,

    D''(p)>0,   equivalently H(R)'' < H(v)''.

There is no direct-product assumption on G, no balance assumption on slow labels, no lower bound on quotient probabilities, no exclusion of any bias approaching 0 or 1/2, and no upper bound on ratios of fast activation counts. Reflection yields the corresponding right-half statement. If the fast rates at the midpoint strictly exceed Y(g,X) and the slow rate is at most X, D''(1/2)>=0 by continuity (strictness there is not claimed).

**Theorem 2 (effective finite-profile reduction).** There is an explicitly computable N(g) such that if any finite nonzero list in a group G of order <=g has strictly positive entropy curvature at an interior bias, then some nonzero list of length <=N(g) in a quotient of G has strictly positive entropy curvature at an interior bias. Thus all-list concavity for G is equivalent to concavity of these finitely many profiles in its quotients (the reverse implication from G to its quotients uses the lift argument in Section 7). Also, if all proper quotients of G have nonpositive curvature, every list in G of length >=N(g) has strictly negative curvature off the midpoint. This is a finite-profile reduction, not a practical cutoff or a decision of the remaining continuous-bias inequalities.

**Theorem 3 (exact finite extremum).** Let rho(p)=2p^2 H''(p)/(1+(p/(1-p))^2) and M(G) be its supremum over lists in G and all quotients, including the empty list with ratio zero. Then M(G) is exactly the maximum over the empty list and the finitely many nonzero profiles of length <=N(g) in all quotients on the compact bias interval [eps(g)/N(g),1/2]. Moreover the supremum over lists in G alone is the same. In particular there is no truncation error or undecided asymptotic sign in this finite reduction; the exact sign of finite continuous-bias profiles remains to be determined.

The precise source problem is Neunhäuserer, arXiv:2609.05546v2, Conj. 3.1, and its weighted-sum formulation in MO 514729. The finite-group question is a supporting obstruction, not a separately counted original. A25's C6 case and boundary-uniform Poisson margin are starting points ([proof](c6-mixed-rate-agent25.md), blob 5a68c8d9c9c5c74ac2b99a731ca0a24c18dbbec1); the Critic's full-group high-character and endpoint theorem is [here](high-character-rate-quotient-curvature-critic.md), blob 8c3052dd259a6ec39111cc291871505ee74b2556. This theorem replaces the earlier merely absolute-error elimination bound in the regime of separated rates ([A8 effective compactification](effective-quotient-curvature-agent8.md), blob 64c5dfdcc4b433365eabafc17c867b441149a240) by a strict comparison. The new points are general subgroup Fourier zeros, arbitrary nonsplit extensions, and a bound on the relative Taylor error valid simultaneously at arbitrarily unequal fast scales.

## 2. Conditional Fourier representation and a generic remainder inequality

Let d=|H|. Choose a representative x_z of each attainable slow quotient coset z in Q, with mass v_z>0. For chi in the character group of H write

    psi_chi = E chi(U),
    N_chi,z = E[chi(A-x_z) 1_{A mod H=z}],
    u_chi,z = N_chi,z/v_z.

The sum R is in coset z exactly with probability v_z. Fourier inversion on H gives its conditional density relative to uniform as 1+h_z,j, where

    h_z,j = sum_{chi!=1} psi_chi u_chi,z conjugate(chi(j)), j in H.

This is real, with mean zero in j. A character of H extends to G: adjoining a new generator a whose least positive multiple ma lies in the existing subgroup, choose an m-th root of the prescribed value at ma, define the character on all cosets, and repeat. Extensions of a fixed chi form a coset of the dual of Q. In particular weighted Cauchy-Schwarz for any extension chi~ gives

    |E chi~(A)|^2 <= sum_z v_z |u_chi,z|^2.

No splitting of G is needed.

Using f(h)=(1+h)log(1+h)-h, D=sum_z v_z E_j f(h_z,j). Write D=D2+E, where by Parseval

    D2 = (1/2) sum_z v_z E_j h_z,j^2
       = (1/2) sum_chi |psi_chi|^2 sum_z v_z |u_chi,z|^2.

Below the same formula also uses coefficients b_chi u~_chi,z after factoring exact powers of 1-2p. For either differentiation variable let h_1,h_2 denote respectively first and second derivatives, or p and p^2 times those derivatives (for the p-variable small-bias case). The product rule for these scaled jets at the fixed point is unchanged. Assume |v_1|<=M v, |v_2|<=M^2 v, |h|<=delta<=1/2, |h_2|<=Delta, and set

    Z0=sum_z v_z E_j h^2,  Z1=sum_z v_z E_j h_1^2.

The scalar remainder F(h)=f(h)-h^2/2 has |F''(h)|<=2|h|, |F'(h)|<=h^2, |F(h)|<=|h|^3/3, by F''=-h/(1+h) and integration. The second derivative of E therefore satisfies

    |E_2| <= [(M^2/3+M)delta+Delta] Z0 + (M+2)delta Z1.       (1)

Indeed the four terms are bounded by (M^2/3)delta h^2, 2M|h|^2|h_1|, 2|h| h_1^2 and h^2 Delta; use 2|h||h_1|<=h^2+h_1^2. Support is fixed on 0<p<1 for any fixed lists, so all derivatives here exist.

We will use the same quadratic-product lemma twice. For A>0, W>=w>0, L=|A_1|/A, S=A_2/A, suppose S>=L^2/2, |W_1|<=B1, |W_2|<=B2. Young's inequality 2L B1 <= W L^2/4+4 B1^2/W gives

    (AW)_2 >= A [w S/2 - 4 B1^2/w - B2].
    
In particular if S >= 16 B1^2/w^2+4 B2/w, then (AW)_2 >= w A S/4. Hence D2_2 >= (w/8) sum_chi A_chi S_chi.       (2)

## 3. Small-bias sign, 0<p<=1/4

Set kappa=4/g^2. For every nonidentity root of unity z of order <=g, d_z=(1-Re z)/2=sin^2(arg(z)/2)>=kappa. This follows from sin(theta)>=2theta/pi on [0,pi/2]. The modulus squared of a Bernoulli factor is D_z=1-4 d_z p(1-p); its modulus is at most exp(-kappa p).

First bound conditional slow scores uniformly, even on a quotient coset of arbitrarily small probability. Group slow bits by their original labels. For a binomial count J of size n_a, conditioned on an attainable class modulo the order e of the label in Q (e=1 allowed), factorial shifting by 2e gives

    E[(J)_(2e) | class] <= (n_a p/(1-p))^(2e).

To see this, the numerator equals (n_a)_(2e) p^(2e) times the same-class probability for Bin(n_a-2e,p); the denominator is at least (1-p)^(2e) times that latter probability. If n_a<2e the numerator is zero. Since J<=2e-1+((J)_(2e))^(1/(2e)), Jensen and Minkowski give the conditional L2 norm <=2e-1+n_a p/(1-p). Given a vector of count classes the grouped counts are independent, and each coset event is a mixture of such vectors. Therefore for the total slow success count J, its conditional L2 norm on any attainable coset is <=2g^2+2X. The first p-scaled score of a configuration is J-(k-J)p/(1-p), and the second is J(J-1)-2J(k-J)p/(1-p)+(k-J)(k-J-1)p^2/(1-p)^2. Their absolute values are bounded by J+2X and (J+2X)^2. With M=2g^2+4X+1 we obtain

    |v_1|, |N_1| <= M v;     |v_2|, |N_2| <= M^2 v,
    |u|<=1, |u_1|<=2M, |u_2|<=6M^2.

The last line follows by differentiating N=v u twice. Thus W_chi=sum_z v_z |u_chi,z|^2 has |W_1|<=5M, |W_2|<=29M^2. Any extension of chi has each slow factor of modulus >=1-2p>=exp(-4p) (integrate 2/(1-2p)<=4), so W_chi>=exp(-8X)=w.

For a fixed nontrivial chi let lambda=p K_chi>=Y, A=|psi|^2=product_active D_z. Write l_i=-p D_i'/D_i, L=sum_i l_i. On this interval D_i>=1/4 and 1-2p>=1/2, hence 2 kappa p<=l_i<=4. All D_i''=8d_i>0. Consequently S=p^2 A''/A>=L^2-sum_i l_i^2>=L^2-4L>=L^2/2 once 2 kappa Y>=8. Also S>=2 kappa^2 lambda^2. Taking Y sufficiently large for S>=max(1,516 M^2/w^2) verifies (2) with B1=5M, B2=29M^2.

Each active affine factor has modulus >=1/2 and derivative modulus <=2, so |p psi'|<=4lambda sqrt(A), |p^2 psi''|<=16lambda^2 sqrt(A). If Y>=M, Parseval and the conditional bounds give

    Z0<=sum A<=sum AS,
    Z1<=sum A (4lambda+2M)^2 <= (18/kappa^2)sum AS.

Also |h|<=delta=g exp(-kappa Y) and |p^2 h''|<=Delta=38g Y^2 exp(-kappa Y) for Y>=max(M,2/kappa), by the product rule and monotonicity of lambda^2 exp(-kappa lambda) beyond 2/kappa. For example the coefficient 38 is 16+16+6. Require delta<=1/2 and

    [(M^2/3+M)delta+Delta] + (M+2)delta *18/kappa^2 < w/16.

All requirements hold for sufficiently large computable Y. Equation (1) now bounds |E_2|<w sum AS/16, while (2) gives D2_2>=w sum AS/8. All A>0 and S>=1 on the open half. Therefore p^2 D''>0.

## 4. Near-fair sign, 1/4<=p<1/2: extract all exact zero factors

Use t=1-2p in (0,1/2] and ordinary t derivatives. Then the slow list length k<=B=4X. Every attainable coset has v_z>=4^(-B), since it contains at least one configuration. Individual configuration scores in t give |v'|<=2B v and |v''|<=4B^2 v. Set C=4^B.

Fix nontrivial chi of H and choose m=m_chi as the minimum number of occurrences with character value -1 on the slow list, over all extensions of chi to G. Each Fourier coefficient of a slow extension is a product of k affine factors (1+z)/2+t(1-z)/2, with factor t exactly when z=-1. By quotient-character orthogonality,

    N_chi,z(t) = conjugate(chi~(x_z)) / |Q|
                  * sum_eta conjugate(eta(z)) E[(chi~ eta)(A)].

Here eta ranges over characters of Q, lifted to G. Thus N=t^m V_z(t) with V_z a polynomial, an average of products of at most B affine factors after removing m t factors. On [0,1/2] these factors have modulus <=1 and slope modulus <=1, so |V_z^(j)|<=B^j for j=0,1,2. Define u~_z=V_z/v_z. Differentiating V=v u~ gives

    |u~|<=C, |u~'|<=3BC, |u~''|<=17B^2 C.

The factorization is necessary: ordinary conditional Fourier amplitudes need not have a positive lower bound near t=0. Define W=sum_z v_z |u~_z|^2. Choose an extension attaining m. Its coefficient divided by t^m has modulus >=g^(-B), since each other affine factor has modulus >=|(1+z)/2|>=sin(pi/(2g))>=1/g. Weighted Cauchy-Schwarz from Section 2 yields W>=w=g^(-2B) for all t>0. In addition |W'|<=8BC^2 and |W''|<=80 B^2 C^2, by the product rule (the latter coefficient is 4+24+18+34).

Put b_chi=t^m psi_chi, so h=sum_chi b_chi u~_chi,z conjugate(chi(j)), and D2=(1/2)sum A W with A=|b|^2. Each active fast modulus-square factor equals c_z+d_z t^2, where c_z=1-d_z>=0 and d_z>=kappa. There are also m factors t^2. For any factor f=c+d t^2, f''/f >= (f'/f)^2/2; its first derivative is nonnegative. By the product rule S=A''/A >= L^2/2 for L=A'/A, and S>=2 kappa K_chi >=4 kappa Y. Thus (2) holds if 4 kappa Y>=max(1,16(8BC^2)^2/w^2+4(80B^2C^2)/w).

It remains to control the Taylor remainder uniformly in disparate fast counts and in t. Set alpha=3 kappa/8. Every active fast factor has modulus <=exp(-alpha) because t<=1/2. Hence R=max_chi |b_chi|<=r0=exp(-2 alpha Y). The factor t^m only improves this. For each chi let a be the number of its fast -1 factors plus m. Then b=t^a times the other active affine factors; their moduli are >=1/g and slopes <=1. Therefore

    |b'| <= |b|(a/t + g K_chi).
    
If a>=1, the t^(2a) factor of A gives S>=2a(2a-1)/t^2>=2a^2/t^2. If a=0 that term vanishes. It follows that

    |b'|^2 <= AS + 2g^2 A K_chi^2.

Using Parseval and the u~ bounds,

    Z0 <= C^2 sum AS,
    Z1 <= C^2[(2+18B^2)sum AS +4g^2 sum A K_chi^2].

The potentially unbounded K_chi cannot be replaced by a single largest rate times the largest Fourier amplitude. Instead, since |b|<=exp(-alpha K_chi), we have K_chi<=log(1/|b|)/alpha. The function x^2 log^2(1/x) increases on 0<x<=exp(-1), and sum AS>=R^2. For R<=exp(-1) this proves

    Z1 <= C^2[2+18B^2+(4g^3/alpha^2)log^2(1/R)] sum AS.      (3)

For the second derivative of h, an *absolute* bound suffices in (1). Product differentiation without division by a vanishing factor gives, for j=0,1,2,

    |b^(j)| <= (K_chi+B)^j exp(-alpha(K_chi-j)).

Indeed each differentiated term has at least K_chi-j undifferentiated active fast factors and each remaining slow t factor has modulus <=1. Thus |h''|<=Delta, where

    Delta = g C sup_{K>=2Y} [ (K+B)^2 exp(-alpha(K-2))
                         + 6B(K+B)exp(-alpha(K-1))
                         + 17 B^2 exp(-alpha K) ].

The supremum tends effectively to zero and equals the expression at K=2Y once 2Y>=2/alpha. Also |h|<=g C R. Require r0<=exp(-2), g C r0<=1/2. Since x log^2(1/x) increases on 0<x<=exp(-2), combine (1) with M=2B, (3), and delta<=g C R:

    |E''| <= C^2 {[(4B^2/3+2B)g C r0+Delta]
          +(2B+2)g C r0[2+18B^2+4g^3(2alpha Y)^2/alpha^2]} sum AS.

The coefficient tends effectively to zero as Y->infinity. Choose it <w/16; then (2) proves D''(t)>0. Since p derivatives differ by the positive factor 4, D''(p)>0 as required. This argument covers nonsplit subgroups, exact zeros at the limiting fair point, and all activation ratios. In particular it never divides by a factor at t=0 or claims a positive uniform lower bound before removing the exact t powers.

To implement Y(g,X), start at a positive integer and double until the strict inequalities in Sections 3 and 4 and the weak size inequalities (one may require strict) hold. They use rational constants and computable exponential bounds; convergence follows because the required polynomial factors are fixed in g,X. This proves Theorem 1 effectively.

## 5. High-rate descent in bounded group order

Let s=g-1, T0=1 and choose integers T_(j+1)>max(T_j,Y(g,s T_j)) for j=0,...,s-1. Let B0=s T_s. If the total rate x=np of a nonzero list exceeds B0, at least one of the at most s type rates exceeds T_s. Among the s disjoint open intervals (T_j,T_(j+1)), at least one contains no type rate: only s-1 other types remain. Select high types with rate >=T_(j+1), low types with rate <=T_j, and let H be generated by the high types. The slow total is <=s T_j; each nontrivial character of H is active on some high type. Hence Theorem 1 gives

    H(R)'' < H(R mod H)''.

The quotient is strictly smaller; zero-image labels are discarded. If H=G the right side is zero. Otherwise, any strictly positive curvature here implies a strictly positive curvature in a proper quotient at the same bias. The finite choice of a gap does not depend on the derivative neighborhood: hold the split fixed at the point. In particular if all proper quotients have nonpositive curvature, high total rate is strictly concave.

## 6. Boundary-uniform compact-rate strictness in every group

For completeness the C6 Poisson margin and stability argument of A25 generalize with the following explicit constants.

### 6.1 Uniform small-rate endpoint

Use x=np as differentiation variable with list fixed, q=1-x/n, a_j=P(Bin(n,x/n)=j), w_j the conditional residue law given j successes. Then f=sum_j a_j w_j. Write s0=P(R!=0)<=x. Every one-success outcome is nonzero. For 0<x<=1/8, a_1'>=1-2x, and sum_(j>=2)|a_j'|<=x+(2/3)x^2 using E[J(J-1)]<=x^2, |a_j'|<=a_j(j/x+1/q). Thus s0'>=1/2, so sum f'^2/f >=1/(4x) by grouped Cauchy-Schwarz.

For the other term in H''(x), a_j''<=a_j[j(j-1)/x^2+2]. Since f>=a_j w_j, sum w_j log(1/f)<=log(1/a_j)+log g. Using binom(n,j)>=(n/j)^j for j>=1 and q^n>=exp(-2x), log(1/a_j)<=j log(j/x)+2x (with j=0 term 2x), and a_j<=x^j/j!. Hence the positive part is at most

    (1+log(1/x)) sum_j (j^2+j+2+g)[1_(j>=2)/(j-2)!+2/j!]
    = (25+3g)e (1+log(1/x)) < (80+10g)(1+log(1/x)).

Here e is Euler's number, using sum 1/j!=sum j/j!=e and sum j^2/j!=2e. For the binomial lower bound, each (n-i)/(j-i)>=n/j, 0<=i<j. Taking eps=2^(-b)<=1/8 with 1/(4eps)>(80+10g)(1+b) gives strict curvature for x<=eps, since x(1+log(1/x)) increases on (0,1). This works for every nonzero list, including subgroup and vanishing-proportion limits.

### 6.2 Strict Poisson margin independent of jump proportions

Let alpha_a>=0 sum to one on the nonzero labels, f=exp_*(x sum alpha_a(delta_a-delta_0)) be the compound-Poisson law on its actually generated subgroup. For x>0 that law is positive throughout this subgroup, since each element can be expressed using nonnegative counts of the positive-rate labels (finite group). Let T_a translate a law by a. Differentiating entropy and using translation invariance gives

    H_P' = sum_a alpha_a D_KL(T_a f || f).

For r_a(z)=f(z-a)/f(z), phi(u)=u log u, differentiating the relative entropy perspective along the common convolution generator gives

    -H_P'' = sum_(a,b) alpha_a alpha_b sum_z f(z-b) B_phi(r_a(z-b),r_a(z)).

Indeed differentiate sum f phi(r_a); the two partial derivatives of the perspective are phi'(r) and phi(r)-r phi'(r). Each translated generator term, after reindexing the sum of f phi(r), is minus the displayed Bregman deficit. All terms are nonnegative. Choose a with alpha_a>=1/(g-1), retain b=a and let V be its inner sum. B_phi(u,v)>= (sqrt(u)-sqrt(v))^2 follows from log y>=1-1/y with y=sqrt(u/v). The z summand is therefore at least (sqrt(f(z))sqrt(f(z-2a))-f(z-a))^2 since f(z)<=1. Along an a-cycle of length d<=g, write g_i=sqrt(f_i). Then

    g_i^2 <= g_(i-1)g_(i+1)+sqrt(V)
           <= ((g_(i-1)+g_(i+1))/2)^2+sqrt(V).

Thus g_i<=average+V^(1/4). Successive increments delta_i=g_i-g_(i-1) satisfy delta_i-delta_(i+1)<=2V^(1/4); going around the cycle and using zero mean gives |delta_i|<=2g V^(1/4). Since 0<=g_i<=1, summing over at most g elements proves ||T_a f-f||_1<=4g^2 V^(1/4). A character nontrivial on a exists (extend a character of its cyclic subgroup). For it |chi(a)-1|>=4/g and |hat f(chi)|>=exp(-2x). Hence ||T_a f-f||_1>=(4/g)exp(-2x). Uniformly for x<=B0 we obtain

    -H_P''(x) >= exp(-8 B0)/(g^12(g-1)^2) >= eta,
    eta = 2^(-12 B0)/(g^12(g-1)^2) > 0.

The last bound uses log 2>2/3. No positive lower bound on individual jump proportions or on coset mass is required.

### 6.3 Uniform finite-length stability

On eps<=x<=B0, n>=2B0, write f_n=product_i(I+x D_i/n)delta_0 and f_P=product_i exp(x D_i/n)delta_0 with D_i=T_(a_i)-I. All factors are stochastic, ||D_i||_1<=2. Telescoping the product, and differentiating the ordered products, gives

    ||f_n-f_P||_1 <=6 B0^2/n,
    ||f_n'-f_P'||_1 <=16 B0^2/n,
    ||f_n''-f_P''||_1 <=44 B0^2/n.

In detail, one factor differs by <=6p^2 for p=x/n<=1/2 by the exponential series; ||exp(pD)-I||_1<=2p by the Poisson mixture. For first derivatives, omit one factor (cost <=2p) and telescope the rest; the norm of the differentiated factor is <=2/n. For second derivatives the ordered distinct-pair terms omit two factors (cost <=4p) and telescope; the extra diagonal Poisson terms have total norm <=4/n. These give the stated constants for B0>=1.

For either law f and its first and second x derivatives g1,g2, |g1|<=L f, |g2|<=L^2 f with L=(2g^2+4B0+2)/eps>=1. For the binomial law use the conditional factorial estimate of Section 3 on the full group (orders<=g), with p-scaled scores now x times the x derivatives. For Poisson counts the same shift of 2e gives the exact conditional factorial moment lambda^(2e); the conditional L2 norm of total successes is <=2g^2+x. The first scaled score is J-x and the second is (J-x)^2-J. These yield the stated relative bounds even on vanishing-proportion supports. Zero-mass coordinates have zero derivatives.

For triples with these bounds, the Fisher term satisfies

    |g1^2/f - g1~^2/f~| <= L^2 |f-f~|+2L|g1-g1~|.

This follows by integrating the partial derivatives on the convex cone |g1|<=Lf. For the logarithm term assume f>=f~, and split the difference at (g2-g2~)log f and g2~ log(f/f~). The latter is <=L^2(f-f~) by log u<=u-1; the former is bounded by min(|g2-g2~|,2L^2 f) * 2/sqrt(f) <= 3L sqrt(|g2-g2~|). Both bounds extend continuously to zero. Consequently the entropy curvature difference is at most

    44 L^2 B0^2/n + 3 L B0 sqrt(44g/n).

With N(g)=ceil(max(2B0,(1000 g L B0/eta)^2)), this is <eta/2 for every n>=N(g). Together with the endpoint proof and the uniform Poisson margin, all lists of length >=N(g) and total rate <=B0 have strict negative curvature off the midpoint.

Theorem 2's descent direction follows by combining this bound with the high-rate descent and induction on group order. At p=1/2 a strictly positive curvature witness would persist into the open half by smoothness; complement symmetry handles the other half.

## 7. Quotient lifting and an exact finite extremum

For any quotient Q=G/H and finite list of nonzero labels in Q, choose one lift in G for each label. Add N independent Bernoulli occurrences of each member of a fixed generating set of H. Hold an interior p0 != 1/2 fixed. Every nontrivial character of H has at least one active fast factor of modulus strictly less than one at p0; its Fourier coefficient and first two derivatives tend to zero exponentially times a polynomial in N (differentiate at most two of the factors). Thus each conditional mass on an attainable quotient coset and its first two derivatives converge to the corresponding uniform-on-H mass jet. The quotient support is fixed, each limiting positive mass is v_z(p0)/|H|>0, and all masses outside those cosets are identically zero. The entropy Hessian formula therefore gives H(R_N)''(p0)->H(v)''(p0). A positive-curvature quotient profile lifts to a positive-curvature list in G for all sufficiently large N. If the original positive witness is at the midpoint, first perturb p by continuity. In fact this also proves the same supremum rho over G alone as over all quotients (midpoint values approached from the open half). Hence all-list concavity for G alone implies all-list concavity on every quotient. This supplies the other direction of Theorem 2.

To prove Theorem 3, consider any positive ratio in any quotient at p<1/2. If its list length is >=N(g), the compact-rate result makes x<=B0 impossible. For x>B0 the high-rate descent strictly increases rho at the same p, because its multiplicative normalization is positive and identical in both groups. Repeat in strictly smaller quotients until a positive profile of length <N(g) is found; the trivial group has zero ratio and cannot be the endpoint of positive descent. The short profile must have x>eps by Section 6.1, so p>=eps/N(g). The maximum over the finite short family on [eps/N(g),1/2] exists by continuity; include zero for the empty list. It dominates every positive ratio off the fair point, hence by continuity every fair-point value too. Conversely every short profile is included in M(G). This proves the exact finite-maximum formula. The previous computability result approximated M(G) by a finite family with a prescribed nonzero error; the new sign comparison gives an error-free finite family, not a practical exact sign decision for its analytic functions.

## 8. Research implications, scope, and checks

* A hypothetical minimal-order counterexample to the universal finite abelian quotient conjecture has an effective finite length bound depending only on its group order. No unbounded rate hierarchy or fair-point zero remains as a separate asymptotic case. The exact finite maximum of M(G), not just an approximation within a tolerance, is attained in the uniformly bounded quotient family. The finite residual and its exact continuous-bias sign are still open.
* With A8's fixed-alphabet rank-drop and cyclic-growth dichotomy, finite-group curvature remains a causal route to the original conjecture. The present result does not prove a sublogarithmic cyclic obstruction bound or count any original solution.
* C6's practical certificate and fair-point work by A25/A32 are much sharper than the enormous thresholds here and should continue independently. This is the arbitrary-group generalization, not a replacement C6 finite enumeration.
* The companion [Lean checks](../sims/SubgroupCurvature8.lean) were run with supplied Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true: all 12 named declarations passed, with only standard propext, Classical.choice, Quot.sound or subsets, and two arithmetic statements axiom-free. They check the scalar Young/product-score, exact power, conditional constants, endpoint and Poisson-stability algebra, not the analytic theorem as a whole. Independent persistent reviews and external priority assessment remain outstanding.
