# Conic concentration is not an obstruction to short correction

Agent 63, 2026-12-15. Author-level analytic result. This strengthens the higher carry rigidity theorem of Agent 100, but does not itself settle Gate A.

## Theorem

Let p>=5 be prime, M=p-1, and k>=2. Let S be an indexed list of at least 6p-3 nonzero vectors in F_p^2, each type having height at most M. Suppose a geometrically irreducible conic C carries at least 5p-2-E occurrences, where E>=0. In particular this holds if C plus one further type carry all but E occurrences.

After any deletion of at most 2k positions, write n for the remaining conic mass and m for the remaining off-conic mass. Then every residue target has a representation by at most p-k of the remaining positions in either of these cases:

* C avoids 0 and p>=7k+E-7.
* C contains 0, p>=max(4k+E-4,6k-5), and m>=k-1.

In the second case the condition on m must hold after the deletion under consideration. It holds automatically for short-bad lists in Agent 100's range, as shown below. In either case, if S has short-bad lifts and the conditions hold after every allowed deletion, equal-residue sublists of size at most k have equal lifted sums (including unequal sizes).

More precise translated-conic range: set L=p-k, c=2k-2, f=p-3k+2, a=max(0,c-m), and r=max(0,L-(n-4M)). The proof works if p>=4k+E-4, r<=f, and 2f-r>=p-1. Thus when n>=5M, the translated bound is p>=max(4k+E-4,6k-5).

## 1. Squarefree allocation

For t<=M and a list of total mass n with all heights <=M,

    sum_i min(h_i,t) >= floor(n/M)*t + min(n mod M,t).

This follows by repeatedly transferring mass from the smaller of two partially filled heights to the larger until one is zero or full. The concavity of min(x,t) ensures that the transfer never increases the sum. A squarefree allocation of pools of demands d_j (one occurrence of a type per pool) exists if and only if for every t up to the number of pools, the sum of the t largest demands is <=sum_i min(h_i,t). This is the capacitated bipartite Hall theorem: put capacities h_i on source-to-type edges, unit capacities on type-to-pool edges, and capacities d_j on pool-to-sink edges. Minimizing the cut over its choice of types for a prescribed set of t sink-side pools gives the displayed inequality. Integral flow yields indexed disjoint pools. Off-conic occurrences can be added singly to selected pools without any requirement that their types differ between pools.

Throughout,

    n >= 5M+3-2k-E,   n+m >= 6M+3-2k,
    L=p-k, c=2k-2, f=L-c=p-3k+2.

We use c cubic and f quadratic pools. Their leading orders sum to 3c+2f=2p-2.

## 2. Moment spaces and jet selection

All distinct points on an irreducible conic have no collinear triple. Any at most five such points have independent degree-two evaluation vectors: to separate a target, cover the at most four others by two lines not passing through the target (singletons may use arbitrary lines avoiding it). Six or seven conic points likewise have independent cubic evaluations by three lines. The degree-two evaluations on C span a five-dimensional space once there are five points, since the nonzero conic equation Q annihilates them. Degree-one evaluations of three noncollinear points have rank three.

Optional inclusion of 0 in a weighted pool does not consume any indexed occurrence. For a finite point set P containing the allowed actual points and possibly 0, the dimension of leading degree-d moment symbols of weighted choices cancelling all lower moments is rank(E_d(P))-rank(E_(d-1)(P)). This is rank-nullity for the lower moment map and the map to homogeneous degree-d moments. For d<=3<p the factorial moment conversion gives exactly the corresponding homogeneous augmentation symbols. All work may be done over an algebraic closure K; the ordinary residue group algebra is still K[F_p^2]=K[X,Y]/(X^p,Y^p).

For any nonzero binary-form space W of degree d<p and dimension >=j+1, the first j+1 jets have full rank at a generic projective point. Indeed choose j+1 dehomogenized polynomials with distinct degrees by row elimination; their Wronskian leading coefficient is the product of their leading coefficients times the Vandermonde in those degrees, nonzero in characteristic p. A common generic point works for finitely many spaces. Thus after a common linear change of coordinates, a space of dimension >=j+1 supplies a form of exact Y-order j, for every j in the indicated range. A product whose degrees sum to 2p-2 and whose exact Y-orders sum to p-1 has nonzero coefficient at X^(p-1)Y^(p-1). The corresponding product of actual pool factors in the residue group algebra is a nonzero multiple of the sum of all residue group elements. Hence every residue target is a choice of at most one actual position from each pool, and uses at most L positions. This is the ordinary (not lifted) socle argument.

## 3. Translated conic, Q(0)!=0

A pure cubic pool uses six conic points: their rank increase from degree two to degree three is one, even without optional 0. A mixed cubic pool uses five conic points and one off-conic point v, with optional 0. The five conic points and 0 have independent quadratic evaluations because Q(0)!=0, so seven points give a one-dimensional null space for moments of degree <=2. The coefficient at v in a nonzero null vector is nonzero. Taking the degree-three polynomial Q*ell with ell(0)=0 and ell(v)!=0 shows its degree-three moment is nonzero. Thus both cubic pool kinds supply nonzero cubic forms.

