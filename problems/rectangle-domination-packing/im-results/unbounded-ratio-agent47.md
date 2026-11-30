# Unbounded domination and isolation / packing ratios for rectangle intersection graphs

**Candidate complete negative answer** to both geometric-class questions in Bonamy–Csikós–Gujgiczer–Yuditsky, arXiv:2503.05562v1, Section 9 (March 2025): axis-parallel rectangle intersection graphs in the plane and axis-parallel box intersection graphs in three dimensions. In fact, for every fixed dimension at least two the ratio is unbounded, even for connected graphs, and the same holds with isolation number in the numerator.

The rectangle construction and parity-chain argument below are the dual epsilon-net construction of Pach and Tardos (SoCG 2011 version, Lemma 2.1, subsequently JAMS 26 (2013), 645–658). The new step is to turn its heavy point traces into private graph vertices and to bound the packing contributions from both kinds of vertices. We give the full argument rather than relying on a black-box epsilon-net theorem.

## Definitions and result

A packing in a graph is a set of vertices whose closed neighborhoods are pairwise disjoint; its maximum size is rho(G). The domination number gamma(G) is the minimum size of a set D whose closed neighborhood is all vertices. The isolation number iota(G) is the minimum size of a set D for which G-N[D] has no edges. Always iota <= gamma.

**Theorem.** For every integer t >= 2 there is a graph G_t represented by finitely many distinct positive-area closed axis-parallel rectangles such that, for d=4t-3 and q=2^(d-1),

    iota(G_t) >= (t+1)q,
    rho(G_t) <= 3q,
    |V(G_t)| <= 3*4^d.

Consequently gamma/rho >= iota/rho >= (t+1)/3, which tends to infinity. In particular these ratios can grow at least on the order of log |V|. The same assertion holds with iota replaced by gamma and with one target rectangle per point rather than two.

## 1. Canonical rectangles and heavy cells

In the open square (0,2^d)^2, for i=0,...,d, 0 <= a < 2^(d-i), 0 <= b < 2^i, put

    R(i,a,b) = (a*2^i,(a+1)*2^i) x (b*2^(d-i),(b+1)*2^(d-i)).

At each level i these tile the square apart from boundaries. Let F be the subfamily with both a and b even. At i=0,d there are q rectangles in F, and at each intermediate level q/2. Hence

    M=|F|=(d+3)*2^(d-2)=2tq.

Let P consist of the centers (x+1/2,y+1/2) of all integer unit cells in the square contained in at least t members of F. All such centers are off all rectangle boundaries. A transversal is a subfamily S of F whose union contains P.

## 2. Transversal lower bound (Pach–Tardos parity-chain lemma)

For arbitrary S subset F, select a set T of canonical rectangles by the rule

    R(i,a,b) in T iff
    a+b mod 2 equals 1 if R(i,2 floor(a/2),2 floor(b/2)) in S,
    and equals 0 otherwise.

The even-rounded anchor belongs to F. Thus T includes F minus S, and excludes S.

At every level T has exactly q rectangles: if i<d, pair the two a-indices 2A and 2A+1 for each fixed b; the pair has a common anchor and exactly one member satisfies the parity condition. At i=d use the analogous b-pairing (d>=1).

For consecutive levels i and i+1, an element R(i,a,b) of T has precisely one successor in T of the form R(i+1,floor(a/2),2b+e), e in {0,1}. Both possible successors have a common anchor; exactly one meets the parity rule. Conversely each element R(i+1,A,B) has precisely one predecessor in T of the form R(i,2A+e,floor(B/2)), by the identical argument for a-pairs. The successor relation is therefore a bijection between consecutive levels, partitioning T into q chains of length d+1.

In each chain x-intervals are nested increasingly and y-intervals decreasingly. The common intersection contains the product of the first x-interval and last y-interval, an open integer unit cell. Its center lies in exactly the chain rectangle at each level, since level-i interiors are disjoint. No element of S contains this center, because T excludes S.

