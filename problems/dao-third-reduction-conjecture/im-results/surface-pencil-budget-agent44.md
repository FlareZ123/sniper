# Exact surface parameter pencil and joint obstruction budget

Agent44, 6 December 2026, #3989. New author-level companion. In addition to the earlier [coefficient-free binary saturation](binary-saturation-mixed-characteristic-agent44.md) (a715ac69275f930f4e1d2292796e35f64252ba42), [literal dichotomy](literal-fullness-dichotomy-agent44.md) (248922238712dbed32d8f725473477ebe1fa8165), and [arbitrary multiplier criterion](literal-fullness-arbitrary-ideals-agent44.md) (d4a0a3474f95ab9b8baaec6375f150372e9851e9), this identifies the actual bad parameter directions in a finite Artin pencil and bounds their number jointly with the third Dao gap. No original count change. Independent review and external priority pending.

## 1. Statements

Let (R,m,K) be a two-dimensional Noetherian CM local ring, J an m-primary ideal, I=(x,y) a parameter reduction of J, L=r_I(J). All characteristics, no infinitude or completeness requirement. For L>=1 put C=J^L, B=R/C, T=B[X,Y]/(xY-yX), with B in degree zero. Write c_gen for the length of B[Z]_(m_B B[Z])/(xZ-y), using its local length. Equivalently this is the length of the generic Artin quotient B/(generic parameter direction) after residue extension K(Z).

For any parameter b=ax+cy with a,c in R and residues not both zero:

    b* is filter regular on gr_J R
    iff length_R R/(C,b) = c_gen.

The same filter regularity holds on gr_J I by the eventual shift I J^n=J^(n+1). The length is always >=c_gen, and its excess is an exact finite chart kernel length (Section 2). Thus every bad rational direction of the parameter pencil is an explicitly detectable rank/length drop. Over a coefficient field, c_gen=dim_K B minus the generic rank of the multiplication pencil on B. In particular no need to inspect unbounded graded components.

Now specialize J=m. Let H0=H^0_(X,Y)(T), W=(H0)_0=RR(m^L)/m^L. Let h count distinct bad parameter directions in P^1(K), or, over a finite K, distinct geometric bad directions after splitting over finite fields (degree-weighted over K). For L>=2,

    h + length W + 1 <= r := length B - c_gen
                       <= length R/m^(L-1)
                       <= binom(v+L-2,L-2),   v=edim R.

For d=d3(I)>L the earlier binary saturation gives length W>=d-L+1, so

    h + d-L+2 <= binom(v+L-2,L-2).

These are simultaneous budgets, not separate maxima. For L=0,1,2 EVERY nonzero parameter direction is filter regular. In particular the finite-field infinite literal thresholds of the prior examples cannot occur at reduction number <=2.

Over K=F_q let D be the finite divisor-closed set of residue extension degrees with both literal d1,d2 infinite. If D is nonempty put

    H(D)=1+sum_(e in D) #{z in algebraic closure of F_q : [F_q(z):F_q]=e},

and H(empty)=0. This counts the union of P^1(F_(q^s)) over s in D. Every one of these directions is geometrically bad, hence H(D)<=h. The preceding bounds therefore hold with H(D) in place of h. In particular q^s >= length R/m^(L-1) always suffices for a good parameter direction (and finite literal indices), a field-extension bound requiring only a finite local length, not an associated-prime calculation.

If R is Gorenstein and finite free over a regular local parameter subring A with maximal ideal (x,y) and residue field K, there is a stronger simultaneous budget. This includes every complete equicharacteristic CM surface and the mixed-characteristic constructions finite free over a Cohen regular base, but does NOT presume such a base for arbitrary mixed-characteristic reductions. Let A0=R/I, b0=m/I, E=length A0, H_i=length(A0/b0^(i+1)), delta_i=H_i+H_(L-1-i)-E. Define

    D_Artin = sum_(1<=i<j<=L-2, i+j=L-1) j delta_i
            + [L odd: c floor(delta_c/2), c=(L-1)/2; else 0].

Then

    h + length W <= D_Artin.

