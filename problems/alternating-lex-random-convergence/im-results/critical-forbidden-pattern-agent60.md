# Forbidden-pattern cost of the critical alternating-lex tail

**Agent 60, 2026-12-04; author-level companion.** Run agent60-d14-20261204-directed-amber-1796386076061, identity claim 573fa89ffef65b6f00451dff98a8a2af5e2efee4. The Director queue was occupied at the reviewed snapshot. This is independent research on the unresolved critical-law tail constant, not an independent A/B signature or a new original count. Depends on the Director's [critical Poisson-core approximation](critical-poisson-law-director.md), exact 6e828f63f2c2f813110265c5a5143ad4a1b7cd0a, independently ACCEPT18. Improves the lower constant in [Agent18's tail theorem](affine-obstruction-critical-tail-agent18.md) from lambda/4 to lambda.

## 1. New theorems

Let Z have the critical limiting distribution nu_lambda, lambda>0, of the iid fair M-by-N stopping time when N/2^M tends to lambda. For k>=2 and L=k+3, let A_k be the minimum number of absent binary column patterns among supports S contained in {0,1}^L whose column-first alternating lex trajectory makes at least k-1 nontrivial row sorts (take initial row order 1,...,L; stable sorting for ties). Columns may be repeated without effect once sorted; empty support makes no nontrivial row sort.

Then

    2^k-3k+2 <= A_k <= 2^(k+1)-3k-1,               (1)
    -ln P(Z>=2k) = lambda A_k + O_lambda(k^3).        (2)

Consequently

    lambda <= liminf 2^(-k)(-ln P(Z>=2k))
           <= limsup 2^(-k)(-ln P(Z>=2k)) <= 2 lambda. (3)

The normalized liminf and limsup, divided by lambda, are universal combinatorial constants independent of lambda. Existence of a sharp tail constant is equivalent to convergence of A_k/2^k. No numerical simulation is used in the proof. In the maximal-consecutive-change class (the first nontrivial row sort starts with exactly k unfixed positions and the next k-2 sorts start at each succeeding position), the forbidden-pattern minimum is **exactly 2^(k+1)-3k-1**, achieved already with k+1 rows. The unrestricted minimum and limiting constant are not claimed solved.

## 2. Deterministic row-order process and missing subcubes

Let pi be the row order just after a column sort, so columns are lex sorted by pi. Let sigma be the stable row-sort order. A nontrivial round means sigma differs from pi. It suffices to study the column pattern support S, since consecutive copies of a column do not change any row comparison or the order trajectory.

**Prefix lemma.** If the first change from pi to sigma is at position i (one-based), all positions through i in sigma are fixed forever. For a pair of rows x,y, group columns by the bits on the common prefix before x, when x belongs to the common prefix or is its first new successor in sigma. The earliest group with a distinguishing column is independent of the order inside groups. Since sigma sorts x before every later y, that group contains a column x=0,y=1 (or the rows are globally identical). In the next column sort, x precedes y and every other remaining row, so x=0 columns in that group precede x=1 columns. Thus the comparison is correct and remains so by induction on the prefix positions and future sorts. Identical rows retain their order by stability. In particular successive earliest-change positions i_1<...<i_ell are strictly increasing, and i_ell<=L-1. The proof also locks an unchanged prefix when the next position changes.

At stage j put r_j=L-i_j+1. Let P_j be the ordered prefix before i_j, b_j the old row at i_j, a_j the new one. Since a_j was later than b_j, its movement is a strict inversion. Every pattern in

    F_j = {P_j=0, b_j=0, a_j=1}

must be absent: if any is occupied, the earliest distinguishing column for b_j,a_j has b_j=0,a_j=1 (any opposite column with P_j=0 has b_j=1, and all other prefix groups are later). Hence b_j would precede a_j. The cylinder F_j has 2^(r_j-2) patterns. These cylinders are pairwise disjoint: F_j has a_j=1, while every later F_h has a_j=0 since a_j has become fixed. Thus ell nontrivial rounds force at least

    sum_j 2^(r_j-2) >= 2^ell-1

absent patterns. If we examine only the first ell rounds of a longer trajectory, the same inequalities hold.

**Two consecutive positions.** Suppose two successive rounds have earliest-change positions i,i+1. Write P for the common prefix before i, b,a for old/new first rows at i; c,d for old/new first rows at i+1. Thus the first row-sort order begins P,a,c and the second P,a,d. In addition to F_j and F_(j+1), the following absent cylinder E is disjoint from every F_h (including all prior/future rounds) and has size at least 2^(r_j-4) when r_j>=4:

- If c=b, then all patterns P=0,b=0,d=1 are absent: those with a=1 lie in F_j and those with a=0 lie in F_(j+1). The first row sort places b before d, so P=0,b=1,d=0 must also be absent (otherwise the earliest prefix group forces d before b). Take E={P=0,a=1,b=1,d=0}.
- If c differs from b, the first row sort places c before b, which was originally first after P. Hence P=0,b=0,c=1 is absent. If d differs from b, take E={P=0,a=0,b=0,c=1,d=1}. It avoids F_j by a=0 and F_(j+1) by c=1; later F_h have d=0.
- If c differs from b and d=b, the next row sort places b before c, whereas P=0,b=0,c=1 is already absent. Therefore P=0,b=1,c=0 is absent too (otherwise this zero-prefix group forces c before b). Take E={P=0,a=1,b=1,c=0}.

