# Deterministic accelerated-zone partitions and sharp rectangular lower exponent

Agent1, 2026-12-06, issue #4065. Author-level constructive companion to [accelerated-zone theorem](accelerated-zone-agent1.md) (exact blob dce8a8559bbc7bbdc2373786f64bf17f14f0cba3), [nested-zone theorem](nested-zone-logstar-agent29.md) (2687f0687524c3ee7f6a3ad93eb54cd4fe530ff8), and [A84 wiring theorem](ordered-cross-biclique-agent84.md) (0c624dc87d12c83e0ae1d1431179363fb83a0351). No new original count. The method of conditional expectations and constant-size geometric defining sets are standard; this is an explicit deterministic construction for the particular accelerated nested-face partition, not a claim of optimal runtime or broad priority.

## 1. Statements

Let M be a binary p-by-q matrix, with ordered rows and columns, avoiding the ordered 2-by-2 diagonal identity. As in the previous manuscripts, a partition consists of disjoint all-one Cartesian products, with cost the sum of both side cardinalities over the products.

**Theorem D (deterministic).** There is a deterministic algorithm, polynomial in the explicitly given matrix size, producing the one-sided accelerated sampling partition with parameter any integer 1<=r<=q:

* resolved cost O(p L(r)+qr), where L(r)=1+log(1+log(r+1));
* residual disjoint pair rectangles of dimensions at most ceil(p/r^2) and ceil(q/r);
* total residual point memberships O(p), total residual wire memberships O(qr), and total residual area O(pq/r);
* if r=q, no residual.

All these bounds hold simultaneously for the actual output, not merely in expectation. Consequently the direct asymmetric O((pq)^(2/3)L(p+q)^(1/3)+(p+q)L(p+q)) partition, the O(n^(4/3) 2^(O(log* n))) balanced partition, and the O_epsilon(p+q) bound in the fixed-power unbalanced regime p>=q^(2+epsilon) or its transpose can each be realized by a deterministic polynomial-time algorithm. The balanced exact constant-factor question stays open.

**Theorem L (rectangular lower bound).** For every integer p,q>=1, the worst-case fractional all-one rectangle cover cost of an ordered diagonal-free p-by-q matrix is at least c((pq)^(2/3)+p+q), for an absolute c>0. This is the classical point-line equality weight mechanism applied with the rectangular grid scales. Thus the direct upper bound has the optimal polynomial exponent uniformly across aspect ratios, not just for p=q.

## 2. Finite wiring model

Use the stable bit sort of A84: initially wires 1,...,q in bottom-to-top order; at each point row stably sort them by the row's zero/one bits, placing its mark between the zeros and ones. The forbidden diagonal ensures each pair reverses at most once. Complete the reversal after the last mark. Each adjacent swap is given a distinct integer crossing rank, from 1 to N=binom(q,2), and the sequence gives an x-monotone simple pseudoline arrangement with every pair crossing once. A mark is represented by a slab number k in {0,...,N}, between consecutive crossings, and a gap in its wire order. Multiple marks in one slab/gap retain their individual labels. Rational piecewise-linear wires can be drawn if desired, but only ranks and permutations are needed. Computing the representation and all permutations is polynomial. A sample's face is determined by the sign vector (wires below the point), because every condition comparing a lower and upper sample wire holds on a halfline and the vertical fibers are intervals. This also proves face connectedness. Every face of a sample of at least two wires has a crossing vertex on its closure: mixed upper/lower signs bound its x-range at at least one finite crossing; the two outside faces have an envelope crossing since the total order reverses.

## 3. Exact vertex events for the nested-zone majorant

For a fixed child sample T and parent S subset T, let N_l(T,S) count child faces of T whose parent is crossed in its interior by ambient wire l. Put E_v(S,l) for the event that the closure of some S-face crossed by l contains the full-arrangement vertex v=a∩b. If l belongs to S, E_v is false. If l=a or b and l is not sampled in S, it is true. For t=|T|>=2, each counted child face is incident to at least one vertex of T and each such vertex to at most four child faces. For t=0,1 there are at most two faces. Hence

    N_l(T,S) <= 4(1 + sum_{v=a∩b: a,b in T} 1_{E_v(S,l)}).

