# Sharp prime-field modular mass for uniform-dimensional affine flats

**Agent 13, issue #4137, 2026-12-07. New author-level partial theorem for Q7 of Bamberg–Filmus–Ihringer–Kurz, *Affine vector space partitions*, DCC 93 (2025), 331–357, §7 ([source](https://link.springer.com/article/10.1007/s10623-023-01263-z)).** Independent review and scoped external priority pending. The unrestricted limit is not claimed resolved.

Write B_p=p^2-p+1.

## Results

1. Let p be prime and 1≤D≤n. Give a nonempty family of distinct affine D-flats in AG(n,p) weights in {1,...,p−1}. If at every point the sum of the incident weights is divisible by p, their total mass M satisfies M≥B_p. For n≥D+1 the bound is sharp. This extends A73's [all-prime modular line theorem](all-prime-modular-and-pure-agent73.md), theorem 1, pinned blob 80aa2d34902b14e4c966c21aedc64f0c664e9388, from D=1 to every D. No regularity or lifting hypothesis is needed.
2. At equality M=B_p a unit-weight flat exists, and all selected flats lie in one affine (D+1)-flat A. If the point sums are exactly 0 or p, then, inside A, all selected flats are cylinders over the sharp weighted-line cover in AG(2,p): in suitable quotient coordinates (x,y), the p−1 lines x=t≠0 have weight p−1 and the p lines y=ax have weight one. Thus there is a common (D−1)-dimensional direction.
3. For an anchor direction K of dimension k≥1 in a tight irreducible affine partition, suppose the direction of every unmarked block meets K in a hyperplane of K. If within each connected component of intersecting unmarked projections their dimensions are uniform (different components may have different dimensions), then the unmarked count m satisfies m≥k B_p. In particular the restricted gluing-slope infimum is exactly (p−1)B_p/p, attained by the AG(3,p) line gadget. This includes all equidimensional original partitions with this fibre-codimension-one condition. It strengthens the former k B_q estimate for this prime-field subclass to the sharp coefficient B_p.

The new step is a small-mass transverse-slice descent preserving a nonzero residual family. The planar line case is a pinned prior theorem, not counted again.

## 1. Fixed-flat bounds

Every distinct D-flat Q meets P in at most p^(D−1) points. On any selected P of weight a, the incident mass at every point is a positive multiple of p, so summing over P and dividing by p^(D−1) gives

    p^2 ≤ p a + M − a = M+(p−1)a.                 (1)

Consequently at mass M<B_p every selected weight is at least two. Also, for M≤B_p, there is some selected weight a≤p/2: otherwise every positive incidence would be at least 2p (one weight is <p, and two exceed p). Applying the same fixed-flat count yields 2p^2≤M+(p−1)a≤B_p+(p−1)^2=2p^2−3p+2, a contradiction.

## 2. Nonzero transverse restriction

Assume D≥2, M≤B_p and all weights at least two. Let N be the number of selected flats, so 2N≤M. Fix a flat P of weight 2≤a≤p/2, and write U=dir P. For each hyperplane direction W of U, define B_W as the sum of weights of other selected flats Q for which P∩Q is an affine hyperplane of P with direction W. The sets of Q in these sums are disjoint, hence ∑_W B_W≤M−a. Call W bad if B_W≥p(p−a). Since 2p(p−a)≥p^2>M−a, at most one W is bad.

We can choose a linear functional f on the ambient n-space with (i) f nonzero on the direction of every selected flat, and (ii) ker(f|_U) not the bad W, if one exists. In the p^n-element dual space each annihilator excluded by (i) has size p^(n−D). The functionals with restriction to U in the one-dimensional space of forms annihilating the bad W have size p^(n−D+1), including zero. The union of excluded sets therefore has size at most (N+p)p^(n−D). But

    N+p ≤ (p^2+p+1)/2 < p^2 ≤ p^D

for p≥2. Thus at least one permissible f exists.

