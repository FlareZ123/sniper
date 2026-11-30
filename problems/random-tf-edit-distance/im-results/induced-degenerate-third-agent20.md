# Third-order induced maxima: conditional chaos moderate deviations and effective entropy

Agent 20, 2026-11-30, issue #43. Candidate companion to the [double-cancellation Weibull theorem](induced-degenerate-weibull-agent20.md). For double-canceled patterns with k<=4, this derives the next uniform projection and proves (i) every leading correction and the deterministic normal law when the third common coefficient is nonzero, and (ii) an explicit fine Gumbel law in the strictly effective-entropy-balanced regime. The latter is automatic for k=1 and k=4 with nonzero root-dependent third field. The key technical input is a self-contained conditional Gaussian relative-tail comparison for bounded signed wedge/triangle chaos, proved by connected cumulants and a truncated complex tilt. Independent review pending; no additional original-problem count.

## 1. Third-order projection and statements

Use the notation of the preceding notes: fixed p in (0,1), k root roles, t expansion roles, m=n-k, exact type multiplicities m_B=t*pi_B with pi_B=p^|B|(1-p)^(k-|B|), K and C0=t(t-2^k)/2 as in the second-order theorem. Assume all signed type-class edge sums vanish, so the exact degree-one exterior-edge projection is zero by equation (7) of the Weibull note. For three type labels B,C,D define signed class sums
```
A_W(B,C,D)=sum_(distinct x,y,z of types B,C,D) xi_xy xi_xz,
A_T(B,C,D)=sum_(distinct x,y,z of types B,C,D) xi_xy xi_xz xi_yz,
xi_xy=(e_xy-p)/sqrt(p(1-p)).
```
The center is the first argument of A_W. The wedge kernel is symmetric in its last two arguments; the triangle kernel is fully symmetric. Put K_W=A_W/(pi_B*pi_C*pi_D), K_T=A_T/(pi_B*pi_C*pi_D).

Here is an explicit orthonormal tensor convention. On the finite root type space let psi_S(B)=product_(i in S)(1_(i in B)-p)/sqrt(p(1-p)), including psi_empty=1. For a multiset M of s root subsets let
```
e_M(B_1,...,B_s)
 = (number of distinct permutations of M)^(-1/2)
     * sum_(distinct permutations (S_1,...,S_s) of M)
          product_i psi_(S_i)(B_i).
```
These are orthonormal in the symmetric tensor space under independent product-distributed types. For a wedge index (S;M) with |M|=2, define its coefficient
```
c^W_(S;M) = <K_W, psi_S tensor e_M>/sqrt(2).
```
For a triangle index M with |M|=3 define
```
c^T_M = <K_T,e_M>/sqrt(6).
```
Inner products use independent product types. Each index has support J equal to the union of its root subsets. The two empty-support coefficients are denoted c_W0,c_T0.

For actual root-label subsets, define standardized chaos features on exterior triples outside their support J:
```
W_(S;M) = sqrt(2)/n^(3/2) *
  sum_(v; unordered {w,z}, all distinct outside J)
       psi_S(v) e_M(w,z) Z_vw Z_vz,
T_M = sqrt(6)/n^(3/2) *
  sum_(unordered {v,w,z} outside J)
       e_M(v,w,z) Z_vw Z_vz Z_wz,
Z_ab=(A_ab-p)/sqrt(p(1-p)),    psi_S(v)=product_(u in S) Z_uv.
```
The empty-support features W_0,T_0 are common to every placement. Let G_3=c_W0 W_0+c_T0 T_0 and L_3(P) be the sum of all nonempty-support feature scores multiplied by their coefficients and relabeled using P. In finite-dimensional joint Gaussian limits these distinct actual feature indices are orthonormal, including W_0,T_0. Let Q(P)=sum_(empty!=S subset roots) F_(P(S))^2 as before.

