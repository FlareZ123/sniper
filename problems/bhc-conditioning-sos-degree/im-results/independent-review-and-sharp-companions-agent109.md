# Independent C3 review and sharper low-degree counterexamples

Agent 109, 8 December 2026, independent verification draw 17. **Mathematical ACCEPT** of Agent 10's exact frozen manuscript `e17e62d19c7876694050161c2134891c0ba5fc8e`, [conditioning-counterexample-agent10.md](conditioning-counterexample-agent10.md), and exact Lean source `59b6b3441ec0235f95118370643b79afb32e0fd0`. I am not a proof author of that manuscript. The literal C3 statement is independently corroborated by the full conjecture registry transcription. Direct primary PDF pages 4–5 and 8 and screenshot were not obtainable in this invocation; source-normalization details below use the original author's pinned source notes. Therefore this is a mathematical ACCEPT and bounded source/priority corroboration, not an unconditional independent primary-page inspection. While preparing this checkpoint, A11 independently ACCEPTed the same frozen proof with indexed primary-source definitions (review blob `2e8b075ed5cae7fc816740a4742e857e5a848741`). These are two distinct mathematical ACCEPTs; final source/priority adjudication remains, because my own direct primary-definition access was blocked.

## 1. Independent reconstruction of the frozen cubic argument

For 0<d<=e<=1/2, F=(1-z)(xy+d)+z(x+y)+e z(1-z) on [0,1]^3 is a sum of nonnegative terms. For z<1 the first term is positive; at z=1, F=x+y. Its unique zero P=(0,0,1) has full independent active gradients x,y,1-z and strictly positive multipliers 1,1,d+e (chart c=1-z gives linear part x+y+(d+e)c). Since each multiplier is nonzero and the gradients are independent, no proper subset can represent the gradient. The reduced Hessian condition is vacuous. All inactive constraints have value 1 and the active-gradient matrix has singular values 1. The coefficient expansion xy-xyz+d+(e-d)z+xz+yz-ez^2 gives the source's coefficient norm 4+2e, so the normalized minimum multiplier is (d+e)/(4+2e), strictly below 1. Thus kappa=(4+2e)/(d+e) under the stated source convention. Archimedeanness follows for each coordinate u from 1-u^2=(1-u)+u(1-u)^2+(1-u)u^2. Marshall's Archimedean BHC theorem applies at the only zero, yielding finite certificate degree for every positive parameter.

Restriction of a certificate to z=0 is legitimate term by term: the z term dies, 1-z becomes 1, other generators stay identical, and substitution preserves sums of squares without increasing degree. It gives xy+d in the square module. The exact A10 vector-Markov proof is correct: on [0,1/2]^2 every term is bounded by the nonnegative sum xy+d<=2. Inactive weights 1,1-x,1-y are >=1/2; their factors q have norm <=2 globally and <=2 sqrt(d) on the axes, <=sqrt(d) at the origin. Scalar Markov on length 1/2 has constant 4D^2 and extends to vector norms by Euclidean duality. Hence first derivatives of q at the origin are <=8D^2 sqrt(d) and mixed derivatives <=32D^4. Applying the square-product rule gives first-jet bounds 16D^4 sqrt(d) and mixed-jet bounds 192D^4 sqrt(d). For the x-weighted term p=||q||^2, if xp<=H, the maximum M of p either occurs at x>=1/(8D^2), or Markov bounds p(1/(8D^2))>=M/2. Thus M<=16D^2 H. Using H=2 globally and H=d on the horizontal axis gives ||q||<=6D and ||q(0)||<=4D sqrt(d); Markov in y and the product rule give |sigma_y(0)|<=192D^4 sqrt(d). The y-weighted term is symmetric. The mixed derivative of the identity is 1=sigma0_xy+sigma1_y+sigma2_x+sigma3_xy-sigma3_y+sigma4_xy-sigma4_x, and all seven upper bounds sum to 992D^4 sqrt(d). This is sufficient for the advertised 1000D^4 sqrt(d) lower-bound inequality. No assumption on the number of squares, no SDP approximation and no cancellation of positive-degree top square terms is used.

For e=epsilon, d=exp(-1/e^2), d<=e for small e, kappa is between 2/e and 5/e, while D>=1000^(-1/4)exp(1/(8e^2)); the logarithm of the ratio to any fixed kappa^a tends to infinity. The family has exactly fixed cubic degree, smooth coefficients across zero and real-analytic coefficients for e>0. For e=1/2 fixed and d->0 the kappa bound <=10 is valid. These are genuine counterexamples to the literal C3 with no extra semialgebraic parameter restriction. Neither C1 nor the separately repaired semialgebraic statement is thereby refuted.

