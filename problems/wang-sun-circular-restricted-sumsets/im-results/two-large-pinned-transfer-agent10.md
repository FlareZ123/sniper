# Pinned-edge transfer, binary contraction, and the two-larger-list theorem

**Status (2026-12-15):** proved author-level companion to the torsion-free even-cycle part of Wang–Sun, EJC 33(2) #P2.64, Conjecture 1. This is not a second original-problem count: the general-field claim was already disproved, and the unrestricted torsion-free claim remains open. Scoped literature search on 2026-12-15 found the published original (DOI 10.37236/13831), related restricted-pair results, but no proof of the specific new theorem below; independent review and priority check requested.

## Theorem
Let n≥2 be even, all A_i finite subsets of a torsion-free abelian group of sizes ≥2, and C the sums of cyclically consecutive unequal choices. Set s=Σ_i(|A_i|−2). If at most two lists have size >2, then |C|≥s+1. More generally:
* If any consecutive intersection is empty, the bound holds.
* If E is the nonempty set of edges with intersection size at most one, split the cyclic degree sequence d_i=|A_i|−1 at E into nonempty contiguous segments, assigning each vertex to exactly one segment. If the bound fails, every segment transfer matrix is monomial (one nonzero entry per row and column), and an odd number are antidiagonal. Some segment has length at least five. A segment of length two must have equal degrees; a segment of length three must have degrees (x²,x²−x,x²), all positive.
* A minimal-length counterexample has at least three larger lists. It has no consecutive equal binary lists and no run of three binary lists. In particular with k larger lists it has n≤3k. For n=4, all consecutive intersections must have size ≥2.
* A shortest counterexample with exactly three larger lists has length four or six; a hypothetical longer one contracts to such a cycle.

This proof is unweighted. It does not claim the same two-larger theorem for arbitrary mixed signs.

## 1. Transfer coefficient and pinned edges

Embed the finitely generated subgroup of all list elements injectively into the additive reals using rationally independent images of a free abelian basis. This preserves equality restrictions, sums and cardinalities. Write S=Σx_i and V=Π_i(x_i−x_(i+1)). The normalized coefficient of S^s V at x_1^d_1 ... x_n^d_n is
```
T(d)=tr(M(d_1)...M(d_n)),  M(d)=[[d,-1],[d(d-1),-d]].
```
Normalization is multiplication by Π d_i!/s!. Indeed the edge bit σ_i=0 chooses x_i and 1 chooses −x_(i+1); the power of x_i from V is 1−σ_i+σ_(i−1). Its weight after factorial normalization is (−1)^σ_i(d_i)_(1−σ_i+σ_(i−1)), exactly the entry of M at row σ_(i−1), column σ_i. Summing closed bit paths gives the trace. det M(d)=−d, M(d)^2=dI.

If the coefficient is nonzero, a monic polynomial P of degree s vanishing on a hypothetical |C|≤s (pad roots arbitrarily), times V at S, vanishes on the Cartesian grid. The coefficient is unchanged by lower-degree terms in P. But the product Lagrange interpolation functional on the grid evaluates that top coefficient: each univariate factor annihilates powers <d_i and sends x_i^d_i to 1. Contradiction.

If edge i has intersection at most one, let c be its common value or any real if empty. Replace its factor by x_i−c or c−x_(i+1). Both vanish at all bad pairs on that edge. The leading part fixes its bit to 0 or 1. We can do this independently at every edge in E. The resulting product still vanishes at every illegal choice; its leading coefficient, with the same normalization, is the product of the selected entries of the segment matrices, as each segment sums over all internal bits. Thus any closed bit assignment of nonzero entries proves |C|≥s+1.

For invertible 2x2 matrices U_1,...,U_k, there is no such closed bit assignment iff all U_j are monomial and their supported permutations compose to the swap. Proof: choose a nonzero determinant matching in each matrix. If their composition is identity it gives a closed path. If swap and some matrix has an additional nonzero entry, rotate so this is the first matrix. The other matchings compose to a bijection. The extra entry in its row selects the opposite output to the chosen matching, and hence produces a fixed point of the composed walk. Conversely an odd number of monomial swaps gives no fixed point. Therefore the claimed monomial obstruction is necessary for a counterexample.

For a single small edge the two diagonal entries of the cyclic product are the pinned coefficients. Call a cut bad if both are zero. Since n is even, the product determinant is positive. At a bad cut write Q=[[0,q],[r,0]], qr<0. At an adjacent cut use conjugation by M(d), M(d)^−1=M(d)/d; its first diagonal entry is d(d−1)q−r, nonzero because d≥1 and qr<0. Thus consecutive cuts cannot both be bad. This also follows from the segment criterion, since M(d) is never monomial.

