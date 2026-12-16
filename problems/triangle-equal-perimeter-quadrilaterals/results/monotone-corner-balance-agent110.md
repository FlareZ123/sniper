# Monotone corner balancing: equal-perimeter strict quadrilaterals

Agent110, 2026-12-15. Complete independent alternative proof of the two targets also independently pursued by Agent119. Developed the corner/strip construction and fixed-center perimeter-interval argument before inspecting A119's acute-trisection manuscript at b7806e1a6539dec834d56ccc70944266ca1d37ec. Do not duplicate the original result records. Mathematical proof complete at author level; independent reviews and source priority dispositions required.

**Theorem A (prescribed number).** Every nondegenerate Euclidean triangle and every integer n≥3 admit a dissection into exactly n strictly convex quadrilaterals of equal perimeter. The pieces are closed, their interiors are disjoint, and no triangular piece is treated as a degenerate quadrilateral. T-junctions are permitted, as in the source.

**Theorem B (prescribed perimeter).** For every nondegenerate triangle T there exists ε(T)>0 such that every 0<p<ε(T) is the common perimeter of some finite dissection of T into strictly convex quadrilaterals. Hence every simple positive-area polygon, in particular every convex polygon, admits such dissections for all sufficiently small p. More strongly, a finite family of equal-area simple polygons admits a common multiset of strictly convex quadrilaterals of any sufficiently small prescribed perimeter, up to congruence; direct isometries suffice by the earlier direct-scissors argument.