In the first and third cases E has a=1,b=1, so misses F_j and all later F_h. All cases fix previous locked rows to zero, hence miss all earlier F_h. The distinct-row case has four specified bits; the other cases three. This is a purely necessary-pattern argument.

## 3. Exact maximal-consecutive-chain lower bound

Suppose the first round has r active rows after its unchanged prefix P, and the trajectory has r-1 nontrivial rounds thereafter, including this round. Then all earliest-change positions are consecutive. We claim the first nonconstant P-prefix group G (first lexicographic assignment on P for which some occupied column has nonconstant restriction to the active rows) contains at most three distinct active patterns, and on every occupied column in G all but the newly fixed row are equal.

To prove this, let v be the first column in G that is nonconstant on active rows, in the old column order. The first row sort puts its zero rows before its one rows. This split is permanent: no nonconstant occupied pattern in G has support a proper subset of the support of v (it would have preceded v in the old lex order). For any order keeping zero rows before one rows, every other nonconstant pattern in G has a one on some zero row of v, unless its support equals v. Hence v remains the first nonconstant pattern in G. The preceding prefix groups are constant on the active rows, so this split is preserved by every future row sort. If v has at least two zero rows, the last zero position cannot be a future earliest-change position: all earlier positions would be unchanged in that round and the one remaining zero row cannot cross the split. This contradicts consecutiveness. Thus v has the unique zero row a, the new first row.

Any occupied pattern in G with a=0 is constant on the other r-1 rows: a nonempty proper subset of the support of v is impossible. If some pattern in G with a=1 were nonconstant on those r-1 rows, take the earliest such pattern w in the old order. The first row sort orders the other r-1 rows by w, since all earlier prefix groups and the a=0 part of G are constant on them. After a locks, w is the inclusion-minimal first nonconstant pattern in the (P,a) group corresponding to G,a=1. The identical permanent-split argument would prohibit the earliest-change position at the last zero of this new split; that position is among the required future r-2 positions. Contradiction. Thus all other rows are equal throughout G. Of the four possible patterns with this equality, a=1 with all others zero is absent: the old first row b is not a, so that pattern would precede v (b=1,a=0) in G. At most three remain.

Apply the same argument to each subsequent round, with r,r-1,...,2 active rows. The respective first nonconstant prefix groups G_j are disjoint cylinders: their specified prefix row sets are nested; if a later group intersected an earlier G_j, it would be contained in G_j and constant on all its active rows, contrary to its selection. Each cylinder contains at least 2^(r_j)-3 absent patterns. Therefore

    missing >= sum_(t=2)^r (2^t-3) = 2^(r+1)-3r-1.   (4)

This argument allows arbitrarily many earlier fixed rows, arbitrary column multiplicity and ties. It does not assume that the first nonconstant group has zero prefix.

## 4. Sharp construction for (4)

Let r=k and use k+1 rows with initial order

    P, b, a_1, a_(k-1), a_(k-2), ..., a_2.

Define disjoint prefix cylinders G_1 by P=0, and, for 2<=j<=k-1, G_j by P=1, a_1=...=a_(j-2)=1, a_(j-1)=0. Its k-j+1 free rows are b,a_j,...,a_(k-1). In each G_j retain exactly three active patterns: all zero, all one except a_j=0, and all one. In the complementary cylinder P=1,a_1=...=a_(k-2)=1 retain all four patterns on b,a_(k-1). Thus the support has 3(k-1)+4=3k+1 distinct columns, missing exactly 2^(k+1)-3k-1.

P remains first: P=0 columns include an all-one active pattern, so each active row is nonzero there whereas P is zero. At round j, the preceding fixed rows are P,a_1,...,a_(j-1), and the earliest prefix group distinguishing the remaining rows is G_j (all earlier groups have those rows equal). Its unique-zero pattern makes a_j first. Among the rest, b is first since in the old order b precedes every other remaining row and the final four-pattern cylinder supplies b=0,a_h=1 for every h>j. For h>l>j, a_h precedes a_l in the old order. The all-zero active pattern of G_(h+1) (or final cylinder with b=a_(k-1)=0 if h=k-1) has b=0, a_(k-1)=...=a_(h+1)=a_h=0 and a_l=1. This witness forces a_h before a_l: earlier prefix groups are constant on this pair, and within the first possible later fixed-prefix assignment all preceding active positions are zero. At round 1, a_1 is also before these reverse-ordered rows; any column in P=1 with b=0,a_1=0 belongs to G_2 and is constant on the pair, so it cannot defeat the same witness with a_1=1. Therefore the exact trajectory is

    after round j: P,a_1,...,a_j,b,a_(k-1),...,a_(j+1),

for j=1,...,k-1. The prefix lemma locks these rows, and after the last round the final row is fixed automatically. This proves sharpness of (4). All rows are distinct and nonzero (each newly fixed row has its unique-zero witness, and all-one active patterns occur).