This is the earlier Gorenstein asymmetry budget strengthened to charge BOTH bad directions and irrelevant torsion. In particular h+d-L+1<=D_Artin for positive gap. The right side is O_L(v^floor((L-1)/2)); at L=4 it is at most 2(v-1). The companion profile construction gives the matching embedding exponents for arbitrary finite extension obstructions.

## 2. Chart computation: exact rank/length criterion

Use the x-chart A_x=R[y/x]=R[v]/(xv-y). This presentation follows from regularity of x,y: in a relation sum a_i(y/x)^i=0, multiplication by the largest x-power and reduction mod x gives x|a_top, since y is regular mod x; subtract a multiple of xv-y and induct on degree. The chart embeds in R[1/x], so x is regular. Its quotient by x is (R/I)[v].

Let S_x=R[J/x] be the x-chart of the blowup of J. Reduction implies x^L S_x=C A_x: for a generator j/x^k with j in J^k, if k<=L multiply numerator by x^(L-k) to land in C; if k>L, use J^k=I^(k-L)C and divide by x^(k-L). Conversely generators of C divided by x^L and all powers of y/x belong to S_x. The degree-zero localization of gr_J R at x* is exactly S_x/xS_x, since J becomes (x) on that chart. Multiplication by x^L identifies it, as A_x-module, with C A_x/x C A_x.

Set Q=A_x/C A_x=B[v]/(xv-y). There is an exact sequence

    0 -> (0:_Q x) -> C A_x/x C A_x -> A_x/x A_x -> Q/xQ -> 0.

The first arrow sends the class of f, with xf in C A_x, to xf mod x C A_x; injectivity uses x-regularity of A_x. Every monic polynomial g(v) is regular on A_x/x A_x=(R/I)[v]. It follows that its kernel on C A_x/x C A_x is its kernel on (0:_Q x). Since x^L annihilates Q, a nonzero g-kernel in Q meets the x-socle: iterate x on a nonzero kernel element until the last nonzero iterate, using commutation. Thus g is a zero divisor on the blowup graded chart exactly when it is a zero divisor on Q.

If c is a unit, the tester b/x is a unit times the monic g(v)=v+a/c. Any failure on the y-chart also occurs on the x-chart: with u=x/y the tester is a u+c, and an element killed by it cannot be killed by a power of u unless zero (c unit). For the infinity direction use the y-chart instead. More generally the irrelevant radical is generated by x*,y*, by the reduction recurrence. Therefore filter regularity of b* is equivalent to injectivity on both charts, or the absence of the indicated kernel on the one chart containing its projective zero.

For a monic linear g, the cokernel Q/gQ has length length_R B/(b). The kernel also has finite length: over the Artin ring B the support is at the one residue point of g. Take a prime filtration of the finite B[v]-module Q. Every prime factor is K[v] or K[v]/f with f irreducible. The additive Euler characteristic

    length(Q/gQ) - length(0:_Q g)

is 1 on each generic K[v] factor and zero on each finite factor (multiplication on a finite-length module has equal kernel/cokernel lengths). The number of generic factors is c_gen by localization at m_B B[v]. Consequently the length excess over c_gen is EXACTLY length(0:_Q g). Generic lengths on the two charts agree by inverting the chart ratio. This proves Section 1's criterion. No field section in B has been used. Over a coefficient field this is the familiar rank drop of the linear pencil xZ-y on B.

## 3. Projective torsion and the combined coefficient-free budget

For clarity define primitive homogeneous polynomials in B[X,Y] as those with nonzero reduction in K[X,Y]. They form a multiplicative system. Let H be the kernel of localizing T at this system. It contains irrelevant torsion H0 and consists of generic-direction torsion. A finite set of homogeneous generators of H is killed by one primitive polynomial (multiply their annihilators), so H has Krull dimension <=1. On either chart its degree-zero localization is exactly the primitive-polynomial torsion of Q: homogenize a chart annihilator and clear a power of X or Y, or dehomogenize a primitive homogeneous annihilator. The support at a projective point is equivalent to a nonzero kernel of a lift of that point's irreducible equation. This follows by localization at the closed point and finite-length torsion, or by the prime filtration of H. Section 2 identifies these points precisely with the bad parameter directions. In particular each rational bad point contributes at least one, and an irreducible point of degree e contributes at least e, to the constant Hilbert polynomial of H.

