# Sharp numerator degree for arbitrary prescribed poles and rational Wronskian

Agent 70, 2026-12-12. Author-level companion to the verified original Hermoso–Alcázar disproof and the [explicit two-pole theorem](independent-review-agent70.md). This solves the previously open multi-pole degree problem over C and, in the real-rooted case below, R. The method is a new elementary allocation reduction to classical Schubert calculus and the generalized PRV theorem. No separate original-problem count; n=2 overlaps classical rational-function critical-point theory. Independent mathematical and external priority reviews pending.

## 1. Exact general theorem

Let n>=2, Q be a nonzero complex polynomial, and R be a nonzero complex rational function with P=Q^n R a polynomial. Among all n rational functions f_j=p_j/Q with each numerator coprime to Q, and W(f_1,...,f_n)=R, the minimum of max_j deg p_j equals

    D_min = n-1 + max(ceil(deg P/n), max_(Q(a)=0) ceil(ord_a P/(n-1))).       (1)

The maximum over an empty set is zero. In particular for R a nonzero constant and Q with distinct roots a_i of positive multiplicities r_i,

    D_min = n-1 + max(sum_i r_i, ceil(n max_i r_i/(n-1))).                   (2)

The coefficients of Q may be arbitrary complex numbers, and no generic-position condition on its distinct roots is imposed. If Q,R are real and P is real-rooted (including a nonzero constant), there is an optimizing real basis; thus (2) holds over R when all poles are real. Over arbitrary characteristic-zero fields the lower bound is valid, but rational-field existence is not asserted.

The proof below more generally characterizes possible ramification weights of a projective-line linear series, with arbitrary designated basepoint-free locations.

## 2. A linear-series realization lemma

Fix n>=2, M>=0, D=M+n-1. Let z_1,...,z_k be distinct points of CP^1, with nonnegative integer weights w_i summing to nM. Designate an arbitrary subset I of locations at which a basepoint is forbidden. There exists an n-dimensional space V of degree-D homogeneous binary forms (equivalently polynomials of degree at most D) with exact ramification weight w_i at z_i, zero ramification elsewhere, and no basepoint at the designated locations, **if and only if**

    w_i <= (n-1)M for every i in I.                                         (3)

Unlisted points automatically have no basepoint. The degree of the projective Wronskian is nM. A local increasing vanishing sequence a_0<...<a_(n-1), with 0<=a_j<=D, has weight sum_j(a_j-j); basepoint-free means a_0=0. Thus its associated partition lambda=(a_(n-1)-(n-1),...,a_0) fits the n by M rectangle and has size equal to the weight. The last part vanishes precisely when there is no basepoint. The necessary bound (3) follows.

For completeness, the order formula is elementary: use a basis with distinct local vanishing orders a_j. The leading coefficient of the Wronskian is the product of the leading basis coefficients times the Vandermonde product of the a_j, since derivative coefficients are falling factorials of degree 0,...,n-1 with leading coefficient 1. This is nonzero in characteristic zero; the order is sum a_j-n(n-1)/2. At infinity use the local sections y^D p_j(1/y). Equivalently a basis echeloned by polynomial degree gives deg W=sum deg p_j-n(n-1)/2, and the infinity weight is nM-deg W. Hence the total weight is nM, including infinity.

We need partitions lambda_i of sizes w_i fitting the rectangle, with last part zero for i in I, such that the top Schubert coefficient

    [s_(M^n)] product_i s_(lambda_i) > 0.                                   (4)

Here the brackets denote the coefficient in the ordinary Schur product. We prove (4) by an explicit construction, not a genericity assumption or numerical test.

### 2.1. n>=3: consecutive interval allocation and generalized PRV

Order the designated weights first in nonincreasing order; append the unrestricted weights arbitrarily. Zero weights can be omitted. Represent them as consecutive disjoint integer intervals J_i=[p_i,p_i+w_i) partitioning [0,nM). For each j=0,...,n-1, define

    v_(ij) = length( J_i intersect [jM,(j+1)M) ).

Each v_ij is an integer between 0 and M. Row sums are w_i and every column sum is M. A designated row always has a zero entry: if p_i>=M then its first entry is zero. If p_i=0, (3) gives its last entry zero. Otherwise 0<p_i<M and some earlier designated row has weight >=w_i, so w_i<=p_i<M; therefore p_i+w_i<2M<=(n-1)M, and again the last entry is zero. This argument works for every number of rows and every allowed weight, including ties. M=0 is trivial.