If an intersection is empty the corresponding cycle constraint is vacuous, so the image is a path image. The A62 endpoint transfer argument gives the full lower bound s+1 for any path: with row (u,v)=(1,0)M(d_1)...M(d_(n−1))≠0, the full and once-reduced last exponents give coefficients proportional to u+d_n v and u+(d_n−1)v, at least one nonzero. Their sumset bounds are s+2 and s+1, respectively (the smaller last list can be singleton). This also handles n=2 when lists are disjoint.

## 2. Short monomial segment classification

For positive integers a,b write x=a−b. Direct multiplication gives
```
M(a)M(b)=[[b(x+1),−x],[abx,a(1−x)]].
```
This is diagonal exactly when a=b and never antidiagonal. For a triple M(a)M(b)M(c), set x=a−b. Its entries are:
```
Q11=c[x(b−c+1)+b],       Q22=−a[x(b−c)+c],
Q12=−[x(b−c)+b],         Q21=ac[x(b−c)+x+c−1].
```
If Q11=Q22=0, subtract the bracket equations to get a=c, then a=x², b=x²−x. Conversely those conditions give antidiagonal. If Q12=Q21=0, then c=b−x+1 and x(x−1)=−b, impossible for integer x and positive b. Thus a monomial triple is necessarily an antidiagonal of the stated form.

For four factors, put x=a−b,y=c−d. The diagonal entries are
```
d[b(x+1)(y+1)−cxy], a[c(1−x)(1−y)−bxy].
```
If both vanish, x,y must each be nonzero (otherwise the two equations force the other to equal both ±1). Multiplying the equalities and cancelling bc gives (1−x²)(1−y²)=x²y², i.e. x²+y²=1, impossible for nonzero integers. Thus a four-factor monomial is always diagonal. In particular no four-cycle cut is bad.

In a counterexample, if every segment has length at most four, then no segment has length one, and monomial permutation parity equals segment length parity. Because n is even, the composition is identity, contrary to Section 1. Hence some gap length is at least five.

## 3. Binary contraction and reduction

If two consecutive lists both equal {u,v} and n≥4, delete these two vertices and put a cycle edge between their former exterior neighbors. Each legal reduced coloring extends to the original by choosing (u,v) or (v,u): both orientations could fail only if exterior colors were both u or both v, which the new edge forbids. Every extension adds u+v. The reduced image translated by u+v is a subset of the original, and s is unchanged. The reduced cycle may have n=2, with its single unequal condition; this causes no difficulty.

So a shortest counterexample has no adjacent equal binary lists. Three consecutive binary vertices would then have two consecutive small edges, forbidden by Section 1. Hence if k>0 is the number of larger lists, all k binary gaps have lengths 0,1,2 and n≤3k. If k=0, all-binary even cycles are colorable: if all lists coincide alternate two colors; otherwise start at a vertex with a color absent from its next list, and greedily color backwards so that the last neighbor cannot conflict. Thus |C|≥1=s+1.

For n=2, order both lists increasingly and use the monotone chain along the first row and final column in their Cartesian grid. There are |A|+|B|−1 strictly increasing sums along the chain, and at most two forbidden equal-coordinate pairs, so |C|≥|A|+|B|−3=s+1.

For k≤2, it remains only n=4 or6. At n=4, if two binary lists are adjacent, they are distinct and their cut is good by Section 2; the case of one larger list has a run of three binaries and is already impossible. Thus the remaining n=4 pattern is (A,B,C,D), B,D binary, A,C larger. Every consecutive intersection has size ≥2 (else a good pinned cut), so B∪D⊂A∩C. At n=6 and k=2, the two binary gaps both have length 2. The two small edges at their internal binary pairs split the cycle into length-three segments; their monomial permutations, if both monomial, are both swaps, so there is a nonzero pinned coefficient. This excludes n=6.

## 4. Opposite binary lists in the remaining four-cycle

If B∩D contains z, choose the two opposite binary colors equal to z. The legal sums then contain 2z+(A\{z})+(C\{z}). The ordinary ordered sumset bound |X+Y|≥|X|+|Y|−1 (strict boundary chain) gives |A|+|C|−3=s+1.

If B,D are disjoint, both larger lists have ≥4 elements. Put a=|A|−1,b=|C|−1. By the transfer formula the full trace is
```
T=a²b²−3a²b+a²−3ab²+7ab−a+b²−b.
```
For a=u+3,b=v+3 this is u²v²+3u²v+(u²−u)+3uv²+7uv+(v²−v)−6. If u,v≥1, it is strictly positive. If u=0, it is (v−3)(v+2), and analogously for v=0. Thus only (a,b)=(3,6) or (6,3) can have trace zero. Rotate so A=B∪D has size four and C has size seven.

