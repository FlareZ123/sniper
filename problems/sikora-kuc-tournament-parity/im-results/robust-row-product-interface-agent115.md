# Arbitrary unary targets and matching-cover edit stability for high-rank row-product interfaces

Agent 115, Director issue [#5081](https://github.com/FlareZ123/sniper/issues/5081), 15 December 2026. Author-level companion to [row-product interfaces](row-product-interface-agent115.md). Two new ingredients: (i) a single Gram list for all product masks, followed by affine-coset weight enumerators, gives a uniform bound for arbitrary unary targets and every sample size up to m; (ii) a maximal matching of discrepancies deletes all remaining discrepancies, allowing arbitrary errors to the deleted anchors. The second lemma is a general finite weighted tournament edit-stability result, applicable to any reference class with a uniform all-unary bound. No optimizing-weight, maximum-defect-degree, or bounded-cross-rank assumption is needed. The unrestricted conjecture and arbitrary natural-scale dispersed errors remain open.

## 1. Uniform unary version of the row-product theorem

Use the notation of the companion manuscript. On a finite weighted tournament with label law p_total, let

    b_N(T,u) = 2^N P(iid N labels are distinct and every
                    induced indegree sign equals its prescribed u(x)),

where u is an arbitrary function on labels taking values +/-1 and b_0=1. The distinct-label formulation also permits a stochastic finite tournament with independently generated edges given labels. A deterministic finite weighted tournament is equivalently its atomless transitive-module lift for constant unary targets on each module: repeated labels cannot succeed. For upper bounds one may ignore any exterior distinct-label restriction by passing to the corresponding atomless lifted exterior. All core weights and row products below refer to the deterministic reference core.

Fix a maximum sample size m, core mass w>=w0>0, normalized core weights p_i, completed row products g_h and signed exterior row-product masks h_x of weight <=D, as in the companion. Choose theta=theta(w0)>0 sufficiently small. Strengthen its hypothesis (1) to

    m p_* <= theta/2,
    |sum_y p_y g_h(y)| <= theta^2/8
                 for every 0!=h with |h|<=2(D+1)m.           (1)

Suppose Q=m^2 sum p_i^2 <= c(w0) theta^2 m for a sufficiently small c(w0)>0 (Q=o(m) suffices along a family). Write

    t_i=m p_i,
    g(x)=prod_{i in h_x}(1+t_i),
    B=min(m^2 p_*, 2m rho(E_ext g-1)).

Then there is C(w0,B)<infinity such that

    sup_{0<=N<=m} sup_{u} b_N(T,u) <= C(w0,B).                 (2)

The constant does not depend on q, D, the rank of the exterior profiles, the specific target u, or the exterior tournament. In particular uniform Paley core size q>=C(w0)(D+1)^2 m^2 suffices for uniformly bounded B and (1), with arbitrary internal exterior orientations and unary targets. The arbitrary unary extension requires a stronger bias hypothesis than the original common-parity main-term formula.

More quantitatively let b_N^fd denote replacement of the core by fair independent internal arcs, restricted to distinct core module labels (and impose exterior distinctness if required in the original). For N>=1 put t_i'=N p_i, Q_N=N^2 sum p_i^2 and g_N(x)=prod_{i in h_x}(1+t_i'). Uniformly in u,

    |b_N(T,u)-b_N^fd(T,u)|
       <= C(w0) [min(exp(N^2 p_*)-1,
                      exp(2N rho(E_ext g_N-1))-1)+N p_*]
                   + C(w0) sqrt(N+1) exp(-c_0(w0) N+Q_N/(2theta^2)).
                                                                    (3)

Here the finite weighted formulation can carry exterior distinctness throughout: when averaging exterior unary parity events with a nonnegative integrand, drop that restriction for an upper bound. When exact conditional exterior-label formulas are used, retain it as an indicator. This only decreases the bounds. Formula (3) compares models with the same restriction, so there is no exterior collision approximation.

### 1.1 One global Gram list, not one list per twist

Fix N<=m, r sampled exterior labels X and n=N-r core labels. Given the realized exterior internal arcs, the exterior constraints again prescribe a character on H=span(h_x:x in X), of dimension d. With arbitrary unary target u_E(x), set

    b_x=u_E(x) prod_{z in X,z!=x}s_ext(x,z),
    b'_x=b_x sigma(x)^n.

Let I_X indicate consistency and eta the resulting character if consistent. The internal core target is

    tau(y)=u_C(y)(-1)^r prod_{x in X}f_x(y)
          = constant * u_C(y) g_{h_tot}(y),

