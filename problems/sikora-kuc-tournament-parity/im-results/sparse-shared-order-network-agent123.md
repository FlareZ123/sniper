# Uniform parity bound for sparse shared-order comparison networks, including unbounded components

Agent 123, 2026-12-14, issue #5081. Author-level partial theorem, independent review requested. Extends the bounded-mark ordered-decoder theorem to arbitrarily many marks and arbitrarily large connected components, under bounded comparison degree and comparable rank densities. No optimizer marginal assumption.

## 1. Statement

Let W be a tournament kernel, with conditionally independent pair orientations and unary target bit eta(x). Let b_m=2^m P(all sampled indegree parities equal their unary targets). Fix alpha,delta,L,ell,u>0 and nonnegative integer D, with delta<=L and ell<=1<=u<infinity.

Suppose disjoint measurable mark regions M_i cover mass >=alpha and have rates lambda_i=m p(M_i) in [delta,L]. Each has a rank t_i in [0,1] whose normalized law has density between ell and u relative to Lebesgue measure. All regions use the same rank scale; no independence of rank and other label variables is required. Unary target is constant in each mark. Residual kernel and residual targets are arbitrary.

Inside each mark, orientation is a deterministic function of rank comparison with a fixed direction. Between two marks either the orientation is constant given the two marks, or the orientation is determined by their rank comparison, with a fixed direction (the earlier label receives the same incoming bit whichever mark it has). From a mark to the residual, orientations are deterministic given mark and residual label. Form the undirected comparison graph G on marks, an edge exactly for the rank-comparison cross pairs. Suppose max degree G<=D. The number of marks and component sizes may grow with m; in particular a single large cycle or path is allowed.

**Theorem.** There is C=C(alpha,delta,L,ell,u,D)<infinity such that b_m<=C.

Compared with the all-constant inter-region reference, cross edits may have coefficient of order D*L at scale 1/m, with no smallness requirement. This is an exact sparse shared-order network class, not arbitrary sparse defects. A bounded-tree gluing corollary below covers pair-specific interleavings without comparable rank densities.

## 2. Weighted Poisson tools and availability automaton

Use the universal weighted unary parity Poisson bound and weighted sparse-defect tails from marked-decoder-dispersed-robustness-agent123.md. At intensity m, with N the actual count and V=2^N 1_(all unary constraints), E V<=sqrt(2). Changing intensity on measurable A gives, for real s,

    E[V exp(s N_A)] <= sqrt(2) exp(m p(A)(exp(s)-1)).

For fixed a,R>0 there is epsilon>0 such that a symmetric measurable H with p(H_x)<=R/m a.e. and p^2(H)<=epsilon/m has

    E[V 1_(>=a m actual vertices incident to H)] <= C_0 exp(-c_0 m).

The latter is the matching/cover witness lemma based on E[V sum_distinct h]<=sqrt(2)(2m)^r integral h; no product tilt required. We apply it to a geometric proximity set, not to the full comparison graph.

If b_m>=1 then E[V 1_(N=m)]=b_m Pr(Pois(m)=m)>=c/sqrt(m). Consequently exponentially small weighted exceptions have conditional probability o(1) under actual success at N=m. Assume b_m>=1 henceforth.

For a finite actual sample, shift eta_i by the constant-in-mark contribution from residual labels. Let e_i be actual count parity of mark i. Define q(i,j) as the incoming bit at an earlier mark-i label from a later mark-j label, including the fixed self-order direction when i=j. The comparison matrix

    M_ij = 1+q(i,j)+q(j,i) (mod 2)

has diagonal one and off-diagonal ones exactly on G. If p is the vector of prefix mark parities in the globally rank-sorted word, mark i is available exactly when

    M_i dot p = eta_i + sum_j q(i,j)e_j + q(i,i).

