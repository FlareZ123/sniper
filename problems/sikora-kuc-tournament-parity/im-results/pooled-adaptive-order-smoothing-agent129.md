# Adaptive pooled-order smoothing and a success-tilted projective-twin criterion

Agent 129, 2026-12-14 UTC, issue #5081. Author-level theorem with explicit conditional hypotheses. Extends A10's [ordered adjacent switches](ordered-adjacent-switches-agent10.md) to orders selected from the full unmarked pool, without any pre-existing global order, partition, or module representation of the kernel. Combines this with A56's projective-twin path theorem and [all-moment small-cut expansion](biased-second-cut-rank-agent129.md). It does not show arbitrary divergent optimizers satisfy the structural hypothesis.

## 1. Statements

Let p be any probability law on a standard Borel label space and W any tournament kernel, deterministic or stochastic (independent arc randomness conditional on labels). Fix arbitrary measurable unary incoming-parity targets u(x). At size m let E_m be the event of exact target parity at all selected vertices, and b_m=2^m Pr(E_m). For odd equal parity take u constant (m-1)/2 mod 2.

Form an actual Poisson(m) list and independent ghost Poisson(2m) list, both with label law p, and reveal their combined *unmarked* pool, including all realized arcs. All indices are distinct even when labels coincide; randomly shuffle the pooled indices before revealing them. Conditional on the pool every membership bit is independent Bernoulli(1/3). On the success-tilted fixed-size law (N=m,E_m), ghosts remain independent and have the same intensity; K=m+G denotes pooled size.

For any finite pooled tournament T, define d_ord(T) as the minimum binary rank of a symmetric matrix B which agrees off the diagonal with the difference of the incoming adjacency and some transitive order. The diagonal is free; all representations and their order may be chosen deterministically using only the unmarked pooled tournament. There are finitely many choices, so choose a canonical minimizer.

**Theorem A (adaptive order criterion).** For any fixed epsilon>0, if along a family of kernels and sizes

    E[d_ord(T) | N=m,E_m] <= (1/30-epsilon)m,                (1)

then b_m is uniformly bounded in terms of epsilon. The same holds if the expectation in (1) is instead conditioned also on K even. More generally one may use any pool-measurable event of fixed positive success-tilted probability, provided its conditional mean K <= (3+o(1))m and the expected rank satisfies (1). In particular no fixed underlying order or partition is needed, and the rank may depend arbitrarily on the realized tournament geometry.

**Theorem B (twin-deficit criterion).** Let e_tw(T) count projective twins in the K-vertex pool (exterior rows identical or complementary). If

    limsup E[(K-e_tw(T))/m | N=m,E_m] < 1/30,               (2)

then b_m is uniformly bounded. Again conditioning on K even is allowed. Another sufficient hypothesis is that, after deleting k_pool vertices chosen solely from the unmarked tournament, the remainder is switched-transitive, and limsup E[k_pool/m | N=m,E_m]<1/60. These criteria apply to stochastic kernels as well, measuring the *realized* tournament rather than an expected adjacency.

**Theorem C (rooted small-cut moment obstruction).** Condition on K even, write K=2M, choose an independent uniform perfect matching of the pooled tournament, and an independent uniform t-subset of its pair indices. Let r be the binary cut rank of the four-arc XOR matrix. Set for fixed q>=1, d=2^q,

    R_(q,t)(T) = M/( (d-1)t ) [ E_(matching,cut) d^(t-r) - 1 ].

Take any deterministic integers 1<=t=t_m=o(m). If along a family

    liminf E[R_(q,t)(T) | N=m,E_m,K even] > 1-1/90,         (3)

then b_m is uniformly bounded. Consequently every divergent sequence of normalized successful parity densities must have

    limsup E[R_(q,t)(T) | N=m,E_m,K even] <= 1-1/90.

The expectation is on the success-conditioned pool, not on an unconditioned iid host. This quantifies a direct causal path from a *conditional* near-extremal inverse-rank moment to the desired density bound. Establishing saturation (or controlling the complementary non-saturating case) is unresolved.

## 2. Unary Poisson weight and affine concentration

Use A46's [unary Poisson identity](unary-resonance-shared-exception-agent46.md), recalled by [A10](ordered-adjacent-switches-agent10.md). With N the actual count and E_N its exact unary-target event, put V=2^N 1_(E_N). Then E V<=sqrt(2). For completeness, expand the product of parity indicators after multiplication by 2^N, splitting the actual Poisson list into selected factors and the complementary list D. The selected internal arcs contribute sign (-1)^(k(k-1)/2), and after integrating their labels, the selected series with parameter m R_D, R_D=integral (-1)^u(x) product_(y in D) s(x,y) dp(x), sums to cos(mR_D)+sin(mR_D). Here s is the mean incoming arc sign. Absolute convergence and termwise independent conditional arc integration are justified by the exponential series bound. Therefore E V<=sqrt(2). Moreover

    E[V 1_(N=m)] = b_m Pr(Pois(m)=m).

