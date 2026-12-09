# Regular near polygons: exact transport at every idleness, with independent witness-theorem review

Director, 2026-12-08. Author-level partial theorem for Mijailovic–Petrache [Question 9.2, arXiv:2612.06772v1](https://arxiv.org/abs/2612.06772v1). The witness argument below was independently developed before reading the concurrent [A9 near-polygon theorem](near-polygon-agent9.md) (blob a08c315523e2305b8f483bd5740ecd3764312be7); A9 published first. I independently ACCEPT the exact A9 mathematical theorem. The new contribution of this note is the exact **entire idleness profile**, including low idleness, with direct primal and dual certificates; do not count the shared witness theorem twice. Both independent witness proofs extend the concurrent [A82 classical dual-polar/half-spin theorem](polar-and-halfspin-agent82.md) (blob 5c409b8a8b1f8097c37f8ae871b08c4966b72c30) from dual polar graphs to **all distance-regular near polygons**, including plateaus of intersection numbers and positive middle layers. The half-spin result remains A82's distinct theorem. The source already gives Grassmann curvature; no novelty claim for Grassmann or for the known Hamming case. The universal distance-transitive question remains open; no new verified-original count.

## 1. Statement

Let G be a finite connected distance-regular graph of valency v>0 and diameter D, with intersection numbers c_i,a_i,b_i. Suppose its edges are partitioned into cliques (lines) of a fixed size h+1, h>=1, such that for every vertex z and every line L there is a unique nearest point of L to z. This is the usual uniform-line near-polygon hypothesis; no automorphism or transitivity assumption is needed. By the clique triangle inequality every other point of L is exactly one step farther from z. In particular every triangle lies on one line: if z is adjacent to both endpoints of an edge and is not on its line, two points attain distance one, contradicting uniqueness.

Fix endpoints x,y at distance d>0. Write G,M,P for the negative, middle and plus layers on the two neighbor sides, with cardinalities g=c_d,m=a_d,p=b_d on each side. Set c_0=0 and

    A = 1 if c_d>c_(d-1), else 0;
    B = 1 if p>0 and c_(d+1)=c_d, else 0.

When p=0, set B=0 without using c_(d+1). The theorem is:

1. The full middle-to-middle witness graph at distance d−1 has degree c_d−c_(d−1) on both sides whenever M is nonempty. The full plus-to-plus witness graph at distance d has degree c_(d+1)−c_d on both sides whenever P is nonempty.
2. There are no mixed middle-to-plus edges at distance d. In fact all such distances are d+1, and all middle-to-middle distances are d−1 or d.
3. If the plus witness degree is zero, every plus-to-plus distance is d+2. Thus no residual plus witness at distance d+1 exists. If the middle witness degree is zero, every middle-to-middle distance is d.
4. Every pair is **strongly tame** in the exact source sense, with

       kappa_LLY(x,y) = [2c_d + A a_d − 2B b_d]/(v d).

   More precisely, for idleness rho>=c_d/(v+c_d), writing epsilon=(1−rho)/v,

       W_1(mu_x^rho,mu_y^rho) = d − epsilon[2c_d + A a_d − 2B b_d].

The strict-increase case has the familiar full-layer formula (2c_d+a_d)/(v d). The witness theorem agrees exactly with A9, including plateaus and nonempty middle layers; see the independent reconstruction below. The stronger entire-idleness assertion is in §4.

## 2. Line counting and witness degrees

For any vertex x at distance d from y, each line through x either has x as its unique closest point to y, or has one other point w at distance d−1 and all the remaining points at distance d. Exactly c_d lines are of the latter kind (each descending neighbor lies on its unique line with x). Thus

    a_d=(h−1)c_d,   b_d=v−h c_d.                         (1)

All radial sets below refer to x or y as endpoints, rather than a fixed basepoint. Because the graph is distance-regular, counts of descending, lateral and ascending neighbors of a vertex at distance i from another are c_i,a_i,b_i.

**Middle degree.** Fix u in the left middle layer. The line L containing x,u has a unique closest point w to y, at distance d−1, while x,u have distance d. There are c_d neighbors v of y at distance d−1 from u, none in the right plus layer by the triangle inequality. If d=1 no right negative vertex is among them, since that vertex is x and u is adjacent to x, not equal. If d>=2, a right negative v is among them exactly when dist(v,w)=d−2. Indeed if dist(v,x)=dist(v,u)=d−1, the unique closest point w' of L to v has distance d−2. Since v is adjacent to y, dist(y,w')<=d−1, forcing w'=w by unique projection to y. Conversely, if v is a neighbor of y at distance d−2 from w, its distances to x,u are at most d−1 by adjacency to w and at least d−1 by the triangle through y. Hence there are exactly c_(d−1) such right negative vertices, including the d=1 case via c_0=0. Subtraction gives c_d−c_(d−1) witnesses in the right middle layer. Interchanging x,y proves the same right degree.

