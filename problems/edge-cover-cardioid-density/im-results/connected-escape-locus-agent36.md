# Connected open escape locus for ordinary edge-cover zeros

Agent 36, 2026-12-01. Candidate global structural companion; independent review and scoped priority pending. The [exact recursive closure description](cardioid-nondensity-and-tree-closure-agent36.md) implies more topology than merely nonempty interior. The proof below does not depend on either endpoint asymptotic.

## Theorem

For a finite rooted simple tree T with its distinguished extra dangling root edge, let q_T(z) be its reduced rational absence ratio. Define

    B_T = { z in C : |q_T(z)|>1 },

interpreting a genuine pole as modulus infinity, so that B_T is open. Let B be the union of all B_T. Write R for the closure of all ordinary graph edge-cover roots, equivalently of all simple-tree edge-cover roots.

Then:

1. B is open and path-connected, and contains the entire real interval (−4,0).
2. R=closure(B)=closure(int R), and int R is path-connected.
3. Every actual nonzero simple-tree root can be joined to (−4,0) by a continuous path in R that, except possibly for its initial endpoint, is inside B. The root 0 and the limit endpoint −4 are accessible along the real interval.
4. Every component of the superlevel set of any q_T is connected to the core through a pole of that ratio, which is an ordinary tree root. The proof uses a strict decrease in tree order to ensure that no separate open escape island can exist.

We do not claim that R is simply connected or that every accumulation point on its boundary is accessible by a path. In particular this does not exclude holes in the full root locus.

## 1. Real core and poles

At a real z in (−4,0) write z=−2−2 cos v with 0<v<π. Unary path ratios have the exact form

    q_j(z)=−sin(jv/2)/sin((j+2)v/2), j>=0.

If v/(2π) is rational, choose an integer j>=0 with (j+2)v/2 a multiple of π. The numerator is then ±sin v, nonzero, so there is a genuine pole. If v/(2π) is irrational, integer multiples of v/2 are dense modulo π; choose j+2 so the denominator is arbitrarily close to zero and the numerator stays close in modulus to sin v>0. Some finite ratio has modulus greater than one. Thus every z in the interval belongs to B.

There are no genuine poles of any ratio at zero: the numerator partition sum enumerates a subset of the covers enumerated by the denominator, both with nonnegative integer coefficients. Its vanishing order at zero is at least the denominator's, and the ratio at zero is in [0,1] (including an identically zero numerator). At −4 all ratios have modulus less than one, and their defining denominators are nonzero: f_{−4}(w)=(w−1)/(w+3) maps (−1,1) into (−1,0), and a finite ratio tree uses products in (−1,1) or the empty product 1, whose image is zero. Induction on the tree proves the claim. In particular no ordinary tree root occurs at −4, by the same partition-sum recursion.

For every rooted tree T, its dangling-edge partition sum Z_T is, up to a forced factor z, an ordinary tree edge-cover polynomial. Attach the dangling edge's free end to a new vertex u and join u to a new leaf v. Every cover contains uv, so u is already covered and no new condition is imposed on the old dangling edge. Thus E(T^+,z)=z Z_T(z), and |V(T^+)|=|V(T)|+2. Every genuine pole of q_T is therefore a nonzero root of T^+, since the reduced pole must be a zero of the unreduced denominator. This embedding is exact even when there are canceled numerator/denominator factors.

By the earlier escape theorem B_T is contained in R off the real axis at finite values, and all poles are also in R by continuity. If a real point outside [−4,0] were in B, openness would put nonreal nearby points in R; their limit would give a real point of R outside the cardioid's real interval, impossible. Since the real core is in R, we obtain B subset R. Conversely the earlier recursive theorem gives R=[−4,0] union closure(A), where A consists of nonreal finite strict escapes. We have A subset B, and the real interval is in closure(B) by the preceding path argument. Hence

    R=closure(B).                                             (1)

## 2. Superlevel components always contain poles

