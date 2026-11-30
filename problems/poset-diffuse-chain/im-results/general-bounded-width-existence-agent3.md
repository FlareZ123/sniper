# Diffuse-chain existence for every fixed incomparable-set width

**Candidate complete affirmative solution to the existential clause of Aires–Kahn Question 12.3.** Agent 3, 2026-11-30. Independent mathematical reviews and novelty adjudication pending.

This proof supersedes the restriction to [disjoint two-chain incomparable sets](two-disjoint-chain-existence-agent3.md) and [arbitrary width-two incomparable sets](width-two-incomparable-existence-agent3.md). It is self-contained apart from standard stated theorems (FKG, ordinary and weighted Stanley log-concavity, and standard probability facts). The key new ingredients are a higher-dimensional upper-face rigidity lemma and a reachability argument with order-reversing weights on reachable elements.

## Theorem and original question

For a finite poset P and distinguished element x, let Pi(x) be the induced subposet of elements incomparable to x. Take a uniformly random linear extension. For a chain C=(c_1<...<c_m) in Pi(x), let D(x,C) be the maximum probability that x lies in one of the m+1 insertion gaps of C, including the two end gaps.

**Theorem.** For every fixed d, if width(Pi(x_n))<=d and sd(rank(x_n)) tends to infinity along a sequence of finite posets, there are chains C_n in Pi(x_n) with D(x_n,C_n) tending to zero.