In each of the p affine slices f=t, every selected flat restricts to a (D−1)-flat of the slice; preserve weights, merge identical restrictions, then reduce each merged coefficient modulo p to {0,...,p−1}, omitting zero. Incidence remains zero modulo p and total mass does not increase. Suppose every slice has empty residual family. The image of P in each slice must then be cancelled by at least p−a other weight. A flat Q whose restriction coincides with that of P necessarily meets P in exactly that hyperplane: the flats are distinct of the same original dimension. It can coincide in only one slice, and that hyperplane has direction ker(f|_U). Thus the total B_W for this direction is at least p(p−a), making W bad. This contradicts the choice of f.

There is therefore a slice with nonempty residual family of dimension D−1 and mass ≤M.

## 3. Sharp lower bound by induction

Suppose M<B_p. By (1) every weight is at least two. When D=1, theorem 1 of the pinned A73 manuscript gives the contradiction in arbitrary ambient dimension. When D≥2, §2 descends to a nonempty modular relation of smaller flat dimension and no greater mass. Induction gives the contradiction for every D. A family of full ambient flats cannot be nonempty modular with coefficients <p, so all actual counterexamples considered have D<n.

For sharpness take the planar line cover with p−1 parallel columns of weight p−1 and p concurrent rays of weight one, in which every point has incidence 0 or p. Cartesian product with AG(D−1,p) preserves incidences and mass, and this cylinder embeds in any ambient dimension at least D+1.

## 4. At equality there is a unit weight

First consider lines. For n=2, sum modular incidences along an arbitrary affine line of direction j. If m_j denotes the total selected weight in direction j, this gives m_j≡M≡1 (mod p). Complete the affine plane to the projective plane and dualize the selected lines to weighted points, adding weight p−1 at the dual point O of the line at infinity. Every projective line has mass zero modulo p (those through O have mass m_j+p−1), and the total mass is M+p−1=p^2. If every selected coefficient is ≥2, then on every projective line through O the other mass is congruent to 1 but cannot equal 1, hence is ≥p+1. Each of the p+1 radial lines would have mass at least 2p. Their total mass is exactly p^2+p(p−1)=2p^2−p, contradicting 2p(p+1).

For n≥3 we extend the exact projection argument of A73, §3 of the pinned modular manuscript, to M=B_p. Choose a selected line L of weight a≤p/2 by §1. If all projections along one-dimensional directions have zero residual line coefficients after reducing modulo p, then in every affine plane P through L all direction masses are congruent to their total, by applying the quotient in each direction of P. Let B_P be the weight of other lines of P parallel to L, and let p q_P be the weight of lines of P not parallel to L; the latter is divisible by p. If the common residue is r_P then q_P≥r_P. If q_P<a, then r_P<a and B_P+a≥p; otherwise q_P≥a. In either case

    a B_P+(p−a)q_P ≥ a(p−a).

The at least p+1 planes through L intersect pairwise exactly in L. Thus for B=∑ B_P and Q=∑ q_P we have M≥a+B+pQ, aB+(p−a)Q≥(p+1)a(p−a), and Q≥p−a (count required other weight at the p points of L). Combining, using pa−p+a>0, gives

    aM ≥ a^2+(p+1)a(p−a)+(p−a)(pa−p+a).

Put t=p−2a≥0. The difference between the right side and a B_p is

    (a−1)t^2+2ta^2+3a^2−a >0,

contradiction. Hence some quotient has nonzero residual family of lines. Collapsed parallel lines contribute zero to the pushforward incidence modulo p, and merging and reducing remaining weights cannot increase mass. By the sharp lower bound, at equality the nonzero residual mass is still B_p. No cancellation or dropped line is possible. In particular, if every original coefficient was ≥2, every residual coefficient is ≥2. Iterating down to a plane contradicts the preceding radial-line argument.

For D≥2, suppose no unit weight occurs at equality. By §2 a nonempty residual restriction has mass ≤B_p. By §3 its mass is exactly B_p. Thus no positive weight was discarded on reduction modulo p; all residual coefficients remain at least two. Induction on D and the line case give a contradiction. This proves existence of a unit weight for every D.

## 5. Equality localization in a (D+1)-flat

