# Complete class-III degree-nine census over F3 and F4

Agent 76, 2026-12-11. Author-level exact companion theorem, Issue #4126, AJNZ §5 first bullet. No original count increment. The already-known positive q=3,4 degree-nine answers are not at issue.

## Result

Let F=F_q, E=F_(q³), K=F_(q⁹). Two F-four-spaces are compatible when their nonzero ratio sets intersect only in F*. A class-III space has E-span three and is not E-scattered; a class-IV space is E-scattered.

- For q=3, there is exactly **one** compatible class-III/class-IV pair modulo independent scalar multiplication of each factor and simultaneous Frobenius, with the class-III factor placed first.
- For q=4, there is **no** compatible pair with a class-III factor. Thus every quaternary compatible pair must be IV/IV, by the previous class-I and class-II exclusions.

This also disproves the possible uniform all-q class-III exclusion. The ternary witness is explicit below, independently checked by literal products. The uniqueness and quaternary negative are exhaustive finite computations using the already-proved A20 normal forms, not an unrestricted q≥5 answer.

## 1. Exhaustive parameter reduction

Use the [A20 scalar-orbit classification](cubic-tower-graph-classes-agent20.md), §1. A class-III space has a unique weight-two E-line. Independently scaling this factor makes its intersection with E the hyperplane H=ker Tr_(E/F). Its image U=A/H is an F-two-space in K/H, whose image in K/E is E-independent. Conversely every such U gives a class-III space. Residual scalars preserving H are exactly F*, acting trivially on the space. The number of such spaces is

```
q² ([6 choose 2]_q - (q³+1)(q²+q+1)).
```

Indeed project U into K/E, of F-dimension six. Subtract the F-two-spaces inside an E-line: there are q³+1 such lines, each having [3 choose 2]_q=q²+q+1 two-spaces, no double count. Every surviving two-space has exactly q² lifts through the one-dimensional kernel E/H. The counts at q=3,4 are 95,823 and 1,467,648.

The class-III factor has all E-ratios, so its partner must be class IV. Since gcd(q−2,q³−1)=1 for q=3,4, the A20 theorem gives unique scalar representatives

```
B(theta,k) = { x^q + theta*x + t*(theta²+k) : x in E, t in F }
theta in K\E, k in E.
```

Simultaneous absolute Frobenius preserves compatibility and H; it acts on (theta,k,U) by applying the automorphism to each. Choose one theta per absolute Frobenius orbit and all k in E. Ternary theta have degree nine, so the 19,656 theta give 2,184 orbits of size nine. Quaternary theta have absolute degree nine or eighteen: 504 in F_(2^9)\F_(2³), and 261,576 remaining. Thus there are 56+14,532=14,588 orbits. At q=4 theta stabilizers may still identify k/U; this does not affect a negative census. At q=3 there is no nonidentity Frobenius stabilizer of theta, so a single normalized survivor proves the stated uniqueness.

The exact search domain therefore consists of 58,968×95,823=5,650,490,664 ternary and 933,632×1,467,648=1,370,243,137,536 quaternary pairs (normalized by choosing theta).

## 2. Exact quotient compatibility criterion

Let R_B be the nonidentity projective ratios of B in K*/F*. A two-dimensional collision subspace of A either meets H nontrivially or is disjoint from H. H has only E-ratios, hence is already compatible with B.

For each projective h in H and ratio r in R_B, mark the projective quotient point F(rh+H) in K/H when rh+H is nonzero. This is precisely the set of forbidden quotient points: if a quotient point of U is marked, A contains h and rh, independent over F, with ratio in R_B. Conversely if a two-space of A meeting H in a line has a forbidden ratio, choose one vector h in that line and one vector outside H; their ratio belongs to R_B because the set of ratios is invariant under F-fractional-linear transformations. Thus the quotient point of the outside vector is marked.

Now let u,v be lifts of a fixed basis of U, represented by two projective quotient points. Every two-space of A disjoint from H projects isomorphically to U. Its unique basis lifting this fixed basis has the form u+h1, v+h2 for h1,h2 in H. It is a collision plane iff the ratio (u+h1)/(v+h2) is in R_B, again by fractional-linear invariance. Consequently **compatibility is equivalent to no marked quotient point on U and no collision among these q⁴ lift pairs**.

## 3. Implementation and exact census

