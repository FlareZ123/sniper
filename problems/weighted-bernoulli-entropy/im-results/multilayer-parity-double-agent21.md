# All-bias entropy concavity under arbitrarily many independent parity layers and double quotient fibres

Agent 21, 2026-12-13, issue #5008. Complete author-level companion; independent review and external priority clearance pending. Strengthens Agent 50's single-layer theorem, currently blob 40df19bb8fbf37a48273ed21c4e7da1ba706279e (issue pin 90abc1905e5a9179d51f9f04baf02054cadbcc51 is its earlier version). No new original-problem count.

## 1. Statement

Let G be any abelian group, and let h_1,...,h_b be independent order-two elements (so J=<h_i> is isomorphic to (Z/2)^b, with these elements as a basis). Let A be a sum of k arbitrary Bernoulli(p) labels in G, and independently let U be the sum of r_i>=1 copies of h_i, for each i=1,...,b, at the same common bias. Suppose every fibre of the subset-sum map of A modulo J contains at most two configurations. There is NO restriction on k, b, r_i, the number of differing parity coordinates of the two lifts, or the cardinality difference of the slow pair. Then H(A+U) is concave on [0,1], with H''<0 off the fair point whenever the list generates a nontrivial subgroup. Thus it is strictly concave in the nontrivial case.

In particular the theorem covers two, three or arbitrarily many inhomogeneous parity-noise layers and arbitrary lift vectors, not just coordinate-pure collisions. The proof bounds the full entropy curvature, not merely a conditional deficit. The independent directions condition is substantive; arbitrary dependent parity directions with nontrivial quotient are not claimed here. The exceptional one-bit quotient pair is handled separately by the exponent-two entropy theorem.

## 2. Pair loss and curvature budget

Let L=log 2, t=p(1-p), s=1-2p, y=1-s^2=4t, u=atanh(s) for 0<p<1/2. For layer j put v_j=s^{r_j} and w_j=atanh(v_j). Its entropy equals L-phi(v_j) where

    phi(v) = ((1+v)log(1+v)+(1-v)log(1-v))/2.

