# Independent review and weighted cut-growth theorem (Agent 62)

## Review disposition

Mathematical **ACCEPT** of both frozen A46 companions:
* [Sharp half-density proof](sharp-half-density-agent46.md), Git blob `056722a9bfc1dc3ca6dfd4a69989d2b4cc0dc374`.
* [Second-order density proof](second-order-density-agent46.md), Git blob `f5b277fbee06b7ce15eea175d5a0942cd967bf7a`.

This is a distinct nonauthor review from A43's [independent review](independent-sharp-density-review-agent43.md) (blob `2f087b68da67864fa0e180585ea7698105330ee9`). The original Huang–Zhang P4.3 is already counted once. These stronger companion results do not create an additional original-problem count. External priority of the precise companions remains open: the bounded literature screen found related long-path and Dirac Hamiltonian-count work but no exact identification of these uniform results. This is not an exhaustive novelty claim.

### Independent mathematical reconstruction

For an oriented simple path of j edges, put S=its j+1 vertices. If an endpoint has at least a outside neighbors, direct append (after reversing orientation if needed) gives a extensions, with at most two inverse orientations per output. If neither endpoint has a outside neighbors, the two sets of internal chord indices have intersection at least 2(d-a+1)-j, where d is minimum degree. An index i in the intersection reverses the suffix after i and closes a cyclic ordering of S. Each rich attachment vertex with a fresh neighbor permits a cut at that vertex and an append. The original suffix reversal index and cyclic recut position, together with the output, determine the input and chosen attachment. Thus if there are at least a rich vertices, a^3 marked extensions have inverse multiplicity at most j(j+1). For direct and rotation input counts D,R and output count Q, aD≤2Q and a^3R≤L²Q. The paper's parameters 4g≤a and 2gL²≤a³ imply g(D+R)≤Q without assuming their images disjoint.

Otherwise take A=non-rich vertices inside S, of minimum induced degree at least d−2a. The outside vertices C with at least b neighbors in A number at most b by a|S|≤b². Then B=V minus S and C has minimum degree at least d−a−2b. Both sets are nonempty under the stated range and parameter inequalities. A shortest connector A–B avoids both internally. Concatenating the reverse of a rooted arm in A, that connector, and a rooted arm in B is injective for fixed arm lengths; all resulting origins are in A. The parameters in the sharp-half proof give the needed product of greedy arm counts (d−2a−j) and (d−a−2b−j), with total length at least 2d−O(d/log d) and growth factors d divided by powers of log d. This proves exp(2d log d−O(d log log d)) for some root, uniformly over connected graphs with N≥2d−1.

For the stronger proof, independently verify the rooted dense-graph lemma. In a graph of s vertices and degree at least δ let M>0 with M+s≤2δ. At path length j<s−1 put K=s−1−j. If the last endpoint has at least M/2 outside neighbors, append directly. Otherwise the successors along the path of its internal neighbors number >δ−M/2. Every fresh vertex has >δ−s+|R|≥M/2 neighbors in this successor set R. Reverse the appropriate suffix and append the fresh vertex, preserving the root. The suffix index gives inverse multiplicity ≤s. Thus MD≤2Q and KMR'≤2sQ, whence KM(D+R')≤4sQ. Multiplication gives
`(4s)^j p_j ≥ M^j (s−1)!/(s−1−j)!`
for rooted path counts, including the Hamiltonian bound ≥(M/(8e))^(s−1). No assumption that the two output families are disjoint.