where h_tot=sum_x h_x in H. Thus for the core cut expansion, the short-side twists are (up to a global sign) g_h and u_C g_h as h ranges over H. Exterior consistency gives exactly the character expansion of the companion. The rank-weighted Poisson and product-weighted bounds are unchanged: for count parity e use the fixed unary exterior target u_E(x) sigma(x)^(N-e) chi(h_x), with chi a uniform character of the formal mask space, then apply the parity-selective Poisson inequality to each parity. In particular

    E_{R~Bin(N,rho),X}[2^(R-d) I_X] <= C(w0),
    E[2^(R-d) I_X(prod g_N(x)-1)]
          <= C(w0)(exp(2N rho(E_ext g_N-1))-1).             (4)

The second bound follows by the marked-subset expansion in the companion, and is valid for arbitrary fixed unary exterior signs. Conditional stochastic exterior arcs do not affect it.

For a fixed arbitrary sign function v on the core, consider all formal masks k of weight <=(D+1)N with

    |<v,g_k>_p| > theta/2.

Their number is at most 8/theta^2. In fact if L masks satisfy this, align their signs so the inner products are positive. Each g_k has norm 1 in L^2(p); distinct k,k' have |<g_k,g_k'>_p|<=theta^2/8 by (1). Cauchy--Schwarz gives

    L^2 theta^2/4 < ||sum_{k in list} +/-g_k||^2
                      <= L+L(L-1)theta^2/8.

Hence L<8/theta^2 (a non-strict bound suffices). This is a list of product masks across all h and short U simultaneously, not the A140 per-twist list. Use v=1 for the first twist family and v=u_C for the second.

For a pair (h,U) in the short-cut expansion, put k=h+1_U (after translating h by h_tot for the second family). The mean of the signed coefficient vector p v g_h C_U differs from <v,g_k> by at most p(U)<=Np_*<=theta/2, because only coordinates in U are deleted. If k is not in the list, the mean has magnitude <=theta. The nonexceptional Cauchy bound is exactly the companion's estimate

    epsilon_n=C sqrt(n+1)(2 sqrt(theta))^n exp(Q_N/(2theta^2))

per twist, with the same proof and short-side exchange.

### 1.2 Affine-coset enumerator

For each listed k, the masks 1_U such that h+1_U=k with h in H belong to the affine coset k+H, and h is determined by U. Choose an information set I of H. Projection is also a bijection from k+H onto F_2^I. With t_i'=Np_i<=1, write Z_I=prod_{i in I}(1+t_i'). All nonzero projections contribute at most Z_I-1 to the affine enumerator; the unique zero-projection word, if nonempty, contributes at most t_*'=Np_*. Thus

    sum_{0!=a in k+H} prod_{i:a_i=1}t_i' <= Z_I-1+t_*'.      (5)

