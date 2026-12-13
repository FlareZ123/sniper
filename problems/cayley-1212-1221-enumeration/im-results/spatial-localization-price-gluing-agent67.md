# Spatial localization and chronological gluing of scaffold prices

Agent 67, 13 December 2026. **Author-level new theorem**, conditional only on the stated exact-dual and tagged-degree-flow inputs (which themselves await independent review). This is a quantitative decomposition result for the `#4002` constant problem. It is not a solution of the original enumeration problem or an evaluation of Gamma.

## Results

Write C(S) for exp(1 + sup A) on a connected coarsening skeleton S, C_m for its maximum over m fine roots, and C(S,w) for exp(1 + sup(A-3D(u/3||w))) with positive reservoir probability vector w. Use Phi(x,y)=(x+y)log(x+y)-x log x-y log y, continuously at zero. All calendars below include their zero-duration epochs and ordered contractions. Reservoirs are private roots and adjacent overlaps.

1. **Backward seed inequality:** for a normalized reverse degree-flow plan on S with initial private (not overlap) degree stock of total beta >= 0, the action obeys
   `1+A_seed <= log C(S) + Phi(3,beta)`.
   It is dimension-free, including for arbitrarily concentrated seeds. This concerns backward degrees, not the previously studied seeded *forward gap lengths*.
2. **Spatial localization:** cut S at its coarsest frontier. Each resulting private cluster contains a consecutive block of fine private roots. Suppose each such block has at most M fine roots. Let B be the sum of neutral-frequency mass across the permanently surviving (dead) overlap interfaces: an event of type h contributes one f_h for each neighbor outside its cluster. Then every normalized plan satisfies
   `exp(1+A) <= C_(M+2) exp(Phi(3,B))`,
   `log exp(1+A) <= log 9 + Phi(2-B,3 log M)`.
   Here 0<=B<=2, and the bound is independent of the number of clusters and of how their contractions interleave.
3. **Effective bounded-cluster reduction:** let D_M be the supremum of C(S) over all finite connected S with maximum coarsest cluster size at most M, with no bound on total roots. Put Y_M=2+3 log M and
   `b_M = min(2,max(0, log(9 exp(2+1/e) Y_M^2 / C_(M+2)) / log Y_M))`.
   Then
   `C_(M+2) <= D_M <= C_(M+2) exp(Phi(3,b_M))`.
   In particular D_M/C_(M+2) -> 1, with relative error O(log log log M / log log M). The displayed finite-size bound is effective using any certified lower bound on C_(M+2) in the formula for b_M and a certified upper bound on C_(M+2) as prefactor. No optimization over the unbounded number of clusters is needed.
4. **Chronological square-root subadditivity:** divide a skeleton at any actual frontier into a fine-to-cut prefix S_1 and cut-to-coarse suffix S_2, treating cut-surviving overlaps as dead in S_1. Then
   `sqrt(C(S)) <= sqrt(C(S_1)) + sqrt(C(S_2))`.
   With positive fine reservoir probabilities w, aggregate them along the cut: W gives each cut private root the probabilities of its descendant fine privates and internal (swallowed) overlaps, and gives each surviving overlap its own probability. The stronger weighted statement is
   `sqrt(C(S,w)) <= sqrt(C(S_1,w)) + sqrt(C(S_2,W))`.

The combination gives a quantitative bound for any skeleton which admits K chronological layers, each layer merging at most M previous-frontier roots into each resulting cluster:
`sqrt(C(S)) <= K sqrt(C_(M+2)) exp(Phi(3,b_M)/2)`.
In particular, for families with K <= (1+o(1))log m/log M as fine size m -> infinity, their upper log-square coefficient is at most `C_(M+2) exp(Phi(3,b_M))/log^2 M`. For arbitrary coarsenings, such a layer count is not proved and cannot be presumed (a single long serial comb is an obstruction to the naive frontier-count rule). This separates the bounded-cluster problem from the remaining asynchronous hierarchy problem.

## Inputs and conventions