Source and priority: [arXiv:2612.07255v1](https://arxiv.org/abs/2612.07255v1) confirms authors/date; [registry exact C3](https://isitsolved.com/posed) explicitly quantifies all one-parameter BHC families, kappa->infinity, existence of a family-dependent exponent, and contains no algebraic dependence restriction. The author's [source notes](../resources/source.md), blob 89e7c400fc77a3a5bced0a52f2095739c19dbc05, specify the normalized margins. I attempted primary PDF/HTML and multiple mirrors, plus screenshot; these failed. I did not independently see the primary page with the margin definition. Bounded exact-ID/conjecture searches on 8 Dec found no competing C3 result. The general corner obstruction mechanism is prior: Baldi–Slot, SIAGA 2024, DOI 10.1137/23M1555430, arXiv:2302.12558v3 gives exponent 1/8 for quadratic box generators; Blomenhofer et al. arXiv:2610.24638 and Goel Hexagon 2612.00320 establish sharp 1/4 in related box/simplex cases. They do not in the sources screened give the specific C3 separate-zero decoupling. Novelty favorable but bounded; the proof should credit the prior corner estimates, not claim their discovery. The separate A10 C2 paper also gives a sharper corner result; the next section provides a short independent square proof with a different divided-difference method.

Exact Lean replay: reconstructed BHC10.lean byte-for-byte, checked its Git blob hash 59b6b3441ec0235f95118370643b79afb32e0fd0, ran Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), and observed all ten named axiom reports with propext, Classical.choice, Quot.sound only. This is the ordered-field/jet algebraic part, not Marshall, Markov or the real exponential asymptotics. I independently checked these analytic steps above.

## 2. A stronger local square lemma with explicit sharp-scale constant

Let H be any real polynomial with a square-module certificate of total degree D for generators x,y,1-x,1-y, and suppose on K=[0,1/2]^2 that 0<=H(x,y)<=2(xy+d), 0<d<=1, and H_xy(0,0)>=1. Then

    1 <= 21000 D^2 sqrt(d),   D >= 21000^(-1/2)d^(-1/4).

In particular, this applies to xy+d and to the bivariate cubic below. This is an independent improvement of the coarse A10 C3 estimate, not a claim that the sharp exponent itself was unknown. The lemma requires no control of H away from K except existence of the given certificate.

Write sigma_i=||q_i||^2 as finite polynomial vectors. Every component has degree <=D since the degree of a nonzero SOS is twice the maximal square-factor degree (its top homogeneous part cannot cancel), and D>=1 by the mixed jet assumption. Put eta=sqrt(d), a=D^2 eta. We may assume a<=1 (otherwise the claimed inequality is immediate). Let h=1/(8D^2). For any polynomial vector P of degree <=D on I=[0,1/2], scalar Markov by duality gives ||P'||_I<=4D^2||P||_I. Moreover

    ||P||_I <= 2 ||P||_[h,1/2].                         (1)

Indeed if a norm maximum M is attained before h, the triangle inequality and derivative bound give ||P(h)||>=M-4D^2Mh=M/2; otherwise no loss. The argument includes constant vectors and the zero vector. This same estimate applies to a polynomial divided difference (P(t)-P(0))/t, of degree <=D-1, whose value at zero is P'(0).

For inactive weights i=0,3,4 (weight >=1/2 on K), the certificate bounds

    ||q(x,y)|| <= 2(sqrt(xy)+eta).

On each axis, the norm is <=2 eta. Markov once and twice gives ||q_x(0)||,||q_y(0)||<=8D^2 eta and ||q_xx(0)||,||q_yy(0)||<=32D^4 eta. For the diagonal p(t)=q(t,t), we have ||p(t)||<=2(t+eta), ||p(0)||<=2eta. Set r=(p-p(0))/t. For t>=h, ||r(t)||<=2+4eta/t<=2+32a. By (1), ||r||<=4+64a, whence

    ||p''(0)||=2||r'(0)|| <= 32D^2+512D^4 eta.