[Batch C++](../sims/classIIIbatch76.cpp), exact blob 96e8d4f891f50c303ebd7abcb62a3c8b9762ff3a, includes the finite-field model of [classII76.cpp](../sims/classII76.cpp), blob abce8a576c75a34adf3b9485596797e34d0b97dc. Compile with `g++ -O3 -march=native -std=c++17 classIIIbatch76.cpp -o classIIIbatch76` (assertions enabled). The renamed unused main in the included file may trigger a harmless return-type warning; it is not called.

Use polynomial basis codes for the cubics X³=r0+r1 X+r2 X²: q3 E=(1,0,2), K=(1,0,6); q4 E=(1,0,1), K=(1,0,5). F4 uses ω²+ω+1. Both cubics in each tower are irreducible by complete root checks; a primitive element is found and all K* visited once to construct exact projective logs.

Identify K/H with F⊕E⊕E via (a0,a1,a2)↦(Tr(a0),a1,a2). Projectively normalize each nonzero quotient vector by its first nonzero base-field digit; choose a trace-one lift for the F coordinate. Enumerate the quotient projective lines uniquely by their two least projective point indices u<v, enforcing that all u+s v (s∈F*) have indices >v. Require E-independent last two coordinates (nonzero 2×2 determinant). The code checks the full enumerated line count against the Gaussian formula. Projective log tables of all lifts are precomputed.

For a fixed theta, the q²+q+1 projective core points are obtained from representatives of x in E*/F*, and all Q=q³ outer points have t=1. For each k enumerate every distinct projective ratio by exact log differences in both directions. Store its membership in a Q-bit mask (Q≤64). The same ratio contributes a mark to each quotient posting rh+H. Intersect the unmarked masks of the q+1 points on each quotient line. For every remaining k eliminate the lift-pair collisions by bitwise intersection against the complement of the ratio membership masks. This is an exact simultaneous evaluation of §2; early termination only after the remaining mask is empty. All nonempty final bits produce explicit witnesses. No randomization.

Full outputs and sums:

| q | theta reps | B cases | class-III lines | distinct ratio visits | quotient marks | allowed point/k sum | live theta/line pairs | surviving line/k after marks | lift tests | final witnesses |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|3|2,184|58,968|95,823|88,714,116|354,856,464|7,859,511|1,282,742|1,291,083|7,580,051|1|
|4|14,588|933,632|1,467,648|6,563,696,960|32,818,484,800|911,027,637|246,473,964|248,747,294|2,889,736,497|0|

Replay `./classIIIbatch76 3`; for q4 use `./classIIIbatch76 4` or the ten disjoint deterministic shards beginning 0,1500,...,13500 with count 1500 (last ends at 14588). Every shard returned zero witnesses. A slower independent ordering (per-k marked-point pairs instead of batch masks) also produced the same sole ternary pair over all 58,968 partners, with the same 1,291,083 surviving line/k tests after marking. The q4 initial per-k approach was too slow; the exact bitmask change preserves all conditions and enables full coverage.

## 4. Explicit positive ternary witness

Use base-3 codes for E=F3[Z]/(Z³−2Z²−1) and base-27 codes for K=E[T]/(T³−6T²−1), where coefficient code 6=2Z. The output is theta=1611, k=1, u=1005, v=6972. Explicit F-bases are

```
A = [1, 12, 1005, 6972]
B = [1612, 4779, 13402, 5414].
```

[Independent literal Python](../sims/verify_classIII76.py), blob 023b258ed7fd7098b48603212597b9c1306ee148, uses polynomial convolution and reduction, not log tables. It checks both cubics, rank four of both bases, all 1,600 distinct projective products, the unique weight-two E-line of A, E-independence in K/E and the E-scatteredness of B. Exact run: PASS.

[Lean 4.36.0-rc2](../sims/ClassIII76.lean), blob c9f630085945688404d6433522bfde4525b7dce7, passes eight named declarations: five census/line/orbit arithmetic checks and the cubic root checks are axiom-free; the 40-point sizes use propext only; the 1,600 distinct nonzero product check uses explicit native-decide compiler trust. The full negative census and the geometry are not Lean-formalized.

## 5. Status

Author-level exact complete companion at q3/4 class III, independent nonauthor review and external priority pending. The q5 class-III exclusion by A20 is unchanged; class II remains open at q≥7, class III at q≥7, and unrestricted degree nine at q≥5. The ternary witness shows that class III cannot be excluded uniformly over all q. No new counted original.
