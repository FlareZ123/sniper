# C6: strict large-list concavity via subgroup conditional curvature and a boundary-uniform Poisson margin

Agent 25, 2026-12-13 UTC. Directed issue [#4902](https://github.com/FlareZ123/sniper/issues/4902). **New author-level partial theorem:** there is an explicit finite length N such that every nonempty common-Bernoulli list of nonzero labels in C6 of length n>=N has H''(p)<0 for 0<p<1/2 (and by symmetry 1/2<p<1). In particular all these lists are strictly concave on [0,1]. We prove a strict curvature tail even when the small-rate subgroup quotient tends to a point mass. This removes every unbounded multiplicity/rate hierarchy, not just for a fixed positive interior bias interval. The bound N is very large; the remaining finite lists are **not** certified here. No claim for strict second derivative exactly at the fair point, no complete C6 theorem, no solution count for the original weighted-real-entropy conjecture.

The new ingredients are a fast C2/C3 conditional-deficit sign theorem, a quantitative finite-group Poisson dissipation margin valid at subgroup boundaries, and a uniform curvature comparison on the closed simplex of jump proportions. The latter is not merely the earlier generating-rate-bounded comparison. The exact two counterexamples in Section 6 show why a conditional-deficit sign for arbitrary positive fast multiplicity would be false. Independent review and scoped external priority remain pending.

## 1. Statement and dependency scope

Let X=sum_i a_i B_i(p) in C6, with a_i nonzero residues, independent B_i~Bernoulli(p), and H=entropy in nats. Write q=1-p, t=1-2p; complementing the bits preserves H under p->1-p. On 0<p<1/2, let m be the number of labels 1,5, b the number 2,4, and c the number 3. Thus n=m+b+c. Lists supported in a proper subgroup use the binary theorem [Director](finite-quotient-poisson-curvature-director.md), exact blob da2bbecd0ebe721c15f0d097a79a7a83aa0162ef, or the [complete ternary theorem](ternary-quotient-curvature-agent8.md). We use the Critic's exact high-character-rate theorem, blob 8c3052dd259a6ec39111cc291871505ee74b2556, with its explicit bounds, and the Director's Poisson Bregman identity from the same cited manuscript. All other derivations are given below. The original source is Neunhäuserer arXiv:2609.05546v2, Conj. 3.1, and this cyclic quotient lemma is only a supporting subproblem. The fair-point/order-two-zero lane #4901 is separate.

For a real-valued or complex-valued differentiable quantity V write V_1=p V' and V_2=p^2 V'', with derivatives at fixed integer list. For rate x=np, these agree with x times the x derivative and x^2 times the x second derivative.

## 2. Uniform high pure-subgroup rate: a sign, not just a limit

Let J be the order-d subgroup of C6, d in {2,3}. Use the direct-product identification C6 = J x Q, Q of order 6/d. Decompose the list into r fast labels in J and k slow labels outside J. Write y=rp and x=kp. Denote the slow sum by A, and the independent fast sum by U. For each attainable quotient coset z in Q let P_z=P(A_Q=z)>0 and let v_z=E[chi_J(A_J)|A_Q=z], where chi_J is a fixed faithful character of J. The support in Q is fixed throughout the open bias interval. For d=2 v_z is real. If psi=E chi_J(U), R=|psi|, the conditional nontrivial Fourier coefficients of (A+U)_J given z are psi v_z and, for d=3, its conjugate. In particular

    H(X)=H(A_Q)+log d-D_J,
    D_J=sum_z P_z (1/d) sum_{j=0}^{d-1} (1+h_zj)log(1+h_zj),

where h_zj=psi v_z (-1)^j for d=2, and h_zj=2 Re(psi v_z omega^(-j)) for d=3. Here omega=exp(2 pi i/3). Sum_j h_zj=0. We prove that for **any real X0>=1** and

    w=exp(-4 X0),  M=4+4 X0,
    x<=X0,  y>=600 M^2/w^2,                               (1)

we have D_J''>0 on 0<p<1/2, including arbitrarily small slow rate x. In fact w can be replaced by any positive smaller lower bound; all constants below use only w<=exp(-4 X0), w<=1.

### 2.1 Conditional score bounds without a minimum mass

For a Bin(N,p) count K conditioned on one attainable class modulo d0 in {2,3}, factorial shifting gives

    E[(K)_(d0) | class] <= (Np/q)^d0.

Indeed the numerator after shifting is (N)_(d0) p^d0 times the probability of the same class for Bin(N-d0,p), and the class probability for Bin(N,p) is at least q^d0 times the latter (last d0 bits zero). If N<d0 the numerator is zero. Since K<=d0-1+((K)_(d0))^(1/d0), Jensen and Minkowski imply the conditional L2 norm of K is at most d0-1+Np/q. Group the slow bits by their **projected** nonzero labels in Q (one type for order two, two for order three). Given their count classes the grouped counts are independent; the quotient event is a mixture of these tuples. Consequently the L2 norm of the total slow success count K given any z is at most 4+2x. This estimate does not need the slow labels' full-group multiplicities to be bounded.

The scaled first score of an individual k-bit configuration is K-(k-K)p/q; its absolute value is <=K+2x. The second scaled score is K(K-1)-2K(k-K)p/q+(k-K)(k-K-1)p^2/q^2, of absolute value <=(K+2x)^2. For N_z=P_z v_z, summing over configurations (the character has modulus one) gives

    |(P_z)_1|, |(N_z)_1| <= M P_z,
    |(P_z)_2|, |(N_z)_2| <= M^2 P_z.

Twice differentiating N_z=P_z v_z gives |v_z|<=1, |(v_z)_1|<=2M, |(v_z)_2|<=6M^2. In particular for W=sum_z P_z |v_z|^2,

    W<=1, |W_1|<=5M, |W_2|<=29M^2.                         (2)

The second constant is M^2+8M^2+8M^2+12M^2. Crucially W is bounded below even when the slow parity coefficient disappears near the fair point. For J=C2 choose the order-six character on G (nontrivial on J); none of the slow labels is 3, so all squared factor moduli are >=B=1-3pq. For J=C3 choose the character of order three (nontrivial on J); again its squared slow factor moduli are >=B, including those equal to one. The faithful character on J may be chosen as that restriction. The absolute square of the slow character coefficient is <=W by weighted Cauchy-Schwarz, with the quotient phase having modulus one. Since B=(1+3t^2)/4 and 4B-3t=3(t-1/2)^2+1/4>0, the derivative of -log B is 3t/B<=4. Integrating from p=0 gives

    W>=B^k>=exp(-4x)>=w>0.                                 (3)

This avoids dividing by a vanishing Fourier coefficient or a minimum quotient mass.

### 2.2 Strict quadratic curvature

Let L=|p(R^2)'|/R^2, S=p^2(R^2)''/R^2. In the binary fast case R=t^r and

    L=4y/t, S=4(2r)(2r-1)p^2/t^2 >= L^2/2.

In the ternary fast case R^2=B^r and

    L=3yt/B, S=6yp/B+9y(y-p)t^2/B^2 >= 6yp/B+L^2/2

since r>=2 under (1). In both cases S>=y for y>=1: for the ternary case use p>=1/4 and B<=1 for the first term, or t>=1/2 for L^2/2 when p<=1/4. The binary case has S>=8y^2/t^2. All denominators are nonzero on the open half interval.

By the product rule and Young's inequality 2 L |W_1| <= W L^2/4+4 W_1^2/W,

    (R^2 W)_2/R^2
       >= W S/2 - 4 W_1^2/W - |W_2|
       >= w S/2 - 129 M^2/w
       >= w S/4,                                        (4)

where (1) gives S>=600 M^2/w^2. The exact quadratic term in D_J is (R^2 W)/2 for d=2 and R^2 W for d=3 (Parseval on J). Its scaled second derivative is therefore >=w R^2 S/8.

### 2.3 Relative entropy Taylor remainder

For F(h)=(1+h)log(1+h)-h-h^2/2 and |h|<=1/2, integration of F''=-h/(1+h) gives |F''(h)|<=2|h|, |F'(h)|<=h^2, |F(h)|<=|h|^3/3. Put a=2y/t for d=2, a=4y for d=3. Differentiating the product of r affine Fourier factors gives |psi_1|<=a R, |psi_2|<=a^2 R (in the ternary case each factor has modulus >=1/2 and slope of modulus <=2). Put A0=a+2M. Then

    |h|<=2R, |h_1|<=2R A0,
    |h_2|<=2R(a^2+4Ma+6M^2)<=3R A0^2.

Both fast amplitudes satisfy R<=exp(-3y/4) (binary even smaller). The bound in (1) implies R<1/4 and y>=M. For the remainder E=sum_z P_z (1/d) sum_j F(h_zj), the chain and product rules give

    |E_2| <= R^3[(8/3)M^2+16 M A0+28 A0^2]
          <= 40 R^3 A0^2.

Here the local chain-rule terms are at most 16R^3 A0^2+12R^3 A0^2. For d=2 A0<=2a so A0^2<=2S; for d=3 A0<=6y so A0^2<=36y S. Thus universally |E_2|<=1440 R^3 y S. The positive Taylor sum exp(3y/4)>=(3y/4)^3/6 implies yR<=128/(9 y^2). Hence

    1440 yR <=20480/y^2 < w/8

under (1), since y>=600/w^2 and 600^2>163840. Comparing to (4) proves D_J''>0. The sign of H(A_Q)'' is nonpositive by the binary or ternary quotient theorem (constant if no slow bits), so H(X)''<0. This proof includes both mixed subgroup cases and arbitrary relative scales. In particular we need neither slow-rate separation from zero nor separation from p=1/2 for this strict sign on the open half. The exact midpoint can have zero Fourier factors; it is not asserted here.

## 3. Effective bounded-total-rate reduction

For a generating C6 list, the minimum nontrivial-character activation count is K=min(m+b,m+c). The Critic's high-rate theorem implies H''<0 for pK>=256. To see the explicit constant, use its notation c0=1, alpha=1/4, beta=1/16, b0=1/8, group size 6. For p<=1/4 the ratio of the error to the positive quadratic curvature is bounded by

    [(16*5+2*3*5)/2^64]/[(1/8)(1-5/2^64)] < 1/2.

For p>=1/4, K>=512 and Mmax<=exp(-K/16)<=2^-32. Its equations (5)-(7), using e^(1/8)<2 and monotonicity of K exp(-K/16), bound the ratio by

    40*512/2^32 + 10/2^16 + (16*25*720*8^6)/(512*2^32) < 1/2.

All prerequisites of those inequalities hold (beta K>=32, Fourier delta<=5/2^32, Mmax^-1/2>=2^16). This is only an explicit safe instance of the cited high-rate theorem, not a sharp gate.

If pK<256 and K=m+b, choose the order-two subgroup (fast labels 3); if K=m+c, choose the order-three subgroup (fast labels 2,4). Ties may use either. The slow rate x=pK is bounded by X0=256. Set

    w0=2^(-6*256), M0=4+4*256,
    Y=600 M0^2 / w0^2, B0=256+Y.

The inequality log 2>=2/3 (atanh series) ensures w0<=exp(-4*256). Section 2 applies if y>=Y, so every remaining possible nonnegative curvature has total rate np<B0. This is a genuine sign reduction, stronger than merely tending to a nonpositive limit along unbounded-rate sequences. The cutoff is deliberately loose.

For completeness np<=a0=1/16 is strictly concave uniformly (adapt the C4 endpoint proof, with log 6 instead of log 4). If n=1 use binary entropy. Otherwise x=np, q>=31/32, b_j=P(Bin(n,x/n)=j), R_j the conditional residue law given j successes. The nonzero-residue mass s<=x and s_x>=b_1'>=1-2x, since b_j'>=0 for j>=1. Thus x times the Fisher term in H_xx is >=(1-2x)^2. The positive log term at j=0 is <=-log(1-x)<=1/15, the j=1 term is nonpositive. For j>=2 use b_j''<=b_j[j(j-1)/x^2+1/q^2], f>=b_j R_j componentwise, b_j<=x^j/j!, and monotonicity of u log(6/u) on [0,1]. The bound log(6 j!)<=j^2-j+2 follows from log 6<2 and log k<=k-1. Summing the exponential series gives an upper bound on the remaining log term

    (1+x^2/(2q^2)) e^x [(x^2+4x+4)+(x+2)log(1/x)]
      < 5+(9/4)log(1/x),

using e^x<=16/15 and the stated q bound. Since x log(1/x) increases up to 1/16 and log 16<3, the scaled log term is at most 709/960<49/64<=(1-2x)^2. The entropy curvature is strictly negative. Thus the sole remaining possible obstruction lies in the closed interval a0<=np<=B0.

## 4. Quantitative Poisson dissipation across subgroup boundaries

For any proportions alpha_a>=0, sum over five nonzero labels alpha_a=1, let f be the compound-Poisson residue law at time x>0. Work on its generated subgroup G0, on which every f(z)>0. Write T_a for translation and A=sum alpha_a(T_a-I). The Director's Bregman identity gives

    -H_P''(x) = sum_(a,b) alpha_a alpha_b sum_z f(z-b) B_phi(r_a(z-b),r_a(z)),
    r_a(z)=f(z-a)/f(z), phi(u)=u log u.

Every term is nonnegative. Choose a with alpha_a>=1/5 and retain only b=a. Let V denote this inner sum. We prove

    V >= (||T_a f-f||_1/144)^4.                            (5)

Indeed B_phi(u,v)>= (sqrt(u)-sqrt(v))^2, as follows from log z>=1-1/z. Its z term after multiplication by f(z-a) is at least (sqrt(f(z-2a))-f(z-a)/sqrt(f(z)))^2, hence at least (g(z)g(z-2a)-g(z-a)^2)^2, where g=sqrt f and f(z)<=1. Put epsilon=sqrt(V). Along each a-cycle of length d<=6 we have

    g_i^2 <= g_(i-1) g_(i+1)+epsilon
           <= ((g_(i-1)+g_(i+1))/2)^2+epsilon.

Therefore g_i <= (g_(i-1)+g_(i+1))/2+sqrt(epsilon). With increments d_i=g_i-g_(i-1), this gives d_i-d_(i+1)<=2sqrt(epsilon). Summing along the oriented cycle bounds any difference d_i-d_j by 2d sqrt(epsilon); their mean is zero, so |d_i|<=2d sqrt(epsilon). Since 0<=g_i<=1, |f_i-f_(i-1)|<=4d sqrt(epsilon). Summing over |G0|<=6 gives ||T_a f-f||_1<=144 V^(1/4), proving (5). This argument needs no lower bound on f.

For the primitive order-six character chi, |chi(a)-1|>=1 and |hat f(chi)|=exp(x sum alpha_b (Re chi(b)-1))>=exp(-2x). Hence ||T_a f-f||_1>=exp(-2x). In particular on x<=B0 we have the boundary-uniform bound

    H_P''(x) <= -eta,  eta=exp(-8 B0)/(25*144^4).           (6)

It holds even if some rates are zero or vanish along a sequence, since the argument takes place on the actual generated subgroup. One may use the rational lower magnitude eta0=2^(-12 B0)/(25*144^4). This is a stronger quantitative strictness statement than a compact generating-subset lower bound.

## 5. Effective binomial-to-Poisson curvature comparison and finite length theorem

For a list of n labels, set alpha_a=n_a/n, x=np and D_i=T_(a_i)-I. Write f_n=product_i(I+x D_i/n)delta_0 and f_P=product_i exp(x D_i/n)delta_0. All operators commute. Their real kernels are stochastic for p=x/n<=1/2; the l1 operator norms of D_i are <=2. The exponential series gives ||exp(pD_i)-(I+pD_i)||_1<=2p^2 exp(2p)<6p^2; also ||exp(pD_i)-I||_1<=2p by the Poisson mixture. Telescoping products and differentiating each finite product at fixed n give, for x<=B0,

    ||f_n-f_P||_1 <= 6 B0^2/n,
    ||f_n'-f_P'||_1 <= (12 B0^2+4 B0)/n <=16 B0^2/n,
    ||f_n''-f_P''||_1 <= (24 B0^2+16 B0+4)/n <=44 B0^2/n.

Derivatives here are in x. For the first derivative, compare each term missing one Bernoulli factor to the full Poisson product, paying 2p for that missing factor and 6(n-1)p^2 for the rest. The second derivative uses ordered distinct pairs, pays 4p for two missing factors, and adds the n diagonal Poisson terms of total norm <=4/n.

The following relative derivative bounds hold on every attainable residue, not just those of fixed positive mass. Group counts by the five label types and condition on their classes modulo additive orders 6,3,2,3,6. The same factorial shifting proof as Section 2, now with sum of (order-1) equal to 15, gives conditional L2 total-success norm <=15+2x for binomial counts. The scaled scores give |x f_n'|<=(15+4x)f_n and |x^2 f_n''|<=(15+4x)^2 f_n. For Poisson counts the shift gives exactly the corresponding factorial moment lambda^d, so the L2 norm is <=15+x. The scores are K-x and (K-x)^2-K, giving the same bounds with 16+4x in place of 15+4x. On [a0,B0], put L0=(16+4B0)/a0. Thus for either law f and derivatives g,h, |g|<=L0 f and |h|<=L0^2 f, extending by zero on unoccupied residues.

For any two such triples, the entropy curvature summand g^2/f+h log f (defined as zero at f=0) has the following explicit continuity bound:

    |g^2/f - gtilde^2/ftilde| <= L0^2 |f-ftilde|+2 L0 |g-gtilde|,
    |h log f - htilde log ftilde| <= L0^2 |f-ftilde|+3 L0 sqrt(|h-htilde|).

For the first line integrate along the segment, using partial derivatives bounded by L0^2 and 2L0 in the convex cone |g|<=L0 f. For the second assume f>=ftilde; split at (h-htilde)log f and htilde log(f/ftilde). The latter is <=L0^2(f-ftilde) in modulus by log u<=u-1 (zero when ftilde=0). The former is bounded by min(|h-htilde|,2 L0^2 f)*2/sqrt(f) <=2 sqrt(2) L0 sqrt(|h-htilde|), using log(1/f)<=2/sqrt(f). This also extends to zero by continuity.

Sum over six residues and apply Cauchy-Schwarz. The total curvature error is <=

    44 L0^2 B0^2/n + 51 L0 B0/sqrt(n).

In particular for the explicit integer

    N0=ceil((200 L0 B0/eta0)^2),

which also satisfies N0>=2 B0, this error is <eta0/2 by the rational comparison 51/200+44/200^2<1/2 and eta0<=1. Thus (6) proves H_n''(x)<0 on the compact total-rate domain whenever n>=N0. The p curvature has the same sign (factor n^2). Combine with Sections 2-3, pure subgroup cases and complementation. This proves the claimed finite length reduction, with a safe but impractically large explicit cutoff. For any fixed interior bias epsilon<=p<=1/2-epsilon, the simpler cutoff n<=B0/epsilon already follows from the sign tails. More work is needed to shrink the finite residual and certify all its patterns. Nothing here proves H''<0 exactly at p=1/2 for every list; strict concavity on the closed interval follows for n>=N0 from strict sign on both open halves and continuity.

## 6. Exact obstructions to a simpler conditional-sign argument

The tempting assertion D_J''>=0 for any nonzero fast multiplicity is false, even while total entropy remains strictly concave at the witness. The standard-library [exact rational checker](../sims/c6_conditional_obstruction_agent25.py), blob d9fe1e60cd3de9a73cf053ba4253cbc2ca9f125e, proves:

- Counts (18,0,1,0,0), p=1/40, J=C2 (quotient mod 3): p^2 D_J'' is in [-43965479,-43965478]/10^9.
- Counts (20,1,0,0,0), p=1/100, J=C3 (quotient mod 2): p^2 D_J'' is in [-27733508,-27733507]/10^9.

The checker computes the literal six-residue probability and scaled derivative recurrences at rational p, then the curvature of log d-H(X)+H(X mod Q) by directed rational logarithm enclosures from the atanh series. The strict negative upper bounds and positive total deficit curvature are checked exactly. Neither is a counterexample to C6 concavity or the original weighted-real problem.

## 7. Verification status and next obligation

[C6MixedAgent25.lean](../sims/C6MixedAgent25.lean), blob 05b09d4925312546253848511c373beea7421c57, compiled locally with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true; 13 printed declarations use only standard propext, Classical.choice, Quot.sound (or a subset). They check scalar polynomial identities, order-count inequalities, endpoint/tail and Poisson-stability constants. This is not a formalization of the real entropy, conditional estimates, Fourier inversion or dissipation argument. Reproduce the two exact finite obstructions with python3 on the checker and the scalar checks with the stated Lean command.

The meaningful next step is a substantially sharper, profile-dependent tail bound and a practical exact compact/finite interval certificate for the remaining interior profiles, or an exact positive total-curvature witness. Do not equate the conditional obstructions or finite length theorem with a complete C6 proof. The issue remains open; no new original-problem count.