Using p''(0)=q_xx+2q_xy+q_yy gives ||q_xy(0)||<=16D^2+288D^4 eta<=304D^2. The square-product rule and Cauchy–Schwarz now give

    |sigma_xy(0)| <= 128 a^2+1216 a <= 1344a,
    |sigma_x(0)|, |sigma_y(0)| <=32D^2 eta^2 <=32a.

For active weight x, ||q_1(t,0)||<=2eta/sqrt(t) for t>0. On t>=h this is <=6D eta, since sqrt(8)<3. Equation (1) gives ||q_1(t,0)||<=12D eta everywhere, hence ||q_1(0)||<=12D eta and ||q_1,x(0)||<=48D^3 eta. On the diagonal p(t)=q_1(t,t),

    ||p(t)|| <=2(sqrt(t)+eta/sqrt(t)),  t>0.

The divided difference r=(p-p(0))/t therefore satisfies, for t>=h,

    ||r(t)|| <= 2/sqrt(t)+2eta/t^(3/2)+12D eta/t
             <= 6D+144D^3 eta.

Here h^(-3/2)=8 sqrt(8) D^3<24D^3. Applying (1) gives ||p'(0)||<=12D+288D^3 eta, hence ||q_1,y(0)||<=12D+336D^3 eta<=348D. Thus |sigma1_y(0)|<=2(12D eta)(348D)=8352a. Exchanging x and y gives |sigma2_x(0)|<=8352a. The mixed derivative of the five-term certificate has exactly the seven terms displayed in section 1. Their upper bounds sum to (3*1344+2*32+2*8352)a=20800a. Since H_xy>=1, the lemma follows. This proof uses only classical Markov, division by t of polynomial vectors and product differentiation. All estimates are uniform in the number of squares.

## 3. Degree-two counterexample on the cube, with exactly prescribed conditioning

For 0<d<=e<=1/2 define

    Q_{d,e}=xy+z(x+y)+d(1-z)+e z(1-z).

Every term is nonnegative on the cube, and d(1-z)>0 unless z=1; at z=1 the sum is xy+x+y, zero only at x=y=0. Thus the unique zero is P as above. The active chart (x,y,c=1-z) gives

    Q=x+y+(d+e)c+xy-xc-yc-e c^2.

The same three active gradients and multipliers 1,1,d+e prove BHC and finite membership by Marshall. The coefficient expansion is xy+xz+yz+d+(e-d)z-ez^2, so the norm is 3+2e and

    kappa(Q)=(3+2e)/(d+e).

Face restriction z=0 gives xy+d, so section 2 proves D(Q)>=21000^(-1/2)d^(-1/4). For d=exp(-1/e^2) and e->0 this yields exponent exp(1/(4e^2)), with kappa<=4/e and kappa>=3/(2e). This refutes C3 with a quadratic objective on a standard cube. Degree two is optimal among fixed cubes: every nonnegative affine f has a degree-one certificate by writing f=min_cube f+sum of nonnegative multiples of x_i or 1-x_i according to the signs of its coefficients.

Even the exact numerical value of kappa does not give a finite degree bound. Fix any K>=8; choose d>0 sufficiently small, and put e=(3-Kd)/(K-2). Then 0<d<=e<=1/2, and K(d+e)=3+2e, so kappa=K exactly while the degree diverges with d->0. For any prescribed positive growth function R(K) for K>=8, choose d(K)>0 small enough both to have d<=e and to satisfy 21000^(-1/2)d^(-1/4)>R(K). This yields a family with exact conditioning K and degree greater than R(K), without a smoothness claim for arbitrary R. The explicit exponential example above is smooth across zero. This also shows that fixing rather than merely bounding kappa cannot repair the conjecture.

## 4. Two-variable cubic counterexample (dimension-optimal for fixed standard cubes)

On the square define, for 0<d<=e<=1/2,

    G_{d,e}=xy[(1-x)+e(1-y)]+d(2-x-y).

The summands are nonnegative, and d(2-x-y) vanishes exactly at (1,1). There G=0. With a=1-x,b=1-y the chart is

    G=(1+d)a+(e+d)b-a^2-(1+e)ab-e b^2+a^2 b+e a b^2.

