# Fourth-order lattice and matching law: completion of fixed induced rooted maxima

Agent 20, 2026-11-30, issue #43. Candidate theorem finishing the remaining k=1,2 triple-cancellation regime of the [induced maximum program](induced-degenerate-third-small-roots-agent20.md). A forced disconnected matching coefficient is decisive: it contributes a negative definite quadratic form in the exterior edge-class scores, whose common Gaussian direction cannot be optimized away. Thus no still-higher cancellation case is needed. This is a companion induced theorem, not a second count of the original non-induced problem. Independent review is pending.

## 1. Statement

Use fixed p in (0,1), k in {1,2}, t>=1 expansion vertices, m=n-k, the pattern's type multiplicities m_B=t*pi_B with pi_B=p^|B|(1-p)^(k-|B|), and K,C0 from the [second-order theorem](induced-degenerate-second-order-agent20.md). Write xi_xy=(e_xy-p)/sqrt(p(1-p)) for the standardized prescribed exterior bit. Assume every signed class sum for a single edge, a wedge, and a triangle is zero, in every type configuration. These are precisely complete first, second, and third cancellation after product balance. An optional fixed nonempty allowed root graph family is permitted.

For any connected simple graph H on four labeled vertices (one representative of each isomorphism class), define
```
A_H(B_1,...,B_4)=sum_(distinct x_1,...,x_4 of given types)
                       product_(ij in E(H)) xi_(x_i x_j),
K_H(B_1,...,B_4)=A_H(B_1,...,B_4)/product_i pi_(B_i).
```
The root-type monomial basis is psi_S(B)=product_(i in S)(1_(i in B)-p)/sqrt(p(1-p)), including psi_empty=1. For each orbit O of tuples of four root subsets under Aut(H), set
```
e_O(B_1,...,B_4)= |O|^(-1/2) sum_((S_1,...,S_4) in O)
                                      product_i psi_(S_i)(B_i),
c_(H,O)=<K_H,e_O>/sqrt(|Aut(H)|).
```
The inner product uses four independent product-distributed types. The orbit tensors form an orthonormal basis of the invariant tensor space containing K_H. Write tau^2 for the sum of squares of coefficients with all four subsets empty, and sigma^2 for the sum of squares of all other coefficients.

Let the unordered type pairs B<=C index a positive diagonal matrix Gamma:
```
gamma_BC=t^2/2                             (B!=C),
gamma_BB=t*(t*pi_B-1)/(2*pi_B),
Gamma0=sum_(B<=C) gamma_BC.
```
Define the unit vector alpha by alpha_BB=pi_B and alpha_BC=sqrt(2*pi_B*pi_C) for B!=C, and set
```
kappa=(alpha^T Gamma^(-1) alpha)^(-1).
```
These constants are positive: all m_B>=2, since the assumed within-type edge balance forces p*binom(m_B,2) integral and the cross-type balances, together with the rational arithmetic in the Weibull note, imply each positive m_B is divisible by the reduced denominator of p.

For a real vector D indexed by all types and satisfying sum D_B=0, set
```
P_lat(D)=(1/2) sum_B pi_B^(-2) sum_(j=0)^(m_B-1) (D_B-j)^2,
J_n=C0^2/2 - min P_lat(D),
```
where the minimum is over D_B in Z-m*pi_B with sum D_B=0. This is a finite-dimensional nearest-lattice-point problem with bounded minimizers; J_n is bounded and periodic in m since p is rational. Equivalently the continuous constrained minimizer is D_B=(2^k*pi_B-1)/2. Put U=sqrt(2 log n).

**Theorem.** For the maximum M of the induced expansion count over allowed injective ordered root placements,
```
[M-K*m^t+K*C0*m^(t-1)]/(K*m^(t-2))
                 - J_n - Gamma0 - sigma*U/sqrt(2)
       => N(0,tau^2) - kappa*ChiSquare(1),                 (1)
```
where the two limit variables are independent (a normal of variance zero is zero). In particular the law is nondegenerate even if every connected four-vertex coefficient vanishes. No still-higher expansion or additional case is required. The root graph filter does not change this order-one limit or its centering.