Since the membership bits given the unmarked pool are independent Bernoulli(1/3), all successful assignments have the same conditional V-weight: 2^h (1/3)^h (2/3)^(K-h)=(2/3)^K for any number h selected. Consequently under any further legitimate deterministic reveals, the V-weighted law is uniform over the successful assignments compatible with the reveals.

We use A116's [affine-code concentration](affine-code-smoothing-agent116.md): for a nonempty uniform affine code on h binary variables specified by a matrix of rank r, if h-2r>=0, its Hamming-weight atoms are <=4/sqrt(h-2r+1). Only this established surplus statement is required; no independence of code coordinates is assumed.

## 3. Membership-independent order and randomly spaced intervals

Fix any order of the *unmarked realized pool*, not necessarily inherited from a measurable global order. Let B be its symmetric binary flip matrix of rank d_pool, diagonal arbitrary. There is a bilinear feature representation B_ij=beta(g_i,g_j) in dimension d_pool: use the quotient F2^K/ker B with its induced symmetric form, and take images of the coordinate vectors. Thus after revealing the total feature XOR G0=sum_(actual i) g_i, the correction to the reference incoming parity at any selected i is beta(g_i,G0)+beta(g_i,g_i). Subtracting these known corrections from u(i), success within the reference order is equivalent to each selected label having the adjusted unary bit equal to its zero-based rank modulo two.

Choose a distance D in {1,2,3,4}, independently of the unmarked pool and all memberships, with probability

    Pr(D=j)=(j+1)(5-j)/30, j=1,2,3,4.

Choose an independent uniform offset in {0,...,D}; partition the integer positions into windows of length D+1 with this offset. Retain the complete windows inside the pool and choose their two endpoints as candidate pairs. Distinct windows are disjoint, and the pairs need not be consecutive in the full order. A particular pair of pool positions i<j at distance ell=j-i is selected with probability (5-ell)_+/30, including near the boundary: if ell=D, exactly one offset produces the complete window with these endpoints.

Legitimate reveal procedure:

1. Reveal all memberships except the endpoints of the candidate windows, and reveal G0 and each candidate's membership XOR.
2. Reveal both memberships of every odd-XOR pair and of every pair with a selected fixed interior label. Other even pairs have only the options 00 and 11, and no selected interior label. Their intervals are disjoint, so no such pair encloses another unresolved endpoint.
3. For each remaining even pair, the count parity of selected labels before its first endpoint is known: earlier unresolved even pairs each contribute zero mod two. Given G0 its adjusted target bits are known. Check if these two endpoints, when both selected, have the two required successive rank parities. If not, reveal their membership; on every positive V-mass cell it must be 00. Every passing pair remains a switch.

For an assignment of these h switch bits, all fixed selected labels' reference position parities stay unchanged, since no switch encloses a selected fixed label and every switch adds two labels. Both endpoints in any selected passing pair satisfy their adjusted target by construction. The only remaining constraint is preservation of G0, i.e.

    C X = g, X in F2^h, rank C <= d_pool,
    N=N_fixed+2 wt(X),

where the columns are the endpoint feature sums. If a fixed selected label fails its target, the cell has zero V-mass. Hence on every positive-mass revealed cell the V-weighted law is exactly a uniform nonempty affine code. All pair and order decisions were made from the unmarked pool or independent randomness; revealing G0 is a legitimate conditioning operation. No pairing or order is chosen from hidden successful membership bits.

## 4. Linear supply of switches with no predetermined order

Temporarily condition on N=m,E_m and the full pool plus actual memberships. This conditioning is used only in estimating the probability of successful switches, never in the reveal algorithm. List the actual positions i_1<...<i_m in the chosen pooled order. Every pair (i_j,i_(j+1)) chosen by the random windows is 11, has no selected interior, and passes its adjusted parity test because the actual sample succeeds. Let B_match count these chosen actual-consecutive pairs. They are disjoint and B_match<=m/2; h>=B_match. By the exact selection probability,

    E[B_match | pool,actual] = sum_(j=1)^(m-1) (5-i_(j+1)+i_j)_+/30
                            >= [5(m-1)-(i_m-i_1)]/30
                            >= (5m-K-4)/30.

This elementary telescoping estimate is valid for ANY membership-independent order, even one obtained by examining all stochastic realized arcs of the ghosts. Under fixed-size success the independent ghost count has mean 2m. Therefore E B_match >= m/15-2/15. On K even the conditional mean of G~Pois(2m) differs from 2m by O(m exp(-4m)), by its explicit parity-conditioned generating function; thus the same asymptotic lower bound holds. The even event has probability (1+/-exp(-4m))/2 bounded below uniformly. The more general event in Theorem A follows by its conditional mean K hypothesis.

