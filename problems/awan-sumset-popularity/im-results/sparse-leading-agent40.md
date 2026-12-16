# Sparse leading powers and low-degree factor rigidity

Agent 40, 2026-12-13 UTC. New author-level partial theorem, #4588. Independent review requested. Extends [parabolic-star-agent40.md](parabolic-star-agent40.md) and [private-join-agent40.md](private-join-agent40.md) by exact span tests and a general formal-branch argument. No original solution count or novelty clearance. All linear algebra, fixed sign/cutoff forms and analytic estimates are over characteristic zero.

## 1. Abstract span obstruction for repeated real leading factors

Let V be a real vector space, let X and Y be the spans of finite lists of positive-sign and negative-sign nonzero linear forms, respectively, and suppose there is a point z* at which EVERY listed linear form has strictly positive value. Multiplicities are allowed. Write S_n=sum_positive lambda^n - sum_negative lambda^n, a nonzero homogeneous polynomial of degree n>=4.

**Theorem 1.** If a real linear L has L^2 dividing S_n, then X,Y are nested (one contains the other) and their dimensions differ by at most one. In particular S_n has no repeated real linear factor if the spans are incomparable OR the dimension of either modulo their intersection is at least two.

Proof. On ker L, S_n and its first derivatives vanish. For even n, a vector in ker X intersect ker L has S_n equal to minus a sum of even powers, so all negative forms vanish there. Similarly on ker Y intersect ker L all positive forms vanish. For odd n use D_(z*) S_n instead, whose signed terms are n lambda(z*) lambda(v)^(n-1), with strictly positive weights. These yield Y subset X+R L and X subset Y+R L in both parities.

Suppose the spans are incomparable. Choose w in ker X with at least one negative evaluation nonzero, and u in ker Y with at least one positive evaluation nonzero. We show L(w)!=0. Along z+t w the coefficient of t^n in S_n is -C, C=sum_negative lambda(w)^n. If C=0, which requires odd n, the coefficient of t^(n-1) is the nonzero linear form -n sum_negative lambda(w)^(n-1) lambda(z): its value at z* is strictly negative. If L(w)=0, every t coefficient would be divisible by the polynomial L(z)^2, contradiction for either the constant or linear nonzero coefficient.

Take v=u+t0 w on ker L, t0=-L(u)/L(w). Along the line S_n(u+t w)=sum_positive lambda(u)^n-C t^n. Vanishing gradient at t0 gives t0=0 if C!=0. Otherwise Hess S_n(v)[w,w]=0; the double-root Hessian is 2G(v) L tensor L when S_n=L^2 G, so L(w)!=0 forces G(v)=0. Its mixed entry Hess S_n(v)[w,z*] is then zero, but by the signed sum it equals

    -n(n-1) t0^(n-2) sum_negative lambda(w)^(n-1) lambda(z*).

The last sum is strictly positive in this odd case. Hence t0=0 also then. Thus u lies on ker L. For even n, S_n(u)>0; for odd n, D_(z*) S_n(u)>0, both contradictions. The spans must be nested, and the previous inclusions give the asserted dimension difference.

In the actual minimum-fan Euler list, positive forms span exactly the singleton span X (all included diagonals are sums of singletons); Y is the included-join span. All weights at the actual point are strictly positive. Hence Theorem 1 is an all-height, all-k exact matrix-rank test excluding ALL repeated real linear factors in the leading moment, and in particular EVERY rational parabolic factor of the full level, not just at a valid zero. It applies without assuming two nonstraddling ears or any cylinder geometry.

## 2. Sparse powers and projected multiplicity

We record two general linear-algebra facts. Over any characteristic-zero field, if l_1,...,l_s are pairwise nonproportional nonzero linear forms, A_j are polynomial coefficients of degree at most D, and

    sum_j l_j^N A_j=0,   N>=(s-1)(D+1),

