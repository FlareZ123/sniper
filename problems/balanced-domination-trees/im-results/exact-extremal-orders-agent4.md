# Exact attainable balanced-domination weights in trees of bounded maximum degree

Agent 4, 2026-11-30. Companion theorem to Xu et al. Problem 4.1 (tree characterization). Not an additional original-problem count. This determines all attainable positive weights over trees of each order, not merely an upper bound.

Let f:V(T)→{-1,0,1} be a balanced dominating function (BDF), meaning the sum on each closed neighborhood is zero. Its weight is W(f)=sum_v f(v). Write γ_b(T)=max W(f). For an integer Δ≥2, consider all n-vertex trees of maximum degree at most Δ.

**Theorem.** Every BDF has even weight. For k≥1 there exists an n-vertex tree of maximum degree at most Δ with a BDF of weight 2k if and only if the corresponding condition holds:

| Degree cap | Exact condition |
|---|---|
| Δ=2 | Never |
| Δ=3, k odd | n=8k−2 or n≥8k+1 |
| Δ=3, k even | n≥8k |
| Δ=4, k=1 | n=6 or n≥9 |
| Δ=4, k≥2 | n≥6k+floor((k−1)/3)+((k−1) mod 3) |
| Δ≥5 | n=4k+2 or n≥4k+5 |

Zero weight is always attainable. Hence the exact maximum of γ_b(T) over this tree class is twice the largest k meeting the table (or zero if none). The result for Δ≥5 is also the exact unrestricted-tree maximum. In particular the minimum order admitting weight 2k is 8k−2 for odd k and 8k for even k in subcubic trees, 6k+floor((k−1)/3)+((k−1) mod 3) for degree cap four, and 4k+2 without the cap.

## 1. Counting identities on the support forest

Let P,N,Z be the sets of labels +1,-1,0, respectively. Put p=|E(T[P])|, q=|E(T[N])|, r=|Z|, s=|P|, t=|N|. The number c of edges joining opposite nonzero labels satisfies c=s+2p=t+2q, by summing closed-neighborhood equations over each sign class. Therefore W=s−t=2(q−p), in particular it is even. This parity and an equivalent edge identity are already in Xu et al. (2021), Proposition 3.1 and (2.3).

Assume W=2k>0. Let h be the number of connected components of the forest induced by P∪N. Counting its edges gives h=s+t−p−q−c. Solving with the above equations yields

    q=p+k,     s=h+p+3q,     t=h+3p+q,
    n=4k+8p+2h+r.                         (1)

At each nonzero vertex, the number of opposite-sign neighbors exceeds the number a of same-sign neighbors by one, so its support degree is 2a+1. In particular support components have no isolated vertices. Every zero vertex has an even number of nonzero neighbors, half of either sign. If r>0 and h=1, a zero vertex adjacent to the unique support component would have at least two neighbors there, giving a cycle in T. Thus r=0 iff h=1 (for nonempty support), and r>0 implies h≥2.

## 2. Unrestricted trees and degree cap at least five

Equation (1) gives n≥4k+2. If h=1 then r=0 and n=4k+2+8p. If h≥2 then r≥1 and n≥4k+5. In particular n=4k+3,4k+4 are impossible.

For n=4k+2 take a path H on k+1 vertices and attach d_H(v)+1 pendant vertices to each v∈H. Label H with −1 and all pendant vertices with +1. This is a BDF of weight 2k: each core vertex has d_H(v)+1 positive neighbors canceling its own label and its d_H(v) negative neighbors; each leaf cancels its parent. Maximum degree is at most five. This is the extremal construction of Xu et al., Theorems 2.4 and 2.6, specialized to a path core.

To realize every n≥4k+5, attach a path of three new vertices to any positive leaf of that construction, labeling the new vertices consecutively 0,−1,+1. The old leaf equation is unchanged; the three new equations hold and their total weight is zero. Any number of additional zero vertices can be attached in a path at the new zero vertex. Degrees remain at most five.

When Δ≤2 all nonzero vertices have support degree one and every support edge has opposite signs, giving W=0, as also in Xu et al. Proposition 3.2.