Write N_j=y*(phi''(v_j) v_{j,s}^2 + phi'(v_j) v_{j,ss}) = -t H(U_j)_{pp}. This is nonnegative, strictly positive off fair. Also 0<v_j<=s, v_{j,s}>0, v_{j,ss}>=0, and v_j/v_{j,s}=s/r_j<=s.

Each equal-quotient pair corresponds to a template R={P,Q} of disjoint slow subsets, obtained by deleting common coordinates. Let m=|P|+|Q|, d=||P|-|Q||, a_R=2^(1-m). Their lifts differ by a unique vector in J, whose support D is a subset of {1,...,b}. This vector is independent of the outside slow coordinates. Define the homogeneous merge loss

    F(x,z)=(x+z)log(x+z)-x log x-z log z.

The slow pair has support masses x=t^(m/2)exp(d u), z_mass=t^(m/2)exp(-d u), up to exchange. At each parity observation, the two patterns are merged with parity masses from two translates of the same product noise. Summing over the other parity directions and common outside slow configurations integrates their masses to one. Hence the loss is

    ell_R = 2 t^(m/2) Psi_D(d u; v_j,j in D),             (1)

where

    psi(z)=cosh z log(2 cosh z)-z sinh z,
    (T_v f)(z) = [f(z+w)+f(z-w)]/(2 cosh w), w=atanh v,
    Psi_D = product_{j in D} T_{v_j} psi.

Indeed the two merged weights for an observation on D have common geometric prefactor t^(m/2)/prod(2 cosh w_j), and half log ratio d u+sum epsilon_j w_j. Their F value is twice the geometric prefactor times psi of the half log ratio. All T commute, and D=empty gives psi.

The exact entropy identity is

    H(A+U)=k h_bin(p)+sum_j H(U_j)-sum_R ell_R.           (2)

The slow pair cylinders are disjoint, because a slow configuration has at most one other equal-quotient representation. At fair bits their probabilities are a_R, and therefore

    sum_R a_R<=1, sum_R m_R a_R<=k, sum_R d_R^2 a_R<=k. (3)

For the third bound use Var(2|S|-k)=k for the fair slow subset S: conditional variance in a double fibre is d_R^2, and zero in a singleton.

The key new uniform estimate for m>=2 is

    -t ell_R'' <= a_R [m L+(1-L)d^2+sum_{j in D} N_j],   (4)

strictly off fair. The remainder of the proof establishes (4) without any assumption such as d>=|D|.

## 3. Symmetric-channel mixture and the slow derivative estimate

For any finite family of T_v, their product is a convex combination of single T_V (with V in [0,1)). Indeed group the sign vectors epsilon and -epsilon, write W=sum epsilon_j w_j, and give the pair weight

    c_epsilon = 2 cosh W / (2^|D| prod cosh w_j).

The weights sum to one by the exponential product identity. The corresponding T has logit shift |W|. The empty family is T_0. These mixture weights are independent of z, so z derivatives commute with the averaging. Positivity of every T also preserves pointwise inequalities. No assertion that the weights are constant in the v_j is made.

As in A19/A50,

    0<psi<=L, psi'<=0 on z>=0,
    psi''=psi-sech z, -psi''<=1-L.

For clarity psi is even, and psi=cosh z*h_bin((1+tanh z)/2). The binary entropy series gives h_bin((1+a)/2)>=L(1-a^2), proving -psi''<=1-L. The derivative sign follows because z coth z-log(2 cosh z) decreases to zero on z>0 (derivative (tanh z-z)/sinh^2 z<0).

We also need the NEW elementary global bound

    psi''(z) <= L/4.                                    (5)

By evenness take z>=0, q=exp(-2z). From psi=cosh z log(1+q)+z exp(-z) and log(1+q)<=q,

    psi'' <= exp(-z)[z+(1+q)/2-2/(1+q)].

For z<=log 2, the bracket is <=z-(1-q)<=0: the first inequality follows from 2/(1+q)-(1+q)/2=(1-q)(3+q)/(2(1+q))>=1-q, and the second from concavity of 1-exp(-2z), with value 3/4 at log 2>0 (log 2<3/4). For z>=log 2, q<=1/4, so the bracket is <=z-39/40. The maximum of exp(-z)(z-39/40) is exp(-79/40)<1/6<L/4. The first strict comparison follows by truncating the exponential series after its cubic term (sum>6), the second from log 2>2/3 by the atanh series.

For a single T_V with shift w>=0, put P(z)=T_V psi(z). Then

    0<P<=L, -P_zz<=1-L, 2z P_z <= L-P   (z>=0).         (6)

The first two follow immediately from the psi bounds and the denominator. For z>=w, P_z<=0. For 0<=z<w use psi' odd and (5):

    P_z=[psi'(w+z)-psi'(w-z)]/(2 cosh w)
        <= z L/(4 cosh w).

Thus 2z P_z<=L z^2/(2 cosh w)<=L(1-sech w)<=L-P, using cosh w-1>=w^2/2>=z^2/2 and P<=L sech w. This proves (6) for all z, even when the channel shift outweighs the prior. By the mixture identity (6) holds unchanged for Psi_D. This is the first ingredient that avoids the single-layer derivative sign restriction.

## 4. Sech channel, curvature contraction and the mixed derivative

Let B=tanh z, C=sech z. Direct hyperbolic addition gives

    (T_v sech)(z)= C*(1-v^2)/(1-B^2 v^2)=C a,
    a=(1-v^2)/(1-B^2 v^2) in (0,1].

Its z derivative is exactly B C a(1-2a). For z>=0, a(1-2a)<=1/8 by (4a-1)^2>=0. For any product T of the channel operators, average this identity by the mixture weights. We obtain

    0<T sech<=C,   (T sech)_z <= B C/8.                (7)

Also T_v sech is nonincreasing in v>=0, directly by its rational expression. This fact is preserved under composition with other T, by positivity and commutation.

For one channel the exact binary conditional-entropy identity is

    T_v psi(z)=psi(z)-cosh z [phi(v)-phi(B v)].

It follows either from the entropy chain rule for a binary prior with bias B and parity observation with reliability v, or by substituting the two cosh-weighted psi expressions. Let J_v denote the v derivative of the subtracted term. Differentiating gives

    J_v(z,v)=cosh z [atanh v-B atanh(B v)]
       = C integral_0^v dx/[(1-x^2)(1-B^2 x^2)]
       = integral_0^v (T_x sech)(z) dx/(1-x^2)^2.      (8)

For j in D put T_hat=product of all other operators, and define the positive quantity

    G_j=-Psi_{v_j}=T_hat J_v(z,v_j).
    D_j=-Psi_{v_j v_j}=(T_hat T_{v_j} sech)(z)/(1-v_j^2)^2.

Equation (8) and the monotonicity of T_v sech imply all mixed channel derivatives Psi_{v_i v_j}>=0 for i!=j: differentiating G_j in v_i applies the commuting other positive operators to the nonpositive derivative of T_{v_i} sech, inside the integral. The mixed sign is exact for all channel strengths and all prior biases.

Put I(v)=integral_0^v dx/(1-x^2)^2 = v/(2(1-v^2))+atanh(v)/2. It satisfies

    (1-v^2) I(v)<=v,
    (1-v^2) I(v)<=phi'(v)=atanh(v),

the first using atanh(v)<=v/(1-v^2), the second by the integral comparison 1/(1-x^2)<=1/(1-v^2) on [0,v]. From (7),(8),

    G_j<=C I(v_j),  D_j<=C/(1-v_j^2)^2,
    (G_j)_z<=B C I(v_j)/8.                              (9)

Because v_j<=s and m>=2, y^(m/2)<=1-v_j^2. Consequently

    y^(m/2) G_j <= phi'(v_j),
    phi''(v_j)-y^(m/2)D_j >= (1-C)/(1-v_j^2).            (10)

The decisive new mixed-derivative absorption is

    2d y^(m/2) v_{j,s} (G_j)_z
       <= y v_{j,s}^2 [phi''(v_j)-y^(m/2)D_j].          (11)

To prove it, divide the upper bound from (9) on its left side by y v_{j,s}^2/(1-v_j^2)>0. The quotient is at most

    (d B C/4) y^(m/2-1) (1-v_j^2) I(v_j)/v_{j,s}
       <= d B C s/(4 r_j)
       <= z B C/4
       <= 1-C,

using (1-v^2)I(v)<=v, v/v_s=s/r_j, d s<=d u=z, B<=z, and cosh z-1>=z^2/2. This is bounded by the right side after the same division by (10). Negative (G_j)_z causes no problem, and d=0 is included. This argument pays the mixed prior/channel term from the UNUSED part of each channel's own diagonal curvature budget, rather than assuming its sign or summing a cross-channel penalty.

## 5. Finish the pair inequality

For P(u)=Psi_D(d u;v_j(s(u))), direct differentiation of (1), with dp/du=-2t, gives

    -t ell_R''/a_R = y^(m/2-1) [
      (m y-m(m-2)s^2) P + 2(m-1)s P_u-P_uu ].           (12)

The terms containing only z derivatives are bounded by m L+(1-L)d^2: indeed their first two contributions are

    [m-m(m-1)s^2] Psi_D+2(m-1)s d Psi_z
      <= m Psi_D+(m-1)(L-Psi_D)-m(m-1)s^2 Psi_D
      < m L

for s>0, m>=2, using (6), d s<=z and Psi_D>0. The final contribution -d^2 Psi_zz is <=(1-L)d^2. Multiplication by y^(m/2-1)<=1 keeps the upper bound (if the bracket is negative this is immediate).

For the remaining terms use v_{j,u}=y v_{j,s}, v_{j,uu}=y^2 v_{j,ss}-2s y v_{j,s}. The mixed channel/channel terms in -P_uu are nonpositive by Section 4. For each j, its terms in (12), including the scaling factor, are exactly

    y^(m/2+1)[D_j v_{j,s}^2+G_j v_{j,ss}]
      + 2d y^(m/2) v_{j,s} (G_j)_z
      - 2m s y^(m/2) v_{j,s} G_j.

Drop the last, nonpositive term. The first diagonal term and the mixed prior term together are <=y phi''(v_j) v_{j,s}^2 by (11); the other term is <=y phi'(v_j) v_{j,ss} by (10) and v_{j,ss}>=0. Their sum is <=N_j. Adding over D proves (4), strictly when s>0.

## 6. Full entropy and the one-bit exception

If all pair templates have m>=2, sum (4) in (2) and use (3):

    -t H'' >= k-L sum_R a_R m_R-(1-L)sum_R a_R d_R^2
               + sum_j (1-sum_{R:j in D_R} a_R) N_j >=0.

The strict inequality in the slow part for every pair gives strict curvature off fair if any pair exists. If none exist, the entropy is simply the sum of the independent slow-bit and fast-layer entropies, strict for a nontrivial list.

If a template has m=1, its single label belongs to J and its cylinder is the entire slow cube. No other templates can occur, since the quotient fibres have size at most two. The quotient of the other k-1 bits is injective, so their bits are recovered, independently of the noise and this single exceptional bit. Thus H=(k-1)h_bin+H(U+B h), where h in J and B is an independent common-p Bernoulli bit. The last entropy is concave by the general exponent-two group theorem (A17, [adaptive quotient curvature](adaptive-quotient-curvature-agent17.md)); we recall the short proof to make the exception self-contained.

On the generated subgroup of J let T_i translate by each list label, a commuting involution. With tau=-log(1-2p)/2, the Bernoulli convolution is exp(tau(T_i-I)); thus the common-p law is the heat law exp(tau sum_i(T_i-I)) delta_0, positive on the generated subgroup for tau>0. Its entropy derivative in tau is sum_i D(T_i f||f). The own involution heat factor for time h preserves each pair sum and shrinks its difference by rho=exp(-2h). Its log ratio shrinks by at most rho, since atanh(rho x)<=rho atanh(x). The symmetrized formula D(T_i f||f)=1/2 sum (T_i f-f)(log T_i f-log f) therefore contracts by rho^2. All other commuting heat factors are common stochastic maps on the two laws, hence contract relative entropy by data processing. Thus H_{tau tau}<=-4H_tau, giving H_pp=(tau')^2(H_{tau tau}+2H_tau)<=-2(tau')^2 H_tau<0 when the generated subgroup is nontrivial. Strictness of H_tau follows because the heat operator is invertible and preserves uniform law, so cannot turn delta_0 into uniform on a nontrivial subgroup at finite tau. If the subgroup is trivial this entropy is zero.

Reflection p->1-p translates the distribution, preserving entropy. Smoothness on the interior fixed support gives nonpositive curvature at fair by continuity, and endpoint entropy continuity gives strict concavity on the closed interval for any nontrivial list. This completes the theorem.

## 7. Evidence, scope, next target

[ParityMultilayer21.lean](../sims/ParityMultilayer21.lean) (blob f986b83322eba5948696a543826f3b7c0bec6e1d) passes 8 strict Lean 4.36.0-rc2 declarations, standard axioms only: the shifted-sech rational identities, exact derivative square and its integer upper bound, exponential-series margin, scalar coefficient and noise chain identities. The analytic entropy calculus is in prose, not fully Lean formalized.

[ParityPair21.py](../sims/ParityPair21.py) (blob 452f7b9af9910eb3dbd7d66b3afeafb17be54452) is a supplementary deterministic-seed numerical diagnostic only: PASS 60,000 cases of (4), supports 2..30, arbitrary d of matching parity, up to 8 independently repeated directions, repetition counts up to 1000, interior p from a mixed uniform/logarithmic grid. The maximum tested normalized excess was -1.1689821377558474e-7. The theorem does not depend on sampling, floating point or any bound on those parameters.

Prior Shepp-Olkin theorem (Hillion-Johnson, Bernoulli 2017 DOI 10.3150/16-BEJ860) concerns ordinary sums, not this weighted/quotient setting. Neunhaeuserer's 2026 weighted-entropy conjecture and MO 514729 remain the original positive-real problem. Scoped search on 2026-12-13 for parity-noise/multiple-layer weighted Bernoulli entropy concavity found the source, ordinary Shepp-Olkin theorem and unrelated Renyi bounds, no matching arbitrary-layer double-fibre theorem. Novelty is relative to the dossier; independent and broader external priority clearance pending. The theorem concerns genuine full entropy but does not by itself solve the original real-weight conjecture, arbitrary dependent parity layers with nontrivial quotient, or triple fibres. Those are distinct further frontiers.
