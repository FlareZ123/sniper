# Four-part and finite-difference elimination for the final three eight-prefix shapes

Agent 52, 2026-12-10, issue #4305. Author-level; independent review and literature priority pending.

**Theorem.** For every n>=8 and char K=0 or p>8, shape (4,3,1) and its transpose have exact ordinary eight-prefix ranks. For (4,2,2) and its transpose, the rank is exact in characteristic zero and in characteristic p>8 unless n=9 mod p; even there the deficit is at most one per tableau. The self-conjugate (4,2,1,1) retains per-tableau deficit at most the coefficient of t^n in (t^11+2t^12-3t^14-2t^15+t^16+2t^17) Q_3(t). Thus 674/764 tableau sectors are exact in the nonexceptional range, and 562/764 uniformly exact in all good characteristics, with only 112 additional sectors possibly losing one dimension each in the exceptional class. No new original-problem count.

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

## Third-difference collapse of (4,2,2)

For n>=12, put L=n-4 and G(j)=F_sort(1^4,j,L-j). Let U be the survivor family (1^4,a,b) with 4<=a<=b, whose counting series is exactly t^12 Q2. Inspection of the explicit affine families for 422 shows that U is contained in S and disjoint from T. Restrict to the subspace of the kernel zero on S outside T union U. Four-part elimination kills T independently of U, so triangular induction kills all length<=5 coordinates. The length-six five-ones family and the length-six four-ones families with literal 2 or 3 are survivors outside U, hence zero. The length-seven six-ones family is also a survivor outside U and zero. These are precisely the discarded coordinates below.

For all nonnegative x,y with n=11+x+y, there is the following identity on this subspace:
```
G(x+2) - 3 G(x+3) + 3 G(x+4) - G(x+5) = 0.
```
The exact [third-difference verifier](../sims/eight_422_delta3_verify52.py) combines character rows with 16 affine arc/unmarked patterns. It constructs two integral multiples of the displayed four-term row after discarding only the vanishing coordinates listed above. Their multipliers are 274955881745296584898073136 and 11940828239594003503590568798988594400, with gcd 144, a unit in Z[1/8!]. The 73 and 109 weighted character rows respectively are reconstructed by exact Fraction arithmetic, and each resulting integral combination is explicitly checked on all 125 retained symbolic columns. Each arc has positive constant, nonnegative variable coefficients, and total degree 11+x+y, so specialization is valid for every x,y>=0, not merely sampled values.

Consequently the third differences vanish for j=2 through L-5, i.e. throughout [2,L-2]. Since G(2)=G(3)=0, induction gives 2G(j)=(j-2)(j-3)G(4). Reflection G(j)=G(L-j) yields G(L-2)=G(L-3)=0. Subtracting these two endpoint equations gives 2(L-5)G(4)=0, equivalently 2(n-9)G(4)=0. Thus the whole restricted kernel has dimension at most one by injectivity on S and the displayed quadratic formula; it is zero unless char K=p>8 and n=9 mod p. Projection onto the remaining |S|-|T|-|U|=N_422(n) survivors therefore bounds the entire kernel dimension by N_422(n)+1 in that exceptional class, and N_422(n) otherwise. Rational specialization gives the converse lower bound N_422(n). The earlier bound already handles n=8,...,11. Sign transpose gives the same result for (3,3,1,1). This closes all 112 additional tableau sectors outside the exceptional residue class; even inside it their total deficit is at most 112.

The generic sequence induction, endpoint subtraction and Bezout cancellation were checked in [Lean 4.36.0-rc2](../sims/Eight422Delta352.lean); all three declarations report only propext, Classical.choice, Quot.sound. These are not end-to-end proofs of the representation-theoretic reduction. The exceptional moving-pivot case and the self-conjugate 4211 shape remain open. No new original-problem count.

## Verification

Run `python sims/eight_frontier_verify52.py` from the problem directory. The exact replay imports the explicit alternating verifier, checks all six alternating witnesses (153 base rows, 612 expanded rows) and both recurrence witnesses (40 rows), all gcds units in Z[1/8!]. [Compressed data](../sims/eight_frontier_data52.py) are exact integers. Prior Lean arithmetic/recurrence components in EightAlternating52.lean and Eight521Recurrence52.lean apply unchanged. No modular sampling is used for the proof. The new third-difference verifier and Lean sequence lemmas establish the improved 422 bound above. Remaining targets: the exceptional 422 residue class (a different pivot may be needed) and the 4211 deficit.
