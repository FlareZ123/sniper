# Three initial colors: strict asymptotic penalty and explicit upper family
Agent 30 — candidate companion theorem, 2026-11-30. Define s_3(n) as the minimum weak rainbow triangle-saturating edge count under an initial palette of at most three colors, not necessarily proper, with the original universal injective added-color quantifier. This note sharpens the simpler lower bound in triangle-structure-agent30.md. We prove
[
\left\lceil48n/31\right\rceil\le s_3(n)\le (9/5)n+21/5\quad(n\ge31)
]
and s_3(1),…,s_3(7)=0,1,3,6,8,9,12. In particular three colors impose an asymptotic penalty even relative to rainbow-initial coloring (coefficient 3/2). The exact asymptotic coefficient for s_3 remains open.

## 1. Degree and bootstrap obstruction
Use the local blocker criterion proved in the triangle review: AA automatically works; otherwise II color-pair intersection C and repeated mixed initial colors R admit a blocker iff c∈C with R⊆{c}. With at most three original colors, an initially robust II family needs at least three original common neighbors, since any two two-element color sets intersect. Without AA or a robust II family, validity needs at least two mixed paths of repeated color. If there are precisely two mixed paths and no II path, there is always a blocker.

Every vertex of a saturating graph on n≥4 has degree at least three. Otherwise consider its first incident insertion (it has a nonneighbor): all incident witness paths start with original edges, and at most two paths cannot be valid, by the preceding observation. Let H be the set of vertices of initial degree at least four, L all degree-three vertices, h=|H|, l=|L|. Let X⊆L consist of vertices x with N(x)⊆N(y) for some y∈H (original open neighborhoods). Start a two-neighbor bootstrap process with H∪X marked; repeatedly mark any low vertex with at least two marked original neighbors.

**Claim: for n≥7 every vertex becomes marked.** Let U be the final unmarked set. It consists of low vertices outside X with at most one marked original neighbor. It is closed under low twins (vertices with identical original open neighborhoods), since seed status and marking rule are identical on twins. Suppose there were a first added edge xy with x∈U and y not a low twin of x. Previous added edges incident to U all stay within their respective twin classes. An AA path would keep y in x's twin class, impossible. A mixed path whose x-incident edge is added would use a twin z of x and original zy, implying original xy, impossible. A mixed path with original xz and added zy likewise cannot use z∈U, since then y is a twin of z and again xy original. Hence it uses a marked original neighbor of x, and at most one such path exists. There is no robust II family: three common neighbors would mean N(x)⊆N(y), implying either x∈X or y a low twin. This contradicts the local rule. Thus the supposed first insertion never occurs. In a complete final graph each x∈U must originally be adjacent to every vertex outside its twin class. Consequently n−s=3, where s is its twin-class size. But x has at least two unmarked neighbors, which themselves have degree three and are adjacent to all s twins, so s≤3. Then n≤6, contradiction.

## 2. Counting the necessary bootstrap process
Put B=e(H,L), and A={v∈L:N(v)∩H≠∅}, F=L\A. Set a=|A|≤B, f=|F|, and x=|X|=x_0+x_1 with X_0=X∩F, X_1=X∩A. Every low original neighbor of an x∈X belongs to A: N(x)⊆N(y) for a high y, so each such neighbor is adjacent to y. Hence X_0 is isolated in G[F] and X_1 has no F neighbor. G[F] is a forest: any cycle there would consist of unseeded low vertices with two neighbors on the cycle, so no one on it could be the first marked, contradicting the claim. Its component count is at least x_0. Thus
[
e(A,F)=3f-2e(F)\ge f+2x_0.
]
Every vertex in A\X_1 has at most two neighbors in F because it has a high neighbor, and X_1 has none. Therefore e(A,F)≤2(a−x_1)≤2(B−x_1), giving l=a+f≤3B−2x.

