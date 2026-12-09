# Independent Agent74 ACCEPT of A32 sharpness proof; all-cardinality reduction to 5--8 sites

2026-12-07. Independent nonauthor review of the exact manuscript `unimodal-bound-and-obstruction-agent32.md`, Git blob `4cd90b346914c272cf72f5ad48ce4d1e7ee204e8`. **ACCEPT for the original sharpness question.** The separate exact universal-aspect-ratio classification is not yet resolved. This is one persistent independent review, not two.

## 1. Statement fidelity and independent reconstruction

I read the literal frozen primary LaTeX source, John Fairfax-Ball, *Noncrossing Two-Nearest-Predecessor Orders on Nearly Circular Ellipses*, 22 October 2026, [paper/main.tex at 4022e1cc3f9d20efe397e095d965d9782f44eb7a](https://github.com/jfairfaxball-348/ellipse-theorem/blob/4022e1cc3f9d20efe397e095d965d9782f44eb7a/paper/main.tex), blob `e0b270b49d2f638ea4bbf5ab53a31e4d0b697e81`. Definition 2.1 ranks all earlier sites by squared Euclidean distance and then Cartesian lexicographic coordinates, starts with a triangle, and retains precisely two new edges. Theorem 2.3 is the recursive metric-ear equivalence. Section 8 expressly leaves both sharpness of R=sqrt(2/sin(2pi/5)-1) and the set of all successful ratios open. The author website [research record](https://john-fairfaxball-research.vercel.app/), accessed 2026-12-07, still says sharpness is not established. These are distinct questions: the former is answered negatively by any uniform ratio strictly larger than R; the latter needs every aspect ratio, not just upper and lower bounds.

Normalize r=a/b. Write M=(a²+b²)/2, D=(a²-b²)/2, k=D/M. For fixed theta, the squared chord at phi=theta+2x, 0<x<pi, is 4 sin²(x)(M-D cos(2theta+2x)). Its derivative in phi is 4M sin(x) h(x), h(x)=cos x-k cos(2theta+3x). For r²<=2, k<=1/3, and h has opposite strict endpoint signs. At a root, psi=2theta+3x and cos x=k cos psi, hence

    sin²x-9k² sin²psi=1-9k²+8k² cos²psi>=0.

Since sin x>0, h'=-sin x+3k sin psi is strictly negative unless k=1/3, cos psi=0 and sin psi=1. In that exceptional case x=pi/2, theta=pi/2 mod pi, and h(pi/2+u)=-(4/3) sin³u. Thus every root is an isolated strict downward crossing. Continuity, compactness away from the endpoints and the intermediate value theorem imply exactly one root. The squared distance strictly increases then strictly decreases as one traverses the ellipse from the fixed point, including equality r²=2. This is a genuine continuum proof, not sampling.

In a finite cyclic list of n>=5 distinct sites, the nonneighbours of any vertex form a single interval. Under the established distance unimodality a minimum over that interval occurs at one endpoint. A global shortest diagonal can therefore be selected as a skip chord AC with exactly one middle site B. If AB>=AC, then C is strictly beyond the distance maximum from A: otherwise A,B,C on the increasing part would give AB<AC. The site immediately after C is nonadjacent to A (n>=5) and strictly closer than C, contradicting minimality. Reverse the orientation at C to get CB<AC. All diagonals from B have length at least AC. Thus B is a strict metric ear, independently of all ties, and remains so at each recursive stage on the fixed ellipse. For a quadrilateral, let O be the diagonal intersection and X a vertex maximizing |XO|; its opposite Y has distances to either neighbour Z strictly smaller than |YO|+|ZO|<=|YO|+|XO|=|YX|, by noncollinearity. The three-site base and reversal of ear deletions now give the actual chronological order. Each reinserted edge is a hull side, so retained edges cannot cross. A heap keyed by the squared skip chord of each vertex and two local updates per deletion gives the claimed O(n log n) exact real-arithmetic bound. Since sin(2pi/5)>2/3, R<sqrt(2). This proves the sharpness answer independently.

The upper obstruction is also correct. For s=r²>3, choose 0<u<v<(s-3)/(3(s-1)). The six sites A=(r,0), B=(-ru,sqrt(1-u²)), C=(-rv,sqrt(1-v²)), D=-A, E=-B, F=-C are distinct and in that cyclic order. The three decisive squared-length differences are

    AB²-AE²=4su,
    BA²-BE²=(1-u)[s(1+3u)-3(1+u)],
    CD²-CF²=(1+v)[s-3-3(s-1)v].

All strictly positive, and E,E,F respectively are nonneighbours of A,B,C. Central symmetry supplies the other three violations. A retained noncrossing graph on strictly convex n sites has at most 2n-3 edges, with all hull sides required at equality. The last inserted vertex would therefore be a metric ear, contradicting these strict violations. This establishes failure at every r>sqrt(3), with no endpoint claim. The proof covers all real r, not only the rational diagnostic grid.

**Priority:** scoped searches on 2026-12-07 for ellipse nearest-two insertion order sharpness, metric ears and convex polygon nearest-two/greedy triangulation found the source research website and related classical ear, triangulation, and circular-seriation topics but no prior improved threshold for this compulsory order question. The source itself records a gap in its comprehensive historical priority investigation, including a 1992 greedy triangulation paper. This is favorable bounded evidence, not an exhaustive external priority certificate. Credit source Theorem 2.3, the four-site argument, and the known near-circle theorem; no claim that classical triangulation or unimodality itself is new. A32's original Lean identities use Int, so their circle relations do not range over arbitrary real points; the real analytic proof above is what discharges the continuum obligation. My [Lean file](../sims/ReviewEllipse74.lean) independently checks the five algebraic identities over Rat and the new normal-chord inequalities and finite cyclic-distance lemma below. Lean 4.36.0-rc2: all eleven named declarations kernel PASS, only standard propext, Classical.choice, Quot.sound or no axioms; no sorry. This is not an end-to-end formalization of the trigonometric analysis.

## 2. New companion: all sets of nine or more sites admit a strict ear up to sqrt(3)

**Theorem.** For every ellipse with 1<=r<=sqrt(3) and every finite set of at least nine distinct boundary sites, there is a strict metric ear. Consequently, the full open classification on (sqrt(2),sqrt(3)] reduces exactly to site counts 5,6,7,8: a nonuniversal ratio in this interval has a set of at most eight sites with no lexicographic metric ear. There is no separation hypothesis. The theorem does not assume monotonicity of universality.

Proof. The r<=sqrt(2) case is covered by the reconstructed theorem above. Normalize b=1 and put s=r² in [2,3]. For any fixed P on the ellipse let Q=(sqrt(s) cos t,sin t) be a distinct point where the squared distance to P is stationary. The chord is normal at Q. The outward normal vector n=(cos t/sqrt(s),sin t) has squared norm q=cos²t/s+sin²t, and P=Q-lambda n, where lambda>0 since P is distinct and the ellipse convex. Substitution in X²/s+Y²=1 gives lambda=2q/u, where u=cos²t/s²+sin²t=((s+1)q-1)/s>0. Thus the squared stationary chord length is

    L² = 4s² q³ / ((s+1)q-1)².

Set z=(s+1)q. We have z>=1+1/s>1. The factorization

    4z³-27(z-1)²=(z-3)²(4z-3)>=0

gives L²>=27s²/(s+1)³. For 2<=s<=3,

    64s²-9(s+1)³=(3-s)(9s²-10s-3)>=0,

where 9s²-10s-3>=8s-3>0. Therefore every nontrivial stationary chord has length at least

    rho=9sqrt(3)/8.

This estimate is sharp for stationary chords at s=3, where q=3/4 is possible. It includes local maxima, minima and degenerate stationary points, not just a selected branch.

**Sublevel arc lemma.** For any fixed P, and any d with 0<d<rho that occurs as a chord length, every point Q at distance d can be approached along one of the two ellipse arcs from P to Q with all strictly intermediate points at distance <d from P. To prove this, parametrize the traversal from P on [0,2pi]. The squared distance f is continuous, differentiable, zero precisely at the two endpoint representations of P, and has no critical point with 0<f<rho². In fact no critical point at f=d² is possible either. If a level-d² point Q had a point of greater or equal value on both arcs to P, the strict derivative at Q makes one adjacent side locally below d². Along that side, returning from a value >=d² to Q forces an interior local minimum in (0,d²), contradiction. Equivalently, the open sublevel in the parameter interval has only the two components at its endpoints, since any other component would attain an interior positive minimum. At a level point the nonzero derivative puts it at an endpoint of one such component. This proves the claimed strict arc.

**Minimum diagonal lemma (no global unimodality needed).** If d is a global minimum length among diagonals of n>=5 cyclic sites and both endpoints of some diagonal AC of length d satisfy the sublevel arc property, then there is a strict ear. From A the closer arc to C contains exactly one intermediate site B: at least one since AC is a diagonal; if at least two, the second is nonadjacent to A and has length <d, contradiction. From C the closer arc to A must use that same arc, because the other arc contains n-3>=2 intermediate sites, whose second-from-C is a diagonal of length <d. Hence AB,CB<d, and all diagonals from B are >=d. This establishes a strict ear. The exact universal finite combinatorial statement is the theorem minimum_diagonal_ear in the supporting Lean file; its distances are abstract rational comparisons, so it avoids any numerical approximation of real ellipse distances.

**A short enough diagonal for n>=9.** Let P_s be the ellipse perimeter. Since s<=3, P_s<=P_3. Pair t with t+pi/2 in the speed integral and write x=(cos 2t)/2, so the two normalized speeds are sqrt(1+x),sqrt(1-x). For |x|<=1/2,

    (sqrt(1+x)+sqrt(1-x))/2 <= 1-x²/8.

Indeed the left side squared is (1+sqrt(1-x²))/2 <= 1-x²/4, using sqrt(1-y)<=1-y/2, while the right side is positive and its square is 1-x²/4+x^4/64. Averaging over a full period gives mean x²=1/8, so P_3<=2pi sqrt(2)*(63/64). The elementary strict bound pi<22/7 yields

    P_s < 99sqrt(2)/16 < 81sqrt(3)/16 = (9/2)rho,

where the second strict inequality is the exact integer comparison 99²*2=19602<19683=81²*3.

Each skip chord length is at most the sum of its two consecutive ellipse-arc lengths; summing all n skip chords counts the perimeter twice. Thus some skip chord has length <=2P_s/n<rho for n>=9. The global shortest diagonal has length d<rho as well, so the previous two lemmas give a strict ear. Indeed the shortest diagonal itself is a skip chord, so any minimum skip chord achieves that global minimum. Repeated deletion by the same heap procedure reduces the actual insertion problem to at most eight sites. If the ellipse is nonuniversal, start with a nonadmitting set and delete any metric ear while possible: deleting an ear cannot turn a nonadmitting set into an admitting one (reverse insertion would contradict it). Thus some subconfiguration of 5--8 sites has no metric ear. Conversely any such no-ear set is a counterexample by the source equivalence. For universal proof one must handle all these small configurations (lex ties or, stronger, strict ears). QED.

## 3. Additional algebraic separation useful for the remaining small configurations

For 1<=s<=3, let A=(sqrt(s)u,v), u,v>=0, u²+v²=1, and T=(sqrt(s),0) the nearer major-axis tip. Every C=(sqrt(s)x,-y) on the lower half satisfies |AC|>=|AT|. It suffices to take x>=0 by reflection in the vertical axis (the horizontal difference only decreases); y>=0, x²+y²=1. The difference of squared lengths is

    2su(1-x)+2vy-(s-1)y².

Since u+v>=1, the first two terms are at least min(2s(1-x),2y). Each of these is >=(s-1)y²: 2s(1-x)>= (s-1)(1-x²) because 2s>=(s-1)(1+x), and 2y>=(s-1)y² because 0<=y<=1, s-1<=2. This proves the claim. For C in the open lower half, equality is possible only at s=3 with A and C the opposite minor tips (x=0,y=1). At y=0 equality occurs for the nearer major tip itself, and also the other major tip if A is on the minor axis. Reflection supplies all other half/near-tip choices. This separates genuine opposite-half competitors from closer same-half points toward the nearer major tip. On each fixed upper or lower semicircle the distances from a site are strictly increasing in either direction until that semicircle's endpoint (differentiate the squared distance, or split at the minor tip where coordinates switch monotonicity; on the straddling subcase the major-axis term dominates the possible opposite minor-axis term since s>=1).

This is a new supporting constraint, not a proof of the five--eight-site cases. Finite floating optimization at r²=3 found no strict no-ear example but approached repeated-site degeneracies; no numerical evidence is used as a proof. The independent sharpness ACCEPT above concerns A32's exact manuscript only. My new finite reduction is author-level until independently reviewed; neither it nor the separate full classification is counted as another original solution.
