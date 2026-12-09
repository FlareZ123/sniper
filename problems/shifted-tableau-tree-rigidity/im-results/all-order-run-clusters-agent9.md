# All-order run-cluster expansion and linear reconstruction for nonresonant profiles

Agent 9, 2026-12-02. Companion to Worley problem 2 and the scalar finite-prefix problem. This is a new analytic reduction for arbitrarily many gaps, not just one-gap shapes. The unrestricted sharp cutoff remains open. Independent review and external novelty assessment are pending.

## 1. Statements

A strict shape is a finite subset S of the positive integers. A move inserts 1 if absent, or shifts an occupied i to an unoccupied i+1. Let a_n(S) count all n-step paths, F_S(t)=sum a_n(S)t^n/n!, and B_S(t) count paths with at most one insertion (birth).

Write the augmented occupied set {0} union S as successive alternating occupied and vacant runs of positive lengths

    d=(d_0,d_1,...,d_{2s}),

starting and ending occupied, followed by infinitely many zeros. Its width w=sum_i d_i-1, and its number of available moves a_1=s+1. The empty strict shape is d=(1).

**Theorem A (exact all-order expansion).** There exist universal formal series K(v), indexed by nonempty finite sequences v of positive lengths up to reversal, and boundary series E(v), indexed by nonempty ordered prefixes, such that

    log F_S = (s+1)(t+t^2/2)
              + sum_{0<=i<=j<=2s} K(d_i,...,d_j)
              + sum_{j=0}^{2s} E(d_0,...,d_j).                 (1)

All series are explicitly defined by local path recurrences below. For a sequence v=(v_1,...,v_m) and N=sum v_i+1, the first nonzero exponential coefficient of K(v) has degree N and equals

    N! [t^N]K(v) = (-1)^m D(0^{v_1}1^{v_2}0^{v_3}...),

where D(b) is the number of permutations of length |b|+1 with descent set exactly the positions of the ones in b. In particular K(a) starts with -t^(a+1)/(a+1)! and K(a,b) with binom(a+b,a)t^(a+b+1)/(a+b+1)!.

E(h) starts in degree 2h+1 with exponential coefficient Cat_h=binom(2h,h)/(h+1). For j>=1, E(h,d_1,...,d_j) starts in degree 2h+sum_{i=1}^j d_i, with sign (-1)^j and strictly positive absolute exponential coefficient. Thus (1) is an exact signed weighted contiguous-subword and rooted-prefix expansion; there are no long-distance terms before their explicit costs.

**Theorem B (first differing path event).** Suppose both profiles d,e have all lengths at least 2, and no length is repeated within either profile. Their lengths need not be comparable, and there is no bound on the number of gaps. Define their vertex sets V (run lengths), unordered edge sets A (adjacent lengths), and root h (first length). If they have unequal numbers of occupied runs, a_1 distinguishes them. Otherwise, let n be the minimum cost of a differing event, using costs d+1 for a vertex d, a+b+1 for an edge {a,b}, and 2h+1 for the root h. Then a_k(d)=a_k(e) for k<n and

    a_n(d)-a_n(e)
      = - sum_{v+1=n} (1_{v in V_d}-1_{v in V_e})
        + sum_{a+b+1=n} binom(a+b,a)(1_{{a,b} in A_d}-1_{{a,b} in A_e})
        + sum_{2h+1=n} Cat_h(1_{h=d_0}-1_{h=e_0}).             (2)

The sums use each distinct vertex and unordered edge once. If (2) is nonzero, this is the exact first separation. Thus the remaining obstruction for distinct-length profiles is an explicit simultaneous signed binomial/Catalan resonance, rather than arbitrary path counts.