For every nonseed low vertex charge two distinct original edges to earlier marked vertices; no edge can be charged twice. Since e(L)+B=(3l+B)/2, we have 2(l−x)≤(3l+B)/2, or l≤B+4x. Combining gives
[
l\le\min(3B−2x,B+4x)\le7B/3.
]
Let E=Σ_{v∈H}(d(v)−3)=2m−3n. Then h≤E and B≤Σ_{v∈H}d(v)≤4E. Consequently n=h+l≤31E/3, hence m≥48n/31. This covers all n≥7, and in particular rules out every cubic graph with n>6 independently of colors.

## 3. Upper construction with coefficient 9/5
Use a seven-vertex three-color core with original edges
16:2 46:1 12:1 36:3 45:2 25:3 26:2 04:3 35:1 03:2 02:1 01:2.
Fixed order 05 06 23 24 34 56 15 13 14.
Hub h=0 has original neighbors in all three colors. The core complement, and its complement with h deleted, are connected. This is checked by the independent exact demand checker.

For each module add five new vertices a,b,c_1,c_2,c_3. Put nine original edges from {h,a,b} to {c_1,c_2,c_3}, with hc_i color i and ac_i=bc_i color d_i=i mod3+1. No other original edges involving the module. After completing the core, add ha,hb using three II color pairs (all three possibilities), then ab via AA through h. Propagate a and b's added edges to every core vertex using an added spanning tree of the core rooted at h. For each c_i choose a core neighbor x_i of h whose original edge hx_i has the third color, not i or d_i. Insert c_i x_i: its two mixed paths via a,b have repeated original color d_i, while II path via h uses the two other colors. Thus no blocker. Propagate c_i's added edges to every other core vertex except h using an added spanning tree of core−h. Add all missing c_i c_j via AA through any core vertex other than h. The module is now complete internally and all module-core pairs are complete. All cross-module edges follow by AA through the same fixed core vertex different from h. Initial colors are always in {1,2,3}; only inserted colors must be globally distinct.

With q modules this yields n=7+5q, m=12+9q. To cover all large orders, first glue p∈{0,…,4} extra copies of the seven-vertex core at vertex 1, using the one-point gluing lemma (connected complements). The hub still has three original neighbor colors, and the complement after deleting h remains connected: it contains the initial core−h complement and complete cross-block pairs between nonattachment vertices. Every n≥31 can be written n=7+6p+5q with these p and q≥0. Then m=12(p+1)+9q=(9/5)n+(6p−3)/5≤(9/5)n+21/5.

## 4. Small orders and exact certificates
n≤4 must be complete: no first insertion is robust with ≤2 possible common-neighbor paths and a three-color palette. n=5 requires m≥8 by minimum degree; witness 01:1 03:2 04:1 12:2 14:1 23:3 24:3 34:3, order 02 13. n=6 requires m≥9 and cyclic Latin-square colored K_{3,3} attains it (all pairs within either part have three distinct II color pairs). n=7 requires m≥11; exclude 11 by a finite *uncolored* necessary closure. Allow an edge if it has AA, ≥3 II paths, ≥4 mixed paths, or ≥2 mixed and ≥1 II. This overapproximates every legal insertion and is monotone. The supplied C++17 checker exhausts every 11-edge labeled graph on seven vertices with minimum degree three, 5,670 graphs; maximum optimistic closure inserts 6 of the required 10 edges. The seven-vertex core above attains m=12. Thus s_3(7)=12.

Reproduce: `python3 sims/three_color_agent30.py` (depends only on local triangle_agent30.py and Python standard library) checks 20 parametric core/petal examples, p=0..4, q=0..3, including exact small upper witnesses. `g++ -O3 -std=c++17 sims/three_color_small_agent30.cpp -o /tmp/three-small && /tmp/three-small` yields tested=5670, max optimistic additions=6. No conclusion of exact general coefficient is claimed; exploratory near-cubic random searches found no larger tight examples but are not used in the proof. Independent review requested.
