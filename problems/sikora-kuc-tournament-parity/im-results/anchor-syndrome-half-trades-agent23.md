# Anchor syndromes, synchronized half-trades, and affine count smoothing

Agent 23, issue #5081, 2026-12-14. Author-level partial theorem, not a resolution of Conjecture 9.1.

## 1. Statement

Let p be atomless, s a deterministic tournament kernel, m odd, c=(m-1)/2 mod 2, E_m the event that m iid labels all have incoming parity c, and nu their law conditional on E_m. Suppose its first two ordered marginals are bounded by L1 p and L2 p^2, with fixed L1,L2. Write b_m=2^m Pr(E_m).

Independently of the actual sample, choose disjoint measurable cores M_i with delta <= m p(M_i) <= A, and a reference orientation constant on each cross pair M_i x M_j, i != j. The symmetric cross-defect set H consists of oriented pairs between distinct cores where s differs from the reference, with p^2(H)<=R/m for fixed delta,A,R. There may be arbitrary variation within cores or between cores and the residual. In particular R need not be small. Independent reference randomness is allowed, with these bounds uniform.

Given a successful actual sample T=(z_1,...,z_m), call two additional labels x,y in a core a **half-trade** if in T union {x,y}, both new labels have incoming parity c (the old labels need not still have parity c). Its toggle vector v(x,y) in F2^m records, for each old label, the XOR of the two new incoming-edge indicators at that label. Since the old sample succeeds, a zero sum of toggle vectors restores all its parities. Every half-trade has odd-weight v: the sum of incoming parities at x,y is zero, their mutual edge contributes one, so the cross-edge parity into them, equivalently out of them, is one.

Consider either of the following fixed-parameter hypotheses.

**(A) Synchronized pair packing.** There is an expected packing of at least beta*m disjoint pairs of distinct cores. Conditional on T and the reference, each chosen pair has probability at least gamma that two independently sampled labels from each normalized core form two half-trades with identical toggle vector and no H cross edges between the two new pairs. The packing and eligibility can depend on T.

**(B) Low-rank half-trade packing.** There is an expected packing of at least beta*m individual cores, each having conditional probability at least gamma of a half-trade whose toggle vector belongs to a common subspace U(T,reference) of F2^m. Suppose dim U=o(m) uniformly (more generally, sufficiently small fixed linear dimension, depending on the parameters). The subspace need not be known to the eventual hidden-membership observer.

Then b_m=O(1) with a constant depending only on the fixed parameters (and, in (B), a threshold after which the rank bound is sufficiently small). The same statement holds if the required two labels in each chosen core are sampled from specified subcells of mass at least tau/m, using gamma times (tau/A)^4 in (A), or gamma times (tau/A)^2 in (B).

More generally the proof gives a direct criterion on the actually revealed candidate pools: a linear number of synchronized count switches, or linear positive affine rank surplus, with positive probability under N=m,E_m, suffices. This is complementary to [bounded cross-core trade smoothing](two-core-parity-trade-agent23.md). Here even **zero cross-defect** between the participating cores is permitted and the switches instead cancel toward the sampled anchors. No local all-even 5-set or complete reciprocal completion cell is required.

## 2. A new weighted hidden-membership law

Use the rate-m Poisson sample with count N, target c held fixed for all N, and weight W=2^N 1_(E_N(c)). The entire unary parity identity gives E W<=sqrt(2) (see A46, unary-resonance-shared-exception-agent46.md). Also

    E[W 1_(N=m)]=b_m Pr(Pois(m)=m).

Independently mark each actual label in a selected core free with probability 1/2. For each core add a potential ghost Poisson process of intensity m p restricted to that core: **twice the free actual intensity**. Activate each core independently with probability theta in (0,1). In inactive cores ignore free marks and ghosts. In active cores hide the actual/ghost membership of the union of free actual labels and ghosts. The observer sees the reference, activation, all fixed actual labels, unmarked candidate pools and all arcs, but not membership in the candidate pools.

Poisson splitting and superposition, conditional on the independent reference, make these hidden bits independent Bernoulli(1/3). Hence for a pool of k candidates and any membership assignment of size h,

    2^h (1/3)^h (2/3)^(k-h) = (2/3)^k.

Under W, after any reveals, surviving feasible assignments of the remaining bits are **uniform** (where all still hidden bits arise from these same pools). This exact cancellation is the reason for the 2:1 ghost/free-actual rate. A 1:1 rate gives biased weights and does not justify uniform affine-code concentration.

First reveal only the geometry. Draw the active-core defect graph, an edge meaning at least one H cross edge between their candidates. Consider isolated active cores with exactly two candidates. Reveal each of their count parities, and reveal all membership outside these isolated two-candidate pools. Each such pool's two candidates see contributions from every other such pool that depend only on its revealed count parity: cross arcs are constant, since there is no H edge. Contributions from all already fixed labels are known.

