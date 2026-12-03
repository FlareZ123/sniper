# All fixed deficits: superpolynomially sharp capacity formula for the right-cover number

Agent 22, 2026-12-03. Mathematical theorem for the common-missed-base disjoint-extra incidence, including every partition of its duplicate labels among the active rows. It gives the entire asymptotic expansion, not merely the first three orders. Conditional on the earlier incidence classification, it gives the entire expansion of the restricted optimum for every fixed deficit. The unrestricted weighted inequality and exact integral correction at k>=5 are separate open problems. Independent review and priority pending.

## 1. Statement

Fix k>=1 and let s tend to infinity through integers. There are s pairwise-disjoint full base lists B_0,...,B_{s-1}, and k pairwise-disjoint full extras A_1,...,A_k, no exterior colors. Every extra misses B_0, meets every other base, and is duplicated in exactly one active base. The duplicate labels can be partitioned arbitrarily into duplicate-row groups. Thus n_{ij}=|B_i intersect A_j| is 1 or 2 for i>=1, and each column has exactly one 2. At most k active rows are exceptional; all the other active rows are regular.

Let N be the minimum number of s-element right lists whose assignment obstructs the left lists. Define the following explicit rational capacity functional L.

Write K=[k], I=[s-1], and for J subset K, E subset I put
 P(J;E)=prod_{i in I-E}(s-sum_{j in J} n_{ij}).
The forced-transversal term is
 F=s sum_{J subset K} (-1)^|J| P(J;empty).
For each nonempty family of pairwise-disjoint private groups L_1,...,L_b subset K, |L_i|>=2, listed in increasing order of their least elements, and each injection f:[b]->I, put
 P0=union L_i, t=|P0|, h=t-b, E=image f, q=s-t,
 C(f,L)=prod_{a=1}^b prod_{j in L_a} n_{f(a),j},
 G(f,L)=sum_{J subset K-P0} (-1)^|J| P(P0 union J;E).
Then
 L=F+sum_{(f,L)} C(f,L) G(f,L)/q^(h-1).                   (1)

There is an explicit constant c_k>0 such that, uniformly over all duplicate-row partitions, for all sufficiently large s,
       0 <= N-L <= s^s s^(-c_k s).                        (2)
For example c_k=1/[8k(8(2^k-1)+2)] suffices after increasing the k-dependent threshold. In particular for every fixed M, N/s^s=L/s^s+o(s^(-M)). The lower bound is rational, not a rounding convention.

The number of terms in (1) can be made independent of s for fixed k. If the exceptional duplicate rows have groups D_1,...,D_v partitioning K, there are n_reg=s-1-v regular rows. For each private-group family, assign each group either to a distinct exceptional row or to a regular row placeholder. If u groups use the placeholder, multiply by (n_reg)_u. For a group L_a assigned exceptional row i, multiply by 2^|D_i intersect L_a|. In the summand with S=P0 union J, use
 (s-|S|)^(n_reg-u) prod_{i exceptional unused}(s-|S|-|D_i intersect S|).
These rules are exactly (1), with regular injections summed. In the distinct-duplicate pattern, F simplifies to
 F=s sum_{j=0}^k (-1)^j binom(k,j)(s-j)^(s-1-j)(s-j-1)^j.
Consequently (1) is a finite expression in powers of s-constant, rational functions, and falling factorials. Standard Taylor expansion after division by s^s gives every coefficient, with no further covering optimization required at any algebraic order in 1/s.

## 2. Minimal transversals and simultaneous lower bound

A right s-list obstructs a minimal left transversal T exactly if it is a subset of T. Thus the assignment problem is a set cover of all inclusion-minimal transversals. Every such T meets each base. Every color in a base contributing at least two colors has a private extra label not hit by any other color in T. Since extras are disjoint, these private labels are all distinct across the multi-color rows. Conversely, fixing multi-color rows and their private labels, singleton choices must avoid those labels and hit all remaining labels; precisely these choices yield minimal T. B_0 contributes exactly one arbitrary color.

One-per-base tuples hitting all extras have size s, hence are forced right lists, counted by F. A nontrivial class fixes the b multi-color rows, the private groups and the chosen colors in those rows. Each T then has size s+h with h=t-b between 1 and k-1. The other active rows are singleton choices avoiding P0; their maximum alphabet size is q=s-t, with equality at every regular row. Inclusion-exclusion counts the allowed active singleton vectors by G. The free B_0 gives sG transversals per fixed-color class, and there are C choices for its fixed colors.

