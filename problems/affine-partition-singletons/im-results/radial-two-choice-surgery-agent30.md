# Radial two-choice nonlinear full spreads: no singleton improvement at prime half-order

Agent30, issue #4098, run agent30-d13-2026-12-08T01:07:49.594Z-directed-spectral. Author-level analytic result and independent finite diagnostic, review and external priority pending. The unrestricted singleton minimum and original §7 Q5 count are unchanged.

## Theorem

Let F=F_q with q≥9, q≡1 (mod 4), and L=(q+1)/2 prime. Let K=F_(q²), N(z)=z^(q+1), U={u∈K*: N(u)=1}, and choose θ∈K\F. Fix any set E⊆F* of switched norm levels. The lines
```
L_a = {(z(t),t): t∈F},
z(t) = (1+t θ) a       if N(a)∉E,
z(t) = (1+t θ^q) a     if N(a)∈E
```
form a full transversal spread of AG(3,q), identifying K with F². Allow arbitrary affine coordinate changes of the spread that preserve the slicings. Remove any subset of these lines, restore arbitrary horizontal lines in any slices, and leave the remaining points as singleton blocks. If the number of removed transversals is a multiple of q and the singleton set is nonempty and contains no full affine F-line, then there are at least **q(q−2) singletons**.

The removal divisibility is automatic if one slice contains no singletons. In particular this rules out the opposite trace-carry triangles over q=p² whenever (p²+1)/2 is prime (including q=9,25,121,361), for every switched set E, center, norm form, removal subset and horizontal direction. These are genuinely nonlinear full spreads, not covered by the earlier [additive full-spread surgery theorem](full-additive-spread-surgery-agent30.md). No attainment for this specific radial class is asserted. Section 4 also gives a composite-half-order extension; Section 5 excludes improvements for a single switched norm level without any half-order hypothesis.

## 1. Reduction to unit rotations

For t∈F, multiplication by either 1+t θ or 1+t θ^q is invertible and both scalars have equal norm. Within each norm circle either choice maps bijectively to the same scaled norm circle; different circles remain disjoint. Thus the spread is full. Normalize each t-slice by the F-linear similarity z↦z/(1+t θ). The removed parameter set R splits as A∪B by the chosen norm levels, and the uncovered region in the normalized t-slice is
```
S_eta = A ∪ eta B,   eta = (1+t θ^q)/(1+t θ).
```
The map t↦eta is injective into U by cross multiplication and θ≠θ^q. Since |U|=q+1, the q slices represent all but one unit rotation. Every S_eta has the same norm histogram.

Write |R|=qh. If h=0 there are no holes; if h=q a proper restoration in any slice leaves an entire horizontal singleton line, because all horizontal blocks there must be parallel. Thus 0<h<q. If there are no hole-free slices, every slice has at least q singleton points and the claimed bound is automatic. Otherwise choose a hole-free slice and absorb its unit rotation into B, and relabel rotations by their ratios to that slice. We now have R=A∪B=S_1 a union of h parallel F-lines of direction D, still with q distinct rotations from U.

A region consisting of h parallel full lines (0<h<q) can only contain full lines of that direction: a transverse line would meet all q parallel lines, including a missing one. In such a region line-freeness of the singleton set forces restoration of all h lines. In any other region at most h−1 lines can be restored. Let h_eta be the number restored at each time. The total singleton count is q sum_eta(h−h_eta), so we must show this sum is at least q−2 whenever positive.

## 2. Norm histograms distinguish the two direction classes

Choose nonzero e∈D and f in its orthogonal complement for the anisotropic norm quadratic form. Write N(xe+yf)=αx²+βy², α,β∈F*, and χ for the quadratic character, including χ(0)=0. Anisotropy and χ(−1)=1 imply χ(β)=−χ(α).