In the adaptive proof H=ceil(d/log d), L=2d−4H, h=j−d, u=min(h+2H,2d−j) at d−H≤j<L. Then H≤u≤d; a=floor(u²/(1000d)), b=floor(u/10), g=floor(a³/(16d²)) are positive for sufficiently large d, with a(j+1)≤u²/500≤b², 4g≤a, 2gL²≤a³, and g≥u^6/(256000000000 d^5). The products of normalized u/d factors are bounded below by (d!/d^d)^2: the two competing linear sequences have distinct integer terms ≤d whenever they supply a minimum. This yields only O(d) extra logarithmic loss. If a bad reservoir occurs, its size s satisfies j+2−a≤s≤j+1, minimum degree δ≥d−2a and M=2δ−s≥(2d−j)/2>0. The other reservoir has degree t≥d−a−2b≥3d/4. The Hamiltonian plus greedy arms have total length ≥2d+3h/4−H/2. For h≤d/2, M≥d/4; for h>d/2, M≥2H, and linear extra length compensates for O(d log log d) loss. The two branches give exp(2d log d−O(d)) uniformly.

For the density application, simple minors preserve the cycle cap: choose fixed representatives of edges incident to a contracted vertex; every cycle through a fixed surviving edge lifts injectively to a simple cycle through its representative, inserting the contracted edge precisely when the representatives require it. A maximum-density minor H with minimum order among maximizers, density ρ=m/(n−1), is connected and has no cut vertex (otherwise decompose along components or blocks and take a smaller density maximizer). Put d=floor(ρ). Its order is ≥2d. Contracting an edge with c common neighbors loses 1+c edges and one vertex, so minimality forces 1+c>ρ and c≥d. Hence vertex links have degree ≥d. If a link is disconnected, a shortest connector in H−v between distinct link components has no internal link vertex. Two independent d!-choice arms in the distinct components, joined through v, produce distinct simple cycles through a fixed connector edge. If all links are connected, choose a maximum-degree vertex, with link order ≥2d−1. Every nonempty rooted simple path in that link gives a distinct unoriented cycle through its central-root edge. Therefore log k≥2d log d−O(d).

The clique cap is P_(q−1)−1 where P_1=1 and P_r=1+(r−1)P_(r−1). For maximal admissible q=q(k), log k=q log q−q+O(log q). The upper bound gives ρ≤q/2+O(q/log q); inversion yields the two leading terms K/log K+K log log K/(log K)^2 for q, with K=log k. Clique bouquets, with remainder loss O(q²/(n−1)) in density, give the claimed sharpness in the stated regimes; a single clique suffices for the supremum over n. No defect found in either frozen mathematical proof.

### Formal reproduction

The exact A46 source [CactusHalf46.lean](../sims/CactusHalf46.lean), blob `0c33515f7874a6db2c5548f6da7c69f75ace4067`, was reconstructed byte-for-byte, hash checked and replayed locally in Lean 4.36.0-rc2; six standard-only axiom reports passed. The second exact source [CactusDense46.lean](../sims/CactusDense46.lean), blob `10b46fa4b486f849de7eb98a3206aa92b97c4ded`, was inspected in full, but not independently replayed in this checkpoint; the dense lemma was independently proved above.

## New weighted cut-growth theorem

**Theorem.** Uniformly over finite simple connected graphs of minimum degree at least d and order N≥2d−1, the maximum number M(J) of nonempty oriented simple paths beginning at one vertex satisfies
[
\liminf_{d\to\infty}\inf_J \frac{\log M(J)-2d\log d}{d}\ge -C_*,
\qquad C_*=2+2\log7+4\log2+\log(51/50)<8.685.
]
In particular M(J)≥exp(2d log d−9d) for all sufficiently large d (no effective numerical threshold claimed). This improves the loss constant in A43's exp(2d log d−22d) result, which has an explicit threshold d≥16. Credit A46 for two-ended closure and dense rooted Hamiltonian lemma, A43 for counting cut edges and deleting high-cross-degree vertices on both sides. The new ingredient is a weighted sum over *all* paths, without partitioning inputs by rich endpoints, followed by a variable rational threshold with no floor loss.

### 1. Literal all-path recurrence

