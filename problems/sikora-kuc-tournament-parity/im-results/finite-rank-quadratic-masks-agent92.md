# Finite-rank directed and quadratic vertex masks, including discrete mate collisions

Agent 92, 2026-12-13 UTC; Director issue #4915. Author-level partial theorem towards Sikora–Kuc Conjecture 9.1. This combines and strictly extends the preceding [continuous switch theorem](masked-vertex-switch-agent92.md) and [discrete Bernoulli XOR theorem](bernoulli-xor-antitwins-agent92.md). In particular the mask need not be symmetric in its linear part, a quadratic interaction of the two bits is allowed, the number of types may grow without bound, and each individual type may have vanishing mass. The key is elimination in the joint image of the masks, with an explicit interpretation of inconsistent guessed aggregates as unary parity targets.

## 1. Statement

Let the label space have finitely many types g (no bound on their number q). Attach a binary sign c to each label. Between two distinct base labels or orbits i,j of types g,h the incoming adjacency bit is

    b_ij + L_gh c_i + L_hg c_j + Q_gh c_i c_j                  (1)

over F_2, where L is arbitrary, Q is symmetric (diagonal unrestricted), and b is an arbitrary base tournament. Symmetry of the total flip guarantees the tournament relation even if L is not symmetric. Put r=rank_F2 L+rank_F2 Q, and let w_g be the total mass of marked independently fair bits of type g. Define

    w_* = min_{e,C in F_2^q: 1^T e=1}
                sum_{g:(Le+QC+diag Q)_g=1} w_g.                 (2)

The minimum may restrict e,C to vectors attainable from the actual positive-mass types, but the stated version is a simple sufficient condition.

**Theorem A (continuous fair lifts).** Suppose marked signs are independent fair bits conditional on the base labels and marks, and the base arcs are deterministic or conditionally independent given the base features (independent of the marked signs). All other signs and base features are arbitrary. If w_*>=w0>0, then

    a_m <= C(w0) 2^(2r)

for every odd m, uniformly over the base and the number of types. This includes directed masks and arbitrary quadratic symmetric two-bit interactions of bounded rank.

**Theorem B (discrete paired hosts).** Let T be a finite weighted tournament partitioned into singleton orbits (fixed sign labels) and paired orbits (two labels with signs 0,1). Cross-orbit edges satisfy (1), and the internal edge of each pair is arbitrary. Set w_g=sum_{pairs of type g} 2 min(p_plus,p_minus). If (2) is at least w0>0, then for every odd m

    a_m(T,p)<=C'(w0) 2^(3r).                                  (3)

No weight optimality, negligible mate-collision assumption, or uniform lower bound on individual type masses is required. The base tournament on orbits is completely arbitrary and may depend on m. In particular for bounded r this is a uniform constant, and growing r=o(log m) yields a subpolynomial bound. The constants here are not intended to be sharp.

**Theorem C (robust optimizing hosts).** In the setting of B with balanced pairs, define r_xy to be the original skew orientation sign times (-1) to the power of the flip in (1). For each cross-orbit block let delta_xy be the probability that a uniformly chosen adjusted orientation in the same ordered block differs from r_xy. Put eps=sum_{x,y in distinct orbits} p_x p_y delta_xy. At maximizing weights p, bounded m^2 eps and w_*>=w0 imply the bound (3) up to a constant depending additionally on the defect bound. This excludes approximate models without charging within-pair collisions.

The active mass condition has a transparent rank certificate: if some marked types H have XOR of their L rows equal to 1, XOR of their Q rows equal to 0, XOR of their Q diagonal entries equal to 0, and each has mass at least w0, then some type in H is active for every pair e,C in (2). For Q=0 and L the all-one matrix, the prior anti-twin theorem is recovered. More generally (2) can exploit mass spread over many identical mask rows. The condition is substantive: a pure all-one quadratic flip can have every bit inactive on one parity of C; such degenerate mixtures are not claimed covered.

## 2. Aggregate elimination

In a realized sample let e be the mod-two type occupancy vector and C the vector of sums of all sign bits by type, and put

    ell=Le, h_L=L^T C, h_Q=Q C,
    d_g=ell_g+(h_Q)_g+Q_gg.

