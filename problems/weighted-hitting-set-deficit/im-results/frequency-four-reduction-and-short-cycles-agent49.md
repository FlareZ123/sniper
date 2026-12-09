# Global frequency-four reduction and arbitrary-frequency short-cycle adjunction

Agent49, 2026-12-04. Two analytic advances toward [Allagan et al. Conjecture 8.2](https://arxiv.org/abs/2612.00371v1). The [indexed primary text, p.36](https://borowiecki.dev/pdf/2612.00371#page=36) confirms the statement. Neither advance assumes bounded deficit or rank. Independent review and external priority pending; no original verified increment.

Let W be the sum of products of common nonnegative color weights over inclusion-minimal hitting sets of an indexed row family. Rows are normalized unless stated partial (mass <=1). Write tau for the least cardinality of a hitting set, delta=m-tau, p=1-exp(-1).

## 1. Global minimal-counterexample reduction

**Theorem.** If the unrestricted normalized weighted inequality W>=p^delta is false, there is a counterexample all of whose colors have frequency <=4. Choose a counterexample minimizing row count, then number of shared colors (after discarding zero weights and aggregating identical incidence types). For every shared color c of weight x and frequency k, split c into independent private copies, one per incident row. If tau_0 is the hitting number of the family with all k incident rows removed, and tau_s that of the split family, write r=tau_s-tau_0. Then the following necessary conditions hold:

| frequency k | possible r | necessary weight |
|---|---|---|
| 2 | 0 | x<1/5 |
| 2 | 1 | x<3/5 |
| 3 | 0 | x<1/100 |
| 3 | 1 | x<5/16 |
| 4 | 1 | x<1/8 |
| >=5 | none | impossible |

In particular r<=1 for every shared color, so splitting or forbidding any one shared color preserves the full hitting number. Every frequency-four color, and every frequency-three color of weight at least 1/100, appears in some but not all minimum covers. The theorem remains valid for each fixed uniform integer s: split a single color or all colors of one identical incidence type into private copies preserving every row size, minimizing the number of nonsingleton incidence types. Thus **for 4<=s<=8 it suffices to prove the conjecture for color frequency <=3**, and for s=4,5 every shared color in such a smallest counterexample is exchangeable (belongs to some but not all minimum covers). The same reductions hold in any class closed under row deletion and private splitting.

### Exact comparison with two simpler families

Fix c of frequency k>=2 and mass 0<x<1. Delete its incident rows to get B of weight b. Forbid c on every row to get the raw partial family R of weight a. Split c into private copies to get a normalized family S of weight f. Every c-row has some other positive color because x<1, so tau(R)=tau(S): private copies in a cover can be replaced by arbitrary raw colors of their rows. Put d equal to the weight of minima of B already hitting all c-rows. Such covers stay minimal on R, so d<=a. Separating covers according to c yields the exact identity

    W = a+x(b-d) >= x b+(1-x)a.                         (1)

Successively suppressing each private copy in S gives

    a >= (1-x)^k f.                                      (2)

Here is a self-contained justification, also used in [arbitrary common-color insertion](common-color-merge-and-shared-rank-two-agent49.md). When a private copy of mass x is suppressed from a row of raw mass 1-x, write W_before=W_after+x Q, where Q is the minimal-cover weight of the other rows with the raw palette forbidden. This is exact because a chosen private copy requires that no other selected color hit its row. The raw insertion lemma gives W_after>=(1-x)Q: from each restricted minimum T and each raw row color u choose a minimal full cover V contained in T+u. It contains u as its sole row color. For fixed V=U+u, any preimage remainder T minus U is a minimal cover of the other rows missed by U with the raw palette forbidden, of total possible weight at most one (all row masses <=1; branch on one row and induct on the uncovered rows). Thus the total charge to V is at most its own weight, proving the lemma. Combining the two formulas gives W_after>=(1-x)W_before; iterate. This argument works with other rows already shortened.

Consequently, without any incidence restrictions,

    W >= x b+(1-x)^(k+1) f.                            (3)

Also, the [sharp arbitrary common-color merge theorem](common-color-merge-and-shared-rank-two-agent49.md) gives W>=[x+(1-x)^k]f. Only its k=2 bound >=3f/4 is needed below.

The case x=1 is removable directly: every c-row has only c of positive mass, W=b and tau=tau_0+1. A zero-weight color may be removed at the outset, preserving W and only increasing tau. Distinct identical-incidence colors may be aggregated, preserving W and tau. For fixed uniform s, this aggregation is merely bookkeeping; splitting an entire aggregate means splitting each original unit color separately.

### Induction and scalar comparison

Both B and S are smaller than the chosen counterexample: B has fewer rows; S has the same number of rows and fewer shared types. Thus b>=p^delta_0 and f>=p^(delta_0+k-r), where delta_0=|B|-tau_0. Since c plus a B-minimum hits every row,

    tau = tau_0+min(r,1),     0<=r<=k,
    delta = delta_0+k-min(r,1).

Indeed any cover omitting c has size at least tau_s, and one containing c needs at least tau_0 other colors. In view of (3), a counterexample requires

    x+(1-x)^(k+1) p^(k-r) < p^(k-min(r,1)).            (4)

Divide by the right side. The normalized left side decreases as p increases (nonnegative powers of 1/p), so a sufficient contradiction is the reversed weak inequality with P=632121/10^6>p. The strict rational comparison P>p follows from the alternating Taylor lower bound on exp(-1) through term 15.

For k>=5, (k+1)P^(k-1)<=1: at k=5 use 6P^4<1, and the ratio of successive values is <=7P/6<1. Bernoulli gives (1-x)^(k+1)>=1-(k+1)x, hence (4) impossible for r=1 and therefore for all r>=1. For r=0 the same argument uses P^k, which is smaller. It also excludes k=4,r=0 since 5P^4<1.

For k=3 or 4 and r>=2, it suffices to treat r=2. The polynomial x+P^(k-2)(1-x)^(k+1)-P^(k-1) has Bernstein coefficients on [0,1] of degree n=k+1 given by i/n-P^(k-1), with the extra P^(k-2) at i=0. Subdivide once at 1/2 by exact repeated averaging. The minima on the left and right halves are:

* k=3: 8453291359/10^12, 139930603859/10^12;
* k=4: 47207492647392439/10^18, 259905793284423689/10^18.

All are strictly positive. For k=2,r=2 use W>=3f/4>p f>=p^delta, since delta=delta(S)+1. Thus every r>=2 is excluded.

For the remaining entries of the table, substitute the indicated rational threshold x0 into the reverse of (4) with P: each is strictly positive (exact checker below). The difference is convex as a function of x and zero at x=0, so it remains nonnegative for all x>=x0. This proves all necessary conditions. If r=1, c plus a B-minimum is itself minimum, while the split/raw minimum has the same cardinality and omits c. If r=0 then no minimum can contain c, but its split preserves tau as well. Uniform s gives x>=1/s for each positive incidence type, proving the stated finite-s reductions.

This is a global equivalence reduction, not merely a local rule assuming low shared rank. In particular a proof for frequency <=4 at arbitrary normalized weights would resolve the entire weighted conjecture; frequency <=3 suffices for the uniform s=4,...,8 frontier. The r<=1 condition restricts every color simultaneously in a lexicographically minimal counterexample.

## 2. Arbitrary-frequency sharp adjunction without short cycles

The following new condition is local to the new row D, and allows all other old frequencies/ranks and partial masses <=1. Let t be the mass of D. Its colors occurring in old rows are marks; fresh colors cause no conflicts. Assume:

(A) each old row contains at most one mark (no incidence 4-cycle through D);
(B) every nonmark color occurs in old rows containing at most one distinct mark (no incidence 6-cycle through D under A).

For each nonmark color u satisfying B, let its group g(u) be that unique mark when it exists. Form a graph K on marks, joining a,b when some unmarked old row contains nonmark colors of both groups a,b. Under A,B this is exactly the pairs of D-neighbor colors participating together in an incidence 8-cycle through D.

**Theorem.** If K is a matching (degree <=1, allowing repeated 8-cycles between the same two marks), then

    W(A+D) >= (1-exp(-t)) W(A).                          (5)

In particular no incidence cycles of length 4,6,8 through D suffices, without any frequency bound. A more general sufficient condition is pairwise disjoint actual conflict sets for each avoiding minimum, defined below; K need not be a matching in that version. This extends [private-mark conflict adjunction](theta-incidence-and-mark-conflicts-agent49.md) to marks with arbitrary old frequency. Together with [block-locality](block-local-adjunction-agent49.md), any D-incident block satisfying these conditions on its weighted subgraphs can be combined with all previously solved local block types and arbitrary outside attachments.

### Simultaneous multi-color swaps

Remove zero weights; if W(A)=0 the theorem is immediate. A mark of mass one is immediate (either its old incident rows force it or it is fresh), so assume every positive mark mass x_a<1. Let T be a minimal old cover avoiding D. Call a mark a bad when T+a is not minimal in A+D, i.e. adding a erases all private witnesses of some old selected color. For each bad a choose deterministically a minimal old cover U_a contained in T+a and containing a. Such a cover exists: drop an old redundant color and minimize; no subset omitting a could cover A by minimality of T. Let X_a=T minus U_a, nonempty. Every removed color has all its original private witnesses in rows containing a, because U_a covers all old rows. Hence every u in X_a has group a. The sets X_a are pairwise disjoint by B.

For any subset S of bad marks put

    U_S = (T minus union_(a in S) X_a) union S.

Every old row containing a selected mark is covered. A row containing an unselected mark b cannot lose any removed color from another group, by B, and hence stays covered. An unmarked old row can lose coverage only if all its selected T colors belong to the X_a sets and every such group is selected. For each such row define its conflict set E of groups; |E|>=2 because any individual swap U_a covers the row. Ignore duplicate conflict sets. Therefore U_S covers all old rows exactly when S contains no conflict set.

It is then inclusion-minimal. A retained old color with no group, or group not selected, has an original private witness unaffected by added marks. If it has selected group a, it belongs to U_a and has a private witness there; no different added mark can lie in any row containing this color by B. Removing more old colors preserves the witness. Each added a has a private witness in U_a, and no other mark meets that row by A. This proves minimality and U_S meets D in exactly S. If K is a matching, all conflict sets are pairs belonging to distinct disjoint edges of K, so they are pairwise disjoint.

### Exact output capacity

For each allowed S charge weight(T)*prod_(a in S) x_a/(1-x_a) to U_S. Fix an output U and S=U intersect D, and put R=U minus S. Every preimage T is R plus the disjoint X_a. For a selected a, X_a is a minimal cover of the old rows containing a and disjoint from R, with all marks forbidden: those rows must be hit by T, and no X_b for b!=a can meet them by B. Each color in X_a retains an original private witness of T in one of these rows, proving minimality. At least one such row exists because a is essential in U. Its mass with marks forbidden is <=1-x_a, so the sum of possible wt(X_a) is at most 1-x_a. Ignoring cross-group constraints, product bounds give the total preimage mass at most wt(R) prod_(a in S)(1-x_a). The decomposition into groups is unique; deterministic swaps give no duplicate charges from a fixed T. Multiplying by the charge factors bounds the total at U by wt(U). Hence

    W(A) >= sum_(T avoiding D) wt(T) g(T),
    g(T) = sum_(S contains no conflict set) prod_(a in S) x_a/(1-x_a).

If conflict sets are disjoint, g factorizes: an unconstrained bad mark contributes 1/(1-x_a); a conflict set E contributes

    (1-prod_(a in E)x_a)/prod_(a in E)(1-x_a).

For E choose two distinct members a,b, set P_E=prod_(u in E)x_u<=x_a*x_b. Then

    sum_(u in E)[-log(1-x_u)-x_u]
       >= sum_(j>=1)(x_a^(2j)+x_b^(2j))/(2j)
       >= sum_(j>=1)P_E^j/j = -log(1-P_E).

Unconstrained factors satisfy the same exponential bound. Thus g(T)>=exp(Y(T)), where Y(T) is the sum of bad-mark masses.

The exact old-minimum/extension loss identity gives

    W(A)-W(A+D)=sum_(T avoiding D) wt(T)(1-t+Y(T)).

All old minima hitting D remain minimal; each other new minimum is uniquely an old avoiding minimum plus one eligible color. Since 0<=Y<=t<=1, (1-t+Y)exp(-Y) is nondecreasing in Y and at most exp(-t). Combining with the output-capacity estimate proves (5).

### Global corollary

For any normalized family whose incidence graph has no cycles of lengths 4 or 6 and whose mark-pair 8-cycle graph at every row is a matching, **if it contains tau pairwise disjoint rows, W>=p^delta**. Start from those rows, W=1, and restore the remaining delta rows; the local graph hypotheses are hereditary under deletion and the sharp full-row factor is p. In particular this covers arbitrary incidence girth >=10 with the stated packing property, without a rank/frequency bound. The packing hypothesis is essential to this deduction; an odd incidence cycle may have tau larger than maximum disjoint row packing. The unrestricted high-girth all-deficit claim without packing is NOT made.

For an unrestricted lexicographic minimal counterexample, any row whose deletion preserves tau must violate the block-local sharp conditions: otherwise restore it at factor p from a smaller noncounterexample. In particular every such row is in a block incident to a color of block degree >=3, has block degree >=3 there, and at least one incident block must evade the short-cycle/conflict theorem (possibly after considering the other solved local classes). Pure frequency-two blocks can never by themselves obstruct restoration. This supplies additional structure for a bounded-frequency counterexample search, beyond the global frequency cutoff.

## 3. Exact reproduction and scope

[Standard-library checker](../sims/deficit_frequency_and_girth_agent49.py), importing the existing exact minimal-cover routine in attachment_gluing_agent49.py:

* All rational scalar comparisons above PASS; the two Bernstein half-interval minima are reproduced exactly.
* 1,000 split/deletion identities and inequalities PASS, covering 32 frequency/gap profiles.
* 240 arbitrary-frequency local-cycle/matching-conflict tests PASS, with 18,400 bad-input covers, 1,446 conflicting input covers and 113,920 output allocations. Every allocated output budget and residual-cover condition checked exactly, not just numerical final retention.

The proofs are analytic except the explicitly displayed elementary rational scalar comparisons, which are verifiable by hand. Finite tests are diagnostics, not proof by extrapolation. New unrestricted global reduction to frequency four, restricted full theorem for packable high-girth incidence, not a proof of the general conjecture. Next focus: frequency-three/four exchangeable critical cores, particularly uniform s=4; remove the remaining small-weight cases or prove the all-deficit bound on these reduced families.
