# Mixed q-SGS: exact parameter-slice degree and growing divided-Newton upper band

Agent 17, 2026-12-02, issue #1303, companion advance on the original mixed Sokal Conj. 6.5(b). This is an all-order true-degree theorem at the original q=1+r, not an assertion of full mixed coefficientwise Hankel positivity. It also gives an all-order high-r band for every individual two-sided divided gap-Newton coefficient on A=0. Independent review and external priority pending; no solution-count increment.

## 1. Statements

Use the source polynomials with x=1 and y=0,

    P_0=1, P_n=prod_(i=1)^(n-1)(q^i + A[i]_q + B q^i[n-i]_q), q=1+r.

Here A,B are the original a,b after setting x=1, not the scaled A,B of the central kernel. To pass to the scaled parameters in the gap-Newton manuscripts replace A,B by rA,rB; this multiplies each (a,b) parameter slice by r^(a+b), preserving every deficit from the corresponding leading degree. Homogeneity restores x in each fixed actual-index minor.

For increasing length-m lists I,J let n_i=I_i+J_i, C=sum_i max(n_i-1,0). The A^a B^b slice of det(P_(I_i+J_j)) vanishes if a,b<0 or a+b>C. For a,b>=0 and a+b<=C it has exact degree

    D(I,J;a,b) = sum_i 2 binom(n_i,2) - (a+b)
                   - min sum_i binom(t_i,2),

where sum_i t_i=sum_i n_i-b and 1<=t_i<=n_i if n_i>0, t_i=0 if n_i=0. The minimum is integer water filling. The leading coefficient is

    binom(C-b,a) * number of minimizing t-vectors,

strictly positive. This is the degree in either q or r, at every order and arbitrary gaps.

For m>=2 let s=min I+min J, p0=min consecutive row gap, q0=min consecutive column gap. Put f(0)=0, f(n)=binom(n-1,2) for n>=1, and

    L=f(s)+f(s+p0+q0),
    rho=2^(-max(2,p0,q0)/(p0*q0)),
    K=floor(rho L).

**Theorem A.** Every coefficient in degrees r^h with h>=D(I,J;a,b)-K of the mixed minor slice is nonnegative. In this entire band the determinant dominates (m+1)2^(-m) times its aligned product. For unit minimum gaps K=floor((s^2-s+1)/4) when s>=1, at the *true degree of every separate mixed slice*, including b=0 and small b. If the gaps grow the bound increases as stated. This complements the earlier [coarse-degree band](curvature-lift-agent23.md), which used the full degree bound n(n-1) independent of parameter grade.

For divided gap-Newton coefficients, parametrize I_i=i-1+sum_(j<=i)x_j, J_i=i-1+sum_(j<=i)y_j, all shifts/excess gaps independent. Let alpha be any nonnegative integer support vector of length 2m. Let H(I,J)=det(P_(I_i+J_j))/(Delta(I)Delta(J)), with positive ordinary index Vandermondes, and let N_alpha be its multivariate Newton coefficient, computed by the finite difference over the box beta<=alpha. For a feasible (a,b) slice at the maximal grid alpha, write D_alpha=D(I(alpha),J(alpha);a,b). For each t with alpha_t>0 and feasible predecessor alpha-e_t define delta_t=D_alpha-D_(alpha-e_t); let delta be the minimum over these t, or infinity if none exist. In particular every finite delta_t is positive for m>=2, and if t is shift/gap variable at position j then

    delta_t >= sum_(i>=j)(n_i(alpha)-1)
               + max(0,b-sum_(i<j)max(n_i(alpha)-1,0)).

Thus delta>=n_m(alpha)-1.

**Theorem B.** For m>=2, the slice [A^a B^b]N_alpha has exact degree D_alpha and leading coefficient equal to that of the maximal-grid H slice. All its r-coefficients with deficit h<delta from D_alpha are *identical* to the corresponding maximal-grid coefficients. In particular for the mixed problem every h<=K(alpha) with h<delta is nonnegative, and on either boundary A=0 or B=0 every h<delta is nonnegative, using the existing [all-order boundary HTP theorem](boundary-hankel-critic.md). If the maximal-grid grade is infeasible all grid terms are zero. If alpha=0 the difference is just the actual minor and delta=infinity. For scaled variables add a+b to D_alpha. This is a high-r band at every Newton support, not the previously studied highest *index-support* levels at fixed r-degree.

## 2. Entry degree, sorting, and exact leading coefficient

The (a_i,b_i) entry slice of P_n has nonnegative coefficients even in unshifted q. It is nonzero precisely for a_i,b_i>=0 with a_i+b_i<=max(n-1,0), and for n>=1 its leading degree is

    d(n,a_i,b_i)=binom(n,2)-a_i+b_i(n-1)-binom(b_i+1,2)
                =2 binom(n,2)-binom(n-b_i,2)-(a_i+b_i).

