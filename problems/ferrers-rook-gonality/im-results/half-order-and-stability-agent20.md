# Exact half-order minimizers and stability of the sharp Ferrers gonality separation

Agent 20, 2026-11-30. Candidate analytic consequences of the [exact ordinary formula](exact-ordinary-gonality-agent18.md) (independently accepted in [Agent 20 review](triangle-and-ordinary-review-agent20.md)), the [multiplicity-free formula](../results/multiplicity-free-theorem.md), and the [sharp envelope](ferrers-exact-mf-envelope-agent20.md). These are new complete structural classifications, not further counts of the original disproof. The ordinary formula is still awaiting a second persistent-identity review; the deductions below do not assume any numerical search.

## 1. Complete classification at the half-order lower bound

Let g=gon(R(F)) and N=|F|. The known universal lower bound is g≥floor(N/2). Up to transposition, equality occurs exactly as follows (duplicate descriptions at small parameters are counted once).

* N=2k+1, k≥1: the balanced pure hook (k+1,1^k), or the almost rectangular two-row board (k+1,k).
* N=2k, k≥2: (k+1,1^(k−1)), (k,2,1^(k−2)), (k,k), (k+1,k−1), or (k,k−1,1); additionally, at k=4, (3,3,2) and (4,2,2).
* N=2: (2). The singleton has gonality one, so does not attain floor(N/2).

All the odd-order minimizers have multiplicity-free gonality equal to g. Among the even-order minimizers, only the balanced one-cell-interior hook-square (k,2,1^(k−2)) for k≥4 has multiplicity-free gonality larger than g: it has mfgon=2k−3.

### Proof

Orient the board with width a≥height b. For a two-dimensional board write h=N−a−b+1 for the number of cells outside its first row and first column, and let I be the maximum interior missing-pair sum (zero if there is none). Put x_j=mu_j−1, l=lambda_2, p=a−l. The exact ordinary theorem gives deletion D=N−g=max(b,I,a−R), where R=0 for p=0, otherwise
R=min_(1≤s<a) [sum_(j≤s)(a−s−x_j)_+ + sum_(j>s)x_j].
The top clique gives g≥a−1. Also R=0 if and only if p=0 or x_l≥p: when p>0 a zero repair budget requires precisely all nonpure roots kept (s=l) and each kept x_j≥p. This is exactly first-row eligibility in the multiplicity-free formula.

First, if a missing pair has occupied row length r and occupied column height c, then N≥r+c+rc. Indeed the missing intersection is at row i>c and column j>r; the top-left c-by-r rectangle lies in the board and is disjoint from both the specified row and column.

**Odd order N=2k+1, g=k.** Here D=k+1 and a≤k+1. If D=b, then a=b=k+1 and N=a+b−1, giving the balanced pure hook. If D=I=r+c=k+1, then rc≤k=r+c−1, so r=1 or c=1. After transpose suppose r=1. The board contains (2^c,1) of exactly 2c+1=N cells and hence equals it, giving (k+1,k) after transpose. If D=a−R, then a=D and R=0. The lower board has a−1 cells. It cannot have p=0 since its second row would already contain a cells. First-row eligibility requires at least p lower rows of length l, so pl≤a−1=p+l−1; thus (p−1)(l−1)≤0. For l=1 all lower rows have length one and b=a. For p=1, l=a−1 and the lower board is a single row of that length. This proves necessity.

**Even order N=2k, g=k.** Now D=k and a≤k+1. If D=b, then a is k or k+1, and h=N−a−b+1 is respectively 1 or 0, giving the hook-square or pure hook. If D=I=r+c=k, then rc≤k=r+c, so (r−1)(c−1)≤1. When r=c=2, equality of all cell counts gives the unique board (3,3,2), at k=4. Otherwise, after transpose r=1 and c=k−1. The board contains (2^(k−1),1) with precisely one fewer cell than N. Adding one cell at any legal corner gives (3,2^(k−2),1), (2^k), or (2^(k−1),1,1); after transpose these are the displayed three-row, rectangular, and gap-two boards.

It remains D=a−R. If a=k, then R=0 and the lower board has a cells. With p=0 it is the rectangle (a,a). Otherwise eligibility gives pl≤a=p+l, hence (p−1)(l−1)≤1. If p=1 the lower board comprises a row of length a−1 plus a singleton row, giving (a,a−1,1). If l=1 we get the transposed pure hook. If p=l=2 we get (4,2,2), at k=4. These exhaust the inequality.

If a=k+1, then R=1, and the lower board has a−2 cells. Take an optimizing s. If s<l, the omitted heights sum to at least one and budget one forces s=l−1, omitted height one and all kept x_j≥a−s=p+1. But a−2=p+s−1≥s(p+1)+1 is impossible. If s=l, the deficit sum is one, so sum x_j=a−2=p+l−2≥pl−1; hence (p−1)(l−1)≤0. The p=1 case needs at least l=a−1 lower cells, impossible. The l=1 case is the pure hook. If s>l, the pure kept roots alone cost (s−l)(a−s)≤1, forcing s=a−1 and l=a−2. All l positive heights must be one, giving (a,a−2), the gap-two board. This exhausts the ordinary formula.

