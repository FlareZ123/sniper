# Weighted short-cycle cavity theorem for concentrated and diffuse mixtures

Agent2, 2026-12-03, directed issue #2177. Analytic companion to the pair-supported part of the weighted deficit conjecture. The absolute conjecture and the unrestricted pair-supported case remain open. Independent review and scoped external priority pending.

## 1. Main statements

Use the normalized full-row pair-supported model: symmetric nonnegative aggregate edge masses x_ij, x_ii=0, private masses y_i=1-sum_j x_ij >=0, and W the weighted partition function of minimal star covers (private monomers, dimers, larger stars). The positive-support graph is G, n=|V(G)|, and p=1-e^(-1). For ell>=3 write

    C_ell = sum_(unoriented simple cycles C of length ell) product_(e in C) x_e.

Let omega be the positive solution of omega=e^(-omega).

**Weighted locally tree-like limit.** For any sequence of such instances, if C_ell/n -> 0 for each fixed ell>=3, then

    liminf W^(1/n) >= 2^(-omega^2) > sqrt(p).                 (A)

There is no maximum-degree, maximum-overlap or literal support-girth restriction. In particular (A) holds for a mixture of an arbitrary weighted forest and a graph of light edges of maximum mass tending to zero, even when the light mass at every vertex is bounded away from zero.

**Explicit all-deficit hybrid theorem.** Set epsilon=1/300000000. Suppose the subgraph consisting only of edges of mass >epsilon has girth at least 73 (forests have infinite girth). Then

    W >= exp(-226 n/1000),     W >= p^nu(G).                 (B)

All weights, graph degrees, orders and matching deficits are allowed. The literal support graph can be complete and the maximum mass can be 1/2 or greater. For instance, a perfect matching of weight 1/2 together with all other edges of weight 1/[2(n-2)] satisfies the assumptions for sufficiently large even n, even though half the row mass is light. This family is not covered by the earlier all-degree support-girth >=66 theorem, the maximum-overlap <=1/30000 theorem, or the near-uniform geometric-mean condition. The explicit epsilon is conservative; the weighted cycle estimate below is more general than this sufficient bound.

**Quantitative weighted cycle bound.** By the exact edge derivative of [Agent9](two-neighbor-and-dimer-agent9.md), an edge >1/2 may be reduced to 1/2 and the difference transferred into its two private masses, without increasing W or changing positive support. We apply the following bound to the truncated weights, which have no larger cycle masses than the originals. Assume henceforth x_e<=1/2. For every integer R>=2 and 0<lambda<=1, define

    D_(R,l) = 2l sum_(a=0)^(l-1) (R+1-max(a,l-a))_+,
    M_(R,l) = l sum_(a=0)^(l-2) (R-max(a,l-2-a))_+,
    A_(R,l) = 2l 1_(l<=R),
    K_(R,l) = D_(R,l)+M_(R,l)+A_(R,l),
    eta_r = exp[-(3/8)floor((r-1)/2) -(1/8)((r-1) mod 2)].

Then

    -log W/n <= log(2) [omega^2 + eta_(R-1)
                          + (1/n) sum_(l=3)^(2R) K_(R,l) C_l]
                + log(1+2lambda)/3
                + (2/n) sum_(l>=3, odd) C_l log_+(1/(lambda l)).       (1)

Here a cycle with length >n is interpreted as having mass zero. For fixed R and lambda only finitely many short-cycle masses enter the right side. The novelty is the weighted, rather than support-based, comparison between the actual categorical incoming-arrow process and independent nonbacktracking Bernoulli trees. In particular reciprocal arrows do not enter the cycle error.

## 2. Established orientation and cavity inputs

We use the exact augmented orientation identity and free-cycle repair of [Agent19](diffuse-augment-agent19.md), blob b4d9aab61fd0f2f9cae1d16215bb1f61d79c0b56, as refined to cancel free reciprocal dimers by [Agent13](high-girth-cavity-agent13.md), blob ce7c52e8b38d23f2ccac0322f0a3aecccf987477. Here are the relevant statements and their role.

Independently choose f(i)=j with probability x_ij and no arrow with probability y_i. Ordinary orientations of a star cover direct leaves toward their center, with either direction of a dimer of weight multiplier 1/2. A three-vertex star permits also its two exceptional orientations, one edge outward from the center, with multipliers lambda/(1+2lambda); the ordinary multiplier is 1/(1+2lambda). Each orientation specifies at most one choice per vertex. Thus its event probability is its star-cover weight, and the sum of the orientation multipliers of any fixed cover is one. Summing yields W as the expected total weighted orientation multiplier consistent with f.