Sort each row v_i in descending order to get a partition lambda_i. Then each row is a Weyl-orbit permutation of its highest weight, the required last parts vanish, and sum_i v_i=(M,...,M). The generalized PRV theorem of Kumar and Mathieu implies that the irreducible GL_n module of highest weight (M,...,M) occurs in the tensor product of the irreducibles of highest weights lambda_i. The multi-factor form follows by induction: sort the cumulative sum of the first rows to get a dominant weight, which is an available constituent; apply two-factor PRV after a common permutation to its orbit representative and the next row. This is exactly (4) by the character identity. One can equivalently apply the semisimple SL_n formulation to the zero sum of the projected rows; the total GL_n central weight nM fixes the determinant character det^M.

### 2.2. n=2: Pieri, including unrestricted points

The preceding zero-coordinate allocation is not valid for n=2 (a small interval could cross the column boundary). Instead each designated weight w_i<=M has partition (w_i,0). Put W0=sum_(i in I) w_i. Fill the first W0 boxes of the two-row M-column rectangle in row-major order, with w_i consecutive copies of label i, in any fixed order of the designated locations. The occupied shape is mu=(min(W0,M), max(0,W0-M)). Rows are weakly increasing; whenever two boxes lie in the same column their positions differ by M, so their labels cannot coincide (each block has length <=M) and the upper label is smaller. Thus the filling is semistandard. Successive label sets are horizontal strips, and Pieri gives a constituent V_mu of the tensor product of the designated row modules. The empty designated product gives mu=(0,0).

Allocate the remaining unrestricted weights as consecutive intervals among the two residual row capacities M-mu_1 and M-mu_2. The resulting unrestricted vectors have nonnegative entries <=M, correct row sums and aggregate (M-mu_1,M-mu_2). Sort each to form lambda_i. By generalized PRV applied to V_mu and these modules, the full tensor product contains det^M, proving (4). In the all-designated case this is simply the usual Pieri horizontal-strip proof for the complete two-row rectangle.

### 2.3. Fixed points, exact weights, no unintended basepoints

The standard Grassmannian Schubert class formula identifies the product in (4) with a positive multiple of the point class in Gr(n,C[t]_(<=D)), dimension nM. Partitions fit the n-row M-column rectangle; Schur terms outside it vanish in the cohomology presentation. Hence for generic independent complete flags the corresponding Schubert varieties meet (in particular the intersection number is positive). This also ensures nonemptiness at ANY prescribed flags: approximate them by generic flags, choose points in the intersections, take a convergent subsequence in the compact complex Grassmannian, and use closedness of the rank conditions.

At z_i choose the vanishing-order flag (its j-dimensional subspace consists of forms vanishing to order at least D+1-j). The Schubert condition lambda_i means actual ramification partition componentwise >=lambda_i. At infinity the flag uses y^D p(1/y). Since all prescribed sizes sum to nM and the actual total weight is exactly nM, every partition equals its required partition, and no other positive ramification occurs. In particular the specified last parts are exactly zero, not merely lower-bounded by zero; there are no unwanted basepoints at the designated or unlisted points. This proves the lemma including for arbitrary fixed positions.

## 3. Application to rational functions

For f_j=p_j/Q with coprime numerators, the Leibniz triangular determinant gives W(p_j)=Q^n W(f_j)=P. Any such space V has dimension n because its Wronskian is nonzero. Put M=max_j deg p_j-(n-1). The degree formula bounds deg P<=nM; at each root a of Q the space has no basepoint, so ord_a P<=(n-1)M. This gives the lower bound in (1).

Conversely take M equal to the maximum in (1), and D=M+n-1. At all roots of P prescribe their multiplicities as weights; include the roots of Q not among them with weight zero, designating every root of Q as basepoint-free. At infinity prescribe the remaining weight nM-deg P, with no restriction on basepoints there. Conditions of the lemma are satisfied, so it produces V with polynomial Wronskian cP for some c!=0. At each root a of Q the evaluation map V->C is not identically zero; its kernel is a proper hyperplane. A finite union of proper linear subspaces over an infinite field cannot cover V. Choose n independent basis vectors outside all these kernels, successively avoiding the span of those already chosen. Each p_j is then coprime to Q. Multiply one vector by 1/c to get exactly P and hence exactly R. No degree increases. Optimality follows. For constant R, deg P=n deg Q and ord_a P=n ord_a Q, yielding (2). For M=0 take the standard monomial basis; the above scaling and generic change of basis still work.

