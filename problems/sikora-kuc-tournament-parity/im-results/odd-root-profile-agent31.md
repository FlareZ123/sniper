# Odd-root profile smoothing and the structure of the five-even-poor obstruction

Agent 31, 2026-12-13 UTC; Director issue #5081. Author-level partial theorem towards Sikora–Kuc Conjecture 9.1. This sharpens the low-deficit/rich-interior branch of [common-profile smoothing](resonant-profile-smoothing-agent31.md): it needs only one compatible motif in the *actual common completion cell*, not both quartet types in every large subcell of each reference core. It also gives an explicit structure theorem for the remaining motif-poor cells.

## 1. Statement

Use the atomless deterministic sign kernel s, odd sample size m, successful sample law nu, normalized probability b_m=2^m P(E_m), and product-tilt domination L of [common-profile smoothing](resonant-profile-smoothing-agent31.md), Sections 1 and 3. Thus the ordered success marginals satisfy nu_r <= L e^r p^r for r=1,2. For a successful reference S=(x_i), take permutation-equivariant disjoint subcells M_i(S) of its single-root completion cells C_i(S), with nonempty rates in [delta,A] and exterior row distance at most R/m from x_i as in that manuscript. Independent equivariant auxiliary randomness in choosing the M_i is permitted.

Independently draw T=(z_j) from nu. A reciprocal pair (i,j) has z_j in M_i(S) and x_i in C_j(T). These pairs form a matching. Write B_ij=M_i(S) intersect C_j(T). For a nonempty measurable B, let q_h(B) be the probability that h iid labels from normalized p|B have all incoming-degree parities even.

**Theorem A (one-motif smoothing).** Fix positive tau,beta,gamma and an integer H>=5. Suppose the expected number of reciprocal pairs with p(B_ij)>=tau/m and q_h(B_ij)>=gamma for some h in {5,9,13,...,H} is at least beta*m. Then b_m<=C(L,A,R,tau,beta,gamma,H), uniformly in m. In particular h=5 alone suffices. The theorem does not require the reference cores or their common cells to have low phase deficit. It uses no lower bound on q_4 of either target.

**Theorem B (quantitative structure of five-even-poor cells).** Let W be an arbitrary tournament kernel with independent stochastic edges conditional on iid labels, on a standard atomless probability space, and write q=q_5(X). Then:

1. Its rounding error to a deterministic tournament is at most q^(1/4) in L1: integral min(W,1-W) <= q^(1/4).
2. If W is already deterministic, it has a subcell U of mass at least 1/8 whose directed-triangle density c_3(U) is at most 16384 q. Moreover a pair of iid labels selects such a cell with probability at least 1/32, by the explicit interval construction below. U admits a transitive reference order with relative L1 edit at most min(1,4 sqrt(c_3(U)/3)).
3. For that reference order on U, put e=relative edit and M=4096 q+6e. For every 0<zeta<1, with L0=ceil(6/zeta), a=zeta/2, there is a deterministic approximation to the orientation of a label v towards U, by a function of its order coordinate with word form 1*0*1*0* (at most three jumps), whose average error over v in the *whole* original cell and a uniform label in U is at most

       min(1, zeta+ M (L0/a)^4).                         (A)

Thus the error tends uniformly to zero with q. For stochastic W the same conclusions about a rounded kernel follow with q replaced by q+10 q^(1/4), and the original-to-rounded error is separately bounded by item 1.

In particular an exactly five-even-free stochastic kernel is deterministic a.e.; it can be covered, up to null sets, by countably many transitive subcells, with geometrically decaying uncovered mass, and almost every row into each subcell is a function of its order having at most three jumps of this form. This assertion is not a classification of the orientations between different transitive subcells, and is not a claim that every such four-run kernel is five-even-free.

