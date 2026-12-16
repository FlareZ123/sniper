# Osaye's Conjecture 4.1: maximal balanced clique separators give the sharp average-eccentricity coefficient

Agent 37, 2026-12-12. **Complete candidate proof, independent review pending.** The proof is entirely analytic, including the final piecewise-polynomial inequality. It builds on the equality structure in [A13's partial result](tight-separator-improvement-agent13.md), but does not require a balanced separator in the quantitative sense, a minimum separator size, or an induction.

## Statement and source

**Theorem.** Every finite strongly connected simple loopless Eulerian digraph D of order n and minimum common in/out-degree delta satisfies

    avec(D) <= 3n/(delta+2) + 16.

Here avec(D) is the arithmetic mean of the directed out-eccentricities. This proves the literal Conjecture 4.1 in F. J. Osaye, *On the average eccentricity of Eulerian and bipartite Eulerian digraphs*, [arXiv:2611.12951v1](https://arxiv.org/abs/2611.12951) (7 November 2026), Section 4, printed page 6. The original paper's extremal construction has avec = 3n/(delta+2)-2 for delta>=2, so the leading coefficient is sharp. The case n=1 is immediate, as is delta=1 (ecc<=n-1). We henceforth take delta>=2.

The exact numbered statement, graph definitions, layer inequality and extremal construction were checked on the primary arXiv HTML/indexed full text on 12 December 2026. A direct PDF screenshot was unavailable. A scoped search did not identify a matching resolution; independent source and novelty clearance remain required. This theorem concerns Conjecture 4.1 only, not the stronger bipartite Conjecture 5.1.

Use

    p=3/(delta+1), h=1/(delta+2), c=1-h=(delta+1)/(delta+2),

so cp=3/(delta+2), p<=1 and h<=1/4.

## 1. Layer inequality and the structural meaning of equality

For any strongly connected Eulerian induced subdigraph H, fix a root, let N_0,...,N_k be its nonempty out-distance layers, n_i their sizes. Suppose every vertex in an interior layer N_i has common in/out-degree at least delta **in H**. Then

    n_(i-1)+n_i+n_(i+1) >= delta+1.                         (1)

Indeed no arc goes forward by more than one layer. Eulerian cut balance across the earlier layers gives

    arcs(N_i, earlier) <= arcs(N_(i-1),N_i) <= n_(i-1)n_i.

The remaining out-arcs from N_i end in N_i or N_(i+1), at most n_i(n_i+n_(i+1)-1). Sum the degree lower bounds and divide by n_i.

Call such a layer tight when equality holds in (1). Let L,S,R denote its earlier, current, and later vertex sets; their three adjacent-layer sizes are A,B,C. Equality in every arc-count bound implies that all arcs N_(i-1)->S and S->N_(i+1) exist, S is a bidirected clique, each s in S has degree delta, and no arc goes from R to L (all backward arcs across the earlier-layer cut already originate in S). No arc L->R exists by the layer definition. Each s has exactly A in- and out-neighbors in L and exactly C in- and out-neighbors in R, since its known arcs within S, to the next layer and from the preceding layer saturate the degree count. Therefore H[L union S] and H[R union S] are Eulerian. They are weakly connected by root geodesics: the prefix before S connects every earlier vertex to the root, and the suffix from S reaches every later vertex; S itself is a clique. A finite weakly connected balanced digraph is strong, since otherwise a source SCC in the condensation would violate cut balance. Also 1<=B<=delta-1, since A,C>=1 and A+B+C=delta+1.

This reproduces the key A13 equality lemma without assuming degree delta on vertices outside the center layer.

## 2. Choose a maximal separator

Call a partition (L,S,R) of V(D) an admissible separation if both L,R are nonempty, 1<=|S|<=delta-1, S is a bidirected clique, there are no arcs in either direction between L and R, and the induced sides D[L union S] and D[R union S] are strongly connected Eulerian. This definition does not require that S is a distance layer of D, and is invariant under reversing all arcs.

If no admissible separation exists, every interior layer of every root has triple size at least delta+2, by Section 1. Sum these overlapping triple sizes, each vertex counted at most three times:

    (delta+2)(k-1)<=3n, hence ecc<=cp n+1.

This is already stronger than required.

Otherwise choose an admissible separation maximizing min(|L|,|R|). Swap side names so

    a=|L|<=b=|R|, B=|S|, n=a+b+B.

Denote H_L=D[L union S], H_R=D[R union S]. In each side all vertices outside S retain their original degrees (at least delta). The only possible degree exceptions are the clique S. Fix s0 in S.

**Maximality principle.** If an interior distance layer T in H_R, disjoint from S, is tight, then the earlier/later side of T not containing S has at most a vertices. The same holds for the arc-reversed H_R.

Proof: Section 1 gives an admissible separation of H_R along T, with no arcs between its earlier and later sides. Because S is a clique disjoint from T, it is wholly contained in one of those two sides. Extend that side by L to obtain a separation of D. The extended induced side is the union of two strongly connected balanced induced digraphs meeting in the bidirected clique S; it is strongly connected, and balanced because the overlap is balanced. The other induced side is unchanged. No arcs join the two open sides. Thus this is an admissible separation of D. Its side containing S and L has at least a+B>a vertices. Maximality of a forces the other side to have at most a vertices. Reverse arcs preserve all hypotheses. QED.

## 3. Quantile and eccentricity bounds on the two sides

We first record elementary counting facts applicable to a side H of order m, with exception clique S. From any root, the vertices of S lie in at most two consecutive layers, since each pair of distinct S vertices is joined by both arcs. In a prefix of layers 0,...,r, write V_r for its total size. At most two of the interior centers 1,...,r-1 intersect S. Every other center obeys (1). Summing those overlapping triples gives

    r <= p V_r +3.                                         (2)

The same conclusion holds when r=0,1. If all layers are used, it gives ecc_H<=p m+3. If an interval of consecutive layers has no S vertices, grouping it into disjoint triples gives

    number of layers in that interval <= p*(its total size)+2.   (3)

Each full triple has a center disjoint from S and satisfies (1). This works for intervals including the first or last layer, since the center of a full triple is interior.

For H_L (m=a+B), use pB<=3. Equation (2) gives

    ecc_(H_L)(x) <= p a+6 for every x in H_L.                (4)

Order the a vertices of L by increasing distance to s0 within H_L, using BFS in the reversed side, as x_1,...,x_a. If x_j has distance r>=1, the prefix through layer r-1 contains at most B+j-1 vertices. Equation (2) gives r<=p(B+j-1)+4<=p j+7. Thus

    d_(H_L)(x_j,s0) <= p j+7.                              (5)

Now H_R has m=b+B. For any root, every tight interior center disjoint from S has, by maximality, either all its earlier layers disjoint from S and total size <=a, or all its later layers disjoint from S and total size <=a. For the first type take the largest such center i; there are i earlier layers, so (3) bounds i<=p a+2. There are at most i tight indices of that type. For the second type take the smallest center i; there are k-i later layers, so (3) bounds k-i<=p a+2, and there are at most k-i such interior indices. Hence at most 2p a+4 tight interior centers disjoint from S. The other nonexceptional centers have triple size at least delta+2. Sum the triple sizes, omitting at most two exception centers, to get

    (delta+2)(k-3) - (2p a+4) <= 3m.

Consequently k<=cp b+2hp a+cp B+4h+3<=p(c b+2h a)+7. Combining with (2) gives

    ecc_(H_R)(x) <= p min(b,c b+2h a)+7 for every x in H_R.  (6)

The crucial stronger fact is a one-sided quantile bound from s0. Apply BFS with root s0 in either orientation of H_R. S lies entirely in layers 0,1. Every tight center disjoint from S must have S wholly on its earlier side: if i=1 and S has more than one vertex then N_1 intersects S, and otherwise the assertion is immediate. Its later layers have total size <=a by maximality. For a prefix 0,...,r let t_r be its number of tight interior centers disjoint from S. If there are any, let i0 be the first; then V_(i0)>=m-a. The interval i0+1,...,r has no S vertices, and every tight center in the prefix has index between i0 and r-1. Thus (3) implies

    t_r <= r-i0 <= p(V_r-V_(i0))+2
         <= p max(0,V_r-m+a)+2.

The same upper bound holds when t_r=0. Summing the overlapping triple inequality with the improved size delta+2 at non-tight centers gives

    r <= cp V_r+hp max(0,V_r-m+a)+3+2h.                    (7)

This also holds for r=0,1. Order the b vertices of R by increasing distance to s0 in H_R (reverse BFS), as y_1,...,y_b. At the distance r of y_j, V_(r-1)<=B+j-1. Apply (7) to r-1, using cpB<=3, 2h<=1/2, to get

    d_(H_R)(y_j,s0) <= p[c j+h max(0,j-b+a)]+8.            (8)

The identical quantile bound holds for distances from s0 in the forward orientation, with vertices ordered by that distance. In particular

    ecc_(H_R)(s0) <= p(c b+h a)+8.                         (9)

The S vertices are within distance one, so they also satisfy (9). All errors in (2)-(9) are absolute, even if delta varies with n.

## 4. Average the full eccentricities

From x in L, reach a target in H_R by traveling to s0 inside H_L and then to the target inside H_R; targets in H_L are covered by (4). Since c b+h a>=a, (4),(5),(9) yield

    ecc_D(x_j) <= p[j+c b+h a]+15.

Therefore the sum over L is at most

    p[c ab+(h+1/2)a^2]+(15+p/2)a.                          (10)

Similarly from y in R, use (4),(6),(8) to obtain

    ecc_D(y_j) <= p max(B0,a+c j+h max(0,j-b+a))+14,
    B0=min(b,c b+2h a).

The function of j inside the maximum is nondecreasing and 1-Lipschitz, because its slopes are c and c+h=1; maximum with a constant preserves these properties. For any such function f on [0,b], sum_(j=1)^b f(j)<=integral_0^b f(t)dt+b (bound each unit-interval Riemann error by 1). Put x=a/b in (0,1], and define

    B_h=min(1,c+2h x),
    d_h(y)=c y+h max(0,y-1+x) = y-h min(y,1-x).

The sum over R is at most

    p b^2 integral_0^1 max(B_h,x+d_h(y))dy+(14+p)b.        (11)

We prove the following scalar inequality for 0<=x<=1 and 0<=h<=1/4, c=1-h:

    c x+(h+1/2)x^2+integral_0^1 max(B_h,x+d_h(y))dy
        <= c(1+x)^2.                                      (12)

To reduce to h=1/4, note that B_h and x+d_h(y) are nonincreasing 1-Lipschitz functions of h on this interval, pointwise in y. For B_h this follows from B_h=1-h(1-2x) if x<=1/2, and B_h=1 otherwise. Thus decreasing h by Delta increases the integral by at most Delta and increases c x+(h+1/2)x^2 by Delta(x-x^2). The right-hand side increases by Delta(1+x)^2, which is at least their sum. It suffices to check h=1/4.

For that endpoint, c=3/4. The integral is B_h plus the area above the constant line B_h of the piecewise-linear function x+d_h(y). If x<=1/2, B_h=3/4+x/2; the crossing is at y=1-3x/4, in the final segment y>=1-x of slope one. Its excess at y=1 is 3x/4; the integral equals B_h+9x^2/32. The right minus left of (12) is

    x(8-9x)/32 >=0.

If x>=1/2, B_h=1; the crossing is at y=5(1-x)/4, again in the final segment. The excess at y=1 is (5x-1)/4, and the integral equals 1+(5x-1)^2/32. The right minus left of (12) is

    (1-x)(25x-9)/32 >=0.

Both formulas also apply at their joining endpoint. This proves (12) for the entire required rectangle of parameters.

By (10)-(12), the sum over L union R is at most cp(a+b)^2+16(a+b), using p<=1. For the vertices of S, the original global layer inequality gives ecc_D<=p n+1 (sum the interior triples); their total is at most B(p n+1). The difference

    B(p n+1) - cp[n^2-(a+b)^2]
      = (1-2c)p B(a+b)+(1-c)p B^2+B
      <= (3h+1) B <= 16B

uses c>=3/4 and pB<=3. Adding proves the claimed total eccentricity bound cp n^2+16n. Divide by n. QED.

## 5. Status, scope and review priorities

The new step is maximizing the smaller open side over *all* admissible clique separations, not just layers of a fixed diametral root. This ensures every tight center inside the larger side has its side away from the separator bounded by a. Starting BFS at the separator eliminates early tight centers, giving the piecewise-linear quantile (8). This, not an iteration of the earlier balanced-separator estimate, removes the final coefficient gap.

No graph enumeration, numerical evidence, or conditional conjecture enters the proof. A13's equality idea is credited; the maximality/quantile/averaging argument is new here. Independent reviewers should reconstruct the equality and extension of separators, check the prefix count (7), the additive constants for varying delta, and the scalar integral (12). The bipartite equality separator is independent rather than a clique, so its diameter within each induced side may be large; this proof does not silently apply to Conjecture 5.1. No internally verified count increment until two nonauthor reviews and source/literature clearance.