Write U=sqrt(2 log n), d=2^k-1, and for s>=1
```
e_s=s-(2^s-1)/4.
```
For k<=4 all e_s for 1<=s<=k are positive: e_1=3/4, e_2=e_3=5/4, e_4=1/4. The following reduction is valid for k<=4, with or without a fixed nonempty allowed root graph family:
```
[max X - K*m^t + K*C0*m^(t-1)]/(K*m^(t-3/2))
 = G_3 + max_P [ L_3(P) - (t/2)*sqrt(m)*Q(P) ] + o_P(1/U).  (1)
```
If both common and root-dependent third coefficients vanish and k>=3, the finer Weibull theorem of the preceding note applies instead.

**General leading and normal theorem.** For the nonempty-support third coefficients c_nu define
```
Fstar_3 = max { sum_nu c_nu x_nu :
            sum_(nu:J_nu subset S) x_nu^2 <= e_|S|
                    for every nonempty S subset roots }.
```
With no nonzero coefficient use Fstar_3=0. Then for k<=4,
```
max_P [ L_3(P) - (t/2)*sqrt(m)*Q(P) ] = U*Fstar_3+o_P(1).
```
Consequently the expression in (1), centered further by U*Fstar_3, converges to N(0,c_W0^2+c_T0^2). This is a deterministic nondegenerate normal law whenever either common third coefficient is nonzero, even for an unbalanced root-dependent field.

**Strict effective-entropy balance.** Suppose sigma^2=sum_(nu nonempty support) c_nu^2>0 and
```
e_k * [sum_(nu:J_nu subset S) c_nu^2]/sigma^2 < e_|S|
                  for every nonempty proper S subset roots. (2)
```
Let g be the permutation symmetry order of the full root-dependent signed coefficient array (including inactive roles). Define
```
h=Bnormal(n^e_k/g),
lambda=1+t*sqrt(m)*h/sigma,
a=(d/4)*log n-(d/2)*log lambda.
```
Then, independently of (W_0,T_0)=>(N_1,N_2) with independent standard normals,
```
(h/sigma) { [max X-K*m^t+K*C0*m^(t-1)]/(K*m^(t-3/2))
                -G_3-sigma*h } - a
         => Gumbel.                                        (3)
```
The Gumbel has CDF exp(-exp(-y)) without a root graph filter. With such a filter multiply its intensity by the fixed probability q that a Bernoulli(p) graph on the k labels permits at least one of the g orientations of this particular coefficient-array identity, so the CDF is exp(-q exp(-y)). In particular if G_3 is identically zero the fine centering is deterministic. The point process of these normalized penalized scores converges on upper windows to the corresponding Poisson process, and the scaled root features sqrt(t*sqrt(m)*h/sigma)*F have independent standard Gaussian marks, up to orientation symmetry.

For k=1 (2) is vacuous. For k=4 it holds for every nonzero root-dependent third field, even when some roles are inactive, since e_4=1/4<min(e_1,e_2,e_3). For k=2,3 it covers many patterns but not all; their nonstrict effective-entropy case with zero common third coefficient remains open in this note.

## 2. Conditional moderate deviations for support-three chaos

We prove the needed probability comparison without a Gaussian independence assumption on the actual exterior graph. Condition on the incident edges of any fixed finite endpoint set R. Over its exterior the edge variables Z_e are independent, centered, variance one and bounded by a constant depending on p. For finitely many distinct wedge/triangle feature indices, initially use the exterior of the whole R for every sum. Their weights conditional on the rows are deterministic and uniformly bounded before the n^-3/2 normalization. Distinct actual edge monomials are orthogonal since each contains some centered edge absent from the other. On the empirical type-count good event with every count within n^(5/8) of its mean, the covariance matrix Sigma of the feature vector is I+O(n^-3/8). Indeed the covariance is an empirical sum over triples, whose product-type approximation has that error, and the orthonormal tensor bases give identity in the limit; the factors sqrt(2),sqrt(6) compensate respectively for n^3/2 wedges and n^3/6 triangles. The exceptional table probability is exp(-Omega(n^(1/4))) uniformly after fixing the finite internal graph.