**Corollary C (sum-free Sidon class).** Suppose all lengths in both profiles belong to a common set T of integers >=2 such that all singleton values x and all unordered sums x+y (allow x=y) are mutually distinct, and lengths are distinct within each profile. Then the first differing event has no cancellation. For two distinct shapes of maximum width W with at least one gap each, their scalar censuses separate by depth W. If their numbers of occupied runs differ they separate at 1; staircase pairs have the elementary depth u+2 for smaller width u. In particular this gives the conjectured linear upper bound (in fact W for nonstaircases) on a class with arbitrarily many gaps and arbitrarily disparate lengths. An infinite example alphabet is powers of 4 starting with 4.

This is a sufficient condition for an entire pair, not a claim that arbitrary profiles satisfy it. Repeated lengths and resonant first events remain genuine cases to address.

## 2. Connected support and infinite-word local series

Allow bi-infinite binary configurations x, constant at both ends, with finitely many transition labels (i such that x_i != x_{i+1}). Let P_i be the rightward particle move 10 -> 01 at sites i,i+1, zero if impossible. Let U=sum P_i and epsilon evaluate each configuration to 1. Define G_x=epsilon exp(tU)e_x.

These are well-defined coefficientwise. For any fixed degree N, all moves of an N-step path lie within distance N of an initial transition. Equivalently one can pad the finite transition word by N+1 constant sites on each side and impose fixed outer boundaries. Nothing at the padding boundary can participate within N moves. Use independent commuting variables z_i weighting the move operators, with

    H_x(z)=epsilon exp(sum z_i P_i)e_x.

For a monomial whose support is disconnected in the path of labels, set every other variable to zero. Operators on distinct components act on disjoint site sets, so H factors into the component H's. Consequently the coefficient of that monomial in log H is zero. For connected support [a,b], the coefficient depends only on x_a,...,x_{b+1}; if this word is uniform it vanishes. Specializing all z_i=t recovers log G_x.

Let the transitions of a configuration be t_1<...<t_r. For each consecutive cluster t_u,...,t_v, let G(u,v) be the series for the word with just these transitions and the same orientations, constant outside the cluster. Empty transition lists have G=1. Define

    K_{u,v}=log G(u,v)-log G(u+1,v)-log G(u,v-1)+log G(u+1,v-1)

for u<v; for u=v use K_{u,u}=log G(u,u). A direct telescoping sum gives log G(1,r)=sum_{u<=v}K_{u,v}.

The coefficient of K_{u,v} vanishes at degrees <t_v-t_u+1 when u<v. Indeed for any connected support window of length smaller than that span, at least one outer transition is missing. Removing that transition has no effect on a window on its internal side, while windows strictly on its external side are uniform and contribute zero. The four local coefficients cancel in pairs. This also covers a two-transition cluster, with the double deletion giving a uniform word. At degree N=t_v-t_u+1, only the window [t_u,t_v] with each variable appearing once can contribute.

For a squarefree monomial over a contiguous interval, the log coefficient equals the raw H coefficient. In a product of two or more path factors partitioning its labels, some adjacent labels are assigned to different factors. At their shared site the incoming-only factor requires initial vacancy, while the outgoing-only factor requires initial occupation. Hence such a product is zero. The raw coefficient is zero unless the left endpoint is occupied and the right endpoint vacant. In that case the internal bits prescribe the relative orders of neighboring move times: an occupied site requires outgoing before incoming, and a vacant site requires incoming before outgoing. These are precisely a specified descent set for the permutation of the N move times; a valid permutation always exists since the oriented comparison graph is a path. Thus the raw coefficient is D(b)/N!.

Among the four local words of the cluster difference, exactly one has endpoints 1,0; the internal bits stay the same. For m=v-u internal runs, the sign of that term is (-1)^m: with an initial downward transition, remove the last transition iff m is odd; with an initial upward transition remove the first, and also the last iff m is even. This proves the claimed exact leading coefficient. A single run has all internal comparisons equal, hence D=1. Two runs have an ascent block and a descent block, so the extremal element splits the remaining a+b ranks into the two blocks, giving D=binom(a+b,a).