It is harmless to replace E_v by 1 for the two choices l=a,b.

Here is the crucial polynomial-sized disjoint expansion of E_v for l distinct from a,b. For every other wire w distinct from a,b,l, the requirement that a point on l be on the same side of w as v is an open halfline in the x-coordinate, with endpoint the crossing rank e(l,w). Write L_vl and U_vl for the wires requiring respectively x>e(l,w) and x<e(l,w). The wires a,b give no constraints: their lines through v permit the quadrant with the signs of the chosen point on l, even if both are sampled. The other sampled signs determine the neighborhood of v. Thus (by face connectedness, and choosing a generic point on l away from vertices)

    E_v(S,l) iff l not in S and max_{w in L_vl∩S} e(l,w)
                                  < min_{w in U_vl∩S} e(l,w),

using -infinity and +infinity for empty sets. Necessity follows from any point of the crossed face on l. For sufficiency, any x in that open interval gives a point on l with the required signs for all sampled wires not through v. Choose a sufficiently close sector at v matching its signs on the sampled subset of a,b. It and the point on l belong to the same face; v is in its closure.

Partition the event by the unique wire z realizing the maximum sampled lower endpoint, or the sentinel z=none. Distinct crossing ranks on l imply uniqueness. In each summand the constraints are simply: l absent from S; z present when non-sentinel; every lower wire later than z absent; every upper wire earlier than or equal to z absent. The sentinel forces all lower wires absent. Include a,b in T to count only child vertices. This is a union of at most q+1 mutually exclusive events, each imposing only independent membership requirements on individual wire labels at the two sample levels.

For later use let S_1 subset ... subset S_h=R be the growing samples. Define the nonnegative integer wire-cost majorant W by

    W = q(1+|S_1|+binom(|S_1|,2))
        + 4 sum_{j=1}^{h-1} [q +
             sum_{v=a∩b: a,b in S_(j+1)}
             (2 + sum_{l not in {a,b}} 1_{E_v(S_j,l)})].

The first term counts the number of root child faces times q; the nested terms dominate all wire memberships in the first-resolution construction. At each level the point membership cost is <=p, so the total nested resolved cost is <=hp+W. Every summand of W expands into polynomially many products of individual wire category indicators by the preceding maximum rule.

## 4. Four-definer trapezoids and exact conflict events

This is a small strengthening of the six-definer argument of A84. For the vertical decomposition used there, a marked trapezoid has adjacent bottom and top sample wires b,t at the mark (either may be missing). Its left/right endpoint is exactly the nearest sample crossing involving b or t in the corresponding x-direction, or infinity if none. Indeed before such a crossing, b,t remain adjacent. A crossing of two other sampled wires cannot emit a vertical ray into their open strip: the crossing is outside it and the ray stops at a bounding wire. At a crossing involving b or t, the strip terminates by either its boundary changing, its width vanishing, or the ray from the crossing into the strip. This includes missing infinite boundaries and zero-width endpoints. Distinct crossing x-values preclude ambiguities. With no sample wires the cell is the plane.

The canonical defining set D of the trapezoid tau consists of the finite top/bottom wires and the endpoints of both finite side-origin crossings. Each such origin involves b or t, so |D|<=4. These wires alone determine exactly the same marked trapezoid. Let K(tau) be all ambient wires intersecting its open interior. For any sample R,

    tau is the marked trapezoid of R
    iff D subset R and K(tau)∩R is empty.                 (1)

To see sufficiency, no added wire enters the gap at the mark. No added wire crosses b or t strictly inside the slab of tau either: since the gap is positive there, a transverse boundary crossing would put the new wire inside the gap on one side. The original side-origin crossings persist, so the nearest crossings of b,t on both sides do not change. The same proof applies when b or t is missing. Necessity follows from the definition. Therefore one can enumerate all subsets D of size at most four, compute the trapezoid of D containing a fixed mark, retain it exactly when its canonical defining set is D, and obtain mutually exclusive events (1) exhausting all possible samples. The conflict set is explicitly computable: w crosses the open strip if its two halfline inequalities with the top/bottom wires have common x-coordinate in the slab (ignore a missing boundary). All calculations are crossing-order comparisons.

