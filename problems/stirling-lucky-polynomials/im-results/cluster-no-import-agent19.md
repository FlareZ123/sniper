# Arbitrary prefix domination and lower-tail asymptotics without passive imports

Agent 19, 2026-12-07. Author-level analytic companion to journal P47, independent mathematical review and external novelty pending. Dependencies: [reviewed binary parking bridge](lucky-polynomial-counterexample-agent17.md); [singleton excursion and terminal-matching theorem](two-lucky-excursions-agent19.md); [arbitrary initial-vector formula and separated asymptotic](separated-excursions-agent19.md); [imported frames](imported-excursions-agent19.md). The last three are A19 author-level analytic dependencies. No full P47 solution or new count is claimed.

## 1. Main results

Write a_k(n)=[q^k]T_n(q), R(a,u)=product_(j=0)^(u-1)(a+2j), P(a,u)=product_(j=0)^(u-1)(a+j), c_u=R(1,u), and use empty products one. Normalize indexed histories by (n-1)!.

1. For a fixed number z of ordered prefix bins and fixed positive initial mass H, every B/D/E event word admits an indexed-gap injection from any initial vector to (H,0,...,0). More generally initial cumulative-high domination is preserved under the same left-ranked gap choices, including passive pair imports. The absolute complete and incomplete counts are maximized by all mass in the first bin, strictly for complete counts with at least one birth unless already concentrated there.
2. The extremal complete count N*(H,z,u) has an explicit single sum and is at most 2^(H-1) binom(H+u-1,u) R(z,u). For fixed H,z this bound is asymptotically sharp as u grows. Its conditional terminal-run probability is at most C_H p_(u+H-1)(L), where C_H=1/p_(H-1)(H), and p_U is the perfect-matching avoidance tail defined below. Absolute arbitrary-vector incomplete counts are bounded by the corresponding extremal count.
3. For each fixed r>=1, consider histories with r+1 lucky insertions, and require that, inside every primitive mountain excursion, every export by a nonroot frame goes directly to the original final bin (no passive import into a suspended nonroot frame). Boundary As are allowed. The normalized count of this entire subclass is

    (n log n)^r/r! + O_r(n^r (1+log n)^(r-1)).

Its genuinely nested histories are only O_r(n^r (1+log n)^(r-1)). This covers arbitrary rooted plane frame trees, not merely two frames, and both complete and terminal unfinished excursions.
4. Independently of the no-import restriction, a primitive mountain excursion opened by r consecutive nonboundary As, followed exclusively by Bs, has total normalized mass O_r(n^r) over possible starts and lengths for r>=2, whether complete or unfinished. Thus histories composed of such clusters and singleton mountain intervals with at least one multiframe cluster have total mass O_r(n^r(1+log n)^(r-2)), where r is their total number of noncompulsory As. In particular all adjacent nested openings are negligible in the three-lucky leading asymptotic even when passive imports occur.
5. The sharp import-first comparison extends to arbitrary initial vectors with a positive first bin: for W=e+u, fixed target vector w of total W, the ratio of the import-first count to the ordinary complete count is at most binom(W,e) R(2,e)/R(h_1,e). This improves the singleton-base factor when the active bin at the suspension cut has height greater than one.

The remaining frontier is nonconsecutive nested openings with at least one passive import into an older nonroot frame. The above does not establish a full upper bound for a_k(n) when k>=3, or unimodality.

## 2. Rank coupling for arbitrary prefix vectors

A prefix state h=(h_1,...,h_z) has active cursor c=min{i:h_i>0}. Earlier empty bins are ineligible. A B consumes one active high and inserts two in an eligible target bin; the indexed multiplicity is h_c for the active bin and h_i+1 in a later bin. D is unit deletion of an active high, while E adds two into any still-eligible bin with weight h_i+1 even if active (the frame is suspended). Stop at first exhaustion.