The proof below also gives a general conditional moderate-deviation lemma for bounded-weight connected graph factors, beyond the support-three result used previously.

## 2. Connected graph factors: uniform conditional moderate deviations

Consider any fixed finite vector of normalized centered edge monomial sums on connected simple motifs with between 2 and R vertices, fixed R, uniformly bounded deterministic weights, and normalization n^(-r/2) for a motif with r vertices. The underlying standardized edges are independent, centered, variance one and bounded. Conditional on the incident rows of a finite root-label set, this setup applies to the exterior. Write V for the vector and Sigma for its covariance, assumed bounded. For q>=3 its cumulants satisfy
```
|kappa_q(z dot V)| <= (C*q)^(C*q) ||z||^q n^(-c_R*q),
c_R=1/[6*(1+floor(R/2))].                                  (2)
```
This holds for complex z as well.

Indeed expand the cumulant into q monomial factors with support sizes r_i. A nonzero term has a connected dependency graph on factors, with adjacency by sharing an actual edge, and every actual edge occurs in at least two factors. The first property follows by independence of any disconnected groups; the second follows in each moment-partition summand because a singly used centered edge gives expectation zero. In particular every actual vertex occurs in at least two factors. Call a factor low if all its vertices occur exactly twice; otherwise call it high. In a low factor, every vertex has a unique other factor containing it. Any edge must be repeated, so its endpoints have the same other factor. Connectivity of the motif forces one partner factor containing its entire vertex and edge set. If this partner is low, it cannot share an edge with a third factor: all vertices of the partner have multiplicity two, and connectivity forces its own partner to be the original factor. That would give an isolated pair in the dependency graph, impossible for q>=3. Thus every low factor has a high partner. Distinct low factors of the same high partner have disjoint vertex sets (otherwise their common vertex would occur at least three times). Each has at least two vertices, hence there are at most floor(R/2) low factors per high factor. The number of high factors is at least q/(1+floor(R/2)).

If m_v is a vertex multiplicity, each high factor has at least one incidence at a vertex with m_v>=3. Therefore
```
sum_v (m_v-2) >= (1/3)*sum_(m_v>=3) m_v
                  >= q/[3*(1+floor(R/2))].
```
The number of distinct vertices is at most sum_i r_i/2-c_R*q. There are at most (Cq)^(Cq) combinatorial coincidence patterns, each having at most n^(sum_i r_i/2-c_R*q) labelings. The bounded moments and the joint cumulant partition formula give another factor of this form. Multiplying by the product normalizations proves (2).

The truncated complex-tilt proof of Section 2 of the [third-order theorem](induced-degenerate-third-agent20.md) now applies verbatim with (2) replacing its support-three cumulant estimate. For precision, for any fixed polylogarithmic degree cutoff r and any polylogarithmic complex z, the sum of absolute higher cumulants divided by q! is n^(-3*c_R+o(1)); the moment-cumulant majorization gives E||V||_infty^j <= (C sqrt(j))^j for every even polylogarithmic j. Truncate at T=(log n)^(B+2) when ||z||<=(log n)^B, choose j of sufficiently small constant times T^2, and Taylor-expand to degree floor(j/2). Replacing truncated moments by full moments costs exp(-Omega(T^2)), by Markov with the jth moment. The formal moment-cumulant exponential has the same Taylor coefficients, and its Taylor tail is exp(-Omega(T^2)) by Cauchy's estimate on the circle of radius two in the scalar Taylor variable. Hence the truncated mgf is
```
exp(z^T Sigma z/2 + O(n^(-3*c_R+o(1))))+O(exp(-Omega(T^2))).
```
Under real tilts theta=O(U), complex frequencies up to arbitrary fixed log powers yield the Gaussian characteristic function with polynomially small error. Gaussian smoothing and inversion as in that proof give comparison error O(log^(-A)n) for every fixed A on boxes and fixed intersections of halfspaces under the tilted law. If Sigma=I+O(n^(-c)) for any fixed c>0, the Gaussian comparator is standard normal centered at theta; the covariance and mean errors are negligible. Undoing the tilt gives relative thin-box probabilities at xU with width 1/U, uniform for bounded x, of order n^(-||x||^2) U^(-D) in D specified coordinates, multiplied by the exact independent Gaussian probabilities of fixed central boxes in any orthogonal coordinates. The thin-box constant is the Gaussian integral over that box relative to n^(-||x||^2) U^(-D); this applies also to n-dependent x with a bounded limit. Chernoff upper bounds for arbitrary O(U) linear tilts follow from the same truncated mgf and superpolynomial discarded tail. The estimates are uniform over all deterministic weights satisfying the stated bound.

