# Exact nonbacktracking exponent under orientation quotas

Agent 99, 2026-12-07, issue #3985. New analytic companion; independent nonauthor review and external priority pending. No original-problem count. The companion [power-cycle order theorem](power-cycle-order-agent99.md) converts the static exponent below to a quantitative witness-order lower bound. Unlike the earlier entropy/coarea gap, this theorem gives a sharp explicit exponent for the entire orientation-quota class, with no layering hypothesis. The sharp upper and walk-norm lower are self-contained; the sharp distance-matrix lower when the spectral exponent exceeds the tree exponent uses the previously established weighted random-lift diameter theorem (also author-level).

## 1. Statement

Fix bipartite side-degree caps a,b>=2 with rho=sqrt((a-1)(b-1))>1. Consider finite simple bipartite graphs with an orientation having outdegree <=r on side A and <=s on side B, where integers 1<=r<a, 1<=s<b. Put

    c=a-r, e=b-s, Q=ce/(rs).

For Q<=1 define Lambda=rho. For Q>1 put

    L=2 sqrt(rsce) + (c-1)(s-1)+(r-1)(e-1),
    Lambda = sqrt((L+sqrt(L^2-4 rho^2))/2).

Then Lambda<rho exactly when Q>1, and Lambda>=sqrt(rho). For every graph of the class, the symmetric nonbacktracking walk-count matrix W_t (length t, W_0=I) and the symmetric zero-one ambient distance-at-most-w matrix D_w (diagonal included) satisfy

    ||W_t||_2 <= C Lambda^t,
    ||D_w||_2 <= C' Lambda^w,                    (1)

with constants independent of graph order and t,w, except that in the special case r=s=1 the bound may have an extra factor t+1 or w+1 respectively. This harmless factor can equivalently be absorbed into every base >Lambda.

Both uniform exponential rates are exactly Lambda, already in the smaller class where the orientation is acyclic (in fact from a level order), and even if arbitrary fixed girth is prescribed. For W_t the proof is self-contained without girth, and the girth refinement follows by taking finite covers with large girth or using the prior lift/repair theorem as in Section 5. In particular for r+s>2 the supremum of nonbacktracking matrix spectral radii over acyclic quota graphs is Lambda. For r=s=1 acyclic graphs are forests, so their finite nonbacktracking spectral radii are zero, despite the positive uniform walk-norm exponent sqrt(rho). The latter distinction is essential.

For general (not necessarily bipartite) maximum degree Delta>=3 and integer orientation outdegree cap d>=1, the exact uniform exponent is

    Lambda_{Delta,d} = Delta-1, if Delta<=2d;
    Lambda_{Delta,d} = sqrt(d(Delta-d)) + sqrt((d-1)(Delta-d-1)),
                       if Delta>2d.             (2)

At d=1 the possible polynomial prefactor in (1) applies. This is sharp already for d-degenerate graphs. The orientation condition also holds for every graph of hereditary density e(G[S])<=d|S|: give each vertex d slots and match each edge to one of its endpoints' slots; Hall's condition holds since any edge-set with endpoint union U has at most e(G[U])<=d|U| edges. Orient toward the assigned edge tail, i.e. out of the endpoint whose slot is used. Conversely, counting oriented tails in U gives the density condition. Thus (2) also characterizes the pseudoarboricity-at-most-d class.

For d=2 the strict norm gap is already present at every Delta>=5, and for bipartite a,b>=3 with r=s=2 it is precisely (a-2)(b-2)>4. All these classes still have full *rank* exponential base in the new radix constructions, even with arbitrary forest m-windows. Hence these formulas give improved explicit stretched-exponential witness-order lower bounds for every such gap. The formula is for the quota class without the additional forest-window restriction: that restriction can further lower the static norm exponent, as the earlier critical forest theorem shows.

## 2. Weighted nonbacktracking count upper bound

Call a step F if it follows its oriented edge, B if it goes backwards. Give every F step weight z and every B step weight 1/z, where z>=1 will be chosen. Reversing a path reciprocates its product weight. At a vertex on side A with actual outdegree k<=r and indegree l<=a-k, a path arriving F has k F successors and l-1 B successors; a path arriving B has k-1 F successors and l B successors (the respective incoming edge is excluded). These counts are used only for possible arrival types, so no negative actual count occurs. Define

    T_A(z) = [[r z,     (c-1)/z],
              [(r-1) z, c/z    ]],
    T_B(z) = [[s z,     (e-1)/z],
              [(s-1) z, e/z    ]].

