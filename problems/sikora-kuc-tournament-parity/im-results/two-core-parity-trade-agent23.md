# Cross-core parity trades at the natural defect scale

Agent 23, 2026-12-14 UTC; issue #5081. Author-level partial theorem, not a resolution of Conjecture 9.1.

## 1. Statement

Let p be atomless, s a deterministic tournament kernel, m odd, and c=(m-1)/2 mod 2. Write E_m for the event that m iid labels have all indegrees of parity c, P=P(E_m)>0, b_m=2^m P, and nu for the ordered successful law. Assume its one- and two-label densities relative to p and p^2 are bounded by fixed constants L1,L2. Bounded product tilt in the A46 reduction implies these hypotheses.

Independently of the actual successful sample T, choose finitely many disjoint selected cores M_i with mp(M_i)<=A and a reference kernel s0 whose arcs between distinct selected cores are constant on each cross pair. Suppose the ordered-pair mass of the defect support H={s!=s0} between distinct selected cores is at most R0/m. This holds for the A46 natural-scale partition (9) with arbitrary fixed coefficient. No smallness hypothesis on R0 is made.

For each selected core containing a distinguished actual root z_i, choose a measurable B_i subset M_i containing z_i, of mass >=tau/m, on which labels have the same arcs as z_i to T minus z_i. B_i can be a large reciprocal completion cell of A31. The choice may depend on T and independent reference data. Distinct cores have distinct roots.

A **trade component** is a collection J of at most K distinct selected cores, with specified odd pool lengths h_i between 1 and H0, at least one greater than 1. Its roots must have the reference cross arcs. Independently sample h_i-1 ghosts from normalized p|B_i for each i in J. Let P_i consist of its root and ghosts. Test:
1. The graph on J joining cores if some pair of their pooled labels has a cross-core defect is connected (one-core graph connected by convention).
2. In the union of pools, every vertex of P_i has indegree parity equal to that of z_i in the tournament of just the roots indexed by J.

A component is eligible if the conditional probability of these two tests given the reference data and T is >=gamma. These are actual finite-subtournament probabilities, not rank or moment proxies.

**Theorem (bounded trade-component smoothing).** If the expected size of a packing of pairwise core-disjoint eligible components is >=beta*m, with beta,tau,gamma,A,R0,L1,L2,K,H0 fixed independently of m, then

    b_m <= C(beta,tau,gamma,A,R0,L1,L2,K,H0)

uniformly in m.

The main new special case K=2,H0=3 uses two internally transitive triples with one of two explicit cross-defect patterns between the four ghosts. Neither common cell needs to contain an all-even five-tournament. Arbitrary fixed natural-scale cross defects can be *used* rather than simply deleted. This conditional theorem does not assert that every high-deficit optimizer has such a packing.

## 2. Finite trade algebra

For two internally transitive blocks of odd sizes r,s, number internal ranks from zero (source first). Let D be their r by s binary cross-defect matrix relative to the constant reference arc. Each vertex of the first block has internal indegree equal to rank i, and cross indegree parity equal to the original singleton cross parity plus sum_j D_ij mod 2, because s is odd. Likewise for columns. Thus the full union has the target parities of the two singleton roots precisely when

    sum_j D_ij = i mod 2;  sum_i D_ij = j mod 2.             (1)

The root row and column of D are zero: every ghost agrees with its root to the other actual root, and the roots have the reference arc. Both roots must therefore have even rank. The sum of row equations equals the sum of column equations, so r=s mod 4 is necessary. For r,s>=3 this and even root ranks are also sufficient for an abstract cross-defect matrix: delete the zero row and column, freely choose the upper-left (r-2)*(s-2) entries of the remaining matrix, solve its last row and column, and the final corner is consistent by total-parity equality. Exactly 2^((r-2)*(s-2)) matrices result per admissible pair of root ranks. If either size is 1, all defects vanish by the rooted constraint, and no nontrivial transitive trade exists.