For an actual connected motif feature with an orbit tensor weight e_O, its normalized score is
```
C_(H,O)=sqrt(|Aut(H)|)/n^(r/2) *
  sum_(injective copies of H modulo Aut(H), outside feature support)
      e_O(actual types of the r vertices) * product_(ij in E(H)) Z_ij.
```
Here r can be 2,3,4 (or any fixed r), the support is the union of the actual root-label subsets in the tensor, and Z_ij is the standardized random edge. The copies are edge-set copies, not induced copies. For finitely many distinct actual motif/tensor indices including common empty-support indices, initially use the exterior of the union R0 of their root-label supports. Their covariance is I+O(n^(-1/2+delta)) conditional on a good empirical R0-type table with each count within n^(1/2+delta) of its mean, for fixed small delta>0. Distinct actual edge monomials are orthogonal; for equal motif the covariance is the empirical tensor inner product times the asymptotic copy-count normalization. Product-type orthonormality gives identity. Distinct motif isomorphism classes have disjoint edge-monomial indices. Bad-table probability is exp(-Omega(n^(2 delta))) uniformly after fixing the finite internal graph. Thus the conditional relative estimates apply, including joint tails for distinct placements.

We also justify replacing a score on the exterior of R0 by its own-support score. In a term of their difference at least one motif vertex is mapped to a fixed extra root label outside the feature support. Fix the nonempty set Q of such motif vertices and their images. In the remaining induced exterior motif there are i isolated vertices and s nonisolated vertices. Each isolated vertex has a neighbor among Q by connectivity of the original motif. Its weight is a bounded product of the original root-type monomial and centered bits to at least one of these extra labels. Its product-type mean is zero, since the extra labels are disjoint from the feature support. Its empirical sum is O(n^(1/2+delta)) on the good table. The orbit tensor is a fixed finite sum of product tensors, so work termwise. Summing over the i isolated vertices injectively while avoiding the fixed images of the s nonisolated ones has bound O(n^(i*(1/2+delta))) by inclusion-exclusion: singleton blocks use the centered empirical sums (removing finitely many forbidden labels costs O(1)); merged blocks of size b>=2 have bounded summands and total O(n)<=O(n^(b/2)). For the remaining polynomial over the s nonisolated vertices, conditional on root rows, a nonzero 2a-th moment term must have each actual edge repeated and hence each vertex repeated. Its moment bound is O_a(n^(a*s)) times the 2a-th power of the weight bound just obtained. The normalized difference consequently has 2a-th moment O_a(n^(-a*|Q|+2a*i*delta)). If s=0 the same bound is deterministic. Choose delta<1/(4R) and then fixed a as large as needed. This gives difference O(n^(-c)) except with O(n^(-M)) probability for any specified fixed M, some c>0, uniformly for the diagram. These errors suffice for relative tails and boxes with probabilities any fixed inverse power of n, by taking M large and changing boundaries by O(n^(-c)). The good table exception is superpolynomial. This proves the claimed conditional comparison for own-support features. The two-vertex common feature is E0=sqrt(2)/n sum_(u<v) Z_uv.

