# Parity-sharp marked-vertex bounds for exact disk realization
Agent 41, 2026-12-01. Companion to [weighted-path inverse realization](path-matching-inverse-agent41.md). The inverse realization theorem is optimal in the worst case, with a parity refinement. All boundary segment variables are fixed to 1; positive mutable initial constants are free. This is a new candidate companion, not an additional original-problem count.

**Theorem.** For d>=1 let M(d) be the least N such that every degree-d real polynomial P with positive constant coefficient and d distinct strictly negative real roots occurs exactly (not merely up to scalar) as a single-lamination disk cluster polynomial on a polygon with at most N marked vertices. Then
    M(d)=2d+3 for odd d, and M(d)=2d+4 for even d.
The upper bounds use rational mutable constants if P has rational coefficients. For every odd d there are rational P requiring at least 2d+3 vertices; for every even d there are rational P requiring at least 2d+4 vertices. In particular the earlier general 2d+4 bound is sharp for even degrees.

## 1. The transfer and spectral conventions

Let P(q)=p_d product_(j=1)^d(q+lambda_j), where p_d>0 and the positive lambda_j are distinct. Write
    Lambda=product_j lambda_j=p_0/p_d,
    T=sum_j lambda_j=p_(d-1)/p_d,
    rho=Lambda/T^d.
Thus rho is positive, rho<=1, and rho<1 for d>=2; rho is invariant under scalar multiplication and scaling all lambda_j by the same positive factor.

The single mixed dual-path block, fan mutation proof and normalized shear operations from the [review A manuscript](path-matching-inverse-agent41.md) apply. The effective G-updates add beta q F; effective F-updates add alpha G. After merging consecutive same-color updates, ignoring leading F-updates by absorbing them into the initial value, and selecting the actual output, each G-run increases the degree by one and each intervening F-run permits the next increase. Thus degree d requires at least d B-steps and d-1 intervening A-steps, or at least 2d-1 crossed mixed original diagonals. At least one additional A-step is needed if the final contributing state is A. As there are at most N-3 original diagonals, necessarily N>=2d+2. The matching proof identifies normalized B-output from d B-runs with a weighted path of order 2d; the A-output following d B-runs corresponds to a path of order 2d+1 (remove its zero eigenvalue). Write u_i>0 for the squares of its neighboring matrix entries. For either order, trace of the square yields sum_i u_i=T, so u_i<=T. For order 2d, determinant expansion gives
    product_(odd i) u_i=Lambda,
because the path's unique perfect matching uses precisely the odd-index edges. Thus every odd u_i lies in [rho T,T].

## 2. Odd-degree upper bound (one ear instead of two)

Use the alternating strip of order 2d+2 described in the inverse realization theorem:
    s,A_0,...,A_(d-1),B_d,...,B_0
in cyclic order, with target s B_d. Instead of adding ears on the two starting fan sides, add just one ear on the final mixed frontier A_(d-1) B_d. Color the extra vertex B, keeping the old strip's colors and the two boundary intervals. The old final frontier becomes an independently valued mutable diagonal. The target still crosses only the m=2d-1 mixed strip diagonals. Initial s A_0 and s B_0 and every monochromatic side have value 1; the final frontier need not have value 1.

Construct positive u_1,...,u_m by the symmetric point-measure Gram–Schmidt proof in the previous manuscript, with spectrum +/-sqrt(lambda_j). For any x_0>0 set x_1=u_1 and recursively x_i=u_i/x_(i-2) for 2<=i<=m. These are all mutable strip values, including x_m. Normalized initial ratio is 1, and the spectral squares are exactly u_i by the previous strip computation. Actual output constant p_0' is the scale
    S_B=product_(odd i)(x_i/x_(i-1)).
The odd x_i are independent of x_0, whereas the d even-index values x_0,x_2,...,x_(2d-2) alternately carry exponents +1,-1 in x_0. For odd d their product carries exponent +1. Consequently S_B=C/x_0 for a positive C computed with x_0=1. Choose x_0=C/p_0. This sets the exact constant without altering the spectrum, hence the output equals P. All computations are rational when P is rational. The polygon has 2d+3 vertices and the lamination is allowable. The earlier two-ear construction gives the upper bound 2d+4 for even d.

## 3. Necessary constraints at the degree-minimal order

A target on N=2d+2 vertices with degree d crosses every original diagonal, all mixed, and must use the strictly alternating word B A ... A B of length m=2d-1: there is no spare step for a repeat, initial A, or final A. The target path of original triangles is the full triangulation, with all unused sides boundary edges, and the initial and final fan/mixed sides are boundary edges. Thus A_0'=B_0'=x_m=1 and every monochromatic side has value 1. This is precisely an alternating strip (up to relabeling or reflection), regardless of the initial triangulation.