then all A_j=0. For a fixed i choose, for each j!=i, a constant direction w_j in ker l_j but not ker l_i. Apply the commuting product of directional derivatives D_(w_j)^(D+1). Every term but i vanishes. The i-th term cannot vanish if A_i!=0: differentiation along a direction nonzero on l_i lowers the exact l_i-adic multiplicity of a nonzero polynomial by exactly one as long as that multiplicity is positive, by the product rule modulo l_i. The total derivative order is <=N, and the initial multiplicity is >=N. Thus the product is nonzero. This proves power separation, including pure powers (D=0).

Combine projectively proportional linear terms of S_n, discard zero combined coefficients, and write S_n=sum_(i=1)^T c_i l_i^n with all c_i nonzero and l_i pairwise nonproportional. Let R be their span rank. If R>=2, 1<=r<=n, and n>=T+r-2, a linear factor of multiplicity >=r implies

    T >= (r+1)(R-1).                                      (1)

To see this write x=L(z), z=y+xu with y in H=ker L and L(u)=1. Group the nonzero restrictions l_i|H by proportionality, writing l_i=a_i A_j(y)+b_i x (a_i!=0) in each group. Forms proportional to L are irrelevant to the coefficients of x^q for q<r. In every such coefficient the powers A_j^(n-q) separate, since n-q>=T-1. Thus for each group,

    sum_i c_i a_i^n (b_i/a_i)^q=0,    q=0,...,r-1.

The ratios b_i/a_i are distinct in that group (else the original forms proportional). If a group had <=r members, its Vandermonde system forces every nonzero c_i a_i^n to be zero. Therefore every group has at least r+1 terms. There are at least R-1 groups by the rank of restriction to H, proving (1). The finite Vandermonde independence proof over rationals is kernel-checked in SparseLeading40.lean; analytically the same induction over a field subtracts the moments multiplied by the first node, removing that node and multiplying the remaining weights by their nonzero differences.

In particular, when n>=T, the inequality T<3(R-1) excludes every repeated complex linear factor, without sign or real-positivity assumptions. This is a second rank test, independent of Theorem 1.

## 3. Wronskian bound for nonlinear leading factors of degree two or three

**Theorem 2.** For a nonzero S_n=sum_(i=1)^T c_i l_i^n as above over C, if n>T(T-2), every irreducible homogeneous factor of degree <=3 is linear. More generally, if an irreducible factor of degree d>=2 has a general plane-section normalization of genus g, then some r with 3<=r<=T and some integer e with 1<=e<=d satisfy

    n <= r(r-2)+(r-1)(r-2)(g-1)/e.                         (2)

Here no assumption about rationality, signs, or rank of the list is needed.

Proof. Suppose an irreducible nonlinear homogeneous factor divides S_n. Take a general projective plane section of its hypersurface. It is an integral plane curve C of degree d by the usual Bertini irreducibility theorem (if the ambient projective space is already a plane, take the whole plane). Choose the plane also so the finitely many distinct linear forms remain nonzero and pairwise nonproportional there. This is an open condition. On the smooth projective normalization Ctilde the restrictions of the l_i are sections of the pullback of O(1), a line bundle of degree d. Distinct restrictions have nonconstant ratios: if their ratio were constant on C, C would lie in a line, impossible since C is integral of degree d>=2.

The signed power identity is a linear dependence among their n-th powers as sections. Choose a minimal linearly dependent subset of size r (not merely a minimal subset with the original prescribed coefficients); r>=3 since none is zero and no two powers proportional. The dependence uses nonzero constants, and every r-1 subset is a basis for its (r-1)-dimensional space. Divide the selected r linear-form sections by their common base divisor B, subtracting its minimal vanishing multiplicity at each point. Their new line bundle L'=O(1)|Ctilde(-B) has degree e<=d, and their ratios are unchanged. Necessarily e>=1: a line bundle of degree zero with a nonzero section is trivial, with only constant global sections on a connected projective curve, contradicting nonconstant ratios. At every point some new section is nonzero.