## 3. Orientation independence and reversal at all degrees

Let Q_i be the leftward move 01 -> 10 and D=sum Q_i. For a configuration with constant end bits x_- and x_+, put kappa=x_--x_+. On the space generated by its finite path deviations,

    [D,U]=kappa I,    epsilon U=epsilon D+kappa epsilon.

For the commutator, disjoint bonds commute; neighboring opposite moves either both enter or both leave the common site, so both products are zero. On the same bond Q_i P_i-P_i Q_i is diagonal with value x_i-x_{i+1}; summing telescopes to kappa. The row identity counts 10 minus 01 transitions, also kappa.

It follows coefficientwise that

    epsilon exp(tU) = exp(kappa(t+t^2/2)) epsilon exp(tD).

Indeed [D,exp(tU)]=kappa t exp(tU), so the row derivative of epsilon exp(tU) is that row times D+kappa(t+1)I, with initial row epsilon. Complementing the bits interchanges right and left moves. Hence the log series of a word starting with bit 1 minus that of its complement equals t+t^2/2 if the number of transitions is odd, and zero otherwise.

For a cluster with m>=1 internal runs, the four log differences between orientations are therefore delta_m-delta_(m-2), where delta_j=t+t^2/2 if j is even and zero otherwise; for m=1 the empty-cluster term is zero and the two singleton terms cancel. Thus every nonsingleton transition cluster K_{u,v} is exactly independent of its starting orientation. Translation invariance makes it a function K(v) of the internal run lengths alone. Reflecting the integer line and complementing bits preserves right moves and reverses the internal run lengths; orientation independence proves K(v)=K(reverse v). A single downward transition contributes t+t^2/2, by the same row identity against the reverse-move census of a step configuration (no reverse moves). An upward transition contributes zero.

The at-most-one-birth shifted paths B_S are exactly the rightward paths on the ordinary augmented word {0} union S, empty on all negative sites: the particle at 0 can move into 1 once and can never be replaced. This correspondence also works with a constant occupied infinite right tail. The augmented word has s+1 downward transitions, and the internal lengths between all its successive transitions are exactly d_0,...,d_{2s}. Applying the cluster identity proves

    log B_S=(s+1)(t+t^2/2)+sum_{i<=j}K(d_i,...,d_j).

## 4. Boundary-prefix expansion and leading sign

For an ordered prefix v=(d_0,...,d_j), let S_v be the shifted word matching those runs from virtual site 0, then continuing with the opposite bit forever (zeros for even j, ones for odd j). Paths are well-defined as above. Write T(v)=log F_{S_v}-log B_{S_v}, with B the at-most-one-birth paths. Set

    E(d_0)=T(d_0),    E(d_0,...,d_j)=T(d_0,...,d_j)-T(d_0,...,d_{j-1}) (j>=1).

Telescoping gives the boundary sum in (1). To establish locality, use z_0 for insertion, and z_i for right moves i>=1. The ordinary augmented H_B is the part of H_F of z_0-degree <=1. Both log series have connected support: the birth operator acts at site 1, and all operators outside its component act on disjoint sites. Every surviving monomial of log H_F-log H_B has z_0-degree >=2 and contains at least one path factor with at least two births, because products of factors each having <=1 birth cancel in the log difference. If the first hole is h=d_0, conservation at each initially occupied site 1,...,h-1 forces such a factor to use each label 0,...,h-1 at least twice.

For j>=1, the two prefix words first differ at positive site q=sum_{i=0}^j d_i. A monomial contributing to their difference must reach label q-1, and connectedness requires every intervening label from 0. Thus its degree is at least h+q=2h+sum_{i=1}^j d_i. At equality the unique multidegree is

    z_0^2 ... z_(h-1)^2 z_h ... z_(q-1).