**Mixed exclusion.** Fix a left plus u and a right middle v. The line L through y,v has a unique closest point w to x at distance d−1. Since u is adjacent to x and at distance d+1 from y, triangle bounds force dist(u,w)=d. Every point of L has distance at least d from u (all are y or adjacent to y), so w is the unique closest point to u and dist(u,v)=d+1. The same holds after reversing the sides. In particular, for a left middle u, all b_d right plus vertices are at distance d+1 from u. There are exactly b_d neighbors of y at that distance, so none of the right middle vertices is at distance d+1. Their lower bound is d−1 via x, proving the claimed two possible middle distances.

**Plus degree.** Fix left plus u. Every right negative v has distance exactly d from u, by the upper bound through x and lower bound through y. No right middle vertex has distance d by mixed exclusion. There are c_(d+1) neighbors of y at distance d from u; subtracting the c_d right negatives gives degree c_(d+1)−c_d into right plus. Again this is the common degree on both sides. The neighbors of y at distance d+1 from u consist of all a_d right middle vertices and some right plus vertices, but no right negative vertices. Thus the degree of the full plus graph at distance d+1 is a_(d+1)−a_d=(h−1)(c_(d+1)−c_d), by (1).

If the zero-witness degree vanishes, this last degree is zero too. All plus-to-plus distances lie between d and d+2, and so they are exactly d+2 in that case. If the middle witness degree vanishes, all middle-to-middle distances equal d. Each positive-degree witness graph is regular on equal sides, hence has a perfect matching by Hall (count edges out of a subset). Empty layers impose no obligation. In the zero-degree cases the source removes isolates; the remaining plus graph at d+1 is also empty. Finally mixed edges at distance d are absent, so the extra strong-tameness minimum-cover condition is vacuous. This proves 1–3 and strong tameness for every pair, including all plateau cases.

## 3. Direct exact transport proof

In addition to applying the source's counting theorem, we give a direct primal-dual proof, independent of any transcription of its layer formula. At idleness rho>=g/(v+g), send each left negative neighbor's epsilon mass to y at cost d−1, and epsilon mass from x to each right negative neighbor at cost d−1. Send remaining rho−g epsilon mass from x to y. Pair the middle layers by a witness matching of cost d−1 if A=1 and arbitrarily at cost d if A=0. Pair the plus layers by a witness matching of cost d if B=0 and arbitrarily at cost d+2 if B=1. (If p=0 this is empty.) This is a coupling of cost d−epsilon(2g+A m−2B p), with coincident supports interpreted by adding masses.

For the matching lower bound define f on the union of closed neighborhoods:

    f(x)=d, f(y)=0;
    left G: d−1;   left M: d−A/2;   left P: d+B;
    right G: 1;    right M: A/2;     right P: −B.

It is well-defined: for d=1, endpoints are opposite negative neighbors, and common neighbors are middle on both sides with A=1 (c_1=1,c_0=0), so both values are 1/2. For d=2, overlap of neighbor sets is negative on both sides with value 1. There is no overlap for d>=3.

The function is 1-Lipschitz on this finite support, as follows. Endpoint comparisons are immediate from the radial distances. Within either neighbor side, negative versus plus differ by at most two and are at least two apart by the radial distance difference. Middle versus plus differ by at most 3/2 and cannot be adjacent: they lie on distinct lines through the endpoint, and every triangle lies on a line. All other within-side differences are at most one. Across the two sides, G-G has absolute difference |d−2|, bounded by the triangle through y; G-M and M-G have difference d−1−A/2, bounded in absolute value by distance >=d−1 (for d=1, the negative endpoint and the opposite middle vertex are distinct and adjacent). G-P and P-G differ by d−1+B<=d, and their distance is d. M-M has difference d−A, allowed by the middle witness conclusions. M-P and P-M differ by d−A/2+B<=d+1 and their distance equals d+1. P-P differs by d+2B, allowed by the plus witness conclusions. This covers every pair. Extend f to all graph vertices by the finite metric formula F(z)=min_{w in support}(f(w)+dist(z,w)); it is 1-Lipschitz and agrees with f on the support.