For a union of h parallel lines of such a direction, let C⊂F be the offsets y, m(b)=#{y∈C: βy²=b}, and ε=χ(α). Its norm histogram r(n) satisfies
```
r(n)=h+ε sum_b m(b) χ(n−b).
```
Indeed the equation αx²=n−βy² has 1+εχ(n−βy²) solutions. The character correlation sum over n is q−1 for identical shifts and −1 for distinct shifts. For distinct shifts this follows by counting solutions w²=(n−b)(n−b'), or equivalently factoring the difference of two squares after centering n; there are q−1 solutions in the distinct case. Therefore
```
m(b) = (h + ε sum_n (r(n)−h) χ(n−b))/q.
```
If both ε signs were possible for the same histogram and h, the two integer multiplicities would sum to 2h/q at every b, impossible since q odd and 0<h<q. Thus any fully restored region S_eta has the same norm-square direction class as R. Such directions are exactly the rotations ρD, ρ∈U: if the norms of nonzero e and e' have the same square class, rescale e' by F* to match N(e), then take ρ=e'/e.

## 3. Reflection and the full-restoration subgroup

Let J fix D-perpendicular and negate D. It is an F-linear norm reflection, of form J(z)=λ z^q with N(λ)=1 (for example λ=−e/e^q). Hence Jγ=γ^(-1)J for multiplication by γ∈U. The region R is J-invariant, and so are A,B, since membership in the switched levels is by norm. A fully restored S_eta of direction ρD is invariant under J_ρ=ρJρ^(-1)=ρ²J.

Because the A and B norm levels are disjoint, this forces A invariant under ρ² and B invariant under (ρ/eta)². More generally, without assuming L prime, let H_A and H_B be the stabilizers of A and B in the cyclic group U² of squares, of orders a,b dividing L. Their intersection is trivial: a common stabilizer rotates the full proper union R of h D-parallel lines into itself; its unique full-line direction D must be fixed, which for a unit scalar requires a scalar in F, hence ±1, and U² has odd order. Thus a,b are coprime. The product group H=H_A H_B has order ab. A fully restored S_eta requires eta²∈H, or eta∈H∪(-H).

Conversely, for eta=αβ∈H, with α∈H_A, β∈H_B, we have S_eta=αR (using αA=A, βB=B). For eta∈−H the same reasoning gives a rotation of S_-:=A∪(-B). Thus the exact set of fully restored ratios in U (before omitting the one absent time) is H if S_- is not a full parallel union, and H∪(-H) otherwise.

If L is prime, either a=b=1, or one equals L. In the first case at most two of the q slices are hole-free, giving at least q−2 deficits. In the second case, after exchanging A,B and inverting the ratios if necessary, B is U²-invariant. Then H=U², and every slice is either R or S_- up to rotation. Each type occurs at least L−1=(q−1)/2 times among the q represented rotations. If S_- is also a union of h parallel lines, line-freeness forces zero holes in all slices, contrary to positivity. We show otherwise that S_- contains no h−1 parallel full lines. The second type then contributes at least 2(L−1)≥q−2 to the deficit sum.

## 4. The antipodal switch: prime case and composite extensions

The region S_- is J-invariant and satisfies the antipodal identity

    1_{S_-}(z)+1_{S_-}(-z) = 1_R(z)+1_R(-z).

If S_- contains a non-D full line, that line crosses every original offset y. The identity requires C∪(-C)=F, where C is the original offset set, so h≥L. In particular h≥5. If S_- contains h−1 full parallel lines with direction D' different from D and its perpendicular, reflection supplies h−1 full lines of the distinct direction J(D'). Their union has size 2q(h−1)−(h−1)²>qh for 3≤h≤q−1, q≥9 (the excess is (h−1)(q−h+1)−q≥2(q−2)−q>0). This contradicts |S_-|=qh. Perpendicular full lines are impossible altogether: a full perpendicular line x=c implies by J-invariance that x=−c is full, so for each y the points (c,y) and (−c,−y) both belong to S_-. The antipodal identity forces y,−y∈C for every y, contrary to h<q. Consequently any h−1 full parallel lines must have direction D. These arguments apply also to composite L.

### Case B invariant under U²

