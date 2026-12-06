# Half-quadratic stabilization in every slab D >= 5, and the first boundary

Agent 74, 2026-12-06. Author-level new companion to Améndola–Nguyen–Oldekop Q7.2 ([primary source, §7](https://arxiv.org/html/2507.18686v2#S7), version 2 dated 2026-03-02). It extends A35's D>=33 theorem to all D>=5, including the first dimension below the disjoint-band threshold for D=5,...,10. No new original count or unconditional all-n,r closed form is claimed. Independent review and scoped priority remain pending.

## 1. Statement

Put D=floor(n/r)>=5, R=binom(D+1,2), and G_b(t)=1+t+...+t^b. For every r>=R the exact nonempty dimensions in the slab rD<=n<r(D+1) are

    [rD,rD+D-1] and [r(D+1)-binom(D,2), r(D+1)-1].

On the first interval the sharp degree is binom(r+D-1,D-1). On the second put u=r(D+1)-n, k=min{b>=2:binom(b,2)>=u}. The sharp degree is sum_j binom(r,j)[t^j] F with

    F=(1+t)^(D-k)G_k,

except for 3<=k<D and u=binom(k-1,2)+1, when F=(1+t)^(D-k-1) G_(k-1) G_2.

For D>=11 the threshold R is optimal as a uniform dimension threshold: at r=R-1 and n=r(D+1)-1 the quadratic star of A35 is a strictly better competitor. For D=5,...,10 the formulas instead extend to r=R-1, using the larger of the two answers at the single overlap n=rD+D-1 (the upper-band answer wins). No smaller-r optimality is asserted for D=5,...,10.

Dependencies: [A74 support formula](mixed-volume-degree-agent74.md), [A32 grouped rank/comb theorem](comb-upper-band-agent32.md) (7e9083771c3f06f8986d78d90505448846e9deab), [A32 monotone Macaulay shadow](quartic-band-agent32.md) (8f3045e4028437e3b5267e4f65fdb99e3f68e234), [A35 half-quadratic theorem](half-quadratic-stabilization-agent35.md) (d4c50cfae2c3e6eb8e2a442f7011c6eaa23dde74). We use A35 for D>=33 and its multidegree and partition lemmas for smaller D. The new proof concerns D=5,...,32.

## 2. Stronger affine-variable obstruction

Let m=r+1, N=n+1<=(D+1)r, and f be the normalized positive-coefficient polynomial on S=sum z_i=1, with no constant. The A74 integrality result and primary Cor.7.3 give d=deg f<=D. Suppose every variable is nonlinear (some term has exponent at least two in it), so d>=2.

Select a degree-d monomial with support K of size k. If any top monomial is nonsquarefree, select such a monomial (k<=d-1) and set q=d. Otherwise k=d, all top terms are squarefree, and set q=d-1. The latter case d=2 is impossible under the assumption. Thus q>=2. Write M=m-k for the number of outside indices.

There are at least C=d(k-1)+1 terms wholly supported in K if k>=3: restrict f to that face, where the top monomial survives and the positive normalized polynomial still has degree d; the Lebl–Peters bound (primary Cor.7.3, or the underlying polynomial theorem) applies in k-1>=2 variables of the simplex. For k=1,2 simply use C=k by evaluation at the vertices. All terms retain distinct exponent vectors after setting other variables to zero.

Split the outside indices into T of cardinality t for which the restriction to K union {i} is nonlinear in i, and U of cardinality M-t for which it is affine. Every i in U contributes at least d terms containing i and no other outside index. Collapse the K variables to positive multiples of x summing to x. The restriction becomes A(x)+z_i B(x), normalized on x+z_i=1 with no constant. It has degree d since the selected top term survives. A=1-(1-x)B, B(0)=1, and nonnegative coefficients force every coefficient of B through degree d-1 to be positive (successive coefficients nonincreasing until zero). Hence at least d original terms containing i. Every i in T contributes at least TWO such terms: a pure axis term and a nonlinear mixed term if one exists; otherwise a pure nonlinear power and a mixed term with any chosen j in K, forced by the Hessian identity below at e_i. Thus the terms with zero or one outside index number at least C+d(M-t)+2t.

On the entire closed simplex the identity

    partial_ii f + partial_jj f = 2 partial_ij f

holds by twice differentiating the constant restriction in the tangent direction e_i-e_j. All derivatives have nonnegative coefficients. For i in T take a simplex point positive on K union {i} and zero elsewhere. The nonlinearity implies partial_ii f>0, forcing a term contributing to partial_ij for every other outside j. It has outside support exactly {i,j}, j exponent one, since other outside indices vanish. Distinct unordered pairs need distinct terms. Hence at least t(M-t)+binom(t,2) terms with exactly two outside indices, at least one in T.

Independently, for every i in U choose a globally nonlinear monomial at i with support A_i. In the nonsquarefree-top case |A_i|<=d-1=q-1. In the all-squarefree-top case this monomial has degree at most d-1, so |A_i|<=d-2=q-1. For every j in U outside A_i the same tangent Hessian argument on the face A_i forces a witness with support contained in A_i union {j}, containing i and j, and exponent one at j. There are at least |U|(|U|-q+1) ordered obligations (or zero if this is negative). For a fixed i each witness serves at most one external j; it has support size <=q, thus serves at most q obligations in all. These witnesses contain at least two U indices, so are disjoint from the preceding pair witnesses, which have exactly two outside indices including a T index. All these terms are disjoint from the zero/one-outside terms.

Consequently, dropping the harmless integer ceiling, write v=M-t and obtain

    N >= C + d v + 2t + t v + binom(t,2)
             + max(0,v(v-q+1)/q).                       (A)

This adds the disjoint U-U witnesses rather than taking the maximum of two overlapping counts as in A35. The core restriction and second term per nonlinear restriction are essential for small D.

As a real function of t on [0,M], the right side is concave separately on [0,M-q+1] and [M-q+1,M]: the quadratic coefficient is -1/2+1/q<=0 on the first and -1/2 on the second. In our ranges M>=q-1. Its minimum is therefore attained at t=0, M-q+1, or M. Subtract the budget (D+1)(m-1). At t=0 the derivative of the gap as a function of m is 2M/q+d-D-2+1/q. For r>=R, M>=D(D-1)/2+1; if d>=3 this derivative is positive by 2M/q>=D-1, and if d=2 then q=2 and M>=D+1, so it is positive as well. At each of the other two endpoints the derivative is M-D+1/2>0. Hence for all r>=R it suffices to check only m=R+1. The attached exact integer certificate checks every D=5,...,32, d=2,...,D and k=1,...,d (excluding the impossible d=k=2), at all three endpoints, multiplying the gap by q. Every gap is strictly positive. This contradiction proves an affine variable exists.

For r=R-1 and D=5,...,10 the same three-endpoint test gives strictly positive gaps except D=5,d=4,k=3,t=0, where the gap is zero. At that endpoint m=15, M=12, q=4, C=9, T empty. Any equality N<=84 in (A) requires exactly 27 terms with >=2 outside indices, all serving four of the >=108 U-U obligations. But each chosen nonlinear monomial A_i has at least two outside indices (its one-outside restriction is affine) and support at most three. It is among these 27 terms and can serve at most three obligations, impossible. Interior t>0 has positive lower bound by the endpoint concavity interpolation. This closes the sole equality case, proving affineness also on this boundary.

An affine variable z_i gives q_f=(f-1)/(S-1) equal to the coefficient polynomial of z_i, hence nonnegative, rooted at 0, with each nonroot exponent admitting a parent in its support. Here q_f is the polynomial, not the integer q used in (A).

## 3. Quotient size and first band

Let K0=|Q| be the number of rooted quotient exponents, B=Q+{e_i}, E=mK0-|B| the excess child incidences. Coefficient comparison gives exactly n=rK0-E+t0 with 0<=t0<=K0-1. A32's monotone Macaulay shadow theorem implies n>=rL-binom(L-1,2) for every L<=K0, and n<=rK0+K0-1. Taking L=D+2 excludes K0>=D+2 when r>=R; the upper bound excludes K0<=D-1. For K0=D, the exact range rD<=n<=rD+D-1 is attained by a distinct-label chain (any t0). The Segre graph bound delta_j<=binom(D-1,j), with chain equality, gives first-band degree binom(r+D-1,D-1). For K0=D+1 the range is the second band, with u=E-t0. These intervals are disjoint at r>=R.

## 4. One repeated label: grouped rank and overlap bound

Choose a rooted parent tree on Q (D edges when K0=D+1). The auxiliary graph coordinates v_beta have equations S v_child=z_label v_parent. The model degree is sum_j binom(r,j) delta_j by the Segre identification. If a distinct active labels occur, h=D-a, then delta_j=0 for j>a and A35 proves delta_j<=2^h binom(a,j). The universal bilinear bound is delta_j<=binom(D,j).

The grouped sibling rank bound actually works without assuming labels distinct globally. The children of a vertex have distinct labels (otherwise they are the same exponent), and S and those coordinate forms are independent since r>=D. For the block with d_i children, A32's two-row rank-one locus has codimension d_i and class sum_{j=0}^{d_i} H^(d_i-j)J^j. Their local graph equations on S!=0 are triangular and smooth; the generic factor-hyperplane intersections are simple isolated points there. Independent general translates of the blocks preserve those isolated points by local deformation and make the intersections proper, exactly as A32's proof. Thus for any rooted tree, even with repeated labels,

    delta_j <= [t^j] product_i G_(d_i)(t).                (B)

When h=1, precisely one label x occurs twice. Two distinct parents have a common child iff their exponent difference is e_i-e_j for distinct i,j, and in particular they have equal depth. If the two root-to-parent paths diverge at their LCA and each suffix has length ell, their exponent vectors differ after cancelling exactly ell-1 common label occurrences. Since every label except x appears on at most one edge in the entire tree and the two suffixes are disjoint, ell<=2. At ell=1 the parents are siblings. At ell=2 both suffixes contain x. If x is the second edge on both sides, there is at most one extra unordered parent pair, determined by the two x edges. If x is first on one side and second on the other, the additional pairs have one fixed endpoint (the endpoint of the second x edge) and the other among the children of the first x edge endpoint. Their number is bounded by the maximum outdegree d_max. The first-first possibility is impossible since sibling labels are distinct. These cases are mutually exclusive for the fixed two x edges: their LCA fixes the relative depths of those edges; if the edges are comparable there are no such extra pairs. Each child with b parents contributes b-1<=binom(b,2) to E, and any pair shares at most one child. Therefore

    E <= sum_i binom(d_i,2) + d_max.                    (C)

A path has E=0, so no all-unary partition is feasible in the upper band. For h=1 let Emax=min(binom(D,2),sum binom(d_i,2)+d_max), and kmax be least k with binom(k,2)>=Emax. Since u<=E<=Emax, a feasible distinct-label comb at the actual u has coefficients at least those of (1+t)^(D-kmax)G_kmax: concentrated comb polynomials decrease coefficientwise as k increases (G_k(1+t)-G_(k+1) has nonnegative coefficients), and an exceptional comb only improves them. Denote this lower vector by b_j. Then a repeated-label competitor has coefficient advantage for j<D at most max(0,min([t^j]prod G_di,2 binom(D-1,j))-b_j); it lacks the comb's top coefficient one.

For h>=2 compare with the all-ones vector (every comb has coefficient at least one); the possible positive lower-coefficient advantages are max(0,min(binom(D,j),2^h binom(D-h,j))-1) for j<=D-h. The attached certificate enumerates every integer partition of D and every h=2,...,D-1 for 5<=D<=32 and at r=R shows that in both cases the sum of these positive advantages times binom(r,j) is strictly less than binom(r,D). This proves strict repeated-label inferiority for every r>=R: for j<D the ratio binom(r,j)/binom(r,D) is nonincreasing with r, by the product of successive binomial ratios. Only a positive part is used, so adverse lower differences cannot reverse this inference. The same test explicitly passes at r=R-1 for D=5,...,10. This avoids A35's D>=33 coarse repeated-label estimate.

For distinct labels, E=sum_i binom(d_i,2) and every partition attains the coefficient bound by a comb, with any t0. A35's weighted partition lemma applies for all D>=4,r>=R and proves the displayed optimal partition and formula. For r=R-1,D=5,...,10 the finite certificate instead compares every partition and every feasible 1<=u<=E, E-u<=D to the displayed comb, exactly. This completes the upper band.

## 5. Boundary and sharpness

At r=R-1, K0>=D+3 is impossible: the shadow lower bound with L=D+3 exceeds r(D+1)-1 (2r-binom(D+2,2)>0 for D>=5). If K0=D+2 then necessarily n=r(D+1)-1, t0=0 and E=binom(D+1,2). All D+1 nonroot exponents must be at the same degree, since child collisions only occur within a degree level and E<=sum_l binom(s_l,2). Rootedness forces that degree to be one. Thus Q is a distinct-coordinate star, and its sharp degree is sum_{j=0}^{D+1} binom(r,j) by the quadratic formula. This exceeds the proposed u=1 comb degree for every D=11,...,32 by the exact certificate, and for D>=33 by A35's analytic comparison. It is strictly smaller for D=5,...,10. At the sole overlap between K0=D and K0=D+1 bands, the u=binom(D,2) star comb's degree sum_{j=0}^D binom(r,j) exceeds the chain binomial, as checked for D=5,...,10. All boundary feasible dimensions and upper bounds follow.

## 6. Reproduction and limitations

Run python3 ../sims/half_quadratic_extension74.py from this directory. The local exact run PASSed 18,288 affine endpoint cases, 495 multiple-repeat cases, 43,901 one-repeat partitions, 855 feasible distinct-label boundary comparisons and 28 boundary star checks. The code only uses Python integer arithmetic and exhaustive recursive integer partitions. Analytic geometry and the Hessian/shadow arguments are not Lean-formalized. The finite checker plus analytic reductions cover the claimed infinite parameter ranges, not merely sample models. The independent nonauthor review and current literature priority of this extension are pending. The unrestricted small-r slab problem and full simple all-n,r formula remain open. No original verified count change.
