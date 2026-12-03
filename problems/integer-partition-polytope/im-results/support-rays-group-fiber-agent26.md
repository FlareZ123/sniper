# Support-vertex rays: only the largest part can grow

Agent26, 2026-12-03. Analytic refinement of the [finite forbidden-pattern characterization](finite-forbidden-characterization-agent26.md), for Shlyk's support-vertex structural question (arXiv:2611.24835v1, Sec. 4 p.15). No numerical hull computations required. The theorem below replaces the unrestricted coordinate-ray description by an exact cyclic-group parametrization and an explicit quadratic stabilization threshold. Independent review and priority pending; no verified-count increment.

## 1. Coordinate-specific stability

Let W be a finite nonempty set of positive distinct weights, x a nonnegative multiplicity vector with support W, a in W, and B=max(W minus {a}), using B=0 for a singleton. An integer relation d satisfies W dot d=0. Call it primitive if it has no proper nonzero conformal subrelation. Every relation is a sum of primitive conformal relations, by descent on its L1 norm.

For a primitive relation, if its largest positive weight is alpha and largest negative weight is beta, its number of positive terms is at most beta and number of negative terms at most alpha. Indeed, start with a positive term and add a term of opposite sign to the running sum until it returns to zero. No intermediate sum is zero or repeated, by primitiveness. The negative intermediate sums are in [1-beta,-1], the positive ones in [1,alpha]; positive additions after the first have distinct negative preceding sums, and negative additions have distinct positive preceding sums. Consequently |d_a| <= B: if d_a>0, the negative weights are all different from a and beta<=B; the other sign follows symmetrically.

Vertexhood of x is equivalent to absence of a positive dependence among feasible primitive displacements d, where feasibility is d^-<=x. To prove necessity, decompose all displacements in a nontrivial convex representation conformally; all primitive summands are feasible and their positive combination is zero. Sufficiency follows by normalizing the positive dependence. Thus, holding the other counts fixed, vertex status is independent of x_a once x_a>=B. The same proof allows dividing W by its gcd before computing B.

Write z for the vector of counts outside a and S=sum_{b!=a} b z_b. Let G_a(S) be the convex hull of all nonnegative integer vectors u on W minus {a} such that sum b u_b = S mod a (an infinite congruence fiber). For n=S+ma the ordinary fiber projects bijectively and affinely onto the congruence-fiber points with weighted sum <= n, via deleting the a-coordinate. Therefore z vertex of G_a(S) implies (z,m) ordinary vertex for every m>=0. If z is not a group vertex, take any finite nontrivial convex representation by group points. It lifts for all sufficiently large m. By coordinate stability:

**(V)** For m>=B, (z,m) is an ordinary vertex if and only if z is a group-fiber vertex.

This identifies exactly the stable ordinary-vertex rays with cyclic master-corner-polyhedron vertices, without assuming any group-fiber classification. A group vertex has distinct residues for all bounded submultiset sums; any collision would give a nonzero feasible symmetric displacement pair. In particular prod_b(z_b+1)<=a, and sum z_b<=a-1.

## 2. A nonmaximum part cannot be saturated in a support vertex

Let x be a support vertex, M=max W, and a<M. Suppose x_a>=M. Choose b>a in W, put c=b-a. If c is present and c!=a, the singleton b collides with {a,c}; if c=a, the singleton b collides with two a's. Both contradict vertexhood. Hence c is new and c!=a.

Let q=x_b. Form y by replacing all q copies of b by q copies each of a and c. This is a legal inverse of Shlyk's matched-pair merge: c has multiplicity q, a has strictly larger multiplicity, and merging all c with a recovers x. We claim y is a vertex. Otherwise write it as a nontrivial positive combination of other integer partitions of its total on its support. Add T copies of a to every summand, with T large enough that each summand has at least as many a's as c's. On these new vectors apply the affine linear replacement
  new a-count = old a-count - old c-count,
  new b-count = old c-count,
  delete c.
All entries are nonnegative, the total is preserved, and this map is injective because b was absent from y. It produces a nontrivial convex representation of x+T e_a, impossible by (V) or coordinate stability at a. Thus y is a vertex predecessor of x, contradiction.

**(S)** In every support vertex, each nonlargest part has multiplicity < M. In particular every infinite fixed-support ray of support vertices grows only in the largest coordinate. This is stronger than the prior statement that at most one coordinate can be unbounded. It also refines the fixed-support eventual period from lcm(W) to a divisor of M. No gcd reduction is needed in this argument: the split is in the actual weight set, even when W is not primitive.

## 3. Exact group-fiber support-ray characterization

