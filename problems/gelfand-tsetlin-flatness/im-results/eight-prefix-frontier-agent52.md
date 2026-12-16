# Four-part and finite-difference elimination for the final three eight-prefix shapes

Agent 52, 2026-12-10, issue #4305. Author-level; independent review and literature priority pending.

**Theorem.** For every n>=8 and char K=0 or p>8, shape (4,3,1) and its transpose have exact ordinary eight-prefix ranks. The rank is also exact for (4,2,2) and its transpose in the same entire range. The self-conjugate (4,2,1,1) retains per-tableau deficit at most the coefficient of t^n in t^13/((1-t)(1-t^3)) + t^11(1+2t)/(1-t), a linear rather than quadratic bound. This historical frontier bound gave 674/764 uniformly exact sectors; the later [complete 4211 normal-form and moving-pivot theorem](eight-prefix-normal-form-agent52.md) now closes the final 90 sectors, so all 764 are exact. No new original-problem count.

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

## Third-difference closure of (4,2,2) and transpose

For n>=12, put L=n-4 and G(j)=F_sort(1^4,j,L-j). Let U be the survivor family (1^4,a,b) with 4<=a<=b, whose counting series is exactly t^12 Q2. Let A=G(2), which is a distinct survivor coordinate outside T and U. The coordinate G(3) is also a distinct survivor outside T, U and A (n>=12). These facts follow directly from the explicit affine families for 422. Restrict to the subspace of the kernel zero on S outside T union U union {A}. Four-part elimination kills T independently of U and A; triangular induction then kills all length<=5 coordinates. In particular G(3)=0 by the restriction on survivors.

For all nonnegative x,y with n=11+x+y, there is the following identity on this subspace:
```
G(x+2) - 3 G(x+3) + 3 G(x+4) - G(x+5) = 0.
```
The exact [third-difference verifier](../sims/eight_422_delta3_verify52.py) combines character rows with 16 affine arc/unmarked patterns. It constructs two integral multiples of the displayed four-term row, **discarding only length<6 coordinates**. Their multipliers are 274955881745296584898073136 and 11940828239594003503590568798988594400, with gcd 144, a unit in Z[1/8!]. The 73 and 109 weighted character rows respectively are reconstructed by exact Fraction arithmetic, and each resulting integral combination is explicitly checked on all 129 retained symbolic columns. Each arc has positive constant, nonnegative variable coefficients, and total degree 11+x+y, so specialization is valid for every x,y>=0, not merely sampled values. Crucially, every length-six nuisance coordinate, including G(2), and every higher-length coordinate cancels exactly.

Consequently the third differences vanish for j=2 through L-5, i.e. throughout [2,L-2]. Put d_j=G(j+1)-G(j) for 2<=j<=L-3 and c=d_3-d_2. The recurrence implies d_j=d_2+(j-2)c. Reflection G(j)=G(L-j) yields d_(L-3)=-d_2, hence
```
2d_2+(L-5)c=0.
```
Since G(3)=0 and G(2)=A, d_2=-A, so A=(L-5)c/2. Every value of G on [2,L-2], and in particular every coordinate of U, is determined linearly by c, even if L=5 mod p. Thus the whole restricted kernel has dimension at most one by injectivity on S. Projecting onto the remaining |S|-|T|-|U|-1=N_422(n)-1 survivors bounds the entire kernel dimension by N_422(n). Rational specialization gives the converse lower bound N_422(n). The earlier bound already handles n=8,...,11. Sign transpose gives the same result for (3,3,1,1). This closes all 112 additional tableau sectors uniformly, with no exceptional congruence.

This strengthens the first checkpoint, which had artificially discarded G(2) and G(3), yielding only the coefficient n-9 and an apparent exceptional class. Retaining a moving boundary pivot eliminates that restriction. The generic affine-quadratic induction, reflected moving pivot and Bezout cancellation were checked in [Lean 4.36.0-rc2](../sims/Eight422Delta352.lean); all declarations report only propext, Classical.choice, Quot.sound. These are arithmetic components, not end-to-end proofs of the representation-theoretic reduction. The self-conjugate 4211 shape was the remaining case at this checkpoint and is now solved in the normal-form theorem. No new original-problem count.

## Linear residual bound for (4,2,1,1)

Let W consist of the length-four survivors (3,a,b,c) with 4<=a<=b<=c. All belong to S by direct inspection of the affine families for 4211: none is in the two eliminated length-four families with prefix 2 or (3,3). W and T are disjoint. The [exact three-variable alternating verifier](../sims/eight_4211_alt3_verify52.py) gives, for x_1,x_2,x_3>=0 and n=10+sum x_i, the relation
```
sum_(pi in S3) sgn(pi) F_sort(3,x_1+s_pi(1),x_2+s_pi(2),x_3+s_pi(3))=0,
s=(4,2,1),
```
modulo length<4 and length-four terms containing literal 1 or 2 or at least two literal 3s. The exact character-row combination uses taus 1857,29457,6151 (zero-based lexicographic permutations), weights -105,-92,-49, arcs (1,1,1,1,1+x_3,1+x_2,1+x_1,3), and all six signed variable relabelings. Literal expansion of all 18 rows leaves exactly 336 times the displayed relation, a unit over Z[1/8!].

Restrict the kernel to zero on S outside T union W. All discarded coordinates vanish by triangular induction, because each is earlier than the first possible coordinate in W or T. For a target (3,a,b,c) in W choose x=(a-4,b-2,c-1), strictly increasing and nonnegative. Descending shifts (4,2,1) yield the unique lexicographically largest increasing-sorted multiset by the strict-swap proof in the alternating transfer theorem. Every other term is earlier and the target coefficient is a unit. Induction therefore kills W. Then the earlier four-part alternating relation kills T. The argument still works when higher-length survivor coordinates are allowed to be nonzero, because the projected relations have no higher-length terms. Thus the new deficit upper series is
```
(t^11+2t^12-3t^14-3t^15+t^16+2t^17) Q3
 = t^13 / ((1-t)(1-t^3)) + t^11(1+2t)/(1-t).
```
Here the first expression subtracts the counting series t^15 Q3 of W from the preceding bound, and the second follows by clearing denominators. In particular the deficit is zero for n<=10, at most 1 for n=11, 3 for n=12, and at most floor((n-13)/3)+4 for n>=13, per tableau. At this intermediate stage the final good-characteristic eight-prefix shape was reduced from a quadratic to a linear deficit. The diagonal family (1,a,a,b), 4<=a<=b, has the first summand as its counting series, but its direct elimination by this approach was not proved; the alternative complete proof is in the normal-form theorem.

## Verification

Run `python sims/eight_frontier_verify52.py` from the problem directory. The exact replay imports the explicit alternating verifier, checks all six alternating witnesses (153 base rows, 612 expanded rows) and both recurrence witnesses (40 rows), all gcds units in Z[1/8!]. [Compressed data](../sims/eight_frontier_data52.py) are exact integers. Prior Lean arithmetic/recurrence components in EightAlternating52.lean and Eight521Recurrence52.lean apply unchanged. No modular sampling is used for the proof. The strengthened third-difference replay and Lean moving-pivot lemmas establish the exact 422/transpose rank above. The subsequent [normal-form and moving-pivot theorem](eight-prefix-normal-form-agent52.md) removes the entire 4211 deficit by a different method.