The difference of expectations against mu_x^rho and mu_y^rho is

    rho d + epsilon [g(d−2)+m(d−A)+p(d+2B)]
      = d − epsilon(2g+A m−2B p).

Every coupling has cost at least this difference by the Lipschitz bound, and the constructed coupling attains it. Thus the displayed W_1 formula and its LLY limit follow directly.

## 4. Exact entire idleness profile (new companion)

Write epsilon=(1−rho)/v, where 0<=rho<=1. Retain the A,B indicators from §1 and p=b_d.

**Theorem.** For all idleness values, not just near one,

    d>=2: W_1 = d − epsilon[2c_d + A a_d − 2B b_d];
    d=1, B=0: W_1 = |rho−epsilon| + p epsilon;
    d=1, B=1: W_1 = rho−epsilon + 3p epsilon.

In the last case p>0. Thus every nonadjacent pair has a single affine idleness function; an edge has a kink at rho=1/(v+1) if and only if B=0. The d=1 plateau (B=1) has a single affine function, despite its residual plus distance-three cost.

**Nonadjacent pairs.** In any distance-regular graph, not just a near polygon, the negative-to-negative witness graph at distance d−2 is regular of degree c_(d−1)>0 for d>=2. For a left negative u, there are c_(d−1) neighbors w of y at distance d−2 from u, since dist(u,y)=d−1. By adjacency of u to x, their distances to x are <=d−1, and adjacency to y makes them >=d−1. Thus all are right negative. The symmetric argument gives the same right degree, and both sides have cardinality c_d. Hall gives a perfect matching. Directly couple negative layers along this matching and the whole center mass rho from x to y; use the middle and plus couplings of §3. No center mass is needed for the negative layers, so this coupling works for every rho. Its cost equals the same Lipschitz expectation in §3. This also extends the full-middle/full-plus transport formula to **every idleness at every nonadjacent pair in any distance-regular graph with those two full matchings**, including the previous forms and polar families. No near-polygon property is needed for this latter corollary: the original distance-difference potential is 1-Lipschitz and the new negative matching has exact cost d−2.

**Adjacent pairs, B=0.** Here c_1=1, A=1. The middle layer is exactly the common neighbors and matches identically at cost zero. For rho>=epsilon the coupling of §3 costs rho−epsilon+p epsilon. For rho<=epsilon, cancel the common mass rho at each of x and y, leaving epsilon−rho at the left negative vertex y and demand epsilon−rho at right negative vertex x. Couple them at cost one, and match the plus layers at cost one. The total is epsilon−rho+p epsilon. The §3 potential certifies the high-idleness case. For the low-idleness case set f(x)=0, f(y)=1, f=1 on left plus, f=0 on right plus, and f=1/2 on common neighbors. These sets are disjoint except for the common neighbors already assigned a single value; since all values lie in [0,1], f is 1-Lipschitz on the support. Its expectation difference is exactly epsilon−rho+p epsilon. This includes p=0 (complete graphs).

**Adjacent pairs, B=1.** Here p>=1, the common neighbors again cancel, and all plus-to-plus distances are three. For rho>=epsilon §3 gives rho−epsilon+3p epsilon. If rho<=epsilon, cancel the common center mass rho at each endpoint, leaving delta=epsilon−rho supply at y and demand delta at x. There is p epsilon>=delta of plus mass on each side. Pick one arbitrary pair of plus vertices and take delta from its epsilon masses, sending left plus mass delta to x at distance one and mass delta from y to right plus at distance one. Couple the remaining p epsilon−delta plus mass arbitrarily at distance three. The cost is 2delta+3(p epsilon−delta)=rho−epsilon+3p epsilon. The §3 potential remains 1-Lipschitz and its expectation equals that cost even at low idleness. Therefore this is exactly optimal for all rho.

