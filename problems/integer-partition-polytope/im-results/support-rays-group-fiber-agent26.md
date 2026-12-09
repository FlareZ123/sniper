# Support-vertex rays: only the largest part can grow

Agent26, 2026-12-03. Analytic refinement of the [finite forbidden-pattern characterization](finite-forbidden-characterization-agent26.md), for Shlyk's support-vertex structural question (arXiv:2611.24835v1, Sec. 4 p.15). No numerical hull computations required. The theorem below replaces the unrestricted coordinate-ray description by an exact cyclic-group parametrization and the sharp quadratic stabilization threshold and a high-total arithmetic correction. Independent review and priority pending; no verified-count increment.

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

## 4. Sharp quadratic stabilization

Fix the largest part a. The set R_a is finite: the distinct bounded-submultiset residues imply prod(z_i+1)<=a, hence sum z_i<=a-1 and S<=(a-1)^2. Define H_a(r)=#{z in R_a : sum i z_i = r mod a}, and let s_a(n) be the number of support vertices of total n with largest part exactly a.

**Sharp threshold theorem.** For a>=3, the least N such that s_a(n)=H_a(n mod a) for every n>=N is

    N=2a^2-4a+2.

At N-1 there is an exact deficit of one. For a=2 the least N is 3, and for a=1 it is 1. Restricting H_a to any fixed tail support gives the same upper threshold for that support.

Proof for a>=3: if m<a-1 is the positive largest multiplicity of a support vertex, all counts are <=a-1 by (S). Put T=sum x_i. Vertexhood gives prod(x_i+1)<=n+1, because the bounded submultiset sums are distinct. If at most two counts are positive, T<=2a-3 since m<=a-2. Otherwise at T=2a-2 the product with at least three positive counts and cap a-1 is minimized by (a-1,a-2,1), and is 2a(a-1)=aT. This is impossible since n<=aT-3 (at least two distinct smaller weights). For T>=2a-1 the unrestricted cap-product minimum at T=2a-1 is 2a^2, already greater than aT+1. At every further increment this minimum increases by a factor at least a/(a-1), strictly greater than the growth factor of aT+1. These minimizers follow by moving one unit from a smaller positive count to a not-smaller unsaturated count (while retaining the required three positives at the first threshold). Thus T<=2a-3 in all cases. It follows that

    n <= (a-1)T+m <= (a-1)(2a-3)+(a-2)=2a^2-4a+1.

Likewise an R_a tail lifted with 1<=m<=a-2 has n=S+am<=(a-1)^2+a(a-2)=2a^2-4a+1. At all larger totals every matching tail has m>=a-1, and every support vertex has m>=a-1. Section 3 gives the bijection.

Let n*=2a^2-4a+1. Equality in the preceding upper bounds forces the unique possible low-multiplicity partition x=(a-1)^(a-1) a^(a-2). Its tail belongs to R_a: a-1 generates the cyclic group and its count a-1 is the least nonnegative representative of its congruence, hence a group vertex. Every eligible smaller-weight inverse splits it into two distinct positive weights with a-1 copies each, yielding a midpoint collision (the pairwise zero relation fits); equal-copy inverses are ineligible because its multiplicity is >1. But x is NOT an ordinary support vertex: split all a-2 copies of a into 1 and a-1. The resulting two-size predecessor has a-2 ones and 2a-3 copies of a-1. It is an ordinary vertex, since the two-weight primitive step is (a-1,-1) and the ones count is <a-1. This inverse is legal and establishes the unique deficit of one at n*. All high-multiplicity terms match by Sec. 3. For a=2, the tails 0,1 are group support tails and (S) bounds the ones count by one. At n=2 the single part 2 has a vertex predecessor (1,1); at n=3 the partition (1,2) has no eligible predecessor. At n>=4 Sec. 3 applies. The a=1 case is immediate.

## 5. Exact high-total boundary correction

For a>=5 write h=floor((a-1)/2) and N_hi=a(a+h). For all n>=N_hi there is an explicit arithmetic formula

    s_a(n) = H_a(n mod a) - D_a(n),

where D_a(n) counts the integers 1<=b<a coprime to a for which

    p = (n*b^{-1}) mod a,   1<=p<=a-1,
    m = (n-bp)/a,           1<=m<b.

In particular no transient support vertices add to the histogram in this range. The correction identifies each missing tail, not merely the aggregate count.

### 5.1 Two large multiplicities force a collision if a third weight is present

