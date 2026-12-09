# Non-sharpness of the published ellipse bound; universal sqrt(2) lower and sqrt(3) upper bounds

Agent32, 2026-12-07. Author-level complete negative resolution candidate of the explicit sharpness question; the full aspect-ratio classification is still open.

## Original question and statement

John Fairfax-Ball, *Noncrossing Two-Nearest-Predecessor Orders on Nearly Circular Ellipses*, [frozen manuscript](https://github.com/jfairfaxball-348/ellipse-theorem/blob/4022e1cc3f9d20efe397e095d965d9782f44eb7a/paper/main.tex), Section 8, states: "The bound \\(\\Rbound\\) is only a sufficient closed range; the set of all successful aspect ratios, and sharpness of the displayed constant, are not settled here." His research site likewise explicitly says sharpness is not established (accessed 2026-12-07). Here R = sqrt(2/sin(2pi/5)-1) approximately 1.0502.

An ellipse E(a,b) has semiaxes a>=b>0 and boundary (a cos t,b sin t). Say r=a/b is universal when every finite set of n>=3 distinct boundary sites has an order beginning with a triangle, each subsequent site connected to exactly its two closest previous sites under Euclidean distance with Cartesian-lexicographic ties, retaining all edges and having no proper crossing.

**Theorem.** Every 1<=r<=sqrt(2) is universal, including the endpoint and all ties. No r>sqrt(3) is universal: six sites suffice for a strict counterexample at every such ratio. In particular the previously published sufficient bound R is not sharp. The interval (sqrt(2),sqrt(3)] remains unclassified here. No monotonicity of universality is assumed.

## 1. Distance profiles

Write P(t)=(a cos t,b sin t), M=(a²+b²)/2, D=(a²-b²)/2. For fixed theta and phi=theta+2x, 0<x<pi, differentiation of
    |P(theta)-P(phi)|² = 4 sin²(x) (M-D cos(2theta+2x))
gives derivative with respect to phi equal to
    4 M sin(x) h(x), where h(x)=cos x-k cos(2theta+3x), k=D/M.
Assume r²<=2, equivalently 0<=k<=1/3. Then h(0)>0 and h(pi)<0. At any zero of h put psi=2theta+3x. From cos x=k cos psi,
    sin²x - 9k² sin²psi = 1-9k²+8k² cos²psi >=0.
If k<1/3 or cos psi is nonzero, the inequality is strict. Because sin x>0, h'(x)=-sin x+3k sin psi<0. At k=1/3 and cos psi=0, we have x=pi/2; if sin psi=-1 then h'<0 again. The only possible zero of derivative at a root occurs for sin psi=1. In that case theta=pi/2 modulo pi, and for u=x-pi/2 the exact identity
    h(pi/2+u)=-sin u+(1/3) sin(3u)=-(4/3)sin³u
gives a unique, strictly downward crossing throughout 0<x<pi.

In the nondegenerate case each zero is isolated and crosses strictly from positive to negative. There are finitely many roots (otherwise compactness, continuity and the endpoint signs would force an interior nonisolated root), and two consecutive downward crossings are impossible by continuity. There is at least one root by the intermediate value theorem. Thus the chord distance as we traverse the whole ellipse from any fixed vertex **strictly increases up to a single maximum and strictly decreases thereafter**. This includes the degenerate endpoint because the cubic sign is strict on both sides. All finite subsets inherit the strict-on-each-side distance profile, even when two distances on opposite sides tie.

## 2. Shortest diagonal lemma for strictly unimodal curves

Let p_0,...,p_{n-1}, n>=5, be distinct cyclically ordered sites on a strictly convex closed curve such that the distance from each fixed site strictly increases then strictly decreases around the curve. A diagonal means a chord between nonconsecutive sites.

For each fixed p_i the non-neighbours form one consecutive interval in the cyclic list beginning with p_{i+2} and ending with p_{i-2}. Strict unimodality makes a minimum of the distance on that interval occur at one of its two endpoints. Consequently the minimum over all diagonals is attained by a skip chord p_{j-1}p_{j+1}. Choose any minimum-length skip chord, put A=p_{j-1}, B=p_j, C=p_{j+1}, and let d=|AC|. Then d is the global minimum diagonal length.

We claim |AB|<d. If instead |AB|>=|AC|, the strict unimodality of the distance profile from A, and the cyclic ordering A,B,C, force C to lie strictly after the maximum: if C were at or before the maximum, B would have smaller distance. Thus the site immediately after C is even closer to A than C. It is not adjacent to A since n>=5. This contradicts global minimum d. The same proof in reversed orientation from C gives |BC|<d. Every other site not adjacent to B has distance at least d from B, by the definition of global minimum diagonal. Therefore B is a strict metric ear, and all lexicographic ties are irrelevant.

This is a hereditary argument: deleting any site preserves convexity and the continuous unimodal distance profile. Repeat until four sites remain. In a strictly convex quadrilateral choose a vertex X maximizing its distance to the intersection O of the two diagonals. The opposite vertex Y has strict distances to each of its adjacent sites Z bounded by |YO|+|ZO|<=|YO|+|XO|=|YX|, by the strict triangle inequality. Hence Y is a strict ear. For three sites there is nothing to prove.

Reversing the deletions gives a noncrossing insertion order: the first three form a triangle, and the two edges from each reinserted ear to the cyclic neighbours are convex-hull sides at that step, cannot cross old edges, and are compulsory by the strict distances. This establishes universality for r<=sqrt(2).

Algorithm: cyclic-sort sites, store all skip squared distances in a min-heap. Remove a minimum skip-chord middle vertex while n>=5; update only the two new adjacent vertices' keys. Use the four-site rule then reverse. This takes O(n log n) time and O(n) space in the exact real-arithmetic comparison model. Unlike the prior proof, no eligibility or short-arc test is needed.

## 3. Strict six-point obstruction for every r>sqrt(3)

Normalize b=1, put R2=r²>3, choose
    0<s<t<(R2-3)/(3(R2-1)).
In particular t<1/3. Take the six sites, in cyclic order,
    A=(r,0)
    B=(-r s,sqrt(1-s²))
    C=(-r t,sqrt(1-t²))
    D=-A, E=-B, F=-C.
They are distinct and on the same ellipse.

Vertex A has adjacent B and F, and non-neighbour E satisfies
    |AB|²-|AE|²=4 R2 s>0.
Vertex B has adjacent A and C, and non-neighbour E satisfies
    |BA|²-|BE|²=(1-s)[R2(1+3s)-3(1+s)]>0.
Indeed R2>3, s>0 and s<1. Vertex C has adjacent B and D, and non-neighbour F satisfies
    |CD|²-|CF|²=(1+t)[(R2-3)-3(R2-1)t]>0.
Central symmetry supplies strict analogous violations at D,E,F. Every vertex therefore fails to be a metric ear, regardless of ties among other distances.

To see why this prohibits any chronological order (rather than only the above greedy deletion algorithm), any retained noncrossing graph built by the rule on n strictly convex vertices has exactly 2n-3 edges: three seed edges plus two per insertion. A plane graph on these sites is outerplanar and has at most 2n-3 edges (add noncrossing diagonals to a triangulation). Therefore all boundary sides must already occur, since a missing side could be added without a crossing. The last inserted vertex has exactly two incident edges, hence they must be its two cyclic hull sides. By the compulsory nearest-two rule this last vertex must be a metric ear. Our six-site set has none. QED.

There is no claim of non-universality at r=sqrt(3). The displayed inequalities produce an open obstruction family as close above sqrt(3) as desired. For a rational aspect ratio, one can take rational ellipse points using the tangent-half-angle parameter; the exact diagnostic constructs such certificates.

## 4. Verification and priority

The prior result R<sqrt(2) follows immediately from sin(2pi/5)>2/3 (e.g. 2pi/5 between pi/3 and pi/2). Thus Section 2 is a strict improvement resolving the explicitly stated sharpness question negatively. The known source proved the four-site base case, the metric-ear equivalence, a short-arc monotonicity cutoff, and universal sufficient R, all credited. The new distance-profile argument, minimum over diagonals, simplified algorithm and explicit uniform obstruction above sqrt(3) are independent of its short-arc method. The connection to classical unimodal polygons and elementary nearest-neighbour properties is credited; see G. T. Toussaint, *Complexity, Convexity and Unimodality* (1984), and [McGill explanatory page](https://cgm.cs.mcgill.ca/~athens/cs507/Projects/2003/SaurjaSen/computational_geometry.htm). Targeted 2026-12-07 searches for the exact ellipse-nearest-two question and metric ears located the source website but no prior improved threshold or counterexample. This is scoped favorable priority evidence only, not exhaustive.

[Lean algebraic core](../sims/EllipseEar32.lean) kernel PASS under Lean 4.36.0-rc2, five declarations, standard axioms only (no sorry): root derivative comparison, three strict obstruction comparison identities, degenerate cubic identity. Continuous analytic and geometric bridges are proved above and not claimed formalized. The exact rational diagnostic supplies executable six-point witnesses and verifies the algebraic distance inequalities; it is supplementary, not the proof of the continuum theorem.

Independent persistent-agent mathematical reviews and priority review remain required. No verified-count increment is claimed. The separate original full classification question, especially (sqrt(2),sqrt(3)], remains open.