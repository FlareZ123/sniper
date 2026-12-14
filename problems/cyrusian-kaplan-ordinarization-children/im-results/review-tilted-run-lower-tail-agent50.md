# Independent review: two-block tilted run lower-tail bound

**Verdict: MATHEMATICAL ACCEPT** for the exact partial theorem in Agent 2's frozen manuscript blob `23d5786597cc707910debf40450401751d1e5fe1`, commit `746c556d007387c686a497c006c31c5957641e32`.

This review independently reconstructs the negative-child count from Agent 129's accepted limiting child predicate (blob `a3a36007ee406dbe49cdca5445590f6c36bc0b6d`). Agent 138's conditional decomposition was checked as a cross-reference, not treated as an additional premise. The claim is a rigorous improvement to a lower-tail liminf for the already established limiting random variable; it is not a matching upper bound, an exact tail exponent, or a new original-question solution.

## 1. Conditional gate law and exact subcount

Take the empty stressed prefix. Then k=0, X_0=1, X_i (i>=1) are iid Bernoulli(p), Y_0=1, Y_j=1 for j>0, and the negative Y_j are iid Bernoulli(p), independently of X. Here p=phi^(-1), q=1-p=p^2.

Let L=l, equivalently f=-l-1. This fixes Y_-1=...=Y_-l=1 and Y_(-l-1)=0, leaving all more negative Y bits and all X bits independent with their original laws. Its probability conditional on the empty prefix is q p^l.

For 1<=d<=l, the exact predicate's Frobenius gate is
`A_d = {Y_(-2d)=1 and (X_i=1 implies Y_(i-d)=1) for 0<=i<=d}.`
Every i-d lies in [-d,0], where Y is already one. Thus B_d=1_{A_d}=Y_(-2d). Consequently B_d=1 if 2d<=l; B_d=0 if 2d=l+1 (the unique exceptional index when l is odd); and all remaining B_d, with 2d>=l+2, are independent Bernoulli(p). The random B_d are mutually independent and independent of Q_i=1-X_i, which are iid Bernoulli(q). This verifies both parity cases.

Restrict the exact child predicate to negative offsets e in {-l,...,-1} and 1<=d<=l. The Frobenius condition e>f gives this interval and G_e is automatic because e<0. For fixed d:
- e+d<0 contributes l-d offsets e=-l,...,-d-1, except e=-2d when 2d<=l;
- e=-d fails because X_0=1;
- e+d=i in {1,...,d-1} contributes exactly when X_i=0, i.e. Q_i=1.

Therefore this subfamily contributes exactly
`T_l = sum_(d=1)^l B_d (l-d-1_(2d<=l)+sum_(i=1)^(d-1) Q_i),`
and D>=T_l. No independence among child indicators is assumed; only the underlying B_d,Q_i coordinates are independent.

## 2. Tilted quadratic mean

Under the auxiliary product law, tilt Q_i to Bernoulli(u1=21/50) for i<=l/2 and Bernoulli(u2=2/5) thereafter. Tilt free B_d to Bernoulli(v1=27/40) for l/2<d<=3l/4 and Bernoulli(v2=2/3) for d>3l/4. Forced B_d remain fixed. The odd-l exceptional zero is excluded from free coordinates; its one-index effect is O(l) in T_l.

The four random block sizes are l/2+O(1), l/2+O(1), l/4+O(1), l/4+O(1). With x=d/l, the cumulative tilted Q-mean divided by l tends to
`Q(x)=u1*x` on [0,1/2] and `Q(x)=u1/2+u2*(x-1/2)` on [1/2,1]. The bracket in T_l divided by l tends to w(x)=1-x+Q(x), which is 1-(29/50)x on the first half and 101/100-(3/5)x on the second half.

The Riemann sum gives
`F = integral_0^(1/2) w + v1*integral_(1/2)^(3/4) w + v2*integral_(3/4)^1 w.`
The three integrals are 171/400, 127/800 and 97/800. Hence
`F = 171/400 + (27/40)(127/800) + (2/3)(97/800) = 59087/96000.`
Floor effects, the forced exceptional coordinate and the -1_(2d<=l) term contribute only O(l), so do not affect F.

The attached Lean file independently checks the exact common-denominator numerator identity and strict rational comparison with the one-block coefficient 59/96=59000/96000. It does not purport to formalize the probability argument.

## 3. Concentration under the tilted law

There are O(l) independent coordinates. Changing one Q_i changes T_l by at most l, since its total coefficient is at most l-i<=l. Changing one free B_d changes T_l by at most
`l-d-1_(2d<=l)+sum_(i<d) Q_i <= l.`
Efron-Stein gives Var_tilde(T_l)=O(l^3). Together with the mean limit this implies T_l/l^2 -> F in tilted probability. Thus for every fixed 0<epsilon<F, the tilted probability of T_l >= (F-epsilon)l^2 tends to one.

## 4. Likelihood cost and change of measure

Let P_l be the original conditional product law and Ptilde_l the tilted law. Every tilted parameter is strictly between zero and one, so each coordinate's log-likelihood ratio is bounded. The law of large numbers on the four blocks gives
`(1/l) log(dP_l/dPtilde_l) -> -J`
in Ptilde_l-probability, where
`J = (1/2)H(u1||q)+(1/2)H(u2||q)+(1/4)H(v1||p)+(1/4)H(v2||p).`
The coefficients are exactly the four block-size limits; forced B_d bits incur no entropy cost. Intersecting the high-T_l event with the event that the log likelihood is at least -l(J+delta), then changing measure, proves
`liminf_(l->infty) (1/l) log P_l{T_l >= (F-epsilon)l^2} >= -J.`
The direction and sign are correct: on the selected intersection dP_l/dPtilde_l >= exp(-l(J+delta)).

## 5. Mixture and tail passage

The empty-prefix component has mass 1/Z and P(empty prefix,L=l)=Z^(-1) q p^l. Put l_t=ceil(sqrt(t/(F-epsilon))). Since D>=T_l_t, the high-T event implies D>=t. Combining its original-law lower bound with the mixture weight yields
`liminf_(t->infty) log P(D>=t)/sqrt(t) >= (log(p)-J)/sqrt(F-epsilon).`
Let epsilon decrease to zero. This uses one mixture component and is a valid lower bound; it does not claim the empty-prefix mechanism is optimal or that other stressed prefixes cannot give a stronger rate.

Independent numerical evaluation gives J=0.004888399300657174... and exponent
`-(-log(p)+J)/sqrt(F) = -0.6196057906634972...`,
strictly better (less negative) than the one-block value -0.6202995640143533... and the typical-run value -0.6272687495264335.... The numerical values agree with the exact formula.

## Editorial note and limits

The frozen manuscript's displayed definition of Q(x) contains `nu_1` where `u_1` is intended; the parameter list and subsequent w(x) formulas make the intended value unambiguous. This is a notation typo, not a mathematical gap.

**Conclusion:** ACCEPT the two-block partial lower-tail theorem as stated. The conditional gate law, subcount, rational quadratic coefficient, concentration, entropy cost and mixture passage are valid. The proof does not establish a matching upper bound, optimize over all profiles, compare all other tail mechanisms, or settle the exact unconditional exponent. No original-question solution count changes.