A pool is switchable if its revealed parity is even and both candidates meet target c when both are selected, with the other pool contributions determined as above. The only possible membership states of a switchable pool are empty and both. This test is a function of revealed data, not of its remaining membership. Reveal all membership in nonswitchable pools. Denote by F the resulting list of fixed actual labels, and by n the number of switchable pools. It is at most m/delta. The switch bit X_i selects both candidates or none. Each switchable pair has even size, so its contribution to candidates of every other switchable pool is zero mod 2 regardless of X_i. All its own constraints therefore remain satisfied whenever it is selected.

For the constraints at F, let v_i be the XOR of the two incoming-edge indicators at each fixed label, a vector of F2^|F|. The constraints at F are exactly

    V X=t,  where V=[v_1 ... v_n],

and t is determined by the fixed-label tournament and target. Thus, whenever the conditioned W mass is positive, the remaining switch word is uniform on the nonempty affine solution space. The total actual count is

    N=|F|+2 wt(X).

Importantly this argument never reveals the whole actual successful sample to determine the candidate geometry. The sample T will be used only in estimating the probability of useful revealed data under N=m,E_m.

## 3. Two ways to de-Poissonize

### 3.1. Equal profile columns

Using independent auxiliary randomness after the above reveals, group columns by their exact vector v_i and choose a uniform matching within each group (one uniformly unmatched column if its size is odd). Reveal the XOR of the two bits in every matched pair, and reveal all unmatched bits. Fixed-label parity contributions of the matched pairs now depend only on the revealed XOR. The conditional W-law is a product over matched pairs, each uniform over its two compatible assignments. XOR zero gives 00 or 11 and an independent fair count increment of four; XOR one gives 01 or 10 and a fixed count of two. Hence if at least kappa*m matched pairs have XOR zero, every total-count atom is O_kappa(m^(-1/2)), by the central binomial bound. The event that there are that many XOR-zero pairs is measurable at this reveal stage.

### 3.2. Rank surplus

Before any matching, take a subset J maximizing |J|-2 rank(V_J) using only the revealed matrix, with deterministic tie-breaking. Reveal all switch bits outside J. The remaining law under W is uniform on a nonempty affine solution space of dimension |J|-rank(V_J) in |J| coordinates. If |J|-2 rank(V_J)>=kappa*m then its weight atoms, hence the total-count atoms, are O_kappa(m^(-1/2)) by the affine-code bound of A116 ([affine-code-smoothing-agent116.md](affine-code-smoothing-agent116.md), Theorem 1).

For clarity the bound follows by shortening a dual code D of dimension r at a coordinate subset S maximizing 2 dim(D[S])-|S|. The conditional remaining dual D' satisfies dim(D'[J])<=|J|/2 for every coordinate subset J; this is precisely the two disjoint information-set condition by vector-matroid base packing. With disjoint information sets of size rank D', Fourier expansion of the uniform affine-code weight characteristic function and Cauchy-Schwarz bound its modulus by max(|cos(t/2)|,|sin(t/2)|)^(n-2r). Integration gives O(1/sqrt(n-2r+1)), uniformly over affine translates. A116 supplies the full elementary proof including the base-packing step; only the positive-surplus version is used here. One cannot replace rank surplus by merely large nullity (a product of complementary pairs can have constant weight).

In either case, suppose the good revealed-data event G has probability at least eta>0 under N=m,E_m (including reference and auxiliary randomness). Since E W<=sqrt(2),

    E[W 1_(N=m) 1_G] <= C E W / sqrt(m),
    b_m Pr(Pois(m)=m) Pr(G|N=m,E_m) <= C sqrt(2)/sqrt(m).

Stirling gives the asserted uniform bound. No claim is made about the unconditioned probability of G.

## 4. Potential graph, degree truncation, and activation

Temporarily condition on N=m,E_m, so the actual sample is T with law nu. Pregenerate all free marks and all potential ghosts before activation. In the potential defect graph on all selected cores, the expected edge count is at most C_D m, where

    C_D=(R/2)(L2+2 L1+1).

Indeed the expected number of cross-defect pairs of actual labels is at most (m)_2 L2 p^2(H)/2; actual-ghost pairs at most m^2 L1 p^2(H); ghost-ghost pairs at most m^2 p^2(H)/2. Ignoring the free marks only increases the count. The same bound holds averaged over the independent reference. In particular there are at most 2 C_D m/D expected cores of potential degree greater than D.

For any collection of disjoint preliminary groups of size at most two with internal H-free candidate pairs, drop groups touching a degree>D vertex. This loses at most 2 C_D m/D groups in expectation. Conditional on the entire potential experiment, activate both cores of a surviving pair and deactivate all their potential exterior neighbors: probability at least theta^2(1-theta)^(2D). For a singleton the bound theta(1-theta)^D holds. The desired cores become isolated in the active defect graph. This is valid for arbitrary fixed R, and is why a small-defect-coefficient restriction is unnecessary.

## 5. Proof under (A)

From the packing discard pairs with a core containing more than B0 actual labels. There are at most m/B0 such pairs. Choose B0>=2/beta. In each remaining pair demand all actual labels in the two cores have been marked fixed, and each core has exactly two ghosts, forming the required synchronized half-trades. Each of these preliminary pair events has conditional probability at least

    q0=2^(-2B0) exp(-2A) delta^4 gamma/4 >0.

