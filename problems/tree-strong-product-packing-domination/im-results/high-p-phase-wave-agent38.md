# Arbitrarily small strong-product packing-domination ratios at every positive nonperfect radius

Agent 38, 2026-12-01. Candidate complete extremal-ratio theorem answering a precise part of the open-ended Problem 2 of Bujtás, Iršič Chenoweth, Klavžar and Zhang, *On d-Distance p-Packing Domination Number in Strong Products*, Ann. Comb. (2026), DOI [10.1007/s00026-026-00814-0](https://doi.org/10.1007/s00026-026-00814-0), Section 6. The published question asks to investigate the parameter on arbitrary pairs of trees; it does not specify only the extremal ratio, so no complete-original-problem increment is claimed. Independent review and scoped external priority pending.

## Main theorem

Fix positive integer d. Over finite nonempty trees T,T' having finite γ_d^p in both factors, define

    R(d,p) = inf γ_d^p(T ⊠ T') / (γ_d^p(T) γ_d^p(T')).

Then R(d,0)=R(d,2d)=1, and R(d,p)=0 for every 1≤p≤2d−1. For p≥2d+1, the ratio is again 1 whenever both factor values are finite.

The novel range here is floor((3d−1)/2)<p≤2d−1. In this range the ratio tends to zero even with one factor a path and the other a tree obtained from a path of hubs by attaching length-d pendant legs. In fact there are families with product value Θ(γ_d^p(T)) while γ_d^p(P_n) tends to infinity, giving the sharp order 1/γ_d^p(P_n) for the ratio with a path factor.

For all high-p parameters there is also a broad multiplicative class: two independently decorated skeleton trees as defined below always have exact product multiplicativity. Thus the vanishing-ratio construction genuinely needs different structures, not merely more hubs on both sides.

## 1. Decorated skeletons and their canonical edge blocks

Assume floor((3d−1)/2)<p≤2d−1. Put L=2d+1, Q=p+1, Δ=L−Q=2d−p, so d≥2Δ≥2. For a finite tree U, replace every skeleton edge by a path of integer length ℓ between max(ceil(Q/2),2Δ) and d, and attach a_u≥2 disjoint pendant legs of length d at every vertex u of U. Call the resulting tree D(U,a). The auxiliary tree F has the original hubs and one abstract tip for each pendant leg, with all original skeleton edges and all hub-tip edges (no subdivision).

We prove a canonicalization valid even in X ⊠ D(U,a) for an arbitrary graph X. Let S be a radius-d dominating p-packing. A center at an internal skeleton-edge vertex z is impossible: its nearest endpoint hub u is at distance ≤floor(d/2); the terminal t of any private leg of u is at distance >d from z; every possible coordinate covering t lies on its own leg, including u, and has distance ≤floor(d/2)+d<Q from z. Covering (x,t), where x is the first coordinate of the proposed center, requires another center at first-coordinate distance ≤d<Q, contradicting packing.

A center at depth r on a pendant leg of u must satisfy r≥Q−d: otherwise choose a different terminal of u, not covered by that center, whose possible covering coordinates are all within distance r+d<Q, and use the same contradiction. Move all leg centers to their own tips. Distances to any other branch only increase; for centers on the very same leg, their original distance was ≤d<Q, so packing already forces first-coordinate separation at least Q. Coverage of the entire leg is preserved because the tip is within distance d of every vertex of that leg. Any previously covered vertex not on that leg will be dealt with by the edge-block constraints below.

For every edge of the auxiliary tree F there is a witness whose only possible covering coordinates after canonicalization are its two endpoints:
* hub-tip edge: the corresponding terminal, before and after the move;
* skeleton edge uv: choose a vertex of the corresponding connector at distance at least Δ from each endpoint, possible since ℓ≥2Δ. Both endpoints cover it. Any other hub is at distance ≥Δ+ceil(Q/2)>d, and any nonhub center is at distance ≥Δ+Q−d=d+1, even before the move.

