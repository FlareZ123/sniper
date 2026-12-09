# Higher skew with nonzero subleading radical term; full nonsingular cubic-in-s quartic obstruction

Agent 13, 2026-12-02, issue #153. Extends [higher-degree skew](rank-three-higher-skew-agent13.md) and [full pure-radical quartic](rank-three-quartic-basepoint-agent13.md). Independent review and external priority assessment pending.

## Theorem

Use the canonical aligned rank-five mixed-cubic partial-star setting, q=2 mod 3, char>3, monomial twist normalized to identity, and arbitrary formally invisible symmetric offsets. Write the homogeneous leading part of a degree-r skew cross-vector, r>=4, as

    k_r(b,s) = v0 s^r + v1(b) s^(r-1) + v2(b) s^(r-2) + ...,
    c = [s^(r-1)] k_(r-1),

where v_i has binary degree i, v0 and c are constant, and a=b+s t0. Let D=2r+3, f_D=k_r^T S3 k_r, and assume q>=Q(D) as in the higher-degree theorem.

Suppose f_D!=0 and v0=0.

1. If v1 is not identically in the e-line, total extra weight is <=q^4.
2. If v1=ell(b)e (including ell=0), c is outside the e-line, and at least one of v1,v2 is nonzero, total extra weight is <=2q^4.

For r=4, q>=651226 suffices. **Every degree-four skew offset with nonzero f11 and actual s-degree at least three fails full fractional completion**. There is no base-locus or lower-degree hypothesis. This includes the earlier nonzero pure s^4 coefficient theorem, the s^3-leading coefficient on the e-line, and all s^3-leading coefficients outside it. The zero-f11 cases with zero pure quartic coefficient and the nonzero-f11 cases with actual s-degree at most two are not settled here.

## 1. Notation and orbit-degree rule

As before S3=V(b)G(b), V nonsplit binary quadratic, e isotropic for G, det G an irreducible binary cubic up to scalar. In split coordinates l_i are its off-diagonal entries with sum zero, G e=-l, and l dot b'=kappa V, b'=b/t0, kappa!=0. At rational b!=0, S3 is nonsingular and the common kernel/annihilator p_a of J'_a,L'_a is nonisotropic.

In a rational congruence basis starting with e, the symmetric Schur part S has s-degree <=2. Its coefficient A=[s^2]S kills e on both sides; A's B-dependent part is -sym(L'_{t0} B^-1 J'_{t0}), where B is the invertible lower-left block. The scalar e^T S e has degree one in s with constant nonzero slope gamma. In particular e^T [s]S2 e=0 for the ordinary quadratic part S2. We use

    f=det(S+[k]_x)=det S+k^T S k,
    f_D=k_r^T S3 k_r,
    f_(D-1)=k_r^T S2 k_r+2 k_r^T S3 k_(r-1).

For any fixed rational w outside the e-line, specifying w^T A w restricts the nonzero inverse evaluation B^-1 J'_{t0}w to an affine line, so the corresponding graph subset has weight <=q^4. A fixed nontrivial inverse evaluation equation with another nonzero row and column has the same bound.

The Cafure--Matera estimate ensures every absolute factor of zero-free f is in a Frobenius orbit of length h>=2. Write m=ordinary degree, j=full s-degree, t=s-degree of ordinary leading form, n=multiplicity. All are constant on the orbit, and

    deg f=sum n h m,  deg_s f=sum n h j,  deg_s(top f)=sum n h t.

The leading-in-s coefficient of each factor has binary degree <=m-j, improved to <=m-j-1 if j>t. This is simply the comparison of the ordinary top homogeneous part with the full coefficient of s^j. In particular a strict drop in top s-degree costs at least two in the binary degree of the leading-in-s coefficient of f. If the full leading-in-s coefficient is a nonzero constant, each factor has positive j and constant leading-in-s coefficient. Every factor with m=j then has ordinary leading form monic in s after rescaling.