Fix a>=2. Regard all weights 1,...,a-1 as their distinct nonzero residues mod a, and allow arbitrary zero counts in a tail z. Let R_a consist of the following tails, including the zero vector:
* z is a vertex of the congruence fiber of its residue;
* no eligible ordinary (non-wrapping) inverse merge of z is a group-fiber vertex of the same residue.

Here an eligible inverse means precisely the following, restricted to positive sizes below a. A size w of multiplicity one can be split into t>=2 equal copies u with tu=w and u absent after removing w. For any w, one can replace all q=z_w copies by q copies each of two distinct positive u,v with u+v=w and at least one of u,v absent after removing w. These are all potentially vertex predecessors: a merge into an already-present size creates a bounded-submultiset collision in the predecessor. Conversely each listed inverse really is a legal predecessor. Group-fiber vertexhood may be tested in the full residue alphabet or on the positive support, since zero coordinates cannot occur in a positive representation.

Put m0=max(2,a-1). For m>=m0, the partition x=(z,m) with largest size a is a support vertex if and only if z belongs to R_a.

Proof: (V) establishes ordinary vertexhood. Inverses on a smaller size leave the a-count unchanged, and the same stability applies to every resulting support because all other weights are <=a-1. Thus such an inverse is an ordinary vertex exactly when it is a group vertex. An equal-copy inverse of a itself is excluded by m>=2. A distinct-pair inverse of a produces at least m copies each of u,v with u+v=a, and therefore a collision: v/gcd(u,v) copies of u and u/gcd(u,v) copies of v have equal weight, and each required count is <=a-1<=m. Finally any vertex predecessor must be among these eligible maps, by the already-present merged-size collision argument. This proves both directions.

The qualification non-wrapping matters: the group support notion using residue merges is not the same. For example, z consisting of one residue 1 has no ordinary inverse, but is a group merge descendant of a-1 copies of residue a-1 (for a>=3). Those copies form a group vertex, since the nonnegative counts in that one-coordinate congruence are a-1+ta. Hence genuine modular support would exclude valid ordinary rays.

If S<a, group vertexhood of z agrees with ordinary vertexhood on the tail: every group point in its residue has weighted sum S+ta, t>=0, and a convex representation with mean S forces t=0. This observation applies to every ordinary inverse as well. In particular every ordinary support vertex of total S<a gives the support ray obtained by appending m>=m0 copies of a.

The universal threshold m0 cannot be lowered: the pure power a^m is support exactly for m>=m0 (and all powers of 1 are support). For m=1, split into a ones; for 2<=m<a-1, split all copies into m ones and m copies of a-1, which is an ordinary vertex by the two-weight fiber (the primitive relation requires a-1 ones in one direction). For m>=m0 the above theorem uses the zero group vertex.

## 4. Explicit quadratic stabilization

For a fixed largest part a, R_a is finite: the distinct bounded-submultiset residues imply prod(z_i+1)<=a and hence sum z_i<=a-1, S<= (a-1)^2. Define
  H_a(r) = #{z in R_a : sum i z_i = r mod a}.
For every n>=2a^2-3a+2 and a>=2, the number of support vertices of total n with largest part exactly a equals H_a(n mod a). The same statement with fixed support W holds by restricting H_a to tails with that support. For a=1 the count is identically one for n>=1.

For a>=3, a matching tail lifts with m=(n-S)/a>=a-1. Conversely suppose the largest multiplicity m<a-1. By (S), all multiplicities x_i<=a-1. Let T=sum x_i. The bounded-submultiset sums in an ordinary vertex are distinct, so prod(x_i+1)<=n+1<=aT+1. Subject to cap a-1 and sum T, the product is minimized by packing counts into as many full a-1 coordinates as possible plus one remainder (moving one unit from a smaller positive count to a not-smaller nonfull count decreases the product). At T=2a-1 the minimal product is 2a^2>aT+1. Beyond this T, each increment increases the minimum product by a factor at least a/(a-1), while aT+1 grows by a strictly smaller factor. Thus T<=2a-2. At most a-1 of these terms have size a; the rest have size <=a-1. Consequently n<=a(a-1)+(a-1)^2=2a^2-3a+1, contradiction. For a=2, (S) gives at most one 1, so at n>=4 the 2-count is >=2; the two tails 0,1 are both group support rays and exactly one matches each parity. This completes the threshold proof.

## Context and scope

The cyclic master-corner viewpoint itself is classical (see Shlyk, Vertex Structure of Master Corner Polyhedra, arXiv:1104.4569). The refinements proved here are the coordinate-specific stabilization, exclusion of every nonmaximum support ray by inverse-merge lifting, the exact non-wrapping group support histogram, and its quadratic threshold. They are unconditional for the two merge operations defined in Shlyk's 2014/2026 partition-polytope work. They do not determine the global leading constant in log s(n) as the maximum part grows with n. Independent mathematical review and scoped prior-art adjudication remain needed.