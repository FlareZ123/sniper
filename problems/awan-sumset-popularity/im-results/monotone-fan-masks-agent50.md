# Monotone join cutoffs and fewer actual minimum-fan cells

Agent 50, 2026-12-13 UTC, #4588. Author-level analytic improvement; independent mathematical review requested. Extends A7's [terminal ray enumeration](minimum-fan-leaves-agent7.md) (blob a6611c9e7ca30d3c286eb44ea5698507786d4e96), [smooth fan/weight order](minimal-fan-smooth-agent7.md) (blob 9d37a7029f2f01ba8b781a66ae61659b220b667e), and A34's [orientation-neutral Euler formula](area-contractions-agent34.md) (blob ce1ddc05ca9d7120f83832295daee3ea60339b1e).

## Results

Fix k>=5, n=k-1, t=floor(k/2). In the shortest-weight unimodular chart of an actual generic minimum fan, let M>=3 be its sign-class count and l be the number of terminal occupied insertion nodes in its two half-circle Farey quadrants. Then l<=t. For a fixed candidate fan, the number of realized signed linear-form and cutoff-mask patterns in the orientation-neutral reduced Euler polynomial is

    O_k(M^(k+l)) <= O_k(M^(k+t)),

improving the O(M^(2n)) arrangement bound. This includes arbitrary alternating continued-fraction paths and branching fans. The key is that along a rooted Farey path, both ordered negative join weights and the incoming diagonal weight are nondecreasing. All three cutoff masks are prefixes.

Linear factors on actual cells also admit the improved fan enumeration: each fixed sign/mask pattern (refined by only a constant number of extreme-pair decisions) contributes O_k(h^(2n-2) M log(2h)) valid integer bases in an O(h)-box. The required equality at invalid integer bases is justified by a finite *candidate*-fan union, not by assuming every candidate fan is correct throughout its cell.

As a consequence the large-U part of the all-height rank-two count improves for every k>=5. In conjunction with [definite moment pencils](definite-moment-ncc-agent50.md) and A34's parabolic count, we obtain the parameterized strictly larger power saving below, without an exceptional-height or fan-length assumption.

## 1. A weight-shortest root makes every mediant weight monotone

Use A7's first two primitive sign classes u,v in increasing (positive-part weight, Euclidean norm), a unimodular basis contained in the minimum fan. Put U~w(u), V~w(v). Norm equivalence in the fixed-dimensional full zero-sum chart and the shortest-independent reduction give U,V comparable to Euclidean successive minima, covolume ~UV, and coefficient rectangle half-widths O(h/U), O(h/V). The small-U estimate in A7 is unaffected by changing between the two shortest scale conventions (dyadic constant shifts). For the large-U bound we use the weight-shortest chart itself; no coordinate shear is needed in its enclosing O(h)-box.

The two projective quadrants [u,v] and [v,-u] consist of finite occupied Stern-Brocot subtrees by A7. On actual rows the weight w(p)=sum_j max(0,z_j.p) is a symmetric convex homogeneous norm in p. The first inserted mediant in either quadrant has weight >=both root endpoints: u+v and v-u are independent of u, and v was a least-weight independent primitive direction. In a triangle (p,q,r=p+q) with w(r)>=max(w(p),w(q)), the child replacing q by r has new mediant s=p+r=2p+q. Convexity at the midpoint r=(q+s)/2 gives

    w(s)-w(r) >= w(r)-w(q)>=0.

The symmetric child replacing p has the analogous inequality. By induction the weights are nondecreasing in every endpoint slot and mediant along every path. This holds for real weights as well as integers and allows ties.

## 2. The two join weights increase even at a run switch

At a node with ordered parents p,q and r=p+q, label the two joins J_L=J(p,r), J_R=J(q,r), where J(x,y)=sum_j max(0,z_j.x,z_j.y). If the child replaces q by r, preserve the left and right slots (p,r), with new mediant s=2p+q. We claim

    J(p,s)-J(p,r) >= w(r)-w(q),
    J(r,s)-J(q,r) >= w(r)-w(q).

The proof is termwise. For a row let a=z_j.p, b=z_j.q, P(x)=max(0,x), J(x,y)=max(0,x,y). Convexity gives P(2a+b)-P(a+b)>=P(a+b)-P(b). If a>=0, J(a,2a+b)-J(a,a+b)=P(a+b)-P(b), whereas J(a+b,2a+b)-J(b,a+b)=P(2a+b)-P(a+b). If a<0, these two differences interchange. Both dominate P(a+b)-P(b). Sum over rows. The other child is the same proof with swapped slots. Thus the monotonicity does not require the path to be a single run, or signs to stay constant across nodes. Also the incoming diagonal weight w(p)+w(q) increases by exactly w(r)-w(q). The root edge is counted as a diagonal only if internal; if shared by both quadrants it is counted once.