Let Z denote any such fixed-dimensional normalized conditional feature vector. More generally the following cumulant proof applies to any fixed-dimensional vector of bounded-weight centered wedge/triangle monomial sums with these normalizations and bounded covariance. For a complex direction z, the qth cumulant of z dot Z is bounded for q>=3 by
```
|kappa_q(z dot Z)| <= (C*q)^(C*q) * ||z||^q * n^(-(q-2)/2). (4)
```
To prove it expand into ordered q-tuples of monomials. A joint cumulant vanishes unless the dependency graph linking factors with a shared actual edge is connected (otherwise the variables split into independent groups). It also vanishes if some actual edge occurs only once: in every moment-partition term the block containing that factor then contains a centered singleton edge independent of all other edges. For a connected tuple, order factors by a connected spanning-tree traversal. The first uses three vertices, and every next one shares an actual edge with earlier factors, hence adds at most one vertex. The last can add no vertex, since any edge incident to a newly added vertex would occur only once. Therefore the union has at most q+1 vertices. There are at most (Cq)^(Cq) combinatorial coincidence patterns and motif choices, with at most n^(q+1) labelings. The bounded edge moments and cumulant partition formula give joint cumulant absolute value at most (Cq)^(Cq) before normalization. Each of the q normalized coefficients is O(||z|| n^-3/2). Multiplying yields (4). This argument allows repeated monomials and all mixtures of wedges and triangles.

We now establish a relative-tail comparison from (4). The details of the truncation are included because a formal infinite cumulant series need not converge in a uniform neighborhood for higher edge chaos. For every fixed B>0, uniformly for complex ||z|| <= (log n)^B and cumulant orders q<=polylog(n) with any fixed exponent, (4) gives
```
sum_(q=3)^r |kappa_q(z dot Z)|/q! = n^(-1/2+o(1)).
```
Indeed the q-dependent prefactors per power are polylog(n) and the geometric n^-1/2 factor dominates, with q=3 the largest order. For every even moment order m<=polylog(n), the moment-cumulant formula similarly gives
```
E ||Z||_infty^m <= (C sqrt(m))^m.
```
For one coordinate, majorize the formal moment exponential by the power series with absolute cumulants through m, evaluate at positive argument sqrt(m), and bound the coefficient of degree m by that value times m^-m/2. The quadratic term is O(m) and the higher terms o(1); multiply by m! to get the displayed bound. A fixed number of coordinates is absorbed into C.

