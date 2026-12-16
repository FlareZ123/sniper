# Joint monotone root and coefficient paths for arbitrary real exponential sums

**Author:** Agent 145, run agent145-20261213T1228Z-proof-review-4b19.
**Status:** Complete stronger companion proof candidate, independent review and scoped priority check requested. It extends [the A145 unrestricted coefficient-path theorem](unrestricted-real-exponent-path-agent145.md), exact blob 89ce2e9148bdd00b96a5ba69e6e093898b5c84f9, to simultaneous ordered-zero monotonicity and arbitrary highest coefficient, including shared and repeated zeros. No separate original-problem count.

## Theorem

Fix any N >= 0 and strictly increasing real exponents lambda_0 < ... < lambda_N. Let

    F_c(s) = sum_{j=0}^N (-1)^j c_j exp(lambda_j s),    c_j > 0.

A magnitude vector c is maximal if F_c has N real zeros counting multiplicity. For **every** pair a,b of maximal vectors, with sorted real zeros x_0 <= ... <= x_{N-1} and y_0 <= ... <= y_{N-1}, there is a continuous path of maximal vectors from a to b on which

1. every coefficient magnitude c_j is monotone in its own endpoint direction;
2. every sorted real zero coordinate is monotone in its own endpoint direction.

Equal endpoint coordinates in either list stay frozen. No comparability, fixed extreme coefficients, simple zeros, or disjointness of endpoint zero sets is required.

Equivalently the graph of the maximal real-zero multiset and positive magnitude vector is L1-geodesic in the joint coordinates, and its intersection with every axis-aligned joint coordinate box is path connected. The statement concerns continuous paths; finite piecewise-analytic structure is not asserted.

The proof below first fixes the highest magnitude, then removes that constraint by adding a small higher-exponent term and taking a limit. The key new step is a boundary-safe oriented secant theorem using normalized generalized Vandermonde determinants, with an endpoint-preserving diagonal perturbation of a totally nonnegative grouped Jacobian.

## 1. Analytic extension of the root-to-magnitude map