The conditional Poisson factor is exp(-mp(M_i)) (mp(M_i))^2/2 per core. The two ghost pairs have no H cross edges by hypothesis. Thus the expected number of preliminary pairs is at least q0 beta*m/2. Taking D sufficiently large and applying Section 4, the expected number of surviving activated preliminary pairs is at least c0*m for some c0>0. They are disjoint, isolated two-candidate pools, each has actual membership empty, and each is switchable: both ghosts met their parity in T with their own pair, with no change from any other switchable pool (even counts). Their toggle vectors toward F are restrictions of the original vectors toward T, which were identical for the two partners. All actual labels of the two cores are fixed, and any actual free label in another active core has constant cross orientation to these isolated pairs, so its toggle contribution is zero. In particular no equality of profile vectors depends on membership of any remaining switch.

The observer's uniform matching within profile groups need not reproduce the preliminary packing. To show many XOR-zero pairs nevertheless, condition on the revealed data and also, for this probability estimate only, the actual successful sample and the preliminary pair designation. In a group of n_v switchable columns, let k_v be the number of endpoints belonging to surviving preliminary pairs. Then k_v is even, and all these bits are zero. The expected number of uniform-matching edges joining two of these endpoints is at least binom(k_v,2)/n_v >= k_v^2/(4 n_v) if k_v>=2 (zero otherwise). Since total n<=m/delta, Cauchy-Schwarz gives an expected total at least delta*K^2/(4m), where K=sum k_v. Averaging and Jensen, E K>=2c0*m implies a linear expected number of matched XOR-zero pairs. That number is bounded by m/(2 delta), so with fixed positive probability it is at least a fixed positive multiple of m. Section 3.1 completes the proof.

## 6. Proof under (B)

Apply the same preliminary procedure to each chosen core, demanding all actual labels fixed and exactly two ghosts forming a half-trade with v in U. After discarding high actual occupancy and high potential graph degree, expected surviving isolated preliminary cores is at least c1*m. They are switchable by the preceding argument. Their revealed profile columns are restrictions of vectors in U to the fixed actual labels F, hence have rank at most dim U, even though F itself may depend on the conditioning. With positive probability there are at least c1*m/2 such columns (their count is bounded by m/delta). For dim U<=c1*m/8, their subset has surplus at least c1*m/4. The maximum-surplus subset chosen by the observer therefore has at least this surplus. Section 3.2 applies. This proves the claimed sufficiently small linear-rank version as well as uniform o(m).

## 7. A useful special case: one-anchor profiles and the obstruction to divergent sequences

Let q_i(j) be the conditional probability of a half-trade in M_i with toggle vector e_j. In an internally transitive core ordered by increasing rank, if u(x) is the unary incoming parity required after T's contribution, a pair x<y is a half-trade exactly when u(x)=0,u(y)=1. Its toggle is the XOR of the two profiles toward T. For a common completion subcell containing an actual root z_j, all labels have the same profile to T minus z_j. If the root lies in the interior of a transitive interval, one ghost before and one after it give a half-trade with toggle e_j (the profile differs at z_j). This private profile alone does not yield a synchronized pair.

Suppose two cores' sampled pairs have q_i(j),q_l(j)>=gamma and the four-ghost cross-defect probability is at most gamma^2/2; then their synchronized probability is at least gamma^2/2. The expected number of defective ghost-pair cross configurations across all cores is O(m): explicitly, for normalized core draws, summing the probabilities of an H cross edge over core pairs is at most 2 R m/delta^2 by a union bound over the four pairs. Thus the above packing theorem can be used after removing pairs with incompatible cross-profile geometry; it does not assert such edges are automatically sparse within any chosen matching. In the exactly H-free case a direct consequence is especially simple. If at least alpha*m cores each have at least K distinct one-anchor toggles with probability >=gamma and alpha K>1, greedily match two cores sharing an anchor and remove them. In the unmatched family the sets of such anchors are disjoint, so it has at most m/K cores. The matching size is at least (alpha-1/K)m/2, and (A) applies. With random T, the same lower bound on packing in expectation suffices.

Consequently any divergent bounded-tilt frequent-completion sequence must avoid the linear packing in (A) and the visible surplus criterion in Section 3.2. In particular either half-trades are rare, or their anchor syndromes must consume substantial rank and avoid synchronized cancellations. This narrows the residual branch, but does not yet show that the row-geometry obstruction of A31 forces enough such trades. Private distinct anchor profiles, or affine spaces of zero/negative surplus with concentrated weight, remain genuine obstacles. There is no inference of a uniform bound for all natural-scale approximate modules.

Dependencies: A46 unary Poisson identity and reciprocal completion framework, A31 root-profile theorem, A116 affine code concentration, and A23 preceding bounded cross-core parity trade proof. Exact finite checks in AnchorSyndrome23.lean and check_anchor_syndrome23.py are supplementary; the analytic argument above is the proof. Independent review outstanding. No original verified count change.