The multiple-birth factor consumes all doubled labels. Any split at a later pair of adjacent single labels again imposes contradictory occupancy; a split at h leaves two incoming moves to the first hole with no outgoing move in the multiple-birth factor, impossible. Therefore only the raw path coefficient with this multidegree survives. It is zero when site q is occupied (one incoming and no outgoing), and strictly positive when q is vacant: perform one legal sweep of labels 0,...,q-1 each once, filling q and leaving interior bits unchanged, then one legal sweep of 0,...,h-1 filling h. Each sweep has a legal order given by the acyclic neighboring-label comparisons of Section 2; insertion at 1 is the outgoing move of the virtual, inexhaustible source. Hence E(v) has first coefficient with sign (-1)^j, since the added transition makes site q vacant for even j and occupied for odd j.

For j=0 the prefix is the staircase of width h-1. The first two holes are h,h+1. Every birth deletes the first remaining hole at site 1, while every other move shifts a hole one position left, with order preserved. To delete the first two holes requires at least 2h+1 moves. At equality all moves act on those two holes; the legal words are strict two-row ballot paths, of number binom(2h,h)-binom(2h,h-1)=Cat_h. For clarity, reversing their moves after deletion gives strict growth paths of two parts h+1,h, equivalently positive strict ballot sequences of h+1 first-row and h second-row additions; the first-row initial step is forced, and the usual reflection bijection counts the bad remaining balanced paths. Before that degree there is no difference between F and B, and since both constants equal 1 the first log difference equals the first raw difference. This proves all of Theorem A.

## 5. First differing path event and nonresonant reconstruction

Assume no run length repeats within either profile and all lengths are >=2. If the number of runs agrees, the base terms in (1) cancel. The set of vertices, unordered adjacency edges, and distinguished first vertex uniquely determines the ordered path: the distinct labels form a simple path, and the root selects the direction (or the only vertex for a staircase). Therefore for distinct profiles there is at least one differing event.

Let n be the least cost of a differing vertex, edge or root. All smaller-cost events agree. A cluster of >=3 run lengths with leading degree N<=n is determined, up to reversal, by its adjacency edges, all of which have costs strictly below N. Its edges occur in both paths, and distinct labels force the entire consecutive subword to occur in both, up to reversal. Thus all such K contributions agree through degree n, while those with higher cost vanish. One- and two-run clusters differ at degree n only by the explicit signed coefficients of Section 2.

For a boundary prefix of >=2 runs with leading degree M=2h+sum_{i=1}^j d_i<=n, the root event has cost 2h+1<M because every noninitial length is >=2. The first edge cost h+d_1+1<M because h>=2, and all other edge costs are also strictly less than M. Hence the entire rooted prefix is forced in both profiles by their agreeing smaller-cost events. All these E terms agree through degree n; the single-root E(h) has first coefficient Cat_h. This proves that the difference of the logs is zero before n and has the displayed coefficient (2) at n. The same holds for the raw exponential coefficients since F=exp(log F) and the constants equal 1.

When the union alphabet is sum-free Sidon (singletons and unordered pair sums including doubles all distinct), at n there is exactly one differing event. Its coefficient in (2) is nonzero. This also gives an explicit sequential reconstruction if the alphabet is known: inspect the event costs in increasing order, subtract contributions already determined, and recover the vertices, adjacency edges and root. Higher-order subwords and prefixes entering at the same or earlier degree have strictly smaller constituent event costs, so their known contributions can be subtracted.

For a nonstaircase profile of width <=W there are at least three lengths, all >=2. Every vertex or edge cost is <=W: omit at least two other lengths for a vertex, or one for an edge, from the total width plus one. If the two profiles differ only in their root, they are reversals of the same distinct-label path; the smaller of the two root costs is at most the sum of the two endpoint lengths plus one, hence <=W. Thus the first differing event is at most W in all nonstaircase cases. If just one profile is a staircase, their numbers of first moves differ. This establishes Corollary C.