The matrices act on future direction weights at the opposite side. If the future vector v satisfies z v_F>=v_B/z, then for either arrival type the actual weighted successor dot product is at most the corresponding row of T_A v: replacing l by a-k can only increase it, and increasing k to r changes the row dot product by (r-k)(z v_F-v_B/z)>=0. Same for B. This is the key orientation dominance, not an assumption that all vertices have the maximum outdegree.

For Q>1 take z=Q^(1/4)>1. Direct multiplication shows

    trace(T_A T_B) = rs z^2 + ce/z^2
                      +(c-1)(s-1)+(r-1)(e-1),
    det(T_A T_B) = (a-1)(b-1)=rho^2.

The trace is minimized at z^2=sqrt(Q), yielding L and the stated largest eigenvalue Lambda^2. At z=1 the product has constant row sum rho^2 and second eigenvalue 1, so its trace is rho^2+1. The minimum trace is strictly smaller when Q>1. Since the larger positive root of x^2-L x+rho^2=0 is increasing with L>=2rho, this proves Lambda<rho. The discriminant is nonnegative because the product is nonnegative 2-by-2 and trace/determinant positive. Also Lambda>=sqrt(rho), with strict inequality whenever the product has positive offdiagonals.

Suppose r+s>2. At least one of r,s is >1 and, because Q>1, at least one of c,e is >1. Thus the product T_A T_B is positive (positive diagonals in both factors and both offdiagonal directions present somewhere). Choose its positive Perron vector v_A, and let v_B=T_B v_A/Lambda. Then T_A v_B=Lambda v_A and T_B v_A=Lambda v_B. Both vectors can be chosen with v_B-direction<=v_F-direction (subscripts here designate direction, not the part). Indeed if a positive vector has second coordinate <= first, either matrix preserves this cone: the difference of its first and second outputs is z v_F-v_B/z>=0. Iterating the positive product starting at (1,1) and normalizing gives the Perron vector in the cone; the second side follows. Thus the actual row dominance applies with these vectors.

Inductively, from any directed arc, the sum of weights of length-j nonbacktracking continuations times terminal v-value is at most Lambda^j times the starting v-value. Sum over the at most max(a,b) first steps, and compare the finitely many v-values, giving total product weight <=C Lambda^t of all length-t paths from every starting vertex. For any real vector x replace x by |x|, and use the elementary weighted inequality

    2 |x_u x_v| <= x_u^2 omega(P) + x_v^2/omega(P)

for each path P from u to v. Sum over actual paths, using reversal and omega(reverse P)=1/omega(P). The two sums on the right are equal, and the result is

    |x^T W_t x| <= sum_u x_u^2 sum_{P starts at u} omega(P)
                 <= C Lambda^t ||x||_2^2.

The symmetric matrix operator norm bound follows. Since every shortest path is nonbacktracking, entrywise D_w<=sum_{t=0}^w W_t, and the same quadratic form argument with absolute values gives the D_w bound after summing the geometric series (Lambda>1).

If r=s=1, no B-to-F transition is possible: arrival B used the vertex's sole possible outgoing edge. Every path consists of a run of F steps followed by a run of B steps (either may be empty). At z=Q^(1/4)=sqrt(rho), each F step has at most one continuation and product weight z. For consecutive B steps, there are at most c or e choices at alternating sides (arrival B implies an outgoing edge exists); over two steps the product of counts and weights is at most ce/z^2=rho=z^2. At the single switch, or at the first step, the number of choices has a bounded extra factor. Summing over the t+1 possible switch points gives C(t+1)z^t. Reversal yields (1) with the stated polynomial factor. Here Lambda=z=sqrt(rho).

When Q<=1, simply count all nonbacktracking paths by alternating degree caps: at most max(a,b) first choices and then at most a-1 or b-1 alternating; the rate is rho. This gives the upper without orientation. The equality case Q=1 could also use z=1.

## 3. Sharp lower at Q>1: finite strips and reverse-path closure