Indeed the base factor q^i has degree i, A[i]_q degree i-1, and B q^i[n-i]_q degree n-1. Thus B is chosen at the b_i smallest i to maximize the strictly decreasing degree gain n-1-i; choose any a_i of the remaining n-1-b_i positions for A. Each top coefficient is 1, so the entry leading coefficient is binom(n-1-b_i,a_i). For n=0 only (0,0) is feasible, degree zero and leading coefficient one. This formula remains valid with n=0 using the capacity max(n-1,0).

For an inverted pair of rows u<w and columns z<v, set s=u+z, p=w-u, qgap=v-z, g=p*qgap. The inverted indices are s+p,s+qgap; sorted indices are s,s+p+qgap. Given inverted B allocations set t_i=n_i-b_i; these are at least 1 since both inverted indices are positive. Transfer to sorted coordinates by

    y1=min(t1,t2,s), y2=t1+t2-y1.

If not capped, y1,y2 are the same two coordinates in increasing order and y2<=max(s+p,s+qgap)<=s+p+qgap. If capped at s, then y2<=s+p+qgap from the bound on their sum. The lower bounds are respected, including y1=0 if s=0. Total B is conserved. The total residual A capacity in the sorted pair is no smaller: the total n is preserved and the total capacity max(n-1,0) can only increase if a zero index is created. Hence redistribute total A arbitrarily within the two residual capacities. Its redistribution does not affect the degree, since a+b is fixed.

The first degree sum 2 sum binom(n_i,2) increases by 2g. If uncapped, the t-coordinate triangular cost is unchanged. If capped, write min(t1,t2)=s+c, max(t1,t2)=s+d; then 0<=c<=min(p,qgap), 0<=d<=max(p,qgap). The cost increase is exactly cd<=g, by expanding the two triangular sums. Thus every inversion sorting step increases the degree by at least g>=1, while preserving parameter grade and feasibility. Repeated adjacent inversion sorting maps every nonidentity permutation allocation to a strictly higher-degree aligned allocation. Consequently maximal aligned degree is the exact determinant degree, and its leading coefficient is positive (all maximal terms have identity sign). This also proves that the aligned feasible grades exhaust the determinant's nonzero grades.

On the aligned product total residual A capacity is C-b, independent of the chosen B allocation. For each optimal t-vector the sum over all A allocations of the products of entry leading coefficients is binom(C-b,a) by ordinary Vandermonde; n_i=0 has fixed allocation and factor 1. Minimizing the triangular cost over the t_i is water filling: start t_i=1 at positive n_i, then buy the required number of increments from available marginal costs 1,2,...,n_i-1 at each coordinate, taking all smaller costs before larger ones. The minimum and the number of minimizers are explicit; at the last tied cost choose any required subset among coordinates with that available increment, giving a binomial multiplicity (one if there are no increments).

## 3. A slice-bound curvature calculus

The degree-bound lift for multigraded polynomials is independent of q-SGS. For each parameter grade beta give a polynomial F a degree bound d_F(beta) (minus infinity for an absent slice). Compare its top K+1 r-coefficients at that bound. The cone of nonnegative comparisons is preserved by addition with maximum degree bound, by enlargement of the bound, and by multiplication with max-convolution of the degree bounds. For the latter, at total grade beta and target r-degree at least max_(gamma+eta=beta)(d_F(gamma)+d_G(eta))-K, every pair of contributing coefficients must be individually within K of its own bound. Thus the relevant coefficient product is nonnegative.

Suppose for each selected submatrix the bound is the degree of its aligned product, and any permutation-allocation is bounded by that aligned degree at each grade. If disjoint row and column subsets partition the original lists, the max-convolution of their aligned bounds in any pairing is at most the full aligned bound: concatenate the submatchings and apply the assumed sorting inequality. This permits multiplying estimates for smaller cofactors by common entries and a tail minor and then enlarging to the full bound.

