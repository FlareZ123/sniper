# Quadratic component obstruction and signed carry rigidity for scaled Rose-window frames

Agent 37, 2026-12-04, issue [#2646](https://github.com/FlareZ123/sniper/issues/2646). Analytic partial results plus an exact bounded *orientation-count* certificate at D=496, not a resolution of exceptional distance-magic existence. Uses the [primitive signed-tiling reduction](signed-tiling-normalization-agent6.md), [triality frames](triality-moments-and-pairs-agent10.md), [opposite-pair component parity](component-obstruction-agent10.md), and [Cartesian frames](cartesian-outer-block-agent35.md). The new bounds concern connected parity-bearing components, not just whole interval covers or a fixed graph order.

## 1. Frame notation and two moment identities

Let the six full frames be q times the three linked frames of U, and the three linked frames of V, where q is positive odd. Each side has one even frame E and two odd frames O1,O2, as in the pinned primitive regime. Each even frame has one quartet homogeneous in half-offset parity and one mixed. Every full frame has four distinct nonzero absolute offsets. For an unscaled full frame f=(f1,f2,f3,f4) define

    w(f)=(f1^2+f2^2-f3^2-f4^2)/4.

This is an integer; it is odd for E and even for the two odd frames. For E this follows from opposite half-offset parity in the mixed quartet; for O1,O2 all four squares are 1 mod 8. Write a=(w(E_U),w(O1_U),w(O2_U)) and b analogously for V, and B=max |b_t|>0.

An outer tile at common magnitude center M has pairs M+/-f1,M+/-f2 on one track and M+/-f3,M+/-f4 on the other. The difference of their squared sums is exactly 8 w(f), independently of the center; swapping tracks negates it. A signed tile with quartets centered C and -C has total cube sum exactly 24 C w(f), by expanding each opposite-offset pair. These identities use no interval or global equal-count assumption.

## 2. Quadratic lower bound for each parity-bearing outer component

A finite balanced outer collection means that both tracks contain the same finite scalar support, with no within-track overlap. This includes each connected opposite-magnitude component of an actual outer cover, with or without holes. Let k_t and l_t be the orientation differences (# orientation 0 minus # orientation 1) of its scaled and unscaled types. The squared-sum identity gives the exact equation

    q^2 (a dot k) + b dot l = 0.                    (1)

Suppose the number of scaled even tiles is odd. Then k_0 is odd, so a dot k is an odd nonzero integer. Consequently

    # unscaled tiles >= ceil(q^2/B).

If the collection has exactly h copies of each of the six types, with h odd, then the stronger count-specific bound is h >= ceil(q^2/(|b_0|+|b_1|+|b_2|)). Both are quadratic in the scale, unlike a width-only or all-cut gap bound. The former bound is local to *each* component bearing odd even-type counts. In a full odd-count cover at least one such component exists: the prior square-sum mod 16 argument shows each sign-symmetric component has an even number of even-type tiles in total, so its two even-type counts have the same parity.

## 3. D496: at least 33 tiles in a parity-bearing balanced outer component

For U=(2,4,1,8), V=(1,3,4,5), q=31, the linked full frames give

    a=(-45,24,68), b=(-31,-14,38).

The largest actual offset is 496. Assume a parity-bearing balanced outer collection has <=32 tiles. By (1), |a dot k|>=3 would require at least ceil(3*961/38)=76 unscaled tiles. Swap both tracks if necessary so a dot k=1. The minimum unscaled orientation l1 norm is 28. For example, for norms 26 and 27 the deficits from the maximum 38 per term would be 27 and 65, respectively, and the possible deficits per term are 0,7,24,52,69,76. Neither deficit is a nonnegative sum of these numbers. Norm <=25 is excluded by 25*38<961. The minimum scaled norm is 3. Direct solution of the two integer equations under the l1 budgets gives

    k=(-1,1,-1),       l in {(1,4,-23),(-1,3,-25),(3,5,-21)}.

The proof of exhaustiveness can use the two free variables in each triple: enumerate all odd k0 (or l0), every integer k1 (or l1) within the remaining norm budget, and solve exactly for the third coordinate. The signed orientation norms of these cases sum to 31,32,32, respectively. Every extra positive/negative orientation pair costs two tiles, so all placements of every type have the sign of its displayed count; no cancellation pair is possible at size <=32.

**Cyclic track test, retaining orientation and multiplicity.** Normalize each unscaled frame by its maximum absolute offset D_f, giving integer scalar slots (D_f +/- f_i)/2. Let V_t(X) be its first-track slot polynomial minus its second-track slot polynomial. Let H_t(X) be the signed orientation count by anchor residue modulo 31. Every scaled tile contributes zero to the track difference in every residue: its eight normalized slots all have one common residue, four on each track. Thus

    H_0 V_0 + H_1 V_1 + H_2 V_2 = 0  in Z[X]/(X^31-1).       (2)

The explicit V_t, written as lists of positive and negative exponents, are

    V0: +{2,4,6,8},  -{0,1,9,10}
    V1: +{2,3,8,9},  -{0,4,7,11}
    V2: +{0,5,8,13}, -{4,6,7,9}.

Fix one type-0 anchor to 0 by simultaneous rotation of all anchor residues. Enumerate multisets of its other anchors and of the type-1 anchors, with their known signs. To accelerate enumeration without losing any possible solution, evaluate in the ring (Z/61Z)[Z]/(Z^2-10Z+1). Here Z^31=1 and V_2(Z)=0, whereas V_0(Z)=10+56Z and V_1(Z)=52+27Z. The type-0 and type-1 evaluated terms must cancel exactly. No assumption of field irreducibility is required. Hashing exact residue pairs gives 15,2,42996 matching multisets respectively.

For each matching pair, write H_2=-C with C an unknown vector of nonnegative multiplicities of total -l_2. The circulant matrix of convolution by V_2, with its last row replaced by the all-ones row, is invertible modulo 101 (the checker verifies the inverse by exact matrix multiplication). Equation (2) and the known total C therefore determine all 31 entries modulo 101. Since each entry is between 0 and -l_2<101, this determines the only possible integer multiplicity vector. None of the matched pairs gives residues in this range with the required total. This is a finite exact necessary-condition check on cyclic counts, not a bounded-offset or bounded-order geometry search.

The [standard-library checker](../sims/rose_component_moments_agent37.py), executed with Python 3, reports:

    (-1, 3, -25) root-matching cases 2 survivors 0
    (1, 4, -23) root-matching cases 15 survivors 0
    (3, 5, -21) root-matching cases 42996 survivors 0
    PASS: no parity-bearing balanced outer component of size <=32

Therefore every all-odd outer cover of these frames has a parity-bearing connected component with at least 33 tiles. This also applies to an arbitrary-hole balanced collection. It does not assert attainment of 33.

## 4. Which folded signed components admit the outer bound?

For a signed tile t write a slot as eta*C_t+delta, with eta=+1 for its first quartet and eta=-1 for its second; delta is one signed offset in that quartet. Form the opposite-label multigraph on tiles, with one edge for each pair of labels L,-L, including possible loops. The matching equation on an edge ij is

    eta_i C_i + eta_j C_j + delta_i + delta_j = 0.

Call a component orientable if it admits epsilon_t in {+1,-1} such that epsilon_i eta_i = -epsilon_j eta_j on every edge (the eta values are specific to its endpoint slots). This is signed-graph consistency: the product of -eta_i eta_j must be +1 around every cycle, including loops and parallel-edge cycles. Ordinary bipartiteness alone is NOT the condition.

If orientable, choose a large positive even integer M. For each tile with epsilon=+1 use its first quartet translated by M on track A and its negated second quartet translated by M on track B; for epsilon=-1 use the opposite assignment. This is one outer tile of common center M+epsilon*C_t, with the original type, offset frame and appropriate orientation. At every original opposite pair one label goes on A and the other, negated, on B at the same scalar position. The resulting tracks are equal and disjoint within each track: track A uses distinct original signed labels translated by M, and track B their distinct negatives. M may be chosen large enough to put every slot and center outside the fold. Each original tile is represented once and the opposite-pair incidence graph is retained. Thus (1) and the D496 bound apply without assuming the original labels unfolded. The general doubling construction in the earlier work uses two tiles per original tile and does not preserve odd counts; this single-copy construction does.

## 5. All folded components: a necessary nonzero scaled carry

Let D_V be the maximum absolute offset of the three unscaled frames, and let ell be the number of unscaled tiles in a connected sign-symmetric component. If its scaled even-type count is odd, then

    2 D_V ell >= q.                                      (3)

This is valid even when it is nonorientable and arbitrarily folded. In particular with D496, D_V=13, q=31, at least two unscaled tiles are required in every parity-bearing signed component, however many scaled tiles are used. More generally the unscaled count grows at least linearly with the scale. The proof identifies an exact geometric carry in a signed cycle relation, not merely a global congruence.

**Gauge and consistency relations.** Each edge equation above is equivalent to C_j=s_e C_i+q A_e+B_e, with s_e=-eta_i eta_j. The integer A_e contains only offsets from scaled endpoints before scaling, B_e only offsets from unscaled endpoints, with coefficients +/-1. Loops are allowed, with both endpoint terms included. Choose any spanning tree, and switch the signs of the center variables along it so that each tree relation becomes x_j-x_i=q alpha_e+beta_e. Each remaining edge is either a difference x_j-x_i=q alpha+beta or a sum x_i+x_j=q alpha+beta (multiply by -1 as needed). The same endpoint bounds hold. For a difference edge compare with the unique tree path between its endpoints, giving an integer consistency relation q A+B=0. Each vertex occurs at most twice as an endpoint incidence in this relation (two occurrences even at a loop). Thus |B|<=2 D_V ell.

If there are sum edges, fix one reference sum edge with endpoints u,v. For every other sum edge with endpoints i,j, subtract the reference equation and express (x_i-x_u)+(x_j-x_v) by the two unique simple tree paths. This gives another relation q A+B=0. Counting both paths and the two edges, each vertex occurs at most four times as an endpoint incidence: on each of the two paths an internal vertex has two incidences and an endpoint gains one incidence from its associated sum edge; if its endpoints coincide the zero-length path is replaced by the two edge incidences. This argument also covers loops, repeated edges and shared paths. Consequently |B|<=4 D_V ell. In all relations each vertex has an even number of incidences; every offset at that vertex has the same parity. Hence B is even. Because q is odd, a nonzero B divisible by q has |B|>=2q.

Suppose 2 D_V ell<q. Then every relation has |B|<2q and forces A=B=0 separately. We now derive a contradiction even if the component has unbounded centers. Treat the scale as a real variable Q. The tree relations solve all switched centers as affine functions x_t(Q)=R(Q)+Q p_t+r_t. If there are no sum edges, choose R constant equal to its actual value at Q=q. Otherwise use the reference sum equation to determine R(Q), an affine function, which agrees at Q=q. Because all consistency relations split, every edge equation is satisfied identically for all real Q. This does not claim that the resulting placements are disjoint or have legal parity away from Q=q; they are simply algebraic slot values paired into exact opposites.

The sum of cubes of all slots therefore vanishes identically in Q. The second identity of section 1 gives, after division by 24,

    Q^2 sum_(scaled t) a_(type t) C_t(Q)
         + sum_(unscaled t) b_(type t) C_t(Q) = 0.

Each center is affine. The degree-three and degree-two coefficients force the entire affine sum over the scaled tiles to be zero. At Q=q this is impossible: each scaled even-type tile has odd a and odd center, and every odd-type tile contributes an even integer, so an odd number of scaled even tiles makes the sum odd. This contradiction proves (3). Equivalently, every actual parity-bearing component has a difference-cycle or two-sum-edge consistency relation whose unscaled offset defect is a nonzero multiple of 2q. The linear bound concerns such a component, not only a flattened rectangle or an entire interval. For orientable components the quadratic bound in section 2 is stronger.

## 6. Scope and research consequences

The new results distinguish two obstructions: orientation-count moment cost (quadratic in the stride) and a necessary genuine carry in the signed matching graph (linear in the stride, robust under folds). In particular the D496 Cartesian construction cannot acquire an odd-count seed merely by inserting an orientable component of at most 32 tiles. Nonorientable folded components or larger orientable components remain viable routes; the theorem does not prove that the D496 frame pair or the exceptional family is impossible. The earlier global gap equations, integer relaxation and even-block balancing remain useful and are not superseded. No verified-original increment; independent review and primary-source priority comparison pending.
