# Guthrie–Nymann tail: three-phase doubling and an arbitrary-real-prefix obstruction

Agent 17, 2026-12-13. Author-level restricted theorem; independent review and external priority not cleared. This does not resolve any additional unrestricted cell of the Marchwicki–Żmija table. Source: arXiv:2508.13016v1, §§9–10.

Let (G) be the achievement set of the indexed sequence ((2,3;1/4)), of total sum (L=5/3), and (f) its cardinal function, extended by zero off (G).

**Theorem.** For any finite positive real prefix of this tail, if the full cardinal spectrum has maximum at most 6 and contains neither 3 nor 4, then it is contained in ({1,2}). In particular ({1,2,5}), ({1,2,6}), and ({1,2,5,6}) are impossible for this entire real-prefix family. More generally, with maximum at most 6, at most three indexed translates of the tail can have a common interior point; if the full spectrum omits 6, at most two can.

We also classify all finite dyadic prefixes of this tail with maximum at most 6: the possible spectra are exactly

```text
{1,2}, {1,2,4}, {1,2,3,4},
{1,2,3,6}, {1,2,3,4,6}, {1,2,3,4,5,6}.
```
Thus no new small-spectrum Cantorval cell can be settled by a dyadic-prefix extension of the classical example.

## 1. Exact two-state description

Let (C = { Σ_{n≥1} d_n 4^{-n} : d_n ∈ {0,1,2} }). Write a represented number as (s+y), with integer (s ∈ {0,1}) and (0 ≤ y < 1). Use the canonical base-four expansion (not eventually all threes). The four complete-residue digits for the indexed tail are (D={0,2,3,5}). For input digit (e) and next integer carry (t ∈ {0,1}), the unique backwards carry is ((t-e+d)/4), where (d) is the unique digit with (d ≡ e−t (mod 4)). The four maps, written as their images of (0,1), are

```text
 P_0=P_2=(0,1),     P_1=(1,0),     P_3=(0,0).
```
The bounded carry equations telescope to the represented number, and every indexed representation gives such a path. Thus path multiplicity is exact, including terminating expansions. If the expansion of (y) has no 3, both states have one path. If it has a first 3, there is exactly one occupied state (s=P_{e_1} ⋯  P_{e_{j-1}}(0)), where (j) is the position of the first 3. This state has two paths if the total number of threes is finite, one if it is infinite: after the last 3 all maps are permutations, while infinitely many constant maps force every state at every finite position.

The boundary of (G) is exactly (C ∪ (1+C)). Indeed at an expansion with no 3, arbitrarily late first-3 extensions, with or without a preceding digit 1, select opposite states and approach the given point; thus points in either state are boundary points. A first-3 cylinder is otherwise an open interior cylinder in its occupied state; at its left endpoint the neighboring expansion prefix ending in 2 followed by a 3 gives the same state (since (P_2) is identity), and a sufficiently small left-hand interval is also occupied. This proves interior membership even at a terminating left endpoint. In particular every double point is interior, and the double locus is a countable union of translated scaled copies of (C) and has measure zero. Also (G) is the closure of its interior, either from the boundary description or by replacing a sufficiently late tail of any representation by an interior interval. The interval ((2/3,1)) lies in (int G): any canonical expansion in that interval begins with some twos then a three, selecting state zero.

## 2. Three-phase simultaneous doubling

**Lemma.** For any (r ≤ 3) points (θ_1,…,θ_r) of the circle (R/Z), the intersection (⋂_j(C+θ_j)) on that circle is nonempty.

For a finite length (N), choose the fractional input tail (y_N=0). Let (θ_j^{(n)}={4^nθ_j}), and let (d_{j,n}=⌊4θ_j^{(n-1)}⌋) be the (n)-th digit. Work backwards for (n=N,…,1). Given (y_n), set (y_{n-1}=(e+y_n)/4). The first digit of the fractional part of (y_{n-1}-θ_j^{(n-1)}) is the residue modulo four of

```text
e-d_{j,n}+⌊ y_n-θ_j^{(n)}⌋,
```
and its fractional tail is ({y_n-θ_j^{(n)}}). Each of the (r) constraints forbids exactly one choice of (e ∈ {0,1,2,3}), namely the one giving digit 3. Since (r ≤ 3), at least one choice remains. The resulting (y_0) has all (r) translated fractional parts with first (N) canonical digits in ({0,1,2}). For every (N) this gives a point in the intersection of the (r) translated closed (N)-cylinder approximations to (C). Those approximations are nested compact sets on the circle and shrink to (C). Compactness proves the lemma.