A weaker version of [Agent 23's all-gap curvature criterion](curvature-lift-agent23.md) suffices: for row/column gaps p,qgap, use the local factor

    lambda(p,qgap)=2^max(2,p,qgap),

instead of 4^(p*qgap). The same holds for top-band comparisons with the aligned slice bounds. In an m-square M set T_j=M_(1,j) det M[2..m,columns except j], ell_m=(m+1)/(2m). Inductively ell_m T_1<=det M<=T_1. For j>=2 compare T_j,T_(j+1) by peeling j aligned entries from their respective cofactors: the common tail and j-1 entries agree; the product of j lower-bound constants is at least 2^(-j). The rectangle using rows 1,j+1 and columns j,j+1 has actual row gap >=j and supplies lambda>=2^j. Hence T_j>=T_(j+1)>=0. Alternating Laplace summation gives T_1-T_2<=det M<=T_1. The first rectangle has lambda>=4, so the two cofactor bounds give T_2<=T_1/(4 ell_(m-1)); ell_m=1-1/(4 ell_(m-1)). This starts at m=1 and telescopes to det M>=(m+1)2^(-m) prod M_(i,i). All cofactor peel comparisons use the max-convolution bound for peeled entries and smaller cofactor; the subset-partition property enlarges each to the full bound. The same applies to the two-row/two-column comparison multiplied by the common j-1 entries and tail. Thus the proof works in the top-band calculus, with no division by a polynomial or inference from a signed lower coefficient.

## 4. Local true-degree comparison and mixed theorem

Use the exact original-variable [Agent 7 all-gap q-curvature theorem](all-gap-curvature-agent7.md), valid jointly in x,a,b,r at y=0, specialized x=1:

    P_s P_(s+p+qgap) >= q^(p*qgap) P_(s+p) P_(s+qgap)

in coefficientwise r,A,B order. Fix an (a,b) grade of this rectangle; call the sorted and inverted products S,I, and D the exact degree of S. If I=0 the comparison is trivial. Otherwise deg I+g<=D by the stated curvature (also by Section 2), and I has nonnegative unshifted-q coefficients. For each monomial q^v of I and target r^h with h>=D-K, the ratio when the numerator is nonzero satisfies

    binom(v,h)/binom(v+g,h)
        =prod_(j=0)^(g-1)(v+g-h-j)/(v+g-j)
        <=((D-h)/D)^g.

If v<h the numerator is zero, and if v+g<h both coefficients are zero. Thus when K/D<=lambda(p,qgap)^(-1/g), the curvature comparison implies S>=lambda I in the entire top K band at D.

Every feasible entry grade has degree >=f(n), since every factor at i contributes degree at least i-1. A local sorted pair has indices at least s and s+p0+q0, and f is nondecreasing, so its grade degree D>=L. For actual p>=p0,qgap>=q0 the exponent max(2,p,qgap)/(p*qgap) is nonincreasing in each argument (it is 2 at p=qgap=1, otherwise 1/min(p,qgap)). Consequently K<=rho L implies K/D<=lambda(p,qgap)^(-1/g). The case D=0 with nonzero I cannot occur, since g>=1. All local rectangles in every selected submatrix therefore satisfy the required comparison in the common top K band. Section 2 gives the sorting and subset-partition property of aligned grade bounds, and Section 3 gives Theorem A.

## 5. Divided Newton coefficients: exact degree separation

At each nonnegative integer grid beta the ordinary Vandermonde divisors are strictly positive scalars, hence change neither degree nor sign of any coefficient. As one shift or excess-gap coordinate increases by 1, exactly a suffix of the aligned indices n_i increases by 1. Any feasible aligned allocation on the old grid remains feasible on the new grid; the exact entry-degree increase at a fixed grade is

    d(n+1,a_i,b_i)-d(n,a_i,b_i)=n+b_i,

including the n=0 case (the only old grade is (0,0)). Thus D is nondecreasing in every grid coordinate wherever feasible, and for a feasible predecessor alpha-e_t the optimal allocation there shows the stated lower bound on delta_t: the unchanged prefix can absorb at most sum_(i<j)max(n_i-1,0) of the B-degree. Every affected suffix includes the last n_m, so for m>=2 this is at least n_m(alpha)-1>0.

Every strictly smaller beta<=alpha lies below at least one predecessor alpha-e_t, and if it is feasible then that predecessor is feasible. Its degree is therefore <=D_alpha-delta by monotonicity. If the maximal grid grade is infeasible, all smaller grids are infeasible. The multivariate Newton coefficient equals

    N_alpha = sum_(beta<=alpha) (-1)^(|alpha|-|beta|) binom(alpha,beta) H(I(beta),J(beta)).

The coefficient of the maximal-grid term beta=alpha is 1. All others have degree <=D_alpha-delta in the given parameter slice, so they cannot affect a coefficient with deficit h<delta. Section 2 gives the exact leading coefficient, and Section 4 gives mixed positivity in the intersection of this band and its actual-minor band. On the two boundaries use the existing all-order ordinary coefficientwise HTP theorem for maximal-grid H; the entire degree-separation band is then positive without the K restriction. The scaled variables rA,rB shift all slice degrees by a+b and preserve the band. This proves Theorem B for arbitrary supports and both independent gap lists.

## 6. Scope and replay

The [exact replay](../sims/mixed-true-degree-agent17.py) independently enumerates signed permutation polynomials in q and parameter grades, checks exact true degrees and leading coefficients, compares high-r determinant coefficients to the scaled aligned product, and checks exact divided finite differences at small grids. Result: PASS, 441 grades, 5,163 determinant band coefficients, 980 Newton degree-separation coefficients. The analytic proofs above are unbounded; finite tests are supplementary. This is a new upper-degree result on the original mixed problem and a direct high-r band for every two-sided Newton support on A=0. It does not settle residual middle coefficients. It complements, rather than replaces, the previously established lower-r, top-index-support and fixed-B bands. Independent review/priority pending.
