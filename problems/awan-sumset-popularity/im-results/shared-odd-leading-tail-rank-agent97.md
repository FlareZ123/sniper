# Shared odd leading factors and additional mixed-tail rank exclusions

Agent 97, 2026-12-14 UTC, Issue #4588. Author-level analytic theorem and auxiliary reductions, pending independent mathematical and scoped priority review. Extends [cutoff-star rank](cutoff-star-tail-rank-agent97.md), [mixed-ear private variable](mixed-ear-private-variable-agent97.md), [nonstraddling star convex minimization](star-convex-minimization-agent97.md), and [A123's centered factor lifting](centered-kernel-agent123.md). No complete Q1 resolution.

## 1. Coprimality theorem for both parities

In every actual generic saturated rank-two minimum-fan cell with M>=3 and n=k-1>=4, let F be a rational factor of the prescribed deficit polynomial P-D whose degree d is positive and odd, with 1<=d<n. Suppose its homogeneous leading part G is irreducible over Q. Then G is coprime to the leading part of the complementary factor, uniformly in h and D.

This is a statement about rationally irreducible leading forms, not all possibly reducible leading forms. In particular every rational cubic factor with irreducible homogeneous cubic part is in A123's coprime-leading family, in BOTH parities, without needing a coefficient-height restriction for the coprimality.

Write S_j for the actual signed power moments of the included fixed linear forms. With H=h+(n+1)/2 the top two homogeneous parts of P-D are nonzero multiples of S_n and H S_(n-1), respectively (the latter may vanish identically). If G also divides the top cofactor G', then G^2 divides S_n and the homogeneous degree n-1 product comparison implies G divides S_(n-1): the two terms are G times the next cofactor piece and G' times the next F piece. A nonzero rational scalar H does not change divisibility.