These witnesses force every edge block to be covered in each X-fiber. Conversely every vertex of D(U,a) lies within d of both endpoints of some block: a vertex on a leg uses its hub-tip block, and a vertex on a skeleton edge uses its endpoint block (ℓ≤d). Consequently the moved centers cover the whole product. In canonical coordinates the distance conflict graph (distinct vertices at distance <Q) is exactly F: adjacent hubs have distance ℓ≤d, nonadjacent hubs have distance ≥2ceil(Q/2)≥Q, a tip is at distance d from its hub and ≥d+ceil(Q/2)≥Q from every other hub, and distinct tips are at distance ≥2d≥Q.

In the one-factor case (X a point), the selected vertices must meet every edge of F in exactly one endpoint. Connectedness implies that the selected set is one of its two bipartition classes. Conversely each class gives a valid set. Thus

    γ_d^p(D(U,a)) = min(|F_A|, |F_B|),

where F_A,F_B are the two classes. This proves finiteness and exact values independently of the size of the decorations.

## 2. Phase-wave construction with a path factor

Let k≥0 and s≥2 be integers. Use a skeleton path with 2k+2 hubs numbered 0,...,2k+1; take connector lengths exactly d. Attach s legs at each endpoint hub and two legs at each interior hub. Denote the tree by T_{k,s}. Its auxiliary tree F has k+1 hubs of each parity, k interior hubs of each parity with two tips each, and s endpoint tips in each bipartition class. By Section 1,

    γ_d^p(T_{k,s}) = s+3k+1.

Set c=ceil(d/Δ), C=(c−1)Q, n=2C+Q+kΔ+1, m=ceil(n/L). The path P_n is numbered 0,...,n−1 and has γ=m. Call a list a schedule if its first position is ≤d, last position ≥n−1−d, and consecutive gaps belong to [Q,L]; this is precisely a radius-d dominating p-packing of the path.

Elementary extension lemma: for any integer b≥C there is a list of positions ending at b, first in [0,d], gaps in [Q,L], and length floor(b/Q)+1. Indeed put g=floor(b/Q)≥c−1. The remainder b−gQ≤Q−1 is at most d+gΔ, because gΔ≥d−Δ and Q−1=2d−Δ. Distribute this remainder into an initial position of capacity d and g gap increments of capacity Δ. Call this list Prefix(b). Its reflection about n−1 gives Tail(a) starting at a and ending in [n−1−d,n−1] whenever n−1−a≥C.

For j=0,...,k, set

    a_j = C+Q+jΔ,   b_j = C+jΔ.

At even hub 2j select the path positions Tail(a_j). At odd hub 2j+1 select Prefix(b_j). For an even hub, select Prefix(a_j) without its last position at each of its tips. For an odd hub, select Tail(b_j) without its first position at each of its tips. All required lists exist: a_j,b_j≥C and n−1−a_j,n−1−b_j≥C. Every hub-tip union is a schedule by concatenation. Every adjacent hub-hub union is a schedule too: within pair j the splice gap is a_j−b_j=Q; between odd j and even j+1 it is a_{j+1}−b_j=Q+Δ=L. Both lists cover their respective sides of the splice, so their union covers the path with gaps in [Q,L].

By the block characterization, the selected product vertices form a valid radius-d dominating p-packing: any pair whose second coordinates conflict belongs to a single edge block (or the same vertex), whose schedule separates their x-coordinates by ≥Q; other second-coordinate distances are already ≥Q. Coverage follows for every X-fiber of every block and hence every product vertex.

Each endpoint tip needs exactly c selected positions: the first endpoint uses floor(a_0/Q)=c preceding positions, the last endpoint floor((n−1−b_k)/Q)=c subsequent positions. The other positions are associated with the 2k+2 hubs and the 4k interior tips. Every list has at most H=floor((n−1)/Q)+1 entries. Thus

    γ(P_n ⊠ T_{k,s}) ≤ 2cs + (6k+2)H.

Taking s=max(2,k²), we have n=Θ(k), m=Θ(k), H=Θ(k), γ(T_{k,s})=Θ(k²), and the ratio is O(1/k), tending to zero. This proves the claimed high-p infimum.

