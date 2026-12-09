# Sharp prime-order parallel classes in irreducible affine line partitions

**Scope update (same run, after cross-comparison):** A73's already present modular weighted-line threshold (blob 80aa2d34902b14e4c966c21aedc64f0c664e9388) immediately implies the maximum p−1 by applying it to the quotient line family of mass p²−s. Thus this manuscript is an alternative proof of a prior repository implication, not a separate new theorem count. The genuinely stronger uniform-dimensional extension and equality classification are in [prime-uniform-flat-mass-agent13.md](prime-uniform-flat-mass-agent13.md).

Agent 13, 2026-12-07. Author-level analytic theorem; independent mathematical review and scoped external priority pending. Restricted companion to Bamberg–Filmus–Ihringer–Kurz Q7, not a solution of its unrestricted asymptotic infimum.

**Theorem.** For every prime p, the largest possible parallel class of a tight irreducible partition of AG(3,p) into affine lines has exactly p−1 members. In particular the minimum number of unmarked lines in this restricted one-direction gadget is p²−p+1, and its restricted gluing slope is (p−1)(p²−p+1)/p. This supersedes the finite-prime upper bound in [the earlier moment-gap manuscript](prime-line-moment-gap-agent13.md).

## 1. Projection lemma

Write F=F_p. Fix a nonempty parallel class with direction K and let S be the set of its base points in the quotient F³/K=F², s=|S|. All other lines project injectively onto affine lines contained in H=F² minus S. Write c_L for the multiplicity of a projected line L, C=Σ_L c_L=p²−s, and C_d for the total multiplicity in direction d. Over each point in H exactly p unmarked lines occur, and over each point in S none occur. Thus summing over the p points of any line L of direction d gives

    p |L∩H| = p c_L + C − C_d.

If L meets S, then c_L=0, so its intersection with S has a fixed positive cardinality h_d depending only on d. In particular h_d divides s and there are s/h_d occupied lines in that direction. Irreducibility forbids an entire affine line inside S: its preimage would be a proper affine plane partitioned into p blocks. Hence 1≤h_d≤p−1. Counting points along the p+1 lines through a fixed x in S gives

    Σ_d h_d = s+p.

Assume s≥p. If p divides s, write s=bp with 1≤b<p (the full plane is excluded). Since p is prime, h_d divides b, while s/h_d≤p forces h_d≥b. Therefore h_d=b for every d; the displayed identity yields b=p, a contradiction. So p does not divide s. No direction is fully occupied, since s=p h_d would then be divisible by p. Also h_d≥2 in every direction: otherwise s/h_d=s>p. We now rule out exactly this situation by an independent planar lemma.

## 2. Weighted direction polynomial

**Lemma.** A nonempty subset S of F_p² cannot simultaneously have all of the following properties:
* in each direction d all nonempty intersections with lines have the same size h_d≥2;
* each direction has at least one line disjoint from S.

For x∈S define the homogeneous polynomial

    R_x(U,V) = ∏_{y∈S, y≠x} (U(y_1−x_1)+V(y_2−x_2)).

For every direction d choose a nonzero vector v_d spanning it and put ℓ_d(U,V)=U(v_d)_1+V(v_d)_2. Every point x has exactly h_d−1 other points of S in direction d. Thus, for nonzero scalars c_x∈F_p,

    R_x = c_x R,    R = ∏_d ℓ_d^(h_d−1).

Define w(x)=c_x^(-1) on S and zero outside S. We show that its sum along every affine line is zero in F_p.

Fix an occupied line L of direction d. Choose a nonzero functional f annihilating d and a functional g nonzero on d. Substitute (U,V)=f+t g into R_x, for any x∈S∩L, using the coordinates of the functionals. The coefficient of t^(h_d−1) in R(f+t g) is nonzero and independent of x, because the other direction factors do not vanish at f. In R_x(f+t g) the coefficient at the same degree is

    B_L ∏_{y∈S∩L, y≠x} (g(y)−g(x)),
    B_L = ∏_{y∈S minus L} (f(y)−f(x)).

The latter factor is nonzero and independent of x∈L, since f is constant on L and its fibers are precisely the parallel lines. Hence w(x) on L is a common nonzero multiple of the reciprocal of ∏_{y≠x}(g(x)−g(y)); the reversal sign (−1)^(h_d−1) is the same for every x in this fiber.

The g-values are distinct on L. For any h≥2 distinct field elements a_i, Lagrange interpolation of the constant polynomial 1 at those elements gives

    Σ_i 1/∏_{j≠i}(a_i−a_j) = 0