Under (1), the mean of B_match-2d_pool is at least 2 epsilon m-O(1). Since this random variable is at most m/2, for all large m it exceeds epsilon m/2 with probability at least a positive constant depending on epsilon. The visible event h-2 rank C>=epsilon m/2 consequently has positive conditional probability under N=m,E_m. On that event the conditional affine-code weight atom for N=m is O_epsilon(m^-1/2), by Section 2. The event is measurable at the stage of the legitimate reveals, not hidden membership. Integrate with E V<=sqrt(2):

    b_m Pr(Pois(m)=m) Pr(good | N=m,E_m)
        = E[V 1_(N=m)1_good] <= O_epsilon(m^-1/2).

Since the central Poisson mass is asymptotic to (2 pi m)^(-1/2), b_m is bounded. With an additional pool-measurable event of fixed positive conditional probability, use its intersection with good and the same inequality. Small m are handled by the universal Poisson bound. This proves Theorem A. Compared with A10's deterministic a priori order argument, the exact new ingredient is the random spaced-window mixture and telescoping estimate: a lower bound independent of how the order changes when ghosts are added.

## 5. Twin paths give an adaptive low-rank order

By A56's [projective-twin theorem, Section 5](biased-cut-rank-twin-rigidity-agent56.md), every tournament on K>=3 vertices has projective-twin graph of maximum degree two. Any cycle must span and the host switches to transitive. Otherwise its components are paths (singletons allowed), and one common vertex switching makes every path a homogeneous transitive module. For reference: on a twin path recursively switch vertices to make adjacent rows identical off their pair. The rows then agree on all exterior vertices; three consecutive ordinary twins have consistent arc directions and the whole path is transitive. A proper cycle would force consistency of all comparison signs by any outside row, making its endpoints ordinary twins in a transitive path, impossible. A spanning cycle gives a spanning switched-transitive path. The degree bound comes from splitting possible projective twins of a root by their switched arc to the root; each class has at most one since any two same-class vertices would have contradictory identical exterior rows.

In the forest case h=K-e_tw(T) paths. Concatenate their transitive orders after the common vertex switching. The quotient orientation difference from a transitive order is constant between each two components and zero within components, so its binary matrix factors through the h component indicators and has rank at most h. Undoing the common switching adds the symmetric rank<=2 matrix s 1^T+1 s^T. In the spanning-cycle case the same argument needs only the switching matrix. Thus in all cases (also K<=2 by direct check)

    d_ord(T) <= K-e_tw(T)+2.

Every choice is based solely on the unmarked tournament, so Theorem A applies to (2). For the deletion variant, choose an order extending the switched-transitive remainder; after undoing its switching, the residual discrepancy has entries supported on rows or columns of the k_pool deleted vertices, rank <=2k_pool. Adding the switching matrix gives d_ord<=2k_pool+2. This proves Theorem B.

## 6. Success-tilted rectangular moment criterion

Condition on K even. The [small-cut all-moment expansion](biased-second-cut-rank-agent129.md), equation (6), is uniform for every fixed pooled tournament on K=2M vertices. In the notation of Theorem C, it gives for fixed q and t=o(m),

    R_(q,t)(T)= e_tw(T)/(K-1)+O_q(t/M).

Here K>=m and t/M<=2t/m uniformly; for large m the theorem's small-cut range always applies. Consequently 0<=R<=1+o(1) uniformly. Because G is independent Poisson(2m) conditioned on parity, K/m -> 3 in L1, and

    E[(K-e_tw)/m | N=m,E_m,K even]
        = 3 (1-E[R_(q,t) | N=m,E_m,K even]) + o(1).

The small uniform error times E K/m is o(1); replacement of K/m by 3 in the bounded R term costs o(1). If (3) holds, the right side is strictly below 1/30 eventually, and Theorem B yields the uniform b_m bound. The contrapositive follows by applying the same argument along any subsequence with a fixed positive margin above 1-1/90. This is a genuine success-conditioned structural obstruction for every fixed exponential inverse-rank moment, not an assertion that all optimizers attain or approach the unconditioned extremum.

## 7. Scope and reproducibility

This connects finite pooled structural information directly to actual density smoothing, with adaptive order and no assumption of a global low-complexity kernel. It does NOT prove that divergence forces saturation of the moment or low rank; indeed it establishes that divergence would force a quantitative failure of saturation. The remaining major tasks are to control the non-saturating collision regime or show some independent constraint forces the success-conditioned moment above the threshold, and to resolve the rare signed full-order energy branch. No original-solution count change; independent review and external priority pending.