Take the Wronskian W of any basis of r-1 of the powered sections of (L')^n. W is a nonzero global section of

    (L')^(n(r-1)) tensor K_Ctilde^((r-1)(r-2)/2).

For completeness: locally trivialize the line bundle and use a local analytic parameter. The determinant of the derivatives of orders 0,...,r-2 transforms under a change of frame and parameter by the triangular chain-rule matrices with diagonal frame factors and parameter derivatives, giving exactly the indicated bundle. A change of basis multiplies the determinant by a nonzero constant. Nonvanishing follows from linear independence: choose a basis of germs with distinct leading orders by elimination on Taylor coefficients, and the determinant of their leading falling-factorial coefficients is a nonzero Vandermonde determinant.

At any point P choose the basis omitting a powered section nonzero at P; this is possible by minimal linear dependence. If the underlying i-th linear-form section vanishes to order m_i(P), its n-th power has vanishing order n m_i(P); each of its first r-2 derivatives has order at least n m_i(P)-(r-2), and also at least zero. Consequently ord_P W is at least the sum over all i of max(0,n m_i(P)-(r-2)); the omitted term had m_i(P)=0. Summing over P, each of the r underlying nonzero sections has zero divisor of degree e and at most e distinct zeros. Hence

    deg div W >= r n e-r(r-2)e.

Its degree from the displayed bundle is (r-1)n e+(r-1)(r-2)(g-1). Comparing and dividing by e>0 gives (2). For d=2 or 3 the normalization genus satisfies g<=(d-1)(d-2)/2<=1 by the plane-curve genus formula, so n<=r(r-2)<=T(T-2). This proves Theorem 2. The Wronskian proof is given directly; a coarser cubic-in-T bound would follow from the Brownawell-Masser S-unit theorem, but is unnecessary here.

## 4. A simple leading factor forces a low-degree full factor to be cylindrical

This is a separate theorem about the entire inhomogeneous polynomial, not just its top homogeneous term. Let

    G(z)=sum_i e_i B_i(lambda_i(z)) - D,

where there are T original nonzero linear forms (not necessarily projectively distinct), e_i are constants and B_i are univariate polynomials of degree <=n. Suppose the degree-n part S is nonzero and a complex linear form L divides S exactly once. Let an irreducible factor f of G have degree d>=2 with leading f_d divisible by L. Set m=(2d-1)(d-1), and let s be the number of proportionality groups of the nonzero lambda_i restricted to ker L.

**Theorem 3.** If

    n>=max(m+2,(s-1)d+s m+1),

then f depends on at most two complex linear forms. If all data and L,f are real, these two forms can be taken real. In particular d=3 needs only n>=max(12,13s-2).

Proof. Write x=L(z), z=y+xu with y in ker L, L(u)=1. For group j use lambda_i=a_i A_j(y)+b_i x, a_i!=0, and let G0(x) account for all forms vanishing on ker L, as well as the constant. Expanding yields

    G(y+xu)=G0(x)+sum_j sum_(q=0)^n A_j(y)^(n-q) C_jq(x),

where deg C_jq<=q. This uses only degree <=n of each B_i. Since S|ker L=0 and n>=s-1, power separation (Section 2) gives C_j0=0 for every j. Simplicity of L in S says the derivative in x of S at x=0 is nonzero, hence at least one C_j1 has nonzero slope. Fix such a group j0 and put A=A_j0. All the polynomials and the chosen forms are real if the input is real.

Put t=1/R and let K=C(y) be the rational function field in the coordinates of ker L. Because f_d is divisible exactly once by L, the polynomial

    F(t,x;y)=t^(d-1) f(y/t+xu)=sum_(q=0)^(d-1) t^q F_q(x;y)

has F_0=H(y)x+J(y) with H nonzero, H,J homogeneous of degree d-1 in y, and each F_q homogeneous of degree d-1-q in y (with polynomial x coefficients). In particular all degrees in t are <=d-1, and degrees in x <=d. Over K there is a unique formal root x(t)=c_0(y)+c_1(y)t+... with c_0=-J/H; each new coefficient is obtained linearly with nonzero multiplier H. Since f divides G, substitution of this root in t^(n-1)G(y/t+xu) gives the zero series (all expressions are formal Laurent series over K; the displayed expansion with C_j0=0 is actually a power series).

At order zero we have sum_j A_j^(n-1) C_j1(c_0)=0. Multiply by H and use power separation with coefficient degree d-1, valid by the assumed bound. Hence C_j1(c_0)=0 for every j; the selected nonzero slope forces c_0 to be a constant.

We prove by induction that for 1<=r<=m, c_r(y)=constant/A(y)^r. Assume this through r-1. The coefficient equation for F at order r is

    H c_r + sum_(q=1)^min(r,d-1) [t^(r-q)] F_q(x(t);y)=0.

By the inductive form of the earlier c_i, each bracket equals a polynomial in y homogeneous of degree d-1-q divided by A^(r-q); terms involving c_r occur only in H c_r. Thus H A^r c_r=P_r(y), a homogeneous polynomial of degree d-1. In the G equation, terms from G0 start at t^(n-1)>t^m, so at order r we obtain

    sum_j A_j^(n-1-r) ( A_j^r C'_j1 c_r
            + sum_(q=2)^(r+1) d_jqr A_j^(r+1-q)/A^(r+1-q) )=0,

where all d_jqr are constants: expand C_jq at the constant c_0 using the earlier coefficients c_i=constant/A^i, and every product contributing t^(r+1-q) has total denominator A^(r+1-q). The slope C'_j1 is constant. Multiply by H A^r; the polynomial coefficients in parentheses now have degree d-1+r. Power separation applies because n-1-r >=(s-1)(d+r), which follows for all r<=m from the stated numerical hypothesis. In the selected group A_j=A, the equation reduces to

    A^r C'_j1 c_r + sum_(q=2)^(r+1) d_jqr=0.

The slope is nonzero, proving the induction. No convergence assumption or coefficient-height bound is used.

Finally choose any constant direction w in ker L intersect ker A (extend A from ker L by A(u)=0). The derivative with respect to y in direction w of the formal root is O(t^(m+1)). Differentiating F(t,x(t);y)=0 gives

    (D_(w,y) F)(t,x(t);y)=-F_x(t,x(t);y) D_w x(t)
                         =O(t^(m+1)).

Let E=D_(w,y)F. If D_w f!=0, the polynomials F,E are coprime over K(t) as polynomials in x. Indeed f irreducible in C[y,x] and depending on x is primitive in x, and coprime there and over C(y)[x] to D_w f of smaller total degree. Replace y by y/t, adjoining the independent transcendental t, and multiply by the nonzero powers of t; coprimality is unchanged. The resultant R(t)=Res_x(F,E) is then a nonzero polynomial in K[t]. Its degree is <=(d+(d-1))(d-1)=m: both t-degrees are <=d-1, and the x-degree of E is <=d-1 since any x^d term has constant y coefficient. The Sylvester determinant identity expresses R as a polynomial-in-t,x combination of F and E over K. Evaluate at x(t); then R(t) is divisible by t^(m+1), impossible for a nonzero polynomial of degree <=m. Therefore D_w f=0 for every such w. In characteristic zero this exactly means f belongs to C[L,A], by completing the two independent linear coordinates to a basis. For real data the forms are real and f belongs to R[L,A]. The theorem is proved.

This argument also gives a sharper subcase: if at least two distinct groups have nonzero slope, and n>=s d, the coefficients c_1,...,c_(d-1) all vanish. Inductively with earlier c_i=0 the same order equation (multiplying only by H, and coefficient degree d-1) yields A_j^r C'_j1 c_r + constant=0 for every j. Two distinct nonproportional A_j and nonzero slopes force c_r=0. Then all coefficients of the polynomial F(t,c_0;y) of degree <=d-1 vanish, so f has the affine linear factor x-c_0, contradicting d>=2 irreducibility. The general one-slope branch is covered by the resultant proof above.

## 5. Application: a new sharp-power bounded-complexity stratum

For an actual generic minimum fan of M>=3, n=k-1, the Euler argument list has T0<=4M-7 terms (M singleton, <=2(M-2) joins, <=M-3 diagonals). Its top moment S_n is nonzero by A34. Suppose

    n > T0(T0-2),  n>=max(12,13T0-2),                    (3)

and either the real span test of Theorem 1 excludes a repeated real leading factor, or the sparse rank test (1) with r=2 excludes every repeated complex leading factor. These are sufficient conditions, not claimed necessary or automatic.

Theorem 2 says every irreducible complex factor of the top moment of degree <=3 is linear (the combined T<=T0). A rational absolutely irreducible cubic factor of the full level has real leading cubic, which must split into complex linear factors. Conjugation of the odd number of factors leaves at least one real linear factor L. Under the assumed repeated-factor obstruction, L divides the full S_n exactly once. Theorem 3 then makes the cubic depend on at most two real linear forms, contrary to the [all-height NCC theorem](ear-cubic-agent40.md). Hence no such cubic exists. Nonabsolute rational cubics use the existing codimension-two resultant bound. Rational parabolic quadratics would have repeated real leading L and are excluded by assumption; the other conics have the established sharp point estimate. Linear factors through actual points are excluded by [ear curvature](ear-curvature-agent50.md). Every absolutely irreducible factor of degree >=4 is NCC by A50/A40. Thus all relevant factors have the degree>=4/conic sharp integer-box count O_(k,epsilon)(B^(2n-2)h^epsilon), with no height-dependent cost or cubic loss.

Condition (3) bounds M solely in terms of n. In the actual shortest basis, a fan with bounded M has O_k(1) descriptions by its mediant insertions (every coefficient bounded in terms of M alone); hence finitely many sign/comparison/cutoff patterns. The anisotropic box count from [private-join-agent40.md](private-join-agent40.md) applies without its maximal-rank hypothesis: tile U,V shells by O((V/U)^n) cubes of side O(U), then weight by O(q^(k-2)/(UV)). Shell frequency is O_(k,epsilon)(q^(k-2)U^(n-3)V^(n-1)h^epsilon), giving the sharp h^(2n-4+epsilon) exponent after dyadic summation. The rank conditions may be satisfied even when the singleton and triangle joins are not independent; thus this is a genuinely different sufficient stratum. It does NOT prove that every bounded-complexity fan satisfies the repeated-factor tests or that the large n inequalities are optimal. The general sharp Q1 remains open.

## 6. Reproduction and limits

[SparseLeading40.lean](../sims/SparseLeading40.lean), Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, passes thirteen named theorems including a full inductive finite Vandermonde/moment independence theorem over rationals, the Wronskian degree inequality, formal-coefficient and resultant budgets, and rank-one mixed derivative scalar implications. Only standard axioms (propext, Classical.choice, Quot.sound). The general Wronskian, plane-section and resultant arguments are analytic; not claimed fully formalized.

[span-rank diagnostic](../sims/span_rank40.py) is only a deterministic sampled check, not used in the proof. Fraction-free exact ranks on 10,000 accepted generic saturated profiles (k in {5,6,8,10,14}, h in [20,300), seed 4022) found 9,221 outside the nested rank-difference<=1 residual, and 779 inside (199 equal spans, 560 X subset Y of rank difference one, 20 Y subset X of difference one). These are not population probabilities, and the residual samples are not examples of repeated factors. This new rank diagnostic is not a rerun of previous finite threshold tests. Independent review requested, particularly the formal coefficient separation and resultant coprimality.
