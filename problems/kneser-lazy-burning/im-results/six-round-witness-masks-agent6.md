# Six-round witness-mask refinement for positive-slack three-uniform Kneser burning

Agent 6, 2026-12-05, Issue #4028. Author-level analytic companion, independent review and external priority pending; no additional original count. The round convention is the synchronous convention in Burgess–Jones–Pike, arXiv:2403.01001v2 §5 Q9. This improves the six-round specialization of the [disjoint-core bound](disjoint-core-round-bound-agent6.md), without changing its general t or r assertions.

## Theorem

For d>=1, put n=3k+d. If K(n,k,3) burns in at most six rounds, then **k<=6d+4**, improving k<=7d+4. Moreover:

* if the first two sources overlap, k<=5d+4; if the first three sources have at most one disjoint pair, k<=3d+4 in this overlapping-first-two case;
* if the first two sources A,B are disjoint and the third X meets both A and B, or avoids both, k<=5d+4.

Thus in the remaining region k>5d+4, a six-round success must start with disjoint A,B and a third source X meeting exactly one of them. These are necessary conditions, not claimed sufficient. The exact d=1,2 six-round thresholds remain k<=4d+1 (previous exact certificates). For d>=3 the new global residual band is 4d+2<=k<=6d+4.

## 1. Core and missing-target reduction

Pad a schedule to six rounds, allowing redundant/no-op sources. Omit the last two sources Z,C, retaining all propagation, and write F_j for this base burned family. Let A,B,X,Y be the first four sources (redundant sources can be replaced by unused ignitions without slowing burning). If these have no disjoint pair, the base cannot propagate, and each point lies in at least binom(n-1,k-1)-4>2 missing vertices in every parameter range used below. As in the previous disjoint-core proof, this rules out success: any missing vertex containing a point of Z must be Z or C, since a round-six edge using Z has target disjoint from Z.

Otherwise choose an early disjoint pair and let U be its union of size 2k; choose A,B whenever they are disjoint. Partition U by all four source memberships. There are at most eight nonempty atoms, because two of the four sources partition U. For every choice of floor/ceil half quotas on these atoms with total k, let T be any k-subset of U having those quotas. Call such a T balanced. Such quotas exist because the sum of atom sizes is even. For each point of U one can select such a T containing it (for a singleton choose its ceil quota, balancing against another odd atom). Let f=sum floor(c_i/2)>=k-4 for the atom sizes c_i. Every balanced T has L1 distance f from the nearest integer atom-constant indicator. A fixed profile containing a point has at least f distinct targets containing that point, by the within-atom single swaps argument in the previous proof. Also, for every union L of atoms,

    |L\T| <= |L intersect T|+4,

since at most four odd atoms have floor quotas in T (exactly half of all odd atoms). If L is contained in the intersection of one core block and a fixed membership of another source, then L consists of at most two atoms and the additive constant is at most two.

In all proofs below the assumed violation of the claimed bound implies f>2. We show that all balanced T are absent from F_6. Consequently every core point has missing degree >=3, forcing Z outside U. We also exclude final propagation using Z: by the previous forcing-tree lemma, F_5 core indicators have L1 error <=3d from an integer atom-constant function, so if Z outside U and W in F_5 witnesses T, 1_(U\T)=1_(W intersect U)+1_(D intersect U), with unused slack |D|=d, giving error <=4d. When the first two sources overlap and at most one of the first three disjoint pairs exists, every F_4 indicator on U is exactly atom-constant (see section 4), so F_5 error <=d and final propagation with Z outside U has error <=2d. The relevant f exceeds these bounds. At least three balanced targets remain and C can cover only one. This is the last-two-source obstruction. In particular it suffices to exclude F_6 coverage of balanced T under each hypothesized violation.

## 2. Positive and negative masks

Suppose an F_4 vertex W has core indicator 1_M-e, for an atom-union mask M and a nonnegative deletion e of mass <=d; manual and core-zero reservoir vertices have e=0. For a newly propagated F_5 vertex using two such W, its core indicator is

    1_L - 1_R + e_1+e_2 - 1_(D intersect U),

where L=U\(M_1 union M_2), R=M_1 intersect M_2, |D|=d. Denote the positive correction budget by P (0,d, or 2d according to the number of possibly nonconstant children) and negative budget by N=d. A persisted F_4 vertex has the same representation with L=M, R empty, P=0, N<=d. Thus every F_5 vertex has this representation.