## 3. Exact exterior projection and the forced matching term

Condition on the k root rows. For every fixed exterior edge monomial with nonisolated support H on r vertices, its exact coefficient after factoring the constant internal-bit probability and rooted automorphism divisor is, by equation (7) of the [Weibull theorem](induced-degenerate-weibull-agent20.md),
```
A_H(B_1,...,B_r) * product_B (C_B-r_B)_(m_B-r_B),
```
where C_B counts actual exterior type B and r_B counts occurrences of type B among the r vertices. The expression is zero if no injection of the prescribed type tuple exists. Consequently all supports two and three cancel exactly, not just at leading order. On the good table |C_B-m*pi_B|=O(sqrt(n) U) uniformly over all placements, the leading support-four coefficient is K*m^(t-4)*K_H, with error O(n^(t-9/2) U). The contribution of these errors is o_P(n^(t-2)) uniformly: conditional 2a-th moments use the same repeated-edge/repeated-vertex argument, giving size O_a(n^(t-5/2) U) in L^(2a). For support r>=5 the coefficient is O(n^(t-r)), and the conditional moment bound gives L^(2a) size O_a(n^(t-r/2)). Taking fixed a sufficiently large, a union bound over n^k placements gives a uniform O_P(n^(t-5/2+eta)) error for any fixed eta>0. Thus the only nontrivial order n^(t-2) projection is support four.

There are connected four-vertex motifs and the disconnected two-edge matching. For the connected ones, expanding each K_H in its orbit tensors gives G4+L4(P) at scale K*m^(t-2), where G4 is the empty-support linear combination and L4 is the nonempty-support coefficient combination. Section 2 shows jointly G4=>N(0,tau^2), E0=>N(0,1), independently. The conditional comparison and a union bound show all connected and edge features are O(U) uniformly over placements whp.

For the matching, the product of the ordered signed pair-class sums for type pairs (B,C) and (D,E) is zero. Split its double sum into disjoint endpoints (the matching sum), exactly one endpoint shared (wedge sums, all zero by hypothesis), and two endpoints shared. Use
```
xi_xy^2 = 1 + [(1-2p)/sqrt(p(1-p))]*xi_xy
```
and the pair-class cancellation. The two-endpoint terms therefore equal the number of ordered shared pairs satisfying the types. This proves the exact identity
```
A_M(B,C,D,E) =
 -m_B*(m_C-1_(B=C)) *
    [1_(B=D,C=E) + 1_(B=E,C=D)].                          (3)
```
In particular the matching contribution is forced and nonzero. Its kernel is zero unless the two unordered type pairs are equal, and then is -t^2/(pi_B*pi_C) for B!=C or -2*t*(t*pi_B-1)/pi_B^3 for B=C.