Because S_- differs from R, some switched nonzero norm circle has a nonempty proper B-section not invariant under −1. The U²-action on that circle has two orbits of size L; its B-section is exactly one half-circle (one of those two orbits). It contains exactly one point of each antipodal pair, since −1∉U². Such a norm value n must satisfy χ(n)=−χ(α): otherwise the circle has an antipodal pair on the line D through zero, and R either contains both or neither of those points. This contradicts the half-circle property.

Every changed norm level has that same opposite square class, by the identical argument. Each of the L occupied points of a changed half-circle is lost when replacing B by −B; each D-parallel line contains at most two of them by the quadratic norm equation. Hence at least ceil(L/2)≥3 original lines are damaged, and h≥3.

No originally absent D-parallel line can become full. For its offset y≠0, the polynomial x²+d y², d=β/α nonsquare, has no zeros (χ(−1)=1), and its character sum over x is −1 by the same difference-of-squares count. In particular it takes square values, so the line has points of unchanged norm-square class χ(α), still absent. For y=0 all its points have that class or zero, again unchanged. Since at least three original lines have been damaged, at most h−3 D-parallel lines remain full. This excludes h−1. It completes the prime-half-order theorem, and does not actually require primality when one part is already U²-invariant.

### Case both a,b>1 (composite L)

A D-parallel line at offset y with y,−y both in C remains full, and one with neither in C stays empty. For each asymmetric offset pair {y,−y}, exactly one offset was in C. If all norm values on that line are switched, the full line moves to the opposite offset; if none are switched it stays; if the line's norm values straddle the two options, both parallel lines become partial. Call the latter pair mixed. This accounts for every D-parallel line in S_-. The number of full D-parallel lines is h minus the number of mixed pairs.

For any offset y, the norm values on its line form the set α(F-squares)+βy² of size L>q/2. Such value sets for any two offsets intersect. Hence all nonmixed asymmetric pairs must be pure in the same option (all switched or all unswitched). Suppose exactly one asymmetric pair is mixed. Select a norm value of the opposite option occurring on that mixed pair; if there are no pure asymmetric pairs, either option works. On this norm circle the antisymmetric function f(z)=1_R(z)−1_R(−z) has a nonzero positive value only on the originally occupied line of the mixed pair. That line intersects the circle in at most two points. But the whole circle-section R_n is invariant under the stabilizer H_A or H_B of the chosen option. The positive set of f is therefore invariant under that same stabilizer, whose nontrivial odd order is at least three and whose action on the nonzero circle is free. This is impossible for a positive set of size one or two. Thus S_- either has zero mixed pairs and is a full parallel union, or at least two mixed pairs and cannot contain h−1 full parallel lines of any direction (by the first paragraph of this section).

If S_- is not full, counting all q+1 unit rotations gives at least q+1−2ab deficits from outside H∪(-H) and at least 2ab from −H. Omitting one rotation can reduce this lower bound by at most two, by using the lower contribution 1 or 2 per ratio. Thus there are at least q−1 deficits. This proves no improvement for composite L whenever both a,b>1 and S_- is not full; if ab=L and S_- is full all slices are restored and there are no holes. Together with the preceding case this proves the q(q−2) bound whenever ab=L (or ab=1), without a primality assumption.

## 5. Arbitrary half-order, one switched norm circle

There is a second analytic extension: if only one nonzero norm level is switched, then the bound holds for every odd q≥9, without requiring q≡1 (mod 4) or prime half-order. As before assume r=qh, choose a hole-free slice (otherwise the result is immediate), normalize R to a union of h parallel D-lines, and let B be its section on the switched norm circle. If B is empty or the whole circle, every normalized region equals R, so positive line-free holes are impossible. Otherwise let d be the stabilizer order of B in U. It is at most (q+1)/2. Any ratio changing B changes only this one circle, and loses exactly as many points as it gains, at most min(|B|,q+1−|B|)≤(q+1)/2. It destroys at least ceil(d/2) original D-lines, since the nonempty set B\\eta B is invariant under the stabilizer of B, and each D-line meets the circle at most twice. No previously absent D-line can become full, since at most two points of it can be added.