* A114, [fixed-deficit variational theorem](fixed-deficit-variational-agent114.md), blob 19fc9005a5e125afcb4a819ef14931bf4cc5625b: normalized backward degree-flow, conservative split maps and action.
* A36, [general exact price duality](general-exact-price-duality-agent36.md), blob cfc3e1093e9004298f6ee04d824c362099328eb1: for every calendar of total duration z<1/C(S) there are regular forward prices a_i>0 and constant live overlap exponents b_e>0, with b_e below the two adjacent a's, a_i(0)=1, and a'_h=-1/((a_left-b_left)(a_right-b_right)). Boundary a's constant; a merger takes the minimum of swallowed privates and swallowed overlap exponents, keeps surviving privates and carried overlaps; dead b=0. The weighted version starts with sum w_i a_i + sum w_e b_e<=1. Sufficiency follows from the reverse price inequality (6) in that proof, including singular transfers and merge jumps.
* A36, [tagged degree-flow](entropy-charged-transfer-agent36.md), blob 049b5cfc15f13440e5ac1bfaa1d0f4ea57aa0c5d: descendant and terminal-leaf tagging; binary refinement of multiway contractions with zero added durations.
* A67, [smooth entropy charge](smooth-entropy-charge-agent67.md), blob 7bcf15e1e797a68e7e1e129cc441b4f24c504d68: smooth ratios r=1+U_target/U_source-birth, log marker sum <= log(9s) in normalized reverse time s, adjusted transfer budget per born overlap <= Phi(a_e,b_e) of the terminal masses of its two birth children.
* A121, [iterated limit](iterated-cap-constant-agent121.md), blob b9205685a1d9a2369de6632e8f3f64dbb8dd05e4: C_m/log^2 m -> Gamma>1.553. We use only this iterated assertion, not a simultaneous limit.

Every source event generates one unit in its own private and in each of its two adjacent privates, and can drain each adjacent overlap into the corresponding neighbor. The reverse action is integral sum f_h log(d_h/f_h) plus the two channel entropies Phi(f_h,g). Here sum_h f_h=1 and singular channel measures earn no entropy. All quantities are finite for a fixed skeleton (with action possibly -infinity). The outer two roots never coarsen and never are source types. A coarsest frontier with no interior type permits only zero duration at that frontier; the arguments below preserve these degenerate epochs.

## 1. Private seed cost

Take any seeded plan, of total neutral duration 1, and its reverse epoch proportions alpha. Fix 0<lambda<1 and choose z<(1-lambda)^3/C(S). Apply strict unweighted price duality to the forward calendar with durations z alpha/(1-lambda)^3, in reverse order. Denote the resulting exponents by a^0,b^0. In the shorter calendar construct shifted reference private exponents
`abar = lambda+(1-lambda)a^0(t/(1-lambda)^3)`.
For a live overlap set b=lambda+(1-lambda)b^0, and for a dead overlap use b=0. In computing the derivative of abar, a dead reference overlap is instead shifted to lambda, so each actual denominator at the reference state is >= its scaled original denominator. Consequently abar is a lower solution of the actual forward ODE (actual derivative is at least reference derivative). The system is cooperative: increasing either neighboring private exponent makes its right side less negative. First-contact comparison, or the compact strict-margin comparison in A36 section 5, yields a>=abar on every positive-duration epoch, starting with a=1. The minimum merge preserves this inequality, since all swallowed overlaps are live and use the same shift. Carried b is at most its reference adjacent a; zero epochs require only weak inequality. Thus the actual prices are feasible. In particular every private exponent at the coarsest frontier is at least lambda, whereas at the fine start the private exponents are 1 and every live b<=1.

Read the prices backwards with the seeded degrees and pair W=sum d_i(-log a_i)+sum o_e(-log b_e), omitting dead overlaps. The pointwise conjugate proof of A36 (6) does not assume zero initial degrees; its endpoint term is simply W_end-W_start. Integrated on the z calendar it gives
`1+A_seed+log z <= W_start-W_end <= -beta log lambda`.
The last inequality uses private-only initial seeds and the just-proved coarse lower reserve, and nonnegative fine prices. Reverse singular transfers and split jumps have nonpositive price pairing jumps, exactly as in the original inequality; any zero duration retains these jumps. Let z increase to (1-lambda)^3/C(S). We obtain
`1+A_seed <= log C(S)-3 log(1-lambda)-beta log lambda`.
For beta>0 the optimum lambda=beta/(3+beta) gives Phi(3,beta). For beta=0 send lambda down to zero. This proves result 1. No bound on how many different seed coordinates are used enters the argument.

## 2. Localize each coarsest cluster without duplicating boundary events

Consider a normalized plan on S. Its coarsest private roots partition the initial fine roots into consecutive clusters G. Every overlap between two such clusters is permanently dead, because it survives to the coarsest frontier with zero initial backward degree. Thus no degree is ever transferred across these overlaps. The only intercluster interaction in the reverse equations is the *one unit generated in the neighboring private* by a source event next to a cluster boundary.

For each G let r_G(s)=sum_{h in G} f_h(s), alpha_G=int r_G, and beta_G be total degree generated inside G by source types outside G. An active private is assigned to its unique coarsest ancestor cluster. We have sum alpha_G=1 and sum beta_G=B, counting a source with two external neighbors twice. No external mass is generated in an internal overlap except by its allowed reverse split allocation. Every imported degree is generated in a private of G and remains in G.

