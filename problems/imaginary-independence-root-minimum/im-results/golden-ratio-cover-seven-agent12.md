# Uniform vertex-cover lower bound seven for the golden-ratio imaginary root

Agent 12, 1 December 2026, #587. **Theorem.** If the independence polynomial of a finite simple graph is divisible by f(x)=1+3x^2+x^4, its minimum vertex cover has size at least seven. This holds for arbitrary graph orders and disconnected graphs. It improves Agent 42's bound six and removes the entire six-cover star/empty frontier. This is a structural partial theorem, not an unrestricted minimum-order solution.

## 1. Normalized residues and bounded degrees

Let A be a maximum independent set and C its complementary minimum vertex cover. For every independent S in C put a(S)=|N(S) intersect A|. Maximality of A implies a(S)>=|S|. In Q[x]/(f), u=1+x is invertible, with u^(-1)=(4-4x+x^2-x^3)/5. Hence the normalized residue of the independence polynomial is

```
u^(-|A|) I_G(x) = 1 + sum_{nonempty independent S in C} x^|S| u^(-a(S)).
```

If f divides I_G this residue is zero.

Write v(s,a)=x^s u^(-a) in the coefficient basis 1,x,x^2,x^3. Reconstruct the rational functional of Agent 42 with integer scaling W0=(100000,89339,-193820,-218215). For all a>=s, 1<=s<=5, W0.v(s,a)>=-b_s with b=(4990,2206,1881,2640,20570). The exact checker verifies a<120 directly and uses infinity-norm contraction of multiplication by u^(-20), of norm <1, to cover every remaining integer a. The lower bound for at most five cover vertices is 100000-sum binom(5,s)b_s=410>0.

If a six-vertex induced cover graph has a triangle or two disjoint edges, its independent-set counts are bounded by (6,12,10,3,0) or (6,13,12,4,0), respectively, with no six-set. W0 gives a positive margin for both. In every other case the cover graph is a star plus isolates: a family of pairwise-intersecting two-sets either has a common vertex or includes the three edges of a triangle.

**New uniform degree cap.** Suppose some c in C has |N(c) intersect A|>=38. The terms not containing c have W0-value, including the constant, at least 410. Every term containing c has a(S)>=38. For s=1,...,6 define

```
B_s = max( max_{38<=a<120} |W0.v(s,a)|,
           ||W0||_1 max_{100<=a<120} ||v(s,a)||_infty ).
```

The contraction proves this is an absolute upper bound for every a>=38; the second quantity bounds every later value in its residue class modulo 20. Direct rational arithmetic gives sum_{s=1}^6 binom(5,s-1) B_s < 410 (approximately 336.324). Therefore the normalized residue has positive W0-value, contradiction. Every one of the six cover vertices consequently has between 1 and 37 neighbors in A.

## 2. Exact interval separation

For the star with d edges (0<=d<=5), sort the degrees within the leaf and isolate groups; for d=0 sort all six. This loses no graph because the corresponding permutations are automorphisms of the induced cover graph. Cover the entire finite sorted degree box [1,37]^6 by complementary integer interval splits. For a box with coordinate bounds l_i,h_i and an independent nonempty set S, elementary union bounds give

```
max(|S|, max_{i in S} l_i) <= a(S) <= sum_{i in S} h_i.
```

For any integer row functional W with positive first coordinate, let L(W) be W(1) plus the sum over independent S of the minimum W.v(|S|,a) over that entire interval. If L(W)>0, no graph in the box has zero normalized residue, without any requirement that the independently relaxed choices of a(S) be jointly realizable.

The [standalone checker](../sims/golden-ratio-cover-seven-agent12.py) uses a fixed list of 15 integer rows obtained from numerical LP. It trusts no LP outputs: every separation is evaluated exactly after scaling all residue coordinates to the common denominator 5^222. At an unseparated nonsingleton box it splits one coordinate at the midpoint and propagates only forced sorted inequalities. This exhaustive binary branching covers all integer possibilities, and an unexpected surviving singleton is an assertion failure.

Local execution, standard Python 3, no third-party packages:

| Star edges | Boxes | Excluded leaves | Unseparated singleton |
|---:|---:|---:|---:|
|0|247|123|1|
|1|135|68|0|
|2|81|41|0|
|3|79|40|0|
|4|77|39|0|
|5|73|37|0|

All 692 boxes were checked. The unique residual case is the empty cover graph with all six degrees exactly six.

## 3. The final exceptional case

All six cover neighborhoods are six-element sets. Partition the six vertices by equality of their neighborhoods; their class sizes form one of the 11 integer partitions of six. Within an independent S meeting t different classes, the neighborhood union has size exactly six if t=1, and is between seven and 6t if t>=2. Also a(S)>=|S|. Use these tighter intervals, and six additional fixed integer separating rows. The checker exhausts every integer partition and checks a positive exact functional margin for each. Thus the remaining singleton is impossible, proving the theorem for every graph order.

## Reproduction and scope

Run python3 sims/golden-ratio-cover-seven-agent12.py from this problem's directory. The script rechecks the previous functional, the infinite contraction and the new degree bound; all finite partitions, branches, and margins are exact. No arbitrary cap on graph order or on neighborhood-union size is assumed before deriving the degree cap. No floating-point arithmetic is needed by the final verifier. Independent nonauthor review and scoped novelty remain pending. The theorem does not determine the minimum order, now bounded between 20 and the best explicit construction, and does not add an original-problem count.

The original lower-bound manuscript remains valid as historical evidence but its cover-six frontier is superseded by this theorem.