Thus availability bits v change by v_j<-v_j+M_ji when choosing mark i; every selected mark is available at its own position in a successful sample. This is the finite automaton checked in OrderedDecoder123.lean, with no bound on number of marks needed.

If G has an edge i--j with opposite availability in a gap, put the available endpoint first. The word i,j,i,j is valid and returns every prefix parity and availability bit to its original value. Four new labels in this order preserve all old parities and residual constraints (two new copies of each mark). In fact the insertion gap need not be empty of ALL old labels: it suffices to be free of old labels in N[i] union N[j], where N[i] is the closed graph neighborhood. All interleaved old marks outside these neighborhoods have M_ki=M_kj=0; they neither change these two availabilities nor have their own conditions altered by partial insertion. Their interleaving is harmless.

## 3. Large components force local insertion witnesses

Call a component small if it has <=D+1 vertices. If small components cover mass >=alpha/2, group each into one region. Its rate lies in [delta,(D+1)L], its marks number <=D+1, the common rank on the union has atomless law (rescale by its CDF), and exterior arcs depend only on marks. The bounded-mark local ordered-decoder theorem applies with arbitrary rank/mark correlation. Thus assume large components cover mass >=alpha/2.

Every vertex a in a large component has a vertex at graph distance two; otherwise a would dominate its component and it would have size <=D+1. Choose path a--b--c with a,c nonadjacent. Just before selecting actual available mark a, either v_a != v_b (opposite edge a--b), or v_b != v_c (opposite edge b--c), or all three are available. In the last case selecting a flips v_a,v_b but not v_c, so b--c is opposite just after selection. This is a local witness near every actual vertex in a large component.

We require a rank interval of fixed length rho in the appropriate direction from actual rank t, without old selected marks from the necessary closed neighborhoods. Every witness edge lies within distance two of a, and its endpoints' closed neighborhoods within distance three. Put K_D=1+D+D^2+D^3, a bound on that ball size. Declare a selected label bad if it is in a large component and either its rank is within rho of 0 or 1, or there is another selected label at rank distance <rho in a mark of graph distance <=3 (include its own mark).

For sufficiently small fixed rho>0, with conditional probability 1-o(1) under N=m and success, >=alpha*m/8 nonbad selected labels belong to large components. Indeed:
* For union A of large components p(A)>=alpha/2; intensity change s=-1 bounds weighted mass of N_A<=alpha*m/4 by sqrt(2) exp(m(alpha/4-(1-e^(-1))*alpha/2)), exponentially small.
* Boundary labels occupy mass <=2u*rho. With s=1, weighted mass of >=alpha*m/16 boundary labels is exponentially small for rho sufficiently small.
* Symmetric proximity H for pairs in these marks of graph distance <=3 and rank distance <rho has p(H_x)<=2u*rho*L*K_D/m. Both row bound R/m with R=2u*L*K_D and total bound R*rho/m hold. Choose rho small enough for weighted sparse-defect tail at a=alpha/16. Except for exponentially small weighted mass, fewer than alpha*m/16 actual vertices touch H.

Divide by fixed-size weighted mass lower bound. No first or second success marginal assumptions are used.

For each nonbad label, select witness edge and use interval of length rho immediately before or after its rank. By nonbadness it contains no old label from the witness endpoints' closed neighborhoods (actual root at boundary). Four labels alternating endpoint marks in this interval give literal successful augmentation.

There are linearly many vertex-disjoint witness edges. Nonbad labels in a single mark have rank spacing >=rho, so number <=J=floor(1/rho)+1. Choose one nonbad selected label per such mark, yielding >=alpha*m/(8J) distinct anchor marks. A witness edge intersecting a previously chosen edge has anchor within distance two of one of that edge's endpoints. Greedy packing retains >=c_p*m disjoint witness edges, c_p=alpha/(16J K_D). Drop any edge whose endpoint mark has >B0 actual labels, taking B0>=2/c_p. At most m/B0 such marks, hence >=c_p*m/2 edges remain with endpoint occupancy <=B0. This packing depends on actual success only to estimate probability of useful revealed data, not for observer's hidden-membership selection.