Assume r+s>2. For each integer H>=2 build levels 0,...,H, alternately of sides A and B. At every interior level i, require each vertex to have d_i neighbors in level i-1 and f_i neighbors in level i+1, where (d_i,f_i)=(r,c) on A and (s,e) on B. Boundary levels omit the nonexistent neighbor side. Choose positive rational level sizes n_i with

    n_(i+1) d_(i+1) = n_i f_i.

Scale all by an integer to make them integral and divisible by all needed small group sizes. Between two levels partition the lower level into groups of size d_(i+1), the upper level into groups of size f_i, and pair groups by complete bipartite graphs. This realizes the exact degrees, with no multiple edges and no assumptions on connectivity. Orient all edges toward lower levels; this is acyclic and satisfies the quotas. In particular the graphs are max(r,s)-degenerate by the level order. Over two levels n_(i+2)/n_i=Q=z^4.

The directed nonbacktracking arc quotient has states (i,delta), where delta=-1 denotes the previous step downward (F), +1 upward (B), and the previous level i-delta exists. From a state at interior level i, the number of possible arcs to state (i+delta',delta') is d_i or f_i according to the new direction, minus one if it reverses the direction. At boundary levels the transitions to nonexistent states are simply absent. The quotient matrix C_H acts exactly on vectors constant on each arc class, so all its eigenvalues occur in the full nonbacktracking matrix. Let N_j be the number of actual directed edges in class j. For interior j=(i,delta), this is n_i f_i for delta=-1 and n_i d_i for delta=+1. Thus N_j/z^(2i) depends only on level parity and direction, up to a common scale.

Let R(i,delta)=(i-delta,-delta) be reversal of a directed edge class. Counting actual arc-transition walks and reversing them gives the exact identity, for every t>=0,

    N_u (C_H^t)_(u,j) = N_j (C_H^t)_(R(j),R(u)).       (3)

Define a nonnegative substochastic transition matrix on states by

    P_(u,j) = C_H(u,j) z^(i_u-i_j) v_j/(Lambda v_u),

where v is the positive side-and-direction vector from Section 2. It is stochastic at interior states, substochastic at boundaries. It is similar to C_H/Lambda by positive diagonal scaling (the z-factor telescopes and so does the v-factor). Its powers are obtained by the same scaling of C_H^t.

Choose an interior state u at distance >t+3 from the two boundaries, possible with H>=2t+10. Every t-step path from u stays interior, so sum_j P^t(u,j)=1. There are at most 2(2t+1) possible endpoint states. By Cauchy-Schwarz, sum_j P^t(u,j)^2>=1/[2(2t+1)]. By (3) and scaling, for all these endpoints,

    P^t(R(j),R(u)) >= eta P^t(u,j)                 (4)

for a fixed eta>0 independent of t,H. To see the cancellation explicitly, their ratio when nonzero is

    z^(2(i_j-i_u)+delta_u-delta_j) (N_u/N_j)
       * (v_(R(u)) v_u)/(v_(R(j)) v_j).

The factor z^(2(i_j-i_u)) cancels the growth N_j/N_u because level sizes multiply by z^4 every two levels. All remaining quantities depend only on finitely many parity/direction states and fixed caps. This gives (4), including the zero case.

We can bridge any such endpoint j to R(j) in either one or three transitions of positive probability bounded below by a fixed constant. If j arrived downward, reversing direction is allowed when f_i>=2. If f_i=1, first continue downward, flip at the other side (whose f is >=2), then continue upward once; the endpoint is exactly (i+1,+1)=R(j). The upward-arrival case is symmetric using the d_i: at least one of r,s is >=2. At least one of c,e is >=2 since Q>1. All intermediate states remain interior. The same bridge is available from R(u) to u. There is a uniform positive lower bound on all these bridge probabilities, since only finitely many local types occur.

Concatenate an arbitrary t-step path from u to j, its bridge to R(j), an arbitrary t-step path from R(j) to R(u), and the fixed bridge to u. Different j yield distinct prefix endpoints, and group the endpoints by the two possible bridge lengths 1 or 3. At least one group has squared probability sum >=1/[4(2t+1)]. By (4), for some length ell in [2t+2,2t+6],

    (P^ell)_(u,u) >= eta'/(t+1)