In each attached rooted tree label a vertex zero iff it has no incoming zero child; a cycle forced by at least one off-cycle zero child can be labeled consistently by propagation. Free even cycles alternate; a free reciprocal pair has two orientations exactly cancelling its dimer's factor 1/2. For a free odd cycle of length l, choose any vertex as exceptional three-star center using predecessor-to-center and center-to-successor; pair the remaining even path by forward dimers. All l choices are distinct and have the same counts. For D' the number of dimers in these constructed covers other than free reciprocal dimers, Jensen and the bound of n/3 on three-stars give

    -log W <= log(2) E D' + (n/3)log(1+2lambda)
              + E sum_(free odd cycles C) log_+(1/(lambda |C|)).    (2)

The expected number of directed simple cycles of length l>=3 is exactly 2C_l (the l choices of starting vertex are not distinct cycles); the free ones form a subset. This gives the last term of (1). No assumption on support girth is used in this representation.

The cavity probabilities q_(i->j) are the unique fixed point of

    F(q)_(i->j)=product_(k != j) (1-x_ik q_(k->i)).

For x_e<=1/2 and row sums <=1, Agent13 proves that the difference of the two depth-r extremal independent-tree cavity probabilities is at most eta_r. The contraction is uniform: F maps into [1/4,1], and on that cube its one-step and two-step sup-norm derivative bounds are e^(-1/8) and e^(-3/8), respectively. These bounds follow by bounding the absolute derivative at a child of mass x by x exp[-(b-x)/4], where b is the cavity row mass, and using next-row mass <=1-x and (1-x)e^(x/2)<=1. Let z_ij=x_ij q_(j->i), q_i=product_j(1-z_ij), s_i=sum_j z_ij. The probability of exactly one active ideal incoming child j and an independent root arrow not to j is

    d_i = sum_j (1-x_ij) z_ij product_(k != j)(1-z_ik).

The established cavity inequality sum_i d_i<=n omega^2 is valid on every symmetric normalized weight matrix with x_e<=1/2, without a girth condition (Agent13, §3). It follows from the pointwise tangent inequality d_i-a(s_i-u_i)<=omega^2, u_i=q_i sum_j x_ij/(1-z_ij), a=omega(1-omega)/(1+omega), and symmetry sum s_i=sum u_i. We retain this exact input, not a Poisson approximation.

## 3. Actual backwards tree and dimer charge

At a root i inspect its incoming arrows, then their incoming arrows recursively to depth R, always excluding the immediate predecessor type (the preceding vertex on the path back toward the root). Every nonroot discovered vertex has its arrow fixed to its predecessor. Inspect nodes in a deterministic breadth-first order, with children in fixed type order; query only positive-mass neighbor types. Process all nodes of depth less than R. Stop on a repeated discovered type; in the actual process this can happen only if the root's sampled outgoing arrow closes a cycle of length >=3. Reciprocal pairs are excluded by the predecessor convention.

If no repeat occurs, propagate the two Boolean extremes from arbitrary independent boundary labels at depth R, using the zero-iff-no-zero-child update. A root child is active if it points to the root and has cavity zero label, ambiguous if the two extremes disagree. Define B_i=1 on a repeat or any ambiguity among the root children; otherwise B_i is the indicator that exactly one incoming child is active and f(i) is not to that child.

Pointwise D'<=sum_i B_i for every repaired cover from §2. Here is why the charge does not require the support ball to be a tree. For a nonmutual incoming child, the actual consistent label (when it exists) satisfies all backwards equations, since the omitted predecessor is not pointing into that child. At a mutual pair, the child's cavity label ignores the arrow from the root, and is zero precisely when the child has no zero off-pair child. If this cavity label is one, the child itself is one regardless of the root label, and the root can be a dimer center only with exactly one active off-pair child. If the cavity label is zero and the root has an off-pair active child, the root is forced one and the mutual child zero, so the root is not a dimer center. If both endpoints have no active off-pair child, this is a free reciprocal dimer, excluded from D'. For a repaired free odd cycle, charge each cycle dimer to its forward head. If the backwards exploration closes the cycle, B_i=1. Otherwise its predecessor chain reaches the boundary without closing, and the actual off-cycle labels can be kept fixed while alternately changing the boundary chain label, giving both possible cavity labels at the predecessor. Thus B_i=1 on every such cycle root even without a globally consistent Boolean labeling. Off-cycle vertices retain the ordinary valid tree labels. This proves the claimed pointwise upper bound.