## 6. Comparable lengths and low-degree explicit formula

For M=min_i d_i and degrees K<3M, clusters of three or more lengths cannot contribute, and boundary prefixes of two or more lengths cannot contribute. Consequently (1) becomes an explicit ordinary-rectangle formula. Let I(t)=exp(t+t^2/2), I_a(t) be the EGF of ordinary Young paths from empty capped at a rows, R_{a,b}(t) the analogous a-by-b rectangle, and L_h(t) the shifted census of the staircase of width h-1. Then

    log F_S = (s+1)log I
       + sum_i (log I_{d_i}-log I)
       + log(L_{d_0}/I_{d_0})
       + sum_{i=0}^{2s-1} log(R_{d_i,d_{i+1}} I/(I_{d_i} I_{d_{i+1}}))
       mod t^(K+1).                                                (3)

To identify K(a), choose the transition orientation upward then downward: the isolated finite occupied block of a particles on the empty line is the ordinary capped Young model I_a, by subtracting the increasing staircase from its sorted particle positions. For K(a,b), choose upward-downward-upward: the a particles can move into b vacant sites before an immobile infinite occupied tail; subtracting the staircase gives exactly the ordinary rectangle. Subtract the single-transition and single-run clusters to obtain (3). E(h)=log L_h-log I_h because the at-most-one-birth staircase augmented block has h particles.

This works with repeated lengths as well. If all lengths lie in [M,M+Delta] and K=2(M+Delta)+1<3M, and the distinct length values form a Sidon set (all unordered pair sums including doubles unique), then scalar equality through K is equivalent to equality of the following three invariants: multiset of lengths, multiset of unordered adjacency pairs, and first length h. Indeed a_1 gives s. Before degree 2M+1, the log I_a-log I terms recover the length multiplicities triangularly by their -1 leading coefficients at a+1, while all other terms have higher order. After subtracting these terms, process possible pair-sum costs in increasing order. For a!=b the first coefficient is binom(a+b,a) times the adjacency multiplicity. For a=b the edge term and potential root term share degree 2a+1, but their leading contributions are Cat_a times ((a+1)m_{a,a}+1_{h=a}), which recovers both the multiplicity m and root indicator uniquely. Subtract each recovered whole series before proceeding. Conversely (3) shows equality of these invariants implies equality through K. Thus in this comparable regime the only ambiguity is a rooted path with the same vertex and unordered edge multiplicities (a finite combinatorial trail problem). Distinct labels are automatically unambiguous. This characterizes a larger repeated-label class whenever the rooted trail is unique.

## 7. Exact diagnostics and remaining obstruction

The two scripts use independent integer path recurrences, not numerical approximations:

- sims/shifted_run_clusters_agent9.py: formula (3) PASS for 180 deterministic profiles with M=1..4 and 0..4 gaps, all 1,170 nonconstant coefficients through 3M-1.
- sims/shifted_all_clusters_agent9.py: all-order cluster orientation, reversal and exact leading coefficient PASS 120 clusters; boundary-prefix degrees/sign and finite-particle decomposition PASS 128 prefixes; first-event formula PASS 160 distinct-label pairs. Infinite constant tails are padded beyond the tested degree. A larger diagnostic run was interrupted by a local runtime timeout and replaced with the explicitly bounded run; no extrapolation is made from the tests.

Together with the one-hole lower bound, exact reflected-pair classification and full two-choice theorem, this gives additional analytic progress on non-reflected multigap cases. The unrestricted sharp upper ceil(3W/2) is NOT proved: repeated lengths without a unique rooted trail, lengths equal to one, and genuine simultaneous first-event resonances remain. The exact all-order cluster and boundary expansion reduces these to signed weighted subword/prefix comparisons. In particular, if repeated-label profiles have identical low-cost subword decks, higher clusters and the first differing rooted prefix are the explicit next events. No verified-original-problem count change is asserted.