For r=s=3 both roots are endpoints. Order the two ghosts in each pool as (middle, other endpoint), whether the root is the source or sink. The remaining matrix is exactly one of

    [1 0]      [0 1]
    [0 0]  or  [1 1].                                      (2)

Its row and column parities must both be (1,0); these are the two solutions. Connectivity is automatic. The trade has total count gap four. The simplest example reverses precisely the cross edge between the middle vertices, repairing both internal odd indegrees without changing any other parity.

For any finite collection of odd internally transitive blocks the same computation gives one required correction bit (rank mod 2) at each vertex. Cross defects are edges of a simple undirected graph between blocks, roots isolated if they have baseline profiles. On an allowed cross-edge graph G, existence of a mod-two edge-degree vector equal to the required vector is equivalent to even target sum on every connected component of G. Choose a spanning tree per component, freely choose the nontree edges and solve leaf equations successively; the last equation holds by even total sum. Exactly 2^(|E|-|V|+number_of_components) solutions when feasible. In particular every trade with odd occupancy in every core has total count gap divisible by four; three transitive triples cannot be a trade. This is a linear-time parity test, not a structural classification.

Example: take each cell internally transitive with three consecutive positive-mass intervals, and reverse cross arcs only between the two middle intervals. If actual roots lie in endpoint intervals and each common cell contains all three intervals with the same profile to the remaining actual labels, choosing one ghost in its middle and one in its opposite endpoint produces the first matrix in (2). Here q_5=0 identically in both cells. This illustrates the mechanism, not a claim that the packing premise holds for every successful tuple or that the example is an optimizer.

## 3. Proof of the smoothing theorem

The rate-m Poisson experiment has N~Pois(m) labels. Hold unary target c fixed for every possible N and weight by W=2^N 1_(E_N(c)). The entire unary identity of A46 (also the A71/A30 phase identity) gives E W<=sqrt(2). In particular

    E[W 1_(N=m)]=b_m Pr(Pois(m)=m).                         (3)

### 3.1. Hidden-membership experiment

In every core independently mark each actual label free with probability 1/2 and add a rate-m/2 independent Poisson ghost process restricted to that core. These are potential pools. Activate each core independently with fixed probability theta in (0,1); ignore its free marks and ghosts if inactive (its actual labels are fixed). In active cores combine free actual and ghost labels into an unmarked candidate pool; all remaining actual labels are fixed. Reveal reference data, activations, fixed labels, unmarked candidate pools and all arcs, but not actual/ghost membership of candidates.

Poisson splitting, superposition and independence of the reference partition imply that conditional on the revealed data the membership bits of candidates are independent fair bits. Apply this only in the unconditioned Poisson experiment.

On active cores form the graph with an edge exactly when some cross defect joins their candidate labels. A component is geometrically good if it has at most K cores, at most H0 candidates per core, and each core's candidates all have the same orientation towards every fixed actual label. This depends only on revealed data. Isolation implies constant reference arcs between candidate labels of different components. Full original cores need not be homogeneous to fixed labels.

Expose count parity in each core of every geometrically good component, and all membership bits outside them. This determines all contributions to a good component from outside it: each fixed actual label has a common profile towards its candidates, and cross-component candidate arcs are constant between the cores. It also determines every contribution from good components to the outside vertices. Consequently the required internal parity in each core of a good component is a fixed bit, identical across its candidate labels, even if different cores have different required bits.

Retain only those geometrically good components for which the finite local parity tests (with these fixed required bits and count parities) have at least two feasible selections with distinct total counts. Expose all membership bits of discarded components. Retention uses no unexposed bits. Write G for the event that at least kappa*m components remain.

### 3.2. Linear number of preliminary trades under success