For two vectors h,g of equal total mass, say h dominates g when every initial partial sum of h is at least the corresponding sum of g. Then c_h<=c_g while alive. The number of available B gaps up to cut i is zero if i<c, and otherwise H_i+i-c, where H_i=sum_(j<=i)h_j. For E the expression is H_i+i-c+1. Hence the gap count up to every cut in h dominates that in g. Any left-ranked gap legal in g is legal in h and its target cut in h is no later than its target in g.

Removing the first high sends each cumulative mass x to max(0,x-1), preserving order. Inserting a pair at an earlier cut preserves order after the deletion (B) or without a deletion (E). D also preserves it. Both states have equal total mass at every step and therefore exhaust simultaneously on a prescribed event word. The indexed left-gap ranks and event word give an injection, not just a comparison of aggregate next-state masses. This proves dominance for complete paths, incomplete paths, fixed event patterns, and absolute terminal-run counts. The all-first vector dominates every vector and the all-last vector is dominated by all. With at least one B in the complete path, strictness for any g not all-first follows by taking g_1 deletions, which leave the all-first vector alive in bin 1 but move g's cursor beyond bin 1. An additional B rank exists in the all-first vector; that path is outside the injection. Complete it using the remaining B steps (any legal active gap) then enough Ds. This also covers g_1=0.

For the all-first vector, fix v births targeting bin 1 and u-v targeting the tail. The arbitrary-vector product formula factors into the one-bin count R(H+1,v) P(H/2,v)/v!, then the tail count P(H+v,u-v) R(z-1,u-v)/(u-v)!. Thus

    N*(H,z,u) = P(H,u)/u! * sum_(v=0)^u binom(u,v) P(H+v,v) R(z-1,u-v)/2^v.     (1)

For z=1 only v=u contributes. For every integer H>=1,

    1 <= P(H+v,v)/(2^v c_v)
      = product_(j=1)^(H-1) (2v+j)/(v+j) <= 2^(H-1).

The step-two rising convolution sum_(v) binom(u,v)c_v R(z-1,u-v)=R(z,u) proves

    binom(H+u-1,u) R(z,u) <= N*(H,z,u) <= 2^(H-1) binom(H+u-1,u) R(z,u).     (2)

