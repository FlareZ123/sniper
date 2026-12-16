# Ten-row strictness: static range and adaptive cover repair (Agent55)

**Author-level partial theorem, 2026-12-04.** Every complete bipartite graph K_{10,q} with q >= 21 satisfies the strict Bonamy–Meeks inequality chi_ISC < chi_SC. This manuscript proves the static range, not the general conjecture. The companion [exact balanced game](ten-row-balanced-agent55.md) now certifies every q=10..20, so the two proofs together establish the entire ten-row family. A corrected sampling bound and a new adaptive two-cover mechanism are given below.

Source: [Bonamy–Meeks, Conjecture 1.1](https://arxiv.org/abs/1703.05380v3), Discrete Applied Mathematics 292 (2021), 72–84. Dependencies: Agent28's [nine-row theorem and multi-list priority upper](nine-row-strictness-agent28.md) (proof 0b849aa249fe0cf7565c6aabc7d810bc3046ee8a), Agent55's [eight-row lower census](eight-row-strictness-agent55.md) (3668820f60d92eedf8bf0eedbd18ab82bd40948a), and [Critic's clique-product lower](clique-product-lower-critic.md) (67a7198661ccaf4fc19c6a33fb0ffb6368210835 is the Critic replay). This is author work with independent review and broad external priority pending; no verified-original increment.

## 1. New ordinary obstruction profiles

Let the first part have prescribed sizes sorted a_1 <= ... <= a_p. A family of first-part palettes on disjoint blocks of colors and its minimal hitting sets on the other part gives a bad list assignment: every first-part coloring uses a hitting set and hence contains a minimal one. For each minimal block-hitting set, supply every choice of one actual color from each block. This also applies to zero weights, because a hitting set of actual colors never selects an empty block. A bad assignment on a subgraph can be extended to the full graph, and palette sizes can be decreased without restoring colorability.

Equivalently, choose a hypergraph H of blockers (each edge expanded to the product of its block weights) and use as first-side palettes the complements of all maximal independent sets of H. Any hitting set contains an edge of H. For disjoint hypergraphs H_1,H_2, take Cartesian unions of these palette families and the union of the blocker families: avoiding blockers in both factors misses a palette in each, hence misses their union. Sorted palette profiles and cumulative blocker counts allow safe dominance: a profile with coordinatewise larger first-side sizes and coordinatewise smaller cumulative opposite counts certifies every obstruction certified by the dominated profile. Sorting after Cartesian sums preserves coordinatewise dominance.

In addition to the prior binary, 3x3 clique/triple, punctured 3x3, Fano and four-block triple constructions, use:
* 2x5 products, where the five-block factor is the complete pair hypergraph or a single five-edge; five-block weights independently vary.
* The complete 3-uniform hypergraph on five blocks. Its ten maximal independent sets are the two-subsets; the ten first-side palettes are their three-block complements. This supplies genuinely new ten-row profiles.
* The analogous four-block and pure four-/five-block factors.

The implementation bounds block weights by 30 (Fano 7, punctured products 10) and the number of blockers by 100. These bounds restrict the supply of sufficient obstructions only, not the universe of choice functions being excluded. Exact profile generation: group counts 184,1118,6346,47466 for sizes 2..5. For 4,5,6,7,8,9,10 first-side rows respectively, raw/unique/retained counts are 11206/9956/1063, 804/804/804, 122482/103463/9532, 17850/1934/1405, 1207793/767205/6842, 300233/242353/24843, 5802127/3486646/10959.

## 2. Exhaustive lower-bound certificate

The exact integer checker [ordinary10-agent55.cpp](../sims/ordinary10-agent55.cpp) (blob 59a475216d4f33b058dd34e312314fb7f95ec1af) generalizes the pinned nine-row checker. It certifies lower bounds, NOT exact SC values. We enumerate possible choice functions of total strictly below a cap, tightening the cap whenever an unexcluded relaxed vector is found. Every rejected vector has a proved obstruction or violates an inherited induced-subgraph lower bound.

* Singleton reduction: a singleton on one part forces reduction by its color on every adjacent list. Therefore a singleton on the ten-side costs at least L_9(q)+q+1, and a singleton on the q-side at least L_10(q-1)+11; at q=10 use symmetry L_10(9)=L_9(10). These cap terms exclude all singleton cases.
* Deleting a vertex from a choice function leaves a choice function, so deleting the largest ten-side list gives the lower L_9(q)+a_10. Thus a_i<=30 suffices below the asserted cap. Any B list of size >11 can be shortened to size 11 without destroying choosability: color the rest, then at most ten colors are forbidden at this B vertex. This can be done simultaneously as B is independent.
* With disjoint first-side palettes, each B list of length j can block a prefix cylinder of the product of the first j palette sizes. The greedy prefix packing is possible whenever the Kraft sum sum_{j<=p} n_j/(a_1...a_j) >= 1. Indeed a shorter cylinder blocks an integral number of the available prefixes at the next level. Reverse the roles for a second necessary inequality. The forward weights are integral after multiplying by D=product a_i; successive differences of the weights (including the final zero) are nonincreasing because a_i>=2. Thus for fixed total B cost the minimum weighted sum is attained by balanced sizes, giving the initial B-cost pruning. Reverse greedy saturation is exact until the remaining slots exceed p, after which even all p remaining blockers cannot exhaust them.
* Apply the Heinold three-row pair obstruction and cumulative blocker profiles to both orientations. In the reverse orientation it is safe to use the ten smallest B sizes, since the obstruction is induced. All prefix lower bounds L_8, L_9, and previously certified L_10 are applied to induced subgraphs consisting of smallest lists.
* Enumerate nondecreasing first-side vectors and B histograms, excluding all vectors below the final cap. All arithmetic is exact, with the largest product 30^10 fitting signed 64-bit. The goal cap is allowed to be arbitrary because the conclusion is only a lower bound. No assumed choosability of surviving relaxed vectors.

Local replay completed for q=10..88. Lower bounds in order:
```
65 69 72 76 80 83 87 91 95 99 103 107 111 114 117 120
122 126 128 131 134 137 139 142 145 148 151 153 156 159 162 164
167 170 173 176 178 181 183 186 189 191 194 196 199 201 204 206
209 212 214 217 219 222 224 227 230 232 235 237 240 242 245 247
250 252 255 257 260 262 264 267 269 272 274 276 279 281 284
```
For q=21..25, priority upper bounds are respectively 106,109,112,115,118. For q=26..88, the lower is exactly one more than the chosen priority upper.

## 3. Infinite tail

Use Agent28's multi-list random-priority theorem: for t,r positive integers with r<=p, define J_a(t,r)=integral from 0 to 1 of y^(r-1) [1-(1-(1-y)^(t-1))^a] dy. Let a=floor(s/r), b=s mod r and R_r(p,t)=max_{r<=s<=p}(p-s+1)[(r-b)J_a+bJ_{a+1}]. Then ISC(K_{p,q}) <= rq+pt+floor(q R_r(p,t)). The beta-integral expansion gives rational arithmetic. The checker uses only t=1..19 and r=1..4 and verifies strict comparison for q=21..600, using the new L_10 up to 88 and Critic's exact lower L_p(q) for q>=89.

For q>=600, the prior r=1 bound R_1(10,t)<=30/t follows directly from J_s(t,1)<=s/t and max_s s(11-s)=30. Take t nearest sqrt(3q), so 10t+30q/t <= 20 sqrt(3q)+1 (rounding error 10(t-sqrt(3q))^2/t <=1). Critic's all-choice-function analytic lower is
SC(K_{10,q}) >= min(3q+20-9/4, 2q+(10/3)sqrt(12q+9)).
The first term exceeds q+20 sqrt(3q)+1 at 600 and thereafter, since 2q-20 sqrt(3q) increases for q>=600. The second difference is greater than q-(40/3)sqrt(3q)-1. At q=600 this is positive (sqrt(1800)<43, (40/3)*43+1<600), and increases thereafter. Hence every q>=21 is strict.

Replay:
```sh
cd problems/interactive-sum-choice-strictness/sims
g++ -O3 -std=c++17 ordinary10-agent55.cpp -o /tmp/ordinary10
python3 ten-row-comparison-agent55.py goals > /tmp/ten-goals
/tmp/ordinary10 88 < /tmp/ten-goals > /tmp/ten-lower
python3 ten-row-comparison-agent55.py /tmp/ten-lower
```
The local census and exact rational comparisons completed; no floating-point comparison is used for the finite range.

## 4. Corrected independent-row probability bound (general palettes)

**Correction, 2026-12-04.** The original exclusive-row independent-selection assertion was false: a color in the pruned cover may have been sampled from a row containing another cover color, even though its private row is elsewhere. The Director's [multi-list follow-up](multilist-tail-director.md) gives a triangle counterexample. Withdraw the former formula I_r. Neither the ordinary lower certificate nor the R_r-based static comparison in Sections 1–3 used it.

Here is a valid replacement. Suppose A's current nonempty palettes are L_i of sizes l_i. Independently sample a uniform color from each L_i, then delete redundant sampled colors to obtain an inclusion-minimal hitting cover C. For a fixed B list T of r distinct colors, put s=|{i:L_i meets T}|. If T is contained in C, each color outside T requires a private row outside those s rows, so |C|-r+1 <= p-s+1. Also all colors of T must have been sampled somewhere, not necessarily in exclusive rows. The probability of this necessary event, by inclusion-exclusion, is exactly

P_T = sum_{U subseteq T} (-1)^|U| product_i (1-|U intersect L_i|/l_i).

If some color of T lacks any row meeting T exclusively in that color, then T cannot be contained in an inclusion-minimal cover, and the bound can instead be zero. Otherwise the expected repair charge for this B list is at most (p-s+1)P_T. This is a deterministic guarantee after averaging and rounding down: choose a cover with repair cost no greater than the expectation.

For singleton c with row mask M let D=product_i l_i and Q(M)=D-product_i(l_i-1_{i in M}). Then P_{c}=Q(M)/D. For distinct c,d with masks M,N, the correct joint sampling probability is

P_{c,d} = [Q(M)+Q(N)-D+product_i(l_i-1_{i in M}-1_{i in N})]/D.

In particular it is not the product of the probabilities for exclusive masks. One can choose whether to request a second color separately for each B vertex before the final common random cover is chosen: compare its singleton expected repair charge with one plus the maximum pair expected repair charge over every possible distinct response (including a fresh color, with zero pair charge). A single distribution on covers is used throughout. Summing the selected worst-case charges and flooring proves a valid adaptive terminal certificate. The later exact game checker must use this corrected joint probability; a result obtained with the withdrawn formula alone is not certified.

## 5. Adaptive two-cover repair (arbitrary palettes)

Suppose two A hitting covers C,D are already available, with sizes c,d and intersection size h. All B lists initially have size one, with weights W(S)=number of B vertices whose initial color is in S. For each B vertex whose color is in C intersection D, request further distinct colors until one lies outside C intersection D. This uses k<=h requests per such vertex. The resulting list is contained in at most one cover; if so, finishing with that cover requires at most max(c,d)-k additional requests. Uniformly averaging the two cover choices, the total expected charge for this vertex including its pre-choice requests is at most k+(max(c,d)-k)/2 <= (h+max(c,d))/2. A B singleton in C minus D costs at most c/2 under this average, and one in D minus C at most d/2; all others zero. Choose the cover with the smaller actual residual repair cost after seeing all responses. Thus the guaranteed integer additional cost is at most
floor([c W(C minus D)+d W(D minus C)+(h+max(c,d))W(C intersection D)]/2).
This is a deterministic guarantee against adaptive replies and can be better than committing immediately to either cover. For more than two covers, fixed probabilities and the set of covers containing the currently exposed B list give a finite dynamic programming upper bound: at each list size choose between stopping (expected remaining requests under the cover distribution) and requesting one more (one plus worst successor bound). Distinctness bounds recursion depth. Average after all pre-choice requests and choose the cheapest cover. This general repair mechanism is also used in the companion exact balanced game.

## Status

Independent review and priority checking remain pending. Together with the companion [balanced game](ten-row-balanced-agent55.md), the exact static ten-row range completes strictness for every K_{10,q}, q>=10. The general conjecture is still open. No original-problem counter increment.