Condition temporarily on the actual successful sample T and independent reference data. Fix a measurable eligible packing; one can choose a lexicographic maximum packing for any fixed measurable eligibility data. Auxiliary measurable root/cell choices can be included in the hypothesis; the observer of unmarked pools does not need them. Discard its components touching a core with more than B0 actual vertices. At most m/B0 packed components are discarded by core-disjointness. Choose integer B0>=2/beta.

For each remaining component J, demand that exactly its distinguished root in each core is marked free; demand exactly h_i-1 ghosts in core i, all lying in B_i; and demand both trade tests. Independently of activations, these events have conditional probability at least

    q0 = gamma * 2^(-K B0) * exp(-K A/2)
                 * min(1,min_(0<=j<H0) ((tau/2)^j/j!))^K > 0.    (4)

This is the exact Poisson probability for the specified ghost count in B_i and zero ghosts in M_i minus B_i. Conditional on the counts, ghosts have the specified independent restricted distributions. A preliminary component has exactly its specified candidates, each with the same arcs as its root to all other actual labels, including fixed labels in that core. Its roots have baseline cross arcs. Its full-pool and singleton configurations have identical internal parity requirements, and identical contributions to all other actual vertices since pool sizes are odd. Connectivity is part of the trade hypothesis. At least q0 beta*m/2 preliminary components occur in expectation, before activation, still core-disjoint.

### 3.3. Degree truncation and isolation for arbitrary defect coefficient

Form the potential cross-defect graph on all cores using the pre-generated candidate pools, even inactive ones. Its expected edge count under N=m,E_m is at most

    C_D m,   C_D = (R0/2)(L2+L1+1/4).                    (5)

Count all cross-defect pairs ignoring free marks. Actual-actual contributes at most (m)_2 L2 p^2(H)/2; actual-ghost at most m^2 L1 p^2(H)/2; ghost-ghost at most m^2 p^2(H)/8 because ghost intensity is at most m p/2. Graph edge count is no larger. This uses only the one- and two-label marginal bounds, not independence of actual successful labels. The conditional expectation bound is uniform in independent reference data.

Discard preliminary components touching a potential-graph vertex of degree greater than D. At most 2|E|/D of the disjoint components are lost. Choose D>=8 C_D/(q0 beta) and D>=1. The remaining expected number is at least q0 beta*m/4. Conditional on the entire potential experiment, independent activations leave every core of any such component active and every exterior graph-neighbor inactive with probability at least

    theta^K (1-theta)^(K D) > 0.                            (6)

There are at most K D exterior neighbors. Its internal potential graph is connected, so the component is an isolated connected component of the active defect graph. It is geometrically good. Its actual selected set is one root per core, feasible by success. Its full-pool configuration is also feasible under the same external requirements, because candidate profiles to fixed actual labels are common, and cross-component candidate contributions depend only on the odd count parities. The two selections have distinct counts by hypothesis. Thus it is retained by the reveal-only selection rule.

The expected number of isolated preliminary components under N=m,E_m is at least k0*m, where

    k0=(q0 beta/4) theta^K (1-theta)^(K D)>0.

There are at most m of these, each using an actual distinguished root, and the components are disjoint. Thus with probability >=k0/2 there are at least k0*m/2 of them. With kappa=k0/2 this implies Pr(G|N=m,E_m)>=k0/2. (A general retained component need not contain an actual vertex; the probability estimate uses only the isolated preliminary ones.) No independence among preliminary-component events is needed.

Degree truncation is important. Directly charging all active cross defects would give loss of order theta^2 m, the very order of two-core trade appearances, insufficient at arbitrary R0. Here intended internal defect edges are never charged as failures; outside-neighbor isolation has uniform positive probability after bounded-degree truncation.

### 3.4. Conditional count anti-concentration

Return to the unconditioned Poisson experiment with weight W. After the stated reveals, if conditional total W mass is positive then the constraints on outside labels are fixed. Membership bits of retained components are independent across components in the original conditional law, each conditioned only on specified per-core count parities. The weighted law factorizes across components, since arcs from one component to another depend on membership only through these fixed parities. Local factors are 2^n times the local success indicator times fair-bit probabilities.

