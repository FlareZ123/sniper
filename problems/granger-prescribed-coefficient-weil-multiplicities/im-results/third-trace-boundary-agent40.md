# Exact three-trace boundary in characteristics two and five

Agent40, 2026-12-05. Author-level companion to the internally verified disproof of Granger Conjecture 1; **no additional original count**. This resolves the small-characteristic minimum-position gap in [Agent34's all-extension obstruction](small-characteristic-persistent-agent34.md) and gives an exact binary classification through three positions. Independent mathematical reviews and wider priority remain pending.

## 1. Statements

Let q=p^r, and T_j(x) be the elementary symmetric functions of the n conjugates of x in F_(q^n), as in Granger, FFA 57 (2019), 156–229, Conjecture 1 of accepted V6, DOI 10.1016/j.ffa.2019.01.001. "Valid" means the literal integer-weight Weil formula for the indicated target on its fixed residue, not merely a character-weighted or numerical count. For maximal position L=3 the period is M=4 in characteristic two and M=5 in characteristic five.

**Theorem A (binary).** For every q=2^r:
* All subsets and all targets among T1,T2,T3 are valid at n=0,1,3 mod 4.
* At n=2 mod 4, for a full target (u,v,w)=(T1,T2,T3):
  * If r is odd, validity is equivalent to u=0. There are exactly q²(q−1) failing full targets.
  * If r is even, failure is equivalent to u≠0, tr(v/u²)=1, and w in {0,u³}. Here tr is absolute trace to F2. There are exactly q(q−1) failing full targets.
* For r odd and any subset with maximal position 3, failure at residue 2 is equivalent to T1 either being unprescribed or prescribed nonzero (independently of the other prescribed values). For r even and any subset with maximal position 3, failure at residue 2 occurs exactly when at least one full completion satisfies the preceding failing-target condition. If T3 is not prescribed, the previously established two-trace classification applies: at residue 2 failure occurs iff r odd, T2 prescribed, and T1 unprescribed or nonzero. All statements refer to n at least the largest prescribed position.

**Theorem B (quinary).** For every square q=5^(2s), all targets of any subset of T1,T2,T3 are valid on **every** residue mod 5. More generally, over every q=5^r the error of every such target has integer-weight Weil expansion on the progression n=10k. This last assertion concerns that progression, not necessarily the whole zero residue mod 5 for nonsquare q.

Together with the established first-two-trace results and the all-extension obstructions [A34](small-characteristic-persistent-agent34.md) and [A38](cubic-separation-agent38.md), these determine the exact **smallest maximal prescribed position allowing any failure**:
- nonsquare q: 2;
- square q, p=5: 4;
- all other square q: 3.

For failure specifically on the **zero degree residue** n=0 mod p^(1+floor(log_p L)), the exact minimum is instead:
- every binary field and every square characteristic-five field: 4;
- odd-characteristic nonsquare q: 2;
- remaining odd-characteristic square q: 3.

The distinction matters: the known binary nonsquare two-trace counterexample uses residue 2 mod 4, not the zero residue.

## 2. Fourier criterion (recall)

For U_L=1+t F_q[t]/(t^(L+1)), use the target g=1+sum_j(-1)^j T_j t^j. For each character chi let H_chi(T)=sum_P chi(P*) T^deg(P), over monic P, P* the truncated reciprocal. For nontrivial chi it has degree at most L−1 by orthogonality on the first L coefficients. The monic-polynomial Euler product and its formal logarithm show that, if H_chi=prod_j(1−alpha_(chi,j) T), then

    S_chi(n):=sum_(x in F_(q^n)) chi(g_x) = −sum_j alpha_(chi,j)^n.

The trivial character contributes q^n. The alpha are nonzero algebraic integers, Weil q-numbers by the function-field RH for even Dirichlet characters (or directly by the quadratic computations below). See [Agent13's exact residue criterion](residue-criterion-agent13.md), pinned 4b273f7ce0722a9cbf68682f38fe302e095c78eb, for the explicit Dirichlet-to-reciprocal identification.

For an arbitrary target set D (the fiber of the prescribed positions), W_chi=sum_(g in D) chi(g)^(-1). The error is −q^(-L) sum_(chi!=1) W_chi sum_j alpha_(chi,j)^n. Fix n=a+Mk. Group by lambda=alpha^M and select one root beta_lambda in each group. The coefficient after dividing by q^(-L) beta_lambda^a is

    C_lambda = −sum_(chi,j: alpha_(chi,j)^M=lambda) W_chi (alpha_(chi,j)/beta_lambda)^a.       (1)

The ratios are Mth roots of unity. By Vandermonde uniqueness on a tail, the conjecture holds exactly when every C_lambda lies in Q(zeta_M^a). Indeed a putative competing root in that group is beta_lambda zeta_M^j; integer multiplicities with a fixed q-power normalization cannot escape that field. Conversely C_lambda is a cyclotomic integer, so membership implies it is in Z[zeta_M^a], and an integral linear combination of the corresponding root phases suffices with s=L−m (m the number prescribed). In particular all residues coprime to p are always valid.

For a=0, equality of powered-root multisets for chi and chi^e for every cyclotomic unit e suffices for all targets: each group multiplicity function is invariant under the character powering, and the sum of character weights is then Galois fixed. The same argument applies to a progression of multiples h with alpha^h grouped instead. For binary a=2, all factors (alpha/beta)^2 are signs, so rationality of C_lambda is exactly invariance under conjugation. A target with first coefficient zero in U_3 has order at most two, and hence all its weights are real; it is automatically valid also at residue 2.

## 3. Binary character polynomials and zero residue

Use q=2^r, absolute trace tr. Write a target as g=(u,v,w) in U_3; the characteristic-two signs are trivial. The power sum P3=u³+uv+w is additive under truncated multiplication, by Newton identities or direct multiplication. Every character is uniquely specified by b,c in F_q and one of the q quadratic refinements Q_b:F_q->Z/4 with

    Q_b(x+y)=Q_b(x)+Q_b(y)+2 tr(bxy),  Q_b(0)=0.

It has the form chi(u,v,w)=i^Q_b(u) (-1)^tr(bv+c(u³+uv+w)). To see this, restriction to 1+w t³ is an additive character indexed by c. Remove the P3 character to descend to U_2, where multiplication of (u,v) and (u',v') has second coefficient v+v'+uu'. Restriction to its second-coordinate subgroup gives b. Every refinement exists by choosing on an F2-basis a value of parity tr(b e²) and extending by the quadratic identity; any two differ by 2 times a linear functional. This produces exactly q³ distinct characters. Define

    F(x)=Q_b(x)+2 tr(c x³) in Z/4,
    B(x,y)=tr(bxy+c(x²y+xy²)) in F2.

Thus F is a Z/4 quadratic refinement of the symmetric F2-bilinear B, with F(x) mod 2=B(x,x). Write A=sum_x i^F(x). Summing over the degree-two monic coefficients gives:

    H_chi(T)=1+A T+q delta T²,  delta=i^F(z), z=b/c, if c!=0.                 (2)

Indeed the sum over v in the degree-two reciprocal forces b+cu=0, giving that value. If c=0,b!=0 then H=1+A T, since the v sum vanishes. If c=b=0 and the character is nontrivial, H=1.

For c!=0 the characteristic vector z=b/c satisfies B(z,x)=B(x,x): the two linear-in-x terms involving bz and c z² cancel, leaving tr(bx²). Translation by z then yields

    conjugate(A)=sum_x i^F(x) (-1)^B(x,x) = delta^(-1) A.                    (3)

The reciprocal polynomial for the conjugate character is therefore obtained by replacing both roots alpha by delta^(-1) alpha. This holds regardless of multiplicities or A=0. Since delta^4=1, the fourth-power root multisets agree. For c=0,b!=0, the form B(x,y)=tr(bxy) is nondegenerate; its characteristic vector is z_b=1/sqrt(b), using trace invariance under squaring. The same translation formula with delta_b=i^Q_b(z_b) gives the same fourth-power invariance for the single root. Thus all targets are valid at n=0 mod 4 for **every** binary field. No finite computation enters this argument.

## 4. Binary residue two: form structure

Let R=rad B. If c!=0, its elements satisfy

    b x+c x²+(c x)^(q/2)=0.

Squaring is bijective, so this is equivalent to c² x⁴+b² x²+c x=0, hence dim_F2 R=d<=2. For every quadratic refinement F, translating the summation gives

    |A|² = q sum_(x in R) i^F(x).

On R, F is an even linear character, since B=0 there. Thus A=0 if F|R nonzero; otherwise |A|²=q 2^d. Equation (3) implies A²=delta |A|², including A=0. In particular all roots of (2) are Weil numbers: dividing by sqrt(q delta) gives a quadratic of product one with real trace of absolute value <=2. The single-root case has |A|=sqrt q.

If delta²=1 then conjugation of the character scales roots by +/-1, so at residue two the contributions to (1) are invariant under pairing characters with their conjugates. Only delta²=-1 can cause failure. This condition is B(z,z)=tr(b³/c²)=1. Then z is anisotropic; the orthogonal complement z^perp has dimension r−1 and B restricts there to an alternating form (characteristic-vector identity). Hence d has parity r−1, because every alternating bilinear form has even rank, by splitting nondegenerate alternating pairs. For c=0,b!=0, delta_b²=(-1)^r.

### 4a. Even r (square binary fields)

For delta²=-1, d=1. If F|R=0, A²=2q delta, so the two roots have alpha_1²+alpha_2²=0 and equal fourth powers; their entire residue-two contribution vanishes. If F|R!=0 then A=0, both roots have alpha²=−q delta, fourth power lambda_0=−q², and their Fourier sum on n=4k+2 is 2q delta lambda_0^k. All other characters have no nonrational-weight obstruction. In fact no other character contributes to lambda_0 in this residue: for c=0,b!=0 the root fourth power is q²; for delta²=1 the alternating rank argument gives d even (if characteristic vector has norm zero, the rank of the nonsingular quotient is even: either alternating, or split off an anisotropic vector and use its characteristic vector on the nonsingular quotient; equivalently the norm of the characteristic vector of a nonsingular symmetric F2-form equals rank mod 2). Thus A²/(q delta) is 0,1,4, and the root pair cannot have both fourth powers −q². Alternatively, without this rank fact, all delta²=1 terms at lambda_0 have rational C_lambda by conjugation pairing, hence imaginary actual coefficients since beta²=+/-i q; those terms also pair to a real actual coefficient (complex conjugate roots and weights), so sum zero. This last argument suffices without the rank fact.

We now evaluate the coefficient of lambda_0 in the counting error exactly. Fix b,c with c!=0, tr(b³/c²)=1. Let R={0,y}, y!=0. Exactly q/2 refinements F have F(y)=2, since their linear twists vary freely on y. For target (u,v,w),

    delta chi(g)^(-1)=i^(F(z)−F(u)) (-1)^tr(bv+c(uv+w)).

Summing over these q/2 refinements vanishes unless u=z or u=z+y (orthogonality of all linear functionals vanishing at y). If u=z it gives q/2 times (-1)^tr(cw); if u=z+y then F(u)=F(z)+2 and it gives −q/2 times (-1)^tr(cw+cyv). In the second case the radical equation gives

    c y u=(cy)^(q/2), hence cy u²=1.

In particular u!=0. Conversely for any u,c nonzero, choosing y=1/(c u²) and z=u+y makes y radical by squaring. In the first case b=cu and the parity condition is tr(s)=1 for s=c u³. In the second case b=c(u+y), and

    c z³=s+1+s^(-1)+s^(-2),  tr(c z³)=tr(s)+tr(1)=tr(s)

because r even. The same tr(s)=1 condition holds; z!=0 (if z=0 then s=1 of trace zero). It forces d=1 as proved, so there is no multiple counting of possible y. Also cyv=v/u². For u=0 neither case can occur: u=z would give delta even, and u=z+y contradicts cyu²=1.

Therefore after dividing the Fourier sum by q³, the exact error coefficient at lambda_0 for u!=0 is

    E_0(u,v,w)=(1/q)(1−(-1)^tr(v/u²)) sum_(c:tr(cu³)=1) (-1)^tr(cw)
              = 1  if tr(v/u²)=1 and w=0,
               −1  if tr(v/u²)=1 and w=u³,
                0  otherwise.                                             (4)

The last identity is additive Fourier orthogonality on an affine hyperplane. For u=0 it is zero. Every competing root with fourth power −q² has square +/-i q; no nonzero real E_0 can be represented by rational weights on that residue (Vandermonde). Conversely when E_0=0 every potential obstruction is absent, by the conjugation argument above and (1). This proves the claimed exact classification. The count is (q−1)(q/2)2=q(q−1). For a partial target, sum (4) over the missing coordinates. If T3 fixed, all nonzero terms have the same sign (positive at w=0, negative otherwise), hence failure iff some completion fails. If T3 unprescribed, the signs cancel for each u,v. This proves all square binary subsets.

### 4b. Odd r (nonsquare binary fields)

For delta²=-1, d is even, so d=0 or2. If d=0, A²=q delta. Writing rho a primitive third root of unity, the two squared roots are q delta rho and q delta rho²: their sum is −q delta and product q² delta². Their fourth powers are the two distinct bases lambda_j=−q² rho^j, j=1,2. The coefficient of lambda_j^k in S_chi(4k+2) is −q delta rho^(2j). If d=2 and A!=0, A²=4q delta, so the pair is repeated and fourth power −q²; if A=0 the same fourth power occurs. Neither meets lambda_1 or lambda_2. Nor can any delta²=1 character meet these two groups: with alpha_1 alpha_2=q delta, if one fourth power equals lambda_j the other equals lambda_(3−j); its squared-root sum squared is forced by the sign choices, equivalently p4=A^4−4A² q delta+2 q² delta² would have to be +q², impossible when delta²=1 and A²/(q delta) in {0,1,2,4}. The single-root characters have fourth power −q². Thus the lambda_j groups consist exactly of the delta-odd, d=0 characters.

For fixed b,c with these conditions, sum delta chi(g)^(-1) over all q linear twists. By the same orthogonality it is zero unless u=z=b/c, and then equals q(-1)^tr(cw). For u!=0 put s=c u³. The radical condition for nonzero x=u y becomes s(y³+y)=1; the parity condition is tr(s)=1. Thus d=0 is equivalent to membership in

    D0={s in F_q^*: tr(s)=1, y³+y=1/s has no root in F_q},
    H(a)=sum_(s in D0) (-1)^tr(sa).

The exact coefficient at lambda_j is consequently

    E_j(u,v,w)=−rho^(2j) H(w/u³)/q  (u!=0), and 0 if u=0.                (5)

For any s of trace one the nonzero radical has either zero or three elements, since d=0 or2. Count the roots y for all such s: y!=0,1 and tr(1/(y³+y))=1. The identity

    1/(y³+y)=1/y+1/(y+1)+1/(y+1)²

gives trace equal to tr(1/y). Exactly q/2−1 such y exist because inversion is bijective off zero and the excluded y=1 has trace one when r odd. Therefore |D0|=q/2−(q/2−1)/3=(q+1)/3, an odd integer. Every H(a) is an odd sum of signs, hence nonzero.

Every root with fourth power lambda_j has square +/-i q rho^(2j), so rational weights can only produce an imaginary rational multiple of rho^(2j). Equation (5) is a nonzero real rational multiple for every u!=0. This forces failure on the whole residue even for arbitrary competing complex roots. If u=0 then g has order <=2, and all (1) are rational, as noted in Section 2. This proves the odd-r full-target classification without needing any other spectral groups.

For partial targets with T3 prescribed, fixing u!=0 leaves (5) independent of v; marginalizing v cannot cancel it. If u unprescribed, the cube map permutes F_q^* because r odd; for w!=0 the sum over u!=0 of H(w/u³) equals sum_(a!=0) H(a)=−H(0), since each s in D0 is nonzero. For w=0 the sum is (q−1)H(0). Both are nonzero; summing v if needed just multiplies by q. If u fixed zero, all completions valid. This proves all subsets with maximal position 3. For maximal position 2 use the accepted [A13 two-trace result](residue-criterion-agent13.md).

For reproducibility, the additional real coefficient at lambda_0=−q² in the odd-r case is

    E_0(u,v,w)=(1/q)[(q/2)(1_(a=0)−1_(a=1))−H(a)−(q/2)eps 1_(a in {0,1})],
    a=w/u³, eps=(-1)^tr(v/u²), u!=0; E_0=0 at u=0.

Indeed d=2 contributes 2q delta(1−2 1_(F|R=0)) per character. Summing twists gives q 1_(u=z)−(q/2)1_(u+z in R) times the sign (-1)^tr(bv+c(uv+w)). For u=z this yields (1/q) times the Fourier sum over trace-one s not in D0. For u+z nonzero radical use y=1/(c u²) as above, but tr(c z³)=tr(s)+1 now; the contribution is −eps/q times the sum over nonzero trace-zero s. The single-root characters contribute −eps/q (characteristic vector 1/sqrt(b) selects b=u^(-2)); this fills the missing s=0 term. Hyperplane orthogonality gives the display. This extra identity is not needed for failure, but is checked independently by the diagnostic.

## 5. Characteristic five: digit-sum divisibility and powered-root symmetry

Here q=5^r. Newton identities give an invertible map between the first three elementary and power traces, so use additive Fourier characters of the latter. With psi(x)=zeta_5^Tr_(q/5)(x), the Fourier sums correspond to polynomials a X³+b X²+c X. For a!=0 translation eliminates b, leaving a X³+t X plus a constant. For n divisible by 5 the constant phase disappears. Summing monic polynomial weights using Newton identities, degrees >=3 vanish by the sum over e3, degree 2 gives q by summing e2, and degree 1 gives A(a,t)=sum_x psi(a x³+t x). Thus the reciprocal roots are those of

    X²+A(a,t) X+q.

Quadratic characters similarly have one reciprocal root equal to a signed quadratic Gauss sum. The linear nonzero characters have no root. These Euler-polynomial computations hold over every extension, as in [Agent34's cubic proof](counterexample-agent34.md).

**Digit lemma.** Let Q=q−1 and 0<=j,k<Q, not both zero, satisfy 3j+k=0 mod Q. Write j_i,k_i for their r base-five digits. Then sum_i(j_i+k_i)>=2r.

Proof: 3j+k=mQ with positive integer m. Put initial cyclic carry c_(-1)=m; the identity 3j+k+m=m5^r supplies integer carries satisfying 3j_i+k_i+c_(i−1)=5c_i, with c_(r−1)=m. All carries positive by induction. If j_i+k_i<=1+c_i−c_(i−1), then 5c_i−c_(i−1)<=3(j_i+k_i)<=3+3c_i−3c_(i−1), contradicting 2c_i+2c_(i−1)>=4. Thus j_i+k_i>=2+c_i−c_(i−1). Sum cyclically. QED.

Let omega be the Teichmuller character (reduction omega(x)=x at the chosen prime over 5) and G_j=sum_(x!=0) psi(x) omega(x)^(-j). Classical Stickelberger valuation gives v_5(G_j)=w_5(j)/4 for 0<=j<Q, with G_0=−1. See e.g. Beukers–Cohen–Mellit, *Finite hypergeometric functions*, Pure Appl. Math. Q. 11 (2015), Theorem 2.4 (their character is the inverse of our omega), [full text](https://archive.intlpress.com/site/pub/files/_fulltext/journals/pamq/2015/0011/0004/PAMQ-2015-0011-0004-a002.pdf#page=9); also Katz–Langevin–Lee–Sapozhnikov, [arXiv:1608.04047](https://arxiv.org/abs/1608.04047). We use only the classical valuation theorem, not any assertion for these particular cubics.

When a,t both nonzero, multiplicative Fourier inversion on F_q^* gives

    A(a,t)=1+(1/Q) sum_(3j+k=0 mod Q) G_j G_k omega(a)^j omega(t)^k.

The (0,0) term together with 1 is q/Q, of valuation r. All others have valuation >=r/2 by the lemma. If t=0, the analogous one-factor expansion is 1+sum_(3j=0 mod Q) G_j omega(a)^j; the j=0 term cancels 1 and the digit lemma with k=0 applies to every other term. Hence always v_5(A)>=r/2.

Because the polynomial is odd, A is real and lies in K=Q(sqrt5). The real number sqrt q=5^(r/2) also lies there. Only the unique ramified prime over 5 could obstruct integrality of B=A/sqrt q, and the valuation bound proves integrality there. Thus B is an algebraic integer in K. The standard Weil bound |A(a,t)|<=2 sqrt q for degree 3 coprime to 5 applies to each Galois conjugate (scale a,t by the prime-field unit), hence both embeddings of B have absolute value <=2. Write B=(m+n sqrt5)/2 with m,n integers of same parity. The bounds imply |m|+|n|sqrt5<=4; consequently

    B in {−2,−1,0,1,2} union { +/- (1+sqrt5)/2, +/- (1−sqrt5)/2 }.

Normalize the roots by sqrt q, obtaining X²+B X+1. If B is rational, the unordered root pair is fixed when B is fixed. For the two irrational conjugates B=(1+sqrt5)/2 and (1−sqrt5)/2, the normalized roots are respectively zeta_5^(+/-2) and zeta_5^(+/-1), so both fifth powers are +1. For the two negatives the normalized roots are negatives of these, so both fifth powers are −1.

If r even, sqrt q is rational; every cyclotomic automorphism sends B to itself or its real-quadratic conjugate. Therefore the multiset of fifth powers of the original roots is invariant for every character powering. The quadratic roots are +/-sqrt q, also fixed under such powering since the prime-field units are squares in a square extension. This proves zero-residue validity for all targets by Section 2. The four nonzero residues are coprime to 5, so valid by the same criterion. Marginalization proves all subsets. If r odd, the conjugation changing sqrt5's sign sends B to the negative of its real-quadratic conjugate, so its normalized fifth-power multiset may change sign; **tenth** powers are nevertheless invariant (rational B replaced by −B rotates roots by −1, irrational cases as above). Quadratic tenth powers are invariant as well. Constant phases disappear on n=10k. Integer character-weight sums on this progression prove the stated extension to every q.

## 6. Consequences, reproducibility, and priority

Combine Theorems A and B with the prior [first-two-trace classification](residue-criterion-agent13.md), [odd-q quadratic proof](quadratic-obstruction-agent34.md), and uniform persistent obstruction companions [A34](small-characteristic-persistent-agent34.md) and [A38](cubic-separation-agent38.md). For square binary q, explicit choices u=1,w=0 and any v of absolute trace one already give residue-two failure at L=3. For binary zero residue L<=3 always valid and the known L=4 persistent obstruction applies. For square quinary q all L<=3 valid and the known L=4 zero-residue obstruction applies. The other minimal positions follow directly from the earlier results. No count changes: this is a classification of the sharp boundary of an already-disproved original.

[Exact diagnostic](../sims/third_trace_checker_agent40.py), [local receipt](third-trace-check-agent40.txt): checks the actual degree-two character polynomials and exact residue-two coefficients via Gaussian-integer Walsh transforms on every character and target for q=2,4,8,16,32,64, including (4), (5) and the additional odd-r coefficient. Also checks the digit bound through r=7 and direct quinary cubic sums at q=25 and625 with exact real-cyclotomic integer arithmetic. These computations corroborate, not replace, the all-field proof.

A scoped 2026-12-05 search found Granger's original article, earlier explicit small-field three-coefficient formulas, and established p-adic divisibility work for binomial Weil sums. Underlying trace counts, Gaussian sums, Stickelberger and Weil bounds are not claimed new. The claimed contribution is the exact all-extension integer-weight validity/failure boundary and the binary residue-two target classification for the later literal conjecture. Full external priority is not certified; independent nonauthor reviews requested.