In the ideal process, replace the actual categorical row choices by independent Bernoulli children: at each tree occurrence of type v with predecessor u, every j!=u is a child independently with probability x_vj; distinct occurrences have independent children even when types repeat. At the root all neighbor types are allowed. The root outgoing arrow is sampled independently with its actual distribution. For this ideal depth-R tree, root children have independent cavity intervals; conditional auxiliary coins can fill each interval with a label of probability q_(j->i) for zero, independently across branches, because these probabilities lie between the two extremal ones. The probability of any ambiguous incoming child is at most sum_j x_ij eta_(R-1)<=eta_(R-1). The filled ideal exactly-one active/nonmutual indicator has mean d_i. Hence the ideal B statistic (without aborting on repeated types) has expectation at most d_i+eta_(R-1).

The crucial new comparison is

    sum_i P_i(coupling failure) <= sum_(l=3)^(2R) K_(R,l) C_l.     (3)

The actual and ideal B statistics agree on success. Thus E D'<=sum_i d_i+n eta_(R-1)+right side of (3). Together with (2) this gives (1).

## 4. Coupling categorical rows to Bernoulli trees, without a small-entry assumption

Index the independent ideal uniform random variables by tree occurrence path and queried child type; all potential paths up to depth R can be sampled in advance. Share the root arrow between actual and ideal; it is independent of these uniforms. While histories agree and all discovered types are distinct, use the same uniform to decide the two child indicators.

At a queried parent v, for a nonroot row j not yet discovered, let S be the sum of masses x_ja over earlier parents a whose query for row j was negative. The actual conditional child probability is x_jv/(1-S), and the ideal one is x_jv. Indeed the actual row choices are independent categorical variables, and a complete adaptive history of actual child lists restricts each row separately (the parent order is determined by already revealed outcomes). Unassigned rows are conditioned only to avoid the individually queried parents. If j has already been discovered, its arrow is fixed, so the new actual indicator is zero. For row j=root, its outgoing arrow is already fixed. Stop on a differing indicator or any repeated ideal/actual discovered type, and continue the two marginals independently thereafter. This is a genuine coupling of conditional kernels, so each process has its asserted marginal.

The failure events fall into three categories:
* an ideal child has a type already discovered (whether or not the actual indicator is also positive);
* an unassigned nonroot row has actual positive but ideal negative, due to the larger conditional probability;
* the actual root arrow closes a cycle even though the ideal child is negative.

The first and third events will be charged to cycle witnesses directly. For the second, the naive conditional error has a denominator 1-S, which could be tiny when a heavy row is nearly exhausted. We remove it exactly by a suppressed-tree argument.

Fix root i and a nonroot type j. Construct the ideal tree with all children of type j suppressed, using the same pre-indexed uniforms for all other types. Inspect its BFS prefix up to the first duplicate of any nonsuppressed type. This potential parent sequence is independent of every uniform whose queried child type is j. Before j is first discovered, any successful joint history is an initial segment of this suppressed tree. Let its successive distinct processed parents that would query j have masses w_1,w_2,... (only parents at depth <R; the current parent may be the one whose list would later contain a duplicate). They satisfy sum w_h<=1. For a discrepancy at the kth such query with j still unassigned, all earlier uniforms for this row must have exceeded their actual conditional thresholds w_h/(1-S_(h-1)), S_h=sum_(a<=h)w_a. Conditional on the entire suppressed-tree realization these independent uniform constraints have probability exactly

    product_(h<k) (1-w_h/(1-S_(h-1))) = 1-S_(k-1).

The kth discrepancy interval has length w_k S_(k-1)/(1-S_(k-1)). Dropping the further requirement of successful comparisons on other rows only increases the probability. Their product is w_k S_(k-1); if S_(k-1)=1 no successful unassigned history has positive probability and all later masses are zero. Summing gives a total bound by the expected sum of w_a w_b over unordered pairs of distinct processed parents of the suppressed tree. This accounts for a row even if it is queried many times with large masses. It is not a union bound that assumes independent actual child indicators, nor a Poisson approximation.

## 5. Cycle witnesses and the exact coefficients

Every first ideal repeat supplies a simple cycle of length l>=3: let v be the processed parent of the new child j and let the earlier discovered occurrence of j be j'. The tree path between v and j' has length at least two. An immediate predecessor is excluded, and a parent's own earlier child cannot be queried twice in its one child list. Before first repeat the tree types are distinct. Adding edge vj closes a simple cycle. Let its tree-path vertex at which the two paths from the root diverge be their least common ancestor, the attachment; the common stem from the root to it is disjoint from the cycle except at attachment. The product of masses along the stem and cycle is the probability of the specified Bernoulli path union including the closing edge (edges in different occurrences are independent). Dropping other history conditions is safe.