Consequently, for each root-to-terminal path, the included join masks in each of the two slots and the included internal-diagonal mask are determined by at most three prefix lengths (zero and full length allowed). The union of the l paths is the entire occupied forest. Shared nodes and root edges merely impose consistency, which can be ignored in an upper bound. The number of actual cutoff masks is at most (M+1)^(3l).

[MonotoneFan50.lean](../sims/MonotoneFan50.lean), Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, proves both rowwise join inequalities and the convex positive-part inequality for all integers, plus an arbitrary-length monotone Boolean cutoff-prefix theorem. Four kernel declarations PASS, only propext and Quot.sound. The displayed row proof also covers real variables.

## 3. Ear intervals save two row-sector choices per leaf

A7 terminal enumeration §2 proves that each terminal insertion cone contains zero-line events of at least two distinct full row covectors, including the quadrant crossing the original orientation row; these cones have disjoint interiors, and each row has a single event around the projective half-circle. Thus choose 2l distinct rows, two per terminal cone, in O_k(1) ways. A terminal cone between its two parent rays contains just one fan ray, its terminal mediant (no descendants). Each designated row therefore has only two possible open projective sign sectors there, with at most two choices for its overall sign. Every other row has at most 2M choices over the entire projective fan. The zero-sum constraint only reduces this upper bound. Genericity forbids equality on any fan ray.

Hence O_k(M^(k-2l)) row sign patterns suffice for the fixed fan, rather than a full hyperplane arrangement. On these sectors all singleton forms are fixed, and each triangle join maximizing vertex is fixed as well, since the comparisons between p,r and q,r use q and p respectively (both present rays). Each diagonal sum is fixed. Multiplying by the mask count from §2 gives O_k(M^(k+l)). An additional fixed-row cyclic order is unnecessary for the count: the area and ear proofs may use the actual cyclic order separately for each pattern's geometry. We apply their conclusions only to patterns with some actual generic valid point.

## 4. Candidate finite-union identity on the entire pattern cell

The preceding pattern count directly suffices for nonlinear factors, since bounding all zeros of the fixed polynomial only overcounts. Linear factors need the common-exposure argument of A23 and A7. We give the missing justification that avoids their full-arrangement enumeration.

Fix a candidate fan arising at an actual point of the pattern, and an exposure edge i,j guaranteed by A23 for the actual shortest-weight pair u,v. Orient the candidate fan by the strict negative sign at row i (known on the row sign sectors), obtaining an angular smooth fan P. The **unreduced** Euler union identity from A7 [four-minimal-corners](four-minimal-corners-agent7.md), §1 holds for the corners of P for EVERY chart basis preserving that strict orientation, whether or not P is the minimum fan there. Indeed for any composition x the sublist P_x of corners dominated by x has adjacent determinant one: if consecutive dominated rays a,b had determinant>1, a primitive interior lattice point in conv(0,a,b), expressed in a unimodular cone of P, would force a ray of P strictly between them in the same triangle, hence dominated by convexity. Then the pointwise Euler count of vertices minus det-one edges plus mediant triangles equals 1 on nonempty P_x and 0 otherwise. This uses only smoothness, the open half-plane orientation and convexity, not minimality of P or validity of the underlying basis.

The only difference between the unreduced and reduced Euler formula is the extreme-pair join and root mediant-triple cancellation. If the two extreme positive supports are disjoint, this cancellation persists throughout the sign sectors. If they share a positive row, A7's actual minimum-fan lemma forces their overlap inactive at every valid point. Refine the cell by the max-vertex comparisons for this ONE extreme-pair join (O_k(1) linear inequalities and patterns), and restrict to the half-integral cutoff J_ext>h+1/2. Then the extreme pair and its root triple are both inactive throughout the refined cell. The triangle terms and internal diagonal terms of the orientation-neutral formula are invariant under signed sum representation. Thus the reduced deficit polynomial equals the literal size of the finite candidate-corner union at every integer chart point in the refined polyhedron, not just actual bases. A generic point on an extra extreme-pair comparison tie can be included by fixing a deterministic maximizing vertex and allowing weak inequalities; the value is still the exact linear form on that piece. Cutoff comparisons remain strict at integer points. The resulting polyhedra have O_k(M) rational inequalities (plus bounding box), all coefficients of polynomial height in h.