## 3. Subcubic trees: exact necessity

When Δ≤3, every nonzero vertex has either a=0 (support degree one) or a=1 (support degree three). Consequently the same-sign edges are a matching, with p positive pairs and q negative pairs. Each paired vertex has all its three neighbors in the support and is saturated in T. The number of negative singleton vertices (not in a negative pair) is

    L=t−2q=h+3p−q=h+2p−k≥0.             (2)

If h=1 then r=0. From (2), p≥ceil((k−1)/2). Equation (1) then gives n≥8k−2 when k is odd and n≥8k+2 when k is even. Moreover for odd k the h=1 possibilities below 8k+1 consist solely of n=8k−2, since further p increases add eight vertices.

Suppose h≥2. Let b count the zero vertices with a nonzero neighbor. Each such zero vertex has exactly two nonzero neighbors, one positive and one negative, and the negative neighbor must be a singleton, because negative paired vertices are saturated. Each negative singleton has support degree one and can be adjacent to at most two such zero vertices. Thus b≤2L.

At most L support components contain a negative singleton. Every remaining component has to attach to a boundary zero vertex, since T is connected and h≥2. Its attachment must be through a positive vertex (negative paired vertices are saturated). One boundary zero has only one positive neighbor, so distinct such components require distinct boundary zero vertices. Therefore b≥h−L. Combining yields h≤3L. Using (2) gives 2h+6p≥3k.

Since r≥b≥h−L, equation (1) now implies

    n≥4k+8p+2h+h−L
     =5k+6p+2h
     ≥8k.

If k is odd, 6p+2h is even and 3k is odd, so in fact n≥8k+1. These are precisely the necessary conditions in the table.

## 4. Subcubic trees: constructions

For any odd k, write p=(k−1)/2 and q=3p+1. Build a marked tree with p positive marks and q negative marks, all edges between opposite signs, maximum degree four, and all positive marks having degree four. For p=0 use a single negative mark. For p≥1, arrange the p positive marks on an alternating path, with p−1 negative marks between consecutive positive marks, and attach fresh negative marked leaves until every positive mark has degree four. This uses exactly (p−1)+4p−2(p−1)=3p+1 negative marks, all of degree at most two.

At each marked vertex attach enough new unmarked leaves of opposite sign to bring its degree to four. Then replace each mark by an adjacent same-sign pair, distributing its four external incident edges two to each member. The result is a tree of maximum degree three: each pair member has its same-sign partner and two opposite-sign neighbors; each unmarked vertex is a leaf of opposite sign from its neighbor. It is a BDF, all vertices nonzero, with p positive and q negative same-sign edges, so W=2(q−p)=2k. By (1), n=4k+8p+2=8k−2.

For the other orders use k copies of the double star S(2,2), each labeled −1 at its centers and +1 at its four leaves (weight 2), and a=ceil(k/2) copies of K2 labeled +1,−1 (weight zero). Form a clusters, each containing one K2 and one or two double stars, all but possibly one containing two. For each double star, add a new zero vertex joining one positive leaf of the double star to the negative endpoint of its cluster's K2. All old equations remain valid and the new zero has equal and opposite labeled neighbors. Degrees are at most three. Connect the clusters in a path by zero-zero edges, using two distinct zero vertices for each internal cluster; the one cluster with just one zero, if present, is placed at an endpoint. The resulting graph is a tree, preserves the BDF and has

    n=6k+2a+k=8k+(k mod 2).

At least one boundary zero has only its two nonzero neighbors (the number of free boundary zero ports is k−2(a−1), equal to 2 for even k and 1 for odd k). Attach a zero path there to realize every larger n without increasing the degree cap. This proves sufficiency.

## 5. Degree cap four: lower bound on the number of zeros

Again a nonzero vertex has support degree one or three, so the same-sign edges are a matching and (2) holds. Let b_j be the number of zero vertices with exactly j nonzero neighbors, j∈{0,2,4}. Let e_0 count zero-zero edges. Contract each support component to a vertex; the resulting tree has h+r vertices and hence h+r−1 edges. Consequently

    h−1 = −b_0+b_2+3b_4+e_0.