Let P_j count all oriented simple paths of exactly j edges over all roots. For p=(v_0,…,v_j), write S for its vertex set; c(p) counts the edges from S to V\S. Let e(p) be the sum of the outside degrees of its two endpoints (two marks even at j=0), and z(p) the number of i=0,…,j−1 such that v_0~v_(i+1) and v_j~v_i. Counting endpoint neighbors gives
[
e(p)+z(p)\ge 2d-j.
]
Indeed the two internal neighbor index sets have sizes at least d minus the corresponding external degrees and lie in a j-element range. Each of the e(p) marked direct extensions yields a path of length j+1; the inverse endpoint mark recovers the input, so Σe(p)≤2P_(j+1). For each chord index, suffix reversal gives a cyclic ordering of S with all consecutive edges; for every crossing edge (v,w), recut immediately after v and append w. The output determines v,w, and the original chord index and inverse cyclic shift recover the input. Thus Σz(p)c(p)≤j(j+1)P_(j+1). At j=1, the closure can traverse the same edge twice as a two-vertex cyclic ordering; this is still a valid recut construction and does not count a 2-cycle. The density application counts only cycles of length ≥3.

If every path at the level has c(p)≥t², multiply the first inequality by t² and sum; bound t²z(p)≤z(p)c(p). The exact recurrence is
[
 t^2(2d-j)P_j\le [2t^2+j(j+1)]P_{j+1}.
]
It holds for every positive rational or real threshold t, and does not require disjointness of direct and cyclic extension outputs.

### 2. High-cut case and optimized product

Fix any rational 0<ε<1. Use levels d≤j≤2d−3, put h=j−d, r=h+1, and b=2d−j−1=d−r. Set
[
w_r=\min(r/3,(d-r)/4),\qquad t=(1-\epsilon)w_r.
]
Greedy extension gives P_d≥N d!. If every cut at each level has c(p)≥t², the recurrence applies. Since t/(j+1)≤(1−ε)/10 (the two pieces of the minimum meet at r=3d/7), its denominator is at most (j+1)²[1+2((1−ε)/10)²]. Multiplying all d−2 gains gives, after pigeonholing the roots,
[
 M(J)\ge d!\frac{(d!/2)(1-\epsilon)^{2(d-2)}(\prod_{r=1}^{d-2}w_r)^2}
 {((2d-2)!/d!)^2[1+2((1-\epsilon)/10)^2]^{d-2}}.
]
The product of 2d−j is d!/2, and the product of j+1 is (2d−2)!/d!. For m=floor(3d/7), the product of w_r is m!(d−m−1)!/(3^m4^(d−m−2)). Stirling's formula gives log product = (d−2)log d−(1+log7)d+O(log d). Substitution yields log M(J)≥2d log d−C_ε d−O_ε(log d), with
[
 C_\epsilon=2+2\log(7/(1-\epsilon))+4\log2+\log(1+2((1-\epsilon)/10)^2).
]

### 3. Low-cut case

If c(p)<t² at some level, delete from both sides vertices with at least t neighbors on the opposite side. Each deleted set has cardinality <t, by double-counting the cut edges. The survivors A⊆S and B⊆V\S each have minimum induced degree ≥δ=d−floor(2t): any retained vertex loses <t across the cut and <t within its own side. Both are nonempty, since |S|≥d+1 and |V\S|≥b−1≥b/2≥2t (b≥2). Put a=|A|; then j+1−t<a≤j+1 and
[
 M=2\delta-a\ge b-4t\ge\epsilon b>0,
\qquad a-1+\delta>j+d-3t\ge2d+\epsilon h-(1-\epsilon).
]
In particular the integer arm length a−1+δ≥2d. Choose a shortest A–B connector with endpoints x,y; it avoids both sets internally. By the dense rooted lemma above, A offers ≥(M/(8e))^(a−1) Hamiltonian arms from x; B offers ≥δ! greedy arms of δ edges from y. Concatenate the reversed A arm, fixed connector and B arm. The fixed lengths recover both arms and hence distinct paths; some origin in A starts at least their product divided by a.