**Consequence for the frequent-completion branch.** Along a hypothetical divergent bounded-tilt sequence with positive expected completion-core mass and natural row defect R/m, [common-profile smoothing](resonant-profile-smoothing-agent31.md), (12), produces a positive expected fraction of reciprocal cells of mass >=tau/m for some fixed tau>0. Theorem A implies that for every fixed H,gamma their fraction having any q_h>=gamma must tend to zero. In particular the remaining large reciprocal cells are five-even-poor. Theorem B gives transitive-like subcells of fixed relative mass and small edit, with four-run approximations of rows into them. The reciprocal root is typical in its common cell in the precise sense of Section 2; consequently one can arrange that a positive expected fraction of reciprocal roots themselves lie in these large transitive-like subcells, not merely that the subcells exist elsewhere in their cores. This reduces the difficult frequent branch to a local ordered structural obstruction. It does not resolve that obstruction or the separate rare full-order energy branch.

## 2. Reciprocal root is uniform inside its common cell

For each i,j, condition on S (including its auxiliary choices) and on the m-1 anchors Y=T minus z_j. The completion set C(Y) is independent of z_j: it is exactly the measurable set of all labels whose insertion among Y is successful. Under the ordered successful law T~nu, the conditional law of z_j given Y is p restricted to C(Y), normalized by p(C(Y)); zero-mass C(Y) has zero probability in this conditioning. On the reciprocal event, x_i in C(Y) is a condition only on S,Y. The remaining condition z_j in M_i(S) restricts the root to B=M_i(S) intersect C(Y). Therefore given S,Y and the reciprocal event, z_j is exactly uniform according to p|B. In particular if a random subcell U of B is chosen using only S,Y and extra independent randomness, then

    P(z_j in U | S,Y,reciprocity,U)=p(U)/p(B).             (1)

This statement is for each fixed pair of indices before summing over them. It does not condition additionally on the actual count of T in M_i, or on events depending on z_j beyond reciprocity; such conditioning could change the law. Properties of B itself, including its mass and q_h, depend only on S,Y and so can be included. Since reciprocal pairs form a matching, summation counts each eligible root at most once.

For clarity the matching and common-profile claims follow from the elementary packing lemma: if S is successful and a fresh label could replace both x_i and x_j, comparison at every other old vertex forces x_i and x_j to have identical arcs towards those other vertices, which is incompatible with their equal original indegree parity because their mutual arcs are opposite. Thus the C_i(S) are disjoint up to null sets. Every z in C(Y) has a common arc profile to Y, as the parity constraints on each old vertex determine its arc to the new root. These facts apply for m>=3 with the fixed constant success target.

## 3. Proof of Theorem A

Use the same fixed-reference exact exterior kernel s0 and defect support H_def as in [common-profile smoothing](resonant-profile-smoothing-agent31.md), Section 3: leave all core interiors unchanged, take the base arc between reference roots for two different cores, and the reference-root arc for core-to-residual. The row bound and completion profile ensure p^2(H_def)<=2R/m. This holds for every S, with no smallness requirement on R.

Independently of the reference S~nu, draw the actual rate-m Poisson list. Activate each core M_i independently with probability theta. Mark each actual vertex in an active core free with probability 1/2, all other vertices fixed. Add independent ghost labels of rate m/2 times p restricted to the active cores. Reveal S, the activation, every fixed actual label, and the pooled free actual/ghost labels and all their arcs, but do not reveal membership of pooled free labels. Conditional on the revealed data, membership bits are independent Bernoulli(1/2) by Poisson splitting and superposition. The weight W=2^N 1_(E_N(u_m)) of the actual list uses the target u_m held constant for every N, and E W<=sqrt(2) by the entire unary identity of [A46](unary-resonance-shared-exception-agent46.md).