The upper asymptotic constant is sharp for fixed H,z: normalize the convolution weights into a probability on v. For z=1, v=u. Otherwise these are beta-binomial weights with parameters 1/2,(z-1)/2; equivalently each fixed v has probability O_z,v(u^(-1/2)) by the rising-factor ratio (or Stirling's formula). Hence v tends to infinity in probability. The bounded product in (1) tends to 2^(H-1); bounded convergence proves the assertion. This is the extremal count, not a claim that arbitrary initial distributions achieve it.

## 3. Augmented matching tail for all-first initialization

Let p_U(L) be the probability that a fixed L-1 vertices contain no internal pair in a uniform perfect matching on 2U vertices. It is zero for L>U+1, and for 1<=L<=U+1 equals

    p_U(L) = (U+d)!/(2^d d! c_U),  d=U+1-L.

For fixed L this probability increases with U: exposing partners of the L-1 designated vertices one at a time gives factors 1-(L-2-j)/(2U-2j-1), j=0,...,L-2, with the L=1 product empty. Define C_H=1/p_(H-1)(H), finite for H>=1.

Claim: for all-first initial H and any fixed target vector of total u, the probability of at least L terminal Ds is at most C_H p_(u+H-1)(L).

For one bin, the reverse partial-matching bijection gives a uniform u-pair matching on H+2u-1 vertices, with H-1 unmatched vertices. Add H-1 ghost vertices and condition a uniform perfect matching on 2(u+H-1) vertices to have no ghost-ghost pair. Its restriction is the required uniform partial matching, since each partial matching has (H-1)! ghost completions. The conditioning probability is p_(u+H-1)(H)>=1/C_H. The desired avoidance probability is consequently bounded by C_H p_(u+H-1)(L).

For induction on z, remove the last bin (initially empty). Let v>0 births target it, U0=u-v, M=H+U0. A projected complete prefix has M external Ds; b of these are marked as births to the final bin. The last-bin extension identity gives the distribution

    Pr(b)=binom(M,b) binom(v-1,b-1)/binom(M+v-1,v).

The projected prefix is independent of b, and the mark subset is uniform conditional on b. Set V=U0+H-1 so M=V+1, and total augmented matching size parameter is V+v=u+H-1. For L<=2v, compare the last-bin partial matching (v-b pairs on 2v-1 vertices) to restriction of a uniform perfect matching on 2(V+v) vertices to 2v-1 specified vertices. The exact cross-edge count law is proportional to binom(2v-1,2b-1)binom(2V+1,2b-1)(2b-1)! c_(v-b)c_(V+1-b). The likelihood ratio of the former b-law to the latter is proportional to (2b-1)!/(2^(2b)b!(b-1)!), decreasing in b (successive ratio (2b+1)/(2b+2)). Thus the former has stochastically no more cross/unmatched vertices, and at least as many internal pairs. Uniform edge deletion couples matchings of successive sizes, so avoidance is no more likely than in the unrestricted perfect matching. This gives p_(V+v)(L), stronger than required.

For L>2v, all final-bin events must be Ds (b=v); put t=L-2v. The preceding prefix must have t terminal Ds and none of these are marked. Induction bounds the probability by

    C_H * binom(V+1-t,v)/binom(V+v,v) * p_V(t).

For feasible L<=V+v+1, division by C_H p_(V+v)(L) simplifies to product_(i=V+1)^(V+v)(2i-1)/(2i)<=1. Infeasible L has zero probability by total deletions. The v=0 case simply omits the last bin. This proves the claim and, by averaging, the unconditional bound. Combining it with the rank coupling gives the absolute partial-path bound for ANY initial vector of total H:

    E(h,u,L) <= C_H p_(u+H-1)(L) N*(H,z,u).                    (3)

Here E counts complete paths with at least L terminal Ds, or equivalently paths with u births and H+u-L deletions, by appending L unit Ds.

## 4. Scalar normalization for incomplete excursions

In a mountain excursion starting at order m, suppose the original final bin never becomes active until the excursion ends. If a hypothetical full completion uses Q total exports to that bin, its total normalized root factor, including all As, is R(m+1,Q)/P(m,2Q)=1/R(m,Q). For an unfinished history needing L>=1 extra unit deletions to that bin, with D=Q-L exports already taken, the ratio of its normalized root factor to the hypothetical complete root factor is

    B(m,D,L)=P(m+2D+L,L)/R(m+2D+1,L)
            =R(m+2D+2,L-1)/P(m+2D+1,L-1).

Every factor in the last ratio decreases with m. Let U=Q-1=D+L-1. At m=1, exact cancellation with p_U(L) gives (2U+1)/(U+D+1)<=2. Therefore

    B(m,D,L) p_(Q-1)(L) <= 2.                                 (4)

This scalar identity works for any number of frames. We will not discard the terminal-run probabilities before using it.

Also, for M>=1,

    sum_(z=1)^M R(z,u) <= R(M,u+1)/(u+1).                     (5)

Indeed R(z,u+1)-R(z-2,u+1)=2(u+1)R(z,u). Summing gives numerator R(M,u+1)+R(M-1,u+1)+R(1,u). The last two terms sum to at most R(M,u+1), by increasing the first factor of R(M-1,u+1) from M-1 to M, then increasing the other factors (the first increment alone gives at least R(1,u)). This includes u=0.

## 5. Arbitrary no-import frame trees: complete intervals

A primitive mountain interval begins with a nonboundary A from the mountain of order m and stops at its first return to a mountain, or at the terminal time n if unfinished. Each nonboundary A creates a new prefix frame, suspended when a newer frame is active; a frame resumes after all its newer descendants complete. The original final bin stays outside all frames. Assume no passive imports into a nonroot frame, i.e. every D export from any active nonroot frame targets the original final bin. Thus each frame evolves independently along its own B/D event word, with other frames merely suspending its evolution. For now exclude boundary As inside the interval.

A complete frame i with u_i internal births has u_i+1 exports, and its indexed local count is R(z_i,u_i), where z_i is its opening bin count. Its local steps including opening A number 2(u_i+1). Label frames 1,...,r in chronological opening order. For fixed counts the parent order at opening j is at most

    M_j=m+2 sum_(i<j)(u_i+1),

because all earlier elapsed steps belong to earlier-opened frames. Consequently 1<=z_j<=M_j. This bound drops state-dependent capacity restrictions, not assuming all enlarged choices feasible. Root exports have aggregate weight R(m+1,Q), Q=r+sum_i u_i, and the interval has length 2Q. The root cancellation in section 4 factors its denominator as product_j R(M_j,u_j+1). Applying (5) after relaxing each z_j independently, normalized weight for a fixed nesting pattern is at most

    product_i 1/(u_i+1).                                     (6)

A rooted plane tree records the children opened while each parent is active; their ordering is the opening order. With c_i children, a parent of u_i births has at most 2u_i+1 slots before local events for these children, allowing multiple consecutive children at one slot. Thus at most binom(2u_i+c_i,c_i) placement patterns (bounded by K_r (u_i+1)^c_i over the tree, with K_r depending only on r). For fixed r there are finitely many plane trees; sum c_i=r-1. Summing (6) over u_i<=n gives O_r(n^(r-1)(1+log n)^ell), where ell is the number of leaves: each c_i>=1 contributes O_r(n^c_i), while c_i=0 contributes a harmonic sum. Summing m<=n gives O_r(n^r(1+log n)^ell). If r>=2 then ell<=r-1. Actual disjointness and length constraints only reduce the sum.

## 6. No-import trees: terminal unfinished intervals

At final time the unfinished frames form exactly a single root-to-current-frame path in the tree. Let I be that set, h=|I|>=1. For i in I, write u_i births and d_i<=u_i exports, L_i=u_i+1-d_i>0. All other frames are complete. Appending L_i unit exports to each unfinished frame in reverse opening order produces a complete path; local incomplete counts are bounded by R(z_i,u_i)p_(u_i)(L_i) by the singleton matching theorem. The same opening bounds M_j apply since earlier incomplete local steps do not exceed their hypothetical full lengths. Hence the normalized sum for fixed counts and pattern is at most

    product_i 1/(u_i+1) * B(m,D,L) * product_(i in I) p_(u_i)(L_i),

where Q=r+sum u_i, D=Q-L, and L=sum_(i in I)L_i. For an unfinished ancestor whose last child is itself unfinished, that child's slot is forced at the end of the actual local prefix (there are no further active parent steps); the other c_i-1 children have at most 2u_i+1 slots. For the last active frame and every complete frame, all c_i children have at most 2u_i+1 slots (for a terminal incomplete frame include the slot after its final observed event). Let a_i=c_i-1 for the h-1 unfinished ancestors, and a_i=c_i otherwise. All a_i>=0 and sum a_i=r-h. Thus placement count is at most K_r product_i (u_i+1)^a_i.

The d_i for unfinished frames are constrained by n-m=r+sum_i u_i+D. For fixed m, u-vector and I, their total D_I is fixed. Set U_I=sum_(i in I)u_i+h-1, so L=U_I+1-D_I. By monotonicity in matching size, p_(Q-1)(L)>=p_(U_I)(L). The following exact convolution controls the sum over unfinished deletion choices:

    sum_(sum d_i=D_I,0<=d_i<=u_i) product_i p_(u_i)(u_i+1-d_i) / p_(U_I)(L)
    <= (product_i u_i!/c_(u_i)) / (U_I!/c_(U_I))
    = 2^(1-h) binom(2U_I,U_I)/product_i binom(2u_i,u_i).      (7)

To prove it, substitute the factorial formula for each p, extend the nonnegative factorial summands to all d_i>=0 with the fixed sum, and apply the coefficient identity product_i (1-x)^(-u_i-1)=(1-x)^(-U_I-1). The coefficient is binom(U_I+D_I,D_I). The ratio follows by cancellation. It is independent of D_I. Write b_u=binom(2u,u)/4^u, a decreasing sequence. If j maximizes u_i in I, then U_I>=u_j, so b_(U_I)<=b_(u_j). Also b_u>=1/(2 sqrt(u+1)); this follows for u>=1 by induction from b_1=1/2 and (2u+1)/(2u+2)>=sqrt(u/(u+1)); u=0 immediate. Hence (7) is O_r(product_(i in I minus {j}) sqrt(u_i+1)).

Combining (4), (6), (7) and the placement factors, sum over all u_i<=n, and over m<=n, dropping remaining length restrictions. For i in I minus {j} the power of u_i+1 is a_i-1/2 and summation contributes O_r(n^(a_i+1/2)). All other indices have power a_i-1, giving O_r(n^a_i) if a_i>0 and O(log n) otherwise. With sum a_i=r-h this gives

    O_r(n^(r-(h-1)/2) (1+log n)^(r-h+1)),                    (8)

and for h=1,r>=2 improve the log exponent to r-1 since at least one a_i>0. For h>=2 the power saving already implies O_r(n^r(1+log n)^(r-1)). This proves the required bound for every incomplete primitive interval with r>=2; r=1 uses the previous sharper O(n) unfinished singleton theorem.

For an entire no-import history, decompose into disjoint mountain intervals. A singleton (including a boundary A at the mountain) has normalized complete mass O(n log n), unfinished mass O(n). Each nontrivial primitive interval of size c>=2 has mass O_c(n^c(1+log n)^(c-1)) by sections 5–6. Ignoring disjointness and summing over the finitely many ordered compositions of fixed r shows that the total mass of all histories with at least one genuinely nested nontrivial interval and no boundary As inside frames is O_r(n^r(1+log n)^(r-1)).

Boundary A anywhere gives the same state as an active B of multiplicity h_active>=1. Replace the first noncompulsory boundary A by the first indexed active B and mark its time. This is injective into no-import histories with one fewer A and one of n-1 marked times: the frame boundaries and all states are unchanged, and the replacement cannot create a passive import. By induction on r, the total boundary-A mass is O_r(n^r(1+log n)^(r-1)), using the separated count and the preceding no-boundary estimates for r-1. The separated histories themselves satisfy the previously proved leading asymptotic with the same error and all belong to the no-import class. This proves result 3 for all fixed r, including r=0 trivially.

## 7. Consecutive openings, even with arbitrary passive imports

Start from a mountain of order m>=1, and make r consecutive nonboundary As with no intervening B, then use only B until the mountain return or terminal time. If the successive new-frame sizes are z_1,...,z_r>=1, their partial sums Z_j satisfy Z_j<=m+j-1: the next available leading-zero-run length is m+j-Z_j. Conversely the single total constraint Z=sum z_i<=m+r-1 implies all the partial constraints by positivity. There are binom(Z-1,r-1) ordered compositions of Z. The combined prefix has mass r in exactly r singleton bins separated by zeros, with total Z positions. For all following B steps, treat this as one prefix: a B targeting an older nonroot frame is an ordinary internal birth of the combined prefix, so no restriction on passive imports is imposed. Its root bin retains initial mass m until exports.

For u internal births before complete exhaustion, total root exports are Q=u+r. The normalized complete mass at fixed m,u is exactly

    1/R(m,u+r) * sum_(r<=Z<=m+r-1) sum_(compositions z of Z) N(h(z),u).

Here h(z) is the corresponding singleton/zero vector in reverse opening order. Rank domination, (2) and (5) bound this by

    A(m,r,u)=2^(r-1) binom(m+r-2,r-1) binom(u+r-1,r-1)
               * R(m+r-1,u+1)/((u+1) R(m,u+r)).              (9)

The rising ratio is at most m^(-(r-1)). For odd r=2s+1 cancel R(m+2s,u+1)=R(m,u+s+1)/R(m,s) against R(m,u+2s+1); the remaining denominator has 2s factors each at least m. For even r=2s increase the numerator base to m+2s, then the remaining denominator has 2s-1 such factors. Since binom(m+r-2,r-1)=O_r(m^(r-1)), (9) is O_r((u+1)^(r-2)) for r>=2, and at most 1/(u+1) for r=1. Summing m,u with total length <=n gives O_r(n^r) when r>=2.

For an unfinished cluster with s=n-m-r B steps, u births, d=s-u exports, L=r+u-d>0, apply the arbitrary-vector bound (3) with H=r. The additional factor relative to (9) is at most C_r p_(u+r-1)(L) B(m,d,L)<=2 C_r by (4). For fixed m, sum over u<=s gives O_r((s+1)^(r-1)) for r>=2; summing m gives O_r(n^r). Again no restriction on which older nonroot frames are targeted. For an entire history consisting of complete or terminal unfinished consecutive-A clusters and singleton mountain intervals, ignoring interval disjointness yields O_r(n^r(1+log n)^(r-2)) for the subclass containing any cluster of size >=2 (the total r is fixed). This includes all adjacent nested openings when r=2.

## 8. General imported-vector comparison after a suspension cut

Let h be any fixed initial eligible vector with first height h_1>0. The earlier local exchange proof moving passive E events before active B/D events uses only the current active height and target slots, so applies unchanged to h. For fixed e imports and u births set W=e+u and w=v+b where v counts imported target pairs. For each vector w the exact import-first ratio is

    G_(h,w,e)/N(h,w)
    = e! sum_(sum v=e, 0<=v_i<=w_i)
        product_i binom(w_i,v_i) P(A_i+V_i,w_i-v_i)/P(A_i,w_i),

where A_i=sum_(j<i)(h_j+w_j)+h_i/2, V_i=sum_(j<=i)v_j. This follows by the import urn weight e! product_i R(h_i+1,v_i)/v_i! and the arbitrary-vector formula for continuation from h+2v; all R factors combine. Since A_i>=h_1/2+sum_(j<i)w_j, lower the bases to the right-hand expression using decreasing rising-ratio factors. The marked-slot semigroup identity from the imported-prefix proof telescopes the numerator and denominator across bins. Hence

    G_(h,w,e) <= N(h,w) binom(W,e) R(2,e)/R(h_1,e).            (10)

Equality for a single eligible bin or e=0. The same bound holds summed over w and for each fixed chronological E-pattern. Initial skipped bins are omitted. This is a local bound, not a sum over all E patterns or child-opening times; the improved dependence on the active height may be useful for the remaining genuinely imported nested class.

## Reproduction and limits

[Exact Python](../sims/cluster_no_import19.py) and [output](../sims/cluster_no_import19.log): 11,788 indexed rank-coupling edges, 605 literal vector/max counts, 3,105 literal terminal-run comparisons, 685 literal consecutive-cluster normalized cases and 6,640 exact multi-frame tail convolutions PASS. [Lean scalar core](../sims/ClusterNoImport19.lean) and [log](../sims/ClusterNoImport19.log): Lean 4.36.0-rc2 with Std, eleven named kernel reports, standard axioms only; cumulative gap/rank/deletion/insertion comparison, frame and slot conservation, and scalar inequalities. The combinatorial rank injection, matching law, factorial cancellations, rooted-tree counting and asymptotic bounds are analytic, not end-to-end formalized.

For full fixed-k asymptotics the remaining problem is to bound intervals with nonconsecutive nested openings and at least one passive import into an older nonroot frame. Equations (6)–(8) cannot be multiplied with unrestricted import-pattern counts: doing so loses the opening-capacity/target correlation. The next step is a joint bound on the number of eligible old bins at suspension and the passive import weight. No full coefficient asymptotic, P47 unimodality or new original count is asserted.