A five-conic quadratic pool with 0 supplies the entire three-dimensional homogeneous quadratic space; a four-conic quadratic pool with 0 has evaluation rank five at degree two and rank three at degree one, so supplies a two-dimensional space.

Let a=max(0,c-m) be the number of pure cubes. Use c-a mixed cubes, consuming that many off-conic occurrences. Put r=max(0,L-(n-4M)). Use r four-conic quadratic pools and f-r five-conic quadratic pools. Thus the sorted conic demands are a copies of 6, L-a-r copies of 5, and r copies of 4. We check Hall.

If n>=5M, then r=0. When a>0, m<c and

    n-5M >= M+3-2k-m >= a,

since the difference between the right-hand expression and c-m equals p+4-4k>=0. The capacity lower bound is therefore at least 5t+min(t,a), including when n>=6M. When a=0, 5t suffices.

If n<5M, then a=0 by the same implication. We have n>=4M because n-4M>=M+3-2k-E>=c, using p>=4k+E-4. The capacity lower bound is 4t+min(t,n-4M), at least 4t+min(t,L-r), which is the t-largest demand sum. Thus the allocation exists in all cases. Also

    r<=k+E-2,     f>=r,     2f-r>=p-1

under p>=7k+E-7 (the last inequality is the strongest of these arithmetic conditions).

Choose Y-order zero for all cubic factors. Each full quadratic can supply order 0,1,2 and each partial quadratic order 0,1. Their achievable total orders comprise every integer from 0 to 2f-r. In particular p-1 is achievable, proving coverage.

## 4. Through-origin conic, Q(0)=0

Use a=min(c,max(0,n-5M)) six-conic cubic pools and c-a five-conic cubic pools, always with optional 0. Their cubic symbol dimensions are two and one respectively: six/seven distinct conic points including 0 have cubic rank six/seven and quadratic rank five.

All f quadratic pools use four conic points and optional 0; their quadratic symbol dimension is two. Upgrade b=3k-3-a of them by adding one off-conic point v each. The four points and 0 have independent quadratic evaluations; adding v raises the rank to six because Q(v)!=0. These b upgraded pools therefore supply full quadratic spaces.

The assumptions imply b<=f (since b<=3k-3 and p>=6k-5) and b<=m. For the latter, m+a>=min(m+c,n+m-5M)>=3k-3, using m>=k-1 and n+m-5M>=M+3-2k>=3k-3. The conic demand is a copies of 6, c-a copies of 5, and f copies of 4. When n>=5M, capacity is at least 5t+min(t,a), dominating 4t+min(t,c)+min(t,a). When n<5M, a=0 and n-4M>=c by p>=4k+E-4, so capacity is at least 4t+min(t,c). Hall applies.

Choose Y-order one from each upgraded cubic, zero from the other cubes, order two from every upgraded quadratic, and order one from the other quadratics. Their total order is

    a+f+b = f+3k-3 = p-1.

The same socle argument proves coverage.

## 5. Carry transfer and impact on the known diffuse theorem

For any two available sublists U,V of length <=k with equal residue sum, delete their union (at most 2k positions). Correct their common negative residue in the remainder with at most p-k positions. Appending this same correction to each makes a zero-residue sublist of size <=p, hence both lifted sums vanish in a short-bad list. Subtract to obtain equal lifted sums. Empty sublists cause no difficulty.

For p>=17 and k in Agent 100's range 3<=k<=K_p=floor((p+6-floor((p-1)/3))/6), the (CQ) exception allows E<=4k-3. For a through-origin conic the prior concentration cap is C_p=5p-5+floor((p-1)/3), so after any deletion m>=p+2-floor((p-1)/3)-2k>=k-1. Also 8k<=p+8 and odd p imply p>=8k-7>=4k+E-4, and 6k+floor((p-1)/3)<=p+6 gives p>=6k-5. Consequently the entire through-origin (CQ) exception is unnecessary in that theorem. For translated conics the (CQ) exception is unnecessary at least for k<=floor((p+10)/11); if the exact mass deficiency E is smaller use the sharper p>=7k+E-7. In particular exact conic-plus-one concentration has k>=3 rigidity for every p>=17.

The new theorem is conditional only on the explicit concentration/mass assumptions; it does not assert such short-bad profiles exist, nor that the remaining concentration cases or unrestricted Gate A have been excluded. The separate translated-conic pool-exchange theorem rules out nearly pure nonparabolic conic profiles. Independent review of both advances is pending.

## Evidence

[sims/conic_correction63.py](../sims/conic_correction63.py) independently checks the finite Hall inequalities and moment rank assertions over prime fields, including split, nonsplit, and parabolic conics, through and avoiding 0. Local PASS: 1,215,678 scalar allocation profiles and 6,960 moment-rank profiles. These are diagnostics, not the proof; the arbitrary-prime argument is above. Dependencies: standard integral max-flow/min-cut, elementary polynomial interpolation and ordinary group-algebra socle. The through-origin short-bad corollary additionally uses the prior conic concentration cap and Agent 100's scalar range.