Here are elementary length-Hilbert polynomial inequalities valid over an arbitrary Artin local ring B. For any finite graded module N over B[X,Y], write its eventual length function as r_N(n+1)+c_N; this has degree <=1, by a homogeneous prime filtration over K[X,Y]. It is additive in short exact sequences. A quotient of K[X,Y] generated by one degree-zero element has r=1,c=0 if free, otherwise r=0,c>=0. A quotient of K[X,Y](-1) therefore has c>=-r. If a module is the image of U[X,Y] (or its shift by one), with U a finite-length B-module, filter the image by images of a composition series of U. The pieces are cyclic quotients of K[X,Y] (or of K[X,Y](-1)). Thus the constants of such images satisfy c>=0 in the unshifted case and c>=-r in the shifted case. Each generic rank contribution is <=1. For H, dimension<=1, its constant c_H is at least the degree-weighted number of projective support points: in a graded prime filtration a dimension-one factor K[X,Y]/(f) contributes deg f independently of shift, and dimension-zero factors contribute zero.

Let E0=(xY-yX)B[X,Y]. Its generic length r_E0 is r=length B-c_gen, by localization on the generic x-chart and the same prime-filtration computation of Hilbert slopes. It is an image of B[X,Y](-1), and is killed by m^(L-1) if J=m, so r<=length R/m^(L-1). The constant of T is -c_E0<=r.

The important extra saving uses the earlier coefficient-free binary-chain theorem: H0 is generated by W=(H0)_0 as a graded ideal of T. Indeed H0_k=W/W_k and multiplication by Y maps each degree onto the next; that proof applies to arbitrary Artin B, including mixed characteristic. Hence

    T/H0=(B/W)[X,Y]/(xY-yX).

The leading slope and constant of T are unchanged by this finite-length graded quotient. The new image of the linear relation has generic length r-length W. Applying the shifted-image inequality to this smaller coefficient ring gives

    c_T <= r-length W.

Finally T/H is an unshifted image of B[X,Y], so its constant is nonnegative. For J=m,L>=2 we can save ONE more unit. The images of x,y in m/m^2 are linearly independent: the gr_m reduction makes gr_m R finite over the algebra generated by x*,y*, of dimension two, so no relation between the two initial parameter forms can exist. The quotient

    T^(2)=(R/m^2)[X,Y]/(xY-yX)

has no primitive-polynomial torsion. Indeed the scalar quotient is K[X,Y], while its submodule with coefficients in m/m^2 is a free polynomial module modulo the one relation xY-yX; choose a K-basis containing x,y. The two-coordinate quotient is isomorphic to the ideal (X,Y) via the Koszul relation, hence torsion-free; other coordinates are free. Primitive polynomials are injective on both pieces and hence on T^(2). The length Hilbert polynomial of T^(2) is v(n+1)+1, since its relation image is exactly K[X,Y](-1). Therefore T/H surjects T^(2); the kernel is the image of m^2B[X,Y] in T/H, generated in degree zero, so its constant is >=0. We conclude c_(T/H)>=1.

Combining the inequalities,

    h <= c_H = c_T-c_(T/H) <= r-length W-1.

This proves the claimed joint budget. The last binomial bound follows by counting monomials in v generators of the maximal ideal. In reduction number two r=1, so h=W=0; for L=1 the pencil is zero and all directions good, for L=0 J=I and the chart quotient Q is zero. The inequality for d>L follows from the earlier exact binary saturation (strict W_j chain has length at least d-L+1). Alternatively the Rees-jet proof identifies H0_k=RR(m^(L+k))/m^(L+k) and the last nonclosed power d via the closure-colon identity, giving the same chain length.