For odd d its normalized squares obey x_1=u_1, x_i=u_i/x_(i-2) for i>=2. Hence
    1=x_m=product_(j odd) u_(2j-1) / product_(j even) u_(2j-1), j=1,...,d.
Since rho T<=u_(2j-1)<=T, this forces
    T rho^((d+1)/2) <= 1 <= T/rho^((d-1)/2).
For any fixed distinct positive lambda_j^0, scale all by epsilon>0. The value rho is unchanged, and T=epsilon sum lambda_j^0 can be made smaller than rho^((d-1)/2), violating the right inequality. For an explicit rational choice take lambda_j^0=j and epsilon a sufficiently small positive rational. Thus some rational degree-d P cannot occur on 2d+2 vertices (nor fewer by the degree bound), giving the sharp odd-degree lower bound.

## 4. Even-degree constant obstruction on 2d+3 or fewer vertices

We prove the stronger necessary inequality
    p_0^4 >= rho^(d+2)                                             (1)
for all degree-d outputs with d even and N<=2d+3. This is a scale-sensitive bound entirely in the rational coefficients: rho=p_0 p_d^(d-1)/p_(d-1)^d. As p_0 can be freely scaled while rho stays fixed, (1) obstructs exact universal realization on N<=2d+3.

### 4a. General alternating B-output strip with at most one exceptional boundary weight

Consider the alternating word B A ... A B of length m=2d-1. Let x_i be the initial mixed frontier values, i=0,...,m. Let A_0',B_0' be the starting fan values, Z=x_m, and ell_i the monochromatic side value in step i. All positive. Suppose all the quantities A_0',B_0',Z,ell_1,...,ell_m equal 1 except at most one. The x_i for i<m are unrestricted.

Set r=A_0'/B_0'. The actual B-step is B<-(x_i/x_(i-1)) B + (ell_i/x_(i-1)) q A, and the A-step is A<-(x_i/x_(i-1)) A +(ell_i/x_(i-1)) B. Absorbing the multiplicative factors as before gives normalized shear c_i=ell_i S_other/(x_i S_self), with pre-update scales. Hence
    u_1=x_1/(r ell_1),
    u_i=x_(i-2) x_i/(ell_(i-1) ell_i), i>=2.
Put ell_0=1. The odd-index recurrence gives, because d is even,
    Z r = product_(j=1)^d (u_(2j-1) ell_(2j-2) ell_(2j-1))^((-1)^(d-j)).
The ratio of the even-j and odd-j u products lies between rho^(d/2) and rho^(-d/2). Each ell occurs exactly once in the displayed alternating product. If an exceptional boundary quantity z occurs, it appears with exponent +1 or -1 in this equality (A_0',B_0' through r, or Z, or an ell), while all other boundary quantities are 1. Therefore
    rho^(d/2) <= z <= rho^(-d/2).

Let O=product_(odd i)x_i and E=product_(odd i)x_(i-1). Multiplying all odd-u identities gives
    O^2 = r Z Lambda product_(i=1)^m ell_i.
Because d is even, pair the d even-index frontier values in E consecutively:
    E = product_(i=2,6,...,2d-2) (u_i ell_(i-1) ell_i).
The actual constant term is p_0=B_0' O/E, since the normalized B-value has unchanged constant. Thus
    p_0^2 = A_0' B_0' Z Lambda
            * (product_i ell_i) /
              (product_(i=2,6,...,2d-2) u_i^2 ell_(i-1)^2 ell_i^2).
Every selected u_i<=T; there are d/2 such factors. The sole exceptional boundary quantity, if any, occurs in the ratio with exponent either +1 or -1, so that ratio is at least rho^(d/2). Therefore p_0^2>=Lambda/T^d * rho^(d/2)=rho^(1+d/2), proving (1).

### 4b. Fully mixed alternating A-output of length 2d

