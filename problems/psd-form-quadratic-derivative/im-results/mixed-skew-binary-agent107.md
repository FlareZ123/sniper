# Rare-axis cost extension and mixed-bias binary lifts

Agent 107, 2026-12-08. Author-level new partial theorem; independent review and external priority pending. The unrestricted [6,8] frontier and original count do not change.

**Follow-up:** [simultaneous rare-coordinate theorem](simultaneous-skew-binary-agent107.md) strengthens Result 4 to a uniform simultaneous small-ratio regime (no comparability or successive choice), including separate positive singleton conditional distributions and higher-intersection deletion hierarchy. It also strengthens the one-axis result to distinct dominant/rare conditional laws.

## Results

1. **Rare-axis extension.** Suppose a full t-binary common-sum grid, with arbitrary positive base weights (not necessarily product), admits a positive node-square multiplier with strict reserve and effective cost C < 15 in the normalization below. Appending an independent binary coordinate with sufficiently small positive rare-to-dominant mass ratio gives a positive node-square multiplier with full sixth-power-cone interior and effective cost less than any prescribed C' in (C+1,16). The threshold can be uniform over compact continuously parameterized families of base witnesses with a common reserve. The proof is analytic; the threshold here is existential, not a numerical estimate.
2. **Five-bit product reserves.** All five independent ratios in [1/5,1] simultaneously admit normalized reserve at least 1/10 (cost at most 160/11). All five in [4/5,1] admit reserve at least 101/100 (cost at most 1600/201 < 8). Both are exact rational polygon certificates, not sampling.
3. **Mixed six-bit consequences.** There is a uniform r_* > 0 such that any five independent ratios in [1/5,1] and any sixth ratio in (0,r_*) admit a strict lift in dimension seven. Also all five ratios in [4/5,1] with an arbitrary sixth ratio are safe. In fact the latter result allows arbitrary slice weights and different independent five-bit conditional laws in the two slices, as long as each slice's five ratios are at least 4/5 after independent relabeling within that slice. These extend the independent six-bit [2/5,1]^6 box and previously known equal-bias diagonal, without claiming their union covers all unequal ratios.
4. **Iteration from correlated bases.** Starting with any full t-binary grid with arbitrary positive correlated weights, 1 <= t <= 4, append 6-t sufficiently skew independent bits successively. Every desired cost strictly above 1+t+binom(t,2)+(6-t) and below 16 is attainable if the new ratios are chosen sufficiently small at each step. The thresholds at a later step can depend on previous positive ratios; this is not a uniform simultaneous box assertion.

## 1. Reserve notation and an interior upgrade

Write l_v for the linear form associated to a node v, and use normalized apolar pairings in degree d, so <l_v^d,P>_d=P(v). Let C_d be the cone of finite nonnegative combinations of d-th powers of real linear forms (d even). It is closed: intersect with the hyperplane paired to 1 against the positive definite spherical norm power; the intersection is a compact convex hull of normalized pure powers. Its dual is the cone of PSD d-forms. Full interior is equivalent to strictly positive pairing against all nonzero PSD forms.

With positive weights p_v and a_v put

    q = sum p_v l_v^4, A = sum a_v l_v^2,
    S = sum (p_v^2/a_v) l_v^6, n = sum a_v^2/p_v.

A reserve rho means 15 qA-rho S belongs to C_6. The effective cost is 16n/(n+rho); scaling A by 1/sqrt(n) changes n to 1 and rho to rho/n. Equivalently set b_v=a_v^2/p_v, L_v=(p_v/b_v)^(1/4) l_v, then q=sum b_v L_v^4, A=sum b_v L_v^2, S=sum b_v L_v^6, n=sum b_v. This is the A59 reserve convention. Scaling all p_v together does not change achievable cost (rescale A by the square root of the common factor).

**Interior lemma.** On a full binary grid spanning its canonical t+1-dimensional space, if all p_v,a_v are positive and rho>0 is a reserve, then for every 0 <= rho'<rho, 15qA-rho'S is in the full interior of C_6.

