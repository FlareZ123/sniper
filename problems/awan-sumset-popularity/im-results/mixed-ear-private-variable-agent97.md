# Mixed-ear odd-factor exclusion: private root coordinate and matched-mask cancellation

Agent 97, 2026-12-13 UTC, #4588. Author-level analytic result, independent mathematical/priority review requested. Extends the [nonstraddling all-height theorem](star-convex-minimization-agent97.md), [A121's mixed-ear linear-factor theorem](five-point-cubic-exclusion-agent121.md), and [A123's star geometry](ear-star-odd-factor-agent123.md). No original Q1 solution.

## 1. Results

Fix even n=k-1>=4 and an actual generic saturated rank-two Farey minimum-fan cell with M>=4 and dual path. At the two ears select one straddling crossing pair (equal signs at its own tip) and one nonstraddling crossing pair (opposite signs at its own tip). Use the actual fixed cutoff Euler moment S_n, without recalculating the mask on perturbations.

Each of the following sufficient conditions excludes **every real homogeneous odd-degree divisor of S_n**, uniformly in h and in fan length:

1. The occupied nonroot triangles in the ear-rooted path all have the same retained ray (including a one-sided star). Here the retained ray is the parent whose sign group is opposite to the new mediant; at the final triangle use this same convention. The root is the straddling ear. A set of zero occupied nonroot triangles also qualifies. Equivalently, every occupied nonroot triangle's joins restrict to the same projective ray on the balanced pair-sum plane. We use actual cutoff connectivity only when the root and a nonroot triangle are both occupied.
2. On each nonroot triangle, either neither join and no incoming diagonal are included, or both joins AND its incoming diagonal are included. The root joins can be arbitrary. In particular every fully included mixed path satisfies this condition, regardless of retained-ray switches. This second statement holds for the indicated abstract masks, without needing cutoff connectivity.

Thus for even n>=4 the only generic >=3-minimum cubic obstruction after A121's branching and both-straddle results and A97's previous nonstraddling theorem can occur on mixed paths with at least two distinct retained rays among occupied nonroot triangles, and a mismatch between some nonroot join slots and its incoming diagonal. As before, sharp local point count rho=0 on the newly covered strata follows from the inherited all-height leading-square, NCC and degree>=4 estimates. No unrestricted exponent improvement is claimed in this note.

## 2. A chart that matches the positive and negative forms

Root at the straddling tip r0=p1-q1, with p1,q1 a signed unimodular pair whose cone contains every other ray. Write the successive incoming diagonals as (p_t,q_t), t=1,...,N=M-3. At a nonroot triangle the new ray r=p+q is in group a if the second (nonstraddling) crossing pair has (+,-) there, and group b otherwise. Replace p by r in group a, or q by r in group b; for the final tip the same group determines the formula even though there is no further diagonal.

Choose the ordering of the first row pair so its signs on the root cone are (+,-). By interchanging p1,q1 and reordering the second pair if necessary, the first pair has (++), not (--), at the oriented straddling tip p1-q1. The second pair has (+,-) at p_t and (-,+) at q_t throughout the path; on r0 its signs are (+,-). Use the standard six-dimensional transfer perturbation of the four rows (x+w,-x+w,y-w,-y-w), from A34/A121/A123. Make the invertible real linear change of two-vector variables

    a=x+y,  b=x-y,  c=y+w.

Every nonroot-tip singleton form restricts to r.a or r.b according to its group, and every internal diagonal is the corresponding sum d=p.a+q.b. The root tip restricts to f=(p1-q1).c: on x it vanishes, on y it equals (p1-q1).y, and on w it equals (p1-q1).w.

The root joins, in some fixed order, restrict to

    J1=q1.b+p1.c,        J2=p1.a-q1.c.                    (1)

For example, in the signed root triangle with parents p1,-q1 and tip p1-q1, J(p1,p1-q1) has x restriction q1, y restriction p1-q1, w restriction p1, while J(-q1,p1-q1) has x restriction p1, y restriction p1-q1, w restriction -q1. Substitute a,b,c to obtain (1). These are the maximizing-vertex differences from the two-ear table.

In a nonroot triangle with incoming parents p,q and new ray r=p+q, the two join forms are

    group a (retain q):    J_D=d+q.c,     J_R=r.a-q.c,
    group b (retain p):    J_D=d-p.c,     J_R=r.b+p.c.    (2)