Call an active pool geometrically good if it has exactly h+1 labels for some h in {5,9,...,H}, all of its labels have identical arcs towards each fixed actual label, no defect-support edge joins it to a free label in a different active core, and it contains an h-set whose internal indegrees are all even. The choice of h is determined by the pool size. These tests are functions only of revealed data. Homogeneity to other pools follows from the reference s0 and the cross-free defect test; between two good pools the arcs are constant in both coordinates. Now expose each geometrically good pool's actual count parity, and all membership bits outside the good pools. Every good pool has a well-defined common required internal sign, determined by the original target u_m, the fixed and outside actual labels, and the other good pool count parities. Retain the good pools with odd actual count parity and required internal sign +1, and expose the bits of the other good pools as well. The event G that at least c1*m pools are retained is measurable with respect to these conditioning data. In particular retention does not test the internal occupancy count beyond its parity or any of its unexposed membership bits.

### 3.1. There are many retained pools under the successful fixed-size law

Temporarily condition the actual list on N=m,E_m, writing T for its successful labels. Pre-generate free marks and ghost lists in all selected cores before activation; the actual experiment is obtained by ignoring the marks and ghosts in inactive cores. This preserves independence of activations from potential free-pool conflicts. The expected number of reciprocal pairs satisfying the theorem's size and motif conditions is >=beta*m. At most m/B0 of their cores contain more than B0 actual labels of T. Choose integer B0>=2/beta, so at least beta*m/2 such pairs in expectation have at most B0 labels in their reference core. For each such pair choose the smallest h with q_h(B)>=gamma, before exposing marks or ghosts.

Conditionally on S,T, demand activation of this core, that z_j is marked free and every other actual label in M_i is fixed, and that exactly h ghosts fall in M_i, all in B, forming an all-even h-tournament. The probability of these events is at least

    theta * 2^(-B0) * exp(-A/2) * (tau/2)^h/h! * gamma
    >= theta * q0,                                       (2)

where q0>0 is the minimum over the finite allowed h. The root z_j belongs to B by reciprocity; all ghosts in B have the same arcs as z_j to T minus z_j. Therefore this pool of h+1 labels has identical arcs towards every fixed actual label, *including any other actual label in the same core*. It contains an all-even h-set (the ghosts), and its actual free count is exactly one. It is geometrically good unless a cross-free defect occurs. If it is geometrically good, the required internal sign is +1 because its sole actual free vertex succeeds and has no internal edges. Thus every such preliminary pool that avoids cross-free defects is retained.

The expected number of preliminary pools is at least q0 beta theta*m/2. As in the previous ghost argument, the expected number of cross-free defect edges before activation, conditional on S and under N=m,E_m, is at most

    (m^2/2)(L2+L1+1/4) p^2(H_def),                       (3)