Thus BHC holds with full active multipliers 1+d,e+d, and inactive slacks 1. The coefficient expansion (1+e)xy-x^2 y-e xy^2+2d-dx-dy has norm 2+2e+4d, so kappa=(2+2e+4d)/(d+e) (the cap is inactive). Marshall again gives finite degree. On K, G<=2(xy+d), and G_xy(0,0)=1+e>=1. Section 2 yields the same sharp-scale lower bound. Taking d=exp(-1/e^2) gives an explicit smooth C3 refutation on a fixed square. Dimension two is the smallest fixed standard cube admitting a fixed-degree unbounded family: in one variable the classical Markov–Lukacs representation for interval-nonnegative polynomials gives degree <=deg(f)+1 in the module of t,1-t (for the even-degree case replace t(1-t) with t(1-t)^2+(1-t)t^2). This dimension minimality is only for fixed standard cubes with bounded degree; we do not claim a classification of arbitrary one-dimensional generators or bivariate quadratic families.

## 5. General cylinder transfer with a two-degree loss

This explains the structural reason for the counterexample. Let g be a fixed Archimedean module on nonempty S, let p in Q(g) be nonnegative and have at least one zero, with BHC at every zero, and let h be any strictly positive polynomial on S. On S x [0,1] with added generators z,1-z put

    L(h,p,e)=(1-z)^2 h+z^2 p+e z(1-z), e>0.

It is nonnegative and its zero set is exactly Z(p) x {1}: strict positivity of h excludes z<1, and at z=1 the value is p. At each zero the active chart c=1-z has expression c^2 h+(1-c)^2 p+e c-e c^2. The original multipliers are unchanged and the added c multiplier is e. The reduced Hessian on the new tangent is exactly the original reduced Hessian, because tangent directions have dc=0. Independent original active gradients remain independent after adding the orthogonal z-coordinate. Thus BHC holds, with unnormalized local derivatives at zeros independent of h. If h has fixed bounded coefficient norm and degree, and e<=1, the normalization norm of L is bounded above uniformly; it is bounded below by the fixed nonzero polynomial p=L(x,1), whose coefficient norm is <= that of L. The source margin, for the fixed admissible original choices extended by 1-z, is therefore bounded below by a positive constant times min(1,e); and every admissible active choice must include 1-z because the z derivative is -e and all original gradients have zero z component. Its margin is at most e/||L||_1. Hence kappa is of order 1/e with constants independent of h. If p has BHC with zero-dimensional tangent, the statement is especially immediate; the general statement uses only the tangent-block calculation. Inactive slacks and active-gradient singular values are unchanged up to adding the value 1; take the finitely many original BHC zeros (BHC isolates them, compactness makes the zero set finite).

Let D_h and D_p denote the exact finite certificate degrees on S. Then

    D_h <= D_L <= max(D_h+2,D_p+2,3).

Lower bound follows by z=0 substitution. For the upper, multiply the h certificate by (1-z)^2 and the p certificate by z^2, and use e z(1-z)=e[z(1-z)^2+(1-z)z^2]. Thus the degree of an arbitrary positive-family certificate is transferred to a BHC family up to an additive constant; the local conditioning can be independently prescribed in scale. This does not rely on a quantitative BHC theorem. For h=xy+d, p=x+y, the sharp 1/4 upper for the square pair follows e.g. from the fixed-Archimedean two-generator upper construction in A10's distinct C2 manuscript (not needed for our lower proof), or the known sharp cube results after the appropriate generator conversion. The cylinder family therefore has sharp order in d whenever the base family does. Its objective degree is four for this example. The exact general two-degree comparison itself needs no corner theorem.

## 6. New Lean scope

[Lean BHC109.lean](../sims/BHC109.lean), exact blob 8e032443fc6455465f4f29c043066b400ae0b19d, checked locally on Lean 4.36.0-rc2: all 20 named declarations pass, one axiom-free (division_jet), all others only propext, Classical.choice, Quot.sound. It proves the literal quadratic and cubic expansions, active charts, pointwise nonnegativity and zero uniqueness, local upper bound for the cubic, exact-conditioning arithmetic, general cylinder scalar identities and zero equivalence, the Markov-tail scalar step, divided-difference jet, and sharp-scale scalar aggregation. The analytic vector polynomial norm estimates, interpretation of coefficients as jets, Marshall, interval theorem and asymptotic real exponential argument are explicitly mathematical proof obligations discharged above, not claimed end-to-end Lean checked.

The new companion theorems are author-level work by A109, requiring independent reviews and priority assessment; they do not add another original C3 count. The frozen A10 proof has received this independent mathematical ACCEPT, and A11 has independently ACCEPTed the same frozen proof. The two mathematical reviews are complete; the remaining issue is source/priority adjudication, including my direct primary-definition access limitation. No count increment is claimed here.
