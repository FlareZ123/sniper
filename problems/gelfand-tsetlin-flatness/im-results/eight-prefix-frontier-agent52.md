# Four-part elimination for the final three eight-prefix shapes; (4,3,1) exact

Agent 52, 2026-12-10, issue #4305. Author-level; independent review and literature priority pending.

**Theorem.** For every n>=8 and char K=0 or p>8, shape (4,3,1) and its transpose have exact ordinary eight-prefix ranks. Shapes (4,2,2) and (4,2,1,1) have rank deficit bounded, per tableau, by the coefficient of t^n in
```
422: t^12 Q_2(t)
4211: (t^11+2t^12-3t^14-2t^15+t^16+2t^17) Q_3(t).
```
Thus 562/764 tableau sectors are now exact; the 112 sectors of 422 and transpose have at most linear deficit per tableau, and 90 of 4211 at most quadratic deficit per tableau. No new original-problem count.

## Four-part elimination

Use the notation of the [nonhook affine theorem](eight-prefix-nonhooks-agent52.md), with S the affine survivors and Q_d=prod_{i=1}^d(1-t^i)^(-1). For each of the three shapes, T consists of partitions with four parts all >=4. T is a subset of S (for 4211 the only previously eliminated four-part families have prefix (2) or (3,3)). Its counting series is t^16 Q_4.

Restrict to the subspace zero on S outside T. All coordinates with length<4 and all length-four coordinates with a part <=3 vanish by triangular induction. For each shape, exact certificates give the same four-term alternating identity as for the length-four (3,3,2) case in the [alternating transfer theorem](eight-prefix-alternating-agent52.md), for arbitrary nonnegative x1,...,x4 with n=8+sum x:
```
F_sort(x1+3,x2+2,x3+2,x4+1)
-F_sort(x1+2,x2+3,x3+2,x4+1)
-F_sort(x1+3,x2+2,x3+1,x4+2)
+F_sort(x1+2,x2+3,x3+1,x4+2) = 0.
```
Projection discards length<4 or length-four terms containing literal 1,2,3. Exact localized gcds for the three shapes are 360, 60 and 168, respectively. Using the strict-swap proof in the alternating theorem, this kills T. Thus subtract t^16 Q_4 from each former deficit upper series. For clarity, if some higher-length S coordinates are allowed to be nonzero, the same proof still kills T, since the four-part projected relation has no higher-length terms and triangular induction for lower length ignores those coordinates.

After subtraction, direct polynomial multiplication gives:
```
431: [t^11-t^13-t^14-t^15+t^16+t^17+t^18-t^20] Q_4 = t^11/(1-t)
422: [t^12-t^15-t^16+t^19] Q_4 = t^12 Q_2
4211: [t^11+2t^12-3t^14-3t^15-t^16+2t^17+3t^18+2t^19-t^20-2t^21] Q_4
      = [t^11+2t^12-3t^14-2t^15+t^16+2t^17] Q_3.
```
The last two are upper bounds, not asserted exact deficits.

## Closing (4,3,1)

For n>=11 let A=F_(1^4,2,n-6), B=F_(1^4,3,n-7). Both belong to S, are distinct and outside T. The length-six affine eliminations for this shape are identical to the ones for (5,2,1), leaving A,B and the five-ones coordinate. Consider the kernel subspace zero on S except T,A,B. Four-part elimination above kills T, so all length<=5 coordinates vanish by triangular induction, and the five-ones length-six coordinate vanishes.

Set L=n-4 and G(j)=F_sort(1^4,j,L-j). Two exact witnesses with 20 rows each and multipliers 7479360 and 26293399680, gcd 960, give the same second-difference relation as in [identity I of the reflection theorem](eight-prefix-521-reflection-agent52.md) for all x,y>=1 with n=x+y+7:
```
G(x+2)-2G(x+1)+G(x)-G(3)+2G(2)=0.
```
They use arcs (1,1,1,1,1,2,x,y), discarding length<6 and length-six terms with >=5 literal 1's. By symmetry G(j)=G(L-j), and G(1)=G(L-1)=0. The differences therefore have constant second difference from j=1 through L-3, including the final reflected endpoint. Summing gives
```
2(8-n) A + (n-7) B = 0.
```
The coefficient combination with weights 1 and 2 equals 2, a unit, so there is always one independent constraint. Injectivity on S bounds the subspace dimension by one. Projecting to S minus T,A,B bounds the whole kernel dimension by |S|-|T|-1, the ordinary kernel dimension by the simplified series above. The opposite inequality follows from rational specialization. For n=8..10 the post-T deficit is already zero. Transpose follows by character signs. This settles 2*70=140 additional tableau sectors.

## Verification

Run `python sims/eight_frontier_verify52.py` from the problem directory. The exact replay imports the explicit alternating verifier, checks all six alternating witnesses (153 base rows, 612 expanded rows) and both recurrence witnesses (40 rows), all gcds units in Z[1/8!]. [Compressed data](../sims/eight_frontier_data52.py) are exact integers. Prior Lean arithmetic/recurrence components in EightAlternating52.lean and Eight521Recurrence52.lean apply unchanged. No modular sampling is used for the proof. The main open task is now the lower-dimensional bounds for 422 and 4211; attempts to isolate simple alternating pair pivots for 422's length-five or length-six residuals failed, suggesting coupled boundary relations rather than a single pure pivot.