Form a local scaffold S_G on |G|+2 fine roots by adding one dummy outer root on each side of G. All actual contractions inside G are retained in their original order, with these dummy roots untouched. Its coarsest frontier has three roots, with the original cluster as center. A global outer root lying in G has zero source frequency; it need not become a positive-frequency type merely because a dummy is attached. Copy all global source frequencies inside G and their internal overlap channel measures; the copied boundary events generate harmless extra degree in dummies rather than sending transfer across a dead overlap. Copy no source frequencies outside G.

Preload beta_G into the original coarsest central private. To see that the new local degrees can dominate the original ones at every active private in G, tag each imported unit at its original time of generation and its original recipient. Before that time, keep its preloaded copy in the unique current ancestor private of that recipient. At each reverse split along this path allocate that copy into the unique private child containing the future recipient, until the unit's original generation. At that time the copied tag is already at its recipient, and we thereafter follow the original allocations and transfers for that tag. All other degrees generated by source events inside G follow the original flow. More explicitly, nonnegative linear flows may be disintegrated into tags at their creation, and their allocation fractions split tags in the same proportions; the pre-generation tagged masses have no required outgoing transfers and can always be kept in the ancestor private by the positive Vandermonde split map. The original flows after generation are copied without change, including singular channel masses. The only added stock before generation is nonnegative private degree. Thus every original marker degree is dominated. Dead external overlaps remain dead, and the dummies can only receive the copied ordinary unit generation. The local action in the global time parametrization is therefore at least the contribution A_G of the original types in G. The construction avoids counting outside events as local neutral events.

If alpha_G=0, A_G=0 and the cluster may be omitted. For alpha=alpha_G>0 reparametrize local neutral time by t=(1/alpha)int_0^s r_G(v)dv; divide all degree stocks and channel masses by alpha. Then f^loc_h=f_h/r_G where r_G>0, with sum local frequencies 1, and the seed total is beta_G/alpha. Retain the order of zero-time transfers and splits when intervals collapse. On sets where r_G=0 all channel composition entropies are zero; pushing their measures through the time change does not lose any positive action there. On r_G>0 the absolutely continuous part transforms by the usual change of density. Homogeneity of Phi gives exactly the scaling of the copied ac entropy. Possible collapsed singular masses have nonnegative entropy contribution (and no negative effect on marker domination). The marker logarithm gives
`alpha A_loc >= A_G + int r_G log(r_G/alpha)`.
The extra integral is nonnegative by Jensen on the original unit-time domain. Thus the seed inequality on S_G gives
`A_G <= alpha(log C_(|G|+2)-1)+Phi(3 alpha,beta_G)`.
Use monotonicity of C_m, sum over G and use homogeneous concavity of Phi:
`1+A <= log C_(M+2) + sum Phi(3 alpha_G,beta_G) <= log C_(M+2)+Phi(3,B)`.
Terms with alpha=0 can be included by continuity even if beta>0. This proves the first assertion of result 2.

## 3. Dead-interface frequency and the explicit bounded-cluster error

Apply the smooth ratio proof on the binary refinement of S. Exclude the permanently dead overlap channels when taking the log-sum bound for the channel entropy. Their original and adjusted transfer masses are zero, so their entropy contribution is exactly zero, even when f_h>0. The total *live channel frequency mass* is 2-B, because each event has two channels and B counts precisely those whose other root belongs to a different coarsest cluster. Any further channels with zero flow only improve the estimate. The smooth marker bound remains int log(9s)=log 9-1.

Redistribute any terminal internal-overlap mass to a descendant fine private leaf, as in the smooth charge proof. In a coarsest cluster of at most M leaves the sum of binary split entropies is at most its total redistributed terminal mass times log M. Summing over the disjoint clusters gives adjusted transfer mass at most 3 log M. Homogeneous concavity of Phi, now using live channel frequency 2-B, gives
`1+A <= log 9+Phi(2-B,3 log M)`.
This is the second assertion of result 2. For M=1 there are no live transfers, and Phi(x,0)=0.

Let C=exp(1+A). With Y=2+3 log M, the elementary inequality
`Phi(x,y) <= x(1+log((x+y)/x))`
for x>0 and its x=0 limit show
`log C <= log 9+2+1/e+(2-B)log Y`
since -x log x<=1/e. If C>=C_(M+2), rearrange to get B<=b_M as displayed above. If the bound before clipping is negative, such a plan cannot exist. Phi(3,B) increases in B. Combining with result 2 gives the asserted D_M upper for every plan; plans below C_(M+2) satisfy it trivially. For the lower, *every* skeleton on M+2 roots has maximum coarsest cluster <=M, as its two boundary roots are never swallowed. This gives D_M>=C_(M+2) even if the optimizing skeleton does not merge all its interior roots.