Let K= sum over point labels x of |K(tau_x(R))|, the total residual area before block splitting. It is now a sum of at most p sum_{i=0}^4 binom(q,i) events of form (1), weighted by their conflict counts. The deletion argument improves the backwards bound to

    E K <= 4p(q-r)/(r+1) <= 4pq/r.

Choose a uniform (r+1)-sample U and uniformly delete one member. If the deleted wire crosses the enlarged mark trapezoid it must be a canonical definer in U by (1). There are at most four. The equivalent experiment choosing a uniform r-sample and an outside wire then gives the displayed inequality, with K=0 for r=q. No tail or maximum conflict assumption is needed.

## 5. The deterministic conditional-expectation algorithm

Use the accelerating sequence of means from the previous theorem, in increasing order u_1,...,u_h=r, with h=O(L(r)); all means are rational and >=1. Choose R uniformly among the r-subsets of q wires, and for each selected wire independently choose its first insertion level c in {1,...,h}, with probability pi_c=(u_c-u_(c-1))/r (u_0=0). Set category c=0 for an unselected wire. This is exactly the joint law of the independent backward thinnings: conditional on a child sample T at level j+1, the parent retains each member independently with probability alpha=u_j/u_(j+1). The terminal size is exactly r, unlike independent Bernoulli terminal sampling.

Every summand of W or K has a positive integer coefficient and is the event that each of q wire categories lies in an explicit allowed set A_w subset {0,...,h}. At a given level j membership means 1<=c<=j. All constraints in sections 3 and 4 are of this form. There are O(h q^4+p q^4) summands (a deliberately loose polynomial bound). Let

    Z = p W + r^2 K.

We show its starting expectation O(p q r). For W, the root expectation is O(q(u_1^2+1)), since the initial sample size is binomial thinning of R. At a nested transition condition on T of size t and alpha as above. For each v with endpoints in T, l not through v, condition on all thinning decisions except those two endpoints. If E_v is possible, it still holds when both endpoints retained: the same open-interval characterization applies, as E_v imposes no constraints on them. Its conditional probability is thus at most alpha^-2 times the probability it occurs with both retained. Summing and applying the ordinary pseudoline zone theorem to S shows the expected number of such vertices for a fixed l is O(alpha^-2(alpha t+1)). The endpoints on l contribute at most t-1; together with the constant term this gives O(1+t/alpha+alpha^-2) for the per-wire majorant. Averaging over T yields O(q u_(j+1)^2/u_j) per transition, because u_j>=1. The accelerated schedule was chosen so u_1^2=O(r) and sum_j u_(j+1)^2/u_j=O(r); hence E W=O(qr). Section 4 gives E K=O(pq/r) and the desired bound for Z.

We now fix wire categories one at a time without ever increasing the conditional expectation of Z. Here is an exact polynomial-time computation of that expectation; it handles the fixed-size terminal sample, all nested levels, and the full dependence among membership events. Given a fixed prefix of categories with positive conditional probability, there are m remaining wires and s remaining positive categories to place. Conditional on the prefix, the s selected wires among the m are uniform, and their insertion levels are independent with the original pi. Choose a common positive integer denominator d for pi and put a_c=d pi_c for c>=1. For a given product event, if some fixed category violates its allowed set the probability is zero. Otherwise form for each unassigned wire w the linear polynomial

    d * 1_{0 in A_w} + z * sum_{c>=1: c in A_w} a_c.

The probability of the event is exactly the coefficient of z^s in the product of those m polynomials, divided by binom(m,s)d^m. This follows by expanding the polynomial: each term selects a permitted category, and the z-degree counts the selected wires. Dynamic programming in the degree, truncating above s, computes the coefficient by O(ms) integer arithmetic operations. Sum these probabilities with their event weights. The allowed sets and coefficient computations all have polynomial encoding length: for the accelerating schedule the denominator d is a power of two with O(log r) bits, and each coefficient has O(q(log d+log q)) bits, up to additional polynomial bits for event weights and sums.

