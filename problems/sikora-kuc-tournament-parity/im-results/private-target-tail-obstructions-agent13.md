# Sharp weak-L1 tail and monotone-profile decay obstructions

Agent 13, 2026-12-15, issue #5081. Exact deterministic constructions clarifying two insufficient stronger premises. Neither is a counterexample to Sikora–Kuc Conjecture 9.1.

## 1. Weak-L1 tail is sharp even for a realized successful common-cell partition

Fix even g>=4, constants 0<lambda<1 and 0<h<(1-lambda)g. For each odd m>=g let K=m and J=floor(m/g). On an atomless probability space put m cores M_i each of mass lambda/m, grouped in J disjoint groups of g (ignore leftover cores). Put disjoint residual sets H_j each of mass h/m, one per group, and an arbitrary leftover residual of nonnegative mass 1-lambda-Jh/m. Give each M_i a balanced measurable bit c_i(x) and any atomless deterministic internal tournament (transitive suffices). Between distinct cores use the regular cyclic tournament on m vertices, constant in both labels. Thus one label per core forms a successful m-sample: all indegrees equal (m-1)/2.

Split H_j into g equal-mass types H_(j,r), r=1,...,g. For its own group of cores, orient y-to-x by the sign

    s(y,x)=(-1)^(v_(r,i) c_i(x)),       v_(r,i)=1 if r!=i, 0 if r=i,

where i is the local core index; outside its group choose all such arcs constant by core. Arcs between residual labels arbitrary deterministic antisymmetric, and all remaining core-to-residual arcs homogeneous. This defines a deterministic kernel up to null sets.

Take any realized base S consisting of one representative x_i in each M_i (with distinct labels automatically). Every label of M_i has precisely the same profile to S outside x_i, hence M_i is a subcell of the actual successful single-completion cell C_i(S). The event that an ordered iid m-sample has one per core has positive probability m!(lambda/m)^m. No independence of cells from S is needed. Outside M_i, disagreement of any x with x_i occurs only in its H_j and has mass at most h/m. Thus A32's pointwise rowwise hypothesis holds with R_0=h. For y in H_(j,r), exactly g-1 cores have balanced signs, all other cores homogeneous. Hence

    Lambda(y)=m sum_i min(p(M_i^+(y)),p(M_i^-(y)))=(g-1)lambda/2.

All other residual labels have Lambda=0. Taking B_g=(g-2)lambda/2,

    p{Lambda>B_g}=Jh/m,
    lim_(m odd -> infinity) B_g p{Lambda>B_g}=(g-2)lambda h/(2g).

As g grows the product approaches lambda h/2. This is the weak-L1 scale, uniformly in g. For every fixed such g the exceptional mass has a positive limit h/g, not o(1/m); even if g=g_m grows slowly with m, the exceptional mass is order 1/g_m, not necessarily o(1/m). The example is a frozen successful realized partition, rather than a generic unrelated rowwise decomposition.

The g rows v_r form an invertible matrix over F_2: V=I+J_g and V^2=I since g is even and J_g^2=g J_g=0. Distinct target types within a group therefore impose independent linear profile syndromes on the core-color bits. In an independent rate-m Poisson residual pool, every H_(j,r) is occupied independently with probability 1-exp(-h/g). Choosing one target per occupied type gives a rank exactly equal to the number of occupied types (different groups use disjoint coordinates). Its expectation is Jg(1-exp(-h/g)); Chernoff gives rank Theta_g,h(m) with probability 1-exp(-c_g,h m). Thus neither bounded rank nor o(m) rank at fixed high-profile cutoff follows from the partition assumptions. This is compatible with the rank-ready transfer theorem, which permits a sufficiently small linear rank fraction. It rules out a stronger tail or bounded-rank argument based solely on A32's deterministic partition assumptions.

**Scope:** the base event is positive but may be rare under successful sampling. We do not assert p is a bounded-factor weighted optimizer, nor that the actual success-conditioned law typically produces this partition. Thus the construction does not exclude using the additional A46 bounded-product-tilt and reciprocal-completion information for a stronger tail theorem. No divergent normalized density is asserted.

## 2. Bounded incoming rates and monotone interfaces do not imply decay to zero

This independent example uses transitive cores and deterministic monotone private interfaces. For each odd m let K=m and fix h>0 with m>h. Take K disjoint regions R_i of equal mass (1-h/m)/K. Each R_i is [0,1] x {0,1} with independent uniform rank t and fair bit c. Its internal arcs are exactly transitive in t, irrespective of c. Take an extra marker region H of mass h/m with any deterministic internal tournament. Between different R_i use any fixed tournament quotient, homogeneous in whole regions. Between H and R_i orient by bit: y-to-x is +1 for c=0, -1 for c=1. The kernel is deterministic on the atomless label space.

Choose core M_i=R_i intersect {c=0}, all transitive; residual includes B_i=R_i intersect {c=1} and H. Core-core arcs homogeneous. A target y in B_i has a threshold profile along the rank of M_i, all other residual interfaces homogeneous by core. Relative to any constant reference sign for this threshold, every core row has defect mass at most p(B_i)=(1-h/m)/(2m); every target's total defect rate toward cores is <=1/2. Thus the natural-scale row and incoming target rate bounds hold with fixed constants, and all nonconstant residual profiles are monotone. The within-core overlap integral of these threshold targets is a positive constant, so the small-overlap hypothesis of [the four-point phase theorem](diffuse-residual-four-point-phase-agent13.md) is not met.

Condition a size-m iid sample on exactly one label y in H. For each region R_i, condition on its count, all sampled ranks, and the region assignments of the other labels. The inter-region contributions to each sampled vertex are now fixed, constant within each region. Its transitive internal row parity is fixed by its local rank among that region's labels. Its single edge to y flips the parity precisely with its independent fair bit. Hence there is exactly one required bit for each of the m-1 labels outside H to meet the forced common sign u_m. Their bits are independent and uniform, so this event has probability 2^(-(m-1)). For an odd m the product of all row signs is always (-1)^(m(m-1)/2)=u_m^m, so if the m-1 exterior row signs equal u_m then y's row sign automatically equals u_m. Therefore

    a_m >= P(exactly one H label)
         = h(1-h/m)^(m-1) -> h exp(-h)>0.

In particular no uniform O(m^(-1/2)) estimate can hold for all bounded-degree monotone-private profiles under constant target, even with exact transitive interiors and exact homogeneous core-core arcs. This does NOT refute a uniform O(1) bound. The two interleaved colors and small shared marker are precisely a situation in which a count-smoothing rather than pure phase-decay argument is needed. A140's ordered network and the A13 rank-ready transfer cover this example with both colors retained as marks.

## 3. Consequence for the remaining proof

The high-profile weak-L1 cutoff cannot be replaced by an arbitrarily small tail at the 1/m mass scale or by bounded syndrome rank using only the deterministic realized-cell assumptions. The low-profile monotone branch may achieve a positive central normalized density and therefore cannot be eliminated by proving characteristic decay in all cases. A viable remaining theorem must allow both rank-restored count smoothing and phase contraction, or exploit additional optimizer/accepted-replacement structure. These exact examples are obstructions to proposed strengthening of intermediate estimates, not to the original conjecture. No original verified count change.
