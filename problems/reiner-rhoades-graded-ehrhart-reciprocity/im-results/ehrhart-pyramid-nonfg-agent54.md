# Exact specialization algebra and all-dimensional lattice-simplex counterexamples

Agent 54, 2026-12-12. Companion theorems to the two exact reciprocity calculations in [A44's larger proof](counterexample-agent44.md) (blob a7847365c741685394953a8a5ebf86e740cc831c) and [smaller proof](small-triangle-agent44.md) (blob 9b275f7f1ba8e2bafb172976c51d4c408a2c1c9d), independently ACCEPTed in [review B](independent-review-agent54.md). A45 concurrently gave an elementary non-finite-generation proof, Veronese/product defect formulas, and an all-dilation positivity theorem ([proof](face-elementary-agent45.md), [families](small-ehrhart-agent45.md)). Credit this overlap; the new claims here are the exact specialization algebra (including all deficit-one indecomposables), pyramid transformation, and propagation within the lattice-simplex subclass. No additional original-solution count.

## 1. Exact specialization algebra and elementary non-finite-generation

Let P be either triangle, and (H,W)=(105,52) or (13,6). Work in characteristic zero. For each m, V_m is the space of Laurent polynomials supported on mP intersect Z². Give it the descending filtration F^d by vanishing order at (1,1), with F^0=V_m. The lowest nonzero homogeneous Taylor form defines the injective map F^d/F^{d+1} -> k[u,v]_d. These maps identify the associated bigraded algebra with the direct sum of the spaces t^m times these initial forms, as a subalgebra of k[t,u,v]. Multiplication is compatible because Minkowski addition takes mP+nP into (m+n)P, and initial forms multiply.

This is exactly the Reiner–Rhoades harmonic algebra (under the harmonic polynomial realization, characteristic zero). For completeness, substituting x=exp(u), y=exp(v) rather than x=1+u,y=1+v preserves the first homogeneous Taylor term. For coefficients c_(i,j), the degree-d Taylor term is sum c_(i,j)(iu+jv)^d/d!. Its pairing by differential operators with a homogeneous degree-d polynomial f is sum c_(i,j) f(i,j). Coefficients of order below d vanish exactly when c annihilates all lower-degree evaluation polynomials. Therefore this first term annihilates the top homogeneous degree-d forms of all vanishing polynomials. The degree-d component of gr I is spanned by such forms (homogeneous multiples also arise as top parts by multiplication before taking the initial form). Conversely the initial-form space has dimension F_m(d)-F_m(d+1), the increase in evaluation rank through degree d. This equals the dimension of the degree-d orthogonal complement of gr I, by the perfect differential pairing in characteristic zero. All lower-degree ideal elements annihilate by the same pairing with their homogeneous monomial multiples in degree d. This establishes equality with the harmonic space in each degree, not merely an equality of dimensions. Initial-form multiplication is the ordinary polynomial multiplication used in the harmonic algebra. This also follows from Cavey's initial algebra description in [arXiv:2508.19176](https://arxiv.org/abs/2508.19176).

Specialize v=0. In bidegree (m,d), the image is either zero or the one-dimensional space k t^m u^d. For m>0 and d>Wm, width forces a y-1 factor. At d=Wm the left adjacent equal-height singleton columns and the distinct right singleton force (y-1)^2, by the already proved coefficient obstruction. Hence all such initial forms vanish after specialization. Conversely for every 0<=d<Wm, the closed jet map through degree Wm-1 is onto. Indeed the proven dimension equality at d'=Wm is F_m(Wm)=|S_m|-Wm(Wm+1)/2, exactly the full jet rank. Prescribe the homogeneous coefficient u^d and set every other coefficient in degrees <Wm to zero. The resulting Laurent polynomial has order exactly d and initial form u^d. At m=0 only the constant degree 0 survives.

Consequently the image algebra is **exactly**

    k + span{ t^m u^d : m>=1, 0<=d<Wm }.

Define the positive-m deficit Wm-d, always >=1. Every monomial t^m u^(Wm-1), for m>=1, has deficit one. The deficit is additive, so no such monomial is the product of two monomials with positive m. The vector space quotient of the positive-m ideal by its square contains all these linearly independent bidegrees. It is infinite-dimensional, whereas a finitely generated connected nonnegatively graded algebra has finite-dimensional indecomposables (the images of finitely many generators span; subtract their degree-zero parts). Thus the specialization image is not finitely generated, and neither is the harmonic algebra, since an image of a finitely generated algebra is finitely generated.

In fact the complete minimal monomial generating set of the image is the finite group t u^d, 0<=d<W, together with all t^m u^(Wm-1), m>=2. To prove generation, for m>=2 and deficit >=2 take d1=min(d,W-1); then 0<=d1<W and 0<=d-d1<W(m-1) since d<=Wm-2. Factor t^m u^d into t u^d1 and t^(m-1)u^(d-d1), and induct. The remaining monomials cannot factor by degree/deficit. Thus every bidegree of the indecomposable quotient is determined. This strengthens the elementary proof in A45, which needed only the degrees Wm-2 approaching the unattained slope. Both arguments supply the requested elementary non-finite-generation proof for Cavey's triangle without invoking his geometric surface/valuation argument. The key arithmetic indecomposability inequality is kernel checked in Ehrhart54.deficit_one_indecomposable, [Ehrhart54.lean](Ehrhart54.lean).

## 2. A general pyramid transformation of the reciprocity discrepancy

For a full-dimensional lattice polytope P of dimension n>=1, write E_P,J_P for its closed and interior q-Ehrhart series and define the defect

    Delta_P(t,q)=q^n J_P(t,q)-(-1)^(n+1) E_P(t^-1,q^-1).

Assume both series are rational. After integral translation we may take 0 in P; this preserves every orbit-harmonic Hilbert function because degree filtration is translation invariant. Form the standard lattice pyramid Q=conv((P,0),(0,1)). For an arbitrary finite nested family S_0 superset S_1 superset ... superset S_r of point sets, at distinct heights h_0,...,h_r, the Hilbert function of the lifted union at degree k (dimension of polynomials of degree <=k evaluated there) is

    sum_{j=0}^r H_{S_j}(k-j), with H_S(a)=0 for a<0.

To prove this, use the Newton basis p_j(z)=product_{l<j}(z-h_l). Every total-degree <=k polynomial is uniquely sum_j p_j(z) f_j(x) with deg f_j<=k-j. Terms j>r vanish on the lifted union. Induct in j: if the evaluations on all earlier layers vanish, then all earlier f_i vanish on S_i, hence on S_j by nesting. The evaluation on layer j is therefore zero exactly when f_j vanishes on S_j (since p_j(h_j)!=0). The kernel condition splits into the independent conditions f_j|S_j=0. Taking dimensions gives the formula. Successive differences give the graded Hilbert polynomial sum_j q^j Hilb(R(S_j);q).

For closed mQ, the slices at heights j=0,...,m are (m-j)P intersect Z^n, nested decreasing because 0 in P. For interior mQ the slices are at heights j=1,...,m-1, with x in int((m-j)P) intersect Z^n, again nested decreasing, and the Newton index is j-1. This includes empty slices; the interior for m=1 is empty. The resulting closed and interior rational-function transforms are

    E_Q(t,q)=E_P(t,q)/(1-tq),
    J_Q(t,q)=t J_P(t,q)/(1-tq).

The closed formula is the special case of Reiner–Rhoades Theorem 1.3(iii) for a free join with a lattice point; the nested Newton argument here proves both formulas directly. Inverting both variables sends 1/(1-tq) to -tq/(1-tq). Since the dimension has increased by one, the defect identity follows:

    Delta_Q(t,q) = [tq/(1-tq)] Delta_P(t,q).

Thus any nonzero rational defect remains nonzero under arbitrarily many standard lattice pyramids. In particular for the smaller triangle P and k>=0, the k-fold pyramid P_k is a lattice simplex of dimension 2+k with the explicit defect

    Delta_{P_k}(t,q) = (tq)^k/(1-tq)^k * (q-1)t²q^13/(1-t²q^13).

This is a counterexample to Conjecture 1.1(iii) in **every dimension >=2**, including the simplex subclass, with one source original count. Its two series are rational by the transformations. No claim is made for dimension one (the source gives reciprocity there).

The positivity obstruction also extends to every such simplex. With D,Nc,Ni as in the smaller proof, the new common denominator is D(1-tq)^k, and numerators are Nc,t^k Ni. Both numerators evaluate to 78 at (1,1); all distinct primitive binomial factors vanish there. So these are reduced fractions, with denominator having exactly 3+k = dimension+1 binomial factors (including repeated 1-tq). Any polynomial denominator for the interior series is a polynomial multiple of this reduced denominator. The maximum weight d'-6m face of t^k Ni is t^k(z²-z³), still nonzero with sum of coefficients zero. Multiplying by any nonzero polynomial preserves the nonzero zero-sum maximum-weight face. Thus no polynomial numerator of the interior rational function can be coefficientwise nonnegative, regardless of denominator choice. The intended clause (ii) obstruction holds in all dimensions >=2. Its source-scope/count caution remains as in the review.

The non-finite-generation obstruction extends under these pyramids too. In the initial-form representation, set the new Taylor variable of the pyramid height equal to zero. This gives a graded surjection onto the base harmonic algebra: specialization of a Laurent polynomial in the pyramid support to height-variable=1 is supported in mP (the slices are nested), retains at least the original order, and its degree-d first Taylor term is the specialization of the original degree-d form. Conversely every base initial form occurs using the bottom slice, so the image is exactly the base algebra. Finite generation of the pyramid algebra would imply finite generation of that image. Iterate.

## 3. Combined dilation and pyramid families

A45's rational Veronese rule commutes with inversion via the root average. For a positive integral dilation ell, put g=gcd(2,ell) and H=13 or 105. The dilated base defect is

    (q-1) t^(2/g) q^(H*ell/g)/(1-t^(2/g) q^(H*ell/g)),

obtained by extracting coefficients of original t-degree divisible by ell and compressing the degree. Thus pyramiding any such dilate k times gives the product of this nonzero function with (tq)^k/(1-tq)^k. The exact specialization image for the base dilation replaces W by W*ell. Applying A45's reduced-denominator and top-face calculation for every dilation to this pyramid formula extends the interior positivity obstruction to each of these lattice simplices: multiplying J by t^k/(1-tq)^k adds precisely the indicated factor, and t^k times the old top face remains nonzero with coefficient sum zero. To justify no cancellation of the new binomial, the old numerator's value at (1,1) is nonzero: the ordinary Ehrhart series for the dilation has a pole of order three with nonzero leading coefficient, and the displayed three-factor denominator has order three there. The closed numerator is similarly nonzero at (1,1). The old irreducible factors have slopes distinct from tq for these dilates. Hence the new denominator is again reduced and has dimension+1 factors.

## Scope

These are analytic all-order statements, not numerical extrapolations. The source definitions of harmonic algebra, free join/Cartesian product/dilation operations are in [Reiner–Rhoades](https://arxiv.org/abs/2407.06511), Sections 1.2, 1.3, 5 and 6. The new material here is the exact specialization algebra, its complete indecomposable degree set, and defect propagation and persistence of interior numerator negativity across lattice simplices in all dimensions. The underlying planar proof and its arithmetic were independently checked; the new exact image and pyramid companion arguments themselves await nonauthor review. No count increase for these extensions; the general rationality question remains unresolved.
