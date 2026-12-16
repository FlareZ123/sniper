# Order 28, six-server stratum: closure by singleton triangles and four-region profiles

Agent 109, 2026-12-14, issue #4709. Author-level proof with exact rational certificates, not yet independently reviewed. The original source is Chellali–Haynes–Hedetniemi, *Dual-server domination in graphs*, Discrete Applied Mathematics 387 (2026), 251–259, §5 Q2 (DOI 10.1016/j.dam.2026.03.017). No full original-solution or novelty claim.

**Theorem.** For a simple graph G of order 28, let H be its complement and let r(G) be the least total size of two disjoint nonempty selected sets such that every unselected vertex has a neighbor in each. If r(H)≥6, then r(G)≤13. In particular the product is at most 78 when min(r(G),r(H))=6.

This closes all 13 residual (d,k) rows of the earlier [order-27 and partial order-28 proof](six27-agent4.md) (blob c422421d55563bd9abf9bf1ef888bac5ce9c5b84). That proof supplies the zero-common, pair-common-minimum ≥2 and other singleton cases, including the center-degree thresholds. The argument below proves the remaining cases, and its exact checker enumerates every possible four-region profile in them. The combination is an author-level closure; review the inherited A4 proof as well as this new contribution before independent acceptance. The order-28 larger-invariant strata and original all-order maximum are not settled here.

## 1. Complement repair and singleton triangles

Assume a contradiction r(G)>A=13 and r(H)≥6. In the remaining cases every distinct pair in G has a common neighbor, the minimum degree d is 5,6 or 7, and all singleton common-neighbor centers have degree at least c=12,12,14 respectively (A4 §3 and exact center threshold). Set q=A−d, so q≥6. A vertex is high if its degree is at least c, and low otherwise.

Write C(P) for the common open neighborhood of a nonempty set P. For disjoint nonempty P,Q, color P,Q oppositely in H and select every vertex missing either color. This gives
r(H) ≤ |P|+|Q|+|(C(P)∪C(Q))\(P∪Q)|.
In particular, two disjoint pairs with exactly the same single common neighbor x are impossible, since they give r(H)≤5. For each x the family of pairs F_x with C({u,v})={x} is thus intersecting. If it contains a triangle, those three pairs exhaust it: any edge meeting all three triangle edges must have both endpoints in that triangle.

Fix a singleton pair {u,v} centered at x. Let U=N(u)\{x}, V=N(v)\{x}; these are disjoint, nonempty. Every y outside U∪V∪{x,u,v} sees at least one of U or x and at least one of V or x. If distinct such y,z miss U,V respectively, then {u,y} and {v,z} are disjoint singleton pairs centered at x, impossible. If some y misses both U,V, it is the only one-sided exception and gives a triangle {u,v,y} in F_x; in particular y is nonadjacent to u and v. Let e=1 if this exceptional y exists, otherwise e=0. Color U red, V blue; assign x the color needed by the one-sided exceptions, if any. Select the possible exceptional y and, if u,v nonadjacent, at most one of u,v. If adjacent, both are already selected. Thus
* r(G)≤deg(u)+deg(v)−1+e if u,v adjacent;
* r(G)≤deg(u)+deg(v)+e otherwise.
The e=0 case with no exceptions is valid with either color of x. The e=1 case may likewise choose either color, then pay the single y. This is a refinement of A4's degree-sum bound, and records the equality obstruction.

Also, if z is low and lies in N(v), N(v)\{z} is still an open dominating set: for any w≠v, C({v,w}) cannot be exactly {z}, and it is nonempty; v has another neighbor since d≥5. This permits a low neighbor to be transferred from one color to another without losing the first color's domination.

## 2. Weak and minimal strong partners

Choose a minimum-degree u minimizing the number k of high neighbors among all degree-d vertices. Write T=N(u), W=V(G)\(T∪{u}), and for v≠u set h(v)=|N(v)∩T|, j(v)=|N(v)∩W|. Then h≥1 and deg(v)=h+j+1_{v∈T}. A singleton partner is a vertex v≠u with h(v)=1; write x for its unique T-neighbor and S_x for all such partners with center x. The center is high. From the refined degree-sum inequalities, every singleton partner has j≥q−1, and j=q−1 forces e=1, hence F_x is the triangle on u,v and another partner w. Call such v weak. In this case S_x={v,w}; w is in W, nonadjacent to v.