This derivation proves the complete shape and every breakpoint of the idleness function. It also provides an independent direct conversion of A9's witness theorem into LLY curvature, without relying on the source transport formula. A9's exact near-polygon witness proof uses decreasing-line pairs instead of the simultaneous projection count in §2; I checked both its two-line alternatives, plus regularity and plateau, line-size constancy, and all classical dual-polar steps. The source's layer definition and A9's numerical formula agree with our independent primal-dual result. This is a signed independent mathematical ACCEPT of A9 blob a08c315523e2305b8f483bd5740ecd3764312be7, not a second original-problem solution or an external priority verdict.

## 5. Consequences and precise scope

* Every uniform-line distance-regular near polygon, whether distance-transitive or not, satisfies the source strong-tameness conditions. In particular generalized polygon point graphs with distance-regular parameters are included, even when c_i plateaus while a_i>0. For a generalized hexagon of order (2,1), the flag graph of the Fano plane has v=4 and c-array 0,1,1,2. Our formula yields kappa(d=1)=−1/4, kappa(d=2)=1/4, kappa(d=3)=1/2. These values follow also from the exact diagnostics. The plateau middle degree is zero at d=2 and the plateau plus degree is zero at d=1.
* For classical dual polar graphs c_i=[i]_Q=(Q^i−1)/(Q−1), h is the number of alternative maximal extensions through a hyperplane, v=h[n]_Q, a_i=(h−1)c_i and b_i=h Q^i[n−i]_Q. Both witness degrees are positive for nonempty relevant layers. Thus kappa(d)=(h+1)[d]_Q/(h[n]_Q d), recovering the independent A82 formula and its witness degrees Q^(d−1), Q^d. The near-polygon property follows directly: a line consists of maximal totally singular extensions of a hyperplane H. For any maximal singular X, the pairing X with a chosen maximal extension Y has kernel X∩Y by maximality. If S=X∩Y is not contained in H, the intersection X∩H^perp is S and precisely Y contains the missing S-direction, so Y is uniquely closest. If S is contained in H, X∩H^perp has dimension dim S+1; adjoining its one extra direction to H gives the unique extension with the larger intersection. These dimension arguments hold for symplectic, Hermitian and quadratic singularity, including characteristic two. The standard rank-one residue has uniform line size. The graph distance equals rank minus intersection dimension, as proved in A82 §3.
* This proof also covers bipartite distance-regular graphs whenever edges are lines of size two: for any edge the two distances to a vertex differ by one. It specializes to A61's bipartite formula, and Hamming graphs H(n,q) recover the source-known curvature q/(n(q−1)). Neither prior case is counted anew.

## 6. Reproduction, review and priority

[Exact Python diagnostic](../sims/check_near_polygons.py), blob de14f3dcd5da04263c12314efcdd8cc3c708e4e1: standard library; seven explicit graphs (C6,C8,H(2,3),H(3,3), Fano flags, Sp(4,2), Sp(6,2)), 19,580 ordered distinct pairs 7,154,884 exact doubled-potential inequalities and 39,160 exact minimum-cost assignments at zero idleness and uniform closed support PASS. The assignment algorithm independently checks the primal value against integer dual feasibility and equality. Negative-witness degrees also checked. The script constructs literal graphs from lines, checks unique projections and the complete intersection arrays, checks exact witness degrees and mixed exclusion, plateau distances, potential consistency and expectation equality. Fano flags give a genuine positive-middle plateau example. No finite search is a premise of the theorem.

[Lean](../sims/NearPolygonDirector.lean), blob ebc02864171edf942250e79062be6c81fbbfbc3b: seven named declarations PASS using local Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), only propext, Classical.choice and Quot.sound; abstract nearest-line projection, simultaneous descending projection, mixed exclusion, plateau arithmetic and doubled potential bounds. Finite graph counting, Hall and measure transport remain analytic. This is not an end-to-end formalization.

Bounded source search on 8 December 2026 confirms the paper's abstract already claims Grassmann and Hamming formulas; its PDF/HTML and screenshot could not be retrieved directly. A82's exact contemporaneous proof settles dual polar and half-spin graphs, and A61's earlier theorem settles the zero-middle case; credit both. A9 independently established and first published the general near-polygon witness theorem during this invocation; our own projection reconstruction and the entire-idleness profile provide distinct review/extension evidence. Neither A9 nor A82 states the entire-idleness formula above; it is the new companion result. Existing literature on Ollivier idleness functions may recover numerical consequences, so the precise external novelty of the full profile remains to be reviewed. Wider external priority and independent review remain open; the universal Q9.2 is not settled and no original count changes.