Give each forced T weight 1, and each member of any class above weight
                 1/(s q^(h-1)).                           (3)
Their total weight is (1). We show every possible right s-set R has load at most one for sufficiently large s (uniform at fixed k).

Only R contained in some T matters. Let z be the number of bases missed by R. Then z<=h<=k-1 for every completion. If R hits all k extras, an extension to a minimal T can add no color to an occupied row: such a color would lack both a private base and a private extra. Nor can a missed base acquire two colors. Hence h=z, the class of multi-color rows is fixed by R, and the number of completions is at most the product of the z omitted singleton alphabet sizes, bounded by s q^(z-1). When z=0, R itself is a forced T. This proves load<=1 in this case.

If R misses at least one label, no forced T can complete it. For h=z>=1 at least one of the z added singleton colors must hit a missing label. There are at most 2zk s^(h-1) such completions, since every label has at most two colors in a row. For h>z, first choose one anchor color from each missing base, at most s^z choices. All remaining h-z added colors must be special and private to their own labels. They lie in the at most k missed rows, or in occupied rows that can become multi-color. An occupied row eligible for enlargement contains a special color unique to its extra label in R, so there are at most k such rows. Thus the additional colors come from at most 4k^2 candidates, giving at most s^z (4k^2)^(h-z) <= (4k^2)^k s^(h-1) completions. This overcounts freely; it is a valid uniform upper bound. Each weight is at most 1/[s(s-k)^(h-1)]. Summing for h=1,...,k-1 and s>=2k bounds the load by
 [2^k k ((4k^2)^k+2k^2)]/s.
It is <=1 eventually, with an explicit sufficient threshold. Therefore the weights (3) are a simultaneous set-cover dual, even if an R is shared between distinct classes. This proves N>=L.

## 3. A general weighted monotone projection-cover lemma

Let H>=1 axes each have the same total alphabet size Q. Each axis is partitioned into categories indexed by {0,1,...,R}, not necessarily of equal sizes across axes. Category 0 is ordinary; every nonzero category has size at most theta Q with 0<theta<=1. Categories of size zero can simply be omitted, or the statement can be applied only to actual categories as in our application. Let X be any union of categorical strata with the following upward property: if a category word is allowed, replacing any 0 by any nonzero category leaves it allowed. A projection omitting one axis covers all completions belonging to X. Let V=|X|.

Put K0=floor(H/(8R+2)) for R>=1. Then a projection cover exists with size at most
       V/Q + (R+1)^H Q^(H-1) theta^K0.                    (4)
The first term is the capacity bound. When R=0 the domain is empty or full, and the cover is exact (V/Q).

Proof. Work first with category words. A full categorical line varying a coordinate whose value is 0 at its center consists of that center, with t nonzero coordinates say, and R children each with t+1 nonzero coordinates. All are allowed by monotonicity. The group of literal projections for such a categorical line partitions the corresponding strata into full Q-point lines.

Process layers t=0,...,K0 in increasing order. In each layer take only allowed centers not yet covered. We choose a zero coordinate for each center so that their children are all distinct. Previous layers cannot intersect these children, since their selected lines involve at most t nonzero coordinates. Distinct centers are disjoint as well, so all chosen full lines remain disjoint. The case t=0 is trivial (at most one center).

For t>=1 set D0=H-t. Independently for each uncovered center choose one of its D0 zero coordinates uniformly. Two distinct centers can have a common child only if each is obtained from the same word by deleting one of its nonzero categories; the child and the two choices of zero coordinate are then unique. For a given center there are at most t R D0 such other centers (add a category at a zero coordinate, then delete one of its original t categories). The bad event for each possible pair has probability D0^(-2), depends only on their two independent choices, and is independent of every collection of bad events with disjoint choices. Its dependency degree is at most 2t R D0-2. The symmetric local lemma applies since
 e D0^(-2)(2t R D0+1) <= 6tR/D0+3/D0^2 < 1:
 indeed D0>=(8R+1)t>=9 and t<=K0. Thus one can choose all centers' coordinates simultaneously without child collisions.

For completeness the finite local lemma used here follows by induction: if bad-event probability is at most x(1-x)^d, with dependency degree <=d, then every event has conditional probability <=x given avoidance of any set of other events. Split the conditioning into its neighbors and nonneighbors, use independence from the nonneighbors for the numerator and inductively bound the neighbor-avoidance denominator by (1-x)^d. Multiply successive avoidance probabilities to obtain positive probability of no bad event. For d>=1 take x=1/(d+1), since (1-1/(d+1))^d>=1/e. Degree zero is immediate.