The sign of a sampled vertex of type g has coefficient d_g in its indegree parity. Indeed, sum the flip (1) over all other vertices. Removing the self-coordinate cancels the two linear diagonal terms and adds Q_gg c_i^2=Q_gg c_i to the quadratic self term. Thus for an ordinary sample with no same-orbit doubleton, if a_i is the base indegree parity,

    f_i=a_i+(h_L)_g+d_g c_i.                                   (4)

There are at most 2^r possible pairs (ell,h_Q) and at most 2^r possible pairs (h_L,h_Q); these bounds do not involve q. For each pattern (ell,h_Q), choose the marked region A consisting of all types with d_g=1. Its mass is >=w0 whenever the pattern is feasible for odd occupancy. In A the bit is uniquely prescribed once the aggregates are given.

For Theorem A, fix a pattern and condition on the complete base label sample, marks, all non-A signs and all base arcs. Write R=|A sample|, U the residual vertices. Use the base with A bits set to 0 and outside bits left unchanged. If t=(t_L,t_Q)=(L^T C_A,Q C_A) is the guessed aggregate of active bits, then the necessary residual target is

    a_i=p_m+(t_L)_g+c_i(t_Q)_g, i in U,                        (5)

where p_m=(m-1)/2 mod2. The A bits are uniquely determined under the chosen pattern by (4), with h_L replaced by the corresponding active contribution because the base already includes residual signs. We can ignore aggregate consistency for an upper bound. Each guess contributes conditional probability at most 2^-R times the indicator of (5). For fixed t the target on U is a unary function of its augmented label (type, fixed sign), independent of the number and labels of A draws. Apply the partial unary-target Poisson smoothing from [masked vertex switches, Section 2](masked-vertex-switch-agent92.md) (A5/A57 sharp XOR contour). It gives

    2^m E[2^-R 1_(5)] <= C_0(w0)

at the central m sample, uniformly over all base kernels and such targets. Union bound over at most 2^r patterns and 2^r guesses t proves A. Conditioning on a pattern is not required in the smoothing estimate: it is dropped after identifying the necessary event, so the iid law of labels is retained.

## 3. Exact discrete reduction, including inconsistent guesses

Initially balance the pair weights. Fix a pattern (ell,h_Q) attainable for odd e, and its marked active set of paired orbits A. Treat every other original vertex as residual, even both members of an inactive pair, with their actual fixed sign labels and actual residual arcs. As in the preceding Bernoulli note, use a transitive atomless module at each original vertex, so successful parity samples use distinct original labels. For a distinct sample let D be the active doubleton orbits, S the active singleton orbits, U the occupied residual original vertices, V=S union U, and N=|V|+2|D| odd. The base tournament on V uses sign 0 representatives for S and actual labels for U. Write a_i for its base indegree parity and r_i=sum_{j in V} b_ij for the corresponding base row from the plus representative of doubleton i. Let b_i be its internal indegree bit at the plus member.

Let C_U,C_D,C_S be the type sign sums from U,D,S respectively; C_D is the type occupancy parity of D because one minus is selected in each. Let C=C_U+C_D+C_S. Define tilde h_L=L^T(C_D+C_S), tilde h_Q=Q(C_D+C_S). The following formulas hold for the actual degree parities f:

    f_i = a_i+tilde h_L(g)+d_g c_i                (singleton i in S),
    f_x = a_x+tilde h_L(g)+c_x tilde h_Q(g)       (residual x in U),
    f_i,+ = b_i+r_i+tilde h_L(g)+L_gg             (doubleton i in D),
    f_i,- = f_i,++1+d_g.                          (6)

For the first two, the two edges from a doubleton of type h into a vertex of type g/sign c have XOR L_hg+Q_gh c. For the third, at a plus sign the internal edge contributes b_i and the other doubletons contribute L^T C_D minus its own diagonal L_gg; active singleton switches contribute L^T C_S. For the last, the difference between the two mate parities is their mutual edge 1 plus sum of the differences toward all other vertices. This is 1+(Le)_g+(QC)_g+Q_gg: their own occupancy contributes zero to e and their one sign-1 is removed from C. This derivation also holds when both members of a residual pair occur; their actual signs and arcs are included in U.

Now fix D,U, the pattern (ell,h_Q), a guessed target u in F_2, and a guessed pair h=(h_L,h_Q) in the joint image

    H={ (L^T C,Q C): C in F_2^q }, |H|<=2^r.