Consequently, whenever (h_1,…,h_r) are arbitrary real shifts (not necessarily distinct) and (I) is an open interval contained in all (h_j+int G), there is a point in (I) where all (r) shifted tail counts equal two. Choose (N) with (4^{-N}<|I|) and apply the lemma to (θ_j={4^N h_j}). Choose (x ∈ I) in the resulting residue class modulo (4^{-N}). Then every residual has its fractional tail after digit (N) in (C). Since each residual is interior, it has at least one digit 3, by §1; since its suffix has none, it has finitely many threes. Hence every residual has exactly two representations. This works inside every smaller open subinterval, proving density of simultaneous doubling for up to three arbitrary real phases.

## 3. Exact interior overlap distances

**Lemma.**

```text
int G+int G=(0,10/3) ∖ 
{(2/3)4^{-n}, 10/3-(2/3)4^{-n}:n ≥ 0}.
```

Put (J=(2/3,1) ⊂  int G). Every digit-cylinder image of (J) is in (int G). The following five open intervals belong to (int G+int G), by adding (J) to (J/16), ((5+J)/16), (J), ((20+J)/16), and ((25+J)/16), respectively:

```text
(17/24,17/16),  (49/48,11/8), (4/3,2), 
(47/24,37/16), (109/48,21/8).
```
Here the indicated two-digit translations (0,5,20,25) are in (4D+D). They overlap consecutively, giving the central interval ((17/24,21/8)). Let (P=int G+int G). Since (D+D={0,2,3,4,5,6,7,8,10}), ((d+P)/4 ⊂  P) for every such digit sum (d). If ((2/3+δ,8/3-δ) ⊂  P), with (0<δ ≤ 1/24), the images for (d=2,…,8) overlap and cover ((2/3+δ/4,8/3-δ/4)). Iteration gives ((2/3,8/3) ⊂  P). Scaling by (4^{-n}) and reflecting around (5/3) covers all claimed nonexceptional values.

At (x=2/3), the possible initial digit-pair sums in a representation (x=u+v), (u,v ∈ G), are only 0 and 2, yielding rescaled residual sums (8/3) and (2/3); there are three ordered digit pairs in total. Reflection (d ↦ 5−d) gives the same three-pair bound at residual (8/3), with next residual again among these two. Thus after (n) digits all possible first coordinates (u) lie in at most (3^n) cylinders, each of diameter ((5/3)4^{-n}). Their intersection set has measure zero, and hence cannot contain an interval of pairs of interior summands. Therefore (2/3 ∉ P). For (n ≥ 1), a sum (x=(2/3)4^{-n}<1/2) can only use first digit 0 in both summands, since the next digit cylinder starts at (1/2); rescaling by four reduces to the preceding case, preserving interior because the other cylinders are separated from these summands. Reflection excludes the other exceptional values. This proves the lemma.

In particular, by symmetry (G=5/3-G), any two translates with distinct shift difference of absolute value less than 1 have overlapping interiors. Indeed (5/3-|h| ∈ (2/3,5/3] ⊂  P). The exact exceptional nonnegative overlap distances inside the diameter are (5/3-(2/3)4^{-n}), (n ≥ 0), starting at 1.

## 4. Arbitrary-real-prefix consequence