If Q,R are real and P is real-rooted, the theorem of Mukhin–Tarasov–Varchenko says that any complex polynomial space whose Wronskian has only real roots has a real polynomial basis. Apply it to V, then choose a real basis outside the finite collection of kernels of evaluation at roots of Q (nonreal evaluation kernels are real proper linear subspaces as well). The Wronskian scalar c is real and nonzero. If P is constant, V is the full polynomial space of degree <=n-1, so a real basis is immediate without MTV. Thus the stated real-field conclusion holds.

In particular, if *every* listed ramification location is designated, condition (3) plus total weight nM is necessary and sufficient for a basepoint-free projective linear series with the exact prescribed weights. For the minimal degree in the case P nonconstant and all finite roots designated, the infinity weight also satisfies (3), since M<=deg P. This gives a basepoint-free realization on the entire projective line, not just at the finite poles.

## 4. Explicit sharp three-pole witness

Let q=t(t-1)(t+1), n=3, and define

    A=2t^3+t, B=5t^4+10t^2+1, C=t^5;
    f_1=(A+B)/q, f_2=B/q, f_3=(C+B)/q.

Direct determinant expansion gives W(A,B,C)=20q^3 and W(A+B,B,C+B)=20q^3. At -1,0,1 the denominator roots are simple; the three numerators have values (13,1,19), (16,1,16), (15,1,17), respectively. Thus every rational function has exactly all three simple poles and W(f_1,f_2,f_3)=20 on the common domain. Formula (2) gives D_min=5, attained by this explicit witness.

[Lean certificate](../sims/Multipole70.lean) checks actual list-indexed allocation row and column sums by telescoping, integer overlap symmetry and bounds, zero-coordinate lemma for all n>=3, exact two-row column strictness, coefficientwise derivatives, all pole data, universal polynomial and cleared rational Wronskian identities. Local Lean 4.36.0-rc2 with --error=hasSorry exited 0, fourteen axiom reports, each containing only standard axioms (propext, Quot.sound, and Classical.choice where applicable). The Schubert calculus, PRV, MTV and real/complex determinant interpretation remain written mathematics; the general geometric theorem is not claimed fully formalized.

## 5. References and priority scope

- Generalized PRV: S. Kumar (1988), O. Mathieu (1989), as stated and extended to multiple tensor factors in I. Dimitrov and M. Roth, *Cup products of line bundles on homogeneous varieties and generalized PRV components of multiplicity one*, Algebra & Number Theory 11 (2017), 767–815, section 2.3, p.774, [DOI](https://doi.org/10.2140/ant.2017.11.767), [indexed theorem text](https://msp.org/ant/2017/11-4/ant-v11-n4-p01-s.pdf#page=9).
- Grassmannian Schubert calculus and osculating flags: standard Pieri and Littlewood–Richardson class product; see E. Mukhin, V. Tarasov, A. Varchenko, [Schubert calculus and representations of general linear group](https://arxiv.org/abs/0711.4079) (2007); Wronskian order formula also in [Orbits of Linear Series on the Projective Line](https://academic.oup.com/imrn/article/2024/17/12343/7725886), Proposition 3.1.
- Real-rooted Wronskian theorem: E. Mukhin, V. Tarasov, A. Varchenko, [The B. and M. Shapiro conjecture in real algebraic geometry and the Bethe ansatz](https://annals.math.princeton.edu/2009/170-2/p11), Annals of Mathematics 170 (2009), 863–881; [preprint](https://arxiv.org/abs/math/0512299).
- n=2 antecedent: I. Scherbak, [Rational functions with prescribed critical points](https://arxiv.org/abs/math/0205168), GAFA 12 (2002), 1365–1380, counts generic critical-point configurations by SL_2 multiplicities. The two-row existence argument is classical in substance.

These are cited established theorems, not claimed new. The compact interval allocation reduction gives the arbitrary-denominator sharp-degree formula, extending A70/A116's explicit two-pole theorem. The scoped literature search for prescribed basepoint-free ramification and minimal rational-Wronskian degree identified the general Schubert framework and n=2 antecedent, but did not establish independent priority of the exact all-n formula. Mark as an author-level companion and seek review; no extra original-problem count.
