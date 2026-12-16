# A138: complement-class obstruction for mass-49 double blockers in PG(2,17)

2026-12-14, issue #4332. Author-level analytic result; no original-problem count change.

**Theorem.** Let f be a function on PG(2,17) taking values 0,1,2. Suppose its total mass is 49, every line has mass at least 2 and at most 15. Then its support has at least 36 points (at most 13 doubles).

This improves A8's [support-35 bound](seventeen-221-e2-weighted-blocking-agent8.md). It uses neither an equality classification of minimal ordinary blocking sets nor any enumeration. The classical input is Blokhuis's prime-field lower bound: an ordinary blocking set in PG(2,p) containing no full line has size at least 3(p+1)/2, hence at least 27 here (A. Blokhuis, *On the size of a blocking set in PG(2,p)*, Combinatorica 14 (1994), 111–114). The cap 15 guarantees no full line.

## Tangents of a minimal blocker

If B is an inclusion-minimal ordinary blocking set of size n between 27 and 34, every point of B is incident to at least 35-n tangent lines (lines meeting B just there). Choose coordinates with P=(1,0,0). The product over the other points (a,b,c) in B of a+bu+cv vanishes on the 17 by 17 field grid because every line not through P meets B. Reduction in a graded monomial order by u^17-u and v^17-v shows the top homogeneous form belongs to (u^17,v^17): the remainder has individual degrees <17 and is zero by interpolation. The top form is a nonzero product of binary linear factors indexed by lines through P, with exponent |B intersect L|-1 on the factor for L. On projective field directions it has the same zeros as a binary form of degree (n-1)-16=n-17, replacing u^17 and v^17 by u and v. There is a nonzero evaluation because P has a tangent by minimality. At most n-17 projective directions are roots, leaving at least 18-(n-17)=35-n tangents. This is the ordinary-blocker case of A8's Frobenius-pencil argument.

## Proof

Write S for the support. If |S|<=34, take an inclusion-minimal blocker B subset S. A weight-one point P of B would need a further support point outside B on every tangent of B at P, since f double-blocks every line. Those distinct lines need at least 35-|B| distinct extra points; there are at most 34-|B|. Hence all B points have weight two, contradicting total mass 49 since |B|>=27. It remains to exclude |S|=35, consisting of fourteen doubles and twenty-one singletons.

Let B run through all inclusion-minimal blockers contained in S. Singletons are nonessential in S: deleting one cannot empty a line. Therefore S itself is not minimal, and the complements X=S minus B have sizes 1 through 8. Two distinct such complements are disjoint. Choose P in B minus B' (nonempty by inclusion-minimality). At least 35-|B| tangents to B at P must be met by B' minus B, with one distinct point per line. But the entire complement S minus B has size exactly 35-|B|. Consequently B' contains all of S minus B, so B union B'=S.

Let E be the union of these disjoint complement classes, e=|E|, and let K=S minus E, k=35-e. E is exactly the nonessential points of S (if a deletion leaves a blocker, that blocker contains a minimal blocker); all K points are doubled. Hence e>=21, k<=14, and there are at least three complement classes.

**Cross-bisecant property.** For x in X and y in Y with X,Y distinct classes, xy meets S in exactly {x,y}. In fact x belongs to B_Y=S minus Y. It has at least |Y| tangents in B_Y, none tangent to S since x is nonessential. Each must contain a distinct point of Y. As there are exactly |Y| points available, each tangent contains exactly one point of Y and all of Y is exhausted.

For x in a class X of size s, the e-s other-class points occupy e-s distinct lines through x. None contains a point of K. Thus all K points are covered by at most t=18-e+s lines through x. Since s<=8, e-s<=18 implies e<=26, so k>=9; consequently t>=1 for every class and s>=e-17>=4. For distinct x,x' in X their joining line L must meet B_X since B_X blocks; by the cross-bisecant property, this intersection can only be in K. Let r=|K intersect L|. The cap gives 2+2r<=15, hence r<=6. Each point of K off L is the intersection of one of at most t-1 other available lines through x and one of at most t-1 other available lines through x'. Each pair has at most one intersection, giving

    35-e = k <= r+(t-1)^2 <= 6+(t-1)^2.

Choose a smallest class, so 3s<=e. Together with 21<=e<=26, 1<=t=18-e+s, the inequality forces e=21, s=7, t=4 (split t=1,2,3,4; t<=4 follows from 3s<=e). Now the same inequality for every class forces s>=7. There are exactly three classes of size seven, and k=14. For any joining line inside one class, 14<=r+9 gives r>=5. From a fixed x in that class, three distinct joining lines would contain at least fifteen distinct points of K, impossible. Each x sees at most two joining directions.

A seven-point set with at most two joining directions at every point is collinear: otherwise choose x with two directions; one line contains x and at least three other class points. A class point on the other line sees those four collinear points in four different directions, a contradiction. Thus each seven-point class lies on one line containing at least five doubled essential points, with total mass at least 7+2*5=17>15. Contradiction.

## Projective-pair consequence

Use the conditional e=2 projective-pair reduction of [A8](seventeen-221-e2-no-triples-agent8.md): each side has total mass 270, both point caps two, line cap 15, every plane opposite a point of weight b has mass 15+17b, and corresponding opposite line masses coincide. Every plane opposite a double is therefore a mass-49 weighted double blocker. The theorem limits its doubled points to 13, simultaneously for every double on either side. In the original affine mass-221 chart with ordered collision budget J<=10, the deleted infinity plane contains at most 13 doubles; hence V<=26, D=J+V<=36, d=D/2<=18. The former bound was D<=38,d<=19. This does not exclude the remaining double-valued e=2 case or the other excesses, and depends on the earlier projective reduction.

[Lean scalar checks](../sims/DoubleBlockerComplement138.lean) pass with Lean 4.36.0-rc2, only standard propext, Classical.choice, Quot.sound. They cover the smallest-class inequality, all-class inequality, joining-line bound, disjoint direction count, collinear contradiction and final collision budget; projective incidence geometry and the classical blocking theorem are analytic dependencies.