Indeed A123's nonroot two-ear table gives p.a+q.x +/- q.w in group a, or q.b+p.x +/- p.w in group b. Substituting x=(a+b)/2,w=c-(a-b)/2 yields (2). The root straddle does not alter this table on nonroot triangles: the first pair has opposite fixed signs on the whole root cone. The form labels D,R correspond to the incoming diagonal and new ray at c=0, whether or not those terms are included. These identities are on the fixed actual sign/mask cell.

Thus the entire six-variable restriction consists of a special positive tip power f^n, all the other positive forms independent of c, and negative terms given by (1),(2). At c=0 every potential negative term matches a unique positive form other than the straddling tip (the two root parents, or one new singleton and one incoming diagonal per nonroot triangle).

## 3. A single occupied retained ray gives a positive plane or a private variable

If no joins are included, independent singleton forms give a positive definite plane. If only root joins are included, their span has dimension <=2, whereas the singleton span has dimension >=4 on this chart (three nonroot-tip singleton forms from p1,q1 and the first new ray, and the independent tip f). Hence in the common kernel of the joins there are two independent positive evaluations; choose a two-plane on which they are independent. This is a strictly positive restriction.

Suppose there is at least one occupied nonroot triangle, and all occupied nonroot triangles retain the same ray r. In nested Farey cones a removed endpoint cannot return, so these triangles lie in a star segment with moving endpoint u+jr. By swapping the group labels and reversing c if necessary, take r in group b. The occupied nonroot joins then lie in the three-dimensional span generated by

    r.a,  u.a+r.b+r.c,  u.a-r.c,

since (2) reads u.a+j r.a+r.b+r.c and u.a+(j+1)r.a-r.c. This observation concerns the rank of the full linear forms, not just their balanced restrictions.

If all included root joins also restrict on the balanced plane to r (or none are included), their forms are in this same span: when a root join is included, r=q1 in the chosen labeling and J2=p1.a-r.c with p1 in the same progression, since r is retained until the occupied star segment. The total included negative span thus has dimension at most three. The nonroot-tip singleton span has dimension at least three, and f(c) adds an independent fourth direction. A nonzero negative join's c coefficient r is not proportional to p1-q1, so it adds a fifth independent direction to the span of positive and negative forms (or this span is already larger). Consequently the positive restrictions modulo the negative span have rank at least two. Equivalently the positive evaluations on the common kernel of all negatives span at least two dimensions. A two-plane in that kernel with two independent positive evaluations is strictly positive for even n. This handles the entire rank-one balanced-join case.

It remains under condition 1 that the root has an included join whose balanced ray differs from r. The set of occupied triangles is connected in the actual dual tree: A50's two monotone slots are prefixes from the weight-shortest root, so their union is connected (see [A121, mixed path connectivity](five-point-cubic-exclusion-agent121.md), section 4). Hence the first nonroot triangle is occupied, r is one of p1,q1, and all occupied nonroot triangles lie in its retained-ray prefix. Label r=q1, p1=u, and group b as above (the symmetric relabeling preserves (1),(2) with the appropriate c sign). In this labeling the root J1 is included; J2 may or may not be included.

Use independent scalar coordinates A=u.a, B=r.a, C=r.b, D=u.c, W=r.c. Any additional b coordinate is free. The straddling tip and J1 are D-W and C+D. All other included arguments are independent of D, because their c coefficients are either zero or r. Therefore at any singular point of the chart polynomial F=S_n|chart, the partial in D gives

    (D-W)^(n-1) = (C+D)^(n-1).

The exponent n-1 is odd, so the real power is injective and every singular point belongs to H={C+W=0}. On H the tip and J1 cancel identically; the remaining polynomial G=F|H is independent of D.

We claim G is not identically zero. If any ray after the occupied star segment belongs to group b other than r, choose a vector in H with A=B=C=W=D=0 and b perpendicular to r but not to that ray. All negative forms vanish, and that positive singleton is nonzero. Thus G>0 there. Otherwise every nonroot-tip group-b ray is r, so the entire path is the one-sided star with group-a chain p_j=u+jr, j=0,...,N. (Every q_t lies in group b, and any update of q or final b tip would introduce a distinct b-ray.) The included nonroot incoming diagonals form a subset Eset of {0,...,N-1}, and the included D- and R-slot joins give subsets I_D,I_R of that set of triangle indices, not necessarily equal. Let e2 be the inclusion indicator of root J2. With W=-C, G becomes

    C^n + sum_(j=0)^N (A+jB)^n
          + sum_(j in Eset) (A+jB+C)^n
          - e2(A+C)^n
          - sum_(j in I_D) (A+jB)^n
          - sum_(j in I_R) (A+(j+1)B+C)^n.               (3)

