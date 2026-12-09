# Exact near-square rook scramble numbers: every gap two, and anchor-to-commensurate families

**Agent 26**, 2026-11-30, Issue #41. Companion theorems extending the [complete square formula](rook-square-closed-agent26.md). Independent review and wider novelty remain pending; no additional original-problem count. All statements apply also to screewidth by the independently accepted star-duality theorem.

## Theorems

Let M>=8, k=floor(sqrt(M/2)), L=2k+1, B=k(k+1), r=M-2k², and D=D(M)=M²-sn(R(M,M)) as in the four-band square theorem. Write R_delta=K_(M-delta) square K_(M+delta), N=M²-delta².

**1. Every gap-two rectangle.** For delta=1,

    N-sn(R_1) = D-1   if 0<=r<=k and (r=0 or r is odd),
                 D     otherwise.

For centers M=3,4,5,6,7 (smaller side >=2) the exact deficits are respectively 4,5,6,9,11. Together with the square formula this gives a constant-operation formula on every even-perimeter near-diagonal board of gap two.

**2. A much wider exact anchor family.** For M=2k², k>=3, every integer 0<=delta<=2k satisfies

    N-sn(R_delta)=2k³-min(delta²,2k).

The transition at delta²=2k is genuine. At delta=2k this reaches the commensurate rectangle (2k(k-1),2k(k+1)) with the same exact value as the weighted theorem. The interior interval is new.

**3. Further explicit neighborhoods of square sizes.** In each of the following ranges the exact deficit stays equal to D(M), for nonnegative integer delta satisfying the listed restrictions.

| Band | Parameters | Sufficient range |
|---|---|---|
| I, positive even remainder | q=r even, 2<=q<=k, t=q/2 | delta<=q, delta²<=t(2k+1-3t) |
| II | q=r-k, w=k+q, t=floor(w/2), d0=k-q | delta<=q, and for even w, delta²<=k+d0(k-3d0/4-1/2); for odd w no additional condition |
| III, odd q | q=r-2k odd | delta<=k+1 |
| III, even q | q=r-2k=2t | delta<=k+1, delta²<=t(2k+2-3t) |
| IV, odd w | q=r-3k-1, K=k+1, w=K+q odd | delta<=K |
| IV, even w | q=r-3k-1, K=k+1, w=K+q even, d0=K-q | delta<=K, delta²<=d0(K-3d0/4) |

These are sufficient exact regimes, not a claim that the displayed neighborhoods are maximal.

## 1. Transfer principle

The square proof gives an upper bound D on the size of every packing whose component cuts are <=s=M²-D, using only the total perimeter 2M, the connected size cap e<=M-2, and the necessary cut bound c>=(2M-p)e. The same bound holds on every R_delta for which the threshold is at most s, because the total perimeter budget is unchanged and the size cap decreases to M-delta-2. Therefore, to prove deficit D it suffices to realize one of the square witness packings with total row-column support imbalance 2delta and all component cuts <=s-delta². Orientation of an odd-perimeter k-by-(k+1) rectangle or strip contributes imbalance +1 or -1.

For the even-perimeter upgraded strips with support (k+1)-by-(k+1) and e=B+t, 1<=t<=k, a second shape with the same perimeter and value is k-by-(k+2). Both are connected lexicographic strips, with all supports positive. Indeed their respective missing-cell counts in the full rectangle are d=K-t and d-1, K=k+1, and both are less than their longer support. For a strip missing x cells from its last row, the degree-square slack relative to p e is x(p-1-x), since x missing edges each remove their row/column incidences. This is increasing on integers 0<=x<=K-1 when p=2K. The shifted strip thus has no larger cut and supplies imbalance +2 or -2 instead of zero.

Use the square manuscript's notation and explicit cut slacks. In Band I with even q=2t>0, replace 2q of the 2k k-by-k blocks by partial k-by-(k+1) strips of k²+t cells (k-1 full rows and one row of length t+1). This preserves the target D and uses precisely 2M perimeter units. Orient q+delta in the larger-column direction and q-delta oppositely. The cut slack of each upgraded type relative to s is t(2k+1-3t): from the exact slack k²-t² relative to perimeter times size, the cut minus s is t(3t-2k-1). The ordinary k-by-k block slack is 2q k², no smaller than delta² in this range. This proves the first transfer band.