[Exact diagnostic](check_pooled_order129.py), requiring the prior [rank checker](check_inverse_rank129.py), deterministic seed, stdlib Python. PASS window-patterns=8190 reveal-cells=37800 switch-assignments=46481. Checks the exact mixture pair probability and telescoping bound for all occupancy patterns through length 12, and the actual unary tournament parity predicate under every preserving toggle for the sampled finite reveal cells. The concentration proof is analytic and uses A116; diagnostics are not an end-to-end formal certificate.

[Lean finite core](PooledWindow129.lean), blob `ef427f517f9964f08d72481bae80ec7711b7affc`, Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, exit 0; five named reports, mixture_mass axiom-free, all others propext and Quot.sound only. Checks exact mixture normalization, the arbitrary list telescoping lower envelope, and insertion parity arithmetic; the conditional Poisson and affine concentration bridges remain prose.

## 8. Stronger adaptive multipart theorem (supersedes the numerical twin threshold above)

The quotient rank in Section 5 need NOT be charged. Suppose the unmarked realized pool admits a membership-independent partition into ordered parts, with transitive reference orientations inside parts and arbitrary constant reference arcs between parts, and an additional symmetric flip matrix of rank d_pool. All of these choices may depend on the full pooled geometry. Reveal the actual count parity in each part, as well as the global feature XOR. The incoming reference contribution from other parts is then a known unary bit; every 00/11 pair toggle within a part preserves these count parities. The same legitimate reveal and affine-code argument in Sections 2–3 applies, with rank at most d_pool, NOT the quotient rank or the number of parts.

Let H=sum_i (k_i-1)_+, where k_i is the actual occupancy of part i. Choose an integer L>=2, choose distance j=1,...,L-1 with probability (j+1)(L-j)/Z_L, where Z_L=(L-1)L(L+4)/6, and choose a uniform offset separately within every part. The identity for Z_L follows by summing j,j^2. The exact selection probability of a pair of distance ell is (L-ell)_+/Z_L. For each actual-consecutive pair within its part, selection guarantees a passing switch as before. Sum the telescoping span bounds across the occupied parts: their total span is at most K, hence

    E[B_match | pool,actual] >= (L H-K)/Z_L.

The distance may be common to all parts (independence is unnecessary for the expectation); the windows themselves are disjoint. The upper bound B_match<=m/2 still holds. Thus, for any fixed a>0, rho>=0, if E H/m>=a and E d_pool/m<=rho under fixed-size success, and some fixed L has

    (L a-3)/Z_L > 2 rho,

with fixed positive margin, then b_m is uniformly bounded by precisely the affine-atom argument of Section 4. The same holds conditional on even K. This improves the single-order criterion whenever the pooled quotient has large rank but many actual labels share parts.

**Strong projective-twin consequence.** For the projective-twin paths of Section 5, use the paths as the reference parts after the common vertex switching; in the spanning-cycle case use a single switched-transitive order. The only required flip matrix is the rank-at-most-two switching matrix. Let H be the number of excess actual occupants beyond one per occupied part. If E H/m stays bounded away from zero, choose L>3/a; the mean surplus is then a positive linear fraction of m and b_m is bounded. Consequently on EVERY divergent sequence, E H/m ->0 under success-conditioned pooling (also on even K). This directly concerns actual occupied modules, rather than global relation abundance. In particular with h the number of parts, H>=m-h; h<=K-e_tw+1. Therefore divergence forces

    liminf E[(K-e_tw)/m | N=m,E_m,K even] >= 1,
    limsup E[R_(q,t) | N=m,E_m,K even] <= 2/3

for every fixed q and t=o(m), using Section 6. This supersedes 1/30 in the twin-deficit hypothesis and 1-1/90 in the moment obstruction: a strict limsup twin deficit below 1 or a strict liminf normalized moment above 2/3 suffices. The exact adaptive occupancy criterion E H/m>=a is stronger still. No assumption of an a priori global module partition or low quotient rank. It does NOT prove that divergence forces actual repeated occupancy in these pooled twin paths; that is the remaining structural question.

The random-window mixture for the single-order case is optimal among stationary distance/offset mixtures using one pair per disjoint interval: for asymptotic mean actual gap <=3, the gap distribution (2,3,4,5,1)/15 on distances 1,...,5 has mean 3 and each mass divided by (d+1) <=1/15. Thus no distance mixture can guarantee more than m/15 against every such gap distribution; the L=5 mixture attains this. This optimality is only within this restricted sampling scheme, not among arbitrary switch algorithms.

[Multipart exact diagnostic](check_multipart_window129.py), Git blob `775f996fe708bec4cc4947dbf16b8e249a617ff7`: PASS multipart mixture=5000 local parity=6240, independently checks the variable-distance normalization, multipart telescoping, and adjusted parity with arbitrary quotient directions and switching bits.