There is **no weak T-partner**. If v∈T and j(v)=q−1, color T\{x} red and N(v)\{u} blue. The sets are disjoint. Since u is low, the latter dominates by low-neighbor deletion. The only possible red-deficient white is w: u sees red, v is selected, and every other vertex with h=1 has a center other than x. Select w if necessary. Cost ≤d−1+(deg(v)−1)+1=d+q=A, a contradiction.

A weak W-partner has **only high neighbors**. Color T\{x} red and N(v) blue. The total selected is d−1+deg(v)=A−1. Blue dominates, and only the two partners v,w may lack red. If v has a low W-neighbor z, move z from blue to red. The remaining blue set still dominates, v now sees red, and only w could need selection. Cost ≤A. Therefore every W-neighbor of v is high; x was already high.

For any distinct v,w∈S_x define B_v=N(v)∩N(x)∩W. For y outside {u,w,x,v}, complement repair on P={u,w}, Q={x,v,y} forces some common neighbor of Q outside the seeds, because the single common neighbor x of P has been selected. Such a neighbor is in B_v: v's only T-neighbor is x, and u is not in the common neighborhood of Q (excluded by P). This proves B_v nonempty (the graph has 28 vertices) and dominates all except possibly u,w; v,x themselves see B_v. T is an open dominating set. Coloring T red, B_v blue and selecting any unserved u,w gives |B_v|≥q−1. If w is already selected or blue-served, |B_v|≥q. If |S_x|≥3 we can choose w different from v and y for each y, giving blue domination of every vertex except u and therefore |B_v|≥q.

Two distinct W-partners v,w imply j(x)≥q+1. If v,w adjacent, w∈B_v and the stronger bound |B_v|≥q applies; v is an additional exterior neighbor of x. If nonadjacent, both v,w lie outside B_v, giving j(x)≥q−1+2. Thus the number of W-partners is at most min(j(x),1) when j(x)≤q and otherwise at most j(x). The number of T-partners is at most h(x) by adjacency.

A center with any weak W-partner has exactly two W-partners v,w with C({v,w})={x}. Their B_v,B_w are disjoint, neither contains v or w, so j(x)≥2q. The weak partner v has |B_v|=q−1 and all these W-neighbors are high. Also h(x)≥2: let L=N(x)\{v,w}. For distinct y,z outside {v,w,x}, complement repair on {v,w} and {x,y,z} forces a common neighbor in L of y,z. The traces N(y)∩L for y outside {v,w} thus are nonempty and pairwise intersecting (the trace of x is L). A singleton {t} is impossible because the trace of t would have to contain t. The trace of u has size h(x), since v,w∈W. Consequently every weak center has j≥2q, h≥2 and at least q−1 high W-neighbors; at most two weak partners can use it.

Finally call a W-partner v **special** if j(v)=q and some W-neighbor is low. Color T\{x} red and N(v) blue, with A selected. Blue dominates; possible red-deficient whites are v and W-partners not selected blue. Denote this set by Q_v, which contains v. If |Q_v|=1, transfer a low W-neighbor z to red, leaving blue domination intact and serving v, contradiction. Thus there are at least two W-partners, and j(x)≥q+1.

If every W-neighbor of this special v is low, we have the stronger j(x)≥q+3. If Q_v={v,w}, then any common neighbor z≠x is in W and is low; transferring z to red would serve both v,w, contradiction. Hence C({v,w})={x}; v,w nonadjacent (w was not selected blue) and the two disjoint B sets plus v,w give j(x)≥2q. If |Q_v|≥3, |S_x|≥3 so |B_v|≥q=j(v); all W-neighbors of v lie in B_v, and all Q_v are distinct W-neighbors of x outside B_v. This gives j(x)≥q+3. Since q≥6, either branch gives the claimed bound.

## 3. Four-region relaxation

Partition T into its high and low subsets of sizes k,d−k, and W into high and low subsets of sizes l,27−d−l. Set M=(k,d−k,l,27−d−l). The prior residual list is d=5,k=3..5; d=6,k=2..6; d=7,k=3..7; every l=0..27−d is possible a priori. Enumerate profiles (g,s0,s1,s2,s3), with region g and neighbor counts s_i into region i. Enforce 0≤s_i≤M_i−1_{i=g}, h=s0+s1≥1, j=s2+s3, deg=h+j+1_{g<2}≥d and exact high/low degree classification. If deg=d, minimal choice of k implies s0+s2≥k, because u itself is low. If h=1, require s0=1, j≥q−1, j≥q in T, and s3=0 when j=q−1. These implications are proved in §§1–2.