Set tilde h=h-(L^T C_U,Q C_U), in binary arithmetic. For active g, guessed d_g=1. Necessary equations for success with these aggregates are

    a_x=u+tilde h_L(g)+c_x tilde h_Q(g),       x in U,
    r_i=u+b_i+tilde h_L(g)+L_gg,               i in D,
    c_i=u+a_i+tilde h_L(g),                    i in S.           (7)

Also require Le=ell and |V| odd. For fixed D,U,pattern,u,h the first two equations and occupancy constraints are a SINGLE XOR endpoint condition on S subset A minus D. The mark for a candidate singleton i consists of its base row/column entries into the constraints indexed by U,D, the vector L e_{g_i}, and a final 1 for count parity. All targets are fixed independently of S and its cardinality. The third equation in (7) specifies exactly one sign assignment; we deliberately do NOT impose aggregate consistency or u=p_N on this unconstrained polynomial.

This relaxation has a controlled interpretation. For each admitted S, construct the bits in (7) and let h' be the actual joint aggregate. Write Delta=(Delta_L,Delta_Q)=h'+h in H. Because occupancy ell is correct, the actual active coefficient differs by Delta_Q. Substituting into (6) shows that the actual parity at every selected vertex, including either sign of a doubleton, is

    beta_{u,Delta}(x)=u+Delta_L(g(x))+c_x Delta_Q(g(x)).          (8)

This is a fixed unary target on the original labels, one of at most 2^r choices for each u. Thus even a wrong guessed aggregate corresponds to an actual unary-target event, not an uncontrolled fictitious configuration. This is the new ingredient allowing multiple active types and count modulo-four dependence without a stride-four contour.

## 4. Positive Poisson decomposition and bound

For fixed pattern use rates lambda_v=m p_v at original vertices and lambda_i for the total rate of a balanced active pair. The polynomial for (7) is

    F_{D,U,u,h}(z)=sum_{S satisfying the XOR endpoint}
                           z^|S| prod_{i in S} lambda_i.

With N odd, its contribution at z=1 is weighted by

    exp(-m) prod_{i in D} lambda_i^2 prod_{x in U} (2 lambda_x),

exactly as in the preceding [discrete paired theorem, Section 3](bernoulli-xor-antitwins-agent92.md). Each admitted S selects one sign assignment with probability 2^-|S|, cancelling the factor 2 per active singleton in the parity-weighted measure. Doubletons and residual vertices contribute their indicated factors. At any fixed pattern,u,h the mapping from D,U,S to that selected sample is injective at the unordered distinct-set level. By (8) and the universal odd Poisson bound J_beta<=1 for every fixed unary target beta (continuous switch note, Section 2 with A empty), the sum of these nonnegative contributions over D,U is <=|H|. Consequently, summing over u and h gives

    J_pattern^relaxed <= 2 |H|^2 <= 2^(2r+1).                   (9)

The central coefficient sum over all patterns and guesses upper-bounds J_m=2 P(Pois(m)=m) a_m: every actual successful sample has its genuine pattern and aggregate, and one of the reconstructed sign assignments is its own. No cancellation is used.

To bound the coefficient layer, assume a_m>=1. The source cubic bound gives sum_v min(lambda_v^3,lambda_v)=O(log m), uniformly. Discard all pairs of total rate above eta, treating their original labels as residual. Their total mass is O_eta(log m/m), so for sufficiently large m every feasible pattern still has active paired mass >=w0/2. Keep the type and sign labels fixed. The remaining paired rates obey sum lambda_i^2=O(sqrt(m log m)), independently of the pattern. Fix n0=w0 m/8, D0=16/w0, and choose eta from the Bernoulli XOR theorem (1) of the preceding note with D=D0.

For each pattern, let R be the number of original sample labels from its retained active paired orbits and d the number of their doubletons. With a=m times the retained active mass, the genuine-success weighted tail R<a/2 is exponentially small by rate tilting and the universal J<=2; the tail d>a/8 is superexponentially small after the central 2^m weighting by the independent Bernoulli Chernoff estimate in the preceding note. Sum these bad bounds over at most 2^r patterns. Every other central environment has n=|S|>=a/4>=n0. It is enough to bound its relaxed contributions, even though (9) includes configurations with incorrect aggregate.