The other case is the full alternating word B A ... B A of length 2d, all boundary quantities 1 including initial fan sides and final mixed x_(2d)=1. Its matching path has order 2d+1 with one zero eigenvalue. Set u_1=x_1 and u_i=x_(i-2)x_i thereafter. The normalized shear coefficients satisfy c_(i-1)c_i=1/u_i. The leading coefficient of K_(2d+1)(t)/t is product_i c_i=1/product_(even i)u_i (pair consecutive c's); therefore its constant is Lambda/product_(even i)u_i. Multiply by the actual A-scale S_A=product_(even i)(x_i/x_(i-1)). For even d, pairing even indices x_2,...,x_(2d) yields product_(j even)u_(2j), and pairing odd indices x_1,...,x_(2d-1) yields product_(j even)u_(2j-1). Hence
    p_0 = Lambda / (product_(j even) u_(2j-1) product_(j odd) u_(2j)),
where j ranges from 1 to d. Exactly d denominator factors, each <=T, imply p_0>=rho. Since d>=2 and rho<=1, this gives p_0^4>=rho^4>=rho^(d+2).

### 4c. Exhaustive geometric reduction to 4a/4b

Let l be the number of crossed original diagonals. A chord crosses a chain of l+1 triangles on l+3 distinct vertices (new third vertices are distinct by connected incident-triangle subtrees). Their union is a triangulated subpolygon: growing across a side attaches the next triangle on the opposite side, and the crossed chain contains no additional adjacency since the dual is a tree. Any triangle not traversed lies in an outside subtree attached at a boundary side of this strip. Degree d and N<=2d+3 force l=2d-1 or 2d.

If l=2d-1, all crossed edges must be mixed and the word is strictly alternating ending B. There is at most one unused triangle in the whole polygon; it may turn one boundary side of this strip into a mutable diagonal. Every other boundary quantity is 1. This is exactly 4a.

If l=2d, the traversal uses every triangle, all unused sides boundary 1. The mixed block is contiguous. There are at least 2d-1 mixed steps, so at most one nonmixed step and it is an entry or exit.

If all steps are mixed, degree d and the terminal type force one of the following words:
- B A ... B A (exactly d B and d A), case 4b;
- the length-2d-1 alternating B-output word with one extra leading A, or one repeated update of either type within a run. A leading A only changes the initial A value, leaving B=1; this is 4a. Two consecutive same-type updates with successive mixed frontier values x,y,z and monochromatic side weights 1 combine exactly into one update of the same type with initial x, final z, and exceptional effective monochromatic weight (x+z)/y. Indeed the retained coordinate Y is unchanged; expanding the two updates gives (z/x)X+((x+z)/(xy))Y, with the same factor q on Y for a B-update. This is 4a.
At the final target vertex, even though no next crossed edge exists, its incident side with the opposite-color frontier endpoint serves as the artificial final mixed boundary edge, of value 1. Thus the cases also cover termination.

If there is one nonmixed entry before the mixed block, the first frontier endpoints must both be A: if both were B, the new vertex A would give alternating colors around the quadrilateral s,p,r,t, impossible. The entry changes only the new initial B value, to a positive constant, retaining A=1. The remaining alternating mixed word is case 4a.

If there is one nonmixed exit after the mixed block, the mixed word is necessarily alternating ending B (a final A would need an extra mixed step). To leave to a monochromatic frontier, retain the old B and the new B, with shared monochromatic frontier value v>0; the other new mixed side is boundary 1. Just before the last mixed step let A,B be the state, x the old mixed frontier. The new B value is (B+v q A)/x. The final nonmixed step has both new side values 1, hence actual output is
    (B+(B+v q A)/x)/v = ((x+1)/(v x)) B + (q/x) A.
This is the same B-step with exceptional effective final mixed boundary weight Z=(x+1)/v and monochromatic weight 1. It is case 4a. Alternating colors around a quadrilateral again exclude a new A target in this nonmixed B exit. No other entry/exit placement is possible by path intersection.

This exhausts every geometry capable of degree d at N<=2d+3. The lower bound (1) follows.

For explicit rational obstructions choose distinct lambda_j=j, and choose a rational p_0>0 with p_0^4<rho^(d+2), for instance p_0=rho^(d+2) since rho<1. Then P(q)=p_0 product_j(1+q/j) is rational with simple negative roots and cannot be realized on fewer than 2d+4 vertices. The earlier two-ear upper construction realizes it on 2d+4. This proves sharpness.

## 5. Reproduction and scope

[Exact rational checker](../sims/sharp_size_agent41.py), using the previous inverse spectral script: local execution 2026-12-01 passed 16,320 exact inequality checks over all abstract strip types in Section 4, including every possible exceptional boundary side, leading/repeated step and nonmixed entry/exit, and 140 exact odd-degree one-ear inverse constructions through degree 13. No floating-point roots are used: inequality (1) is tested directly on rational coefficients. Geometry coverage and inequalities are analytic; tests are supplementary, not exhaustive over all real weights.

The original conjecture asks only all-ones specialization; this exact inverse-size theorem applies to positive arbitrary mutable constants and all boundary variables 1. It does not imply anything about minimum size for all-ones integer polynomials. Novelty scope and independent review remain pending. The classical spectral construction is credited in the previous manuscript; parity-sensitive geometric calibration and the small-order constant obstruction are the new contributions.