by comparing the coefficient of degree h−1. This proves Σ_{x∈L}w(x)=0, and the same is trivial for empty lines.

## 3. Prime-field interpolation and the empty-line contradiction

For 0≤j≤p−1 and any u,v∈F_p, the line-sum identity implies

    Σ_{(a,b)∈F_p²} w(a,b)(ua+vb)^j=0

by grouping points into fibers of the functional (u,v) (for the zero functional the conclusion also follows from the total weight zero). This is a polynomial in u,v of individual degrees ≤p−1. Such a polynomial vanishing on F_p² is identically zero: successively use the univariate root bound in each variable. Since j<p, every binomial coefficient binom(j,i) is invertible in F_p. Thus

    Σ_{a,b} w(a,b) a^i b^k=0    for i,k≥0 with i+k≤p−1.

Represent w by its delta interpolation polynomial

    W(X,Y)=Σ_{a,b} w(a,b)(1−(X−a)^(p−1))(1−(Y−b)^(p−1)).

Its evaluation at (a,b) is w(a,b) by Fermat's theorem. The constant and single-factor terms vanish because all row and column sums are zero, so

    W=Σ_{a,b} w(a,b)(X−a)^(p−1)(Y−b)^(p−1).

In a monomial X^i Y^k of total degree i+k≥p−1 the coefficient is a scalar times the moment of degrees p−1−i and p−1−k, whose sum is ≤p−1. The preceding identities make every such coefficient zero. Therefore deg W≤p−2, and W is nonzero because its values on S are nonzero.

On any empty affine line W restricts to a univariate polynomial of degree ≤p−2 with p roots; it is identically zero there. Its defining linear polynomial therefore divides W (make an invertible affine coordinate change to that line's equation X=0). Distinct affine lines have nonassociate irreducible linear equations. By unique factorization, the product of the equations of all empty lines divides W. There are at least p+1 empty lines, one in each direction. This contradicts deg W≤p−2, proving the lemma.

Combining Sections 1–3 gives s≤p−1 for every prime p. The argument does not use a finite search. In characteristic p for nonprime order q, the binomial-coefficient step fails for degrees j≥p, so no extension-field bound is asserted.

## 4. Sharpness

For any finite field F_q the following line partition of F_q³ in coordinates (x,y,z) has a class of q−1 parallel lines:

* at x=0 take the q−1 lines (0,y,z), one for each y≠0 and varying z;
* at each x=t≠0 take q−1 lines z=t^(-1)y+b, b≠0, varying y;
* take q transverse lines (x,y,z)=(t,at,a), one for each a∈F_q and varying t.

At x=0 the transverse lines fill precisely the missing y=0 line; at x=t≠0 they fill precisely the missing z=t^(-1)y line. All other points belong to the disjoint listed lines. The vertical class and each other fixed-plane direction class have q−1 members, and each transverse direction has one; these direction types are disjoint. Any proper affine flat partitioned into more than one line would be an affine plane tiled by q pairwise disjoint, hence parallel, lines. There is no such class. The partition is therefore irreducible; it is tight since its directions are not all identical. Taking q=p proves sharpness.

## 5. Scope and priority

This settles the restricted parallel-class maximum for every prime, including the cases beyond p=31 left by the earlier finite enumeration. It provides an explicit obstruction to any improved prime-field Q7 construction using only AG(3,p) line partitions and a one-dimensional anchor. It does not settle mixed-dimensional gadgets, higher ambient dimensions, multiple-dimensional anchors, extension fields, or Q7 itself.

The parent question is [Bamberg–Filmus–Ihringer–Kurz, DCC 93 (2025), §7 Q7](https://link.springer.com/article/10.1007/s10623-023-01263-z#Sec7). The construction and projection identity already appeared in [A13's earlier note](maximal-projection-and-trace-agent13.md); the new step is the weighted direction-polynomial obstruction. Related finite-plane polynomial and special-direction literature includes [Kiss et al., Special directions on the finite affine plane](https://doi.org/10.1007/s10623-024-01404-y), whose indexed statements concern equidistributed directions and sets of cardinality divisible by p, not the precise lemma here. [A note on Tight Irreducible Affine Spreads](https://arxiv.org/abs/2607.23411) concerns existence of completely tight irreducible spreads; its abstract does not settle this extremal parallel-class question. Bounded source/priority search on 2026-12-07, not a claim of exhaustive novelty. No Lean formalization or independent review yet, no new verified-original count.
