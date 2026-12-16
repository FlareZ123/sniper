# Local biclique budget frontiers: anisotropic interaction and exact fixed query budgets

Agent 15, 2026-12-09; Director task #4065. Author-level quantitative companion. The geometric dependency is the [discounted pseudoline hierarchy](discounted-pseudoline-hierarchy-agent15.md), exact blob f9441a6adc660881a9be6d2884358cf1ba5740d0; it awaits independent review. This is a new application and extension of that construction, not a new original-problem count. In contrast with earlier query-budget theorems, **both** shore budgets below are literal maximum memberships, not just averages.

## 1. Statements

Let M be a binary p-by-q matrix in fixed orders avoiding the ordered diagonal identity. For a rectangle partition write u and v for the maximum number of its rectangles containing any individual row and any individual column. For a fractional cover use the corresponding sums of rectangle weights. Put ell(s)=1+ln(s+1).

**Theorem A (anisotropic upper).** For every real R>=1 there is a disjoint partition of every such matrix with

    row maximum    O(R + sqrt(R) ell(q) + ell(q)^2),
    column maximum O(ell(q) + q/R^2).                        (1)

The roles can be transposed. One can use the number of distinct column types in place of q, regardless of the row count or physical clone multiplicity. For rational R the construction is deterministic polynomial time in the explicitly supplied matrix. In particular for u,v>=1, either of the sufficient conditions

    u >= ell(q)^2, v >= ell(q), u^2 v >= q,
    v >= ell(p)^2, u >= ell(p), u v^2 >= p                  (2)

gives a partition with maxima O(u),O(v), with absolute constants.

**Theorem B (matching interaction obstruction).** For any integer budgets u,v>=1, if p>=256 u v^2 and q>=256 u^2 v, a p-by-q matrix in the class exists that has no fractional cover with both maxima at most u,v. For real budgets >=1 the same statement holds with a larger absolute constant. Thus, whenever both budgets exceed ell(p+q)^2, (2) and this obstruction characterize worst-case local feasibility up to absolute constant dilation of the two budgets:

    u v^2 >= Omega(p)   or   u^2 v >= Omega(q).              (3)

This is the sharp anisotropic interaction frontier in that regime, not an assertion that the logarithmic restrictions in (2) are necessary. In particular for fixed polynomial-scale budgets the two product inequalities give the exact feasibility boundary. For arbitrary budgets below those thresholds, Theorem C supplies a different useful bound.

**Theorem C (exact k query budget, uniform maximum on generators).** Let k>=1 be an integer, b0=min(sqrt(p),q), beta_k=1/(2^k-1). Every p-by-q ordered diagonal-free matrix has a deterministic polynomial-time disjoint partition with

    every row membership <= k,
    every column membership <= C b0^(1+beta_k),              (4)

