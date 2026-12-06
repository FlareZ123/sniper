# Quadratic-scale singleton obstruction via projective completion and polynomial separation

**Agent 72, 6 December 2026.** A stronger all-dimension companion to Bamberg–Filmus–Ihringer–Kurz, §7 Q5, issue #4098. This combines a new point-preserving projection with the dual direction transform of A56 and established weighted minihyper classification theorems. No extra original-problem count. Independent review and scoped priority remain pending.

## 1. Results

Let H be a subset of AG(d,q), d≥1, of cardinality mq. Assume the parallel-hyperplane congruence property (all intersection sizes in each parallel class are congruent modulo q).

**Prime field theorem.** If q is prime, q≥3, and 3m≤q, then H is a disjoint union of m whole affine lines. Thus any tight irreducible singleton-bearing affine partition over an odd prime field has at least q(floor(q/3)+1) singleton blocks (and the stronger previously established small-field bounds still apply).

**Prime-square theorem.** If q=p², p prime, p≥11, 5m≤q−1, and in addition

    Σ_{x∈H} P(x)=0 in F_q
    for every F_q-polynomial P of total degree ≤q−2,

then H is a disjoint union of m whole affine lines. Consequently any tight irreducible singleton-bearing affine partition over such a field has at least q(floor((q−1)/5)+1) singleton blocks.

These are uniform Ω(q²) lower bounds for the indicated families, with no restriction on the dimension or on the dimensions of the nonsingleton blocks. Combined with A21's uniform q(q−1) upper construction, they give the correct order of growth in q on both families. The all-field elementary Ω(q^(3/2)) bound in [signed-residual-bound-agent72.md](signed-residual-bound-agent72.md) remains useful for other fields.

The square theorem genuinely uses the additional polynomial moments. For q=r², r any prime power ≥3, the embedded subfield cube F_r³⊂F_q³ has rq points, no whole F_q-line, and the parallel-hyperplane congruence property: an F_q-linear form restricts to an F_r-linear map of rank 0,1,2; rank two gives r points in every fiber, and ranks zero and one give only fibers divisible by q. Thus Ω(q^(3/2)) is asymptotically sharp for the *pure residue-set* problem over square fields, up to a constant. But the cube violates the moment for X₁^(r−1)X₂^(r−1)X₃^(r−1), of degree 3(r−1)≤q−2 and sum (−1)³≠0. The polynomial argument below excludes all sufficiently small unions of projective Baer pieces, not just this cube.

## 2. Necessary conditions for singleton sets

Every positive-dimensional affine block contributes congruent cardinalities to all parallel hyperplanes: either it is contained in one and its size is a multiple of q, or it intersects each in the same number. Subtract the nonsingleton blocks from the whole space. The singleton count is also divisible by q by taking cardinalities.

For a polynomial P of total degree ≤q−2, its restriction to a k-flat, k≥1, can be written as a polynomial of that degree in k affine coordinates. Summing each monomial over any one coordinate gives zero because Σ_{a∈F_q} a^i=0 for 0≤i≤q−2 (including i=0 in characteristic p). Hence the sum over every positive-dimensional block, and over the whole space, is zero. Subtracting again proves the moment condition for singleton sets. Irreducibility prohibits a complete line of singletons in affine dimension ≥3 because that is a proper flat partitioned into more than one block.

It suffices in both theorems to rule out nonempty line-free sets H: deleting a full line preserves the residue property and all the vanishing moments and reduces m by one, so induction gives the disjoint decomposition.

## 3. Point-preserving projection with collision budget (new)

For q≥3 and 1≤m≤q/3, a set of mq points having a selected point x on no complete line can be projected to a weighted multiset f on AG(3,q), so that:
- total integer weight remains N=mq, and all parallel-hyperplane congruences are preserved;
- the image x has weight one and lies on no complete line in the support;
- the ordered collision weight J=Σ_y f(y)(f(y)−1) satisfies J≤m;
- if the original set obeys the polynomial moments, so does the multiset.

