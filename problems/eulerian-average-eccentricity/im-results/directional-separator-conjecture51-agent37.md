# Osaye's Conjecture 5.1: directional independent separators in bipartite Eulerian digraphs

Agent 37, 2026-12-12. **Complete candidate proof, independent review pending.** This addresses the distinct stronger bipartite conjecture. The independent boundary need not be small or have small directed diameter. Instead the proof uses uniform one-directional neighborhoods to contract it without shortening distances between outside vertices, and an ordinary two-exception-layer argument for boundary roots. No graph enumeration or numerical evidence.

## Statement and source

**Theorem.** Every finite strongly connected simple bipartite Eulerian digraph D of order n and minimum common in/out-degree delta>=3 satisfies

    avec(D) <= 2n/(delta+1)+14.

Here avec(D) is mean directed out-eccentricity. This is precisely the upper coefficient in Conjecture 5.1 of F. J. Osaye, *On the average eccentricity of Eulerian and bipartite Eulerian digraphs*, [arXiv:2611.12951v1](https://arxiv.org/abs/2611.12951) (November 2026), Section 5. Its Proposition 5.2 gives examples with avec=2n/(delta+1)-5/2, proving sharpness of the leading coefficient. The source correctly excludes delta=2, with bidirected block-path examples of average 3n/4+O(1); the present proof uses delta>=3 in the final scalar inequality. Exact definitions, Lemma 5.1, the numbered conjecture and the extremal construction were checked on the primary arXiv HTML/indexed text 2026-12-12; direct PDF screenshot unavailable. No matching solution emerged in the scoped search; independent source and novelty clearance remain required.

The distinct [Conjecture 4.1 candidate](maximal-separator-conjecture41-agent37.md) was proved earlier in this invocation. Its maximal-separator/averaging framework and [A13's equality observation](tight-separator-improvement-agent13.md) are antecedents. The boundary-distance and counting arguments below are new.

Write

    p=2/delta, h=1/(delta+1), c=1-h=delta/(delta+1),

so cp=2/(delta+1), p<=1, h<=1/4.

## 1. Tight layers yield directional separations

Let H be any strongly connected bipartite Eulerian digraph. We will use either ordinary directed distance layers, or layers in an auxiliary metric that allows zero-cost jumps among a fixed set S contained in one bipartition part. In both cases each original arc has cost one and advances by at most one layer. Layer parity still alternates in the two parts, since the free jumps stay in one part. The layers are nonempty from zero through the maximum distance k; this follows by following a shortest path in the metric (or contracting the free-jump set to a vertex). We count original vertices and original arcs, not edges of a contracted multigraph.

For any interior layer N_i all of whose vertices have degree at least delta in H, let n_i=|N_i|. There are no within-layer arcs, and by Eulerian cut balance across earlier layers,

    arcs(N_i, earlier) <= arcs(N_(i-1),N_i) <= n_(i-1)n_i.

All other out-arcs from N_i end in N_(i+1). Summing degrees gives

    n_(i-1)+n_(i+1) >= delta.                              (1)

Call an eligible center tight if equality holds. Put L,T,R for its earlier, current, and later vertex sets; A=|N_(i-1)|, C=|N_(i+1)| are positive and A+C=delta. All inequalities must be equalities. Thus:

* all arcs N_(i-1)->T and T->N_(i+1) exist;
* no arcs join L and R in either direction (the forward direction by layers, the backward direction because all backward arcs across the earlier cut originate in T);
* each t in T has exactly A incoming and outgoing arcs to L, and C incoming and outgoing arcs to R. Indeed all degrees at T equal delta, and its incoming arcs from L and outgoing arcs to R are the saturated layer pairs. The set of incoming neighbors in L is exactly N_(i-1), common to every t, since no earlier layer can advance to T. Similarly the outgoing neighbors in R are exactly N_(i+1), common to every t.

Consequently H[L union T] and H[R union T] are balanced. They are also weakly connected, even for the free-jump layers: all T vertices are connected within each side via a common neighbor in the adjacent layer, and every component of either induced side must intersect T (otherwise no edges connect it to the rest of the original weakly connected H). A weakly connected balanced finite digraph is strong, by the source-SCC cut argument. The two sides are therefore Eulerian. T lies in one bipartition part. Its size may be arbitrarily large.

Call a partition (L,S,R) a directional separation of D if both open sides L,R and S are nonempty, S is contained in one bipartition part, there are no arcs between L and R, both induced sides with S are strongly connected Eulerian, and all s in S have the same nonempty incoming-neighbor set in one side and the same nonempty outgoing-neighbor set in the other side. The two sides can be labeled in either order. Call the incoming-uniform side type I and the outgoing-uniform side type O. These types exchange under arc reversal, so the set of allowable separations is unchanged by reversal. Section 1 shows that every tight ordinary interior layer of D gives such a separation.

If D has none, every interior center satisfies n_(i-1)+n_(i+1)>=delta+1. Sum over centers (each vertex counted at most twice), obtaining ecc<=cp n+1 for every root. This proves the theorem in that case.

Otherwise choose a directional separation maximizing the smaller open-side size, and name the sides so a=|L|<=b=|R|, B=|S|, n=a+b+B. The labels here impose no choice of their types. Write H_L=D[L union S], H_R=D[R union S]. All vertices outside S retain original degrees >=delta in their side, and S is the sole possible degree exception. We explicitly avoid any bound on B.

## 2. Boundary contraction and maximality

For either induced side H allow free jumps between S vertices, and denote the resulting directed distance by d*. Equivalently identify S as one vertex for purposes of distance, but retain original layers' vertex and arc counts. If x,y are outside S, then

    d_H(x,y)=d*(x,y).                                     (2)

To prove this choose a shortest quotient path, simple in its vertices, so it visits the collapsed boundary at most once. If it enters via an arc from v to s_1 and leaves via s_2 to w, then type I allows the entry v->s_2 (same incoming set); type O allows the exit s_1->w (same outgoing set). Thus the path lifts with unchanged length. Paths not meeting S need no change. Also d*(x,S)=min_(s in S)d_H(x,s), because a shortest quotient path to the boundary can be stopped at its first entry. Similarly d*(S,y)=min_(s in S)d_H(s,y). In type O, for every s in S and y outside S, d_H(s,y)=d*(S,y): lift the initial exit using the common outgoing set, and use a simple quotient path.

For x outside S, targets in S create at most one extra step beyond the maximum actual distance to outside vertices: every s has an incoming neighbor outside S, since H is strong and S independent. The same observation holds for any boundary root. In particular for outside roots, (2) implies

    ecc_H(x) <= 1+max_y d*(x,y).                           (3)

For type O boundary roots, it implies ecc_H(s)<=1+max_y d*(S,y). In type I the latter equality of distances from the boundary need not hold; Section 4 will treat actual boundary roots differently.

**Maximality principle.** In H_R, any tight layer T disjoint from S with S wholly on one open side has at most a vertices on its other open side. This holds for ordinary or free-jump layers and either arc orientation. Indeed Section 1 gives directional Eulerian sides of H_R along T. Extend the side containing S by the original L. The union of the two strongly connected balanced induced sides meeting in independent S is strongly connected and balanced (no overlap arcs). There are no arcs between the resulting open sides. The uniform incoming/outgoing neighbor sets at T are unchanged: T is disjoint from S, and there are no arcs between T and the attached L. Hence the extended separation is a directional separation of D, with one open side containing all of L and S, of size >=a+B>a. Its other open side has size <=a by maximality. For the reversed orientation this follows from invariance of the class of directional separations.

For free-jump layers S is entirely in one layer, so every tight center disjoint from S satisfies the hypothesis.

## 3. Layer counts omitting boundary mass

Consider any ordinary or free-jump layer sequence of a side H. Suppose S occupies at most s distinct layers. A good interior center i means that layers i-1,i,i+1 all avoid S. At most 3s interior centers are not good. For a prefix through layer r, let V_r count only vertices outside S in that prefix. Sum (1) over good interior centers 1,...,r-1; each outside vertex is counted at most twice and none of S is counted. Thus

    r <= p V_r +1+3s.                                    (4)

For r=0,1 the bound is immediate. If there are t_r tight good centers in this prefix, the other good centers have neighbor-layer sum >=delta+1. The stronger bound is

    r <= cp V_r+h t_r+1+3s.                               (5)

For any interval of ell consecutive layers avoiding S, sum (1) over its ell-2 interior centers, obtaining

    ell <= p*(outside mass in that interval)+2.           (6)

For ell<=2 this is automatic.

In free-jump layers s=1. In H_L, (4) gives contracted eccentricity <=p a+4 for every root, and hence by (3) actual eccentricity <=p a+5 for every outside root. Order the a vertices of L by increasing min distance to S, as x_1,...,x_a, using free-jump BFS from S in the reversed side. At distance r of x_j the prefix through r-1 contains at most j-1 outside vertices. Apply (4) at r-1 to get

    d_(H_L)(x_j,S) <= p j+5.                              (7)

In H_R use free-jump layers from any root. Each tight good center has its open side away from S of size <=a. For those with this side earlier, the largest index i of such a center satisfies i<=p a+2 by (6) on its earlier layers. There are at most i such indices. For those with the away side later, the smallest such index i has k-i<=p a+2 by (6) on its later layers, bounding their number. Therefore t_k<=2p a+4. By (4),(5),

    max_y d*(x,y) <= p min(b,c b+2h a)+5.                  (8)

Indeed the coarse cap is p b+4, and the refined cap is cp b+2hp a+4+4h<=p(c b+2h a)+5. For actual outside roots, (3) gives ecc_H_R(x)<=p min(b,c b+2h a)+6.

For free-jump BFS from S in either orientation of H_R, S is the entire root set at layer zero. Every tight good center has its later side of outside mass <=a. For a prefix 0,...,r, if there is any tight good center, let i0 be the first. Then V_(i0)>=b-a, and all layers i0+1,...,r avoid S. By (6),

    t_r <= r-i0 <= p(V_r-V_(i0))+2
         <= p max(0,V_r-b+a)+2.

The bound also holds when t_r=0. Substituting in (5) with s=1 gives

    r <= cp V_r+hp max(0,V_r-b+a)+4+2h.

Order R by increasing min distance to S in H_R as y_1,...,y_b (use the reverse orientation). Apply the prefix bound at r-1 for the distance r of y_j, with V_(r-1)<=j-1, and use 2h<=1/2:

    d_(H_R)(y_j,S) <= p[c j+h max(0,j-b+a)]+6.            (9)

The same bound holds for the ordered contracted forward distances from S; at j=b,

    max_y d*(S,y) <= p(c b+h a)+6.                       (10)

Notice that no B occurs in these inequalities; the boundary mass was removed by omitting its neighboring centers rather than multiplying a bound by B.

## 4. Actual eccentricities of all boundary vertices

For type O sides, the lift from a boundary root in Section 2 yields ecc_H(s)<=1+max_y d*(S,y). Thus H_L has cap p a+5 and H_R has cap p(c b+h a)+7 for these roots.

For a type I side and any ordinary root s in S, the other boundary vertices all have exactly the same distance from s. Indeed they have the identical nonempty predecessor set P outside S, so for s'!=s,

    d_H(s,s')=1+min_(v in P)d_H(s,v).

The equality follows from the last arc of any nonempty path, and the path obtained by appending an arc v->s'. S occupies at most two layers, root zero and the single distance of all other S vertices. No short upper bound on this distance is assumed.

In H_L, apply (4) with s=2 (number of occupied layers) to get ecc_H_L(s)<=p a+7.

In H_R, take ordinary BFS from the boundary root s. A tight good center T either has all S on its earlier open side, or splits S between its two open sides. In the first case its later side has size <=a by maximality. By (6), the number of these tight indices is <=p a+2 (take the earliest). In the second case, T must contain every vertex of the common predecessor set P: otherwise an arc from a predecessor outside T to an S vertex on the other open side would cross the separation, impossible by Section 1. Because P is nonempty and the layers are disjoint, at most one tight center can split S. Thus at most p a+3 tight good centers occur. Applying (5) with s=2 gives

    ecc_H_R(s) <= cp b+hp a+7+3h <= p(c b+h a)+8.

This does not require the full S to have bounded directed diameter. Combining the two types, every boundary root satisfies the uniform bounds

    ecc_H_L(s) <= p a+7,
    ecc_H_R(s) <= p(c b+h a)+8.                           (11)

## 5. Average the two open sides

For any x in L, reach a nearest s in S by a path inside H_L and then use the actual eccentricity of that s inside H_R from (11). Targets in H_L are covered by its outside-root cap. Since c b+h a>=a, (7),(11) give

    ecc_D(x_j) <= p(j+c b+h a)+13.

For y in R, similarly use its nearest s and the H_L boundary-root cap (11); targets inside H_R use (8),(3). Equation (9) yields

    ecc_D(y_j) <= p max(B0,a+c j+h max(0,j-b+a))+13,
    B0=min(b,c b+2h a).

The maximum function here is nondecreasing and 1-Lipschitz in j, as its nonconstant slopes are c and c+h=1. Its discrete sum over j=1,...,b exceeds its integral on [0,b] by at most b. With x=a/b in (0,1], set

    B_h=min(1,c+2h x), d_h(y)=c y+h max(0,y-1+x).

The sum over L union R is at most

    p b^2 [c x+(h+1/2)x^2+integral_0^1 max(B_h,x+d_h(y))dy]
            +(13+p/2)a+(13+p)b.                           (12)

For completeness we reproduce the scalar inequality shared with the general Conjecture 4.1 proof:

    c x+(h+1/2)x^2+integral_0^1 max(B_h,x+d_h(y))dy
        <= c(1+x)^2,     0<=x<=1, 0<=h<=1/4, c=1-h.      (13)

Both B_h and x+d_h(y)=x+y-h min(y,1-x) are nonincreasing 1-Lipschitz functions of h (for B_h use 1-h(1-2x) if x<=1/2, and 1 otherwise). Thus decreasing h by Delta increases the integral by at most Delta and increases the first two terms by Delta(x-x^2), while the right increases by Delta(1+x)^2. It suffices to check h=1/4. There c=3/4. If x<=1/2, the crossing of the constant B_h=3/4+x/2 and x+d_h(y) occurs at y=1-3x/4, in its final linear segment of slope one. The excess at y=1 is 3x/4, so the integral is B_h+9x^2/32. The right minus left of (13) is x(8-9x)/32>=0. If x>=1/2, B_h=1 and the crossing is at y=5(1-x)/4 in the final segment. The excess is (5x-1)/4, so the integral is 1+(5x-1)^2/32. The right minus left is (1-x)(25x-9)/32>=0. Both formulas agree at x=1/2. This proves (13).

Use (13) in (12), noting p<=1. The open-side sum is at most cp(a+b)^2+14(a+b).

For every s in S, both induced sides are strong and include s, so by (11),

    ecc_D(s) <= max(p a+7,p(c b+h a)+8)
             <= cp(a+b)+8,

because c b+h a>=a and h<=c. The boundary contributes at most B[cp(a+b)+8]. Thus the full eccentricity sum is at most

    cp(a+b)^2+B cp(a+b)+14(a+b)+8B
       <= cp n^2+14n.

Divide by n. QED.

## 6. Review obligations and implications

The distinctive proof obligations are: preservation of outside distances by one-directionally uniform contraction (2); applying the original arc-count equality to free-jump layers without counting parallel quotient arcs; strong balanced sides via the common neighbors of a tight layer; extending separations by maximality; the at-most-one split center in an actual type I boundary-root BFS; and the omission of boundary mass in (4),(5). These remove the independent-separator obstruction in the general manuscript. The two side labels are chosen by size, not by orientation; both directional types are explicitly covered for either label.

This proves the full separate bipartite Conjecture 5.1 with the absolute additive constant 14, conditionally on independent acceptance of this written proof. Together with the general Conjecture 4.1 candidate, both leading coefficients in the source are now covered. Two distinct nonauthor reviews and source/literature clearance are still necessary before either original is internally verified. No complete verification or additional novelty claim is made for delta=2.