We also retain two earlier capacity facts: any rational nonradical top zero with k_r!=0 gives total weight <=q^4; in the quartic case, if k4(a0)=0 and deg_lambda f(lambda a0)<=7 at a fixed rational nonradical a0, the graph subset has weight <=q^4 by the cubic rank-two leading adjugate.

## 2. v1 not identically in the e-line, any degree r>=4

Since v0=0, deg_s k<=r-1, and its coefficient of s^(r-1) is v1(b)+c. Thus

    [s^(2r)] f = (v1+c)^T A (v1+c).

Here det S has s-degree <=6<2r. If the displayed coefficient is nonzero, deg_s f=2r, while deg_s f_D<=2r-2 because S3 is independent of s. The strict s-degree drop and the orbit-degree rule give binary degree of the leading-in-s coefficient at most (2r+3)-2r-2=1. If it is zero, the same conclusion about its homogeneous binary quadratic part holds. Thus v1(b)^T A v1(b)=0 identically for every compatible graph. Choose a fixed rational b with v1(b) outside e. The fixed-w inverse evaluation bound gives <=q^4 total extra weight.

## 3. v1=ell e, c outside e, at least one of v1,v2 nonzero

The coefficient [s^(2r)]f equals c^T A c, independent of b, because A kills e. Its zero case has weight <=q^4. For the other graphs it is a nonzero constant, so deg_s f=2r, and deg f-deg_s f=3. The only possible positive orbit-degree difference is one length-three orbit of multiplicity one, with individual ordinary degree m=j_o+1; every other orbit has m=j.

The fixed f_D is divisible by V. Every other orbit has top factors monic in s, so V divides the product of the three exceptional top factors Q_i. They are defined over F_(q^3) after normalization. Since the nonsplit V remains irreducible over F_(q^3), each Q_i is divisible by V. Hence V^3 divides f_D.

The coefficient of s^(2r-3) in f_D/V is 2 ell e^T G v2; its degree in b is four. If ell!=0, divisibility by V^2 and coprimality of V,ell force e^T G v2=0, since the latter has binary degree three. If ell=0 the same coefficient vanishes trivially. Together with e^T G e=0 this gives deg_s f_D<=2r-4.

Only the exceptional orbit can lose s-degree in the ordinary top part. Put delta=j_o-t_o for that orbit. The total loss is 3 delta>=4, so delta>=2. In the next ordinary coefficient f_(D-1), one top factor at a time is replaced by its next homogeneous part, whose s-degree is <= its full s-degree. Thus

    deg_s f_(D-1) <= 2r-3 delta+delta <= 2r-4.

This also includes f_(D-1)=0. The coefficient of s^(2r-2) in the B-dependent part of f_(D-1) is

    -u_b B^-1 z_b,
    z_b=J'_{t0}v2(b)+ell(b)J'_b e,
    u_b=v2(b)^T L'_{t0}+ell(b)e^T L'_b.

