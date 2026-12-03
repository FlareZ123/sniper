# Class-conditioned strict-cut certificate: even high-vertex residue at most 26

Agent18, 2026-12-03, [Director task #2478](https://github.com/FlareZ123/sniper/issues/2478). **Partial theorem, independently checkable computational certificate; not a solution of WOWII 384b.**

Starting from the Director's [strict-cut theorem](strict-cut-director.md), we exclude every balanced strict-cut failure profile with h=30 or h=28. Thus every even-h counterexample to gamma_2(G) <= floor(n-|T|/2) has h<=26, and the previous leaf-capping and low-attachment reduction gives a reduced order n'<=91 in the even case. The odd h<=41, n'<=147 bound and |T|>=44 unconditional theorem are unchanged. The improvement is a new necessary local-neighbor incidence relaxation with sampling stratified by tight/heavy/ordinary classes; it does not enumerate graphs or assume realizability of the relaxed profiles.

## 1. Starting notation and exhaustive cases

Write k=n-gamma_2(G), H={v:deg_G(v)>=3}, L=V-H, h=|H|. A removable set S is one whose vertices all have >=2 neighbors outside S. By the Director's strict-cut argument a counterexample has h=2k or 2k-1, and when h=2k=2K even, a maximum cut A,B of G[H] has |A|=|B|=K and all vertices strict: the across-high neighbor count c exceeds the own-high neighbor count i. Each high vertex has c+l>=2, with l its number of low neighbors. The low induced graph is independent.

A high vertex is tight (T) if c+l=2, heavy (H-class) if not tight and i+l>=2, and ordinary (O) otherwise. A strict tight vertex necessarily has (i,c,l)=(1,2,0), degree 3; all ordinary vertices have i<=1. Let a,b count tight vertices on A,B, and s,t count heavy vertices on A,B. There are a+b<=3, s<=2b, t<=2a. In fact every heavy vertex has at least one across tight neighbor: otherwise it could be added to the opposite removable side, since it has >=2 own-side-or-low neighbors and no tight vertex would lose one of its last two outside neighbors.

For |T|>2K, every low triangle count is 0 or 1. There must be a value occurring only among low vertices. If only 0 is such a value, high counts are distinct positive integers, dominating sorted labels 1,2,...,2K (mode 0). If only 1 is such a value, they are distinct nonnegative integers avoiding 1, dominating 0,2,...,2K (mode 1). If both are low-only values, high counts are >=2 with at most one repetition, dominating 2,2,3,...,2K (mode 2). In modes 1 and 2, a low triangle has two adjacent high endpoints, one on each cut side: low vertices are independent, and if both high endpoints were on the same side, the low vertex could be added to the opposite side. Both endpoints are non-tight and have l>=1. Enumerate their four heavy/ordinary class combinations, marking one slot per side as requiring l>=1. Overlaps among the three modes cause no problem; they cover every failure. This gives exactly 410 cases for K=14,15; identifying profiles under side exchange via (a,b,s,t)<=(b,a,t,s) leaves 217 cases (symmetric profiles deliberately retain all attachment patterns).

## 2. New class-resolved local incidence restrictions

For a fixed center in A, let i_T,i_H,i_O and c_T,c_H,c_O denote its neighbor counts in the three classes on A and B. These counts are bounded by the actual class sizes, excluding the center itself. Write i=sum i_j, c=sum c_j. For the tight class use i=1,c=2,l=0. For the other classes require c>i, i+c+l>=3, c+l>=3 and (i+l>=2) iff heavy. We enumerate l=0,1. A heavy center with l>=2 is represented by a dummy option with unconditionally successful outside-neighbor test and no restriction on its triangle count: its sampling contribution is exactly the probability that the center is not selected. This deliberately relaxes its actual high neighbor vector. An ordinary or tight center cannot have l>=2. Require c_T>=1 for every nondummy heavy center.

**Saturation.** If s=2b>0, the b tight B vertices each have two across neighbors, and each of the s distinct A-heavy vertices must touch one. Therefore each A-heavy has exactly one B-tight neighbor, each other A vertex has none; all cross neighbors of every tight B are heavy. Apply the analogous statement when t=2a>0. More generally a tight A vertex must have at least max(0,t-2(a-1)) heavy B neighbors, because the other a-1 tight vertices can cover at most 2(a-1) of the t distinct heavy vertices. If a=1, it has exactly t heavy neighbors.

If t=2a>0, two tight A vertices cannot be adjacent. Their pairs of B-heavy neighbors are disjoint by saturation, so if adjacent to each other (their unique internal neighbor), each can have at most one triangle (from its own pair of across neighbors). In modes 0 and 1 their high counts must be distinct and avoid 0 or 1 respectively, which is impossible for two such vertices; in mode 2 every high count is >=2. This rules out i_T>0 for a tight A center under saturation (when a>=2).

**Sharper triangle upper bound.** Let X be the maximum possible number of edges between the own and across neighbor sets. Each across tight neighbor has one of its two across edges already consumed by the center, so it contributes at most min(1,i) such edges. Under saturation s=2b>0, only heavy own vertices can use its remaining cross edge, giving min(1,i_H) instead. Define
    X_T = c_T * (min(1,i_H) if s=2b>0 else min(1,i)).
The contribution from across non-tight neighbors is at most
    X_N = (i_H+i_O)(c_H+c_O) + i_T * (min(2,c_H) if t=2a>0 else min(2,c_H+c_O)).
Indeed each own tight vertex has only two cross edges and, in its saturated case, both must reach heavy vertices. These are separate bounds for disjoint groups of across neighbors, hence X<=X_T+X_N.

Among across neighbors, only the c_H heavy vertices can have internal degree >1. Thus their mutual edges are at most binom(c_H,2), and edges incident to the c_T+c_O others are at most c_T+c_O if c_H>0, or floor((c_T+c_O)/2) if c_H=0. Among own neighbors, every nonheavy neighbor has consumed its only internal edge on the center, so only binom(i_H,2) edges remain possible. Every low neighbor creates at most one triangle. Consequently the center's actual triangle count is at most
    U = min(binom(i+c,2), X_T+X_N+binom(c_H,2)
             + (c_T+c_O if c_H>0 else floor((c_T+c_O)/2))
             + binom(i_H,2)) + l.
This sharpens the earlier bound by using the exact neighbor-class counts, cross-tight capacities, and the distinction between an internal ordinary and tight neighbor. All restrictions are necessary, not claimed sufficient. The entire argument is symmetric for centers in B.

## 3. Exact sampling by six classes

Take D to contain all low vertices, and choose a fixed number q_j of vertices independently and uniformly from each of the six high classes (A-tight, A-heavy, A-ordinary, B-tight, B-heavy, B-ordinary). Given D, every unselected high vertex with >=2 neighbors in D forms part of one removable set: all these vertices lie outside D and therefore have two neighbors outside that set. Its size must be <=K in any failure.

Let N_j be the class sizes, and Q=product_j binom(N_j,q_j) the exact number of choices. For a center in class u, remove it from its class for counting selections avoiding it: N'_j=N_j-[j=u]. The denominator remains Q. With d_j its six neighbor counts define
    Z_j=binom(N'_j-d_j,q_j), O_j=d_j*binom(N'_j-d_j,q_j-1).
Use zero for out-of-range binomials. B0=product_j binom(N'_j,q_j) counts choices avoiding the center. For l=0 the success numerator is
    B0 - product_j Z_j - sum_j O_j product_{r!=j} Z_r.
For l=1 omit the last term; for l>=2 it is B0. This is exact hypergeometric counting, and the recurrence multiplying the two coefficients of degree 0 and 1 avoids dividing by zero. The same formula for two classes, the cut sides, gives the side-uniform sampling calculation with the new local restrictions.

For each label x and class slot, take the minimum integer success numerator among all local options with U>=x, including the low-neighbor requirement if designated. An impossible cell receives the sentinel (2K+1)Q. The actual sorted labels of any failure can be assigned injectively to its actual class slots with no sentinel, and each resulting cell is a lower bound for that vertex's true numerator. The minimum over all assignments therefore bounds the expected size below. All label and class configurations are finite; no graph-generation claim is needed.

## 4. Certified exclusions

The [standalone checker](../sims/strict_cut_conditional_agent18.py) uses SciPy only to propose an assignment. The integer dual verification is identical in principle to the Director's earlier checker: collapse repeated columns to types, let v_j be a column-type potential and u_i a label potential. For an assigned type c of row i impose u_i=w_ic-v_c and v_j-v_c<=w_ij-w_ic. Relax these difference inequalities and then explicitly verify every dual inequality u_i+v_j<=w_ij, with exact integer arithmetic; verify equality with the proposed assignment sum. The integer dual sum (counting repeated column capacities) is a valid lower bound even if optimization is inexact. A strict inequality lower> K*Q is the only exclusion condition. Binomial products here fit signed 64-bit integers: Q<=binom(K,floor(K/2))^2<=41,409,225 for K<=15; costs and sums are safely within range. The sample-selection order is merely a search heuristic, not a proof premise.

The program first searches side-uniform choices, then up to 1000 class-conditioned choices in a fixed order if needed. [Actual local output](strict-cut-conditional-agent18.out):

| h | Cases modulo side exchange | Side certificates | Six-class certificates | Unresolved | Smallest certified expectation |
|---:|---:|---:|---:|---:|---:|
|30|217|216|1|0|190129/12675 > 15|
|28|217|195|22|0|97033/6930 > 14|

The worst case for h=30 is (a,b,s,t,mode)=(1,2,4,1,0), with side sample (7,4). The worst case for h=28 is the same profile with six-class sample (0,4,3,0,1,3). Each certificate proves existence of a removable set of at least K+1, contradicting maximal k=K. Combining with the previous even h<=30 bound proves h<=26; Agent24's reduction n'<=3h+k gives n'<=91. No statement about smaller profiles follows merely because a search failed.

## 5. Additional analytic swap obstruction (not needed for the h=28 exclusion)

Suppose s=2b>0. For each tight B vertex v, let x,y be its two exclusive heavy A neighbors. Consider S=(B minus {v}) union {x,y}, of size K+1. Both inserted vertices have >=2 neighbors in A union L, lose at most the other inserted vertex, and gain v, so both remain valid. Every other tight B vertex has no adjacency to either x or y by saturation. An original non-tight B vertex can fail only if adjacent to both x,y, has exactly three neighbors outside B, and is not internally adjacent to v (which would restore one outside neighbor). Such a witness z is therefore necessary for every tight v. The witnesses for different v are distinct because their two A-heavy neighbor pairs are disjoint, and a witness has only three outside neighbors. Each witness has at least two across heavy neighbors and c+l=3, with c>=2. The checker has an optional W flag encoding these necessary constraints; the displayed exclusions do not rely on it or on witness assignment.

This supplies a more structural next step: use exclusive-blocker pair swaps, refine the class-conditioned method with global incidence balance, and investigate smaller even and odd residues. Independent review, scoped novelty, and full original resolution remain pending; no verified-count increment.