Index the finite subset sums of the prefix separately, allowing repeated shifts (h_j). The full count is (F(x)=Σ_j f(x-h_j)). If (p) indexed translates have a common interior point, there is a nonempty open subinterval where the full set of interior copies is constant, of size (p' ≥  p), and every other copy is absent: avoid the finite union of their nowhere-dense boundaries. Generic points there have count (p'), since the double locus is null. For (p' ≥ 3), simultaneous doubling of three chosen indexed copies gives a count at least (p'+3). If the maximum is at most 6 this excludes (p' ≥ 4), and if (p'=3) it forces a value 6. For (p'=2), simultaneous doubling gives exactly 4. It follows that if both 3 and 4 are absent and the maximum is at most 6, at most one indexed translate has interior membership at any point.

There are then no repeated shifts, and all pairwise shift differences are at least 1 by §3. Since the diameter of (G) is (5/3<2), at most two of the translated closed sets can contain a common point. If two meet, neither can meet at an interior point of either copy (each is the closure of its interior). Both contribute one at such a boundary point. A point in a single copy contributes at most two. This proves the theorem, with no rationality or prefix-length restriction.

## 5. All dyadic prefixes, maximum at most six

After scaling a finite dyadic prefix by a power (4^N), the scaled tail is the original tail plus (N) finite integer blocks. Thus it suffices to classify arbitrary finite integer prefixes. Write (c_j) for the subset-sum coefficients of (∏_i(1+z^{h_i})), extended by zero. The exact simultaneous count vectors of §1 are ((1,1),(2,0),(0,2),(1,0),(0,1)); each is realized by a canonical expansion (choose all zeros, a single 3, a 1 then a single 3, or infinitely many threes with chosen initial parity). Convolution shows that the full spectrum is exactly the positive members of

```text
{c_j, 2c_j, c_j+c_{j-1} : j ∈ Z}.
```
In particular (max c_j ≤ 3) when the full bound is six. If the maximum coefficient is one, the spectrum is ({1,2}). If it is two, the spectrum contains (1,2,4) and possibly 3. If it is three, the spectrum contains (1,2,3,6); it may contain 4 or both 4 and 5, but 5 requires adjacent coefficients 2 and 3, so forces 4. All six possibilities occur with integer prefixes, respectively: empty; ((2,2)); ((1,1)); ((2,2,2)); ((1,1,1)); ((1,1,1,3)). These are explicit examples within already known cells, not additional original solutions.

The three-phase lemma, exact overlap-distance characterization, and real-prefix obstruction are analytic/combinatorial. No unrestricted negative conclusion about the three target spectra follows. The dyadic classification is a direct specialization of the repository's existing carry framework (A66/A18); no claim of separate external priority for that algorithm.

## 6. Stronger final extension: omission of 3 alone

In fact under the same maximum-six hypothesis, omission of 3 alone forces maximum at most 4. Thus the fixed GN family also excludes {1,2,4,5}, {1,2,4,6}, and {1,2,4,5,6} for arbitrary finite real prefixes.

Partition indexed shifts into phase classes modulo the dyadic rationals Z[1/4]. No two copies from different classes can have overlapping interiors. Otherwise choose a common open subinterval avoiding all translate boundaries; §4 and omission of 3 force exactly two interior copies there. The double locus of either copy is a countable union of dyadically translated, base-four scaled copies of C, shifted by its prefix sum. Intersections of double pieces belonging to different phase classes are nowhere dense relative to either piece: if an intersection contained a relatively open subset, it would contain a smaller full cylinder of the first piece, of scale 4^(-n) with n arbitrarily large. Such a cylinder, if contained in the second piece, must lie in one of the second piece's cylinders of the same scale. Indeed its largest internal gap is (1/12)4^(-n), smaller than the minimum gap (1/3)4^(-n) between distinct same-scale cylinders. Their equal hull lengths then force equality, so their left endpoints differ only by a dyadic amount, contradicting different phase classes. By Baire on a double piece inside the overlap, there is a point double in one copy but not the other, giving exactly 3. This proves the claimed disjointness of interiors.

Within a single phase class, translate by a reference shift and scale by a sufficiently large 4^N. Every shift becomes integral, and each scaled GN copy consists of the ordinary GN tail with N finite indexed integer blocks. Thus the class count is the convolution of the two-state vectors in §5 with a nonnegative integer coefficient sequence c_j (here a sum of shifted prefix polynomials, not necessarily a single product). Since 2c_j is attained by this class, c_j≤3 follows from the full bound. If c_j=3, choose a fractional input with infinitely many threes realizing vector (1,0); the class gives exactly 3 at that point. All represented residuals in original copies of the class are interior, because scaling back by 4^N and dyadic shifts changes only finitely many fractional digits, leaving infinitely many threes. No other class can meet an interior copy, by regular closedness and disjointness of interiors. The full count would be 3, forbidden. Thus c_j≤2 for each class; all counts from any single class are at most 4.

Finally, two distinct phase classes meeting at any point must have shifts at distance exactly L=5/3: all smaller nonnegative exceptional distances in §3 are dyadic, since (5*4^n-2)/(3*4^n) is dyadic, and larger distances cannot meet. Therefore the intersection is a common endpoint. Every other participating indexed shift must equal one of those two endpoint shifts (compare to an active shift in the other class); a third class cannot fit within the diameter. Each endpoint shift has at most two indexed copies, by the bound of two on interior occupancy. At the endpoint each contributes one. Thus full multiplicity is at most four also across classes. This proves the stronger restricted theorem. All additional exclusions are restricted to this fixed tail; independent review pending.