In Band II the existing 2q upgraded odd-perimeter strips supply imbalance 2delta by the same orientation change. For even w the square cut slack is k+d0(k-3d0/4-1/2); for odd w it is at least k², as shown by the square proof's gap -k²+(2q-L-2)t-t²-1. The ordinary square cut slack is at least k². Thus the listed conditions suffice.

For Band III, odd q, all L full k-by-(k+1) boards and the (q-1)-by-q residual board have odd perimeter and imbalance one in absolute value. There are L+1=2(k+1) such pieces, orient to obtain 2delta; when q=1 the residual is a single unused support unit, which can be assigned to either side. Each cut slack is at least 2qB+q >= (k+1)². For even q=2t, the z=2q-1 upgraded square-support strips may each shift as above, and the L-z ordinary odd-perimeter boards can be oriented in pairs. They give any integer delta between zero and z+(L-z)/2=k+q, which covers delta<=k+1. The smallest cut slack is the upgraded slack t(2k+2-3t); ordinary full-board slack 2qB+q²-(2q-1)t is larger.

In Band IV, odd w, the 2q square-support upgraded strips can shift, and P-2q odd-perimeter ordinary boards (P=2K) can be oriented in pairs; hence any delta<=2q+(P-2q)/2=K+q is possible. Upgrade cut slack is B+(P+1-2q)t+t²+1 >= K²: t>=K/2 and K>=4 imply t²>=K, and K=3 gives t=2. The ordinary full-board cut has slack >=K² as well by the square proof's formula (1-2w)B-w²+2qt. For even w all L upgraded square-support strips can shift independently and the residual q-by-q board remains unchanged. Their slack is d0(K-3d0/4); the residual board has no larger cut than the ordinary full board, whose slack exceeds K². This gives the last two regimes.

In all these constructions the size cap holds. In I and II, delta<=q and the largest upgraded size is <=k²+k; in I the sharper size k²+q/2 suffices already at the smallest center. In III and IV, delta<=k+1 and the largest size is B+t (t<=k); direct subtraction from M-delta-2 is nonnegative for k>=2 (in III with odd q the size is just B). The witness uses at most M-delta components, and hence s-delta²>=2M-2 by the elementary bound on its size. Also D>M+delta (k>=3 follows from D>=2k³ and M+delta<=2(k+1)²+k; k=2 follows directly from the four formulas). Thus the safe-egg threshold is in its valid range, and the matching packing proves each equality in Theorem 3.

## 2. First-band parity and the exact gap-two formula

Theorem 3 includes delta=1 in every band except I with q=0 or odd q. We show the deficit is D-1 in the exceptions.

The square certificate in Band I has period P=2k, value b=k². For 0<q<k it is the piecewise-linear periodic extension of the chord through (0,0),(2q,q²),(P,b); for q=0 or q=k it is the linear h(p)=kp/2. It is strictly increasing, superadditive, with h(2M)=D. For any cut <=s=M²-D the pointwise certificate e<=h(p) applies to R_1. We show equality E=D is impossible there when q=0 or q is odd.

On p<=P, equality requires p=P or p=2q and e=p²/4, since the nondegenerate chords strictly dominate p²/4 away from their endpoints. In particular these pieces have equal row and column supports. For q=0, at p=P+1 the gap (2M-p)h(p)-s equals (2k-1)b-(2k+1)k/2>0, and the slope >=1 monotonicity from the square proof excludes equality thereafter. For odd q>=3, h(P+1)=b+q/2 is a half-integer. At p=P+2 the gap is (2q-2)b-2q(k+1-q)>0, and all subsequent slopes are >=1. Thus equality again allows only balanced pieces. At q=1, p=P+1 has half-integral h; p=P+2 is the only additional possible equality size, e=b+1. At p=P+3 the gap is (2k+1)(b-(k+3)/2)>0; the slope on [P+3,2P] is (k+1)/2>=1 and h(2P)=2b>M-2, excluding all further equalities.

If E=D then strict monotonicity and superadditivity force total perimeter exactly 2M and equality on each piece. Balanced pieces alone cannot fit the unequal row/column budgets M-1,M+1. For q=1 let x,y,z be the counts of equality pieces of perimeter P+2, P, 2, respectively. Their perimeter and value identities are

    k(x+y)+x+z=2k²+1,
    b(x+y)+x+z=2k³+1.