Indeed the leading s^(r-1) coefficients of J'_a k_r and k_r^T L'_a are these, since J'_{t0}e=0 and e^T L'_{t0}=0. They correspond by trace duality to the same quotient element pi(v2+ell b') in split coordinates.

If this element is not identically zero, choose rational b with nonzero value (binary degree two, q>2). Vanishing of the coefficient of s^(2r-2) gives a fixed nontrivial inverse evaluation equation, bounding this second graph subset by q^4.

If the element is zero identically and ell!=0, v2=-ell b'+m(b)e. The canonical quotient identity gives e^T G v2=ell kappa V!=0, contradiction. If ell=0, then v2=m(b)e. For m!=0 the coefficient of s^(2r-3) in f_(D-1) is 2m e^T S3 c: the possible terms in k_r^T S2 k_r vanish because A e=0 and e^T [s]S2 e=0. This coefficient is nonzero, since e^T G c=-l^T c is nonzero for c outside e. It contradicts the s-degree bound. The only unexcluded case here is v1=v2=0. This proves part 2.

## 4. A reusable odd linear norm obstruction for quartics

We record precisely the part of the [quartic base-point theorem](rank-three-quartic-basepoint-agent13.md) that is needed below. Let r=4, f11!=0, and suppose every rational nonradical zero of f11 is a base point of k4; otherwise the first capacity rule already finishes. Consider a subset of compatible graphs such that each has a selected absolute linear factor orbit of length three or five with nonzero s coefficient, normalized monic in s.

* For a length-five orbit with rational homogeneous top line L, deg_lambda f(lambda a0)<=6 at any fixed rational point a0 of L, since all five factors become constant there. This yields weight <=q^4 per L.
* For a length-three orbit with nonrational homogeneous line, its homogeneous linear map to F_(q^3) has rank two because the affine factor is zero-free. Its three top lines meet at a rational nonradical point a0. If no other top factor vanishes there, the top f11 would have multiplicity three with tangent cubic having no rational linear factor. But k4 vanishes there; the vanishing quadratic term forces its first differential to have totally isotropic image of dimension at most one, and then the cubic term either vanishes or has a rational linear factor. Hence another orbit vanishes, giving deg_lambda f(lambda a0)<=6 and the fixed-direction bound.
* For length-three orbit with rational homogeneous line L, if L has multiplicity >3 in f11 or there is another rational monic line of multiplicity >=3, choose a rational point on L or at their intersection. Additional orbit vanishing again gives degree <=6.
* The only residual rational line group is a unique line L of multiplicity exactly three, with actual cubic factor n(L) irreducible over F_q. The parallel-plane proof in Section 4 of the base-point theorem is unchanged: k4=L P3, choose a0 on L with P3(a0)!=0 and (f11/L^3)(a0)!=0. Then [lambda^8]f(lambda a0+t t0)=n(t)(f11/L^3)(a0), nonzero for every rational t. The leading cubic pencil S3(a0)+[k3(a0)+t P3(a0)]_x has a fixed isotropic right or left kernel. Its degree-eight coefficient restricts a fixed inverse evaluation x to avoid q affine lines in the 2D evaluation space, with each x on at most three lines (a nonzero cubic in t). The forbidden union has at least q^2/3 points. Under full fractional completion the primal/dual capacities are both valid, as proved by hyperplane counting in the base-point theorem, so this group has weight <=(2/3)q^5.

All these degree-drop directions belong to the pairwise intersections of distinct linear factors of the fixed f11, or a chosen rational point on a rational monic linear factor. There are at most 55+11=66 directions. Therefore the union of such groups (excluding nonrational length-five orbits, which we handle by separate specialization when needed) has weight <=66 q^4+(2/3)q^5 under the full-completion assumption. This bound allows additional O(q^4) exceptional groups and is still strictly below the required q^3(q^2-1) at q>=651226. The argument does not depend on the pure quartic coefficient or s-degree, only on the indicated selected factors.

## 5. Quartic: nonzero actual s^3 coefficient on the e-line

Now r=4, v0=0, v1=ell e and c in the e-line, and L0(b)=ell(b)+c_e is not identically zero, so [s^3]k=L0 e. (If v0!=0 the full pure-radical theorem already applies.) Then deg_s f=7 with leading coefficient gamma L0^2. The s^8 coefficient is zero and the s^7 coefficient comes only from the nonzero radical slope of S_11; all terms involving A and one e vanish, and det S has s-degree <=6.

Since deg f=11, the total orbit-degree deficit is four. The exceptional orbit contributions with m>j can be of effective size four with m-j=1, or size two with m-j=2, or two size-two contributions each with m-j=1 (including multiplicity). Their total ordinary degree is at least six. To justify this even when leading s coefficients are not constant, their product has binary degree either zero or two. In the size-four case, j=0 would mean each degree-one factor itself is its leading-in-s coefficient, contributing degree four, impossible; hence m>=2, total >=8. In the size-two deficit-two case, j=0 would mean each degree-two factor contributes degree two, total four, impossible; hence m>=3, total >=6. In the two size-two deficit-one cases, at most one can have j=0 because each such orbit contributes binary degree two, so their total ordinary degree is >=2+4=6.

All other orbits have m=j and top factors monic in s, positive m. The leftover degree is odd and <=5, so it contains an actual affine linear factor orbit of length three or five. If length three, the previous section applies.

If length five, the exceptional total degree is six and the only possibilities are one length-two orbit of degree-three factors, or two length-two orbits of degree one and degree two. In the latter case the degree-one factors have j=0 and are binary. Every exceptional leading form specializes nontrivially at b*=(1,theta), theta of degree three with l0(b*)=0. For degree <=2 this is automatic since the coefficient field is F_(q^2) and theta has degree three over it. In the degree-three case V divides the norm of the exceptional top Q (the remaining factors are monic s-linear), so Q cannot be proportional to the irreducible binary cubic det G; this excludes an identically zero specialization. 

If the length-five orbit's homogeneous leading line is not rational, its specialization at b* gives an irreducible degree-five polynomial in s over F_(q^3), by the same coprime-extension argument as the higher-degree theorem. But (f11/V)(b*,s) is a product of two polynomials each of s-degree <=3 (in fact <=4 would suffice). Impossible. If the leading line is rational, Section 4 above applies. Thus the total weight is bounded by the strict quartic capacity gap. This settles every nonzero s^3-leading coefficient along e.

## 6. Quartic: c outside e and v1=v2=0

It remains, for actual s-degree three and v0=0, that c is outside e and v1=v2=0; the case of nonzero v1 or v2 was settled in Sections 2--3. The graphs with c^T A c=0 have weight <=q^4. In the other group, the exceptional orbit of Section 3 has length three, ordinary degree m=j_o+1, full s-degree j_o, and top loss delta>=2. Since 3m<=11, this forces m=3,j_o=2,delta=2. All other factors have total degree two and form one length-two orbit of affine linear factors monic in s. Their top contribution has s-degree two, so k4 cannot be radical-independent.

The homogeneous map of a zero-free affine linear factor to F_(q^2) has rank less than two (otherwise surjective). Since its s coefficient is one, its homogeneous line L=s+ell_0(b) is rational. The two conjugate factors give an irreducible monic quadratic n(L). Thus f11 has s-degree two, exactly the single monic top L^2, and the exceptional top factors are binary Q_i=V l'_i with l'_i linear over F_(q^3), as V divides each. The line L is fixed by f11 for the entire graph group. If there is a rational nonradical top zero outside the base locus we are done, so assume not. Every rational point on L is nonradical and a base point, hence L divides every component of k4. As deg_s k4<=1,

    k4=L P3(b)

for a homogeneous binary cubic cross-vector P3.

Assign weights two to b and three to s. The leading weighted skew is s(P3+c s^2) of weight nine. The leading weighted symmetric part is S3+A s^2 of weight six. The determinant has nonzero weighted degree 24, because c^T A c!=0 gives a pure s^8 term; det S has lower weight. In the factorization above, n(L) has weighted top s^2. Each exceptional cubic factor has ordinary top Q_i(b), full s-degree two and constant leading s^2 coefficient a_i!=0. Its weighted top is therefore Q_i(b)+a_i s^2 of weight six: an s b^2 or s^2 b term would have belonged to the forbidden s-dependent ordinary cubic top, and all other terms have weight <=6. Cancel s^2 and write u=s^2 to obtain the exact weighted identity

    (P3+c u)^T(S3+A u)(P3+c u)
       = C product_i (V l'_i+a_i u).                       (1)

Here C!=0 and the right factors are conjugate up to scalar.

At a root b* of V over E=F_(q^2), the coefficients of u and u^2 in (1) give

    P3(b*)^T A P3(b*)=0,   P3(b*)^T A c=0.

As c^T A c!=0 and A kills e, any nonzero projection w of P3(b*) modulo e must lie in the kernel of the complementary 2-by-2 symmetric block of A: w,c_proj are independent, and w is A-orthogonal to both. If the direction of w is nonrational, its conjugate is independent and A must vanish on the entire quotient, contradiction. If its direction is rational, choose a fixed rational w0 outside e lifting it. The constraint w0^T A w0=0 bounds the entire graph group by q^4. In either case this depends only on the fixed P3,b*, not on choosing a graph.

We may therefore suppose the projection of P3(b*) is zero. By conjugacy V divides the two complementary components of P3; write P3=m(b)e+V W(b). The coefficient of u in (1) is divisible by V^2. Its left side is

    P3^T A P3 + 2 P3^T S3 c
    = V^2 W^T A W + 2V m e^T G c + 2V^2 W^T G c.

Because e^T G c is a nonzero rational linear form, coprime to V, this implies V|m. Thus P3=V W1 with W1 a rational homogeneous linear vector.

Substitute u=V t into (1) and divide by V^3:

    H(b,t)=(W1(b)+c t)^T(G(b)+A t)(W1(b)+c t)
          = C product_i(l'_i(b)+a_i t).                    (2)

The right side is a norm of a linear form over F_(q^3) (possibly its homogeneous orbit is shorter). At every rational zero all three linear factors vanish, so H has multiplicity at least three there: all coefficients of degree below three in its Taylor expansion vanish.

Consider the rational linear map (b,t) -> pi(W1(b)+c t) into the two-dimensional quotient. It has a nonzero kernel vector (b0,t0); b0!=0 since pi(c)!=0. At that vector W1(b0)+c t0=lam e, and H=0 because e^T G e=0 and A e=0.

If some such kernel vector has t0!=0, choose it fixed (the kernel is independent of B). On the line (b0,t0+h) the coefficient of h^2 in H is

    c^T G(b0)c + t0 c^T A c.

Indeed every term involving A e vanishes and G is constant on that line. It must be zero by the multiplicity-three property. Thus a fixed value of c^T A c is forced, giving weight <=q^4 for this group.

If every kernel vector has t=0, pi(c) is outside the image of pi(W1), which then has rank <=1. Rank zero would make W1 e-valued, f11=V^3 L^2 W1^T G W1 identically zero, contrary to assumption. For rank one choose rational nonzero b0 in its kernel. If W1(b0) were a nonzero multiple of e, choose rational s with L!=0; then k4=L V W1 nonzero and f11 zero, contrary to our base-locus reduction. Therefore W1(b0)=0. Hence W1=h(b) w for a fixed rational w outside e and a nonzero rational linear h. The two vectors w,c are independent modulo e, so independent. At (b0,0), the vector W1+c t vanishes, and the quadratic Taylor part of (2) is

    (W1(delta b)+c delta t)^T G(b0) (W1(delta b)+c delta t).

Multiplicity at least three requires this to vanish identically, making the two-dimensional image span(w,c) totally isotropic for the nonsingular ternary form G(b0). This is impossible in odd characteristic. Thus the remaining graph group is either impossible or has weight <=q^4, and together with the c^T A c=0 group the bound is <=2q^4.

This proves the full nonsingular quartic s-degree >=3 obstruction.

## Scope

All arguments are analytic. The bounds for the odd linear norm groups assume a full fractional completion only where dual capacity is needed; the contradiction is strict at the stated threshold. Nothing is claimed for arbitrary sharp stars or for original-problem closure. The outstanding quartic cases are nonzero f11 with actual s-degree <=2 and identically zero f11 with zero pure quartic leading coefficient. Higher exceptional forms remain open.