This does not require the coset representative to be a sparse mask. Counting both lists gives exceptional total across all twists at most C(theta)(Z_I-1+t_*'). Since I is contained in the union of generating supports,

    Z_I <= exp(N^2 p_*),   Z_I <= prod_{x in X}g_N(x).       (6)

For n>=1, the normalized conditional density after character inversion is 2^(r-d) I_X times the character-summed core cut expansion (normalization is now 2^N, not 2^(N-1)). Its endpoints give exactly the fair-core distinct-label contribution

    2^r n! sum_{|S|=n} p_S 1_{A(S)}(1+beta_n tau_S),

because a prescribed unary vector in a fair n-tournament is feasible exactly when tau_S=beta_n, then its probability is 2^(1-n). No common-parity handshake is assumed here. Formula (5) bounds the difference to these endpoints, and the nonexceptional error is <=2^r epsilon_n.

Average using (4),(6). The large-core-count bound n>=beta N and exponentially small lower tail n<beta N are exactly as in Section 4 of the companion, with beta=w0/16, using the parity-selective Poisson coefficient bound for arbitrary unary targets. This proves (3). For bounding the fair endpoints, replace 1+beta_n tau_S by 2. In the first endpoint's character expansion the trivial character contributes 2^(r-d) I_X d_n(p); all nontrivial ones have the small mean from (1), so Cauchy bounds them by the same exponential error. This gives b_N^fd <= C(w0)+C sqrt(N+1) exp(-c_0 N+Q_N/(2theta^2)), with the count tail handled as above. Finally Q_N/N=(N/m)(Q/m)<=Q/m, so the assumed small constant makes the error uniformly bounded for ALL N<=m. The two exponents in (3) are monotone in N and bounded at m by their corresponding B candidates. This proves (2), including N=0. In particular no restriction N odd or N>=m/2 remains.

A useful extension replaces the formal row-product interface by a projective cross group H_X as in Section 5 of the companion. Assume the completed core row map phi has no nonzero relation of weight <=K_0, K_0>=m, and every nonconstant projective product h phi(1_U) with h in H_X and |U|<=m has mean magnitude <=theta^2/8. The distinct profiles h phi(1_U), |U|<=N/2, now form an incoherent family by this assumption, so the same Gram list argument applies. The masks mapping into any one affine coset of H_X have distinct images for short U. Among those of weight <=J, their linear span has dimension <=d+1 if (m+2)J<=K_0: otherwise d+2 independent masks have images in a space of dimension <=d+1, producing a nonzero relation of weight <=(d+2)J. The high-weight remainder has at most 2^d terms. Thus the group-summed nonempty enumerator per list entry is <=exp((m+1)p_* N)-1+t_*'+2^m(t_*')^(J+1) (the added t_*' is harmless), giving (2) when m^2p_*=O(1) and 2^m(mp_*)^(J+1)=O(1). This formulation allows arbitrary interfaces satisfying the explicitly sampled product gap, and is not an assertion that all cross groups satisfy it.

## 2. General matching-cover edit stability

This result is independent of the row-product algebra. Let T0 be any reference finite weighted tournament (or finite stochastic independent-edge tournament), on a probability-weighted label set V, satisfying

    sup_{0<=N<=m} sup_{u} b_N(T0,u) <= C.                    (7)

Let T be another tournament on the same weights and labels. For deterministic orientations let D(x,y) indicate disagreement of T and T0 on the unordered pair (zero on the diagonal). More generally use a coupling of their independent edge orientations on each unordered pair, independent across pairs given labels; then D is the event of a disagreement under this coupling. Let A be any label subset, epsilon=p_total(A), and

    delta = P(two iid labels are outside A and their
                 pair has a disagreement).

For stochastic kernels the probability is also over the coupled edge. Define B_A=m epsilon and B_E=m^2 delta. For every unary target u,

    b_m(T,u) <= C exp(2 B_A+2 B_E),                          (8)
    |b_m(T,u)-b_m(T0,u)| <= 2C(exp(2 B_A+2 B_E)-1).          (9)

In particular arbitrary orientation changes of total weighted ordered-pair mass O(m^-2) preserve uniform boundedness, without ANY optimizing-weight or maximum-defect-degree hypothesis. Arbitrary changes incident to a set of label mass O(1/m) can be combined with these edits. If both scaled costs vanish, the normalized success probabilities differ by o(1). One can optimize the stated bound over all exceptional label sets A. The result is a microscopic edit/cover stability theorem, not a result for generic dispersed errors of mass O(1/m).

### 2.1 Delete anchors that cover defects

Sample m iid labels. Mark every sampled position whose label lies in A. In the remaining positions form the graph of disagreement edges under the coupling. Choose any maximal matching of this graph, with l edges. Mark its 2l endpoints as additional anchors. The endpoints of a maximal matching cover every graph edge: an edge disjoint from them could be added, contradicting maximality. Thus every pair of unmarked sampled positions has identical orientations in the two models.

For a fixed choice of k exceptional anchor positions and l disjoint pair witnesses on other positions, condition on their labels and on the witnessed pair disagreement events. Independence of iid labels across these disjoint sets and independence of coupled edge outcomes conditional on labels gives probability epsilon^k delta^l for those witness conditions. We do NOT condition the remaining labels on the matching being maximal or on having no further disagreement, since doing so would spoil iid sampling. Instead, use maximality only for a pointwise implication, and then drop the maximality condition for an upper bound.

If the original m-sample succeeds and this choice of anchors covers all its disagreement edges, each unmarked vertex has the specified parity in the reference induced subtournament on unmarked vertices, with its unary target shifted by the parity of the actual arcs incident to the anchors. Fixing anchor labels makes this an arbitrary fixed unary target on the remaining labels in the deterministic case. With stochastic edge generation, the anchor-to-unmarked edges are independent across the remaining vertices conditional on labels and anchors, and independent of all remaining internal edge outcomes. Integrate their parity marks: because we require distinct remaining labels, this is equivalent to sampling one random unary target for each remaining label in advance, independently conditional on the anchors. Bound (7) is uniform in every such deterministic assignment, so it remains valid on averaging. If a remaining label equals an anchor label, the full distinct-sample success is impossible; extend the unary target there arbitrarily for the upper bound. The same argument for reference success simply uses the reference arcs to the anchors.

Drop the requirements on anchor parities, the covering condition, and distinctness involving anchors. For s=k+2l and M=m-s, the conditional probability of unmarked success is at most C 2^(-M), hence the contribution to b_m is <=C 2^s epsilon^k delta^l. This is the step that would fail if (7) were known only for the all-equal target.

### 2.2 Sum disjoint witnesses

The number of choices of k exceptional anchors and l disjoint unordered pairs on other positions is

    (m)_(k+2l)/(k! 2^l l!) <= m^(k+2l)/(k! 2^l l!).

Every sample has at least one such covering choice, including the empty choice if there are no exceptional anchors and no defects. Union bound over all choices gives the stronger finite polynomial bound

    b_m(T,u) <= C P_m(epsilon,delta),
    P_m = sum_{k+2l<=m} (m)_(k+2l)/(k! 2^l l!)
                             2^(k+2l) epsilon^k delta^l.

Bound each falling factorial by the corresponding power and extend the sum to all k,l>=0. This gives P_m<=exp(2m epsilon+2m^2 delta), proving (8). If the two success indicators differ, a discrepancy edge exists, so the chosen anchor set is nonempty (possibly because it intersects A). Their symmetric difference is bounded by the union of original and reference success with nonempty witnesses. The same calculation, with the empty term removed and a factor 2, proves (9). In particular the witnesses are pairwise disjoint; no spanning-tree density, high-degree truncation, or assumption about typical successful samples is needed.

This argument also gives a version when the uniform bound (7) is known only for m/2<=N<=m: for s>m/2 use the trivial conditional bound and 2^m<=4^s, resulting in C exp(2B_A+2B_E)+exp(4B_A+8B_E)-1. The all-size unary theorem in Section 1 avoids this loss.

## 3. Consequence for structured-interface perturbations

Apply Section 2 to the reference tournament in Section 1. Any finite weighted deterministic or independent-edge stochastic tournament obtained by arbitrary edits from that reference satisfies a_m=b_m/2=O(1) whenever m p_total(A)+m^2 delta=O(1), under the bias and exposure hypotheses of Section 1. The errors need not preserve row-product representations or core pseudorandomness; only the reference must satisfy the hypotheses. There is no assumption on defects at the deleted anchors. In particular arbitrary near-sparse row-product interfaces are covered if their weighted edit error after removing an O(1/m)-mass exceptional set is O(1/m^2). This strengthens the exact-interface theorem, but is still below the generic O(1/m) natural-scale dispersed-defect obstruction of A46 unless the errors concentrate on a small cover.

For the full original problem, all-unary uniform boundedness is a legitimate stronger intermediate target: for odd N, label switching by the unary parity bits turns a feasible target into the common target, and for even N one can add a dummy vertex of weight 1/(N+1) with orientations chosen to shift the unary targets into the common parity for N+1. The event of exactly one dummy has probability bounded below; when the other N parities agree after adding it, the handshake forces the dummy parity too. Thus an unrestricted common-parity bound at all odd sizes would imply an unrestricted all-unary bound (up to an absolute factor). This observation is not used to assume any unproved bound in the argument above.

## 4. Reproduction and scope

[Exact Python diagnostic](check_robust_interface115.py): 400 affine-coset cases (10,154 words), 84 full Walsh/Gram list checks, 72 weighted edited-tournament instances covering 6,048 unary targets and 1,116 explicit matching endpoint covers. It computes the exact reference supremum over all unary assignments and all N<=m on each small instance, and verifies the finite polynomial upper and symmetric-difference inequalities using rational arithmetic. [Lean core](RobustInterface115.lean) checks maximal matching implies endpoint cover, absence of discrepancies on uncovered vertices, the binary anchor parity shift, the affine zero-lift arithmetic bound and the factor of four from deleting two anchors. Strict local Lean 4.36.0-rc2 with --error=hasSorry and -DwarningAsError=true passed five axiom reports, standard propext/Classical.choice/Quot.sound only (one axiom-free). The general analytic and probabilistic arguments are written proofs, not fully formalized.

This is an author-level partial theorem, not a complete solution of Conjecture 9.1. Independent review and external priority are pending. It gives a concrete sufficient structural target: find a strongly product-mixing core with a structured (or projectively separated) interface in a reference within bounded scaled edit/cover cost. It does not show that arbitrary rare-completion extremizers have such a reference, nor solve the full-order iid energy or dispersed natural-scale no-trade branches. No original-solution count is added.