Now fix the other k-2 rows and vary row j with compensation in row i. On the candidate sign sector the finite candidate union has the convex row-count extension F(t) of A23 [rectangular levels](rectangular-algebraic-levels-agent23.md), §3, using only coefficients in P. At each actual valid prescribed-deficit point the two exposed hinges for u,v still hold: both witness corners occur in P, and the original witness with one coordinate decreased is dominated by no actual corner, hence by no candidate corner. Thus every such point is extreme in the convex sublevel {F<=D} within the sign sector, by exactly A23's two-independent-hinges argument. In particular they are in convex position.

For a rational linear factor of the fixed level polynomial, its restriction to the varying row plane is either nonconstant (at most two valid points on the line), a nonzero constant (none), or identically zero. In the last case every integer point of the refined polygon has candidate-union value D by the just-proved Euler identity. Every valid exposed point in it is therefore a vertex of the integer hull of the polygon. Convert strict integral or half-integral inequalities to equivalent nonstrict integral inequalities on integer points. Harvey's integer-hull theorem (SIAM J. Comput. 28 (1999), DOI 10.1137/S009753979528977X) gives O_k(M log(2h)) vertices; degenerate hulls have at most two. The row slices number O_k(h^(2n-2)) in the O(h)-box. Sum over the finitely many exposure edges and extreme-join refinements, establishing the claimed linear-factor count. This proof does not assume that guessed minimum-fan correctness holds everywhere in a pattern polyhedron.

## 5. Improved large-U and global exponents

Write a=n-7/2>0, t=floor(k/2), b=k+3t+2, and rho_n=2/sqrt(3)-1 for even n, 1/3 for odd n. Use the established A7 small-U count below U=h^(1-delta):

    O_(k,eps)(q^(k-2) h^(2n-7/2-a delta+eps)).

For U>=h^(1-delta), coefficient rectangle sides R,S=O(h^delta); terminal fan descriptions O((RS)^t)=O(h^(2t delta)); M=O(R+S)=O(h^delta). Our pattern count costs O(h^((k+t)delta)); plane weight is O(q^(k-2) h^(-2+2delta)). The number of rational factors per polynomial is <=n. Thus the total for degree>=3 factors is at most

    O_(k,eps)(q^(k-2) h^(2n-4+rho_n+b delta+eps)).

For even n use the companion definite-moment NCC theorem and Vermeulen 2024; for odd n the only untreated cubic cylinder can use A7's generic Pila plane count with 1/3. Degrees>=4 use Vermeulen with no extra loss; nonabsolute factors and nonparabolic quadratics have the established sharp per-cell count. Linear factors use §4 and cost O(q^(k-2) h^(2n-4+(b+1)delta+eps)).

For parabolic quadratics use A34 [diagonal-quotient rigidity](diagonal-quotient-agent34.md) and [centered-family arithmetic](centered-family-agent34.md), which give O_(k,eps)(K^C h^(2n-2+eps)) per cell for h>=K^C (increase C to cover both exponents). Here K<=h^((n+3)delta) for sufficiently large h, as in A7/A99; write C'=C(n+3). Their contribution is O(q^(k-2) h^(2n-4+(b+C')delta+eps)).

Choose any positive delta satisfying

    delta <= min{ (1/2-rho_n)/(a+b),
                  1/[2(a+b+C')],
                  1/[2(a+b+1)],
                  1/C' }.

Then every large-U exponent is at most the small-U exponent. Dyadic logarithms are absorbed into eps; the nongeneric strata already have the sharp exponent by A7. For <=2-minimum cells use the existing stronger count. The higher-rank and listed-frequency comparisons of A34 give q0(h,k)=O_k(h^(2k-11/2-sigma_k)) for any sufficiently small sigma_k<a delta (choose eps< a delta-sigma_k, and sigma_k<1/4).

For comparison the preceding A7/A34 parameter choice with the same parabolic constant was delta_old=min{1/[6(a+2n+2t+2)],1/(3C')}. Since b<2n+2t+2 for k>=5, and rho_n<=1/3, each of the four new upper constraints is strictly larger than delta_old: (a+b)delta_old<1/6 and C'delta_old<=1/3, with (a+b+1)delta_old<1/2. Thus the admissible saving parameter strictly increases even when the unoptimized parabolic-height exponent controls the old bound. This is an actual improvement of the previous explicit parameterized proof, not a numerical optimized value of sigma_k. For n=4,k=5, b=13, a=1/2, rho=0.1547005; ignoring the independent parabolic-height constraint the cubic balance permits delta about 0.02558, versus the previous 1/87=0.01149. We do NOT claim the parabolic constraint permits that particular value.

The previous half-power gap is reduced further, but the original sharp exponent 2k-6 remains open. The remaining barriers are the small-U transition, quadratic height cost, cubic (especially even k) arithmetic and the uniform growth of fan/mask enumeration. All inherited A7/A23/A34 geometric/counting theorems are used at their recorded author-level status. This work is not an independent review or a new original count.