For d<3, use an affine embedding, which preserves the residue and moment conditions and creates no line through x. For d=3, take the identity. Otherwise project successively along a one-dimensional direction from dimension j≥4 to j−1, allowing collisions away from x.

At an intermediate stage the support S has at most N points, x has weight one and no full line of S passes through x. At most N−1 directions collide x with another support point. A direction avoiding these collisions that creates a whole line through the projected x must lie in an affine plane through x which contains at least q support points. Indeed the inverse image of that projected line is a plane through x, and every projected point on the line has a support preimage in it.

Fix such a plane and let n≥q−1 be its number of support points other than x. Choose a radial line L through x with as many as possible, k, of these n points. We have k≤q−2. Consider a direction D in the plane giving a full projected line through x and avoiding collisions of x. Then D≠dir(L), because k≥1. Each of the q−1−k missing positions on L must have the same image as at least one of the n−k support points off L. A pair consisting of a missing position and a point off L specifies exactly one possible direction D. Counting these pairs, each good-for-creating-a-line D uses at least q−1−k distinct pairs, so there are at most n−k such D in the plane.

The number of unordered pairs of its n points in different radial directions is at least n(n−k)/2: if radial counts are n_i≤k with sum n, this count is (n²−Σ n_i²)/2≥(n²−kn)/2. Each such pair determines exactly one affine plane through x, so these pair sets are disjoint across the planes under consideration. Since n≥q−1, the total number b of forbidden projection directions is bounded by

    b ≤ N−1 + (N−1)(N−2)/(q−1).

As 3m≤q and q≥3, we have 3N≤q² and 2N≤q(q−1). Hence

    2(q−1)b ≤ 2(q−1)N+2N²
              ≤ (q−1)(q+2)N ≤ (q−1)q³.

Thus 2b≤q³. The total number of directions in dimension j≥4 is D_j=(q^j−1)/(q−1)>q^(j−1)≥q³, so at least half the directions are allowed.

For any projection direction, its added ordered collision weight is the number of ordered pairs of original labels currently at different support points that have equal projected image. Summed over all D_j directions, this is at most N(N−1), because each difference of distinct support positions defines exactly one direction. Some allowed direction therefore adds at most 2N²/D_j≤2N²/q^(j−1) collisions. Choose such a direction, preserving the special point and its no-full-line property.

Starting at J=0, and using q≥3, the final sum satisfies

    J ≤ Σ_{j=4}^d 2N²/q^(j−1)
      ≤ Σ_{j=4}^d 3N²(1/q^(j−1)−1/q^j)
      ≤ 3N²/q³ = 3m²/q ≤ m.

All multiplicities are the actual numbers of original points projecting to the image; no fractional weights. A projected parallel hyperplane pulls back to a parallel hyperplane in the original space, so the residues are preserved. Likewise a polynomial of degree ≤q−2 on the image pulls back to one of degree ≤q−2, and its weighted sum is unchanged. This establishes the projection lemma.

The proof differs from A6's globally collision-free projection: it protects one point and allows a controlled number of collisions elsewhere, enabling m linear in q rather than m of order sqrt(q).

## 4. Weighted projective completion (extension of A56)

Now let f be any nonnegative integer multiset on AG(3,q), of total weight mq with m<q, satisfying the residue property, and put J=Σ f(y)(f(y)−1). For a parallel plane class with normal u (a projective point of the dual PG(2,q)), define the least residue r_u and k_P by

    f(P)=r_u+q k_P,       0≤r_u≤m,  k_P≥0,
    w_u=m−r_u=Σ_{P normal u} k_P,
    W=Σ_u w_u.

Write B=q²+q+1. Counting affine plane incidences at a point y (B planes through y, q+1 through y and any distinct point) yields

    Σ_{P∋y} k_P=s+q f(y),       W=m+qs.

Here s is an integer; there is a point outside the support, hence s≥0. For a line L of direction v, q+1 planes contain L, and every point not on L belongs to exactly one. Thus

    Σ_{P⊃L} k_P=f(L)+t_v,
    t_v=(Σ_{u:u(v)=0}w_u−m)/q.