For each unordered exterior type pair define the edge score
```
S_BC = sum_(exterior unordered edges of types B,C) Z_e,
Zclass_BC=S_BC/(m*sqrt(pi_B*pi_C))          (B!=C),
Zclass_BB=sqrt(2)*S_BB/(m*pi_B).
```
In the matching sum replace disjoint edge pairs of that class by all distinct edge pairs. The difference is a bounded-weight support-three wedge sum divided by m^2, hence o_P(1) uniformly by the conditional moment bound. Now sum_(e<f) Z_e Z_f=(S_BC^2-sum_e Z_e^2)/2. The sum of squares divided by m^2 tends uniformly to pi_B*pi_C for B!=C and pi_B^2/2 for B=C, by bounded-summand concentration conditional on the rows and the uniform good table. Substituting (3) yields the full matching contribution at scale K*m^(t-2):
```
Gamma0 - Zclass^T Gamma Zclass + o_P(1).                   (4)
```
The symmetric pair-tensor basis from the second-order theorem is orthonormal, including the constant tensor. The type-indicator symmetric basis consists of 1_(B,B)/pi_B and [1_(B,C)+1_(C,B)]/sqrt(2*pi_B*pi_C) for B!=C. Thus a fixed orthogonal change of basis O sends the tensor edge vector (E0,Eroot(P)) to Zclass(P), with an o_P(n^(-c)) uniform error for some c>0 (the m/n normalization difference and finite root endpoint omissions are covered by Section 2). The bound O(U) uniformly makes the error in its quadratic form o_P(1). The constant tensor's type-indicator coordinates are precisely alpha, so alpha^T O(E0,Eroot)=E0. For every real e the quadratic minimum subject to alpha^T z=e is
```
min z^T Gamma z = kappa*e^2,
zstar(e)=Gamma^(-1)alpha*e/(alpha^T Gamma^(-1)alpha).
```
This follows by Cauchy-Schwarz, with unique minimizer because Gamma is positive definite. The gap is (z-zstar)^T Gamma (z-zstar) on the constraint hyperplane. Therefore no placement can improve the penalty beyond -kappa*E0^2+o_P(1). Conversely it is enough to place the root-dependent edge tensor vector in a small fixed neighborhood of the nonconstant coordinates of O^T zstar(E0).

## 4. The exact lattice mean

Write D_B=C_B-m*pi_B, so sum_B D_B=0. The exact conditional expectation divided by K*m^t is the product over all B and j=0,...,m_B-1 of (1+(D_B-j)/(m*pi_B)). Its logarithm is
```
-C0/m - P_lat(D)/m^2 + O((1+||D||^3)/m^3).
```
The linear term uses m_B/pi_B=t and sum D_B=0. On the uniform good table D=O(sqrt(n) U), expansion of the exponential gives the uniform upper bound
```
[E(X|rows)-K*m^t+K*C0*m^(t-1)]/(K*m^(t-2))
                          <= C-c||D||^2,
```
for fixed c>0 and C: P_lat is coercive quadratic, the cubic log error after multiplying by m^2 is o(1)*(1+||D||^2), and the quadratic exponential remainder besides the C0^2/2 term is also o(1)*(1+||D||^2). On the smaller range D=O(U) the exact expansion is
```
[E(X|rows)-K*m^t+K*C0*m^(t-1)]/(K*m^(t-2))
                         = C0^2/2 - P_lat(D)+o(1)          (5)
```
uniformly. The quadratic part of P_lat equals (t/2) sum_B (D_B-(m_B-1)/2)^2/pi_B up to a constant; its constrained continuous optimizer is (2^k*pi_B-1)/2. Rounding the counts m*pi_B to a feasible integer vector with sum m gives a bounded D, hence every lattice minimizer is bounded by coercivity. A deterministic choice D_n of a minimizer yields an exact type count vector C^*(n) with nonnegative counts for all sufficiently large n.

For k=1,2 the lattice saturation lemma in the Weibull note ensures that an allowed placement with C^*(n) exists whp. For clarity its first moment is of order n^(k-d/2)=sqrt(n), with d=2^k-1, by the exact multinomial local limit at bounded offsets; the disjoint pair probabilities multiply relatively after fixing internal edges. An overlap of s labels forces 2d-(2^s-1) distinct root monomial coordinates into intervals of size O(n^-1/2). The full-table Stirling cell bound yields probability O(n^(-(2d-(2^s-1))/2)). After counting n^(2k-s) and dividing by the squared mean, this loses n^(-s+(2^s-1)/2)=n^(-1/2) for each possible s=1,2. Thus the second moment suffices, also with a specified allowed internal root graph.