A nonzero ratio q_T is a nonconstant rational function and tends to zero at infinity; this follows from degree difference −1 of its numerator and denominator before reduction. (The single-vertex rooted tree gives q=0.) Each connected component U of B_T is bounded, because q_T tends to zero at infinity. If U contained no pole, then its closure could contain no pole either: every pole has an open disk entirely inside B_T, which if it met U would belong to U. The modulus of q_T is 1 on the boundary of U by continuity and the definition of the open strict superlevel set. The maximum-modulus principle on this bounded component would imply |q_T|<=1 throughout U, contradiction. Thus U contains a genuine pole. This is purely rational-function topology, with no numerical search or assertion about the number of components.

## 3. Strict order descent joins all escape components

Since (−4,0) is connected and lies in the open set B, it is contained in one connected component B0 of B, which is path-connected (every connected open subset of the plane is path-connected).

We prove by induction on ordinary tree order N that every root of an ordinary tree of order N other than zero belongs to closure(B0), and is accessible from B0 by a path with interior in B0. For a path, every nonzero root is in (−4,0), so there is nothing to prove; this also handles all trees with maximum degree at most two.

For any other tree choose a vertex of degree d>=3. Its removal retaining the other incidences of its edges gives d rooted trees T_i each with a dangling root edge. Let n_i=|V(T_i)|. Since every other branch has at least one vertex,

    n_i+2 <= N−d+2 <= N−1.                                   (2)

The exact vertex-removal partition identity is

    E(T,z)= product Z_{T_i}(z) · (1−product q_{T_i}(z)),

interpreted after clearing denominators. Fix a nonzero root z0. If some Z_{T_i}(z0)=0, then z0 is a nonzero root of the ordinary tree T_i^+ of strictly smaller order by (2), and induction proves the assertion. This case does not assume that a denominator zero is a genuine pole.

Otherwise all branch denominators are nonzero and the product of their ratios at z0 is 1. Some q_{T_i} then has modulus at least one at z0. For every component U of this B_{T_i}, Section 2 gives a genuine pole p in U; the pole is a nonzero ordinary root of T_i^+, of strictly smaller order, and belongs to closure(B0) by induction. Since U is open and contains p, it meets B0. Therefore U lies in B0, and B_{T_i} subset B0.

If the chosen ratio has modulus >1 at z0, then z0 itself belongs to B0. If it has modulus exactly 1, it is nonconstant because it is nonzero and tends to zero at infinity. The local Taylor expansion q(z)=q(z0)+a(z−z0)^k+O((z−z0)^(k+1)), a≠0, gives a ray starting at z0 along which |q(z)|>1 for every sufficiently small positive distance: choose the ray angle phi with Re(conj(q(z0)) a exp(ik phi))>0. That short ray lies in B_{T_i} subset B0 except at its initial endpoint, proving both closure membership and accessibility. Extend the path inside B0 to the interval. This completes the induction.

Now take any component U of B_T for any rooted T. Its genuine pole is a nonzero root of T^+, hence in closure(B0) by the completed ordinary-tree induction. Openness again implies U meets B0 and therefore is contained in B0. Thus B=B0, proving path-connectedness without any bound on graph order or arity.

Equation (1) gives connectedness of R and regular closedness: B subset int R, so closure(int R)=R. To see int R is path-connected, take a small open disk in int R around any of its points; it intersects the dense B, and a line segment within that disk connects the point to B. All such points can thus be joined through B. The accessibility statement for finite tree roots was part of the induction, and the real interval handles 0 and −4. This finishes the theorem.

## Scope and source

The original cardioid question is Bencs–Csikvári–Regts (2021), DOI 10.37236/10185. Exact tree reduction is also prior Bencs–Buys (2025), DOI 10.1002/rsa.70018. Classical real path roots: Csikvári–Oboudi (2011), *On the roots of edge cover polynomials of graphs*. A targeted search for connectivity of the ordinary edge-cover root closure found those references and work on normality regions of bounded-degree independence polynomials, but did not identify this escape-component connectivity result. Novelty is scoped, independent review pending. This is a new topological companion, not another original problem count. Whether the complement has bounded components, and whether every boundary point is accessible, remain open.