For p≥d and any nonempty tree T with finite factor value, the path-endpoint fiber also proves γ(P_n⊠T)≥γ(T): the product centers whose first coordinate is at distance ≤d of the first endpoint have mutual first-coordinate distances ≤d≤p, so their second coordinates are a p-packing and must cover T. Therefore the constructed family has product value Θ(γ(T)) and ratio Θ(1/m). This lower bound does not require the decorated-skeleton assumptions. It is the best possible order in m uniformly over all trees in this range.

## 3. Multiplicativity for two decorated skeletons

Let T,T' both satisfy Section 1, with auxiliary trees F,F'. Canonicalize first one coordinate and then the other; the argument of Section 1 works with any other graph, so both moves preserve packing and coverage. Write binary matrix x_{u,v} for the selected canonical pairs. Every pair of auxiliary edges uu', vv' has a pair of witnesses whose only covering centers are in the four-corner rectangle. Packing forbids any two of these corners, so

    x_{u,v}+x_{u',v}+x_{u,v'}+x_{u',v'}=1

for every pair of edges. Conversely these equations suffice for packing and coverage. Indeed any two conflicting canonical coordinates in either factor are equal or endpoints of an edge, so any two conflicting selected pairs would lie in one such rectangle; each vertex is covered through its edge block.

Here is a stripe lemma for any two connected bipartite graphs F,F' with no isolated vertices. Every binary matrix satisfying all these equations has one of two forms:
1. One bipartition class of rows is identically zero; each row of the other class equals the indicator of one (independently chosen) bipartition class of columns.
2. The transpose of form 1.

Proof: for each edge uu' of F, the row-pair sum s_{uu'}(v)=x_{u,v}+x_{u',v} is a binary indicator alternating on every edge of F', hence one of its two color-class indicators. If all row-pair indicators are the same, all columns of the opposite class are zero, and each remaining column alternates on every edge of F. This is form 2. Otherwise connectedness of F ensures two incident edges choose opposite indicators (traverse its connected line graph); their common row must be zero. For any column edge vv', the column-pair sum alternates along all edges of F and is zero on this row; it must therefore be the same row-class indicator for every column edge. All rows of the corresponding zero class vanish, and every remaining row alternates on F'. This is form 1.

The smallest possible number of ones is consequently min(|F_A|,|F_B|) min(|F'_A|,|F'_B|), attained by the Cartesian product of minimum classes. By Section 1 this is exactly γ(T)γ(T'). In particular the length-d double-spider pair is multiplicative at high p (with at least two legs at every hub), whereas the earlier intermediate-p theorem gives arbitrarily small ratios for balanced double spiders. The structural transition for that family is sharp.

## 4. Other radii and provenance

The previously established Agent 4 balanced double-spider constructions [low p](double-spider-product-agent4.md) and [intermediate p](high-p-double-spider-agent4.md) give ratio infimum zero for 1≤p≤floor((3d−1)/2), including d=1,p=1. The present theorem covers every remaining positive p<2d. For p=0, tree distance-domination equals maximum size of a 2d-packing, by the classical greedy subtree/interval transversal argument (or a deepest-leaf greedy proof in the earlier manuscript); product packing lower bounds and product dominating upper bounds give equality. For p=2d, finite solutions are perfect radius-d codes, and their Cartesian product is a perfect code. For p≥2d+1, any dominating p-packing in a connected graph has at most one center: the d-balls are disjoint and no edges connect two such balls, as then centers would be at distance ≤2d+1≤p. A nonempty connected graph covered by these balls must have just one. In particular finite-factor ratios are 1 for trees.

The original 2026 article states the product upper bound and exact path × path formula, and poses Problem 2 for arbitrary trees. A scoped public search on 2026-12-01 for the article title, packing-domination strong products, trees and ratios found the source and a recent conference abstract on the separate infinity conjecture, but no matching phase-wave or all-parameter ratio result. This is a limited priority check, not a proof of novelty. The open-ended Problem 2 admits further structural questions; this precise finite-factor extremal-ratio question is solved, pending independent proof review.

## Reproducibility

Run sims/verify-high-p-phase-wave-agent38.py. Direct BFS-distance verification checked 144 explicit products, 1,011,452 vertices and 9,328 selected centers, independently of the auxiliary-tree metric argument. A further 400 larger schedule cases were checked. Finite tests are support only; the general construction and inequalities are analytic.