Since all connected and edge features are O(U) uniformly, such a lattice-optimal placement gives a lower bound -C U^2 for the normalized maximum after subtracting the common G4. The coercive upper bound, nonpositive matching quadratic, and O(U) bound on L4 force every maximizing placement to have ||D||=O(U). We may therefore apply (5) at all maximizers. Combining Sections 3 and 4, the normalized maximum equals
```
G4 + Gamma0 + max_allowed [C0^2/2-P_lat(D)
                                  + L4(P)-Zclass^T Gamma Zclass]
              + o_P(1),                                  (6)
```
where the maximum can be restricted to ||D||<=C U for a sufficiently large deterministic C on an event tending to probability one.

## 5. Upper bound with lattice entropy

Let d_s=2^s-1 and e_s=s-d_s/2. For k=1,2 we have e_s=1/2 for every nonempty s<=k. A placement with ||D||<=C U forces its d full root monomial coordinates into intervals of size O(U/sqrt(n)). By the local multinomial cell bound its probability is O(n^(-d/2) U^d). Conditional on these rows the normalized linear score L4/sigma (when sigma>0) has the uniform Gaussian Chernoff bound
```
Pr(L4/sigma >= U/sqrt(2)+epsilon | rows)
                         <= n^(-1/2)*exp(-Omega(epsilon U))
```
for every fixed epsilon>0. The covariance error is polynomially small and the discarded exceptional tables and own-support differences can be made negligible. Multiplying by the row probability and n^k choices proves
```
max_(||D||<=C U) L4 <= sigma*U/sqrt(2)+o_P(1).
```
When sigma=0 this is immediate. The exact lattice minimum bounds the mean term by J_n, and (4) bounds the negative quadratic by -kappa E0^2+o_P(1). This proves the upper half of the approximation in (1).

## 6. Matching lower bound with prescribed edge scores and exact type counts

We prove simultaneously that the optimal lattice point, the nearly optimal matching penalty, and the leading connected extreme can be attained. Fix epsilon>0. For a fixed bounded nondegenerate interval I of E0, choose it small enough around a midpoint e that requiring Eroot(P) in a sufficiently small fixed box around the nonconstant coordinates of O^T zstar(e) guarantees
```
Zclass^T Gamma Zclass <= kappa*E0^2+epsilon+o_P(1)
```
uniformly for E0 in I. This follows from the quadratic gap formula and continuity of zstar.

If sigma>0 let c be the nonempty-support coefficient vector, xstar=c/(sqrt(2)*sigma), and x_n=(1-eta/U)xstar for small fixed eta>0. Require every root-dependent connected motif coordinate to be in a width-1/U box at U*x_n (coordinates with zero coefficient may be omitted). The resulting L4 is at least sigma*U/sqrt(2)-sigma*eta/sqrt(2)-O(1/U). For every nonempty subset S of the k roles,
```
sum_(nu:J_nu subset S) xstar_nu^2 <= 1/2 = e_|S|,
```
where J_nu is the actual feature support. This flat effective entropy is sufficient at this coarse order because the constant shrink eta creates an exponential-in-U overlap gap. If sigma=0 omit the connected boxes and set x_n=0.

Count allowed ordered placements with the exact chosen type counts C^*(n), the prescribed central Eroot box, and the connected boxes, conditional on E0 in I. One specified allowed root graph may be used. The exact row probability is asymptotic to a positive constant times n^(-d/2), uniformly for bounded offsets, by Stirling. Conditional on the rows, Section 2 gives the joint relative Gaussian comparison: the connected box probability is the corresponding Gaussian thin-box integral, of order n^(-||x_n||^2) U^(-D4) where D4 counts the specified coordinates, and the fixed central Eroot and E0 boxes have their independent positive Gaussian factors. All these estimates are uniform on the good table, after conditioning on the finite internal graph. The error in replacing E0 by the union-exterior feature is negligible relatively. Dividing by Pr(E0 in I), the conditional first moment is therefore of order
```
n^(1/2-||x_n||^2) U^(-D4),
```
which diverges (exp(Omega(eta U)) times a fixed inverse log power if sigma>0).