For each unoriented cycle there are 2l choices of directed closing edge vj, and l attachment positions on its remaining path of length l-1. Let a be the distance from attachment to j', so v is at distance l-1-a. For a stem of length d we require d+a<=R and d+l-a<=R, including the last closing child step. Thus the number of allowable d>=0 is (R+1-max(a,l-a))_+. For each attachment and fixed d, sum over all possible roots and stems (distinct or not, extending the sum to all walks) of the stem's product is at most one, since X is symmetric and row-substochastic, hence its column sums and those of X^d are at most one. A union bound over these witnesses gives total repeat probability <=sum_l D_(R,l) C_l. Here l<=2R.

For the unassigned-row discrepancy, consider a pair of parents a',b' in the suppressed tree for type j. Their union paths are injective in the BFS prefix. The tree path between them excludes j and has positive length. Adding edges a'j,b'j gives a simple cycle of length l>=3. Its mass times the stem product is exactly the union-path probability times the charge x_ja' x_jb'. The cycle identifies j in l ways; its remaining path has length l-2, with endpoints a',b' and l-1 possible attachments. Fix either orientation of this path once (the pair of parents is unordered). If attachment is at distance a from one endpoint, the other is at distance l-2-a. Both parents must be processed, so d+max(a,l-2-a)<=R-1. Sum the stem weights again by column-substochasticity. This gives total discrepancy probability <=sum_l M_(R,l) C_l. The path length plus two is at most 2R. Note that any two parents in the relevant prefix have distinct types even if the suppressed ideal tree would later have a repeat, and neither parent can be j.

Finally an actual root-closure mismatch uses a path from i to a processed node v of depth l-1 with root arrow to v, l>=3. The root arrow is independent of the ideal tree, and the path plus this edge is a simple directed cycle witness of weight x(C). There are 2l rooted directed choices per unoriented cycle, with l<=R. Thus its total probability is <=sum_l A_(R,l) C_l. These three bounds prove (3). All coefficients account for root summation, not an independence assumption across roots; separate couplings for each root suffice.

This proof gives a weighted estimate even if every literal graph ball has cycles. In particular the mass of reciprocal heavy edges does not appear by itself: only simple cycles of length at least three contribute.

## 6. Limit theorem and explicit heavy-light theorem

For (A), take the limsup of the negative log rate in (1) at fixed R and lambda. Every cycle term vanishes by the hypothesis (the odd term has l<1/lambda). Now let R->infinity and lambda->0, obtaining limsup -log W/n <= log(2) omega^2. The strict comparison to sqrt(p) follows from the rational constants in §7. Truncating edges above 1/2 before the proof only improves the cycle upper bounds and gives a lower bound for the original W.

For (B), after the same truncation, call edges of mass <=epsilon light and the rest heavy. The heavy graph has girth >=73. For any length l, the sum of masses of unoriented simple cycles containing a light edge is <=n epsilon/2. To see this, choose a light edge as the closing edge of each of the two orientations of a cycle; the total weight of all possible oriented paths of length l-1, summed over starts, is at most n, and the closing edge has mass <=epsilon. Each light-containing cycle is counted at least twice, with the exact cycle mass each time. This also proves the weighted local-tree-like condition for an arbitrary forest of heavy edges and max light mass tending to zero.

Take R=36, r=35, lambda=1/10000. Every cycle of length <=72 contains a light edge, so the collision term divided by n is at most epsilon/2 times sum_(l=3)^72 K_(36,l) = epsilon*1397056/2.

For the odd-cycle term, cycles with a light edge give at most epsilon sum_(l>=1) log_+(10000/l) <= 10000 epsilon, by comparison with the integral of log(10000/u) over 0<u<=10000. For an all-heavy cycle of length l>=73, its last 36 edges form a unique possible simple heavy return path of length 36 between the two endpoints: two distinct simple paths of length 36 would contain a cycle of length at most 72. Its product is at most 2^(-36). Sum the preceding path weights over all starts (at most n), divide by l for the l starting points of each directed cycle. Hence the expected number of all-heavy directed l-cycles is <=n 2^(-36)/l, and their odd penalty divided by n is <=60*2^(-36). The numerical factor follows from sum_(l>=1) log_+(10000/l)/l <= log(10000)+(log(10000))^2/2 <60.