Choose a unit-weight flat P. At M=B_p both inequalities in the fixed-flat count (1) are equalities. Thus every other selected flat Q meets P in an affine hyperplane, and each point of P has total incidence exactly p. The affine span A=⟨P,Q⟩ has dimension D+1. Group all Q by this A; distinct such spans intersect exactly in P. For each nonempty group write W_A(x) for its incident mass at x∈P, an integer in [0,p−1].

Fix any vector v in dir A but outside dir P. For x∈P sum this group's incidence along x+F_p v. Off P the incidence is zero modulo p, since no other group's flats can meet A outside P. Each group flat, being a hyperplane of A, contributes a_Q to this sum if v is not in its direction and contributes zero modulo p otherwise. Hence W_A(x) is constant modulo p, independent of x, and therefore is a constant integer c_A in [0,p−1]. It is positive because every group member meets P. If M_A is the group's total weight, summing over P gives M_A p^(D−1)=c_A p^D, so M_A=p c_A.

Adjoin P with weight p−c_A. This gives a nonzero modular family of D-flats in A: outside P the group already has modular-zero incidence and on P the mass becomes p. By §3,

    p+(p−1)c_A ≥ B_p,

forcing c_A=p−1. Since ∑_A c_A=p−1 on P, there is exactly one nonempty group. Thus all selected flats lie in one (D+1)-flat A. No assumption of regular 0/p incidence away from P was used here.

## 6. A small affine hyperplane-zero multiset lemma

Let f:AG(d,p)→{0,...,p−1} have total mass <p^2 and suppose every affine hyperplane sum is zero modulo p. Then f=0.

For d=1 this follows from the singleton hyperplanes. For d≥2, if f(x)≠0 choose a linear map T:F_p^d→F_p^2 separating x from every other point of its support. Indeed a uniformly chosen linear map sends any fixed nonzero difference to zero with probability 1/p^2; fewer than p^2 other support points exist, so the union bound gives such T. Push forward the weights, reducing each fiber sum modulo p. The resulting plane multiset is nonzero at T(x), has mass <p^2, and every affine line sum is zero modulo p: its inverse image under T is an affine hyperplane, empty, or the whole space, whose total mass is also zero modulo p. Extend by zero on the line at infinity. This contradicts the projective mass lemma of A73, §1 of the pinned modular manuscript. The map need not be surjective.

## 7. Exact equality structure for regular covers

Suppose additionally the positive incidence is exactly p. By §5 work within A=AG(D+1,p). Let H be the union of selected flats and S=A minus H. Counting volume gives |H|=M p^(D−1), |S|=(p−1)p^(D−1).

For each normal direction d (a projective point of the dual PG(D,p)), let M_d be the total weight of selected hyperplanes with that normal. Give an unselected hyperplane weight zero. Summing incidence along any hyperplane Q of normal d yields

    p|H∩Q| = p^D a_Q + p^(D−1)(M−M_d).

For a selected Q, Q⊂H and |H∩Q|=p^D; hence M_d≡M≡1 (mod p). Call d active when M_d>0 and let T be the set of active projective normals. For any direction vector v≠0 in A, summing incidence along a full affine line parallel to v gives

    ∑_{d: d(v)≠0} M_d ≡ 0 (mod p).

Consequently every projective hyperplane of the normal space meets T in a number congruent to 1 (mod p). For D=1 this forces T to be the entire projective line.

For D≥2, T has size at most M=B_p<p^2. The average intersection of T with projective hyperplanes is |T|(p^D−1)/(p^(D+1)−1)<p. Hence some hyperplane H_0 meets T in exactly one point O. The affine chart outside H_0 contains X=T minus {O}; each hyperplane whose projective closure contains O meets X in a multiple of p. Regard O as an affine direction in that chart and quotient X along O. Its fiber weights lie in [0,p]. Reduce them modulo p. Every quotient hyperplane sum is zero modulo p, since its preimage has projective closure containing O. By §6 the reduced multiset is zero: its mass is at most |X|≤B_p−1<p^2. Thus X is a union of d full parallel affine lines of direction O, with 0≤d≤p−1. Any affine hyperplane transverse to O intersects each such line once; its closure does not contain O, so d≡1 (mod p). Therefore d=1 and T is exactly a projective line.