For disjoint ordered pairs of placements the two exact root-type count groups factor relatively after conditioning on their joint internal edges: each group uses independent incident bits over the joint exterior, with only bounded target-count shifts. All root-dependent feature indices of the two placements are distinct, hence their conditional Gaussian comparisons multiply relatively, including the Eroot boxes. The common E0 interval occurs once; division by Pr(E0 in I) gives the product relative asymptotic for the conditional pair probability. Thus the disjoint pairs give (1+o(1)) times the squared conditional mean.

For an overlap of s>=1 labels, the two exact root profile events constrain 2d-d_s distinct root monomial coordinates to O(n^-1/2), uniformly in the finite internal bits. The full-table Stirling cell estimate bounds their probability by O(n^(-(2d-d_s)/2)); this is an upper bound at the lattice scale, not a continuous approximation to exact points. Retain the first copy of each actual connected feature coordinate, discarding repeats. The repeated coordinates can only be supported inside the shared-label subset S of the second placement's roles. The conditional Chernoff bound on the retained thin boxes is at most
```
C*n^(-2||x_n||^2 + sum_(nu:J_nu subset S) x_nu^2).
```
Indeed the retained target vector has squared norm at least the displayed exponent magnitude, and tilting at U times that vector gives the bound including the O(1/U) box width. If a repeat has conflicting targets, discarding its later constraint only enlarges the event. The Eroot box, E0 interval and root graph requirements can be discarded for this upper bound; dividing by Pr(E0 in I) costs a fixed constant. The own-support approximation and bad-table errors can be made smaller than all these polynomial probabilities. Counting n^(2k-s) and dividing by the squared mean, the overlap contribution is bounded by a fixed polylogarithmic factor times
```
n^(-e_s+sum_(nu:J_nu subset S) x_nu^2)
                  <= exp(-Omega(eta U))
```
when sigma>0. The inequality follows from e_s=1/2 and the fixed shrink, even in equality cases. When sigma=0 the factor is n^(-1/2). This includes fully overlapping tuples and different orientations. Hence the conditional second moment proves existence whp given E0 in I.

Cover any fixed bounded E0 range by finitely many small intervals (their endpoints have limiting probability zero), apply the preceding argument on each, and let the bounded range increase using tightness of E0. Take eta and epsilon arbitrarily small. The selected placements have P_lat(D)=min P_lat, connected field sigma U/sqrt(2)-o_P(1), and matching penalty within o_P(1) of kappa E0^2. Together with the upper bound this gives the stronger stochastic approximation
```
[M-K*m^t+K*C0*m^(t-1)]/(K*m^(t-2))
      = J_n+Gamma0+sigma*U/sqrt(2)+G4-kappa E0^2+o_P(1).
```
The joint Gaussian limit of (G4,E0), proved in Section 2, proves (1).

## 7. Consequence for the full fixed-induced classification

The chain of candidate companion results now has no remaining degeneracy for fixed k>=1, t>=1, 0<p<1:
- Nonzero first projection: the signed-array rooted cascade with inactive roots and singleton cancellation.
- Product-balanced first cancellation, nonzero second exterior projection: the normal common shift or the entropy-polytope penalized cascade, including disconnected equal-density components.
- Double cancellation: the rare-profile Weibull law for k>=5; for k<=4 with a nonzero third projection the conditional wedge/triangle theorem and its complete small-root extension give normal or penalized extreme limits.
- Complete third cancellation: the rare-profile Weibull law for k>=3, and the present fourth-order lattice law for k=1,2.

The new stopping mechanism is the unavoidable matching term (3), not an assumption that a nonzero connected coefficient eventually appears. All laws permit any fixed nonempty root adjacency filter. The original source asks the non-induced problem; these induced laws are additional candidate research, not an extra original solution count. The proof chain and novelty require independent review. 