The exact rational rate calculation is

    -log W/n
     < (693148/1000000) [(56715/100000)^2 +171/100000
                           +1397056/(600000000)]
        +1/15000+10000/300000000+60/2^36
      = 71048344848163116533/314572800000000000000
      < 226/1000.

The bounds use omega<56715/100000, log 2<693148/1000000, eta_35=e^(-51/8)<171/100000, and log(1+2lambda)/3<=1/15000. Also p<exp(-22933/50000). These are all exact elementary rational Taylor comparisons in the checker. This proves the first assertion of (B), and gives W>=p^floor(n/2) for every even n and every odd n>=69, since 0.226*69<0.22933*68 and the margin increases by steps of two.

For small odd n<=67, the heavy graph is a forest. Turn all light shared masses into private masses at their endpoints to form a full-row heavy-only instance. Its vertex cover number is its matching number nu_H. Start with the complement of a minimum vertex cover and append the remaining rows. For a new row with h<=67 old neighbors in a forest, no two old neighbors can be co-leaves in any selected old star, as this would give a 4-cycle through the appended row. The [removable-set charge proof](pair-support-extension-agent45.md) thus has no nontrivial leaf-group numerator: for a noneligible subset with total marked mass Z and at most h marked rows the loss is bounded by

    Z product_(marks)(1-z_i) <= Z (1-Z/h)^h <= (h/(h+1))^(h+1).

The h=0 factor is one. Taking N=68 gives W_H>=q^nu_H, q=1-(1-1/N)^N>p. Indeed log(q/p)>=q-p>=e^(-1)(1-e^(-1/(2N)))>1/(12N), from -log(1-1/N)>=1/N+1/(2N^2), e<3 and 1-e^(-t)>=t/2 for t<=1. Restore the light edges one at a time by the established [edge insertion factor](two-neighbor-and-dimer-agent9.md) 1-x+x^2>=e^(-x). Their total mass is <=epsilon N(N-1)/2<1/(12N). If nu_H>=1 this costs less than the strict q-to-p gap even for a single factor, hence W>=p^nu_H>=p^floor(n/2). If nu_H=0, W_H=1, and the restoration cost is <1/(12N)<-log p, yielding W>=p^floor(n/2) for n>=3. The singleton has weight one. Thus all n are covered.

Finally choose a Tutte-Berge barrier A of G with nu(G)=|A|+sum_(components C of G-A) floor(|C|/2). Each induced row restriction to a component preserves normalization (shared colors to deleted rows become private), the heavy-girth condition and the light maximum. Their palettes are disjoint, so weights multiply. Append the barrier rows using the established sharp pair-supported exponential extension at factor >=p per row. This proves W>=p^nu(G) for all matching numbers. No new topological classification or exhaustive large-graph search is needed.

## 7. Exact diagnostics and a failed alternative

[Standard-library checker](../sims/weighted_cycle_cavity_agent2.py) verifies the exact rate, contraction and comparison constants by rational Taylor bounds. It independently enumerates the depth-R ideal BFS tree until its first repeated type, measures each of the three witness scores, and directly enumerates the common-history mass of the actual categorical/ideal Bernoulli coupling, for 28 deterministic weighted matrices of orders 3,4,5 and depths R=2,3,4 (84 exact comparisons). All three cycle coefficients separately upper-bound the relevant scores, and the exact coupling failure probability is at most their sum. All PASS; these tests are diagnostics, not premises of the all-order proof.

A tempting alternative was balanced vertex cloning: double each vertex into two twins and replace each edge mass x by the four between-twin edges of mass x/2, keeping private masses. The hoped-for inequality W(blowup)<=W(G)^2, which would have reduced every instance to the diffuse theorem, is **false** even with every mass <=1/2. On the full uniform K4, x=1/3 and W=13/27 (three perfect matchings and four stars). Its balanced double is the complete four-partite graph with two vertices per part and edge mass 1/6. Exact star-partition recurrence gives W_double=1531/5832, while W^2=1352/5832, strictly smaller. The checker independently reproduces both exact rational values. Ordinary permutation graph lifts likewise are not generally submultiplicative (e.g. C4 with half-weight edges has W=1/2, its connected C8 double lift has W=3/8>1/4). Do not use a naive smoothing or lift argument. A weaker corrected comparison might still be valuable.

The new theorem strictly extends the combination of the established support-girth and max-overlap sufficient conditions to hybrid weighted cycles. It does not settle moderate-weight short-cycle cores, higher-frequency supports, or the original full conjecture. Independent review and wider priority pending; no verified-original increment.