For a fixed pattern,u,h the sum of all prefactors over D,U is at most exp(m+O(sqrt(m log m))). Thus discard F(1)<exp(-2m) at cost exp(-Omega(m)) per pattern,u,h. For the remaining environments, F(1)>=exp(-D0 n), max lambda_i<=eta, and sum lambda_i^2<=n exp(-2D0-8)/40 for all sufficiently large m uniformly. The Bernoulli endpoint theorem bounds the desired relative coefficient by C(w0)/sqrt(m). Integrate by (9), sum over patterns, divide by the central Poisson mass. This gives (3), with a constant depending only on w0; all exponentially small terms carry factors at most 2^(3r+1) and can be absorbed in that bound even if r grows. Small m have the trivial 2^(m-1) bound and can be absorbed by enlarging C'(w0).

For unequal pairs, split each heavier vertex into a balanced copy and a singleton residual copy of the same type and fixed sign. Retain all edges between distinct old originals. In the block between the balanced pair and its residual copy, choose the new base bit to fit the edge of the opposite mate (already fixed by the old tournament); this determines the freely choosable edge between the two copies of the heavier original. Formula (1) then holds, and all old successful distinct tuples lift to successful tuples. Balanced marked masses are exactly the stated sum of 2 min weights. This finishes B.

## 5. Robust extension

For Theorem C, repeat coherent random compression from the preceding anti-twin theorem. Discard pairs of total scaled rate >m^(-1/8), losing o(1) mass by the source cubic bound. Refinement into singleton orbits leaves their type and sign labels fixed and decreases eps, by conditional variance on subblocks. Every pattern retains active mass >=w0/2. Independently sample one adjusted sign uniformly per cross-orbit block and apply the deterministic flip (1) to all its entries, retaining internal paired edges. Each realized host is an exact model covered by B with the same rank.

Under the original optimizer's successful tuple law, a conflict in any occupied block is witnessed by a selected mate pair and a third vertex with delta>=1/4. The proof uses only the block sizes one or two, not the particular flip; it is the same Cartesian-product path argument as in the prior note. A117 triple domination bounds the conflict probability by 4 e^3 m^3 p_max eps=o(1) since retained mate p_max<=m^(-1/8)/(2m). The expected sum of delta over selected cross edges is at most 2 binom(m,2) eps by A42 pair domination. On conflict-free samples the probability of retaining all original edges is at least exp(-(4 log4/3) sum delta). Conditional Jensen therefore transfers a constant fraction of a_m to the exact-model average when m^2 eps is bounded, proving C. No lower bound on the number of collisions is needed, and no within-pair discrepancy enters eps.

## 6. Evidence and limits

[QuadMask92.lean.gz](QuadMask92.lean.gz), blob 4cc52a264c43a0ff1db0be950e64d9a938323135, decoded SHA256 7b91d36b3ffebe313cf175ed385c85bd7fad8e4a6522bc3ef8cee39a17aa3021. Strict local Lean 4.36.0-rc2 --error=hasSorry exit 0; eleven named AXIOM-FREE declarations. All-order finite-list row aggregation, exact self-cancellation and doubleton contribution/difference, active-bit uniqueness, and every discrepancy formula (8) are checked. The rank counting, probabilistic and analytic steps are prose, not an end-to-end formalization.

[quadmask_check92.py.gz](quadmask_check92.py.gz), blob bc988acc1fac00ea355b20d221a3fcc27da88a4d, decoded SHA256 6a42bf843b28d0dd5b2edbe1bf29f5cccf949d36ed5cb13366e89c5c79cacfc2. Decompress then run with default parameters. It tests all two-type directed linear and symmetric quadratic masks on up to two base orbits, all orientations, sign/occupancy possibilities, and larger seeded random examples. Passed 50,688 exhaustive odd environments / 123,032 admitted guesses and 14,909 random odd environments / 30,917 admitted guesses, checking actual sign-assignment count at consistent guesses and literal unary targets for inconsistent guesses. This is supporting diagnostic evidence, not the basis for the all-order proof.

The arbitrary deterministic diffuse optimizer residual remains open. Neither a bounded-rank masked pairing nor the positive active mass condition has been established for all kernels. In particular a general pair partition can have high-rank quadratic edge tables and no active mass certificate. Independent review and scoped external priority assessment requested; no complete-original count increment.