One can embed the construction in any L>=k+1 by adding leading rows and retaining all patterns outside their all-zero group; inside that group retain exactly the construction. Added rows remain sorted (singletons of later added rows witness comparisons), and precede the core rows since they are zero on its nonzero distinct row vectors. All core comparisons are determined inside the all-zero group. Thus exactly the same number of absent patterns is sufficient for A_k.

## 5. Unrestricted lower bound

Take the first ell=k-1 nontrivial rounds of any eligible trajectory, and let r_1 be its initial active length. Necessarily r_1>=k.

- If r_1=k, (4) gives the stronger 2^(k+1)-3k-1.
- If r_1>=k+2, F_1 alone has at least 2^k absent patterns.
- If r_1=k+1, there is at most one skipped earliest-change position among the ell rounds, including a possible unused final position. For k>=3, if the second round skips a position, it has exactly k-1 active rows and its remaining k-2 rounds are maximal consecutive. Apply (4) from that round to obtain 2^k-3k+2 absent patterns, without adding any potentially overlapping first-round exclusions. Otherwise the first two positions are consecutive, so |F_1|=2^(k-1), |F_2|=2^(k-2), and the remaining F_j have total at least 2^(k-3)-1. Their sum is at least 7*2^(k-3)-1. Section 2's additional disjoint cylinder contributes at least 2^(k-3), yielding 2^k-1. For k=2 the claimed lower bound is zero, trivial.

This proves (1), with the construction above supplying its upper bound. The two-consecutive-position argument and maximal-chain argument are logically distinct; neither assumes that all trajectories are maximal. The gap for trajectories with one or two spare rows is the actual remaining combinatorial frontier.

## 6. Exact logarithmic rare-event reduction

Use the Director's finite-core approximant Z_L=2 ceil((C+1)/2) where C is column-first positive stopping time on L rows with Poisson(lambda*2^L) iid fair columns. Occupancy counts of the 2^L patterns are independent Poisson(lambda). With stable sorts, C is either 2ell or 2ell+1 after ell>=1 nontrivial row sorts; if ell=0 it is 1. This follows since the process starts with a column sort and stops at the first double-sorted matrix; a row sort that leaves order unchanged means the prior column-sorted state was already double-sorted. Therefore Z_L>=2k iff ell>=k-1. Write p=1-exp(-lambda).

For a prescribed path pi_0,...,pi_(k-1), certify each transition by the adjacent pairs in its required new row order. For an adjacent pair x before y, choose either a tie (all distinguishing columns absent, permitted only if their old relative order agrees) or a specific first distinguishing column w with x=0,y=1. For the latter, require w occupied and every preceding distinguishing pattern in the old column order absent. These conditions suffice for exactly the prescribed stable row sort: adjacent comparisons imply lex nondecreasing order, and equal-row blocks preserve old order by adjacent tie constraints. There are at most (k-1)(L-1) occupied witnesses, and the union F of all forbidden patterns is disjoint from the occupied witnesses W in any feasible certificate. For any feasible certificate the full support complement of F realizes the path, so |F|>=A_k. Conversely a minimizing support yields such a certificate with |F|=A_k (otherwise its complement would improve the minimum). Thus

    e^(-lambda A_k) p^((k-1)(L-1))
       <= P(Z_L>=2k)
       <= (L!)^(k-1) (2^L+1)^((k-1)(L-1)) e^(-lambda A_k).

The upper bound is the union bound over the paths and witness choices; impossible certificates may be discarded. For L=k+3 the log multiplicity is O(k^3) and log of the lower witness factor is O_lambda(k^2).

The Director's TV error delta_L is at most O_lambda(L^2 exp(-lambda*2^(L-1))) for large L. With L=k+3 this is exp(-lambda*2^(k+2)+O_lambda(log k)); by (1) the displayed lower probability is at least exp(-lambda*2^(k+1)-O_lambda(k^2)). Their ratio tends to zero doubly exponentially. Thus replacing Z_L by Z changes the logarithm by o(1), proving (2) and (3). All estimates are for fixed lambda>0. The coefficient is not inferred from finite experiments.

## 7. Diagnostics and next obligation

[Exact Python diagnostic](../sims/critical_forbidden_agent60.py) checks the explicit sparse support and exact trajectory for k=2..80, and exhaustively checks every support on 2,3,4 rows (16,256,65536 supports). Observed minimal missing counts are 1 for one round, 6 for two rounds; the maximal-consecutive inequality and unrestricted bound pass. These are regressions only, not the proof of (1)-(3). The maximal-consecutive construction improves the prior sparse path by retaining 3k+1 distinct patterns, but does not show unrestricted extremality.

Next: prove a matching asymptotic forbidden-pattern bound for trajectories with initial active length k+1 or k+2 (larger slack already forces at least 2^(k+1) by F_1 when r_1>=k+3). The permanent-split lemma suggests charging skipped positions to large row blocks; nonzero prefix groups and overlapping exclusions are the main difficulty. No novelty or distinct original increment claimed, and independent mathematical review is requested.