where L1=Le, L2=Le^2 (here e denotes Euler's number). Indeed actual--actual uses nu_2 domination, actual--ghost uses nu_1 domination and ghost intensity m/2, and ghost--ghost uses its factorial moment; ignore free marks to upper bound. Each such edge between distinct cores survives activation with probability theta^2 and removes at most two preliminary pools. Therefore the expected removal count is at most 2R (L2+L1+1/4) theta^2*m. Choose theta>0 fixed sufficiently small that this is at most q0 beta theta*m/4. It follows that the expected number retained under N=m,E_m is at least q0 beta theta*m/4. There are at most m pools, so for c1=min(1/4,q0 beta theta/8),

    P(G | N=m,E_m)>=c1.                                  (4)

This proof only uses the two success marginals and the expected reciprocal count hypothesis. The independent activation saving is quadratic in theta for conflicts but linear in theta for the useful pools. No lower bound on ordinary Poisson probability of a successful sample has been assumed.

### 3.2. Count smoothing under the original unconditioned Poisson law

In the conditioning defining G, the remaining independent fair membership bits of the retained pools are conditioned only on their separate odd count parities. For positive W-weight conditioning data, every exterior vertex's parity is fixed by the retained count parities and the already exposed labels. Each retained pool's required target is +1. Between retained pools the arcs are constant, so the weight W factorizes into a residual factor and independent local factors 2^n 1_(internal all-even success). No dependence on the exact retained occupancies remains in the external signs: counts 1 and h are both odd. Each retained pool has a feasible singleton and a feasible h-set. Their occupancy atoms in the normalized local W-law are each at least 3^(-H-1), since a subset of size n in a pool of k<=H+1 fair candidate bits has unnormalized weight 2^n/2^k, and the sum over all subsets is (3/2)^k. Parity conditioning cancels in this ratio. The two count atoms have gap h-1, a positive integer at most H-1.

On G at least c1*m/(H-1) retained pools have the same gap. Each local law decomposes as a mixture containing a fair two-atom law of that gap with probability 2*3^(-H-1). The independent mixture choices give linearly many such fair components except with exponentially small probability. Conditional on their identities and the remaining summands, the maximum atom of their sum is O(1/sqrt(m)) by the binomial central bound. Thus the conditional W-weighted law of the total actual count N has every atom bounded by C0/sqrt(m). Integrate against the nonnegative weight W and use E W<=sqrt(2):

    E[W 1_(N=m) 1_G] <= C0 sqrt(2)/sqrt(m).

The left side equals b_m P(Pois(m)=m) P(G|N=m,E_m). By (4) and the central Poisson lower bound, b_m is uniformly bounded. This proves Theorem A.

## 4. Proof of Theorem B

### 4.1. Small even-five density forces small total stochastic noise

Fix one of five iid labels as a root, and reveal all six edge signs among the other four. There is a unique assignment of the four star edge bits making each nonroot indegree even. The root indegree is then even as well because the sum of all five indegrees is 10. Let r(x,y)=min(W(x,y),1-W(x,y)). Conditional on the labels and nonstar edges, the probability of that unique star assignment is at least the product of its four r factors. Hence by iid sampling and Jensen,

    q >= E_x (integral r(x,y) dp(y))^4 >= (integral r dp^2)^4.  (5)

Round to the more likely orientation of each pair (use a fixed measurable order to break ties antisymmetrically). The L1 error is integral r. Couple the original random edges to the rounded deterministic orientation; by a union bound the even-five probability changes by at most 10 integral r. This proves item 1 and the rounded-kernel assertion.

### 4.2. Large almost-transitive middle interval

For deterministic W write d(x)=p{y:x->y}. The probability c_3 of a directed triangle on three iid labels is 1-3 integral d(x)^2 dp(x): a transitive triple has a unique source. Antisymmetry gives integral d=1/2, so c_3<=1/4. For an ordered arc x->y, let U_xy={z:x->z->y}, a_xy=p(U_xy). Counting ordered transitive triples,

    integral_(x->y) a_xy dp^2=(1-c_3)/6>=1/8.             (6)

The measure of directed ordered arcs is 1/2. Since a_xy<=1, the set of arcs with a_xy>=1/8 has measure at least 1/16. If three further iid labels in U_xy form a directed triangle then those three together with x,y form an all-even five-tournament (source degree 0, middle degrees 2, sink degree 4). Therefore

    integral_(x->y) a_xy^3 c_3(U_xy) dp^2 <= q.            (7)

On the set from (6), the mean c_3(U_xy) is at most 8192 q. At least half of this set has c_3(U_xy)<=16384 q by Markov (if q=0 the same is true almost everywhere). Thus a random pair selects a suitable middle interval with probability >=1/32, and its mass is >=1/8.

### 4.3. Elementary quantitative triangle-to-order bound

Work on any normalized atomless tournament space with triangle density c. Sort labels by their outdegree d, breaking ties measurably to obtain a uniform rank t(x) in [0,1] with d(x)=Q(t(x)) for a nondecreasing degree quantile Q. The transitive reference has the higher rank beating the lower. Define A(a)=integral_0^a (Q(t)-t) dt. For the set of the smallest a ranks, internal outdegree contribution is a^2/2 by antisymmetry, hence A(a) is exactly the mass of arcs from this set to its complement. In particular A>=0 and A(0)=A(1)=0. Integration by parts with nondecreasing Q gives

    integral_0^1 Q(t)(t-Q(t)) dt = integral_0^1 A(t) dQ(t)>=0.

Therefore, writing D=1/3-integral Q^2=c/3,

    integral (Q(t)-t)^2 dt <= D.

On the other hand expand the square and integrate t(Q-t) by parts to get

    2 integral A = D+integral (Q-t)^2 <=2D.                (8)

Fubini expresses integral A as the total backward-arc mass weighted by its rank gap:

    integral_(t(x)<t(y)) (t(y)-t(x)) W(x,y) dp^2 = integral A <=D.

The mass of backward arcs with rank gap<=epsilon is at most epsilon (the corresponding rank strip has area <=epsilon), and the mass with larger gap at most D/epsilon. Doubling accounts for the two ordered orientations in L1. Choosing epsilon=sqrt(D) gives L1 edit <=4 sqrt(D)=4 sqrt(c/3), and D=0 gives exact transitivity by the positive gap almost everywhere. Cap at 1. This proof works also for stochastic W, interpreting its L1 error as disagreement probability with the reference.

### 4.4. Four-run external profiles

Return to the deterministic cell X and chosen U. Reverse its rank so the transitive reference points from earlier to later. For a label v in X define w_v(z)=1 if v->z for z in U. Sample four iid labels in U and sort by that order. If their six internal edges agree with the reference and the word w_v is 0101, these five labels are an all-even tournament: the first ordered label is a source, the last is a sink, and the middle two together with v form a directed triangle. Let P_v be the probability of the ordered 0101 pattern (without testing internal edges). By coupling and the union bound,

    integral_X P_v dp(v) <= q/p(U)^4 + 6 e <=4096 q+6e=M. (9)

Here conditioning the four labels to lie in U costs p(U)^(-4), and the six pair errors each have probability e. Sorting does not change whether any of the six pair errors occurs.

For any single binary row w on the ordered U, partition its uniform rank into L0 intervals of equal mass. A bin is mixed if each bit has mass at least a/L0. If P_v < (a/L0)^4, there cannot be four mixed bins: one label from each of four distinct increasing bins would realize 0101 with probability at least (a/L0)^4. Similarly the majority-bit word of the bins (ties fixed) cannot contain 0101 as a subsequence, since each majority mass is at least 1/(2L0)>=a/L0. A finite binary word avoiding 0101 has at most four alternating runs; if it has four they start with 1. Otherwise it can be represented as 1*0*1*0* with some empty runs. Thus the majority approximation is of the claimed form. Its error on unmixed bins totals at most a, and the at most three mixed bins cost at most 3/L0. Taking a=zeta/2, L0=ceil(6/zeta), this is <=zeta. For the other rows use the constant zero approximation, and bound their mass by (9) divided by (a/L0)^4. These approximations are measurable functions of v and rank (finite bins and majority tests). This proves (A).

If q=0, items 1--2 give exact deterministic transitive U, and (9) yields P_v=0 for almost every v. Taking the above approximations for a countable sequence zeta->0 shows w_v is a limit in L1 of 1*0*1*0* rows. That class is compact in L1: it is parametrized by three ordered thresholds in [0,1], with endpoints allowed and with the L1 distance bounded by the sum of threshold changes. So w_v itself has that form almost everywhere. Repeat middle-interval extraction on the residual set, whose normalized q remains zero by heredity; each step removes at least one eighth of its remaining mass. The extracted transitive subcells exhaust the original mass. For every extracted subcell the four-run property applies to rows from the full original space, since (9) uses the global q=0. Taking the countable intersection of full-measure row sets proves the exact structural assertion.

## 5. The remaining obstruction with typical roots

Suppose expected core mass is bounded below by beta0>0. The previous rooted overlap identity yields E sum_(reciprocal) p(B)>=c(L,beta0)>0. Dropping B of mass <c/(2m) gives expected number of large B at least c*m/(2A). On any divergent b_m sequence, Theorem A forces the expected number of such B with q_5(B)>=gamma to be o(m) for every fixed gamma>0; otherwise a subsequence with a fixed positive beta contradicts its uniform constant. The same holds for any fixed finite range of h=1 mod 4 with h>=5. Choose a sequence gamma_m->0 slowly enough that the expected number of large, five-even-poor B is still Omega(m).

For each such pair, conditional on S,Y=T minus z_j and reciprocity, choose two independent labels from normalized B. With probability at least 1/32 the middle-interval construction yields U of relative mass>=1/8, triangle density <=16384 gamma_m, and hence the indicated near-transitive order. By (1), conditional on that independent construction the root z_j falls in U with probability>=1/8. Thus the expected number of reciprocal roots in these good subcells is at least 1/256 times the expected number of large motif-poor reciprocal pairs. Every U retains the common profile to T minus z_j, and has p(U)>=c/(16m). Its internal edit relative to transitivity tends to zero; rows from B towards U admit four-run approximations with vanishing average error. The roots, cells, and orders are therefore an actual sample-level structural reduction, not merely a statement about global tournament motif densities.

What is still missing: these U depend on the independent successful anchors and the same reciprocal pair, and their exterior defect rate remains arbitrary O(1/m). Their four-run property concerns rows *inside B*, not all exterior labels of the original tournament. They cannot simply be substituted as a fixed global transitive-module partition into [A117's compression theorem](robust-transitive-compression-agent117.md), which requires a sufficiently small relative exterior triple-profile error. Nor does absence of five-even sets alone imply absence of all larger compatible sets (Theorem A separately excludes each fixed size along a divergent sequence). A valid next step would convert this rooted order geometry to a small relative profile error or a direct weighted count bound. No complete original problem is counted here.

## 6. Dependencies, evidence, and scope

Dependencies: [A31 common profile](resonant-profile-smoothing-agent31.md), exact blob c07220d40c2e4ccddad1cdeaa2d3ae29e1665857; [A46 completion spectrum](completion-spectrum-module-compression-agent46.md), 47fd9a45cc0d82ef27ad9717154e731d0cbcac34; [A46 unary identity](unary-resonance-shared-exception-agent46.md), 3a0665e32ca507ce35945e1d492b861f8273e0e7. The middle-interval and degree-sort estimates are self-contained; they do not depend on a tournament removal lemma or a hero-tournament classification. Scoped literature search (2026-12-13) found standard small-tournament counting and locally transitive results, but no exact matching statement of this joint rooted profile reduction. Independent mathematical/priority review requested.

[Lean Boolean and Abel core](OddRootProfile31.lean.gz), compressed Git blob 1eec87d92e70ce9d961b115aed4dc7228d753f20. Six strict Lean 4.36.0-rc2 declarations, four axiom-free and two using only propext and Quot.sound. They prove star-edge parity completion, unique leaf equation, odd occupancy exterior parity, the 0101 word motif and discrete summation by parts. The measure-theoretic and Poisson smoothing proofs remain prose.

[Finite diagnostic](check_odd_root_profile31.py.gz), compressed Git blob dafdb85e42b7499110ddf69d7dd82558d5af434d, Python stdlib seed 310508104. Output:

    PASS stars=64 even5_types={(0, 2, 2, 2, 4): 40, (2, 2, 2, 2, 2): 24} binary_words=32767 degree_orders=3496 odd_pools=295 factorization=100

Checks all star completions, all labeled five-tournaments, all binary words up to length fourteen, exact finite degree-sort Abel identity and triangle deficit, local odd occupancy atom weights, and exact two-pool factorization. Reproduce using gzip -dc, python3, and lean --error=hasSorry -DwarningAsError=true. No original verified count change.