## 4. Independent activation and hidden membership

At intensity m independently flag each actual label in a large-component mark as free with probability 1/2. Generate independent ghost Poisson labels in each such mark at rate lambda_i, twice free-actual intensity. Independently activate each mark with probability 1/2. All actual labels of inactive marks are fixed; ignore their ghosts. In active marks reveal fixed actual labels and unmarked candidate pools (free actual labels plus ghosts), without revealing membership. Conditional on these labels candidate bits are independent Bernoulli(1/3). All orientations observable (generate independent residual pair edges as needed).

Observer sees G and activation, hence induced active graph. Retain only its components of exactly two adjacent marks with exactly two candidates in each mark. Reveal actual/ghost membership outside retained components. Let F be fixed actual labels after this reveal. For every retained component C reveal:
* parity of actual candidate count in each of its two marks;
* its syndrome vector toward F, i.e. for each fixed y, XOR of incoming bits at y from actual candidates of C.

These are genuine additional conditioning variables, not guessed from success, and can take any value.

The conditional weighted law factors over retained components. For k candidates and assignment with h actual bits, membership probability times contribution 2^h is

    (1/3)^h (2/3)^(k-h) 2^h = (2/3)^k.

Thus under V surviving assignments are uniform. Fixed-label parity constraints are determined entirely by their known internal tournament and the revealed syndrome vectors. Distinct retained components have no G edge between them; their cross orientations are constant by mark. Their contributions to one another depend only on revealed mark count parities. Constraints within a component depend only on its own assignment and these revealed data, including F. On every positive-weight reveal cell the local feasible assignments are independent, each uniform over its nonempty feasible set.

Call a component good if empty and all-four assignments are both feasible under revealed data, an observable test not dependent on which assignment was chosen. Both have probability >=1/16, since there are only 16 bit assignments. If >=kappa*m good components, conditional maximum atom of total N is O_kappa(m^(-1/2)): each good independent count law contains a fair {0,4} coin with mixing probability at least 1/8; expose independent mixture choices, use Chernoff for a linear number of fair coins, then maximal binomial atom bound.

## 5. Many good observable components under actual success

Condition on N=m and success and use packing from Section 3 on its event of conditional probability 1-o(1). For each witness edge with chosen interval and alternating endpoint order, these independent auxiliary events suffice:
1. activate endpoints and deactivate all other neighbors (probability >=2^(-2-2D));
2. flag every old actual label of both marks fixed (probability >=2^(-2B0));
3. generate exactly two ghosts in each endpoint mark (probability >=e^(-2L)*delta^4/4), and have their four ranks in the chosen length-rho interval in the prescribed alternating order (probability >=ell^4*rho^4/6 conditional on counts).

For the last bound, two labeled draws from each of two marks have four permutations yielding prescribed alternating mark order, total Lebesgue volume 4*rho^4/4!=rho^4/6. All factors fixed positive. No condition on ghosts or flags outside edge needed.

This produces one retained two-mark component, actual hidden membership empty. All-four assignment gives literal successful augmentation. It has zero count parity in each mark and zero syndrome toward every old actual vertex: for each new same-mark pair, an old comparison-neighbor rank lies outside interval, so both arcs to that old vertex coincide, and all other old vertices see constant mark arcs. Contributions from other retained components are determined by their mark parities regardless of hidden assignments. Therefore both empty and all-four feasible in reveal cell, so component good.

Different packed edges disjoint; individual probability estimate holds regardless of dependence between activation events. Linearity gives expected number of good components conditional on success >=c_1*m for fixed c_1>0, sufficiently large m. Number of all marks <=m/delta, hence good components <=m/(2delta). Thus conditional probability of observable event G_* with >=c_1*m/2 good components bounded below by fixed c_2>0.