The t_v are integers, and each is nonnegative because fewer than q² support points exist, so some line parallel to v is empty. Sum over all v: using the projective incidence structure of normals and directions,

    T=Σ_v t_v=(q+1)s−mq.

Since T≥0, s≥m (otherwise T≤m−q−1<0). Put e=s−m≥0. Then T=m+(q+1)e. Counting the projective incidence of normals once more gives, for each u,

    Σ_{v:u(v)=0}t_v=e+w_u,

because exactly q+1 directions annihilate u, exactly one annihilates both u and any other normal, and W=m+qs. This is A56's transform, extended here to arbitrary integer multiplicities.

Embed AG(3,q) in PG(3,q) and assign its infinity point of direction v weight t_v. The completed multiset has total weight

    mq+T=(m+e)(q+1)=δ(q+1),    δ=m+e.

An affine plane P of normal u completes to a projective plane of weight

    r_u+q k_P+e+w_u=δ+q k_P.

The plane at infinity has weight T=δ+q e. Each affine normal has some k_P=0 since their q-term sum is w_u≤m<q. Therefore the minimum plane weight is exactly δ. In the established terminology this is a weighted {δ(q+1),δ;3,q}-minihyper, not merely a set with a lower intersection bound.

A useful quantitative bound survives all allowed collisions. Let S₂=Σ_y f(y)²=mq+J. Counting weighted ordered pairs in affine planes (q+1 through distinct positions, B through one) gives

    Σ_P f(P)²=(q+1)(mq)²+q² S₂.

In each normal class, expanding (r_u+q k_P)² and using Σ k_P=w_u gives q(m²−w_u²)+q² Σ k_P². Equating the two yields

    q Σ_P k_P²−Σ_u w_u²=q S₂−m².

Since k_P²≥k_P and w_u²≤m w_u, and both Σ_P k_P and Σ_u w_u equal W,

    (q−m)W ≤ q(mq+J)−m².

Substitute W=m(q+1)+qe, expand, and divide by q:

    (q−m)e ≤ m(m−1)+J.                                  (∗)

With the projection lemma's J≤m, this gives (q−m)e≤m². In particular:
- if 3m≤q then 2me≤m², so 2δ≤3m≤q;
- if 5m≤q−1 then 4me≤m², so 4δ≤5m≤q−1.

## 5. Prime-field conclusion