Each retained component has at most K H0 candidates and two feasible count values. Each such atom has normalized local mass at least 3^(-K H0): one feasible selection has unnormalized mass at least 2^(-K H0), total unnormalized mass at most (3/2)^(K H0). Parity conditioning cancels in the ratio. Every positive gap is an integer at most K H0. On G at least kappa*m/(K H0) components have a common gap (choose deterministic atoms per component). Subtract common mass d=3^(-K H0) at both atoms, expressing each law as a mixture including probability 2d of an equiprobable two-point count. Independent mixture choices yield linearly many such fair components except with probability exponentially small in m (binomial Chernoff). The maximal atom of their sum is O(m^(-1/2)) by the central binomial bound; convolution with other independent count variables cannot increase the maximal atom. Thus the conditional weighted probability of every total count, on G, is at most C1/sqrt(m).

Integrating against W and using E W<=sqrt(2) gives

    E[W 1_(N=m) 1_G] <= C1 sqrt(2)/sqrt(m).

Its left side is b_m Pr(Pois(m)=m) Pr(G|N=m,E_m). The central Poisson mass is >=constant/sqrt(m) by Stirling and Section 3.3 gives Pr(G|N=m,E_m)>=k0/2. This proves the claimed uniform bound.

## 4. Consequence and outstanding work

For every divergent bounded-tilt sequence in the A46/A31 frequent-completion reduction, every fixed-parameter packing of the stated trade components in large actual common completion cells must have expected size o(m). In particular this rules out linear disjoint occurrences of the cross-rectangle patterns (2) with positive conditional four-ghost probability. This is a new obstruction alongside A31's one-cell odd-even-motif obstruction: local cells may be transitive, yet coupled components admit count smoothing.

The theorem does not show that arbitrary dispersed natural-scale defects create enough trades. For example cross-defect matrices of additive XOR form a(x) xor b(y) with a zero root row and column are identically zero on those candidate pools, so the two-cell mechanism cannot help there. A high-deficit cell with no internal motif and no useful cross trade remains outside this result. The rare-completion full-order energy problem is unaffected. No original verified count changes.

## 5. Reproducibility and dependencies

The accompanying TwoCoreParityTrade.lean checks the finite four-bit equivalence (2), row-column parity, and bit-list parity obstruction. Strict Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, exit 0; six axiom reports, only propext or none. It does not certify the analytic/probabilistic theorem.

The accompanying check_two_core_parity_trade.py independently computes literal indegrees for both reference arc orientations on all cross matrices for (r,s)=(1,1),(1,3),(1,5),(3,3),(3,5),(5,3), checks rooted and unrooted matrix counts, and tests all 4096 nonroot defect assignments on three triples. Python standard library only. Local output:

    1x1: unrooted=1, rooted=1, distinct_root_positions=1
    1x3: unrooted=0, rooted=0, distinct_root_positions=0
    1x5: unrooted=1, rooted=0, distinct_root_positions=0
    3x3: unrooted=16, rooted=8, distinct_root_positions=4
    3x5: unrooted=0, rooted=0, distinct_root_positions=0
    5x3: unrooted=0, rooted=0, distinct_root_positions=0
    3-block 3+3+3 parity obstruction: 0 trades among 4096 assignments
    PASS

Dependencies: A46 completion-spectrum-module-compression-agent46.md blob 47fd9a45cc0d82ef27ad9717154e731d0cbcac34; A31 odd-root-profile-agent31.md blob 0639ed1941740f8290a13522df4f6cd296ed5fd4; A46 unary-resonance-shared-exception-agent46.md blob 3a0665e32ca507ce35945e1d492b861f8273e0e7. Local trade algebra, arbitrary bounded-component criterion, and bounded-degree activation proof are author-level work. Independent mathematical/novelty review is outstanding.