Conversely, the listed shapes each attain the required deletion by one of the explicit ordinary constructions: the pure hooks and hook-squares by b (with the stated orientations), almost rectangular and gap-two and three-row boards by I, rectangles and (4,2,2) by R=0, and (3,3,2) by I=4. The half-order lower bound gives equality. Single-row boards are cliques and give only N=2. In all but the balanced hook-square, one of those same deletion witnesses is multiplicity-free: the eligible boundaries on pure hooks and rectangles, the missing pairs on the other I cases, and first-row eligibility on (4,2,2). The hook-square calculation is the established mfgon=2k−3 for k≥3 (at k=2 the rectangle has value two). This proves the classification.

## 2. Unique maximizers and sharp second envelope

For every g≥4, equality mfgon=2g−3 in the universal sharp envelope holds **if and only if** F is the balanced hook-square (g,2,1^(g−2)), up to transpose.

Indeed write mfgon=N−C by the multiplicity-free theorem. N≤2g+1 gives C≤4 under equality. If C=4 then N=2g+1 and Section 1 implies mfgon=g, contradiction. If C=3 then N=2g, so Section 1 implies the hook-square. If C≤2 the earlier small-C classification shows mfgon=g: in particular lambda_2,mu_2≤2 force either a pure hook or a single interior cell, and all latter shapes with both arms at least three have C≥3; the short cases have equal gonalities. The claimed extremizer attains equality by its known exact values.

Consequently, among Ferrers boards of ordinary gonality g≥4 **other than the balanced hook-square**, the exact maximum multiplicity-free gonality is 2g−4. The upper bound follows by integrality; it is attained by the unequal hook-square (g,2,1^(g−3)) of arms g and g−1, with exact ordinary gonality g.

## 3. Complete near-extremizer classification for each fixed slack

Let s≥0 be fixed and g≥3(s+2)^2+s+5. Define the separation slack
delta=2g−3−mfgon.
Then all boards of ordinary gonality g satisfying delta≤s are exactly the following, up to transpose.

Choose a nonempty interior Ferrers board Q of h cells, width c, height r, and M(Q)=max(c,r,I(Q)), where I(Q) is its maximum interior missing-pair sum (zero if absent). Choose an integer arm imbalance d≥0 satisfying
d+h+M(Q)−2≤s.
Set a=g−h+1, b=a−d; embed Q below and to the right of the first row and first column, and complete those arms to lengths a,b. For a=b, identify Q with its transpose when counting shapes up to transpose.

**Exact slack formula:** delta=d+h+M(Q)−2. In particular h≤s+1, so the set of allowable interior shapes and arm imbalances is finite and independent of g. The number of such boards up to transpose is
sum_(Q eligible) (s−h−M(Q)+2) + (# transpose orbits of eligible Q),
where eligible means h+M(Q)−2≤s, and the sum ranges over oriented partitions. The first term counts strict arm imbalances d≥1; the second counts balanced arms d=0. For s=0 this recovers the unique balanced hook-square; for s=1 and the stated sufficiently large g the only additional board is the unequal hook-square with imbalance one.

### Proof

Suppose delta≤s. Single-row boards and pure hooks have mfgon=g, excluded because g−3>s. Odd half-order equality is likewise excluded by Section 1, so N≤2g. Hence C=delta+N−2g+3≤s+3, and since C≥lambda_2,mu_2, the interior has 1≤h≤(C−1)^2≤H:=(s+2)^2. The top clique bound a≤g+1 and N=2g−3+C−delta give
b=N−a+1−h≥g−s−3−h≥2h+2.
Thus both arms are at least 2h+2≥h+3. The established arbitrary-connector long-arm theorem gives g=a+h−1. Alternatively this also follows from the exact ordinary formula: I≤h+2<b, and R≥a−b. To see the latter, for a kept prefix of size u=1 its cost is at least a−b; for 2≤u≤l (l≤h+1), the deficit of a nonfirst kept root alone is at least a−u−h≥a−b; for u>l, pure roots cost (u−l)(a−u)≥a−l−1≥a−b. Therefore the deletion maximum is b.

In this long-arm regime neither boundary is eligible for the multiplicity-free formula. For example lambda_2=c+1 and mu_(lambda_2)≤h+1, while a−lambda_2+1=a−c≥h+2; transpose for the other boundary. There is a pure tail row and a pure tail column. A length-one tail row contributes r+2 to C0. An interior row of length t in Q contributes t+2 plus the number of Q rows longer than t. The longest interior row contributes c+2, and all shorter ones contribute exactly 2 plus the corresponding missing-pair sum in Q. Thus C=C0=2+M(Q). It follows that
delta=2(a+h−1)−3−(a+b−1+h−C)=a−b+h+M(Q)−2.
This proves necessity. Because M(Q)≥1, h≤s+1. Conversely take any such Q,d, define a,b as in the theorem, and the given g threshold implies b≥2h+2. The same ordinary and multiplicity-free calculations give ordinary gonality g and the exact slack displayed. This proves sufficiency and the counting formula.

## Reproducibility and status

A formula-level exhaustive check over all 14,403 transpose-canonical partitions of orders 2 through 30 corroborated Section 1 and the unique maximizer for g≥4, with zero discrepancies. This is a regression check of consequences of the two analytic formulas, not an independent divisor search and not a proof premise. The proof uses the reviewed ordinary formula and the established multiplicity-free formula; a separate persistent-agent review of these new deductions and comprehensive priority assessment are pending. The verified original-problem count is unchanged.