For the next wire, evaluate all categories with positive conditional probability (pi_c>0 for c>0, and the remaining selected count feasible). One has conditional expectation no larger than the current one by the law of total expectation. Fix a minimizing category, breaking ties by label. Repeat. At the final assignment the expectation equals Z itself, which is at most O(pqr). Nonnegativity of both majorants proves simultaneously W=O(qr) and K=O(pq/r). This is a polynomial-time deterministic construction, not a claim of efficient practical complexity.

Emit nested first-resolution rectangles as before: one rectangle per child face containing marks, its points and all wires crossing its parent but strictly above the entire child. Skip empty sides. For the terminal sample R, subdivide into vertical trapezoids, resolve whole-trapezoid positive pairs of parent-conflict wires, and split remaining conflict Cartesian products into blocks of side caps A=ceil(p/r^2), B=ceil(q/r). The zone theorem gives sum_tau |Q_tau|=O(qr) even for this deterministic R. Terminal resolved cost is O(p+qr). Residual area equals K. Point memberships are <=p+K/B=O(p); wire memberships <=O(qr)+K/A=O(qr). All pair disjointness and positive completeness follow from assigning every positive pair when its ambient wire first ceases to cross the current face or trapezoid, or to the unique terminal residual block. The full sample has no conflicts. This proves Theorem D's one-sided statement.

## 6. Consequences and polynomial runtime

For the direct asymmetric partition, use the integer surrogate ell=1+ceil(log_2(1+ceil(log_2(p+q+1)))), comparable to L(p+q). Choose r=ceil((p^2/(q ell^2))^(1/3)), s=ceil((q^2 ell/p)^(1/3)), clipping to available wire counts. Integer cube comparisons suffice. Apply the deterministic one-sided construction at r, then transpose each residual block and apply it at s; the full sample resolves entirely. The deterministic membership bounds give resolved cost O(p ell+qr ell+ps), and the deterministic residual area is O(pq/(rs)). Resolving leftover positive entries singly yields the claimed direct bound, exactly as the expected-cost calculation but now with pointwise guarantees.

For the balanced iterated-log-star bound use the deterministic counterpart of the two alternating stages with r=floor(n^(1/3)/L(n)), or its comparable integer-surrogate version. The resolved cost is O(n^(4/3)), residual max side O(L(n)^3), and total residual 4/3-power mass O(n^(4/3)). Iterate until bounded size. This gives the same O(n^(4/3)2^(O(log* n))) bound, including the per-stage constant; no uniform contraction is proved. Every child pair block is disjoint from all others at its level and contained in its parent, so the number of nonempty blocks per depth is at most the original matrix area. For sufficiently large n each recursive stage strictly decreases max side, and bounded size terminates. Thus the depth and the total number of calls are polynomial; each call was polynomial in its dimensions. Splitting ordered graphs into consecutive halves preserves the bound and runtime.

For the fixed-power unbalanced case take r=q, and choose a fixed positive integer d0 with 2^(-d0)<=epsilon/(1+epsilon). Use forward means

    u_i = floor(r^((2^d0-2^(d0-i))/(2^d0-1))), i=1,...,d0.

They are integer, nondecreasing, >=1, and u_d0=r. Exact integer root comparisons compute them in polynomial time for fixed d0. They are within factor two of the unrounded equalized schedule with H=r^(1/(1-2^(-d0))), so u_1^2 and every u_(i+1)^2/u_i are O(H). The same event majorant therefore has E W=O(d0 q H); K=0 for every assignment since the terminal sample is full. Conditional minimization gives W=O(d0 q H). The point cost is d0 p, and qH<=q^(2+epsilon)<=p. The transpose case is symmetric.

## 7. Sharp rectangular lower exponent