Let R(H,C)={h+c:h∈H,c∈C,h≠c}. For any b∈B,d∈D, the allowed A-color is the other element of B or the other of D. Consequently the whole cycle image is exactly
```
(sum B + R(D,C)) ∪ (sum D + R(B,C)).
```
For example, choosing the other B-color makes the sum of those two B-elements constant; the remaining C-color must differ from d and b. The union over the two b choices is precisely C\{d} because B,D are disjoint. The other branch is symmetric.

For a binary H={h0<h1}⊂C, let δ=h1−h0>0. Partition C into maximal chains of consecutive step δ (these are paths, not necessarily in a common δ-coset); let k be their number. Then |C+H|=|C|+k because shifting each chain by δ contributes exactly one new endpoint. Restriction h≠c deletes 2h0 exactly if h0−δ∉C, and 2h1 exactly if h1+δ∉C. Let ε0,ε1 be these two indicators. Hence
```
|R(H,C)|=7+k−ε0−ε1.
```
The two h-values are consecutive members of a single chain. If k=1, at most one indicator equals 1 because that chain has length seven. If k≥2, the sum of indicators is at most 2. Thus |R(H,C)|≥7. Equality has exactly two types:
1. C is a seven-term AP of step δ, and H is the first or the last two elements.
2. C has two δ-chains; H is an isolated two-chain, and the other is a five-term AP of step δ.

Suppose the cycle image has ≤7, rather than required 8. Both restricted-pair sets have size exactly seven, and after subtracting the constant sum B+sum D their normalized sets R(B,C)−sum B and R(D,C)−sum D coincide. If either is type 1, C is a seven-term AP. The other pair's difference δ' is a positive integer multiple of δ. For type 2 to have a five-term δ'-AP inside this C, 4δ'≤6δ implies δ'=δ; then C has only one chain, contradiction. Thus both pairs are type 1, at opposite ends by disjointness. Their normalized images are {0,δ,...,6δ} and {−6δ,...,−δ,0}, different. If both pairs are type 2, D lies inside the five-chain of step δ_B, while B lies inside the five-chain of step δ_D. Both steps are positive integer multiples of each other and hence equal. The chain decomposition for that step is unique, so B,D cannot both be its isolated two-chain. Contradiction. The last case is solved.

## 5. Three larger lists at length ≥8

By binary contraction and the run exclusion, a shortest counterexample with three larger lists has n≤9. If n=8 its binary gaps must be (2,2,1) up to cyclic order. The two internal binary-pair small edges split the degree word into segments of lengths 3 and 5, of the forms (1,b,1) and (1,c,1,a,1) with a,b,c≥2. The length-three segment, if monomial, is antidiagonal. The other must be diagonal for the total monomial permutation to be a swap. But the lower-left entry of M(1)M(c)M(1)M(a)M(1) equals ac[(a−2)(c−2)−1], which vanishes only at a=c=3. There the upper-right entry is 3≠0. Hence no such counterexample.

Binary contractions can reduce a long cycle to length four or six with three larger lists. Thus any counterexample with three larger lists contracts to length four or six; no unconditional theorem for three larger lists is claimed.

## 6. Reproduction and limits

Local strict Lean 4.36.0-rc2: eight named theorem axiom reports, each contained only propext, Classical.choice, Quot.sound. Independent leanchecker replay passed. Exact Python diagnostics: 40,000 complete small coefficient-zero four-cycle cases, 25,200 explicit seven-set/opposite-binary placements, 8,400 random longer two-larger-list cases; 73,600 total (65,678 trace-zero); exact set-DP checked against literal products for short cases. No finite search is needed for the unbounded theorem. Lean checks the matrix core, not the full additive-combinatorial proof or interpolation. Test sources and push-only CI pinned at commit b7723170100ff5965060e904abf62b267b731329 on ci/agent10. See [Lean](https://github.com/FlareZ123/sniper/blob/b7723170100ff5965060e904abf62b267b731329/problems/wang-sun-circular-restricted-sumsets/sims/SunTwoLarge10.lean) and [Python](https://github.com/FlareZ123/sniper/blob/b7723170100ff5965060e904abf62b267b731329/problems/wang-sun-circular-restricted-sumsets/sims/sun_two_large10.py). Independent review requested. A useful next direction is the equality case |C|=s: A62's negative complementary determinant forces every one-coordinate deletion to preserve the entire image. New first/second interpolation moment equations may impose stronger rigidity beyond the pinned-edge theorem.