If S covers every center in P, each chain has at most t-1 members of F: otherwise its center belongs to P but is not covered. The members of F minus S are all in T, so

    M-|S| <= (t-1)q,
    |S| >= (t+1)q.

In addition, taking S empty gives a partition of F into at most q subfamilies with common intersection (each is a subset of a T-chain). Therefore the intersection graph of F has independence number at most q. This stronger bound could be replaced by the elementary equal-area bound 2^d without affecting unboundedness.

## 3. Realize the graph with positive-area closed rectangles

Shrink every member of F inward by 1/8 on each of its four sides, making the resulting rectangle closed. All endpoint coordinates of the original intervals are integers. An intersection of two open canonical rectangles, if nonempty, has overlap of length at least 1 in each coordinate, so shrinking preserves every intersection. It introduces none. Membership of every unit-cell center is unchanged, and each center lies at distance at least 3/8 in the appropriate coordinate from all new boundaries.

For each p in P add two distinct closed nested squares centered at p, with half-side lengths 1/8 and 1/4. These intersect each other, are disjoint from all squares associated with other centers, and meet precisely the same ground rectangles as the original center. (Centers differ by at least 1 in some coordinate; each ground boundary is at least 3/8 away in the relevant coordinate.) Thus the graph G_t has ground vertices F, and one private adjacent twin pair for every heavy center p, each adjacent to precisely F(p)={R in F:p in R}. The representation has no zero-area or duplicate rectangles.

## 4. Isolation lower bound

Let D be any isolating set. The edge between the twin squares of p must meet N[D]. Hence D contains a ground vertex in F(p) or a vertex of that twin pair: only those vertices can dominate one of the endpoints. Replace each selected target vertex at p by an arbitrary member of F(p), retaining selected ground vertices and deleting duplicates. Such a member exists since |F(p)|>=t. The resulting subfamily S of F has |S|<=|D| and covers every center in P.

By Section 2, |D|>=(t+1)q. This applies to every isolating set and proves the isolation and domination lower bounds. With a single square instead of each pair, the same argument applies to dominating sets (the isolated target vertex must be dominated), giving the original question even without twins.

## 5. Packing upper bound

Let A be any packing in G_t.

- The ground vertices of A are an independent set in the ground intersection graph, so there are at most q, by the S=empty chain partition.
- At most one vertex from each target pair can belong to A. The ground-neighbor sets F(p) of distinct chosen targets must be pairwise disjoint: otherwise a common ground vertex would be in both closed neighborhoods. Each has at least t members, all in F of size 2tq. Hence at most 2q targets belong to A.

Adding gives |A|<=3q. Since there are at most 4^d heavy centers, |V(G_t)| <= 2tq+2*4^d <= 3*4^d (t <= 2^d). Dividing proves the theorem, and since d=4t-3, the ratio is at least (d+7)/12 >= (log_2 |V(G_t)|-log_2 3)/24.

## 6. Connected graphs and higher dimensions

Isolation, domination and packing numbers are additive on disjoint unions. Therefore for each t some nonempty connected component has isolation/packing ratio at least (t+1)/3; its induced rectangle representation is unchanged. For any dimension k>=2, replace each representing rectangle R by R x [0,1]^(k-2), preserving intersections and obtaining positive-volume axis-parallel boxes. This resolves the separate 3D boundedness question as well. This does **not** address the maximum-degree-sensitive subcubic conjecture.

## Source and novelty scope

The geometric boundedness questions are explicitly open in Bonamy et al. (2025), Section 9, and still listed in the 2026 follow-up Gómez–Gutiérrez paper (see source record). The parity construction and transversal lower bound are old: Pach–Tardos SoCG 2011, Lemma 2.1, and the 2013 journal article's related c-ary construction. Our contribution is the graph construction, the simultaneous packing bound and the twin-pair isolation strengthening. Targeted searches on 2026-11-30 did not locate an earlier resolution of the two graph questions by this reduction. That is a scoped, provisional priority assessment, not an exhaustive novelty certification. Request two independent mathematical reviews before any count change. The proof is fully analytic; no enumerative inference or solver dependency.