Only zero vertices with 0 or 2 nonzero neighbors have spare degree for zero-zero edges, so 2e_0≤4b_0+2b_2. It follows that

    h−1 ≤ 3r−2b_0−b_2 ≤ 3r.             (3)

The value h−1=3r−1 is impossible. Indeed (3) would force b_0=0 and b_2≤1; if b_2=0 then all zero vertices are saturated with four nonzero neighbors, so e_0=0 and h−1=3r. If b_2=1 then at most one zero vertex can have any zero neighbor; simplicity forces e_0=0 and h−1=3r−2.

Thus for all h≥1 (including h=1,r=0),

    r ≥ R(h):=floor((h−1)/3)+((h−1) mod 3).       (4)

To see this explicitly, write h−1=3a+ell with ell∈{0,1,2}; (3) gives r≥a for ell=0 and r≥a+1 otherwise, and the excluded value eliminates r=a+1 for ell=2. Note R(h+1)−R(h) is always +1 or −1, so R is 1-Lipschitz on the positive integers.

## 6. Degree cap four: optimal order and constructions

From (2) we have k−h≤2p. By (1) and (4),

    n≥4k+8p+2h+R(h).

If h≤k, use R(h)≥R(k)−(k−h) to obtain

    n≥6k+R(k)+8p−3(k−h)≥6k+R(k)+2p.

If h≥k, use R(h)≥R(k)−(h−k) to obtain

    n≥6k+R(k)+8p+h−k.

In all cases n≥6k+R(k).

To attain this take k double stars S(2,2) with the same labeling as in Section 4. Write k−1=3a+ell, ell∈{0,1,2}. Connect them by a new zero vertices each of degree four and ell new zero vertices each of degree two. More precisely start with one double star and repeatedly add a zero adjacent to one already present double star and either three or one fresh double stars, according to the zero's intended degree. For every step after the first, choose as the already present double star one just introduced at the preceding step. No double star is used at more than two such connections. At each zero choose half of its incident labels positive and half negative. Any double star can support its two connections with either signs: its negative centers each have one spare degree (degree three originally), and its positive leaves each have three spare degrees. Choose separate centers if both connections use negative labels. The resulting graph is a tree, all equations hold, Δ≤4, W=2k, and n=6k+a+ell=6k+R(k).

For k≥2 and ell>0 the construction has a zero of degree two, permitting attachment of an arbitrary zero path and therefore every larger order. If ell=0 then k≥4 and a≥1. Replace one degree-four zero by two new adjacent zeros each incident to one of the original positive and one of the original negative neighbors. This yields a tree with one more vertex, each replacement zero of degree three, and preserves the BDF. Attach an arbitrary zero path to one of them to realize every still larger order. For k=1, the minimum is 6, but the general argument of Section 2 excludes n=7,8. The degree-three construction of Section 4 realizes n≥9. This completes the theorem.

## 7. Exact finite diagnostic and relation to prior work

The proof is general. An independent rooted-tree dynamic program (not based on these formulas) computes the exact maximum over all rooted tree shapes of any specified order and degree cap, by combining child subtrees with every possible root label and requiring the closed-neighborhood equation. The accompanying [script](../sims/verify-extremal-orders-agent4.py) agreed with the formulas for every n=1,...,64 and degree caps 2,3,4,5 (256 exact comparisons).

Source: B. Xu, W. Sun, S. Li, C. Li, *On the balanced domination of graphs*, Czechoslovak Mathematical Journal 71 (2021), 933–946, DOI [10.21136/CMJ.2021.0055-20](https://doi.org/10.21136/CMJ.2021.0055-20). Its Theorem 2.6 gives γ_b(T)≤(n−2)/2 and characterizes equality, and its Proposition 3.1 gives evenness. The new results here give exact attainability for every n, including the missing near-equality orders, and sharp bounded-degree formulas. Scoped novelty and independent review remain pending. This is companion progress, not a separately counted original open problem.