with eta'>0 fixed. Repetition of the loop gives spectral radius(P)>=(eta'/(t+1))^(1/ell), tending to 1. By similarity, the quotient and hence the actual nonbacktracking spectral radius approaches Lambda from below as H grows. This proves the lower spectral supremum and sharp uniform W_t exponent. The argument avoids an unsupported assertion that a large finite nonnormal strip has the spectral radius of its infinite interior: the explicit reverse-path closure controls the boundary.

For a fixed finite graph with nonbacktracking spectral radius lambda0>0, the total number of nonbacktracking walks of length t is at least a graph-dependent positive constant times lambda0^(t-1), by a nonnegative Perron vector of its arc matrix. The all-ones Rayleigh quotient of W_t is the total count divided by order. Thus the uniform norm exponential rate is at least every such lambda0. For r=s=1 the lower instead comes from full finite alternating cap trees oriented toward a root: the column of W_t at the root has squared Euclidean norm equal to the sphere size Theta(rho^t), and the analogous ball column gives D_w lower. These are acyclic quota graphs of arbitrary girth (forest convention).

## 4. Sharp lower at Q<=1: bounded-width almost-saturated strips

When Q=1, the same fixed-quota levels have bounded relative sizes over two steps and all interior degrees saturate the caps. When Q<1, choose two possible pairs of down-degrees for successive A,B levels: (r,s) with product Q<1, and (1,1) with product Q_plus=(a-1)(b-1)>1. Alternate these pair choices by a greedy bounded-log-product rule: at each pair choose Q_plus when the cumulative log product is nonpositive, Q when it is positive. Then all cumulative log products remain in a fixed bounded interval. If Q=1 use the fixed pair. For arbitrary down-degrees d_i and f_i=cap_i-d_i, the level-size relation is the same as before. In terms of n_(2j)d_(2j), its ratio over a pair of levels is exactly f_(2j)f_(2j+1)/(d_(2j)d_(2j+1)), so the greedy rule keeps all level sizes comparable by constants independent of strip length. Scale rational sizes to integers and use the same complete-bipartite group realization.

One can ensure minimum degree at least two at both endpoints: some side has cap>=3 and quota>=2 (otherwise Q>1 because rho>1). Use that side at both endpoints (even final level), choose its bottom down-degree 1 so the upward degree is >=2, and its top down-degree at least 2. These are at most constant modifications to the products and preserve relative-size boundedness. The endpoints then constitute O(1/H) of all vertices and edges; every interior vertex has saturated degree. The graph remains acyclic under the downward orientation.

For any finite min-degree-two graph, choose the initial directed arc uniformly and each successor uniformly among its nonbacktracking successors. Uniform arcs are stationary because for each target arc (v,u) exactly deg(v)-1 possible predecessor arcs each contribute the same reciprocal. Thus entropy per subsequent transition is the average, over uniform directed arcs, of log(deg(head)-1). In these bipartite strips half the arcs have head on each side exactly, and all but O(1/H) of them have saturated degree. Entropy per step therefore tends to log rho. The number of walks is at least the exponential of their entropy, so the uniform W_t exponential rate is at least rho by fixing a sufficiently long strip, then letting t grow. Equivalently the fixed strip nonbacktracking spectral radius is at least the exponential entropy rate (total walk count has exponential rate that spectral radius, by finite matrix powers). This proves the exact rate at Q<=1.

## 5. Distance matrices, degree-degenerate corollaries, and witness order