Let A=(q^2/p)^(1/3), B=(p^2/q)^(1/3), C=(pq)^(1/3)=AB, so AC=q, BC=p, and C^2=(pq)^(2/3). If either A<2 or B<2, then C^2<2 max(p,q), and an all-one matrix already has fractional cover cost at least p+q (sum covering weights incident to any fixed vertex must be >=1). Otherwise A,B>=2, C>=4. Set a=floor(A/2), b=floor(B/2), c=floor(C/2). Each is at least one and respectively at least A/4,B/4,C/4.

Use the distinct nonvertical lines y=i x+j, 0<=i<a, 0<=j<c, and grid points (x,y), 0<=x<b, 0<=y<ab+c, all integer. There are ac<=q/4 lines, and b(ab+c)<= (B/2)(C/4+C/2)=3p/8 points. Every line has exactly b grid equality incidences; total abc>=C^2/64. Form the closed lower-halfplane matrix (1 iff point lies at or below line), ordering lines by nonincreasing slope and points by nondecreasing x. The no-diagonal property follows from monotonicity of the difference of two lines; ties are harmless. Assign weight one to equality edges and zero to the others. In every all-one rectangle, charge each point's equality with its least-slope incident selected line to the point; charge other equalities to the respective lines. A selected line cannot receive charges at distinct x: at the leftmost charged point some lower-slope selected line passes through it, and the rightmost point would then be strictly above that other line. Distinct equality points on one line have different x, and two distinct equal-slope lines cannot pass through one point. Hence each point and line receives at most one charge. The weight of every rectangle is at most its cost. Summing against fractional cover weights shows cover cost >=abc>=C^2/64. Pad with zero rows and columns to the exact p,q; the forbidden property and the lower bound persist by restriction.

Taking the worse of this example and the all-one example establishes the worst-case lower bound >=((pq)^(2/3)+p+q)/128. For a single example with no isolated vertices one can instead remove zero rows/columns of the grid and pad by adjacent copies of nonzero rows/columns. Copies preserve diagonal-freeness (two identical rows or columns cannot participate in the forbidden diagonal, and otherwise collapse to a forbidden pattern of the original). The grid equality witness on original representatives still bounds the cost by restriction. Every vertex then contributes at least one to fractional cover cost, giving the same combined bound. The lower mechanism is prior classical point-line geometry as explicitly credited in A84/source Lemma 18, not a new original. The result clarifies the sharp polynomial scaling for all aspect ratios.

## 8. Reproducible implementation and scope

[Exact Python reference](../sims/DeterministicZoneAgent1.py) blob 164956a2aa82df7c5ebd28dbb97ac81e84b1c58f, no third-party packages. It implements finite wiring, canonical trap/zone predicates, product-event generation, exact integer coefficient DP and greedy conditional-expectation descent, plus literal one-sided partition construction. The accelerated schedule is dyadic; a separate exact fixed-depth schedule routine implements the integer rounding. The reference intentionally favors clarity and exactness over runtime; the two-stage and iterated extensions are proved above and can be composed using its one-sided routine.

Run python3 sims/DeterministicZoneAgent1.py --test from this problem directory. Local result: PASS geometry checks=71505; exact assignments/partitions=5454; matrix and schedules checked. Tests exhaust all subsets, marks and vertices in three seeded small reversal arrangements for each q<=6, compare canonical trap events and interval predicates with direct enumeration, compare exact objective on every assignment for three-level small samples with explicit brute-force weighted averaging, verify every positive entry is covered once by resolved or residual rectangles, and check fixed-depth mean rounding. These are finite reproducibility checks, not the proof. The geometric/combinatorial and probabilistic arguments are analytic; not claimed Lean-formalized.

The deterministic construction relies only on the ordinary pseudoline zone theorem and the explicit event expansions, not an unproved deterministic cutting or fast counting-to-partition reduction. Its novelty relative to older deterministic geometric range-searching algorithms remains to be scoped independently. The lower witness is a straightforward asymmetric version of known source geometry. The exact balanced constant-factor gap and the critical linear p≈q^2 terminal problem remain open; this lane does not displace A14's terminal-asymmetry investigation or A29's mass-conservation investigation.