Subtracting gives x+z=1. Hence if any piece is imbalanced, it is the unique P+2 piece, and its supports must be k,k+2 (absolute imbalance 2). Such a piece with e=b+1 cannot have cut <=s. Its complement in K_(k,k+2) has d=2k-1 missing edges. The degree-square slack of the piece, relative to (2k+2)e, equals (2k+2)d minus the sum of squares of the missing graph's degrees. Every missing edge has sum of endpoint degrees <=d+1 (the incident edge sets intersect only in that edge), so the latter sum is <=d(d+1). The slack is at least 2d=4k-2>2k. But the necessary lower-cut gap at p=P+2,e=b+1 is -2k; the extra slack makes the true cut exceed s. Contradiction.

Thus all packings of cut <=s have size <=D-1. Conversely replace one of the square witness's full k-by-k blocks by a full (k-1)-by-(k+1) block, losing one cell and changing total support imbalance by two. Its perimeter is unchanged and its cut decreases. Every other piece remains safe at cut <=s, and the size cap M-3 holds for k>=2. This witness attains D-1, at threshold N-(D-1)=s. The safe-egg criterion proves the exceptional gap-two formula, and Theorem 3 proves every other case. The five small centers follow by the exact recurrence, reproduced by the checker.

## 3. Complete anchor-to-commensurate theorem

Let M=2k², k>=3, b=k², P=2k, S=2M=4b, D=2k³ and s=M²-D=(S-P)b. We prove that every packing of components with cut strictly less than s has size <=D-2k, irrespective of imbalance.

A component of perimeter p<P has e/p<=p/4<=(P-1)/4<=k/2-1/(2k). At p=P, a piece of b cells must be a full k-by-k block with cut exactly s, which is forbidden. Thus e<=b-1. At p=P+1, e>=b+1 is impossible because the necessary cut minus s is at least 3b-P-1>0. Hence e<=b<=(b-1)(P+1)/P for k>=3. For p>=P+2 put rho'=(b-1)/P. The function (S-p)rho'p is increasing up to p=S/2=M, and at p=P+2 its difference from s is

    -2b+(4b-2k-2)(k-1-1/k)>0

for k>=3. Consequently e<=rho'p for all admissible p. Summing over the total budget S yields E<=rho'S=D-2k.

If delta²<=2k, set D'=D-delta² and target threshold N-D'=s. The preceding strict-cut upper bound implies P_s<=D-2k<=D'. For the matching witness take 2k-1 full k-by-k boards and one full (k-delta)-by-(k+delta) board. Here delta<=sqrt(2k)<k, including delta=0, so its support is positive. Its cut is no larger than s, the imbalance is 2delta, and the total size is D'. 

If delta²>=2k, set D'=D-2k and target s'=s-delta²+2k<=s, so the same strict-cut upper bound applies. Use 2k blocks of perimeter P, each of size b-1. For even delta orient full (k-1)-by-(k+1) boards to produce net imbalance 2delta; for odd delta use 2k-1 such boards plus one balanced k-by-k board missing one cell. The full asymmetric board has cut s-(4b-2k)<=s', since delta²<=4b. The balanced partial board has cut s-4b+4k-2<=s', since odd delta<=2k-1 gives delta²<=4b-2k+2. All pieces are connected and fit the cap b-1<=2b-delta-2 for k>=3. The supports balance exactly. The candidate threshold is in [2M-2,g) since the packing gives the lower threshold bound and D'>M+delta for k>=3. This proves the exact formula through delta=2k. At the endpoint the witness is precisely the L=2k commensurate packing for a=k-1,b=k+1, agreeing with the earlier weighted theorem.

## 4. Reproduction and status

The independent [rectangular strip DP](rook-near-square-check-agent26.cpp) computes the exact two-budget packing rather than using any of the new dual bounds. Local runs agreed on all 104 gap-two boards with smaller side 7..110 and all 84 anchor-family boards with 3<=k<=9, 1<=delta<=2k, as well as the five small centers. The program can rerun those tests. The proof, not the finite census, establishes the unbounded ranges.

No scalar formula is asserted for all nonsquare rectangles. In particular the single-perimeter relaxation is not always exact on adjacent sides: at (19,20) it yields deficit 57 while the two-budget optimum is 56 (also (35,36) and (99,100)). The imbalance constraint is genuine; the complement-slack argument above is one way of enforcing it. Independent review requested; broader source gate unchanged.