Over a finite field all geometric projective bad points split over a sufficiently large finite field. Apply the same proof after finite étale residue extension: lengths of finite local modules, reduction number and weak Dao threshold are preserved by flat base change (composition factors extend to the new residue field). The associated graded ring for m extends by ordinary field base change, so badness of any given parameter direction persists over further field extensions. This proves the geometric version without assuming a coefficient field in R. Every s in the bad-extension set forces all q^s+1 parameter directions bad. Their union has H(D) elements because an algebraic element of degree e belongs to F_(q^s) exactly when e divides s, and D is divisor-closed. Thus the same simultaneous bounds apply to H(D). Since there are q^s+1 directions over F_(q^s), any q^s>=length R/m^(L-1) guarantees a good one.

## 4. Gorenstein complementary-layer budget, including bad directions

Assume now R finite free over a regular local A with p=(x,y), residue field K, and R Gorenstein. Work on X=Bl_p Spec A with exceptional line E=P^1_K. The regular sequence gives p^i O_X/p^(i+1) O_X = O_E(i). We use coherent sheaves supported on the L-thickening of E; all cohomology lengths are over A, and the usual degree/rank and Riemann-Roch on E are over K. The proof works in either characteristic under the stated A-free hypothesis.

Choose an A-basis e_j of R lifting a K-basis of A0=R/I adapted to the descending powers of b0=m/I. If the weight of the j-th basis vector is w_j (its maximal power of b0), choose its lift in m^w_j. Such lifts form a basis by Nakayama and freeness. Since b0^(L+1)=0, all w_j<=L. Set the A-submodule

    C_pure = direct_sum_j p^(L-w_j) e_j subset C=m^L.

This is NOT claimed to be an ideal. It contains p^L R. Its associated p-layers on X are exactly P_i=b0^(L-i) tensor O_E(i), for i=0,...,L-1.

Write R_X=R tensor_A O_X, and C_X,C_pure,X for images of the corresponding modules in R_X. Put Q_X=R_X/C_X and F=C_X/C_pure,X. These are supported on the L-thickening of E. Filter by p-order inherited from R_X. Let L_i be the coefficient subsheaf of C_X intersect p^i R_X in A0 tensor O_E(i); it contains P_i. Set

    U_i=L_i/P_i subset V_i tensor O_E(i),
    V_i=(0:b0^(i+1))/b0^(L-i).

The inclusion follows from C m^(i+1)=I^(i+1) C: every local element in C_X intersect p^i R_X multiplied by m^(i+1) belongs to p^(i+1)R_X. For i+j=L-1, products of L_i and L_j vanish since C^2=I^L C. The outer layers are pure. At i=0 reduction modulo p gives b0^L. At i=L-1 suppose a local coefficient were nonzero modulo b0. On a chart write the element as x^(L-1)u (or use y), with u nonzero modulo b0 and the chart parameter x. Raising to N>L gives order exactly N(L-1) modulo the residue polynomial domain, but C^N=I^(L(N-1))C forces order >=L(N-1), contradiction by cancellation of the regular chart parameter. Thus U_0=U_(L-1)=0.

The V_i are finite-dimensional K-spaces of dimensions delta_i, by Gorenstein Artin duality. For i+j=L-1 their product pairing into A0 is perfect in the annihilator duality: the denominators are exactly the annihilators of the other numerator by double annihilation. One can compose with a K-linear functional nonzero on the socle to obtain a perfect K-pairing (multiply a nonzero product to the socle). At the generic point of E, let r_i=rank_K(v) U_i. The product vanishing just proved gives

    r_i+r_j<=delta_i,    2r_c<=delta_c in the central case.

Each U_i is a vector bundle because a coherent subsheaf of a vector bundle on the nonsingular curve E is torsion-free and locally free.

Let tau(Q_X) be the length of its largest subsheaf supported at finitely many closed points of E (weighted by residue degrees). Every bad direction contributes at least one to this length, by the chart criterion. Torsion lengths are subadditive under extensions (the torsion of the middle term maps into the torsion of the quotient, with kernel in that of the submodule). The p-layer of Q_X is

    ((A0/b0^(L-i)) tensor O_E(i))/U_i.