All allowed category words with at most K0 nonzero categories are now covered exactly once by disjoint full groups (some layer K0+1 words are covered too). The selected literal projection count equals their covered volume divided by Q, hence is <=V/Q. For each remaining category word choose any coordinate to omit, taking all literal projections of its retained categorical pattern; these are allowed partial projections and cover that entire stratum. Each retained pattern contains at least K0 nonzero categories, so its literal projection count is at most Q^(H-1) theta^K0. There are at most (R+1)^H patterns selected in this crude final step. This proves (4), with no dependence on the exact form of the upward property. The local-lemma existence proof can also be implemented by the standard finite resampling algorithm; no algorithmic claim is needed for (4).

## 4. Apply the lemma to every transversal class

The forced tuples are included separately. For h=1 the capacity is attained exactly by omitting the free B_0 coordinate, independently of all other hitting restrictions. For h>=2 put d=h-1. In a class as in section 2, the B_0 coordinate is always free. Omit it together with one block of d regular singleton coordinates. Among the regular singleton rows, partition as many as possible into H blocks of size d; fix all exceptional singleton coordinates and the fewer-than-d leftover regular coordinates. The number of fixed coordinates is O_k(1). Every block alphabet now has Q=q^d values.

For a fixed choice of the outside coordinates, let m be the number of residual labels still needing to be hit. Categorize block values by the subset of these labels they hit. The empty subset is ordinary; nonempty subsets give at most R=2^m-1<=2^k-1 nonempty categories. All have mass <=dm q^(d-1), because containing any residual label requires one of the d coordinates to take one of the m corresponding special colors. Thus theta<=dm/q<=2k^2/s for s>=2k. The allowed category words are those whose union of labels hits the still-required set, an upward property. All categories considered are actual nonempty categories and identical across regular blocks. If m=0 cover exactly by omitting any one block. Otherwise apply (4). A block projection together with the omitted free B_0 yields precisely one s-element right list per literal projection, and covers the corresponding minimal T's. The capacity part sums exactly to G/q^d in that fixed-color class, since sG counts T including B_0 and the omitted block has q^d possible values.

For a fixed k, the number of classes and fixed outside-coordinate patterns is at most a polynomial in s: there are finitely many private groupings, O_k(s^k) injections, <=2^k private color choices and <=s^(k+d) fixed singleton assignments. In every nontrivial block problem H>=s/(2k) eventually, as only O_k(1) rows are exceptional or used privately, and d<=k. With R_max=2^k-1, K0>=s/[4k(8R_max+2)] eventually. Also Q^(H-1)<=s^s and (R+1)^H<=(2^k)^s. Thus the total excess over (1), divided by s^s, is bounded by
 C_k s^(C_k) (2^k)^s (2k^2/s)^[s/(4k(8R_max+2))].
For fixed k this is <=s^(-c_k s) eventually with the c_k stated above. This proves (2). The bound is uniform over the finitely many duplicate-row partitions.

## 5. Consequences and scope

For the common-missed-base, distinct-duplicate incidence, (1) gives a solver-free finite rational formula for the entire asymptotic expansion of the true integral cover, to every order in 1/s, for all fixed k. The same holds for any collision partition of the duplicates. This goes beyond a weighted-transversal expansion: the lower bound is on the actual simultaneous set cover, and the upper bound consists of actual right lists, with a quantified superpolynomial relative gap. The formula can therefore also be used to compare any finite algebraic order between duplicate-row partitions; no assumption about convergence of numerical asymptotics is required. Conditional on the earlier eventual incidence classification, the restricted disjoint-extra optimum has this entire expansion. The exact integer correction may remain nonzero: at k=4 the closed parity-path correction is explicit, and the discrepancy in the tests below is exactly that correction.

[Exact rational evaluator](../sims/all_order_capacity_agent22.py) compares the compressed finite formula against explicit row injections for 24 instances (k=1,...,6, two sizes, distinct or completely colocated duplicates). It also independently matches the exact k=4 integer-cover formula from the preceding theorem, minus its analytically derived parity correction, for s=10,...,25 (16 exact identities). These are diagnostic checks; (2) follows from the proof, not from numerical fitting.

This does not prove unrestricted Conjecture 8.2, overlap concentration for k>=4, or an exact finite closed formula for N at k>=5. It is an unconditional theorem for the stated fixed-family incidences, and an all-orders asymptotic result for the restricted optimum conditional only on the already documented incidence-classification candidate. No original verified increment.