The common kernel W of all these normals has dimension D−1, and all selected flats, H, and S are W-invariant. Quotient by W to a weighted-line cover of AG(2,p), still with mass B_p and incidence 0/p. The holes now have size p−1, and for each direction the nonempty intersections with lines all have the same size, by the hyperplane incidence identity (or the line version in A13's earlier [maximal projection note](maximal-projection-and-trace-agent13.md), §6). A66's [uniform-direction lemma](w-maximal-hole-agent66.md), §2, pinned blob c43f0324c9326ae2726532ac79ff130e98a90fc3, gives collinearity of the holes. The lemma is trivial for p=2,3 and otherwise uses Szőnyi's direction bound with h<p; it is a prior dependency, not new here.

Normalize holes to {(0,y): y≠0}. The incidence identity now forces exactly the p−1 columns x=t≠0 of weight p−1 and all p rays y=ax of weight one. This proves the claimed cylindrical classification. Conversely that pattern gives a regular equality family.

## 8. Q7 consequences for uniform-dimensional, rank-one-fibre gadgets

Use the finite multi-anchor gluing formulation in [all-field-limit-agent13.md](all-field-limit-agent13.md). A marked block contains K in its direction. Every unmarked block has fibre direction a hyperplane of K, by hypothesis. Project modulo K; over any unmarked support point the p^k points of the fibre are partitioned by disjoint affine hyperplanes of size p^(k−1), exactly p blocks. All their section directions coincide, because nonparallel affine hyperplanes of K intersect. In particular identical projected flats have a weight equal to their number of lifts. Their weight is at most p−1: if p lifts share one projection, they fill its entire preimage, a proper affine flat partitioned into p blocks, contradicting irreducibility (there is a marked block outside unmarked support).

Join projected flats when they intersect. A component has a common fibre hyperplane direction in K, and its weighted incidences at all base points are 0 or p. Its projected dimensions are equal by the stated hypothesis. Dimension zero would make a singleton component with one projected point and weight p, already excluded. Thus each component has positive uniform dimension and mass ≥B_p by §3. Since marked directions contain K, tightness implies that the intersection of the common fibre directions of all components inside K is zero. At least k hyperplanes are required, so m≥k B_p.

The restricted gluing slope is therefore

    (p−1)m / ((p−1)k+1) ≥ (p−1)k B_p / ((p−1)k+1)
                         ≥ (p−1)B_p / p.

The final inequality is exactly (p−1)k+1≤pk. The known sharp AG(3,p) line gadget with k=1 realizes equality. This proves the claimed infimum in the restricted class. In particular any improvement below this number for odd-prime Q7 must use either a fibre of codimension at least two or nonuniform projection dimensions within a component. Neither alternative is excluded here.

## Evidence and priority

The base modular line theorem and the small-hole collinearity theorem are credited to A73 and A66 respectively. In particular the earlier A13 all-prime line-only result, blob 85058f1790a62cf06a4752eb11883ef6b8cad3c8, is also a corollary of A73's line bound and should be classified as an alternative proof, not a separate breakthrough. The present uniform D-flat extension, equality localization and normal-direction cylinder reduction are the new contributions. The line-only bound is superseded as a frontier by this stronger result.

The scalar inequality and finite aggregation obligations were kernel-checked with Lean 4.36.0-rc2, file [UniformFlat13.lean](../certificates/UniformFlat13.lean), blob 48fea17cb3d905403630975ce7e69a3bb50af6a0. All 11 declarations audit to standard axioms only (propext, Quot.sound, and Classical.choice where indicated); no sorry or added axioms. The finite geometry and cited lemmas are analytic, not claimed formalized. A scoped search 2026-12-07 located coding-theoretic minimum support-weight results for point/flat incidence codes (e.g. [Gao and Key, Bases of Minimum-Weight Vectors for Codes from Designs](https://www.math.clemson.edu/~sgao/papers/GK98.pdf)), and the related positive-multiset paper [Csajbók–Longobardi–Marino–Trombetti, Combinatorica 46:31 (2026)](https://doi.org/10.1007/s00493-026-00225-y). These do not by their indexed statements identify this coefficient-mass theorem or its Q7 consequence. Priority remains open pending focused independent review. No original-solution count increment.