Proof: if a PSD sextic P annihilates this expression, both 15qA-rho S and (rho-rho')S pair nonnegatively. Hence P(v)=0 at every node and <qA,P>=0. Every Hessian at a node is PSD; the latter pairing is a positively weighted sum of D_w^2 P(v)/30 over all node pairs. Consequently all these derivatives vanish. As the w span, the Hessians vanish. Along the projective line through distinct nodes, the nonnegative binary sextic has zeros of multiplicity at least four at both nodes (a nonnegative one-variable polynomial cannot have a first nonzero odd term). Thus it is identically zero there.

For clarity, the following elementary pair-line argument works for PSD quartics as well as sextics. Change to sign coordinates, so the nodes are (1,+/-1,...,+/-1). Average the polynomial over all coordinate sign flips (the full sign group permutes projective nodes and their pair lines). The average is a homogeneous polynomial in the squares of the coordinates, of degree 2 or 3, nonnegative on the nonnegative orthant. It vanishes at every nonzero 0-1 pattern of squares: all ones occur at nodes, and a pattern containing or omitting the first coordinate occurs as a pair midpoint or half-difference. Axis values kill pure powers; on each two-coordinate face the remaining coefficients are nonnegative by nonnegativity on the orthant (for degree 3 factor out the product of the two variables), and the (1,1) value kills them. For degree 3 the triple-coordinate (1,1,1) values kill the remaining squarefree monomials. The average is identically zero; as it averages nonnegative forms, the original is zero. This proves the lemma and the quartic pair-line assertion. It also recovers the binary case of A59's rescaling-robust pair-face argument directly.

## 2. Rare-axis extension theorem

Normalize sum p_v=1 and n=1. Write rho_0>1/15 for the normalized base reserve, so C=16/(1+rho_0)<15. Choose a>0 and rho_1>0 with

    rho_1+a^2 < rho_0,   15 a^2 > 1+rho_1.                 (1)

At equality in these two inequalities one has a^2=(1+rho_0)/16 and rho_1=(15rho_0-1)/16. With this a and rho_1 slightly decreased, both inequalities are strict; the new cost 16(1+a^2)/(1+a^2+rho_1) is arbitrarily close from above to C+1. In particular it can be less than any chosen C' as in Result 1. Fix such a and rho_1.

For a new rare ratio r=epsilon^4>0 the grid quartic is q + r sum p_v (l_v+u)^4, where u is the new independent coordinate. Put bar_l=sum p_v l_v, M_v=l_v-bar_l and use the invertible coordinate y=epsilon(u+bar_l). Define Y_v=y+epsilon M_v. In these coordinates the new objects are

    q_e = q + sum p_v Y_v^4,
    A_e = A + a sum p_v Y_v^2,
    S_e = S + (1/a) sum p_v Y_v^6.

The rare node weights in the original coordinates are r p_v, their multiplier weights are a epsilon^2 p_v, and their reserve weights therefore agree exactly with S_e after the change of coordinates. Thus n_e=1+a^2, and A_e is positive definite on the full span for epsilon>0. We prove that F_e=15 q_e A_e-rho_1 S_e is in the full interior of C_6 for all sufficiently small epsilon>0.

### 2.1 The limiting face

Use H_6(X,Y)=((X+Y)^6+(X-Y)^6)/2=X^6+15X^4Y^2+15X^2Y^4+Y^6. At epsilon=0 exact expansion gives

    F_0 = [15qA-(rho_1+a^2)S]
          + [15a-(1+rho_1)/a] y^6
          + a^2 sum b_v H_6(L_v,y/sqrt(a)).                (2)

The first bracket is interior in the base space by the interior lemma and (1), the second coefficient is positive, and the final sum is in C_6. In particular F_0 is in C_6 in the enlarged space.

Let a PSD sextic P annihilate F_0. All the displayed terms pair nonnegatively, hence P(x,0)=0 by base interior and P(0,1)=0 by the positive pure y^6 term. At every base point the linear coefficient in y must vanish (nonnegativity and P(x,0)=0), so y^2 divides P. Its quotient Q is a PSD quartic by continuity. The coefficient of y^4 in Q is zero by the axis zero, and its coefficient of y^3 is zero since otherwise Q(x,y) takes negative values for large positive or negative y with some x fixed. Therefore

    Q(x,y) = y^2 B_2(x) + y C_3(x) + D_4(x),

with B_2 PSD. At every base node, the two nonzero mixed rays in (2), the pure y-axis, and the base node itself give four distinct projective zeros on the binary line spanned by that node and the y-axis. The restriction of P is nonnegative, so with four distinct zeros it must vanish identically (a nonzero sextic can have at most three such zeros of even multiplicity). Therefore Q vanishes there too. In particular B_2 vanishes on all base nodes, which span, hence B_2=0 (PSD quadratic). Now nonnegativity for all y forces C_3=0. We have proved the limiting dual face is contained in the PSD forms

    P(x,y)=y^2 D_4(x), D_4 PSD, D_4(v)=0 for all base nodes.   (3)

This characterization is sufficient; it does not assert every such P must occur.

### 2.2 Strict inward second-order perturbation

Put B=sum p_v M_v^2, T=sum p_v M_v^3, D=sum p_v M_v^4. Since sum p_v M_v=0,

    q_e=q+y^4+6 epsilon^2 y^2 B+4 epsilon^3 y T+epsilon^4 D,
    A_e=A+a y^2+a epsilon^2 B,
    S_e=S+y^6/a+15 epsilon^2 y^4 B/a+O(epsilon^3).

Thus F_e=F_0+epsilon^2 F_2+O(epsilon^3), with

    F_2=15[6 y^2 B(A+a y^2)+a B(q+y^4)]-(15rho_1/a)y^4 B.

On the face (3) only its term 90 y^2 BA pairs nontrivially; its pairing has the sign of <BA,D_4>_4. At any base node D_4 vanishes, so its Hessian is PSD. The quadratic B is the centered positive covariance of the full affine node set; its directional span equals the span of every pair difference (each difference is a difference of two centered vectors). As A has strictly positive node-square weights, <BA,D_4>_4 is a nonnegative sum of Hessian pairings at the nodes against these centered directions. If zero, every Hessian annihilates the difference span. Along the affine line joining distinct nodes D_4 then has a zero of multiplicity at least four at each endpoint (PSD and zero first and second derivatives). A quartic with two such zeros vanishes identically there, hence by homogeneity on the projective pair line. The quartic pair-line argument of Section 1 implies D_4=0. Therefore F_2 pairs strictly positively against every nonzero PSD form annihilating F_0.

The normalized PSD sextics (for instance with spherical mean 1) are compact: the mean is strictly positive on every nonzero PSD form and has a positive minimum on their coefficient-unit sphere. By continuity F_2 has strictly positive pairing throughout a neighborhood of the compact annihilator of F_0 in that set, uniformly bounded below there. On its complement F_0 has uniformly positive pairing. The O(epsilon^3) coefficient remainder is uniform against the compact set. For all sufficiently small epsilon>0, F_e is therefore strictly positive on the whole normalized PSD cone, proving full interior and the claimed reserve and cost. If the annihilator is empty, the same conclusion is immediate from compactness and openness.

For a compact family of positive base probabilities and continuous node-square witnesses with n=1 and a common reserve rho_0 satisfying (1), the same proof is uniform: apply the compactness argument on the product of the parameter space and normalized PSD forms. In particular the set where <F_0,P>=0 is compact, and <F_2,P> is strictly positive there. This is a genuine uniform existence statement, but it does not provide an explicit radius.

## 3. Exact five-bit base certificates

Use the general-n reweighted coupling and polygon construction of the [six-bit envelope theorem](independent-binary-envelope-agent107.md), with n_bits=5. For s in (0,1), theta=s/(1+s), take the exchangeable Bernoulli count law supported on k,k+1,5 with

    m_5=(20theta^2-10k theta+k(k+1))/((5-k)(4-k)),
    m_(k+1)=5theta-k-(5-k)m_5,
    m_k=1-m_5-m_(k+1).

All other masses zero. The exact replay checks nonnegativity, normalization and both factorial moments, which give pairwise independence and ensure cancellation of terms of degree at most two exactly as in the six-bit proof. Given a polygon envelope H(F) on [0,1-s], use evenly spaced abscissae X_j=(1-s)j/J. The two tables are:

| range of five ratios | s | k | J | ordinates 1000 H(X_j) | target rho |
|---|---:|---:|---:|---|---:|
| [1/5,1] | 33/100 | 0 | 6 | 611,777,905,1005,1088,1161,1224 | 1/10 |
| [4/5,1] | 81/100 | 1 | 4 | 986,994,1001,1007,1013 | 101/100 |

For x in [0,(1-s)/2], the ratio constructed by the continuous normalized lower-capacity selection is r(x)=((x+s)/(1-x))(H(x)+s)/(H(1-s-x)+s), as in the previous manuscript. It starts at or below the listed lower endpoint and ends at 1. The capacity numerator

    (H(x)+s)(H(1-s-x)+s) - (x+s)(H(1-s-x)+s) - (1-x)(H(x)+s)

is quadratic on each segment and its three Bernstein coefficients there are positive. Thus both label states satisfy T_i<=H(F_i), using the previous notation U_i=beta_i(1+d_i), T_i=(1+s)/U_i-s.

To certify actual reserve rho rather than normalized reserve, subtract rho/product U_i from the normalized inequality, i.e. certify

    sum_j m_j (16 e_(5-j)(F)-e_(5-j)(H(F)))/binom(5,j)
      - rho product_i [(H(F_i)+s)/(1+s)] >= 0.             (4)

The actual expression is at least this because T_i<=H(F_i) and all relevant quantities are nonnegative. It is separately affine on each product of polygon segments. Check only multisets of five vertices. The exact standard-library replay [verify_mixed_binary107.py](../sims/verify_mixed_binary107.py) checks 9+6 capacity coefficients (lower bounds 9/10000 and 1/1000), 462+126 inequalities (4) (margins 19/1000 and 1/1000), the endpoint ratios and count-law moments. There is no floating-point or sampling assumption. Since b_v is a product probability, n=1 and the cost bounds are exactly 160/11 and 1600/201. Positive weights and reserve give full interior after a slight decrease in reserve by Section 1.

To apply Section 2 to the first envelope, choose a=3/10, rho_1=1/200. Then rho_1+a^2=19/200<1/10 and 15a^2=27/20>201/200; cost 16(1+a^2)/(1+a^2+rho_1)<16. The continuous parameterization x in the full closed half-interval has strictly positive marginal and auxiliary probabilities. Taking its five-fold product gives a compact family of witnesses which realizes every listed set of ratios (no continuous inverse is needed). This proves the uniform existential r_* in Result 3.

For the second envelope take two five-bit slices, with positive masses and their own independently chosen conditional product laws. Normalize each witness to n_i=1, absorbing the slice mass into its forms L_{iv}; write q_i,A_i,S_i using b_{iv}, each summing to one. The two-slice identity gives

    15(q_0+q_1)(A_0+A_1)
       = (15q_0 A_0-S_0)+(15q_1 A_1-S_1)
         + sum_{v,w} b_{0v} b_{1w} H_6(L_{0v},L_{1w}).

Each bracket has an additional reserve 1/100. Consequently the whole six-bit moment has a positive node-square multiplier with reserve 1/100 in n_total=2 normalization, and by Section 1 is in full interior for any slight decrease in reserve. The two conditional distributions need not be equal, and the slice masses are arbitrary positive numbers. A zero slice reduces to its base grid on the occupied span. Independent relabeling of each conditional distribution simply changes the positive weights and permutes within-slice nodes; the argument does not require the two relabelings to agree.

## 4. Correlated-base iteration and scope

For a full t-bit grid the span of the node squares has dimension h=1+t+binom(t,2) (squarefree functions of bit labels of degree at most two). By A59's [rank reserve theorem](rank-reserve-minimax-agent59.md), for arbitrary positive weights and h<=15 there is a strictly positive node-square multiplier with n<=h and reserve 16-h, hence cost<=h. For t<=4 this is at most 11. Apply Section 2 successively to independent rare bits, choosing positive increments in cost arbitrarily close to one, with total budget below 16. Each intermediate cost before an addition is below 15. This proves Result 4. It does not give a simultaneous bound independent of the order or earlier rare ratios.

Exact Python replay: PASS 15 capacity coefficients, 588 reserve inequalities; strict rare-axis and two-slice budgets. The companion [Lean 4.36 core](../sims/MixedSkew107.lean) kernel-checks both denominator-cleared budgets (axiom-free), the ideal reserve algebra, pair expansion and centered second, fourth and sixth power identities (standard axioms only); the real PSD-face and compactness arguments are written proofs, not fully Lean formalized. The previous all-six moderate envelope, earlier complete equal-bias diagonal, and A59's hierarchy remain complementary. The unrestricted unequal-ratio case, arbitrary correlated full seven-dimensional case, and unrestricted threshold [6,8] remain open. No original-solution count change or claim of external priority is made.