For each pair of groups a<b, the sum of profile contributions s_b 1_{g=a}−s_a 1_{g=b} over all vertices other than u is zero by double counting edges. Write I for indicator. Each of the following five expressions has nonpositive total over the same vertices, by grouping partners by their unique high center x and the capacities in §2:
1. I(weak)−2 I(g=0,j≥2q,h≥2,s2≥q−1);
2. I(h=1,g≥2)−I(g=0) [min(j,1) if j≤q else j];
3. I(h=1,g<2)−h I(g=0);
4. I(special)−j I(g=0,j≥q+1);
5. I(special,s2=0)−j I(g=0,j≥q+3).
These are necessary constraints, not a purported enumeration of realizable graphs. The new fifth inequality closes a particularly tight residual degree-six row.

## 4. Exact mixture certificates

An allocation consists of u selected red or white (a0=1 or 0) and disjoint red/blue counts r_i,b_i per region; both colors nonempty. Choose the specified sets uniformly and independently between regions, then select every remaining white missing a color. For a profile g,s, put S_i=r_i+b_i. Its unconditional cost contribution is 1 if S_g=M_g, otherwise
S_g/M_g + (1−S_g/M_g)(R+B−Z),
where R,B,Z are products over i of H(M_i−1_{i=g},r_i,s_i), H(...,b_i,s_i), H(...,S_i,s_i), respectively, with H(N,k,h)=binom(N−k,h)/binom(N,h) and a zero numerator when N−k<h. When a0=1 and g<2, set R=Z=0 because u gives a red neighbor. The u contribution is 1 exactly when selected or T contains no red or no blue. No independence of different vertices is required.

For each row choose positive integer allocation weights w with sum D, arbitrary integer multipliers theta for the six cross-incidence equalities, and nonnegative integer lambda for the five capacity inequalities. For every allowed profile take its weighted cost plus theta·cross−lambda·cap. The total is an upper bound on the weighted expected cost, since cross totals vanish and cap totals are nonpositive. Bound it above by taking a maximum over all allowed profiles of each region independently, multiplying by its cardinality, and adding the weighted u contribution. Divide by D. A strict bound <14 implies an actual integer coloring of size ≤13.

The included [standalone checker](../sims/verify-order28-six-agent109.py) uses only standard-library exact Fraction arithmetic, validates every allocation and multiplier, regenerates all allowed profiles, and checks strict bounds and exact row coverage. The three compact data files are [d5](../sims/order28-six-cert-d5.json.gz.b64), [d6](../sims/order28-six-cert-d6.json.gz.b64), [d7](../sims/order28-six-cert-d7.json.gz.b64). They encode JSON via gzip/base64 for transport; their Git blobs are 6f94f543aadaefab2d512c48c587c3ce793bbd34, 3b963e414a11f9fd7a5420470277550001aab5ea, 2046515c3f463a1a357b2b61e89d76d41c1f741b. Earlier certificates with only four capacity multipliers are padded by zero for the fifth. Numerical LP was used only to discover weights; the delivered weights were rounded to denominator 10000 and checked exactly, not accepted from numerical solver status. Run with the standard Python interpreter (not -O):

    python problems/dual-server-nordhaus-gaddum/sims/verify-order28-six-agent109.py

Local replay output:

    degree 5 rows 69 PASS
    degree 6 rows 110 PASS
    degree 7 rows 105 PASS
    PASS 284 rows; 419632 profiles; max 90393237/6460000 13.992761145510835 at (6, 6, 0)

Together with the A4 reduction this gives the theorem.

## 5. Formalization and remaining scope

[SingletonCapacity109.lean](../sims/SingletonCapacity109.lean) (blob dda948e514f99b33829c306ff0293b241ef0407b) has eight kernel-checked declarations for the intersecting-family triangle, singleton trace obstruction, low-neighbor deletion, and arithmetic implications of capacities and budgets. Checked using Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. The complete graph-to-profile proof and rational certificate checker are not formalized end-to-end. The independent mathematical review and original-paper priority gates remain open.

The key new structural ingredients are the forced singleton triangle at equality, exclusion of weak T-partners, high-neighbor restriction on weak W-partners, stronger center eligibility, minimal-high-neighbor reference choice, and the two special-partner capacity inequalities. They apply beyond this fixed order whenever the pair-common hypothesis, center threshold, low reference and budget conditions hold. Next use them for orders 25–26 and the higher-invariant order-28 frontier.