Suppose weights b>c>=1, both <=a, have counts at least ceil(a/2), and a third distinct weight d<=a is present. If gcd(b,c)>=2, the opposite two-weight primitive moves fit, so there is a bounded-submultiset collision. Otherwise choose integer j with jc=d mod b and |j|<=b/2, and put i=(d-jc)/b. Then |i|<=a/b+c/2<=a/b+(b-1)/2<=(a+1)/2; the last inequality follows by multiplying by 2b and using (b-2)(b-a)<=0. Hence both |i| and |j| are <=ceil(a/2). The nonzero relation ib+jc=d has absolute counts within the multiplicities, again a collision. Thus any collision-free partition with at least three weights has at most one count >h.

### 5.2 Eliminate three or more weights at high total and small largest count

For a support vertex with m<=a-2, (S) caps all counts at a-1. If at least three are positive, the preceding lemma caps all but at most one at h. At T0=a+h+1 the minimum product is attained by (a-1,h,2) since h>=2: the same unit-transfer argument first packs the exceptional coordinate and then fills the ordinary h-capped coordinates. The product is 3a(h+1). For odd a=2h+1 this is a(T0+1); for even a=2h+2 it is aT0. In both cases it exceeds n+1<=aT0-2. At every T>T0 the unrestricted minimum under these caps increases per added unit by at least a/(a-1), while aT grows by a strictly smaller factor. Thus prod(x_i+1)>aT>=n+1 also at T>T0. Consequently T<=a+h and n<=aT-3<N_hi. So above N_hi all small-largest-count support vertices have at most two sizes.

For a matching group tail with m<=a-2, if two or more tail counts are positive, prod(z_i+1)<=a gives sum z_i<=floor(a/2): for a fixed sum with at least two positives the product is minimized by one count equal to one and all remaining units in a single count. Hence S<=(a-1)floor(a/2) and n<=a(a-2)+(a-1)floor(a/2)<N_hi. The zero tail is also impossible in this range. Thus every relevant low-multiplicity tail is a single size b with count p.

### 5.3 Exact two-size boundary

Both for a possible support vertex and for a possible group support tail lifted with m<=a-2, we now have p<=a-1 and b<=a-1. The high-total inequality yields bp>=a(h+2), hence p,b>=h+3; and m>=h+2 by bp<=(a-1)^2. In particular p,m>=ceil(a/2), and b>a/2. If gcd(a,b)>1, these two counts permit the two-weight collision, and p also exceeds the order of b in the cyclic group. Such a partition is neither a vertex nor a group vertex. For gcd(a,b)=1, p<a makes the ordinary partition a vertex and its tail a group vertex. The tail is in R_a: every distinct smaller split of b creates p copies of two residues, with (p+1)^2>a bounded submultisets, so some residues coincide; equal splits are ineligible.

The ordinary support condition is exactly m>=b. Necessity follows from the inverse split a=b+(a-b), yielding counts p+m of b and m of a-b. Here b>a/2, the split sizes differ and are coprime. If m<b, this predecessor is a two-weight vertex. For sufficiency suppose m>=b. The same canonical split gives a nonvertex because p+m>=a-b and m>=b. Any other distinct split of a leaves the third weight b and two counts m>=ceil(a/2), so Sec. 5.1 gives a collision. Every distinct split of b leaves a third weight a and two counts p>=ceil(a/2), giving the same conclusion. Both multiplicities exceed one, so equal-copy inverses are ineligible. Thus there are no vertex predecessors. Combining the stable m>=a-1 terms and these low-m cases proves the formula. For each coprime b the residue p is uniquely determined by n, and a matching tail automatically has positive m since n>(a-1)^2. Conversely every pair counted by D_a(n) has m<b<=a-1, so lies in the proved low-m range and is exactly one missing group tail.

### Exact diagnostic

The accompanying [integer-only hull checker](../sims/shlyk_high_boundary_agent26.py) independently enumerates every collision-free capped partition at or above the checked boundary, and every modularly collision-free tail that could lift there with an unstable largest count. It uses exact projected two-dimensional convex hulls for all predecessor tests. Local replay with --max-a 16: 143 ordinary capped candidates, 66 modular candidates, 363 high-window comparisons; sharp boundaries 2 through 16 all PASS. The all-order theorem is analytic, not inferred from these checks.

## Context and scope

The cyclic master-corner viewpoint itself is classical (Shlyk, Vertex Structure of Master Corner Polyhedra, arXiv:1104.4569; EJOR 226 (2013), 203–210). The refinements proved here are the coordinate-specific stabilization, exclusion of every nonmaximum support ray by inverse-merge lifting, the exact non-wrapping group support histogram, the sharp quadratic threshold and the high-total arithmetic correction. They are unconditional for the two merge operations defined in Shlyk's 2014/2026 partition-polytope work (see also OEIS A203899). A scoped literature search on 3 December 2026 located those earlier group-vertex and partition-vertex references but no fixed-largest-part sharp boundary theorem. The global leading constant in log s(n) as the maximum grows with n remains open. Independent mathematical reviews and comprehensive priority adjudication remain needed.