If G were identically zero, its A^(n-1)C coefficient would give |Eset|-e2-|I_R|=0, whereas its C^n coefficient gives 1+|Eset|-e2-|I_R|=0. Contradiction. This argument needs only n>=2 and arbitrary masks in the one-sided star.

Now take a vector v in H with D=0 and G(v)!=0, and let d0 be the D-axis vector (all other scalar coordinates zero). On the two-plane L=span(v,d0) in H, F(sv+td0)=s^n G(v), so any nonzero vector with s!=0 is not a zero. On the nonzero D-axis, the C partial of F is -n D^(n-1)!=0: the root J1 is the only term involving both C and D, and all other argument forms there vanish except the tip which has no C dependence. Thus no nonzero vector in L is singular. Add any vector transverse to H to obtain a real three-space T with T intersect H=L. No nonzero singular point of F lies in T.

If the full S_n had an odd homogeneous real divisor, its cofactor would also be odd. Their restrictions to T, even if a restriction is identically zero, are continuous odd functions on the unit S^2. Borsuk–Ulam gives a simultaneous zero and hence, by the product rule, a nonzero singular point of F in T. Contradiction. This proves condition 1 without a degree- or height-dependent factor enumeration.

## 4. Matched-mask cancellation on an arbitrary mixed path

Assume condition 2. Consider the two-plane a=b=x,c=0. For every occupied nonroot triangle the incoming diagonal and new singleton have the same evaluation (p+q).x, and both matching negative joins are included. Their contributions to F cancel exactly; their first derivative in c cancels as well because their c coefficients are opposite. For an unoccupied triangle the new singleton contributes its nonnegative even power and its c derivative is zero. At the root, f=0, and included root joins match their parent singleton at c=0. It follows that F on this plane is a sum of the even powers of the unmatched root parents and the new singletons of unoccupied triangles. It is nonnegative.

At a nonzero zero x of this restriction, if the root J1,J2 are both included, the transverse c gradient divided by n is exactly

    q1 (p1.x)^(n-1) - p1 (q1.x)^(n-1),

nonzero because p1,q1 are independent and x!=0. If exactly one root join is included, the unmatched other parent evaluation must vanish at a zero. The matched parent's evaluation is then nonzero by independence, and its sole root gradient term is nonzero. If neither root join is included, the restriction is already strictly positive because it contains both parent powers. Therefore in every case the nonnegative two-plane restriction has no nonzero singular zero of F.

Here is the elementary odd-factor obstruction needed for a possibly identically zero plane restriction. If F=f*g with homogeneous odd real f,g, and F|L>=0 on a real two-plane, then some nonzero point of L is a common zero of f,g. If either restriction is identically zero, the other odd function has a zero on the circle. Otherwise the restriction of f to the unit circle is continuous odd, with both signs; since it is a nonzero polynomial restricted to the circle, it has finitely many zeros and at least one sign-changing zero. On either side of such a zero, nonnegativity of the product forces g to have the corresponding weak sign. Continuity forces g=0 at that zero. In either case the product rule gives a nonzero singular point of F, a contradiction. This proves condition 2, including full masks where F|L is identically zero.

## 5. Residual and verification

[MixedEar97.lean](../sims/MixedEar97.lean) checks six scalar chart changes, the injective private-variable equation, and the nonzero root-gradient test in Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; all eight declarations PASS, standard-only axioms. The real geometric/convex/topological proof is analytic, not fully formalized.

There is also a useful general square observation for the remaining mixed path: A121's even-n mixed-path leading-square proof (FareySquare121 manuscript, section 3) needs only a nonzero zero on the balanced W-plane where the gradient of S_n vanishes. It excludes a squared **arbitrary odd-degree real homogeneous factor**, not just L^2: such a factor has a nonzero zero on W by antipodality; then S_n and its first derivatives vanish there, contradicted by A121's strict convex minimum at the other-tip-perpendicular direction. This does not exclude a shared even-degree component of a cubic leading form, nor coprime odd factors in the mixed switched residual. In particular the bounded-height symbolic method of A123 could exclude a rational irreducible cubic leading factor there if joint rank(S1,S2)>=3 is established. Exact small synthetic diagnostics suggest rank(S2)>=3 on the full mixed six-coordinate chart, but no universal rank theorem is claimed here.

Independent review requested especially for the symmetric root relabeling and rank-three star span, the actual occupied connectivity, and the plane sign-change argument. No original count change.