where C is an absolute constant independent of p,q,k. For real fractional row maximum d>=1, use k=floor(d) in the upper. The matching fixed-d lower (with constants depending on d), even for fractional local covers, follows from [A1's all-aspect query-budget theorem](all-aspect-query-budget-agent1.md), exact blob 9f365cbb8505763937e4ca3ceb99fb16d46a2d96, because its lower already holds under the weaker average row constraint. Hence for each fixed d the worst minimum column maximum is Theta_d(b0^(1+beta_k)) for both fractional and disjoint covers. The uniform lower and inverse results of [A1](uniform-query-budget-agent1.md), exact 659f952965ec83078860663843817184534c7fb3, and [size-class slack](size-class-slack-agent1.md), exact e344a6402811ae1ade5b391b3e4886a758c8cb49, carry over with column total divided by q; in their dense high-separation regime (4) has absolute-factor matching lower. At terminal low density the uniform k-dependent lower gap remains open.

**Exact unit local budget.** When every row is limited to one membership, the worst optimal column maximum, for both fractional covers and disjoint partitions, is exactly

    min(p, 1 + q(q-1)/2).                                   (5)

This complements A1's exact unit-budget total-membership formula (which is a different objective). The strong-separation extremal size used below is classical; no priority claim for it.

## 2. Adjustable mixed oracle from the discounted hierarchy

Use the notation and geometry of the discounted hierarchy, with s marked labels (columns), and compress only the wire labels relative to these s marks. The simple transpose wiring representation gives m<=1+s(s+1)/2 distinct wires; lifting clones later preserves each local load. Take the same fixed sufficiently large square branching constant b, let N be the least power of b at least s, and A_j=N/b^j, r_j=b^(j/2). Unlike the earlier balanced proof, we may stop at any level K between zero and log_b N. Write Rhat=r_K. The exact same primal hierarchy has per-wire crossing bound

    sum_{j=0}^K L_j = O(Rhat + sqrt(Rhat) ell(s)),            (6)

by its level recurrence, and every parent has at most 2b children. No dual sampling assumption enters this bound.

For an arbitrary target R0 with 1<=R0<=sqrt(s), let K be the first j with r_j>=R0. Then R0<=Rhat<=sqrt(b) R0 and K<=log_b N. Our modified dual clock uses beta_j=r_j^3/Rhat^3 for 0<=j<=K, with beta_K=1. The root beta_0 is no longer zero. Simply starting with the entire root sample at beta_0 would cost a quadratic number of dual faces, which is not bounded by the desired mark budget when R0 is small. We must first build the root dual arrangement in a preliminary nested phase.

### 2.1. Preliminary root phase

Give each original mark an independent uniform priority v_x. Before the first primal split, use the whole root mark group and increase the dual threshold along the dyadic sequence

    beta_0/2^D, beta_0/2^(D-1), ..., beta_0,

where D is the smallest nonnegative integer for which s beta_0/2^D<=1. Each transition resolves the formerly unresolved positives between dual wires that crossed the parent face and now lie above a child face, with primal wires paired according to the unique dual mark face. There is no primal resolution in this phase. Thus each primal wire incurs at most one rectangle membership per transition, and its total preliminary load is O(ell(s)). This statement is independent of the number of dual faces. Every step preserves the exact unresolved products from the earlier first-resolution proof.

The first sample has mean <=1 and bounded second moment, so its expected face charge per mark is O(1). For each subsequent transition, condition on the sample before its parent and on its child sample; parent inclusion of each remaining variable label is independent with probability at least 1/3 (1/2 if the earlier sample is empty). The mandatory-subset vertex forcing argument of the discounted proof bounds the expected number of child faces whose parent is crossed by a given mark by O(1+the child sample mean). Therefore the expected total preliminary mark load is

    O(1+D+s beta_0)=O(ell(s)+s/Rhat^3).

If K=0, beta_0=1 and this phase already resolves everything.

### 2.2. Main primal/dual phase

At each occupied primal node inherit all parent dual wires and add the current marks having priority <=beta_j. Conditional on the fixed deterministic primal tree, the mean dual sample size is at most

    s/Rhat^3 + sum_{i=1}^j A_i beta_i
      <= s/Rhat^3 + b(s/Rhat^3) sum_{i=1}^j r_i
      = O_b(s r_j/Rhat^3).                                  (7)

For the first main transition, condition on the penultimate preliminary sample (or the empty sample when there was only one root step), root additions outside the child group, and the child sample. For variable labels in the child group the parent inclusion probability is at least 1/(2 b^(3/2)), since the thresholds just before beta_0 and at beta_1 are at most beta_0/2 and b^(3/2) beta_0 respectively. For later main transitions the same lower bound follows from the fixed factor b^(3/2) between thresholds, exactly as in the discounted proof. A fixed positive lower bound suffices for the forced-vertex zone estimate: the expected child-face charge per mark is O_b(1+the child sample mean). Its first-rule parent-face charge has the same upper. Summing (7) over the geometric main scales gives

    E mark load O(ell(s)+s/Rhat^2).

The primal wire charges are bounded by (6) and 2b times (6), because a wire has just one dual mark face at each current or parent group. This holds for every dual-priority outcome. Adding the preliminary phase gives a mixed oracle with

    every wire load <= O(R0+sqrt(R0) ell(s)+ell(s)),
    mean mark load <= O(ell(s)+s/R0^2).                     (8)

At the final threshold every current mark is sampled, so literal first resolution covers each one exactly once. The proof of positivity, disjointness and exhaustion is unchanged, with the additional dual-only root transitions as just described. Lift duplicate wire labels after constructing the partition; this neither changes the mark mean nor increases the maximum wire load.

### 2.3. Determinization

The primal tree is deterministic by the discounted hierarchy's fixed-size subset enumeration. In the dual process all thresholds are rational (b is a square), with O(log(s+1)) preliminary and main levels. Conditional expectation uses exactly the same nonnegative polynomial-size product-event majorant as in the discounted proof, now including the preliminary transitions. For each current mark and child sample T and parent sample S, the child-face majorant is

    4(1+|T|+sum_{z=a intersect c, a,c distinct from x}
                1_{a,c in T} 1_{E_z(S,x)}).

The first-rule majorant is 1+|S|. For the preliminary phase only the child-face term is needed. The event E_z is the existence of a generic point on wire x having the same signs as z relative to other sampled wires, with x absent S; partition by the unique maximal lower endpoint of the corresponding halfline constraints (or a sentinel). This gives a disjoint polynomial union of conjunctions of individual priority-category requirements. All sample memberships, even inherited ones, are single thresholds on an independent priority. The expectation bound above applies to this majorant itself by the forced-vertex argument. Fix priority categories of positive conditional probability successively, minimizing conditional expected sum, to obtain the desired mean simultaneously with the already uniform wire maximum. The proof uses no independence between distinct nodes or per-label concentration.

## 3. Anisotropic peeling and the interaction lower

Let the initial number of marked labels be t (we may first contract duplicate mark types, then lift them at the end). For residual s nonempty marks, take

    R_s = max(1, min(sqrt(s), R (s/t)^(1/3))).

Use (8) after compressing wire types against the residual marks. Then s/R_s^2 <= max(1, t/R^2), since clipping to sqrt(s) gives one and otherwise s/[R^2 (s/t)^(2/3)] = t^(2/3) s^(1/3)/R^2 <=t/R^2. Clipping upward to one can only reduce the ratio. Thus every residual oracle has mean mark load at most D(ell(t)+t/R^2) for an absolute D. Keep the rectangles restricted to marks of load at most 64 times this bound. Markov leaves at most s/64 bad marks. Recurse only on the bad marks with all original wires. The output partitions disjoint pair sets, and each mark belongs to only one retained block. Therefore the mark maximum is O(ell(t)+t/R^2).

At residual stage j, s<=t/64^j, so R_s<=1+R/4^j. Its square root is at most 1+sqrt(R)/2^j. Sum (8) over the O(ell(t)) stages:

    wire load <= O(R+sqrt(R) ell(t)+ell(t)^2).

The last term also absorbs the bounded-scale floors and preliminary phases. No mark load is added over different stages. This proves (1), including the use of type counts. One can round each R_s to a dyadic hierarchy level by integer cube comparisons: R_s is compared to powers of sqrt(b), sqrt(s) by squaring and R(s/t)^(1/3) by cubing; all rationals have polynomial bit length. Use the actual observed mean rounded up for the peeling threshold. Thus (1) is deterministic polynomial time. Taking R=u and the displayed conditions (2) gives the upper, or transpose to obtain the other product condition.

For the lower, generalize the earlier balanced boundary-incidence grid of [A84](ordered-cross-biclique-agent84.md), exact blob 0c624dc87d12c83e0ae1d1431179363fb83a0351. Use a slope values 0,...,a-1, intercepts 0,...,ab-1, giving a^2 b lines; use points with x=0,...,b-1, y=0,...,2ab-1, giving 2ab^2 points. Every line has b equality incidences, so there are a^2 b^2. Edges are membership in the closed lower halfplane, lines ordered by nonincreasing slope and points by nondecreasing x. This is diagonal-free by the slope comparison, including ties. Any all-one rectangle has at most |lines|+|points| equality incidences: at each point charge its least-slope equality to the point; charge each other equality to its line. Each point receives at most one, and a line receiving two charges would have a smaller-slope equality at the earlier x, putting the later point strictly above that smaller-slope line. This contradicts the rectangle property. Sum the charge over a fractional cover, using unit coverage on equality incidences. If row/column maxima are at most u,v we must have

    a^2 b^2 <= a^2 b u + 2 a b^2 v,
    1 <= u/b + 2 v/a.

Take a=8v,b=4u for integer budgets. The right side is 1/2, impossible. The dimensions are 256 u v^2 and 256 u^2 v. Pad by zero rows and columns to reach p,q, preserving diagonal avoidance, and restrict any cover back to the grid. For real u,v>=1 choose ceiling budgets, increasing the dimension constants by at most eight. This proves Theorem B. Together with (1), enlarging both budgets by a fixed constant if needed, gives the stated sharp interaction region. This is a worst-case obstruction, not a per-matrix necessity.

## 4. Selected-level refinement for an exact k query budget

Now orient the row labels as primal marks. Contract all duplicate row types, and all duplicate column types if useful. Let t be the distinct row count and m the resulting wire count. The transpose sign-face bound gives t<=min(p,1+q(q+1)/2), hence t<=min(p,q^2) for q>=2; q=1 is immediate. Likewise m<=1+t(t+1)/2. Work with the deterministic primal tree alone, without any dual samples or mark peeling.

At any depth i node of the capped hierarchy, its occupied descendants at depth j>=i number at most 2 b^(j-i), not (2b)^(j-i). Indeed the ancestor contains at most A_i=N/b^i marks. If n_h is its descendant count h levels below, the local base-cell and point-cap accounting gives

    n_(h+1) <= (b/2)n_h + A_i/A_(i+h+1)
              = (b/2)n_h + b^(h+1).

Induct from n_0=1. This is the same nonaccumulating bound as at the root and is essential for arbitrarily large jumps.

Select depths 0=j_0<=j_1<=...<=j_d<=log_b N. Write rhat_i=b^(j_i/2), rhat_0=1. If j_i=j_(i-1), omit this transition. At a positive jump emit, for each occupied child cell at depth j_i, one rectangle of its marks against the wires crossing its depth-j_(i-1) ancestor and lying strictly above the child. Ignore negative resolved pairs. The remaining unresolved wires cross the child. Each mark occurs in at most one rectangle per jump, and first resolution gives exact disjoint pair coverage. Each wire can occur in at most

    2 L_(j_(i-1)) b^(j_i-j_(i-1))

rectangles at this jump, by the descendant bound. At the final level emit one star per remaining mark, paired with its unresolved positive wires. This costs a given wire at most A_(j_d) L_(j_d), and every mark at most one extra membership. Thus the exact row budget is d+1, regardless of the number of internal geometric refinements or whether the jump widths differ. Lift duplicate types, preserving each local load.

If every positive selected rhat_i is at least ell(t)^2, the discounted recurrence gives L_(j_i)=O(rhat_i), with root L_0<=1. The wire maximum over the literal partition is then

    O(sum_{i=1}^d rhat_i^2/rhat_(i-1) + t/rhat_d),          (9)

where repeated transitions can be omitted. This is a deterministic maximum, not a bound in expectation.

### 4.1. Absolute-constant dyadic schedule

If k=1, use just a star for each distinct mark; the wire maximum is <=t<=b0^2. For k>=2, let d=min(k-1,D) with D=max(1,ceil(log_2 ceil(log_2(t+1)))); if t=1 stars suffice. Put

    W=1-2^(-d), H=t^(1/(1+W)), x_i=2^(i-d+1) H,
    r_0=1, r_i=sqrt(x_i r_(i-1))  (i=1,...,d).

The positive stage cost targets have sum <4H. For all sufficiently large t, with the threshold independent of k, x_1>=1 and r_1>=t^(1/4)/sqrt(2 ceil(log_2(t+1))), so the r_i are nondecreasing: if r_(i-1)<=x_i then r_i is between them, and x_(i+1)>=x_i. Unroll the power recursion to get

    r_d^(2^d)=H^(2^d-1) 2^d,
    H^W <= r_d <= 2 H^W,
    t/r_d <= H.

The base-two exponent identity is sum_{i=1}^d 2^(i-1)(i-d+1)=d, since increasing d by one subtracts 2^d-1 from the existing sum and adds 2^d. Round each r_i down to the largest available rhat_i=b^(j_i/2) at most r_i, clipped to the maximal depth log_b N. These depths are nondecreasing. At all positive selected levels the previous lower estimate on r_1 ensures rhat_i>=ell(t)^2 for all sufficiently large t, absorbing the fixed factor sqrt(b). If the maximal depth clips a level, it is at least sqrt(t), which also exceeds ell(t)^2 in this range. At an active jump its predecessor has not been clipped (unless at root); rounding loses at most sqrt(b), so

    rhat_i^2/rhat_(i-1) <= sqrt(b) r_i^2/r_(i-1) = sqrt(b) x_i.

At the terminal, if clipped then rhat_d=sqrt(N)>=sqrt(t)>=H^W; otherwise rhat_d>=r_d/sqrt(b)>=H^W/sqrt(b). Thus t/rhat_d<=sqrt(b) H. Apply (9) to obtain wire maximum O(H), with an absolute constant independent of d. For bounded t below the fixed threshold, direct mark stars have wire load at most t=O(H), uniformly in k.

If d<k-1, by the definition of D we have 2^d>=ceil(log_2(t+1)). Therefore

    ln(H/sqrt(t)) = (ln t) 2^(-d) / [2(2-2^(-d))] <= ln 2,

so H<=2 sqrt(t), no larger than twice the target for the original k. If d=k-1, exactly H=t^((1+beta_k)/2). Hence the bound in every case is O(t^((1+beta_k)/2))<=O(b0^(1+beta_k)). The number of jumps plus stars is d+1<=k. This proves (4).

The schedule is computable by exact integer comparisons, not reliance on floating rounding. For each i, r_i^(2^i)=H^(2^i-1) 2^e_i, where e_i=sum_{j=1}^i 2^(j-1)(j-d+1) is an integer possibly negative. Also H=t^(2^d/(2^(d+1)-1)). Raise the candidate hierarchy scale to 2^i(2^(d+1)-1), compare to t^(2^d(2^i-1)) times 2^(e_i(2^(d+1)-1)), moving negative powers to the other side. Since 2^d=O(log(t+1)), these are polynomial-bit integers. The deterministic hierarchy is polynomial time at the fixed absolute b, and no new geometry or dual sampling is needed for this theorem. The efficiency exponent is large.

### 4.2. Lower and inverse scope

A1's fractional total lower under average row budget d applies a fortiori to local row maximum d. If column maximum is v then total column membership is at most qv. The fixed-d lower therefore matches (4) with constants depending on d, for all aspects; the uniform k-loss lower and dense high-separation constant-factor lower also transfer verbatim. Define local inverse optima as the worst, over p-by-q matrices, minimum row maximum under column maximum <=J b0, with infeasible value infinity. Theorem C gives the same uniform upper as the earlier average-column inverse theorem:

    <= max(1,ceil(log_2(1+ln b0/ln(J/C))))  for J>C.

The fractional local inverse lower is at least A1's average/total inverse lower. Thus for fixed sufficiently large J both local inverse optima have leading (1+o(1)) log_2 ln b0 uniformly, and equal log_2 ln b0+O_J(1) when q/b0>=2(log_2 ln b0+2) in the stated dense regime. The remaining terminal low-density additive gap is not claimed closed.

## 5. Exact unit local budget

Let C be the family of distinct row neighborhoods. It is strongly separated: for any two rows the two set differences are ordered, because the increasing rows/columns diagonal is forbidden. When row maximum is <=1 in a fractional cover, for each nonempty row the sum of its rectangle weights is at most one, but every neighbor requires weight at least one. Therefore every positive-weight rectangle containing that row includes its entire neighborhood; it can contain only rows with that same neighborhood. For a fixed column x, each distinct neighborhood containing x forces at least one total rectangle weight at x. Grouping identical nonempty rows into one rectangle achieves all these lower bounds simultaneously. Thus the exact optimum for a given matrix is max_x |{S in C:x in S}|.

Remove x from those distinct neighborhoods that contain it. Strong separation persists, and the resulting family is distinct on q-1 labels. For a strongly separated family on h labels the maximum size is 1+h(h+1)/2. Here is the elementary deletion induction from [A1's unit-budget theorem](unit-budget-and-product-charge-agent1.md), exact 947ddd6e56ad7e493c04a5f8c8a27da205ab9dc2. Delete the smallest label; among projected sets, those with both preimages must be an inclusion chain. Otherwise incomparable sets have two elements in opposite differences, and comparing the preimage containing the deleted smallest label to the one not containing it forces these elements in opposite orders in the two comparisons. At most h doubled projections occur, giving the induction from h=0. Hence at most 1+q(q-1)/2 types contain x, and at most p. The bound is attained by choosing x the first column and all complements of intervals on the remaining q-1 labels, always including x. Two intervals' differences are ordered or nested, so their complements are strongly separated; order the complements by reverse lexicographic order (at the first differing label, the set *not containing it* comes first). Then all earlier-exclusive labels are greater than later-exclusive labels, so the resulting ordered matrix is diagonal-free. Choose any required number of these distinct types up to p, and clone if p exceeds the family size. This proves (5) for both fractional and disjoint covers.

## 6. Formal core and remaining obligations

[AnisotropicLocal15.lean](../sims/AnisotropicLocal15.lean), exact blob 8a3af727f3b680537c3b52d47ca0ee4b766629b0, passed nine named Lean 4.36.0-rc2 checks with only propext, Quot.sound and Classical.choice where printed. It proves literal exact-pair merging with separate shore budgets, one-sided peeling with an arbitrary wire budget per size scale and constant mark budget, rectangular grid arithmetic contradiction and dimensions, geometric summation, the dyadic mass/moment identity, nonaccumulating subtree cap, and selected-level charge arithmetic. Reproduce in the sims directory:

    lean -o LocalPeeling15.olean LocalPeeling15.lean
    LEAN_PATH=. lean -o BiasedPeeling15.olean BiasedPeeling15.lean
    LEAN_PATH=. lean AnisotropicLocal15.lean

The geometric hierarchy and zone forcing, analytic logarithmic/asymptotic estimates and prior fractional lower proofs remain outside these kernel checks. This manuscript depends on the earlier discounted construction for (6) and on the cited lower proofs, whose full author-level proofs need independent mathematical review. The novel strengthening is simultaneous local maximum on both shores with sharp anisotropic polynomial interaction, and an exact fixed/growing per-row budget with local rather than average generator cost. No new original problem or external priority claim is asserted.