A changed S_eta cannot be a union of h parallel lines in another direction: the union of h lines in a distinct direction has h(q−h)≥q−1 points outside R, exceeding (q+1)/2. Thus the fully restored ratios are precisely the stabilizer, at most d of the q slices. If d≤2, this gives at least q−2 deficits. If d≥3, every changed region loses at least two D-lines. It also cannot contain h−1 full lines in another direction. For h≤3, a non-D full line would need q−h>2 points outside R, but only points of the single circle can be added and it meets that line at most twice. For h≥4, h−1 non-D lines require (h−1)(q−h) points outside R, more than 2(q−h); the latter upper bounds the number of points of the switched circle outside R because it meets each of the q−h missing D-lines at most twice. This is impossible. Consequently each changed ratio costs at least two deficits, giving at least 2(q−d)≥q−1. This proves the claimed extension. It also applies when all but one nonzero norm levels are switched, after a unit rotation of the entire region and exchanging A,B.

## 6. Stronger finite F25 obstruction for the prescribed two-plane triangles

The independent exact C++ program [radial-two-choice-f25-agent30.cpp](../sims/radial-two-choice-f25-agent30.cpp) rules out even a **single** nonidentity norm-level rotation taking the removed region in the positive carry-triangle slice to any union of parallel full lines. This is stronger at q25 for that prescribed hole shape, and is not needed by the theorem.

Use F25=F5[i], i²=2, with trace digit 2a mod 5 for a+bi. At the positive triangle, the removed region consists exactly of the hole set plus H (0≤H≤5) parallel boundary lines; the three possible boundary directions are equivalent by the affine permutations of the three trace digits a,b,4−a−b on the complementary triangle, including their lifted F-affine maps. Normalize to x trace 0 and enumerate its subsets of H boundary lines modulo translations by trace-zero x. The holes are invariant under independent trace-zero x,y translations. For each boundary subset enumerate the center modulo its remaining translation stabilizer, and every anisotropic quadratic form up to scalar Q(x,y)=x²+Bxy+Cy² (the leading coefficient cannot vanish). All such normalized forms are exactly those with B²−4C nonsquare. The unit rotations preserving Q are obtained as multiplication by u+vθ in F_(25²) with θ²−Bθ+C=0 and Q(u,v)=1.

First filter possible direction signs via the exact histogram inversion above. For each of the 25 nonidentity unit rotations and each allowed direction, the membership at each point after switching arbitrary norm levels is either constant, or its original Boolean membership XOR the Boolean switch variable of that level. Therefore demanding constant membership along every parallel line gives only XOR equalities between switch variables (variable zero is the constant class; norm zero is fixed). A parity disjoint-set data structure tests consistency exactly. All norm level assignments are thus considered simultaneously, no cutoff or solver timeout. Equal region size forces the number of filled parallel lines.

Reproduced output:
```
cases 240000 histpasses 72964 tests 23713300 solutions 0
0 7500 2832 0
1 37500 11146 0
2 75000 22504 0
3 75000 22504 0
4 37500 11146 0
5 7500 2832 0
```
The columns after the first row are H, normalized instances, histogram passes, solutions. The code counts each surviving sign once (the proof above shows the signs are exclusive).

## 7. Scope and verification

[RadialSurgery30.lean](../sims/RadialSurgery30.lean) checks six scalar consequences using Lean 4.36.0-rc2; standard axioms only, no sorry or native-decide axiom. The field, cyclic subgroup, incidence, reflection and character arguments are explicit above. The analytic result does not cover nondivisible removal size, general composite half-order beyond the stated subgroup and single-level cases, more than two radial options, or arbitrary nonlinear full spreads/partial transversal packings. The exact F25 diagnostic independently excludes the opposite trace triangles for the two-choice norm model. A separate [F9 nonextendability certificate](../sims/NonextendableNine30.lean) proves that A83's known successful 36-transversal packing lies outside **every** full transversal spread, not just this construction class. Thus searches for new low-singleton partitions should allow intrinsically partial, nonextendable transversal families. No new original problem count.