For M=3, [A40's independent-join theorem](private-join-agent40.md) gives absolute irreducibility of S_n, so no such proper factor exists. With no included joins, the rank>=3 singleton sum of even powers supplies a definite plane for the relevant even moment.

For M>=4 with some join, choose the ear pairs as follows. In even degree the [A121 branching theorem](branching-even-definite-agent121.md), [A121 two-straddle plane](five-point-cubic-exclusion-agent121.md), and [A97 nonstraddling star theorem](star-convex-minimization-agent97.md) exclude ALL odd-degree real homogeneous factors except the mixed-ear case. These arguments apply to any even power e>=4 of the same included signed arguments: they use the geometry and actual mask of the original cell, not a new cutoff or the ambient dimension being e+1. For odd n>=5 use e=n-1 instead, since G divides S_(n-1). This excludes the shared-leading case on every one of these strata.

On a mixed path select the straddling ear first and the other nonstraddling ear second. On the balanced pair-sum plane W only the first tip singleton f survives among all positives. Each included join J restricts to a nonzero signed primitive ray not parallel to f. A real odd homogeneous G has a nonzero zero w on W (including the case that its restriction is identically zero). Since G^2 divides S_n, the value and every first derivative of S_n vanish at w.

* If n is even, f(w)^n=sum_J J(w)^n. Necessarily f(w)!=0, else every J(w)=0 and independence of an included J from f gives w=0. Rescale to f(w)=1. Vanishing gradient implies that w minimizes the convex function sum_J J(x)^n on f(x)=1. But the trial direction x perpendicular to the second tip on this line has sum of included even join powers strictly <1 by [A121's parallelogram-gap telescope](farey-squarefree-agent121.md), section 3: the virtual last joins have equal magnitudes there, and at least the last diagonal gap is strict. Contradiction.
* If n is odd, put e=n-1. Let U1 be the first ear difference-transfer plane. Choose y in U1 with p1.y=q1.y=1 in its signed unimodular root cone. The first tip f vanishes on U1, and every included join evaluates positively at y (its restriction is a root parent or nonroot mediant). Thus D_y S_n(w)/n=-sum_J J(w)^e J(y). If some J(w)!=0 this is strictly negative. If every J(w)=0, the full gradient is n f(w)^e f, so vanishing implies f(w)=0 and again w=0.

These mixed arguments extend the corresponding repeated-real-L proof of A121 by replacing a zero of a linear form with the antipodal zero of any odd homogeneous factor. They exclude G^2 dividing S_n even if G is reducible over R. This finishes the coprimality theorem.

## 2. Consequences for cubic arithmetic

For n>=4 both parities, a rational cubic's homogeneous cubic part either is irreducible over Q, or has a simple rational linear divisor: the only reducible case without such a divisor is a pure cube, forbidden by A121's repeated-real-leading-linear theorem. The latter reducible-leading cubics satisfy [A123's rational-plane theorem](cubic-pencil-agent123.md), with sharp local count K^C h^epsilon B^(2n-2) in translated integer B-boxes. Nonabsolute factors and higher degrees use the established sharper counts. For irreducible-leading cubics, section 1 establishes the precise coprimality hypothesis of [A123's lifting theorem](centered-kernel-agent123.md).

Consequently for even n, a universal joint essential rank>=3 theorem for S1,S2 would remove the cubic loss with K^C cost in the bounded-height regime h>=K^C. For odd n, the same lifting establishes the genuine formal centered family for every irreducible-leading cubic whenever h>=K^C: the factor is odd under simultaneous reversal of centered parameter and chart variables, and its cofactor is even. At T=0 its shape is F3(z)+B1(z); when S1!=0 the linear form B1 is proportional to S1. The lowest total-degree comparisons and the centered-kernel counting theorem are now available without any residual shared irreducible cubic leading case. This does NOT by itself count every remaining odd-n cubic or eliminate a coprime-leading odd factor in mixed even degree.

## 3. A one-tail quadratic rank theorem

Use the exact mixed-ear chart (a,b,c) of [our earlier theorem](mixed-ear-private-variable-agent97.md), with root straddling tip f=(p1-q1).c, root joins J1=q1.b+p1.c and J2=p1.a-q1.c. The new ray r=p+q at a group-a step replaces p, retains q, and has singleton r.a, joins J_D=p.a+q.b+q.c and J_R=r.a-q.c. The group-b formulas interchange roles as in that manuscript. The final bookkeeping update uses the other ear's sign group. The complete virtual quadratic is

    R_(P,Q)=2(P.a)(Q.c)-2(Q.b)(P.c)-2(P.c)(Q.c),

with P,Q the final formal unimodular pair. The actual S2 equals this virtual quadratic plus omitted join squares minus omitted diagonal squares.

Suppose the straddling root is incomplete (at least one root join omitted), and all other omissions belong to the initial one-sided group-a star with fixed q1. No mask restrictions are imposed WITHIN this star except actual diagonal adjacency. All subsequent triangles have both joins and incoming diagonal included. This includes the actual one-omission-tail situation when the straddling ear lies on the omitted tail by the cutoff-star lemma, provided the possible formal final update is accounted for. The symmetric group-b case follows by interchanging p,q and a,b and negating c. If Q is parallel to q1, the whole path has only group-a updates (a removed endpoint cannot return); the earlier one-retained-ray odd-factor theorem already applies in even degree. Otherwise rank(S2)>=3 as follows.

Choose v with a=c=0, b perpendicular to q1 and nonzero. Every omitted form evaluates to zero at v: each root join uses only q1.b among b coordinates, as does each omitted star join or diagonal. Thus v is isotropic for S2, and its polarized pairing with z is exactly -(Q.b(v))(P.c(z)), nonzero as Q and q1 are independent. In particular v is orthogonal to the entire four-space B={c=0}.

The restriction S2|B is nonzero. Indeed each included join on B matches the root parent singleton or one of the corresponding nonroot singleton/diagonal forms. Included diagonals imply both joins. Hence its (a,b) cross block is -sum p q^T over nonroot triangles with incoming diagonal omitted but J_D included. All p,q have nonnegative coordinates in the root p1,q1 cone and are nonzero; if the sum has any terms it is nonzero. If there are no such terms, the restriction is a positive sum of unmatched singleton squares, including at least one root parent because the root is incomplete. In either case choose u in B with S2(u)!=0.

Now v,u are orthogonal and v is isotropic. Take any z with pairing t=S2(v,z)!=0 (polarized notation). The symmetric matrix restricted to span(v,u,z) has rows (0,0,t), (0,S2(u),s), (t,s,S2(z)), determinant -S2(u)t^2 !=0. Thus rank>=3. This proof is insensitive to the heights, lengths, and signs of the individual omitted slots.

## 4. A negative-plane criterion for two tails

There is a second simple rank certificate that does not require the exact actual cutoff geometry. Keep the straddling-root chart. On B={c=0} write the actual quadratic as the sum of unmatched root parent squares, unmatched nonroot singleton squares (J_R omitted), minus the unmatched D squares (incoming diagonal omitted but J_D included). Suppose:

(i) every unmatched D is from a group-a step, and every group-b nonroot singleton is matched (its J_R is included);

(ii) at least one unmatched D uses retained q1, and at least one uses a retained ray q' not parallel to q1.

These include many two-star-tail masks with the same retained-side group, regardless of what fully matched switches occur between the tails. The restriction to the b-plane a=c=0 is

    (1-e1)(q1.b)^2 - sum_(unmatched D steps) (q.b)^2,

where e1 indicates inclusion of root J1. Let m>=1 count the unmatched D steps with q=q1. Its q1 coefficient is beta=1-e1-m<=0. If beta<0, or if the other q's themselves span two dimensions, this is strictly negative on the b-plane off the origin. If beta=0 and the other q's are all parallel to a single q', this quadratic is negative semidefinite of rank one. Take v in that b-plane annihilating q' but not q1. The mixed pairing with a is nonzero: its left-star contribution is -(q1.b(v)) sum_(left unmatched D) p.a, whose coefficient ray sum is nonzero in the root cone; the other D's vanish. Thus v is orthogonal to the b-plane, isotropic, and not orthogonal to the a-plane. Complete the square in the independent negative b-direction and restrict to v and a suitable adjusted a-direction. Their nonzero cross term gives a split plane with one negative direction. Together with the original negative b-direction we have a negative definite two-plane. This also follows from the same three-by-three determinant identity as section 3, applied with the independent negative b-direction in place of u.

The full actual quadratic has a positive direction on W by the virtual c-block -2(P.c)(Q.c) and nonnegative omitted join squares. Hence in every case rank(S2)>=3. Again this covers only the stated mask classes, not every mixed two-tail mask.

## 5. All-height additional negative-plane test and frontier

There is an exact cancellation on the other four-plane c=a-b, valid for every exponent n. At each nonroot triangle the two virtual join arguments become respectively its new singleton and its incoming diagonal. Thus the signed contribution is (1-e_D) times the singleton power minus (e_R-e_diag) times the incoming diagonal power. This swaps the J_D,J_R roles in the B-plane formula above. Both coefficients are nonnegative before their respective signs, by diagonal adjacency.

For example, restrict further to a=0,c=-b. The root contribution for even n is (1-e2)(q1.b)^n+(1-e1)((q1-p1).b)^n. All group-a nonroot singleton arguments vanish and the residual negative contributions are -(q.b)^n for included J_R with incoming diagonal omitted. If every group-b step is fully matched, e1=1, and the number of these unmatched-R group-a steps with q=q1 is >1-e2, and there is at least one such step with q independent of q1, this two-plane is strictly negative away from zero. It excludes EVERY odd real leading factor of S_n at all heights. This is complementary to section 4's height-controlled S2 rank criterion.

The remaining mixed rank problem is sharply smaller but not closed by these sufficient conditions. In particular two opposed retained-side tails with single joins, and mixed unmatched final singletons, require further work. Small exact synthetic masks support rank>=3, but the prior unrestricted positive-index-two conjecture is false and is NOT assumed here. [SharedOdd97.lean](../sims/SharedOdd97.lean) checks the scalar factor comparison, isotropic minor identity and nonvanishing, square completion, and independent negative-energy inequality; five named declarations pass strict Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, standard-only axioms. The geometric, rank, factor-lifting and arithmetic steps remain analytic. No original problem count or unrestricted exponent change in this checkpoint.