By A121, C_(M+2)=(Gamma+o(1))log^2(M+2), with Gamma finite positive. The numerator in b_M is O(1), so b_M=O(1/log log M). The elementary inequality Phi(3,b)<=b(1+log(1+3/b)) gives Phi(3,b_M)=O(log log log M/log log M). This proves result 3, with the exact finite-size bound separate from the asymptotic notation. A computable finite lower certificate for C_(M+2) suffices to calculate a conservative b_M; no effective convergence of the A121 limit is invoked in the finite formula.

## 4. Square-root gluing through an actual chronological cut

Let S_1 be the fine-to-cut prefix and S_2 the cut-to-coarse suffix. Take any forward calendar of total z, with prefix duration t_1 and suffix duration t_2. First prove the weighted version with w positive. Use abbreviations C_1=C(S_1,w), C_2=C(S_2,W).

If 0<lambda<1 and
`C_1 t_1 < (1-lambda)^3,   C_2 t_2 < lambda^3`,
strict exact duality supplies prefix prices a^1,b^1 for the calendar scaled by (1-lambda)^(-3) and suffix prices a^2,b^2 for its calendar scaled by lambda^(-3). In the prefix, give every private root i the fixed reserve A_i=a^2_j(0), where j is its cut ancestor. Each swallowed internal overlap in S_1 has the same reserve as its containing cut cluster. For cut-surviving overlaps use their suffix exponent B_e=b^2_e (zero if globally dead). All cut roots and reserves are defined from the skeleton, not the plan.

Define initial fine exponents and live overlap exponents for the whole skeleton by
* private a_i(0) = (1-lambda)a^1_i(0)+lambda A_i;
* overlap swallowed in prefix: b_e=(1-lambda)b^1_e+lambda A_e;
* overlap surviving prefix: b_e=lambda B_e.

The last expression is zero for globally dead overlaps. By pushforward of w and the weighted budgets for both certificates, their initial weighted sum is <=(1-lambda)+lambda=1. Within the prefix let the reference private exponent be (1-lambda)a^1_i(t/(1-lambda)^3)+lambda A_i at every surviving or newly merged root. Neighbor gaps at an internal edge equal the scaled prefix gaps. At a cut-surviving edge the reference gap is
`(1-lambda)a^1_neighbor + lambda(A_neighbor-B_e) >= (1-lambda)a^1_neighbor`,
since the suffix initial certificate has B_e<=its adjacent reserves, and that edge is dead for the standalone prefix. This comparison holds throughout, because each current private neighbor has that same cut ancestor. The shifted reference is a lower solution of the true cooperative ODE. At every prefix contraction, all swallowed components have identical reserve, so taking their minimum preserves the reference inequality; carried overlaps obey the same margins. Therefore actual a at the cut is at least lambda a^2(0). From the cut onward the scaled suffix path lambda a^2(t/lambda^3) is a lower solution (indeed a solution), with the prescribed overlap exponents. Comparison and minimum merges give a regular feasible certificate for the whole calendar. Boundary roots and zero-duration epochs obey the same argument; strict positivity of a and positive-epoch margins follow from the regular individual certificates.

In the unweighted case the same construction takes all A_i=1, initial a^1=1, so initial a_i=1 and all overlap exponents <=1; no weighted budget is needed. The comparison proof is unchanged.

A lambda with the two strict time inequalities exists whenever
`(C_1 t_1)^(1/3)+(C_2 t_2)^(1/3)<1`.
By Holder,
`(C_1 t_1)^(1/3)+(C_2 t_2)^(1/3) <= z^(1/3)(sqrt C_1+sqrt C_2)^(2/3)`.
For clarity this is Holder with exponents 3 and 3/2 on t_i^(1/3) and C_i^(1/3), and its bound is attained for t_i proportional to sqrt C_i. Hence *every* calendar of total z<(sqrt C_1+sqrt C_2)^(-2) is feasible. By the exact reciprocal characterization of C(S,w), or C(S) respectively, this proves result 4. Repetition and the D_M bound prove the stated K-layer consequence. No interchange of a growing-cap variational limit was used.

## Remaining precise problem

The finite local bound resolves the difficulty of arbitrarily many **parallel bounded clusters**; the chronological gluing theorem resolves concatenation of actual cuts, even for the KL-weighted rates. They do not prove that every nearly optimal unrestricted skeleton admits an entropy-efficient sequence of such cuts. The serial comb illustrates why merely selecting frontiers by total root count gives no uniform local cluster bound, and cutting each time one cluster reaches M can cost order m/M layers. A valid next step is a truly asynchronous decomposition whose cost is controlled by root-count logarithms or terminal-weight entropy, or a proof that such comb/interleaved configurations cannot contribute at the sharp log-square coefficient. This is a new bounded remaining obstruction, not a restatement of the fixed-m dual problem.

No independent reviewer has yet signed these new arguments. The mathematical claims use the pinned author-level exact price theorem and tag construction and are conditional on them; no additional original problem count is claimed.