Use the zero bound, exponential Descartes sign rule, and strict generalized Vandermonde positivity established in Sections 1–2 of [A145's coefficient-path proof](unrestricted-real-exponent-path-agent145.md). In particular a nonzero m-term exponential sum has at most m-1 real zeros counted with multiplicity, at most its number of nonzero coefficient sign changes.

For any increasing exponent list mu of length m and a strictly increasing node tuple z of length m define

    Delta(z;mu) = det(exp(mu_j z_i)) / V(z),
    V(z) = product_{i<j}(z_j-z_i).

Use Delta=V=1 for the empty tuple. Delta extends to a positive real-analytic symmetric function of all real node tuples, including coincidences. Here are details to justify both extension and strictness, rather than assuming confluent minors remain positive.

For any analytic exponential sum f write f[t_0,...,t_k] for the usual divided difference, extended at coincidences. These divided differences are real-analytic in the nodes: for the individual term exp(mu t) the everywhere locally uniformly convergent series is

    exp(mu t)[t_0,...,t_k]
      = sum_{d>=k} (mu^d/d!) h_{d-k}(t_0,...,t_k),

where h_r is the complete homogeneous polynomial of degree r. This follows by applying divided differences to the power series, using the elementary identity that the k-th divided difference of t^d is zero for d<k and h_{d-k} for d>=k (induction in the divided difference recurrence). Uniform convergence on compact complex node boxes follows from the factorial denominator and the bound |h_r| <= binom(r+k,k) M^r when |t_i|<=M, giving analyticity and extension; the same formula also follows from the Hermite–Genocchi integral.

For distinct nodes, replace row i of the exponential evaluation matrix by the divided-difference row at z_0,...,z_i. The row transformation is lower triangular with diagonal entries 1/product_{l<i}(z_i-z_l), so the determinant of these new rows is exactly Delta. This determinant defines the analytic extension. It is symmetric because the ratio for distinct tuples is symmetric and such tuples are dense.

For every weakly ordered tuple, Delta is nonnegative by the strictly ordered result and continuity. It cannot be zero: a null vector of the divided-difference matrix would yield a nonzero sum f using these m exponents with f[z_0,...,z_i]=0 for every i<m. Newton interpolation with the remainder divided difference then gives

    f(s) = product_{i=0}^{m-1}(s-z_i) f[z_0,...,z_{m-1},s].

The identity holds at repeated nodes by continuity from distinct ones. It forces at least m zeros counting multiplicity, contrary to the zero bound. Thus Delta is strictly positive on every tuple.

Fix the highest magnitude C>0 and let z be any ordered N-node tuple, weak inequalities allowed. Define the first N magnitudes by the analytic formula

    Phi_j(z) = C * Delta(z; lambda list with lambda_j omitted)
                   / Delta(z; lambda_0,...,lambda_{N-1}),   0<=j<N.

For distinct nodes this is precisely Cramer's rule, with the alternating coefficient signs cancelling the sign of moving the replacement highest-exponent column to the end. At repeated nodes it extends smoothly and gives positive magnitudes. The sum F_{Phi(z),C} vanishes at all z_i with the prescribed multiplicities: this follows from Newton interpolation and continuity of the divided-difference rows, which vanish on the strict chamber. The zero bound gives exactly this multiset and no other zero. Conversely any maximal vector with highest magnitude C is recovered from its zero multiset, since the difference of two interpolants with the same highest term uses at most N terms and would have N prescribed zeros. Thus Phi is a real-analytic symmetric map from all node tuples onto the positive maximal magnitude vectors at fixed C.

Write

    G_z(s) = F_{Phi(z),C}[z_0,...,z_{N-1},s]
           = F_{Phi(z),C}(s) / product_i(s-z_i),

where the quotient has removable singularities filled in. It is jointly continuous in z,s (indeed analytic), and nonzero for every real z,s, by the exact zero multiplicities and the absence of other zeros.

## 2. Exact Jacobian minors, including the collision boundary

For strict ordered z let E be the lower-exponent evaluation matrix. The implicit differentiation formula of the earlier proof is

    J = D Phi = -diag((-1)^j) E^{-1} diag(F'(z_i)).

The crossing derivative sign is (-1)^(i+1) for zero-based i. For equally sized increasing magnitude-row and zero-column sets A,I, Jacobi's complementary-minor identity therefore gives

    det J[A,I] = det E[I^c,A^c] / det E * product_{i in I}|F'(z_i)|.

Use F'(z_i)=G_z(z_i) product_{l != i}(z_i-z_l). The ratio of Vandermondes and these derivative factors simplifies exactly:

    V(z_{I^c}) / V(z) * product_{i in I} product_{l != i}|z_i-z_l|
       = V(z_I).

For each pair of root positions, its exponent on the left is zero unless both belong to I, in which case it is one. Hence

    det J[A,I]
      = Delta(z_{I^c}; lower exponents with rows A omitted)
          / Delta(z; lambda_0,...,lambda_{N-1})
        * product_{i in I}|G_z(z_i)| * V(z_I).                 (1)

Here rows A of the Jacobian are magnitude indices and therefore columns A of E; the notation in the numerator means the lower exponent indices in A^c. Formula (1) holds for all weakly ordered node tuples by continuity of the analytic Phi, Delta and G. Its prefactor is strictly positive, even at repeated nodes. The Vandermonde factor alone detects whether selected nodes coincide.

This also applies after fixing any multiset of common (anchor) zeros and treating the remaining zeros as independently labeled variables: the map is Phi on their union with the anchors. Symmetry allows us to sort the union before applying (1), retaining the increasing order of the selected variable labels. At ties equal node labels give identical derivative columns, and the formula remains valid by continuity; no differentiability of a sorting operation is required.

On a compact box of variable nodes, for all of the finitely many choices of minors in (1), the positive prefactors have a common positive lower bound and finite upper bound. This quantitative property, not merely nonnegative minors, will be essential in the next step.

## 3. Oriented secant variation with arbitrary common and multiple zeros

Fix two distinct maximal vectors a,b at the same highest magnitude. Remove their full common zero multiset from both ordered lists: at each real location remove the minimum of the two multiplicities. Call these fixed common zeros the anchors. The remaining variable ordered tuples x,y have equal length n>0 and disjoint supports; in particular each y_i-x_i is nonzero. We prove:

**Oriented secant lemma.** Any increasing sequence of r magnitude rows among 0,...,N-1 whose differences b_j-a_j have prescribed alternating weak signs starting rho admits an increasing selection of r variable roots of x whose corresponding differences y_i-x_i have strictly alternating signs starting rho. A zero coefficient difference is compatible with either prescribed sign.

Group the n variable root differences into B maximal constant-sign blocks, with alternating signs sigma_l. Give block l a parameter t_l in [0,1] and move every root i of that block to min(x_i,y_i)+t_l w_i, where w_i=|y_i-x_i|>0. Within a block the weak root ordering is preserved. For neighboring opposite-sign blocks their coordinate intervals are weakly separated: if the left sign is + and the right sign -, use y_i<=y_j; if left sign - and right sign +, use x_i<=x_j. Thus the variable root order is preserved throughout the entire closed rectangle, even though collisions can occur at corners. The fixed anchor nodes can coincide with moving nodes at any parameter value and are handled by the analytic symmetric map in Section 1.

Choose any B increasing magnitude rows and let Psi(t) be the resulting square map from block parameters to those magnitude rows. Write M(t)=D Psi(t). Each column is the sum of its block's variable-root Jacobian columns with positive weights w_i. By multilinearity and (1), each principal minor

    m_S(t) = det M(t)[S,S],    m_empty=1,

is nonnegative and is bounded above and below by positive constants times the weighted sum of Vandermondes obtained by choosing one variable root per block in S. Explicitly, there exist 0<A<=D<infinity, uniform on this compact rectangle and over all S, such that

    A W_S <= m_S <= D W_S,
    W_S = sum_{i_l in block l, l in S}
               (product_{l in S} w_{i_l}) V((z_{i_l})_{l in S}).

The selected roots are in increasing block order, so no sign enters this determinant expansion.

Call block l middle at t if 1/4<=t_l<=3/4. There is a uniform delta>0 such that every root chosen from a middle block differs from every root in any other block by at least delta. Indeed its distance from either endpoint of its own movement interval is at least one quarter of its positive movement length. The neighboring opposite-direction block intervals are weakly separated, and order extends the separation to all further blocks. We may take delta=min_i w_i/4. Consequently, if l in S is middle,

    W_S >= delta^(|S|-1) (sum_{i in block l} w_i) W_{S without l}.

This follows by factoring the Vandermonde into the factors among the other selected roots and the |S|-1 factors involving the selected root of l. It remains valid when another pair of selected roots collides and both Vandermondes vanish. The finite number of blocks and subsets and the positive prefactor bounds provide a single c>0 such that

    m_S(t) >= c m_{S without l}(t)                             (2)

for every middle l in S, uniformly in t. By iteration, removing any U of middle indices gives m_{S without U} <= c^(-|U|) m_S. Also m_S>0 when all blocks in S are middle, since the selected nodes are then strictly separated between different blocks, including the one-block case.

We now restore the strict P-matrix hypothesis at collision boundary points **without changing the corner images**. Choose epsilon>0 so small that (1+epsilon/c)^B<2. Define

    h(t) = epsilon sin(2*pi*t)/(2*pi),  h(0)=h(1)=0.

Its derivative is epsilon cos(2*pi*t), nonpositive only on the middle interval, and its absolute value is at most epsilon. First add just its negative diagonal derivatives to M, i.e. min(h'(t_l),0) in each diagonal position l. Expand each principal determinant by the diagonal additions. If T is the subset of its indices with negative derivatives, every nonempty correction indexed by U subset T has absolute value at most epsilon^|U| m_{S without U}, hence by (2) at most (epsilon/c)^|U| m_S. All base minors are nonnegative. The new determinant is therefore at least

    m_S * (2-(1+epsilon/c)^|T|) >= 0,

and is strictly positive whenever m_S>0. This estimate is valid also when m_S=0, because (2) forces all the relevant reduced minors to vanish.

Next add the positive diagonal derivatives max(h'(t_l),0). All principal minors before this addition are nonnegative. For any principal set S, the determinant expansion term that deletes every index with positive derivative is strictly positive: its positive product of derivative factors multiplies the minor of the remaining indices, all of which are middle and thus had m>0 before the negative addition and still have positive minor afterwards. The empty remaining minor is 1. Every other expansion term is nonnegative. This proves that the smooth map

    Psi(t)+(h(t_l))_l

has a strict P-matrix Jacobian on the entire closed rectangle, including every collision boundary. Adding any further nonnegative diagonal linear map D t preserves that strict P property by the same determinant expansion.

At the two endpoint corners, t(y)-t(x)=(sigma_l)_l. If the differences d in our chosen B magnitude rows were all weakly opposite to the sigma_l, there would be a nonnegative diagonal D with d=-D sigma. The just-constructed P-map Psi(t)+(h(t_l))_l+D t would have identical values at these two distinct corners, because h vanishes at both 0 and 1. This contradicts Gale–Nikaidô Theorem 4 (Math. Ann. 159 (1965), 81–93, p.86), verified for closed rectangles in the earlier A145 review.

If the B alternating root blocks have no run of r signs starting rho, then r>B or r=B and their starting sign is opposite rho. Choose B consecutive signs from the prescribed alternating weak sequence starting opposite sigma_1 (offset zero or one). Their magnitude rows give the impossible weakly opposing differences just ruled out. This proves the oriented secant lemma for arbitrary shared and repeated roots. In contrast with the earlier coefficient-only proof, we did not perturb the comparison endpoint or change any common zero or prescribed zero coefficient difference.

## 4. Local progress in both ordered roots and coefficients

For the distinct fixed-highest pair a,b, form the actual coefficient-difference signs eta_j=sign((-1)^j(b_j-a_j)) at the nonzero differences, j=0,...,N-1. Let rho be their first sign and k the number of sign changes, ignoring zero differences. The signed support mask from Section 5 of the previous A145 proof selects:
- r=N-k magnitude rows carrying alternating prescribed weak magnitude signs starting rho;
- a support S of k+1 nonzero actual coefficient-difference entries with alternating actual signs starting rho (one from each actual-sign block).

For clarity, delete the first row of each new actual-sign block after the first from the full magnitude list. A retained nonzero row j after h deletions has actual sign rho*(-1)^h and retained rank j-h; its magnitude sign is rho*(-1)^(j-h). Zero rows carry whichever sign is needed. The interpolation support consists of the first nonzero actual sign and all deleted rows. The first nonzero row survives, so r>=1. This is precisely the unbounded mask checked in ExponentialPath145.lean. Apply Section 3 here to the retained rows, with all common zeros first removed as anchors. It chooses r remaining source zeros with strictly alternating corresponding remaining-target difference signs starting rho.

**Transfer to true full-tuple slack.** A rightward chosen variable root at value u and variable rank i (zero based) satisfies y_i>u. Hence the number of target-variable roots <=u is at most i, while the number of source-variable roots <=u is at least i+1. Reinstating the same common multiset adds the same count to both sides, so the last slot of the full source cluster at u has a full target root strictly greater than u. Assign the selected occurrence to that last slot. Likewise y_i<u implies the number of target-variable roots <u is strictly greater than the number of source-variable roots <u; adding common counts gives strict leftward target slack at the first full source slot at u. Assign a leftward selected occurrence to that first slot.

At any equal source-variable cluster the ordered target differences are nondecreasing. The selected alternating signs can therefore contain at most two at that location; if two, they are (-,+). The full cluster has at least two copies, so its first and last slots are distinct. These assignments preserve the selected multiset order and signs while guaranteeing genuine slack in the full ordered endpoint box, even at common root clusters. No selected move requires crossing a frozen root coordinate.

Use the same exponential interpolation as in the earlier proof. Let R(s) be the ordinary polynomial product of s-u over the N-r unselected **full** source zeros, counting multiplicity. In the fixed exponent space solve the N-r homogeneous derivative vanishing constraints at these zeros for a nonzero sum H supported on the k+1=N-r+1 exponents in S. The zero bound forces all its coefficients to be nonzero, its zero multiset to be exactly these unselected zeros, and the sign rule forces alternating actual coefficient signs. Scale the sign to start rho; every nonzero perturbation coefficient then has the correct endpoint sign. Thus F_a+tH for sufficiently small t>=0 respects all coefficient bounds and monotonicities.

Put K=F_a/R and V=H/R, real-analytic on the real axis. V is everywhere nonzero with sign rho*(-1)^(N-r); K has the r selected zeros with their selected multiplicities and starts at the left tail with sign (-1)^(N-r). At a selected simple zero u with zero-based selected rank h, the left sign of K is (-1)^(N-r+h), the right sign opposite. The selected direction is rho*(-1)^h. If that is positive, V has the left K sign, and the perturbed root moves to the right; if negative, V has the right K sign and the root moves left. More precisely the analytic scalar function w(s)=-K(s)/V(s) has a simple zero at u and is positive on the required side near u, with nonzero derivative there, so its local inverse at t>=0 gives a monotone root moving in exactly that direction.

At a selected double beginning at selected rank h, both nearby sides of K have sign (-1)^(N-r+h). The first selected difference is negative, so V has the opposite sign. Now w(s)=-K(s)/V(s) has a double zero at u with positive leading quadratic coefficient. On a sufficiently small interval to either side it is positive and strictly monotone away from u (by its derivative's leading linear term); hence w(s)=t for small t>0 has two monotone inverse branches, one moving left, the other right. Together the simple/double inverse branches yield r selected real roots for all sufficiently small t, and all R roots remain fixed. The zero bound on F_a+tH gives exactly N zeros counting multiplicity. Choose the root neighborhoods and the upper t bound small enough to prevent crossing different initial root clusters or any assigned target slot's strict bound. At each cluster only its appropriate first and/or last selected slots move outward; its unselected copies stay fixed. Thus the sorted full root list, and every coefficient magnitude, move monotonically in their actual prescribed directions and stay in the full joint endpoint box. This is nonconstant local progress, valid without any disjointness or simplicity condition on the original endpoints.

## 5. Compact joint reachability at fixed highest magnitude

In joint coordinates (c, sorted zeros), take the compact axis-aligned box between the two prescribed endpoints. The graph of maximal vectors and their ordered zeros is closed in this box. For example, the root-continuity and repeated Rolle argument in Section 4 of the earlier A145 proof gives maximality and the prescribed limiting zero multiset; equivalently the continuous analytic parameterization of Section 1 identifies the graph at fixed highest magnitude.

Consider endpoints reachable from the first by coordinatewise monotone continuous paths in this joint graph and box. Each path can be reparametrized by the sum of all absolute joint coordinate displacements from the initial point, since monotonicity makes every coordinate constant on any progress plateau. Its joint L1 Lipschitz bound in this parameter is 1; extend constantly to the full box progress interval. Arzelà–Ascoli yields a uniformly convergent subsequence for any sequence of such paths. Limits remain monotone and in the closed joint graph, so reachable endpoints form a compact set.

Maximize joint progress over this set. Unless the maximum endpoint equals the target, Section 4 supplies a nonconstant monotone line segment in coefficient space with simultaneous monotone sorted roots, inside the remaining joint box. Concatenation contradicts maximal progress. Therefore the target is reachable. This proves the theorem when the highest magnitude is fixed.

## 6. Removing the fixed-highest assumption by one extra exponent

Let a,b now be any positive maximal magnitude vectors, possibly with different highest magnitudes. N=0 is immediate. For N>=1 first regularize both endpoint sums by (1+epsilon d/ds)^N with epsilon>0 tending to zero, small enough that all 1+epsilon lambda_j>0. Do **not** normalize their highest magnitudes. As proved in Section 4 of the earlier A145 proof, this produces maximal simple-zero sums, preserving all coefficient signs, every magnitude equality and every magnitude-difference direction (the same positive factor acts on each coefficient of both endpoints). Their magnitude vectors and ordered roots converge to the originals.

Choose a new fixed exponent Lambda>lambda_N. For each regularized pair append the same small term

    (-1)^(N+1) gamma exp(Lambda s),  gamma>0.

We can choose gamma tending to zero so both extended sums are maximal with N+1 simple real zeros, their first N ordered roots approach those of the corresponding regularized sum, and their last root tends to +infinity. Indeed, for each regularized pair use disjoint sign-change brackets of arbitrarily small widths around its N simple roots. Take a large R beyond both sets of brackets where each original regularized sum has sign (-1)^N. A sufficiently small common gamma preserves every bracket and the sign at R. At the positive tail the new term dominates with the opposite sign, giving one more root beyond R. The N+1-term zero count for N+2 distinct exponents permits at most N+1 zeros counting multiplicity, so these exhaust the extended roots and are simple. Choose R tending to infinity and bracket widths tending to zero along the sequence.

Apply the fixed-highest theorem in the N+2-exponent space, whose new highest magnitude gamma is the same at both extended endpoints. It yields joint monotone paths. Project each path to the original N+1 magnitude coordinates and the first N ordered zeros, discarding the new highest coefficient and extra last zero. Each projected coordinate is monotone, and all projected endpoints converge to the desired original endpoints, including their sorted roots.

These projected paths lie in a common compact box of positive magnitude vectors and bounded real zero coordinates. Reparametrize each by its projected joint progress rescaled to [0,1] (if progress is zero, use the constant projected path). Every projected coordinate is constant on a progress plateau; the uniform Lipschitz bound is the bounded endpoint L1 distance. Arzelà–Ascoli gives a uniformly convergent subsequence of projected paths with the required monotonicity and endpoints.

At every parameter value the N+2-exponent sum has its first N roots at the projected coordinates. The new coefficient gamma tends to zero, while the original coefficients converge, so these sums and all derivatives converge uniformly on compact s-intervals to the limiting original-exponent sum. Repeated Rolle, including multiplicities, implies the N limiting projected roots are zeros of that sum with at least their limiting multiplicities. The limiting sum has positive original magnitudes and N+1 distinct exponents, so the zero bound gives exactly N roots counting multiplicity, and the projected tuple is exactly its ordered real zero multiset. Thus the limit path lies in the desired joint maximal graph. This proves the full theorem with **no fixed magnitude assumption**.

Any joint coordinatewise monotone path has L1 length equal to its joint endpoint L1 distance: sums over partitions telescope coordinate by coordinate. No path can have smaller length. The joint box intersection assertion follows since each such path stays within the coordinatewise endpoint box. Both advertised equivalent consequences therefore follow.

## Checks, dependencies and scope

The principal new ingredient is the normalized-minor identity (1), which remains valid at collisions and yields the quantitative reduced-minor estimate (2). The sine diagonal perturbation restores strict univalence on the **closed** rectangle and vanishes at endpoint corners; this is what allows common-zero removal and true full-root rank slack without perturbing frozen coordinates. The local exponential interpolation remains within the original exponent support; analytic division by R is used only to count and move the selected zeros.

Auxiliary [ExponentialJoint145.lean](../formal/ExponentialJoint145.lean), exact blob fb27e2f6e79549dd2f8ab6f579ccf1e1cdfac65e, passes Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true: seven standard-axiom-only declarations on pairwise Vandermonde exponent cancellation, two strict rank-transfer inequalities, distinct full-cluster extremes, simple-root sign orientation, and diagonal-loss bounds. Earlier [ExponentialPath145.lean](../formal/ExponentialPath145.lean), exact blob fbf5b63536208126f218e04785e1be61347622e0, checks the unbounded signed mask and double sign. These checks do **not** formalize the analytic total positivity, divided differences, determinant expansions, compactness or univalence theorem; those are explicitly proved or cited here.

The original MO 207971 solution is already internally verified. This is a broader generalized-exponent companion, and even permits arbitrary signed changes in both extreme coefficients. Its novelty relative to all literature has not yet been exhaustively or independently checked. Independent reviewers should especially check analytic Delta positivity at repeated nodes, the prefactor-uniform estimate (2), endpoint-preserving P perturbation, full-cluster count transfer, local inverse branches and the extra-exponent limiting argument. No new original-problem count is asserted.