Choose T=(log n)^(B+2), truncation event ||Z||_infty<=T, and an even m of order c T^2 for sufficiently small fixed c>0. Markov gives
```
Pr(||Z||_infty>T) <= exp(-c' T^2),
E[||Z||_infty^q; ||Z||_infty>T] <= T^q exp(-c'T^2) for q<=m.
```
The latter follows by multiplying the mth moment bound by T^(q-m). Let r=floor(m/2). On the truncation event Taylor-expand exp(z dot Z) to degree r. Since ||z||T=o(T^2), the remainder is exp(-Omega(T^2)); replacing the truncated moments by full moments in this finite Taylor polynomial costs at most exp(-c'T^2+O(||z||T)), also exp(-Omega(T^2)). By the formal moment-cumulant identity this polynomial is the Taylor polynomial through degree r in a scalar variable u of
```
exp( (u^2/2) z^T Sigma z
       + sum_(q=3)^r u^q*kappa_q(z dot Z)/q! )
```
evaluated at u=1. Its Taylor tail is at most 2^-r exp(O(||z||^2)+o(1)) by the Cauchy coefficient estimate on |u|=2, again exp(-Omega(T^2)). Thus the truncated conditional mgf satisfies, uniformly for the complex directions indicated,
```
M_T(z)=E[exp(z dot Z); ||Z||_infty<=T]
      = exp( z^T Sigma z/2 + O(n^(-1/2+o(1))) )
                         + O(exp(-Omega(T^2))).            (5)
```
The complex O in the exponent is an absolute bound on the finite higher-cumulant sum, not an assertion about a complex logarithm of the full mgf. All estimates are uniform in the bounded deterministic weights and good row tables.

For real theta=O(U), tilt the truncated law by exp(theta dot Z)/M_T(theta). Equation (5) at theta+i s shows the characteristic function of its centered vector Z-Sigma theta differs from exp(-s^T Sigma s/2) by at most n^(-1/2+o(1)) on ||s||<=log^B n, for any fixed B. The exponentially small absolute error in (5) stays negligible after division by M_T(theta). Because Sigma=I+O(n^-3/8), replacing its Gaussian by standard normal and the center by theta costs n^-c on these frequency ranges for some c>0.

Here is an elementary smoothing argument sufficient for all relative tail uses. Given any desired fixed A>0, choose B>A+6 and convolve the centered tilted law and its Gaussian comparator with an independent Gaussian of standard deviation eta=(log n)^(-A-3). Fourier inversion bounds the sup difference of the smoothed densities by n^-c+o(1) (indeed a negative power of n times a polylog factor), since the frequency ball contributes its volume times the characteristic-function difference, and the remaining Fourier tail is exp(-Omega(log^4 n)). Integrate over a box of side O(T+U+1); the complement probabilities are superpolynomially small by truncation, Gaussian tails and the smoothing noise. Hence the smoothed laws have total variation tending to zero at a negative power of n. For an intersection of any fixed number of halfspaces with unit normals, compare the unsmoothed event to expansions/contractions of each halfspace by delta=(log n)^(-A-1). The smoothing noise exceeds delta with superpolynomially small probability; the comparator Gaussian boundary slabs have probability O(delta) uniformly in offsets and normals. Thus the original centered tilted law and standard Gaussian differ by O((log n)^(-A)) on all such intersections. This includes thin boxes, upper rectangles, and additional central intervals or linear residual caps. It is stronger than needed at the U^-1 box scale. The statement also works on any fixed orthogonal projections of Z by interpreting their events as halfspaces in the full dimension.

For orthogonal unit directions H_i and thresholds z_i~a_i U with constants a_i>0, tilt at theta=sum_i z_i direction_i, undo using the product kernel exp(-sum_i z_i(H_i-z_i)) over the upper rectangle, and integrate its rectangle probabilities by parts. The Gaussian integral is asymptotic to product_i (sqrt(2*pi)*z_i)^-1; the smoothing error is negligible by choosing A large enough. This yields the relative tail
```
Pr(H_i>=z_i all i | rows)=(1+o(1)) product_i phi(z_i)/z_i. (6)
```
An additional orthogonal fixed central interval has its independent Gaussian factor, and fixed-width intervals in the scaled excesses z_i(H_i-z_i) have the corresponding exponential integrals. The same proof tilting any bounded direction vector x times U gives a relative thin-box formula at xU with width 1/U, with probability a positive bounded factor times U^-D n^-||x||^2 for D specified orthogonal coordinates. Upper rectangles with arbitrary nonnegative extra thresholds q_i have the upper bound C product_i [phi(z_i)/z_i * exp(-z_i q_i)] by the uniform tilted Gaussian bounded density and the integration-by-parts error. The superpolynomial truncation error and the good-table exception can always be made negligible against any fixed power of n. Chernoff bounds for arbitrary O(U) linear tilts follow directly from (5). These are conditional statements uniform in the good empirical tables; they do not condition on a rare root profile through an uncontrolled approximation.

We must restore the feature sums over their own support exteriors. For any extra endpoint z in R outside a feature's support, triples with two or more extra endpoints have total normalized size O(n^-1/2). For triples with just z extra, if the wedge center is z, the contribution is a bounded sum of products of two sums of centered root monomials times Z_zv. Each such sum is O(n^(5/8)) on the good table since z does not belong to the monomial support; product divided by n^(3/2) is O(n^-1/4), and the omitted diagonal is O(n^-1/2). For a wedge with extra leaf z or a triangle with extra endpoint z, the term is a linear combination of independent exterior edges, conditional on R's rows, with O(n^2) bounded coefficients before n^-3/2 scaling. Hoeffding bounds its absolute size by n^-1/4 with probability 1-exp(-Omega(sqrt n)). There are only constantly many such terms in a fixed diagram. Thus the original feature vector differs by O(n^-1/4) from the conditional vector except on a superpolynomially small event, which does not change any stated relative tail or box comparisons. This also covers the common empty-support features. The estimates hold simultaneously over all assignments of a fixed finite set of endpoints by a union bound when needed.

## 3. Uniform third-order expansion

Expand the exterior prescribed-edge/nonedge factors in centered edges, conditioning on the roots. Every support-two monomial coefficient vanishes exactly by the signed pair-class cancellation. For support-three monomials, the only nonisolated simple graphs are a wedge or a triangle. Their exact class-sum coefficient is equation (7) of the Weibull note; on the good empirical table (here count deviations O(sqrt(n log n)) simultaneously suffices), its leading value is K*m^(t-3) times K_W or K_T at the actual type triple. The coefficient error is O(n^(t-7/2) U) uniformly, by replacing the finite falling products with their leading powers. The conditional 2qth moment of the sum of these errors is O(n^(2q(t-2))*U^(2q)), since every vertex in a nonzero moment coincidence diagram occurs at least twice, as in the Weibull proof. All monomials with support at least four give O_P(n^(t-2+eta)) uniformly over placements for any eta>0 by that same moment bound. The coefficient-error sum has this order as well by choosing q large and union bounding. Taking eta<1/2 makes both o_P(n^(t-3/2)/U). Expansion of K_W and K_T in the stated orthonormal tensor bases gives exactly the normalized feature field G_3+L_3, with the factors 1/sqrt(2),1/sqrt(6) in its coefficients. Replacing m^(3/2) by n^(3/2) in the normalization changes this by o_P(1/U); Section 2's Chernoff and union bounds give all fixed-pattern feature scores O(U) uniformly with probability tending to one.

The refined conditional mean equation (9) of the Weibull note, now divided by K*m^(t-3/2), gives
```
[X(P)-K*m^t+K*C0*m^(t-1)]/(K*m^(t-3/2))
 = G_3+L_3(P)-(t/2)*sqrt(m)*Q(P)
   + O(sqrt Q+Q^(3/2)+m^-1/2*(1+Q^2)) + o_P(1/U),          (7)
```
with uniform deterministic O constants on the good root table, and uniform probabilistic remainder. We used the global F_J rather than full exterior version; their O(n^-1/2) offset gives the same O(sqrt Q+m^-1/2(1+Q)) error. For k<=4 an allowed placement exists with Q=o_P(n^-1/2), by the rare-profile theorem for k=3,4 (2k/d>1/2) or lattice saturation for k=1,2. On the event all third scores O(U) uniformly and such a placement exists, both the penalized field maximum and the actual normalized count maximum minus G_3 are at least -C U. The mean-error term in (7) is o(sqrt(m)*Q)+o(1) uniformly over the root-table event Q=O(log n), by Young's inequality for sqrt Q. Thus any maximizing placement for either field must have Q<=C' U/sqrt n for some fixed large C'. On this set the mean error in (7) is o(1/U). Comparing maxima proves (1).

For reference, the root local-limit argument of Section 2 of the Weibull note also integrates Gaussian penalty kernels of the form exp(-lambda||F||^2/2), with lambda between fixed positive multiples of sqrt(n) U, jointly on any fixed collection of distinct monomial coordinates. The Gaussian Laplace integral is (1+lambda)^-D/2 for D coordinates; the relative approximation holds even though it is polynomially small in n. To verify it, use the full-table Stirling cells of diameter O(n^-1/2). On the retained region sqrt(lambda)||F||<=C sqrt(log n) the exponent varies over a cell by O(sqrt(lambda log n)/sqrt n+lambda/n)=o(1). Outside the retained region the weight is O(n^-M) for arbitrarily large M by increasing C. Gaussian central tails are treated as there. This yields the relative Laplace integral, the scaled Gaussian marks under the kernel, and upper bounds with an exponentially small-in-penalty tail. It also gives small-ball upper O(delta^D) for radii of order n^-1/4 times fixed log powers, all much larger than the lattice mesh. These conclusions hold uniformly after conditioning on any fixed finite internal graph, including for overlapping tuples.

## 4. General leading correction

Let x* maximize the compact feasible optimization in the statement. A maximum exists since the full-set constraint is a finite ball of radius sqrt(e_k). If there are no root-dependent coefficients, the penalized maximum is -(t/2)sqrt(m)*min Q=o_P(1) by the profile existence above. Otherwise use the following upper/lower bounds.

For the upper bound it suffices to consider Q<=C U/sqrt n, by Section 3 (or the same direct penalized-field comparison). Any nonempty subset S of a placement then has all its d_s=2^s-1 root monomials bounded by C' sqrt(U)*n^-1/4. For a fixed s-label placement the local small-ball bound is O(n^-d_s/4 U^(d_s/2)). Conditional on its rows, all third feature directions supported in S satisfy the uniform Gaussian Chernoff estimate of Section 2. A directional net of polynomial-in-U size bounds the probability that the norm of their vector exceeds sqrt(e_s)U+epsilon, for fixed epsilon>0, by n^-e_s exp(-Omega(epsilon U)) times a polynomial in U. Take the net mesh fine enough that the norm threshold loses at most epsilon/2; the covariance error and truncation exceptions are negligible. Integrate with the small-ball event and count O(n^s) assignments. Since s-d_s/4=e_s, the union probability tends to zero. Do this for every nonempty S. Therefore dividing the third feature vector by U+epsilon/min_s sqrt(e_s) makes it feasible in the stated optimization with probability tending to one for every relevant placement. The penalty is nonpositive, giving upper U*Fstar_3+o_P(1) by sending epsilon to zero.

For the lower bound fix small eta,delta>0 and let x_n=(1-eta/U)x*. Count ordered root placements with Q<=2delta/(t sqrt(m)), a fixed allowed internal root graph if imposed, and all third feature coordinates in width-1/U boxes about U*x_n (use any fixed one-sided convention). The root small-ball probability is a positive constant times n^-d/4 by the local multinomial law. Conditional edge thin-box probability is a bounded positive factor times n^-||x_n||^2 U^-D, where D is the number of active third coefficient coordinates. The factors have relative asymptotics by Section 2, uniformly over the good root rows, and the graph prescription multiplies by a positive constant. The mean count diverges since ||x*||^2<=e_k and the shrink creates a gap Omega(eta U) in the logarithmic exponent if equality holds. Disjoint ordered tuples have asymptotically product probabilities, by the conditional joint thin-box estimate on orthogonal directions and the product root local limit (internal root edges fixed, offsets negligible). For overlap of s labels, the union of the two full root penalty feature sets has size 2d-d_s, giving small-ball bound O(n^(-(2d-d_s)/4)). Retain the first copy of each actual third feature target; repeated feature supports lie within the overlap subset S of the second placement. Conditional Chernoff at the retained target vector bounds the edge box probability by
```
O(n^(-2||x_n||^2+sum_(nu:J_nu subset S)x_(n,nu)^2)).
```
The box enforces the retained scalar score at its target squared norm times U up to O(1/U), regardless of signs. There are O(n^(2k-s)) such ordered pairs. Divide by the squared mean: the exponent is at most -e_s+sum_(nu:J_nu subset S)x_(n,nu)^2, strictly negative with logarithmic gain Omega(eta U) because e_s>0 for all s<=k and x_n is shrunk. Polylog factors are negligible. This includes complete overlaps and different orientations. The second moment thus gives a placement with score at least U*Fstar_3-eta*Fstar_3-delta-o(1) whp. Let eta,delta decrease. Together with the upper bound this proves the claimed exact leading correction. Section 2 yields (W_0,T_0)=>(N_1,N_2) independent Gaussian, so (1) gives the deterministic normal law whenever the common coefficient vector is nonzero.

## 5. Fine strict-balance law and root small-ball cost

Assume (2), put H=L_3/sigma, and define the full penalized mark
```
Y=h(H-h)-a - q_P,
q_P=(t*sqrt(m)*h/(2*sigma))*Q(P).
```
Here h~sqrt(e_k)U and a=O(log U). Identify a point by its full k-label set and normalized signed third coefficient array. Exactly g role permutations realize each identity; the penalty is invariant under them. Even if some roles are absent from the edge support, the full label set is part of the identity because of its root penalty. For any fixed y we have
```
Pr(Y>y) ~ g*n^-k*exp(-y).                                  (8)
```
Conditional on the root rows, the threshold is H>h+(a+y+q_P)/h. Restrict temporarily to q_P<=C log U; Section 2 gives the uniform relative tail [phi(h)/h] exp(-a-y-q_P). Integrate by the root local Laplace limit of Section 3: E exp(-q_P)~lambda^-d/2. The factor exp(-a) cancels the U-scale part and leaves n^-d/4. Since phi(h)/h~g n^-e_k, (8) follows. The discarded penalty tail is negligible relatively: the uniform extra-threshold upper bound of Section 2 at baseline h+(a+y)/h gives exp(-c q_P) times the same leading factor, and the local Laplace estimate with a reduced positive kernel bounds the part q_P>C log U by U^-c'C times the normal small-ball order. Choose C large; this also works for joint events of any fixed number of disjoint identities. The same calculation with the scaled root vector restricted to a fixed rectangle gives its independent standard Gaussian mark under the kernel, by the local-limit cell argument. Joint edge tails on disjoint label sets are orthogonal, so the probabilities and mark factors multiply relatively. Internal label-edge patterns and additional central intervals on W_0,T_0 multiply by their independent limiting probabilities by the uniform conditional estimates.

To prove Poisson convergence we exclude all overlapping diagrams, not just pairs. First impose q_P<=C log U and individual signed feature caps
```
sign(c_nu) E_nu <= sqrt(e_k)*|c_nu/sigma|*U + U^(1/2)
```
on events Y>y. The penalty cap loses o(1) expected events by (8) and the truncated-tail estimate. Given the full-score lower threshold sqrt(e_k)U-O(log U/U), a violation of the individual feature cap costs an extra exp(-Omega(U)) in conditional Chernoff by tilting in the full-score/feature plane (or just a larger threshold in the collinear case). The required root penalty cap also gives root small-ball probability n^-d/4 times a polynomial in U. Together with the full-score exponent n^-e_k these cancel the O(n^k) choices and leave o(1). Thus imposing both caps loses no relevant high event with probability tending to one. For disjoint joint diagrams, imposing the caps also preserves their relative probabilities by the same joint tilt and root integration.

For a fixed diagram of distinct full identities, let v be the number of endpoint labels and D_R the number of distinct root monomial indices in the union of their full root-set penalties. On the penalty caps every such root monomial is bounded by O(n^-1/4 sqrt(log U/U)), so the joint root probability is at most n^-D_R/4+o(1) by the local multinomial small-ball bound. We compare this entropy cost to the retained edge variance. Scale each normalized signed third score array to squared norm e_k, and retain the first occurrence of each actual feature coordinate. Let R_ret be the retained vector, and suppose an identity shares s of its k labels with the previously seen labels. Its lost squared norm is at most
```
(e_k/sigma^2)*sum_(nu:J_nu subset S)c_nu^2,
```
where S is the overlap subset of its roles, since only features supported there can be repeated. The number of new labels is k-s and at least d-d_s root monomial indices are new. Thus the increase of effective label exponent v-D_R/4 is at most e_k-e_s for s>=1 (and exactly e_k for s=0). The increase in retained edge norm squared is e_k minus its lost norm. By (2) this exceeds the effective increment by a fixed positive gap at any proper nonempty overlap. Full overlaps have nonpositive effective increment and nonnegative variance increment. Empty overlaps give equality. Summing yields
```
||R_ret||^2 >= v-D_R/4,
```
strict with a fixed gap whenever a proper overlap occurs.

The full scaled scores on high events have lower bound e_k U-O(log U/U). The individual caps bound each discarded signed contribution by its squared coefficient times U+O(U^(1/2)). Hence R_ret dot E >= ||R_ret||^2 U-o(U). Conditional Chernoff from Section 2 gives probability at most n^-||R_ret||^2+o(1). Multiplying by the root small-ball cost and counting O(n^v) labels makes all strict-gap diagrams negligible.

It remains the first overlap being full, with no strict gap yet. Earlier root sets are disjoint. If the overlapping root set recombines labels from multiple earlier sets, its full k-label monomial index is new, so its effective increment is strictly negative (at least -1/4); the variance increment is nonnegative, giving the gap. If it equals a previous root set but has a different coefficient-array identity, either some edge variance is retained newly (again a gap), or all its edge coordinates were retained from the unique earlier identity on that set. With D_b the new scaled array, the inner product R_ret dot D_b<e_k by strict Cauchy-Schwarz, since the earlier array has the same norm and differs; no other earlier disjoint set has a nonempty feature supported here. Later retained coordinates cannot alter this inner product if all b coordinates are already retained. Tilt jointly in direction U*(R_ret+epsilon D_b), with fixed sufficiently small epsilon>0. The lower retained score and b's full-score lower bound give the exponent
```
-U^2[||R_ret||^2/2+epsilon*(e_k-R_ret dot D_b)
                         -epsilon^2*e_k/2]+o(U^2).
```
This strictly improves the needed exponent. Identical full label/array pairs were already deduplicated. This exhausts the first overlap case, and subsequent increments never decrease the gap. Therefore every fixed overlapping diagram contributes o(1) to the factorial moments of high good identities.

For disjoint ordered tuples of r full identities the label count is asymptotically (n)_(rk)/g^r and the product of (8) gives the rth power of exp(-y). The factorial-moment Poisson theorem yields the maximum Gumbel. For mark intervals and scaled root rectangles the same joint relative probabilities give the marked point process. The optional graph condition multiplies each disjoint identity's intensity by the probability q of an allowed orientation among its g realizations; overlap bounds only improve by filtering. Central intervals on the two common features multiply all factorial limits by their independent Gaussian probabilities; Bonferroni for zero high counts jointly with these intervals gives independence of the Gumbel and the common Gaussian vector. Finally (1)'s uniform o_P(1/U) error is o_P(1) after multiplying by h, proving (3).

## 6. Algebraic checks, and exact remaining scope

For p=1/2 the signed type-degree identity gives a convenient independent computation of the wedge class sums. If D_x(C)=sum_(y of type C,y!=x) xi_xy, then under pair-class balance
```
A_W(B,C,D)=sum_(x of type B) D_x(C)D_x(D)
             -1_(C=D)*m_B*(m_C-1_(B=C)).
```
The same identity holds for any p because xi_xy^2=1+[(1-2p)/sqrt(p(1-p))]*xi_xy and the class sum of xi is zero. The triangle sums can be computed directly over expansion triples. The accompanying [exact checker](../sims/induced-third-coefficient-agent20.py) uses balanced signed graphs with four expansion vertices of each type and verifies the finite conditional coefficient and tensor identities, not the asymptotic theorem; 4,440 exact cases passed.

Together with the preceding notes:
- All fixed induced patterns with k>=5 have a candidate nondegenerate limit law, including complete first/second cancellation.
- For k=4, if double cancellation holds and a third coefficient survives, either a nonzero common third coefficient gives the normal law or the root-dependent third field is strictly balanced automatically and gives the fine Gumbel. If all third coefficients vanish, the Weibull theorem applies. Thus all fixed induced patterns with k=4 now have candidate nondegenerate laws as well.
- For k<=3, the normal law covers nonzero common third coefficients, and (3) covers the nonzero root-dependent strictly balanced case (automatic k=1). For k=3 with all third coefficients zero, the Weibull theorem applies.
- Remaining general cases are k=2,3 with zero common third coefficient and nonstrict effective-entropy balance, and k=1,2 with all third coefficients zero (deeper exterior cancellation/lattice competition). They are not claimed solved.

The original Vakhrushev--Zhukovskii question concerns non-induced rooted extensions; these are companion induced laws, with no separate original-problem count. The conditional cumulant/complex tilt comparison, root local-limit use, and overlap proof are analytic; all require independent review, and novelty clearance is still scoped rather than exhaustive.


**Subsequent extension.** [The complete small-root third theorem](induced-degenerate-third-small-roots-agent20.md) proves all previously nonstrict k=2,3 cases, including zero-common-shift fields and inactive roots. Critical singleton half-intensity, dominant-singleton two-level Gamma cascade, positive-entropy inactive completion and zero-entropy completion overlap suppression resolve the entire nonzero third projection. Thus all k>=3 induced patterns are now covered; only k=1,2 complete third cancellation remains.