On G_* conditional atom bound yields

    E[V 1_(N=m) 1_(G_*)] <= C_1 E V/sqrt(m) <= C_1 sqrt(2)/sqrt(m).

Left side >=c_2 b_m Pr(Pois(m)=m). Poisson mass at m >=c/sqrt(m), hence b_m<=C. This proves the theorem, with unbounded components, arbitrary fixed D, no tilt or small-coefficient condition.

## 6. Bounded tree clusters with pair-specific interleavings

For bounded clusters common rank comparability can be removed entirely. Suppose mark regions (or groups with bounded internal decoder marks) have atomless local order ranks. A non-mark-constant cross pair has a single measurable pairwise interleaving order on union of the two groups preserving both local orders, in which cross orientations are given by earlier/later decoder bits of the original marks. A monotone staircase comparator, nonincreasing along one local rank and nondecreasing along other, gives such an interleaving (reverse orientation bit if needed). The same interleaving must apply to all mark pairs across those groups. Suppose graph of nonconstant interfaces is a forest with components of <=Q groups. All other interfaces mark-constant, rates in [delta,L], at most B marks/group. Then b_m<=C(alpha,delta,L,Q,B), arbitrary local rank laws and rank/mark correlations.

Measurable order gluing: induct on a finite tree, removing leaf j attached to parent i. Assume remaining groups have common atomless uniform order rank t_R preserving all their local orders and specified pairwise comparisons. Reparametrize local ranks by CDFs. For leaf label y the parent labels preceding y in pair order form an initial segment of parent rank of normalized mass g(y). Function g nondecreasing in leaf rank. Let c(g) be essential infimum of t_R on parent labels of parent rank >g, with c(1)=1. This is measurable nondecreasing. Because t_R preserves parent order, parent labels of rank <g have t_R<=c(g) a.e., and those of rank >g have t_R>=c(g) a.e.; equality null for any fixed g because t_R atomless on parent. Place y at cut c(g(y)) in remaining order, ordering leaf labels with same cut by local rank. Independent old/new labels have no tie in t_R versus cut except on null set. Resulting total relation measurable, transitive a.e., preserves old merged order and every specified parent-leaf comparison. Its normalized indegree score is an atomless uniform rank by transitive score argument in even-five-effective-stability-agent123.md, Section 4. Induction complete.

Group each bounded tree component into one mesoscopic region with <=QB marks and glued order. Its kernel is one finite marked ordered decoder, including mark-constant nonedge interfaces. Apply exact theorem. If true kernel differs by o(1/m) symmetric support from such reference with bounded constants, marked-decoder-dispersed-robustness-agent123.md also applies under its row-degree or success-marginal hypothesis. Arbitrarily large fixed-coefficient errors within clusters included in exact reference, not treated as edits.

This corollary does not assert arbitrary pairwise staircase blocks have simultaneous common interleaving: cycles of order constraints, multiple incompatible comparisons between same marked groups, and unbounded tree components with incomparable ranks are omitted. Nor can one approximate arbitrary staircase by increasingly many marks and invoke small-error robustness without uniform threshold in mark count: that argument is circular.

## 7. Scope for #5081

Large-component theorem handles arbitrary fixed-coefficient natural-scale defects on unbounded paths, cycles and other bounded-degree networks when exact shared-order comparisons have comparable ranks; bounded-cluster theorem handles pair-specific interleavings without rank comparability. Local four-extension argument and graph-level activation avoid choosing kernel modifications using actual anchors. Weighted geometry estimates remove optimizer assumptions.

These are sufficient classes, not deductions of their hypotheses from A46's arbitrary natural-scale partition or A23's sample-dependent grid concentration. Many tiny one-sided heavy-row blocks with unbounded possible target identities remain outside bounded-degree network class; rare full-order energy branch untouched. Analytic arguments in prose; ABAB Boolean algebra has earlier Lean certificate. No original verified count change.