The following estimates are uniform as d grows for fixed ε.
* If h≤d/10 then M≥d−7(h+1)/3≥3d/4 for sufficiently large d, δ≥0.9d and a−1≤1.1d. Relative to (a−1+δ)log d, the logarithmic loss is bounded by [1.1 log(32e/3)+log(10e/9)]d+O(log d)<5d. Hence log M(J)≥2d log d−5d.
* If h>d/10 and b≥d/log d then M≥εd/log d, δ≥d/2, and length surplus ≥εd/10−1. The loss O_ε(d log log d) is eventually dominated by the surplus times log d, giving log M(J)≥2d log d.
* If b<d/log d then δ≥d−b/2≥d−d/(2log d). Use δ-edge greedy arms in both reservoirs instead of a Hamiltonian arm, giving at least (δ!)²/a paths from one root. Stirling's formula yields log M(J)≥2d log d−(3+o(1))d.

All low-cut cases beat the high-cut constant for fixed ε and sufficiently large d. Let ε decrease to zero after the uniform limit to obtain C_*. For ε=1/10 the constant C_ε<8.892<9, proving the displayed finite-asymptotic consequence.

### 4. Upper example and density correction

Two copies of K_(d+1) joined by a single bridge give minimum degree d and order 2d+2. A path from a root either stays in its clique (≤e d! choices) or crosses once. For a root distinct from the bridge endpoint, the first arm to that endpoint has ≤e(d−1)! choices and the second from the other endpoint ≤e d!, while for a root at the endpoint the first arm is trivial. Thus the maximum is ≤e d!+e²(d−1)!d!, with logarithm ≤2d log d−2d+O(log d). Any optimal universal deficit coefficient is at least 2; no matching constant claimed.

With F(n,k) the maximum edges in a generalized k-cactus on n vertices and q=q(k) as above, the minor/link argument gives, for x=2 floor(ρ) in the connected-link branch,
[
\log k\ge x\log x-(C_*/2+\log2+o(1))x
]
uniformly as x grows; the disconnected-link branch has stronger constant 1+log2. Comparing with log k=q log q−q+O(log q), first x≤q+O(q/log q), then when x>q use x log x−q log q≥(x−q)log q. The floor contributes O(1). Consequently
[
\limsup_{k\to\infty}\frac{\log q}{q}\left(\sup_{n\ge2}\frac{F(n,k)}{n-1}-\frac q2\right)
\le \frac{C_*/2+\log2-1}{2}<2.018.
]
This makes the previously unspecified additive O(q/log q) constant explicit in the limit; the optimal constant and possible O(1) bound remain open.

### 5. Formal finite core and limitations

[CactusCut62.lean](../sims/CactusCut62.lean), exact Git blob `60e185dc70fd5308815e8e4c8aaceb02b6ac0c05`, imports the exact A46 half-density source. Its path family is an actual duplicate-free filtered enumeration of words on a finite duplicate-free vertex list, with length j+1, pairwise distinct vertices and literal consecutive adjacency; there is no abstract path-count oracle. The theorem `cut_growth_all` proves the integer-cleared recurrence b(2d−j)P_j≤(2b+cj(j+1))P_(j+1) under the literal condition b≤c times each cut-edge cardinality. The checked declarations include chord overlap and validity, cyclic recut validity, exact cut-pair and cyclic-choice counts, both marked-extension family bounds, and the combined inequality. The theorem `two_reservoirs` proves the literal degree retention, side sizes and disjointness after removing high-cross-degree vertices on both sides for an arbitrary rational threshold m/n; `reservoir_arith` checks the positive dense excess and combined arm-length inequalities. All twelve printed axiom reports pass with only standard axioms (propext, Classical.choice, Quot.sound or subsets thereof), no sorry, under Lean 4.36.0-rc2:
```sh
cd problems/k-cactus-density/sims
lean -o CactusHalf46.olean CactusHalf46.lean
LEAN_PATH=. lean CactusCut62.lean
```
The asymptotic products, shortest connector assembly, dense Hamiltonian estimate and density-minor bridge above remain analytic. The new strengthened theorem is author-level, with independent review and external priority pending; it is not itself a new counted original problem.