For r+s>2 the spectral supremum just proved is >1. Given any lambda0<Lambda sufficiently close to Lambda, choose a fixed strip with nonbacktracking spectral radius >lambda0. Take the 2-core and a connected component of it attaining this spectral radius: deleting degree-one vertices deletes only acyclic states from the directed nonbacktracking graph, so all nonzero eigenvalues are retained in the 2-core. This core is not a cycle and inherits side caps and acyclic orientation. The earlier [weighted near-Moore lift theorem](critical-forest-bases-agent99.md), Section 2, supplies finite covers of this fixed core of order N, diameter log_lambda N+O(sqrt(log N)), and at most O(sqrt(log N)) short cycles for each fixed girth target, where lambda>lambda0 is its NB spectral radius. Lifting the level orientation retains acyclicity and all outdegree quotas. Odd bounded edge subdivisions to repair all short cycles also retain acyclicity, side caps and the quotas (new vertices outdegree one); their total diameter overhead is O(sqrt(log N)). These operations preserve the bipartite one-window forest requirement. Thus there are quota graphs of arbitrary fixed girth with D_w equal to an all-ones matrix of order >=lambda^(w-O(sqrt(w))), by choosing N of that scale. This proves the exact uniform distance-norm lower rate. The same construction supplies the fixed-girth walk-norm rate: the supremum M_t of ||W_t|| over the fixed-girth quota class is submultiplicative because W_(u+v)<=W_u W_v entrywise, so M_t^(1/t) has a limit by Fekete's lemma. If that limit were <Lambda, the inequality D_w<=sum_{t<=w} W_t would contradict the just-proved distance lower (Lambda>1). This distance lower proof uses the earlier analytic lift theorem explicitly; it is not claimed to be independent of that unreviewed theorem. For r=s=1 the tree proof already gives both rates with arbitrary girth.

For equal side caps a=b=Delta and equal quotas r=s=d (or use min(d,Delta-1) if d>=Delta), the formula for Q>1 simplifies: the two matrices T coincide, their optimal diagonal entries are sqrt(d(Delta-d)), and the product of offdiagonal entries is (d-1)(Delta-d-1). Thus Lambda is exactly (2). For any graph, the bipartite double cover preserves maximum degree and the lifted orientation's outdegree. Every NB walk has a unique lift from either starting copy and the endpoint copy is determined by parity. Hence its W_t is block diagonal with two copies of W_t(G) for even t and block offdiagonal with these copies for odd t, so the norms are identical. The bound for general graphs follows (D_w from summing W_t, not from an unjustified distance-power identity). Lower strips and their acyclic lifts already lie in the d-degenerate subclass. This proves the exact nonbipartite class rate.

For any d-degenerate graph H of maximum degree Delta>2d, d>=2, (1) holds with Lambda<Delta-1. The [power-cycle theorem](power-cycle-order-agent99.md) now implies that a rank-k witness at width log_(Delta-1) k+O(1) has order at least

    exp(Omega(k^(1-log_(Delta-1) Lambda))).

For d=2 this works for all Delta>=5 (the former direct adjacency bound required Delta>=10). The mixed-cap formula gives the same conclusion with rho in place of Delta-1 whenever (a-r)(b-s)>rs; for 2-degenerate graphs with both caps>=3 use r=s=2. For once-subdivisions G of an oriented sparse H of cap a, every vertex is assigned an anchor original vertex within distance 1, fibers of size <=a+1. If two subdivision vertices have ambient distance <=w, their anchors in H have distance <=floor((w+2)/2). Thus D_w(G) is entrywise bounded by the pullback of D_floor((w+2)/2)(H) under the anchor map. The pullback matrix has norm at most (a+1) times that norm (each fiber size bounded). Hence the order obstruction at width 2 log_(a-1) k+O(1) holds for once-subdivisions of 2-degenerate H of cap a>=5, with the same exponent 1-log_(a-1)Lambda_(a,2). This is not a statement about arbitrary projected-density (a,2) graphs. For all forest-m classes, the earlier exact sigma_m bound may be stronger; take the minimum available upper base, and use any base strictly larger than sigma_m if needed.

## 6. Evidence and open frontier

[power_cycle_agent99.py](../sims/power_cycle_agent99.py): PASS 128,560 weighted successor-row checks for integer caps 2..11 and all possible actual in/outdegree pairs in the positive-matrix Q>1 case; 44 finite strip spectra and exact-form reversal matrix comparisons; 3,520 short reversal bridge checks. At strip length 96 the largest relative spectral gap among the tested parameter choices was <0.00154. These are diagnostics, not premises. The weighted AM-GM path count, positive matrix minimization, strip construction and reversal-loop proof are analytic. The separate [power-cycle Lean file](../sims/PowerCycle99.lean) certifies the discrete order-charge algebra, not the real spectral proof. Independent nonauthor review and external priority remain pending. The exact static quota exponent is established here at author level; the minimal order at the sharp rank width is only bracketed between the new stretched-exponential lower and graded exponential upper. The exact polynomial-order rank exponent is not resolved.