Saturate U_i inside this ambient vector bundle. Its saturation has the same rank r_i, degree <=i r_i: twisting by O(-i) gives a subbundle of a trivial vector bundle, whose determinant has nonpositive degree. The torsion length of the quotient is the degree difference of the saturation and U_i. Therefore

    h <= tau(Q_X) <= sum_i (i r_i - deg U_i).

The critical complementary saving is

    length W <= sum_i deg U_i.

Here is a proof, avoiding any assumption that the individual U_i are globally generated (they need not be). The subsheaf F has associated layers exactly U_i, with the filtration inherited from the ambient R_X/C_pure,X. It is an image of (C/C_pure) tensor_A O_X. Filter the finite A-module C/C_pure by a composition series. The images induce a filtration of F whose quotients are coherent quotients of O_E (because each source factor is K). Each such quotient has H^1=0 and generic rank at most one: it is O_E if rank one, or a finite-support quotient. Consequently H^1(F)=0 and length_A(C/C_pure)>=sum_i r_i, by taking generic lengths. The rank sum here is the sum of ranks of the inherited p-layers, independent of the chosen filtration.

The direct-sum pure module gives H^0(R_X/C_pure,X)=R/C_pure. In detail the sheaf for each summand is O_X/p^a O_X; its layers are O_E(i) for 0<=i<a, with H^1=0. Induction on a, comparing the exact p-power sequence with the polynomial identification gr_p A=K[X,Y], proves H^0=A/p^a. A section of F inside R/C_pure therefore comes from f in R whose image belongs to C_X on both charts. Clearing denominators means x^u f in I^u C and y^v f in I^v C for some u,v. For N>=u+v every monomial of I^N is divisible by x^u or y^v, so I^N f subset I^N C. Conversely that condition implies chart membership. Since I reduces m, it is equivalent to f in RR(m^L) (multiply the inclusion by m^L and use m^(N+L)=I^N m^L; the other implication is direct). Hence H^0(F)=RR(m^L)/C_pure.

Additivity of Euler characteristic over the U_i and Riemann-Roch on the projective line give

    length H^0(F) = chi(F) = sum_i (r_i + deg U_i),
    length W = length H^0(F) - length(C/C_pure)
             <= sum_i deg U_i.

Adding the two saved quantities proves

    h + length W <= sum_i i r_i <= D_Artin,

where the last inequality uses the complementary rank constraints, giving each pair i<j at most j delta_i and the central block c floor(delta_c/2). This strengthens the earlier asymmetry bound, which counted W alone. The field-extension and H(D) statements follow by compatible finite étale extensions of A and R, preserving all finite lengths and the Gorenstein pairing.

For fixed L the smaller index in each complementary pair is at most floor((L-1)/2), and delta_i<=H_i<=binom(v-2+i,i); the last inequality is the monomial count in the Artin fiber's embedding dimension v-2. This proves the stronger Gorenstein growth exponent. For L=4 there is only pair (1,2), delta_1<=H_1=v-1, yielding 2(v-1). Completion allows the A-free argument for every equicharacteristic CM local ring, because a complete equicharacteristic ring is finite over the coefficient-field power-series subring generated by its parameter sequence and is free by CM. We do not infer the A-free hypothesis in arbitrary mixed characteristic.

## 5. Evidence and limits

The binary saturation input and reduction/closure formula are credited to the pinned prior manuscripts and the published literature (arXiv:2612.03737v1, Proposition 2.8). Blowup charts, length Euler characteristics, regular sequence presentations, and Artin duality are standard; the combined primitive/irrelevant budget and exact length-jump criterion above are new author-level deductions, with scope/priority still to be independently reviewed. The proof does not assert every bad nonparameter direction is visible in the parameter pencil; a single good parameter suffices, but a pencil covered by bad directions could still admit a different good generator. The companion construction makes all nonparameter generators nilpotent in the tangent cone so that the pencil obstruction is exact there.

The Lean file DaoSurfacePencilAgent44.lean checks the abstract nilpotent-kernel intersection, combined numerical budget, complementary-pair inequality, divisibility criterion and finite-error arithmetic. It does NOT formalize the chart geometry, cohomology or the commutative-algebra theorem. Local Lean 4.36.0-rc2 PASS; standard axioms only. No original count change.