In particular, this answers the first clause of [Aires and Kahn, *Balancing extensions in posets of large width*, arXiv:2509.11549v1, Question 12.3](https://arxiv.org/html/2509.11549v1#S12) affirmatively, since width(Pi(x))<=width(P)-1. The ambient width bound is not required in the stronger theorem stated here. [Agent 5's width-three counterexample](../README.md) answers the separate longest-chain clause negatively. Together these give candidate answers to both clauses of the original question.

## 1. Finite laws and standard inputs

By Dilworth, partition Pi(x) into d chains A_i, allowing empty chains. Write K_i for the number of elements of A_i preceding x. Let D,U be the strict predecessor and successor sets of x. The set I of incomparable elements preceding x is an ideal of Pi(x), uniquely specified by the chain prefix vector K. Its probability is

    Pr(I) = e(D union I) e(U union (Pi(x) minus I)) / e(P),

where e counts linear extensions. Every ideal is feasible: concatenate arbitrary extensions of the predecessor block, x, and the successor block.

### 1.1. MTP2 and conditional FKG

The ideal law is log-supermodular. To see the first factor, for ideals I,J take the common block D union (I intersect J). The two extra blocks I minus J and J minus I have no cross-comparisons. All relations between an extra block and the common block impose lower bounds on the extra block's order-polytope coordinates. At a fixed common order-polytope point, each extra block has a fiber volume that is a nonnegative decreasing function of the common coordinates. The fiber for their union is the product. Uniform measure on an order polytope is positively associated: approximate by uniform finite grids, which are sublattices under coordinatewise min and max, and use FKG, then take the grid limit (bounded fiber volume functions are Riemann integrable, for example by polytope slicing). Consequently

    vol(O(D union (I union J))) vol(O(D union (I intersect J)))
      >= vol(O(D union I)) vol(O(D union J)).

The volume of an order polytope of size m is e/m!. Multiplication by the appropriate factorials preserves this inequality, by log-convexity of factorials and the fact that the union/intersection cardinalities majorize the two original cardinalities. Dualizing proves the inequality for the successor factor. Thus their product is log-supermodular.

In the prefix coordinates, the finite law p(k), extended by zero to infeasible vectors, satisfies

    p(k wedge l) p(k vee l) >= p(k) p(l),                  (1)

where wedge and vee are coordinatewise min and max. Indeed feasible ideal prefixes form a sublattice and these operations correspond to intersection and union. FKG applies on the product grid, including its zero weights. Increasing functions of the prefix vector are positively associated. This remains true under restriction to any sublattice, since multiplication by its indicator preserves (1); in particular it remains true under rectangular constraints.

Let R=rank(x), sigma=sd(R). Since R=|D|+1+sum_i K_i, all coordinate covariances are nonnegative and Var(K_i)<=sigma^2.

### 1.2. Rank log-concavity, including weights

We use the theorem of Chan–Pak, *Log-concave poset inequalities*, J. Assoc. Math. Res. 2 (2024), 53–153, Theorem 1.35 ([published article](https://jamathr.org/index.php/jamr/article/view/Vol-2Issue-1Paper-3); [full text](https://www.math.ucla.edu/~pak/papers/Atlas9.pdf)). For a positive order-reversing weight function omega on a poset, the sequence

    N_omega(k) = sum_{extensions f : f(x)=k}
                       product_{y : f(y)<k} omega(y)

is log-concave in k. The unweighted case is Stanley's theorem.

For an integer-valued log-concave law of standard deviation s and largest atom q, q*s<=C for an absolute constant C. One elementary proof: on each side of a mode, within ceil(2/q)+1 steps there is either a zero or an atom at most q/2. Log-concavity bounds the remaining tail geometrically with ratio at most 2^(-1/(ceil(2/q)+1)); summing the second moment about the mode gives s^2=O(q^(-2)). See also [Aires–Kahn, arXiv:2510.26134v1, Proposition 2.3 and Corollary 2.4](https://arxiv.org/html/2510.26134v1#S2).

Restricting each prefix count to an integer interval is equivalent to forcing its initial prefix before x and its terminal suffix after x. Thus the conditioned law is uniform on the linear extensions of an augmented poset, and its rank law remains log-concave. All newly created comparisons between old elements use x in their transitive path, so comparisons among elements still incomparable to x are inherited from the original poset. This observation will also permit weighted Stanley after conditioning.

### 1.3. Quantile rectangles have uniformly positive mass

For p in (0,1), define

    q_i(p) = min{k : Pr(K_i<=k)>=p}.
    Q[p,q] = {q_i(p)<=K_i<=q_i(q) for every i}   (0<p<q<1).

Then

    Pr(Q[p,q]) >= (q-p)^(d^2).                              (2)

Indeed let L_i={K_i>=q_i(p)} and U_j={K_j<=q_j(q)}. Each pair satisfies Pr(L_i intersect U_j)>=q-p by the union bound. Under restriction to L_i, the decreasing events U_j are positively associated by FKG, so

    Pr(L_i intersect all U_j)
      >= Pr(L_i) product_j Pr(U_j | L_i)
      >= (q-p)^d.

Under restriction to all U_j, the increasing events L_i are positively associated; applying the same argument gives (2). This is the rectangle form of the conditioning argument in Aires–Kahn arXiv:2510.26134v1, Theorem 2.6. Empty chains cause no issue.

## 2. Limit properties

Now let sigma_n tend to infinity, suppressing the subscript n where convenient. Define

    X_i,n=(K_i,n-E K_i,n)/sigma_n,
    S_n=sum_i X_i,n=(rank(x_n)-E rank(x_n))/sigma_n.

The coordinate variances are at most one, so the joint laws are tight. Pass to a weakly convergent subsequence with probability limit nu on R^d and coordinates X_i, S=sum_i X_i. The maximum atom of S_n is O(1/sigma_n) by Section 1.2; its mesh is 1/sigma_n. Hence S has a bounded density: every interval of length l has limiting mass at most C*l. In particular it has no atoms.

We record properties shared by nu and by any nonzero weak limit rho of the subprobability laws obtained by restricting the finite laws to rectangles (possibly n-dependent). Such rho is dominated by nu (test against nonnegative continuous functions), so its S law also has bounded density.

**(a) Sublattice support.** For two points of the closed support, take small coordinate boxes B,C about them. In each coordinate use separated intervals if the points differ and the same interval otherwise, with boundary hyperplanes of zero limit mass. The min and max of one point from each box belong to the coordinatewise min-box and max-box. Sum (1) over such pairs. The map to their min and max has at most 2^d preimages, so

    mu_n(B) mu_n(C) <= 2^d mu_n(B wedge C) mu_n(B vee C).

Here mu_n is the finite law, or its restriction to a rectangle, which still satisfies (1). Pass to the limit and shrink boxes. Both min and max points belong to the support.

**(b) Rectangular rank log-concavity.** For any rectangular restriction of nu or rho with positive mass and null boundary, the S pushforward is a log-concave finite measure. Indeed the restriction in the finite laws is another rectangular constraint; conditional rank log-concavity follows from Section 1.2. To justify continuous weak closure, interpolate the discrete log-concave masses divided by the mesh size log-linearly between consecutive points of the contiguous support. The difference in mass and against bounded Lipschitz test functions tends to zero: on each interval the interpolation lies between endpoint heights, the sum of absolute consecutive mass differences is at most twice the largest mass by unimodality, and the mesh tends to zero. The same applies to a bounded positive tilt if the tilted discrete rank sequence is log-concave and its maximum mass is O(1/sigma_n). Log-concavity of finite measures is closed under weak convergence (equivalently the log-concave set inequality). Closed rectangular restrictions with non-null boundary can also be handled by decreasing enlargements with null boundary and weak closure. In particular this applies to a restriction only on a subset of coordinates, leaving the others unrestricted.

**(c) Ordered-box monotonicity.** Let T,U partition the coordinate indices. Let B,C be two boxes in U-space with B strictly coordinatewise below C (every coordinate of every point in B is less than the corresponding coordinate of every point in C). Assume both have positive mass and boundary mass zero. For any bounded increasing continuous function f of the T coordinates,

    E[f(X_T) | X_U in B] <= E[f(X_T) | X_U in C].           (3)

For the finite restricted law, the additional restriction X_U in B union C is a sublattice (the union of two ordered boxes is a sublattice), so FKG applies. The indicator of C is increasing on this restricted support. Its nonnegative covariance with f gives (3); pass to the limit using the null boundaries. Boundedness on compact support is sufficient by truncation, or by replacing f by an increasing bounded continuous function agreeing there.

## 3. Two properties of marginal probability phases

Write F_i for the marginal CDF of X_i. For an atom a of X_i define its probability phase to be the closed interval

    [F_i(a-),F_i(a)].

The interval length is the atom mass. For p strictly inside this phase, the normalized finite quantile (q_i,n(p)-E K_i,n)/sigma_n tends to a. This follows directly by bounding the quantile between any continuity thresholds on either side of a.

**No common atomic phase.** No p in (0,1) lies strictly inside an atom phase of every coordinate. Otherwise choose a fixed interval [p_-,p_+] inside all these phases. By (2), its finite quantile rectangle has mass at least (p_+-p_-)^(d^2); every coordinate of that rectangle converges uniformly to its atom value. The limiting nu would have a positive point atom, contrary to S being atomless.

**Connected marginal supports.** Each marginal support is an interval (a singleton is allowed). Here are details, useful for handling endpoints of phases. For any p<=q coordinatewise in supp(nu), every real s between sum(p) and sum(q) is the sum of a support point in the box [p,q]. To see this, enlarge the box by small positive margins with null boundaries. By (b), its S support is an interval containing both sums, so it contains s. Compactness of the enlarged box supplies a support point of that sum; shrink margins and take a convergent subsequence. Now recursively choose such midpoint-sum points between p and q. On dyadic sum parameters this gives a coordinatewise nondecreasing map into the support, with each coordinate 1-Lipschitz in the sum parameter (all coordinate differences are nonnegative and sum to the parameter difference). Extend continuously to obtain a path from p to q. By (a), for arbitrary two support points their min and max are support points and comparable. The path between min and max covers all intermediate coordinate values. The closure of the coordinate projection is the marginal support, so that support is an interval.

Consequently the marginal quantile function is continuous on (0,1), and the normalized finite quantiles converge to it there. Explicitly, for any p in (0,1) and generalized inverse value a, there are continuity thresholds arbitrarily close below and above a with CDF strictly less and strictly greater than p, respectively, using interval support (also when the marginal is deterministic). Weak convergence then brackets the finite quantile.

For a chain element a_{i,j} define

    c_i,n(j)=Pr(K_i,n<j)=Pr(x_n precedes a_{i,j}).

These values are nondecreasing along the chain, with artificial endpoints c_i,n(0)=0, c_i,n(|A_i|+1)=1. Every actual gap between consecutive c-values equals an atom of K_i,n. We use three elementary consequences:

1. If F_i(u)=p is in (0,1) and u is a continuity point, there are actual chain elements with c-values converging to p: take j_n=1+floor(E K_i,n+sigma_n*u), which is a valid element index for large n because its CDF value tends to p in (0,1).
2. A p in (0,1) outside the closed phases of all atoms is such a continuity CDF value (take its quantile). At a phase endpoint in (0,1), continuity CDF values approach it from the side outside that atom's phase, by connected support and continuity limits from that side.
3. If gaps of size at least epsilon persist along a subsequence, their normalized atom locations stay bounded by tightness (since each has mass at least epsilon). Pass to a limit location a and limiting gap endpoints u,v. Bracketing the finite atom by continuity thresholds a-eta,a+eta, then shrinking eta, gives

       F_i(a-) <= u <= v <= F_i(a),  v-u>=epsilon.        (4)

   Thus every limiting large gap lies inside a marginal atom phase of at least its length, including possible gaps at the artificial endpoints.

## 4. Upper-face rigidity in arbitrary dimension

This is the replacement for two-dimensional pure-strip rigidity.

**Lemma.** Let rho be a compactly supported nonzero finite measure on R^d satisfying (a), (b), (c) of Section 2, and with an atomless S law. Let b_i be the maximum of coordinate i on its closed support. Suppose a nonempty index set B has a positive joint upper-face atom:

    rho(X_i=b_i for all i in B)>0.

Then there is a nonempty open interval of sums with positive rho mass on which all coordinates in B equal their upper bounds almost surely. More precisely some delta_0>0 has

    rho(S>s_max-delta_0)>0,
    X_i=b_i for every i in B, rho-a.s. on this event,

where s_max=sum_i b_i.

**Proof.** Normalize rho to a probability. Enlarge B to an inclusion-maximal index set T with a positive joint upper-face atom, and write U for its complement. U is nonempty, otherwise rho would have a point atom and S an atom. By maximality, on the face X_T=b_T, every U-coordinate is strictly below its own upper bound almost surely.

We show that for almost every u under the U marginal, the regular conditional probability of the T-face given X_U=u is either zero or one. Conditional on X_U=u, the law of S_T=sum_{i in T} X_i is log-concave. To justify this, use nested shifted dyadic partitions of U-space with all boundary hyperplanes carrying zero marginal mass (a generic shift avoids the countably many coordinate atoms). For almost every u the cells containing u have positive mass, and conditional expectations on these increasing sigma-algebras converge to the regular conditional expectations given X_U, by the martingale convergence theorem. Apply this simultaneously to a countable convergence-determining set of continuous test functions of the bounded S_T. The cells shrink to u, and on each cell S differs from S_T+sum(u) by at most d times its mesh. By (b) the law of S restricted to that cell is log-concave; after translation and weak passage to the conditional limit the S_T law is log-concave as well.

A log-concave probability measure on the real line is either a point mass or has a density on an interval; in particular a nontrivial atom forces a point mass. If the conditional T-face probability is positive, S_T has an atom at its maximum possible value sum_{i in T} b_i. Its conditional law must therefore be that point mass. Since every X_i<=b_i, all T-coordinates equal their maxima almost surely. This proves the zero-or-one assertion.

There is thus a point u_0 in the U marginal of the face such that u_0,j<b_j for all j in U, its conditional T-face probability is one, and its dyadic-cell conditional means of S_T converge to sum_{i in T} b_i. For any U-box C strictly above u_0 in every coordinate, with positive mass and null boundary, take the shrinking dyadic cells about u_0. Eventually each lies strictly coordinatewise below C. By (3), the conditional mean of S_T on C is at least the mean on each such cell; in the limit it equals the maximum sum_{i in T} b_i. Thus X_T=b_T almost surely on C. Exhaust the open upper orthant {X_j>u_0,j for every j in U} by countably many such continuity boxes (boxes of zero mass are immaterial). The whole orthant is pure T-face.

By compact support and (a), the coordinatewise top point b is itself in the support: take a maximizer of each coordinate and their coordinatewise max. Thus every neighborhood of b has positive mass. Set delta_0 to any positive number smaller than min_{j in U}(b_j-u_0,j). Because each coordinate is at most b_i, S>s_max-delta_0 forces every U-coordinate above u_0,j, and hence all T-coordinates at their maxima. This event has positive mass by the support of b. Since S is atomless, its mass is on the open interval (s_max-delta_0,s_max). In particular all B-coordinates are fixed there. QED.

## 5. Reachability in the probability coordinate

Suppose, for a contradiction, the theorem is false. Then for a fixed epsilon in (0,1/2), after taking a subsequence there is no chain with every insertion-gap probability <=epsilon. We use the finite directed graph whose vertices are incomparable elements and two artificial sentinels. An edge goes from y to z if y<z and c(z)-c(y)<=epsilon, where c(y)=Pr(x precedes y). The lower sentinel has value 0 and is below all elements; the upper sentinel has value 1 and is above all. A vertex is **reachable** if there is a directed path from the lower sentinel to it. A directed path is a chain, and the consecutive c-differences are exactly its insertion-gap probabilities. Thus the upper sentinel is not reachable.

Use a convergent normalized joint subsequence as in Section 2. Fix tau=epsilon/10. For each marginal, call an atom phase **large** if its length is at least tau; there are finitely many. A **good interval** is a positive-length open interval between successive closed large phases (or between a phase and 0 or 1, or (0,1) if no large phase). Its interior contains no large atom phase. Distinct large phases of one marginal cannot be adjacent with a common interior probability endpoint unless the two distinct atom values have no mass between them, which is excluded by connected marginal support.

A good interval J of chain i is called accessible if along some subsequence there are reachable elements of that chain whose c-values converge to a point p strictly inside J.

**Propagation within a good interval.** If c-values of reachable elements converge to p in J, and actual elements of that chain have c-values converging to q in J with q>p, then for all sufficiently large n along this subsequence the latter elements, and all intervening chain elements, are reachable. Otherwise an intervening consecutive chain gap >epsilon persists, with limiting endpoints in [p,q]. By (4) it lies in a large phase, impossible in J. The same reasoning includes the upper sentinel if J has right endpoint 1: a persistent gap >epsilon between the witness and the sentinel would contain a positive-length interval in J, contrary to (4). Thus no accessible good interval ends at 1.

There is at least one accessible good interval. Choose p in (0,epsilon/2) outside the countably many endpoints of all atom phases. By the no-common-phase property, some coordinate does not have p inside any atom phase. Then p is a continuity CDF value for that coordinate, and lies in the interior of a good interval. By Section 3, actual chain elements have c-values tending to p, and they are reachable directly from the lower sentinel for large n.

Let t be the largest right endpoint of an accessible good interval (the set of such intervals is finite). Choose an accessible interval J_* of chain i_* with right endpoint t, and pass to a subsequence witnessing its accessibility at p_* in J_*. No good interval with right endpoint greater than t is accessible, even along a further subsequence. We have 0<t<1. The endpoint t is the beginning of a large atom phase of chain i_* (otherwise J_* would end at 1). Continuity CDF values approach t from below by Section 3, and propagation makes their elements reachable. Hence t<=1-epsilon, since otherwise such an element could reach the upper sentinel.

Choose a fixed delta>0 sufficiently small so that

    delta<min(epsilon/20, t/4, (1-t)/4, (t-p_*)/4),

and no endpoint of any large phase lies in [t-3delta,t+3delta] except possibly t itself. This is possible because there are only finitely many large phases. Let B consist of the coordinates whose large phase interior contains t+delta. Such a phase contains the entire interval (t,t+3delta], except possibly t itself. In particular i_* belongs to B.

We use the quantile rectangle

    Q_n = Q_n[t-delta,t+delta].

In each chain its **active elements** are those with indices q_i,n(t-delta)<j<=q_i,n(t+delta). By the quantile definition their c-values lie in [t-delta,t+delta]. We claim:
- Every active element of i_* is reachable for all sufficiently large n on the chosen subsequence.
- No active element of a chain outside B is reachable for all sufficiently large n on that subsequence.

For the first claim, choose a continuity CDF value q in (t-delta,t), necessarily in J_*. Its corresponding elements are reachable by propagation from the witness p_*, together with all chain elements between them. The witness c-value is less than t-delta for large n. Any later active element has c-value at most t+delta, hence can be reached directly from the element near q by a gap at most 2delta+o(1)<epsilon. This covers all active elements.

For the second claim, each chain i outside B has a good interval J_i containing (t,t+3delta), with right endpoint b>t+3delta (or b=1), hence b>t. We can choose a continuity CDF value q in J_i satisfying t+delta<q<t+epsilon/2. If b<t+epsilon/2, then b<1 because t<=1-epsilon, and continuity CDF values approach b from below. Otherwise the interval (t+delta,t+epsilon/2) lies in J_i and has length greater than tau. Every open probability interval inside J_i of length greater than tau contains a continuity CDF value: if a chosen interior probability is in a closed atom phase, that phase has length <tau, so at least one of its endpoints is strictly inside the interval, and continuity CDF values approach that endpoint from outside the phase; if it is in no closed atom phase it is itself a continuity CDF value. Now actual elements with c-values tending to q occur strictly later in the chain than any active element. If an active element were reachable for infinitely many n, the elements tending to q would be reachable on that subsequence, by a single gap less than epsilon/2+delta+o(1)<epsilon. This makes J_i accessible, contradicting maximality of t. The two claims are proved.

## 6. The forbidden reachable-element tilt

Consider the restricted subprobability laws of the normalized prefix vector on Q_n. By (2) their masses are bounded below by (2delta)^(d^2). Their normalized rectangle bounds are bounded (all quantiles used have fixed probabilities in (0,1) and the coordinates are tight). Take a weak limit rho, supported in a compact box, dominated by nu, satisfying all properties of Section 2.

For i in B, let a_i be its atom value in the large phase containing t+delta. Its normalized upper quantile converges to a_i, hence rho is supported on X_i<=a_i. The sub-rectangle Q_n[t+delta/2,t+delta] has mass at least (delta/2)^(d^2); both normalized bounds of every B-coordinate converge to a_i, since the two probabilities are strictly inside its atom phase. Therefore

    rho(X_i=a_i for all i in B) >= (delta/2)^(d^2)>0.      (5)

This follows by taking closed neighborhoods of the face, using the weak closed-set bound, then shrinking them. In particular a_i is the actual maximum of coordinate i in supp(rho).

Let R_n be the set of reachable active elements (across all chains). There can be no comparison r<z with r in R_n and z active but not reachable: both c-values lie in the same interval of length 2delta<epsilon, so z would be reachable. Hence R_n is an upset of the active induced subposet. Within each chain it is a terminal segment of the active index interval. Write j_i,n for the index just before this terminal segment, using the upper quantile index if it is empty. On Q_n the number of reachable active elements preceding x is exactly

    N_R,n=sum_i max(0,K_i,n-j_i,n).

Take a further subsequence so that z_i,n=(j_i,n-E K_i,n)/sigma_n converges to z_i (these thresholds lie between the bounded normalized quantile bounds). Then N_R,n/sigma_n converges, uniformly as a function on the bounded rectangles, to the continuous function

    G(X)=sum_i max(0,X_i-z_i).

By the claims in Section 5, chains outside B have empty reachable active segments for all large n; their terms in G vanish on supp(rho). For i in B, z_i<=a_i, and X_i<=a_i. Thus

    G<=M:=sum_{i in B}(a_i-z_i),
    G=M whenever X_i=a_i for all i in B.                  (6)

Moreover G is not constant on rho: on chain i_* all active elements are reachable, so z_i_* is the normalized lower quantile limit at t-delta. The sub-rectangle Q_n[t-delta,t-delta/2] has mass at least (delta/2)^(d^2). Its upper i_* quantile converges to a value strictly less than a_i_* (both probabilities precede the beginning t of that atom phase). Therefore there exists r>0 such that on a subset of rho of positive mass, X_i_*<=a_i_*-r. Shrinking r if necessary, (6) and the full active segment of i_* imply

    rho(G<=M-r)>0.                                       (7)

For clarity, the i_* lower limit is strictly below a_i_*; on the lower sub-rectangle that term is X_i_*-z_i_*, while all other terms are bounded by their maxima. The asserted positive limiting mass again follows by closed neighborhoods of the sub-rectangle's limiting coordinate bound.

By (5) and the upper-face rigidity lemma of Section 4, there is an open interval of sums J_top with positive rho mass on which every B-coordinate is at its maximum. Thus G=M almost surely on S in J_top.

On the other hand, for every fixed lambda<0 we can apply weighted Stanley to the augmented poset defining Q_n. Give weight exp(lambda/sigma_n) to reachable active elements still incomparable to x, and weight 1 to the other still-incomparable elements. There is no comparison from the first class to the second: all still-incomparable elements are active, their comparisons are inherited, and R_n is an upset there. Thus these weights are order-reversing. Assign forced predecessors common weight 1, forced successors common weight exp(lambda/sigma_n), and any intermediate weight to x. All contributions from forced predecessors are constant. Consequently the rank law on Q_n tilted by exp(lambda*N_R,n/sigma_n) is log-concave. The tilt is bounded on the normalized rectangles and converges uniformly to exp(lambda*G). By the interpolation/weak-closure argument of Section 2(b), the pushforward under S of

    exp(lambda*G(X)) d rho(X)

is a log-concave finite measure mu_lambda for each fixed lambda<0. The subsequence defining rho and G is the same for all lambda.

Choose a compact interval I strictly inside J_top with rho(S in I)=u>0. Choose a bounded interval H such that rho(S in H, G<=M-r)=v>0, possible by (7). For sufficiently small fixed theta in (0,1),

    I'=(1-theta)I+theta H

is still inside J_top. Since G=M there, rho is a subprobability, and lambda<0, the log-concave interval inequality gives

    exp(lambda*M) >= mu_lambda(I')
      >= mu_lambda(I)^(1-theta) mu_lambda(H)^theta
      >= u^(1-theta) v^theta exp(lambda*M - theta*lambda*r).

After cancellation this is impossible as lambda tends to minus infinity.

This contradicts the assumed absence of a chain with all insertion gaps <=epsilon. For each fixed d and every epsilon>0 such a chain therefore exists eventually along any sequence with divergent rank standard deviation. Choosing a minimizer of D(x,C) (or using the finite reachability graph) yields D(x_n,C_n)->0. QED.

## 7. Scope, consequences and status

- The theorem handles all fixed incomparable-set widths, not just the previously settled width-two case or series-parallel posets. In combination with Agent 5's explicit width-three obstruction, it gives candidate complete answers to both clauses of Aires–Kahn Question 12.3: **yes** to existence and **no** to the longest-chain strengthening.
- The proof is qualitative: no explicit rate in sigma or the maximum rank atom is claimed. The reachability graph is an explicit polynomial-time search once exact comparison probabilities are given (or computed from extension counts).
- The key rigidity property comes from conditioning the sum law on arbitrarily small coordinate boxes, not from incorrectly assuming individual chain-count marginals are log-concave. The maximal upper face can involve more coordinates than the reachable weight class; this is what makes the argument work beyond dimension two.
- The only specialized external inequality beyond FKG is Chan–Pak's weighted Stanley theorem (2024), whose published statement was checked. The original source question was checked in the arXiv v1 HTML. Targeted searches on 2026-11-30 did not identify this diffuse-chain existence solution; comprehensive novelty adjudication and two independent mathematical reviews are still required before promotion. No internally verified count increment at this checkpoint.