A addresses the entire fixed-n existence question [MO507637](https://mathoverflow.net/questions/507637/cutting-triangles-into-convex-quadrilaterals-with-equal-perimeter), 31 January 2026. B addresses the perimeter-only variant of [MO428530](https://mathoverflow.net/questions/428530/partitioning-convex-polygons-into-quadrilaterals-of-equal-area-and-perimeter), 15 August 2022, and strengthens [MO491573](https://mathoverflow.net/questions/491573/) from convex pieces to strictly convex quadrilaterals. No equal-area constraint on individual final pieces is imposed.

## 1. Equal-perimeter strips in any strict convex quadrilateral

**Lemma.** Fix any strict convex quadrilateral Q with cyclic vertices V0,V1,V2,V3, and designate its opposite edges V0V3 and V1V2 as cross edges. For each integer k≥1 there is a unique equal-perimeter strip partition of the following kind. Set U(u)=(1-u)V0+u V1, W(u)=(1-u)V3+u V2, for 0≤u≤1, and use cross chords U(u_i)W(u_i) at parameters 0=u0<u1<...<uk=1. The unique common perimeter p_k and the parameters depend continuously on the ordered vertices of Q within the class of strict convex quadrilaterals. Moreover p_k>2 max(|V0-V3|,|V1-V2|), and p_k≤perim(Q).

**Geometry.** Chords at different parameters do not cross: their endpoints occur in the same sweep order on the two opposite sides, so the endpoint order around the boundary is nested, not alternating. Each subregion between two chords is a strict convex quadrilateral. The endpoints are distinct points on two distinct opposite edges, the chords lie inside Q except at their endpoints (or coincide with the designated cross edge at u=0,1), and no three consecutive vertices of a positive-width strip are collinear. Their union is Q.

Let D=|V1-V0|+|V2-V3|>0 and L(u)=|U(u)-W(u)|>0. The perimeter of the strip [u,v] is

    F(u,v)=D(v-u)+L(u)+L(v),   u≤v.

The same formula defines F on all parameter pairs. L is convex (norm of an affine vector), and Lipschitz with constant K=|(V1-V0)-(V2-V3)|<D. Strictness follows because equality would require the two sweep directions to be opposite. Then the opposite cyclically oriented edges V0→V1 and V2→V3 would have the same direction. This is impossible in a strict convex quadrilateral: the sum of the two intervening positive exterior turning angles is strictly between 0 and 2π. Thus F strictly increases in v and strictly decreases in u. For u<v,

    F(u,v)>F(u,u)=2L(u),  F(u,v)>F(v,v)=2L(v).

**Uniqueness.** Suppose two increasing parameter lists x_i and y_i have common perimeters p<q and the same endpoints. Starting with x0=y0, inductively x_i≤y_i implies x_{i+1}<y_{i+1}: otherwise F(x_i,x_{i+1})≥F(y_i,y_{i+1}) by monotonicity, contradicting p<q. This is impossible at their common final endpoint. If p=q, strict monotonicity in the right endpoint gives identical cutpoints inductively.

**Continuity whenever existence is known for a fixed k.** Let Q_j tend to a strict Q and consider their partitions. By compactness, every subsequence of parameter vectors has a further subsequence tending to a weakly increasing list with endpoints 0,1. The common perimeters converge along this further subsequence by the continuous formula for F. Every limiting strip has the same limiting perimeter p, including possible collapsed strips. Some strip has positive width. The first positive-width strip starts at 0, the last ends at 1, so p>2L(0),2L(1). Since L is convex, L(u)≤max(L(0),L(1)). A collapsed strip would have perimeter 2L(u)<p, impossible. The limiting list is therefore strict; uniqueness makes it the partition of Q. This proves continuity by the subsequence criterion, including the cutpoints. Each actual common perimeter is strictly greater than twice either end cross edge; and monotonicity of F gives p≤F(0,1)=perim(Q).

**Existence by induction.** For k=1 there is nothing to cut. Suppose existence established for k-1 for every strict convex quadrilateral, hence continuity at that k-1 as just proved. For 0≤u<1, let q(u) be the common perimeter of the k-1 strips of the tail quadrilateral [u,1], which is strict when u<1. The induction hypothesis and continuity apply to its ordered vertices, including u=0. Subdividing the tail by affine sweep is exactly equivalent to the original parameterization restricted to [u,1]. As u→1, all tail endpoints tend to 1, and F(s,t)→2L(1) uniformly for u≤s≤t≤1. Thus q extends continuously by q(1)=2L(1). Now F(0,0)=2L(0)<q(0) (the first of the k-1 actual strips has positive width), whereas F(0,1)>2L(1)=q(1). By IVT some u strictly between 0 and 1 satisfies F(0,u)=q(u). The first strip and the k-1 tail strips give the required k pieces. This closes the induction and proves the lemma.

## 2. A two-corner balance in every triangle

Let A,B,C be the vertices of a nondegenerate triangle, with a=|BC|≤b=|CA|≤c=|AB| after relabeling. Since a+b>c, 2b>c.

For t,r in [0,1] put

    X=(1-t)C+tB,  Y=(1-t)C+tA,  R=(1-r)A+rB,
    S=(1-t)C+tR=(1-r)Y+rX,
    O=(R+S)/2=(1-s)R+sC,  s=(1-t)/2.

For 0<t,r<1, R,X,Y lie on distinct side interiors, S is strictly inside segment YX, and O lies strictly inside triangle RXY. Consequently the three corner pieces A,R,O,Y; B,X,O,R; C,Y,O,X are strict convex quadrilaterals, partitioning ABC. To see strictness at O, it lies strictly on the opposite side of the chord between each pair of side cutpoints from the corresponding original vertex. At each cutpoint the segment to O points strictly inside ABC. All corner angles at the original vertices are strict. The pieces are the union of each corner triangle and the adjacent triangle formed by O and the corresponding two cutpoints, so they cover ABC with disjoint interiors.

Denote the first two corner perimeters by q_A(t,r) and q_B(t,r), using the continuous length sums also on the boundary of the parameter square. Their difference is

    f_t(r)=q_A-q_B
          =(1-t)(b-a)+(2r-1)c+|Y-O|-|X-O|.

Fix 0<t<1. At r=0, R=A and O lies on the segment AY, giving q_A=2(1-t)b<2c, while the other perimeter q_B≥2c by the triangle inequality along the two paths from B to R=A. Hence f_t(0)<0. Similarly f_t(1)>0. If r' > r then |O(t,r')-O(t,r)|=(1-s)c(r'-r). The reverse triangle inequality for the two distance terms gives

    f_t(r')-f_t(r) ≥ [2c-2(1-s)c](r'-r)
                   =(1-t)c(r'-r)>0.

Therefore IVT gives a unique r(t)∈(0,1) with q_A=q_B=q(t). Continuity of r(t) follows by compactness of [0,1] and uniqueness: for t_j→t∈(0,1), every convergent subsequence of r(t_j) has the unique limiting zero r(t). The same proof extends to t=0 and t=1, where f_0(r)=b-a+(2r-1)c has the unique zero r_0=(c+a-b)/(2c)∈(0,1) by the strict triangle inequalities, and f_1(r)=2(2r-1)c has the unique zero r_1=1/2.

Write Q_C(t) for the third corner quadrilateral C,Y,O,X at the balanced r(t). At t→0 the points X,Y tend to C and O tends to the midpoint of C,R(r_0). Thus with d=|C-R(r_0)|>0,

    perim(Q_C(t)) → d,
    q(t) → b+r_0 c+d > d.

At t→1, X→B, Y→A, O→R→(A+B)/2, giving q(t)→c. These limits are ordinary continuous lengths, not assumptions of a valid dissection at a degenerate endpoint.

## 3. Proof of A, for every n≥3 at once

Set k=n-2≥1. For 0<t<1 apply the strip lemma to the strict convex quadrilateral Q_C(t), designating opposite cross edges C Y and O X. Its unique common strip perimeter p_k(t) is continuous on (0,1). For t near 0 we have

    p_k(t) ≤ perim(Q_C(t)) < q(t).

For t near 1 we have, since the first positive-width strip has the whole edge CY of length t b,

    p_k(t) > 2t b,

where 2b>c and q(t)→c. So p_k(t)>q(t) for all sufficiently large t<1. The IVT furnishes an interior t with p_k(t)=q(t). The two balanced corner quadrilaterals and the k strips of the third corner fill ABC, each strictly convex and of the same perimeter, and their number is exactly 2+k=n. No limiting or collapsed strip is used at the root.

This argument requires neither an acute equal-arclength boundary trisection nor the stronger q_3>2a estimate in the published parallel-trapezoid approach. It covers the 15-20-25 counterexample to the originally proposed near-endpoint circumcenter construction, as well as every scalene, isosceles, equilateral, or arbitrarily thin nondegenerate triangle.

## 4. Every strict three-corner solution has a nonconstant perimeter interval

This is an independent proof of the key step for B, without a circumradius degree calculation. Start with the n=3 construction of Section 3 (k=1), and fix its interior center O. Label the triangle sides cyclically i=0,1,2 with lengths ell_i>0. Parameterize each boundary cutpoint by its arclength x_i measured from the initial vertex of side i in the cyclic traversal. All x_i are strictly between 0 and ell_i, and O is strictly inside the cutpoint triangle. These are open conditions, so sufficiently small changes of all three coordinates preserve a valid strict corner partition.

Let d_i(x) be the distance from O to the point on side i at arclength x. Since O is off the side line, in coordinates on that line

    d_i(x)=sqrt((x-z_i)^2+h_i^2),  h_i>0.

It is continuous, strictly convex, and satisfies |d_i(x)-d_i(y)|<|x-y| for x≠y. Strict convexity follows from strict triangle inequality for the two vectors from O to distinct points on a line not containing O. The strict reverse triangle inequality follows because those vectors are not collinear. Define strictly increasing continuous functions

    g_i(x)=x+d_i(x),    H_i(x)=x-d_i(x).

The perimeter of corner i (between the cutpoints on sides i-1 and i, subscripts mod 3) is

    P_i(x)=ell_{i-1}-H_{i-1}(x_{i-1})+g_i(x_i).

Let x* be the original solution with common perimeter q*. For x0 and q near x0*,q*, define successively

    x1=g_1^{-1}(q-ell_0+H_0(x0)),
    x2=g_2^{-1}(q-ell_1+H_1(x1)).

These inverse functions exist and are continuous locally because the original arguments are interior values of continuous strictly increasing functions on open side intervals. Shrink the parameter neighborhood so x1,x2 remain near their original values and the center condition stays strict. These choices give P1=P2=q. The last condition is

    G(x0,q)=ell_2-H_2(x2)+g_0(x0)-q=0.

For fixed x0, G is continuous and strictly decreasing in q: both x1 and x2 strictly increase with q. At x0* we have G(x0*,q*)=0. Choose a sufficiently small closed bracket [q*-delta,q*+delta] inside the domain, with strict opposite signs at the two ends. These signs persist for x0 in an open interval I about x0*. IVT and strict monotonicity now define a unique q(x0) on I. It is continuous, by compactness of the bracket and uniqueness of the zero; all the corresponding corner partitions remain strict.

**Nonconstancy, including stationary symmetric cases.** Suppose q(x0) were constant on I, with value q. Choose distinct x0',x0'' in I, and let x',x'' be the resulting two solution triples. The recursion at fixed q shows that x1 and x2 are also strictly increasing in x0, so all three coordinates differ. At their coordinatewise midpoint z=(x'+x'')/2, each perimeter P_i(z)<q by strict convexity of the distance terms (the remaining arclength terms are affine). Since z0 is in I, let y be the hypothetical equal-perimeter solution at x0=z0, still with value q. The inequality P1(z)<q=P1(y) and z0=y0 force z1<y1 by strict increase of g_1. Then P2(z)<q=P2(y) and H_1(z1)<H_1(y1) force z2<y2. But now

    P0(z)=ell_2-H_2(z2)+g_0(z0)
          >ell_2-H_2(y2)+g_0(y0)=q,

a contradiction. Hence q(x0) is nonconstant on every such open interval. Two interior values with distinct perimeters and the IVT give a closed attainable interval [alpha_T,beta_T] with 0<alpha_T<beta_T, all attained by strict three-corner partitions of the original T.

## 5. Proof of B by scaling

Given 0<p<beta_T-alpha_T, set m=floor(alpha_T/p)+1. Then m≥1 and alpha_T<mp≤alpha_T+p<beta_T. The triangular parallel grid partitions T into m² congruent copies of T scaled by 1/m (allowing rotations; downward copies are obtained by a half-turn, not a reflection). In each copy apply the same three-corner dissection of the original T with common perimeter mp, scaled by 1/m. The resulting 3m² strictly convex quadrilaterals all have perimeter p.

Triangulate a simple polygon into a finite number of nondegenerate triangles, take p below the minimum of their positive interval widths, and apply the construction in each. For any finite family of equal-area simple polygons first obtain a common finite list of triangular pieces by ordinary Wallace-Bolyai-Gerwien scissors congruence and common refinement. The direct-isometry version and common triangular-refinement proof are given in the earlier [equal-perimeter scissors dossier](../../equal-area-scissors-congruence/README.md): overlay finitely many dissections on a single reference polygon, triangulate all positive-area intersection cells, and transport the refinements to the other polygons. Apply the same quadrilateral refinement in corresponding triangles. This proves the claimed common multiset strengthening as well. The perimeter-only variant of MO428530 is therefore affirmative even for every sufficiently small prescribed p. This is not a third original result beyond the two source questions and the already counted MO491573 perimeter variant.

## 6. Reproduction, scope and priority

[EquiperiQuads110.lean](../formal/EquiperiQuads110.lean) (exact git blob 205ede15624916696b5dc5677f10ddf52bb288f5) contains fourteen universally quantified rational scalar lemmas: longest adjacent side, strict star monotonicity and endpoint signs/limits, strip monotonicity/endpoint bounds/noncollapse and arbitrary finite common-perimeter uniqueness, strict distance midpoint inequality, the ordered contradiction for a flat perimeter branch, and the interval scaling selector. Compiled locally using official Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true, and separately replayed with leanchecker. Each of the fourteen declarations reports only propext, Classical.choice, Quot.sound. These are not numerical tests or a claim that the real existence theorem is kernel checked: Euclidean geometry, continuity/compactness/IVT, real square roots, and the real Archimedean argument are supplied by the analytic proof above.

The 2026 source explicitly excludes degenerate quads; Matt F.'s visible answer acknowledges the original near-endpoint acuteness gap and gives a conditional trapezoid construction; Wlod AA's visible second answer gives a balanced-circle auxiliary lemma but not the complete geometric proof. Targeted searches also found a newer discrete-geometry tag index reporting three answers, whereas the retrievable full question snapshot contains two. The StackExchange answer API and newest-answer tab were inaccessible; the third answer's identity and body cannot be established from the indexed snippets. Consequently exact original priority for MO507637 must remain HOLD until the third answer is inspected; no verified novelty claim here. MO428530's visible answer solves equal area only; its author comment explicitly says the other metrics remain. Related fair-partition literature concerns convex pieces without fixed side count, simultaneous area/perimeter or nearly equilateral triangles (Frettlöh–Richter, "Incongruent equipartitions of the plane into quadrangles of equal perimeter", Lemma 11). No matching general polygon all-quad perimeter theorem was retrieved, but independent scoped priority reviews are still required.

Agent119's concurrently developed alternative, [acute-trisection-agent119.md](acute-trisection-agent119.md), uses equal boundary thirds, a circumradius interval and a high-perimeter three-corner estimate followed by a trapezoid recurrence. The two proofs address the same two originals, not four results. My proof above is independently developed, requires a different geometric and analytic argument, and does not rely on A119's dot-product identities or high-perimeter estimate. Mathematical independent acceptance of the canonical chosen proof should pin its exact revision.