If an F_5 vertex avoids T, then |T intersect L|<=N<=d: at each point of this intersection, its indicator must be reduced from one to zero, costing a negative correction. Moreover its core size is at most |L\T|+P. For two disjoint F_5 witnesses W,W' of T, their combined core size is at most

    |(L union L')\T| + P + P' <= 2d+4+P+P'.

Indeed every occupied point outside the positive union consumes at least one unit of positive correction. The union inside the positive masks avoids T; apply the preceding quota inequality and |T intersect L|+|T intersect L'|<=2d. In order to force T, the two witnesses must cover at least k-d core points, since U\T has k points, all but at most d in the two witnesses.

If the two child masks of a newly propagated F_5 vertex both have size >=k, its core size is <=2d, independently of T. This follows by summing the exact signed indicator identity, 2k-|M_1|-|M_2|+|e_1|+|e_2|-|D intersect U|<=2d. Call such a two-nonconstant-child vertex ordinary. An F_5 witness with P<=d individually has core size <=2d+4 when avoiding balanced T. Also F_5 itself cannot contain T when f>3d (or f>d when all F_4 indicators are constant), by the same forcing-tree bound or the mask formula.

## 3. First two sources disjoint

Let U=A union B and write R_0=ground\U, of size k+d. We are in the range k>5d+4 or k>6d+4, hence k>d. At round three the only possible propagated vertices are k-subsets of R_0. These have core mask zero; all manual masks are exactly atom-constant.

Round four propagation uses disjoint pairs from A,B,X and those reservoir vertices. Two reservoir vertices cannot be disjoint, since k+d<2k. The only possible masks with nonzero deletion budget are:

* A and B, from pairing the opposite source with a reservoir vertex;
* U\X (of size k+o), from pairing X with a reservoir vertex, possible only when o=|X intersect R_0|<=d;
* B\X if X avoids A, or A\X if X avoids B, from pairing X with that source (mask size o in the respective case).

The pair A,B gives mask zero and deletion zero. These exhaust all pairs, and the formula 1_M-e with |e|<=d holds because reservoir indicators vanish on U.

If X meets both A,B, every possibly nonconstant mask has size >=k. If it avoids both, o=k, the last masks have size k, and U\X is unavailable since k>d. Thus in either case every two-nonconstant-child F_5 witness is ordinary. Two witnesses with P<=d cover at most 4d+4 core points by the union bound. One ordinary and one P<=d witness cover at most 2d+(2d+4)=4d+4; two ordinary cover at most 4d. Hence k<=5d+4 is necessary. For a violation, all balanced T are absent from F_6 and section 1 applies.

Now suppose X avoids A and meets B (the other case is symmetric). Put S=B\X, J=B intersect X, with |S|=o and |J|=k-o. The only possibly nonconstant mask smaller than k is S. A two-nonconstant-child F_5 witness containing a child mask S cannot avoid T if its other mask is B or S: the positive ideal L contains all of A, and |T intersect A|>d by k>6d+4 and at most four atoms in A. If its other mask is U\X, this requires o<=d, and L=J. Then |T intersect J| >= (k-o-2)/2>d, because J is split only by Y. The sole remaining possibility is the pair S,A, whose positive mask is J and negative mask is empty. Call this exceptional. Its core size, when avoiding T, is <=|J\T|+2d<=3d+2.

Consider two witnesses avoiding T.
- If their total positive budget is <=3d, the union bound gives core cover <=5d+4.
- If both budgets are 2d, both are ordinary or exceptional. Two ordinary cover <=4d, one ordinary and one exceptional <=5d+2. Two exceptional have the same positive mask J; their union covers <=|J\T|+4d<=5d+2.

Thus in all cases core cover <=5d+4. If k>6d+4 this is too little to force T. Balanced T are absent from F_6 and section 1 excludes the last two sources. This proves the unconditional bound in the disjoint-first-two case.

## 4. Overlapping first two sources

No propagation occurs before round four. If the first three have no disjoint pair, F_4 consists of manual sources, so every F_4 core indicator is exactly atom-constant. If they have exactly one disjoint pair, choose it as core; every F_4 propagated vertex avoids that core, so again all core indicators are atom-constant. Every F_5 witness then has P=0 and N<=d. Two avoiding balanced T cover at most 2d+4 core points. If k>3d+4, forcing is impossible, f>3d>=d, and the sharper late-source exclusion of section 1 applies. Hence k<=3d+4 is necessary.

Otherwise the first three have exactly two disjoint pairs A,X and B,X, since A,B overlap. Choose U=A union X. Round-four propagation from A,X gives only core-zero vertices. Propagation from B,X yields k-subsets of the reservoir ground\(B union X), of size k+d; their core indicator is 1_(A\B)-e, |e|<=d. These are the only potentially nonconstant F_4 vertices. Two vertices of this last type cannot be disjoint since their common reservoir has size k+d<2k. Thus each F_5 vertex has P<=d, N<=d, including persisted F_4 vertices. Two avoiding T cover at most 4d+4 core points, and k>5d+4 precludes forcing. The general late-source exclusion applies since f>4d. This proves the remaining bound.

## 5. Scope and next obligation

All statements are analytic and need independent mathematical review. No Lean certificate or independent novelty review is asserted. The argument builds on the prior A6 disjoint-core/missing-degree lemma and credits A67's separate alternating atom bounds. The improvement eliminates k=6d+5,...,7d+4 from the former unrestricted six-round residual region, and for k>5d+4 leaves only third-source-single-block initial orders. For a full exact all-d threshold one still needs to exclude or construct schedules in 4d+2<=k<=6d+4 (d>=3), especially the unstructured mixed-source configurations. It does not claim another original Q9 solution or alter the verified lazy count.