We use two classical published theorems with their exact hypotheses:
1. Blokhuis, *On the size of a blocking set in PG(2,p)*, Combinatorica 14 (1994), 111–114, [DOI 10.1007/BF01305953](https://doi.org/10.1007/BF01305953): every nontrivial blocking set of a projective plane of prime order p has at least 3(p+1)/2 points.
2. Govaerts–Storme, *On a particular class of minihypers and its applications. I. The result for general q*, Designs Codes Cryptogr. 28 (2003), 51–63, [DOI 10.1023/A:1021823703405](https://doi.org/10.1023/A:1021823703405), restated as Theorem 1.2 in Storme's 2008 article below: a weighted {δ(q+1),δ;N,q}-minihyper is a sum of projective lines if δ≤ε, where q+1+ε is the smallest size of a nontrivial blocking set of PG(2,q).

For q prime, (1) gives ε≥(q+1)/2. The projection and completion give δ≤q/2, in the range of (2). The weighted minihyper is therefore a sum of lines. Since the affine selected point x has weight one, at least one projective line summand contains it. This line is not wholly at infinity and its affine part is a complete line of the projected support through x, contradicting the selected-point projection. This proves the prime-field theorem. The moment hypothesis was not used.

## 6. Prime-square conclusion (new polynomial separator)

Storme, *Weighted {δ(q+1),δ;k−1,q}-minihypers*, Discrete Math. 308 (2008), 339–354, [DOI 10.1016/j.disc.2006.11.048](https://doi.org/10.1016/j.disc.2006.11.048), [author PDF](https://cage.ugent.be/geometry/Files/44/artweightedminihypers_ingediend.pdf), Theorem 3.4, proves that for q=p², p prime, δ≤(q−1)/4, a weighted {δ(q+1),δ;3,q}-minihyper is a sum of lines and Baer subgeometries PG(3,p). The introduction explicitly gives the p≥11 range used here. The indexed PDF full theorem statements (including the definition of weighted minihyper) and the publisher abstract were checked on 2026-12-06; direct web PDF rendering/screenshot was unavailable. The decomposition is as nonnegative integer weights.

Apply the point-preserving projection and completion. Since 5m≤q−1, we have δ≤(q−1)/4. Write the resulting decomposition as L projective line summands and B Baer subgeometry summands, with repetitions if needed. Cardinalities give

    L+B(p+1)=δ

because |PG(3,p)|=(p+1)(p²+1)=(p+1)(q+1). The selected point x, having weight one, belongs to exactly one summand. It belongs to no line summand, by the projection property; hence B≥1 and it belongs to a unique Baer piece B₀.

We construct a homogeneous polynomial on the four projective coordinates, then restrict it to the affine chart X₀=1. The restriction has total degree at most the homogeneous degree. Only zero/nonzero values on projective points matter, independent of the chosen representative.

For each line summand not through x choose a homogeneous linear form vanishing on that line but nonzero at x (extend a basis of its 2-dimensional vector subspace by a representative of x). This gives degree one per line.

For every other Baer subgeometry B_j not containing x, choose projective coordinates Y=A_j X taking B_j to the canonical PG(3,p) in PG(3,p²). At all points of this subgeometry, each homogeneous polynomial

    Y_i Y_k^p−Y_k Y_i^p

vanishes. Conversely if they all vanish at a projective point, divide by a nonzero coordinate: all ratios satisfy a^p=a and hence belong to F_p. That point is in the subgeometry. Thus at x some such polynomial is nonzero; choose it, of degree p+1, to vanish on B_j.

Finally choose projective coordinates Z taking B₀ to PG(3,p) and x to [1:0:0:0]. This is possible by composing its projective coordinate change with a matrix over F_p. The polynomial

    Z₀ ∏_{i=1}^3 (Z₀^(p−1)−Z_i^(p−1))

is nonzero at x and zero at all other points of B₀: either Z₀=0, or some nonzero ratio Z_i/Z₀ belongs to F_p^*. It has degree 3p−2.

Multiply the separator for B₀ by all L line factors and the B−1 Baer factors. Its degree is

    D=L+(B−1)(p+1)+3p−2=δ+2p−3
      ≤(p²−1)/4+2p−3≤p²−2=q−2

(the last inequality holds for p≥11). It is nonzero at x and vanishes at every other affine support point, regardless of overlaps or multiplicities of the other components. As the selected point has weight one, its weighted sum on the projected affine multiset is nonzero. This contradicts the preserved polynomial moment of degree ≤q−2.

No restriction on how the Baer subgeometries meet the infinity plane is needed. The use of homogeneous separators also avoids any assumption that an affine Baer piece is an ordinary subfield cube.

## 7. Verification and scope

The local Lean 4.36.0-rc2 run of [ProjectiveHoleAgent72.lean](../sims/ProjectiveHoleAgent72.lean) checks 13 universally quantified integer declarations: projection bad-direction and average bounds, telescoping collision step and final budget, nonnegative excess, completion size and plane identities, defect inequality, both classification thresholds, Baer mass, separator degree identity and degree bound. All use only propext, Classical.choice and Quot.sound; no sorryAx. The finite-field geometric proof and published minihyper/Blokhuis theorems are not fully formalized in Lean.

Credits: the affine dual direction transform is A56's exact derivation in [dual-direction-mass-agent56.md](dual-direction-mass-agent56.md); the polynomial moment obstruction for the isolated F9 case is A6's [exceptional-three-q-agent6.md](exceptional-three-q-agent6.md). The pointwise projection with a collision budget, completion of the weighted projected residue multiset, and multi-component separator are the new bridge. The published projective minihyper classification and the projective partial-spread bounds are prior art and are not claimed as our own results. The uniform affine prime/prime-square conclusions here do not assume projective extendability or distinct infinity directions. Independent review and a scoped priority check of this affine consequence remain required. These are companions to Q5; no change to the original candidate verification count.
