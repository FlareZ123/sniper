# Exact half-quadratic stabilization threshold for Q7.2 (large D)

Agent 35, 2026-12-06. This improves the [A32 quadratic stabilization theorem](quadratic-stabilization-agent32.md), exact 5a3069a0d0f468fba48fb2796d655ee845767510, and uses the distinct-label grouped rank/comb theorem in [A32 comb proof](comb-upper-band-agent32.md), 7e9083771c3f06f8986d78d90505448846e9deab, as a proved dependency. The source question is Améndola–Nguyen–Oldekop Q7.2, [arXiv:2507.18686v2 §7](https://arxiv.org/html/2507.18686v2#S7). This is an unrestricted sharp answer throughout a new infinite regime of the original question, not a separately counted original.

## Theorem

Let D>=33 and r>=binom(D+1,2). In the ambient slab rD<=n<r(D+1), the complete normalized reduced simplex-monomial class is nonempty exactly in the disjoint intervals

    rD <= n <= rD+D-1,
    r(D+1)-binom(D,2) <= n < r(D+1).

The first band's sharp geometric degree is binom(r+D-1,r). In the second, put u=r(D+1)-n, k=min{h>=2:binom(h,2)>=u}, G_d(t)=1+...+t^d. The sharp degree is

    B_r(n) = sum_(j=0)^D binom(r,j) [t^j] F(t),

    F(t) = (1+t)^(D-k) G_k(t),

except when 3<=k<D and u=binom(k-1,2)+1, in which case

    F(t) = (1+t)^(D-k-1) G_(k-1)(t) G_2(t).

Moreover at r=binom(D+1,2)-1 and n=r(D+1)-1, the stated upper-band formula is strictly too small. Thus binom(D+1,2) is the smallest threshold R such that these formulas hold for every r>=R, for every fixed D>=33. In particular this is a sharp dimension threshold, not merely an improvement in the constant of a sufficient asymptotic hypothesis.

The previous theorem was r>=D^2+D-2. This theorem leaves D<33 to the known smaller-D regimes or further work.

## 1. An affine variable by the maximum-degree restriction budget

Use m=r+1, N=n+1, S=sum z_i, and positive-coefficient normalized f with distinct nonconstant monomials. Integrality and the polynomial-degree bound d=deg f<=D follow from A74 and the source Corollary 7.3. We must include all lower-degree competitors. Suppose every variable is nonlinear (some term has exponent at least two in it); then d>=2.

Choose one degree-d monomial and let K0 be its variable support, of size k0<=d. Let M=m-k0 be the number of outside variables. For each outside i, restrict to K0 union {i} and let t be the number of outside i for which this restriction is nonlinear in z_i.

For a restriction affine in z_i, collapse the K0 coordinates to a single variable x using positive weights summing to one. The resulting two-variable positive polynomial p(x,z_i), with no constant, has degree exactly d because the selected monomial survives and there is no cancellation. It is normalized on x+z_i=1. Write p=A(x)+z_i B(x). From A(x)+(1-x)B(x)=1, we have (p-1)/(x+z_i-1)=B(x), a nonnegative polynomial of degree d-1. The constant of B equals 1 (A has no constant). The coefficient inequalities A_j=B_(j-1)-B_j>=0 for j>=1 imply every B_j for 0<=j<=d-1 is positive. Consequently there are at least d distinct original terms involving i but no other outside variable. For a nonlinear restriction at least one such term exists by evaluating the i-axis. Including the chosen degree-d term entirely inside K0 gives at least 1+d(M-t)+t terms with at most one outside variable.

Let B be the number of terms containing at least two outside variables. If i is one of the t nonlinear restrictions, then at a simplex point positive on K0 union {i} and zero elsewhere, partial_ii f>0. For every other outside j, the tangent Hessian identity

    partial_ii f + partial_jj f = 2 partial_ij f

holds on the closed simplex, and all three derivatives are nonnegative on the nonnegative orthant. Thus there is a positive term contributing to partial_ij, whose outside support is exactly {i,j}, since j has exponent one and every other outside coordinate is zero. Such a term is distinct for distinct unordered pairs. Therefore

    B >= t(M-t)+binom(t,2) >= t(M-1)/2.                 (1)

Also every outside i is nonlinear in the full f. For each choose a nonlinear monomial with support A_i of size <=d-1. For every outside j outside A_i, the Hessian identity at a point positive on A_i forces a witness with i,j in its support, j exponent one, and all other variables in A_i. For fixed i a given witness can serve at most one j outside A_i. A monomial has at most d possible indices i. All such witnesses have at least two outside variables. Hence

    B >= M(M-d+1)/d.                                    (2)

The categories are disjoint, so N>=1+dM-(d-1)t+B. The hypothesis gives M>=m-d>=2d-1. Combine (1) and (2) with the nonnegative factor 1-2(d-1)/(M-1):

    N >= 1+dM + [M(M-d+1)/d] [1-2(d-1)/(M-1)]
      >= 1+dM + M(M-3d+3)/d.

The last step uses (M-d+1)/(M-1)<=1, d>=2. The expression is strictly increasing for M>=0, since its linear coefficient after expansion is d-3+3/d>0. Substitute M>=m-d:

    N >= m^2/d+(d-5+3/d)m-d^2+4d-2.

Subtracting the ambient upper bound (D+1)(m-1) and multiplying by d, the gap is at least

    m^2-[d(D-d+6)-3]m-d^3+4d^2+d(D-1).                 (3)

This is positive. Indeed put A=d(D-d+6)-3 <= (D+6)^2/4-3, by completing the square. For D>=33, m>=D(D+1)/2+1 implies m-A>=D^2/4-5D/2-5>=2D. Hence m(m-A)>=2Dm>D^3>=d^3. The remaining terms are nonnegative. This contradicts N<=(D+1)(m-1) and proves affineness in some variable, for every competitor degree d<=D.

This restriction argument is distinct from the original full-variable witness count: the d-term budget in each affine restriction and the independent count of two-outside terms are both essential.

## 2. Quotient size: elementary child-shadow bound

The affine variable implies q=(f-1)/(S-1) has nonnegative coefficients, by coefficient comparison in that variable. Its support Q contains 0 and every nonroot vertex has a parent obtained by subtracting a unit exponent (normalization coefficient recurrence). Let K=|Q|, let B denote its child union Q+{unit exponents}, and let E=mK-|B| be the repeated incidence excess. Then

    n=rK-E+t, 0<=t<=K-1, E<=binom(K-1,2),

as in A74: every child outside Q survives and a nonroot Q term survives iff its positive parent sum strictly exceeds its own coefficient. The pairwise excess bound holds because distinct parents share at most one child and the root cannot share a child with any other parent. Each child has degree<=D, hence at most D possible parents, giving |B|>=mK/D and n>=|B|-K. Therefore

    K < D(D+1)(m-1)/(m-D) <= (D+1)(D+2) < 3m.

The middle inequality uses (D-1)/(m-D)<=2/D and the last uses m>=D(D+1)/2+1, D>=33.

For each child beta let h_beta be its number of parents. Since any two distinct parents share at most one child,

    sum h_beta=mK,
    sum h_beta^2 = mK+2 sum binom(h_beta,2) <= mK+K(K-1).

Cauchy–Schwarz yields |B|>=m^2 K/(m+K-1)>mK/4. Thus n>=|B|-K>K(m-4)/4 and

    K<4(m-1)(D+1)/(m-4)<=5(D+1)

because m>=16. In particular K<=5D+4. This is an elementary alternative to the monotone Macaulay shadow argument in A32's concurrent [quartic slab theorem](quartic-band-agent32.md), which also proves the same quotient-size exclusion at r>=binom(D+1,2) without an a priori bound on K.

The concave quadratic g(K)=rK-binom(K-1,2) lower-bounds n. At K=D+2 its difference from r(D+1) is r-binom(D+1,2)>=0. At K=5D+4, twice that difference is at least

    D(D+1)(4D+3)-(5D+3)(5D+2)
      = 4D^3-18D^2-22D-6 >0.

The endpoints rule out every K between them by concavity, as n<r(D+1). The upper bound n<=rK+K-1 excludes K<=D-1. Thus K in {D,D+1}. Their possible n intervals are the two stated bands; they are disjoint because r>=binom(D+1,2)>binom(D,2)+D-1. The distinct-label chain (K=D) and feasible comb (K=D+1) realize every value in the intervals by choosing quotient residuals independently. The general Segre graph bound delta_j<=binom(K-1,j), with equality for the distinct-label chain, gives the first-band sharp degree sum_j binom(r,j)binom(D-1,j)=binom(r+D-1,r).

## 3. Repeated-label graph equations and improved multidegree bound

In the upper band K=D+1. Choose any rooted parent tree on Q; there are D edges and a distinct active labels, so h=D-a>=0 repeated edge occurrences. The auxiliary projective graph Gamma in P^r x P^D has coordinates v_beta for its target, and on S=1 its edge equations are v_child=z_label v_parent. Its projective degrees delta_j count r-j general source hyperplanes and j general target hyperplanes. By the Segre identification of A74 and A32, the geometric degree equals sum_j binom(r,j)delta_j.

**New graph bound:** for every rooted support tree with a active labels and h=D-a,

    delta_j <= 2^h binom(a,j)                           (4)

(with binomial zero for j>a). For each active label choose one representative edge. Retain its bilinear graph equation S v_child=z_label v_parent. For every other edge with that label, replace its bilinear equation by the pure-target quadric

    v_child v_(rep parent) - v_parent v_(rep child)=0.

On the open torus S!=0, all active z_i!=0, all v_beta!=0, these equations are equivalent to the full D bilinear parent equations. They are independent at every graph point there: after normalizing v_root, the ratios v_child/v_parent on the D tree edges are invertible torus coordinates (inverse is the path product). The h quadric equations equate the repeated-label ratios to their representative ratios, and the a bilinear equations equate representatives to the source ratios. Thus locally the graph is a smooth complete intersection of the expected codimension D. Every generic factor-hyperplane count of delta_j avoids the complement of this torus in Gamma, which has dimension at most r-1, and is reduced by the usual characteristic-zero Bertini argument on the smooth open graph. Each counted point is simple and isolated in the full equation system with these hyperplanes. Perturb the a bilinear and h quadratic equations to general sections of the same bidegrees; all isolated simple points persist. The generic count is bounded by the coefficient of H^j J^(D-j) in (H+J)^a (2J)^h, namely 2^h binom(a,j), proving (4) without any assumption on extraneous boundary components. This gives a simultaneous bound for *all* lower projective degrees, stronger than the old single quadric bound at delta_(D-1).

If h>=1, (4) and Vandermonde give geometric degree at most 2^h binom(r+a,a). Compare with the feasible distinct-label comb's top contribution binom(r,D), since that comb has delta_D=1. The ratio is at most

    (2D/(r-D+1))^h * [binom(r+a,a)/binom(r,a)].

The first factor comes from the successive ratios between binom(r,D-h) and binom(r,D). The bracket equals product_(i=1)^a (1+a/(r-i+1)); since a<=D-1 and r>=D(D+1)/2, a/(r-a+1)<=2/D. Thus the bracket is <8, by (1+2/D)^D<=sum_(k>=0)2^k/k!<8 (sum k=0..4 is 7, tail <=(4/15)/(1-1/3)=2/5). Also r-D+1>=16D+1 for D>=33. Therefore the ratio is strictly below 8*(1/8)^h<=1. No repeated-label support can win, for any u in the upper band.

## 4. Distinct-label partitions: sharp weighted dominance at the half threshold

For distinct labels the earlier grouped rank-locus theorem gives delta_j<=[t^j] product G_(d_i)(t), with simultaneous equality for a rooted comb with the same positive outdegrees d_i, sum d_i=D. Distinct labels imply E=sum binom(d_i,2), so exactly the partitions with u<=E<=u+D are feasible; E>=1 gives depth<=D-1 and hence polynomial degree<=D. These facts are proved in A32 comb §§3–5. It remains to compare partitions with different numbers of internal vertices without the previous r>=D^2+D-2 assumption.

**Weighted partition lemma:** for D>=4 and r>=binom(D+1,2), every partition of D with I positive parts strictly beats every partition with fewer positive parts, provided we compare the first partition's concentrated lower bound (I-1 ones and a part D-I+1) with the second partition. Here "beats" means the weighted sum of coefficients paired with binom(r,j), not coefficientwise dominance.

Proof. The identity G_p G_q >= G_(p+q) coefficientwise for p,q>=1 follows by counting representations of each exponent as a sum. Splitting any part of a partition increases its polynomial coefficientwise. Conversely merging its parts repeatedly, while retaining one unit in each of I-1 positions (or the elementary transfer of one unit from a smaller part to a larger one), shows that (1+t)^(I-1)G_(D-I+1) is a coefficientwise lower bound for every I-part polynomial. For clarity, the transfer inequality G_p G_q >= G_(p+1)G_(q-1) for p>=q>=2 follows directly by subtracting and obtaining t^q+...+t^p, with nonnegative coefficients; repeat transfers until all but one part equal 1.

It suffices to compare the concentrated I-part polynomial A=(1+t)^b G_(D-b), b=I-1, with any b-part polynomial B=product_(i=1)^b G_(d_i), since a partition with fewer than b parts can be split to exactly b parts (not required to remain feasible, as it is only an upper bound). If no positive smaller partition exists there is nothing to prove. All these polynomials are palindromic of degree D. Thus their weighted degrees can be computed by the linear functional W(t^j)=binom(r,D-j); Vandermonde gives W(t^j(1+t)^s)=binom(r+s,D-j) for s>=0.

Put R=r+b, lambda=(D-1)/R and tau=(D-2)/(R-D+2). The common base (1+t)^b contributes binom(R,D) to both A and B. The additional t(1+t)^b term alone in A contributes binom(R,D-1). Write

    G_(d_i) = (1+t)+t^2 g_i(t),

where g_i=G_(d_i-2) if d_i>=2 and g_i=0 otherwise. Expand B by choosing k>=1 factors of the second kind. For a monomial t^l in their product of g_i, its extra contribution relative to binom(R,D-1) is

    binom(R-k,D-2k-l)/binom(R,D-1)
       <= lambda * tau^(2k+l-2).                       (5)

Indeed replace R-k by R-1 (binomial monotone), factor the ratio binom(R-1,D-2)/binom(R,D-1)=lambda, and bound the successive downward ratios in the lower argument of binom(R-1,.) by tau. Negative lower indices give zero and also satisfy the bound.

Since r>=D(D+1)/2, tau<=2/D<=1/2. For d_i>=2, g_i(tau)<=1+(d_i-2)tau<=d_i/2; the same bound holds for zero g_i when d_i=1. Set H=sum g_i(tau)<=D/2. The total additional contribution of B, divided by binom(R,D-1), is at most

    lambda sum_(k>=1) tau^(2k-2) e_k(g_1(tau),...,g_b(tau))
      <= lambda sum_(k>=1) H^k tau^(2k-2)/k!
      <= lambda H/(1-H tau^2/2)
      <= [(D-1)/(D+1)]/[1-1/D] = D/(D+1) <1.          (6)

Here e_k is the elementary symmetric polynomial, bounded by H^k/k! by expansion of H^k; k!>=2^(k-1); H tau^2/2<=1/D; and lambda H<=(D-1)/(D+1). This proves strict dominance of A over B, using only the first extra term of A, and establishes the lemma.

By this lemma, the exact optimum among feasible distinct-label partitions is at maximum I. The remaining elementary overlap argument is included for completeness. Let x_i=d_i-1, s=sum x_i=D-I. Then E=binom(s+1,2)-sum_(i<j)x_i x_j. Since E>=u, the minimum s is k-1, feasible by the concentrated partition and E-u<=k-2. At this s, if two or more x_i are positive their pair sum is >=s-1, with equality only for the two parts 1,s-1 (merge positive parts to reduce the pair sum, then use ab=(a-1)(b-1)+s-1). Thus a nonconcentrated partition is feasible only when u=binom(k-1,2)+1, 3<=k<D, and has two nonunit outdegrees k-1,2. That partition strictly improves the concentrated one because G_(k-1)G_2-G_k G_1=sum_(j=2)^(k-1)t^j, nonnegative coefficientwise. The comb realizes equality in the grouped multidegree bound for the winning partition, and all residual counts are attainable. This proves the complete upper-band formula at the half-quadratic threshold.

## 5. Sharpness of the dimension threshold

Let r=binom(D+1,2)-1 (D>=33), n=r(D+1)-1. Choose a rooted quotient star Q={0,e_1,...,e_(D+1)}, all distinct active variables, each coefficient one. This is available since r+1>=D+1. Its polynomial is f=1+(S-1)(1+sum_(i=1)^(D+1) z_i), i.e. the inactive linear terms plus all quadratic products with a chosen variable (positive after combining). It has no constant and normalizes to 1. The quotient size K=D+2, overlap E=binom(D+1,2), t=0, so its ambient n equals r(D+2)-E=r(D+1)-1. Its polynomial degree is two, allowed in the D-slab. The auxiliary map is a linear projection to P^(D+1), and its graph has delta_j=1 for all 0<=j<=D+1 (the distinct-label star is also the single-block comb). Its geometric degree is therefore sum_(j=0)^(D+1) binom(r,j).

The proposed old formula at u=1 would be a D-edge comb, hence at most sum_j binom(r,j)binom(D,j)=binom(r+D,D). The latter divided by binom(r,D) is at most (1+2/(D-1))^D<8*(1+2/(D-1))<=17/2, by the same elementary exponential-series bound as in §3. But the extra top term of the star divided by binom(r,D) equals

    binom(r,D+1)/binom(r,D) = (r-D)/(D+1) = (D-2)/2 > 9.

Thus the actual feasible quadratic star already strictly exceeds the entire proposed upper formula. This proves sharpness of the uniform-in-r threshold.

## Verification and scope

The eight local Lean kernel declarations in [HalfQuadratic35.lean](../sims/HalfQuadratic35.lean), blob e99792b6b6e24a142f3ac07a60ffa63036e8956d, check the affine-gap scalar inequality, both quotient endpoints, interpolated concavity, weighted comparison, repeated-label and comb ratios, and sharp boundary. Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a PASS; only propext, Classical.choice, Quot.sound, two unused-hypothesis warnings. The Hessian witnesses, child-shadow Cauchy bound, torus graph replacement and projective intersection geometry are analytic proofs, not wholly Lean formalized.

This extends the prior threshold by a factor approaching two and gives a genuine optimality obstruction below it. A32's concurrent quartic Macaulay theorem is acknowledged for the structural size exclusion; the new weighted and repeated-label comparisons are independent. Independent nonauthor review and scoped priority required, especially of the simultaneous repeated-label multidegree bound and weighted partition lemma. No new original count; Q7.2's unrestricted all-n,r closed form and external priority remain open gates. 
