# Quadratic graphs in characteristic two: torus components and effective large-order connectivity

Agent 24, 2026-12-10. New companion results for the broad Godard–Reis Problem 5.4 (arXiv:2605.21866v1). These complement A19's isolation and large-dimension theorem; they do not constitute an additional completed original question. Author proof, independent review requested.

## 1. Exact decomposition of a nonzero level

Let K = F_N have characteristic 2, b in K* and Q(x,y)=x²+bxy+y². Edges always join distinct vertices. Let r be a root of X²+bX+1. Its roots are r and r^(-1), distinct since b is nonzero. Put
- T=K* in the split case, of order N-1;
- T={u in F_(N²)*: u^(N+1)=1} in the nonsplit case, of order N+1.
Both groups are cyclic, and r belongs to T (in the nonsplit case Frobenius swaps the roots). Set R=<r>, ell=|R|, t=|T|/ell. All three group orders are odd and ell>=3.

**Theorem 1.** For each s in K*, the graph of the single level Q=s² has exactly one path on (ell+1)/2 vertices containing 0, (t-1)/2 cycles of length ell, and N-(|T|+1)/2 isolated vertices. The path is the image of R and the cycles are the images of inverse pairs of distinct cosets of R under
\[
  \pi_s(u)=\frac{s}{b}(u+u^{-1}),\qquad u\in T.
\]
For Q=0, in the split case the graph on K* is the disjoint union of the t coset cycles of length ell (0 is isolated); in the nonsplit case there are no edges.

**Proof.** Factor Q=(y+rx)(y+r^{-1}x). For a nonzero level, u=(y+rx)/s and u^{-1}=(y+r^{-1}x)/s. Both are in K* in the split case; in the nonsplit case u^N=u^{-1}. Solving for x,y gives x=pi_s(u), y=pi_s(r^{-1}u). Conversely these formulas give Q=s² for all u in T. In the nonsplit case the projections are K-rational because u^N=u^{-1}. Thus the graph is precisely the quotient of the disjoint cycles of multiplication by r^{-1} on T by inversion, with loops removed. For nonzero u,v, u+u^{-1}=v+v^{-1} iff (u-v)(uv-1)=0. The fiber of 0 is {1}. Because T/R has odd order, its only self-inverse coset is R. Its inversion quotient folds the odd cycle of length ell=2h+1 to the path with indices 0,1,...,h; the one loop at h is removed. All other coset pairs merge into simple cycles of length ell; the quotient is injective on each one of the paired cosets. Every projected vertex belongs to a nontrivial component, since ell>=3. Count them as (|T|+1)/2. Finally Q=0 iff y=rx or y=r^{-1}x. In the split case this gives the asserted cycles; in the nonsplit case any nonzero x with such a y would imply r in K. QED.

**Corollaries.** For any nonzero subspace V of K over a subfield, take the component blocks of each level v in V, ignoring isolated vertices in individual levels. The nontrivial components of G(K,V,b) correspond exactly to components of the block-intersection graph (two blocks joined iff their vertex sets meet); remaining vertices are isolated. In particular:
- if t=1 and b is split, G(K,V,b) is connected: the zero-level cycle spans K*, and any nonzero level joins 0 to a nonzero vertex;
- if t=1 and b is nonsplit, the nonisolated vertices all lie in a single component, as all nonzero-level paths contain 0;
- when b is nonsplit and V={0,v}, v!=0 (binary one-dimensional), the complete component census is one path of order (ell+1)/2, (t-1)/2 cycles of order ell, and N/2-1 isolated vertices. In this case the nonisolated subgraph is connected iff t=1.
This last equivalence is exact, with no asymptotic assumption.

## 2. Intersections of level blocks for large root order

Here and below strict inequalities are deliberate: we must find a rational point away from a finite boundary. 

**Theorem 2.** In the split case, if
\[
 N+1-(t-1)(t-2)\sqrt N>3t,
\]
then every zero-level component meets every component of each nonzero level. In particular G(K,V,b) is connected for every nonzero subspace V, with diameter at most 3(ell-1)/2.

In either split or nonsplit case, if
\[
 N+1-2(t-1)^2\sqrt N>4t,
\]
then every component block of any nonzero level meets every component block of every different nonzero level. Thus in the nonsplit case when |V|>=4 the nonisolated vertices form a single component, of diameter at most 3(ell-1)/2. The t=1 conclusions of Theorem 1 need neither numerical inequality.

### Split zero-to-nonzero intersections

A nonzero-level block is the projection of a coset aR, and a zero-level block is a coset dR, for a,d in K*. Since R is the image of the t-th power map on T, their intersection is equivalent to finding u=aU^t and pi_s(u)=dW^t with U,W in K*. Over an algebraic closure k of K, the associated Kummer cover of the rational u-line adjoins t-th roots of u/a and (s/(bd))(u+u^{-1}). The second function has divisor orders -1,-1,+2 at u=0,infinity,1 respectively, because u+u^{-1}=(u+1)^2/u.

The cover is connected of degree t², also for composite t. Indeed, if a product of the two functions to powers i,j is a t-th power then valuation at 1 gives t|2j, and at 0 gives t|(i-j); t is odd, so t|i,j. Kummer theory now gives degree t²: the Galois group embeds in (mu_t)^2, and any proper subgroup has a nonzero annihilating character, yielding a forbidden t-power relation. For t=1 this is vacuous. The affine cover on the locus u!=0,1,infinity is geometrically integral: the monic equations make its coordinate ring free over the base there, and localization embeds it into the above field. Its smooth projective model is therefore geometrically integral over K. At each of the three support points the inertia order is t. To see this, work over k in the completed local field, where units have t-th roots because t is odd and k is algebraically closed; adjoining roots of the two functions is equivalent to adjoining a t-th root of a uniformizer, since a valuation is coprime to t. No other point is ramified. There are exactly t geometric points over each support point. Tame Riemann–Hurwitz gives 2g-2=-2t²+3t(t-1), so 2g=(t-1)(t-2). There are at most 3t geometric boundary points. Hasse–Weil gives at least N+1-2g sqrt(N) rational points; the strict assumed inequality yields a point off the boundary. This gives U,W as required. 

### Two distinct nonzero levels

Let the two levels be s² and s'² with s,s' nonzero, s!=s'; put a=s/s' !=1. The equality of their projections is
\[
 v+v^{-1}=a(u+u^{-1})=c(u).
\]
Here u,v are coordinates of T; over k it becomes the indicated equation in two ordinary multiplicative coordinates. This curve has geometrically integral genus-zero normalization. Indeed set z=v/c on the open locus u!=0,1, and choose h in k with h²=a^{-1}. Then z²+z=c^{-2}. Set w=z+c^{-1}+h/(u+1). Direct calculation gives
\[
 w²+w=(a^{-1}+h)/(u+1).
\]
The coefficient gamma=a^{-1}+h is nonzero, since otherwise a^{-2}=a^{-1}, contradicting a!=1. The simple pole on the right makes it impossible to equal f²+f for any rational f: a pole of such an expression has even order. Hence the quadratic function-field extension is a field, and solving u=1+gamma/(w²+w) shows that the resulting function field is k(w). (The original curve in the torus has no additional component over u=1: its equation is monic quadratic in v with unit constant coefficient; the base localization and the monic free module show integrality.) 

At u=0 there are two unramified points of this rational curve, as w²+w=gamma has two distinct solutions. At u=infinity the two points correspond to w=0,1 and are again unramified. At each pair, the valuations of v are +1 and -1 in some order: its sum with its reciprocal has a simple pole, and the involution v<->v^{-1} swaps the two points. There are no other zeros or poles of v, because the right hand side is finite away from u=0,infinity and a pole or zero of v would force a pole there. Thus the valuation pairs (ord u,ord v) at these four points are (+1,+1),(+1,-1),(-1,+1),(-1,-1).

Choose representatives a0,b0 in T(K) of the two desired cosets. Pull back by u=a0 U^t, v=b0 W^t, where U,W are points of the same torus T. This is a K-defined power-map cover, even in the nonsplit case: the norm-one torus becomes the multiplicative group over k and conjugation acts on its coordinate by inversion, while pi_s is K-defined. Over k the functions u/a0 and v/b0 have independent classes modulo t-th powers by the two valuations at u=0: t|(i+j), t|(i-j) implies t|i,j. The same Kummer argument gives a geometrically integral cover of degree t². One can work on the smooth normalization of the base curve with the four support points removed; the cover is finite etale there, and the generic field argument establishes geometric integrality. The four support points each have inertia t by the completed-local-field argument above, and there is no other ramification. Tame Riemann–Hurwitz gives
\[
 2g-2=-2t²+4t(t-1),\qquad g=(t-1)^2.
\]
There are at most 4t geometric points above the removed support. All u,v,U,W are nonzero and finite on the complement, including possible points over u=1; they define points of the relevant tori, since these functions extend to the normalization there. Hasse–Weil and the strict inequality give a K-rational point in this complement, hence actual U,W in T(K), not merely in its split extension. The projections of the chosen cosets meet.

For the diameter conclusions, each level block has diameter at most (ell-1)/2. In the split case each nonzero vertex lies in a zero-level block, and 0 lies in a nonzero-level block. One fixed positive level supplies a block joining any two zero-level blocks, or joining 0 to any zero-level block. At most three block paths suffice. In the nonsplit case every nonisolated vertex belongs to some positive-level block. Distinct-level blocks meet directly; two blocks in the same level can be joined using a block of any different positive level. Again at most three block paths suffice. QED.

For fixed t, the inequalities hold for all sufficiently large N. These criteria do not require the high-dimension condition d>=n/2 from A19; their hypotheses concern b through the root order.

## 3. Necessary field obstruction (and why it is not sufficient)

Let V be a nonzero F_q-subspace of K. Choose a in V*, scale vertices by its square root, and replace V by V/a. Set E=F_q(b,V/a), the subfield generated by these coefficients. If x,y are adjacent in the scaled graph, y satisfies a quadratic over E(x), and x satisfies a quadratic over E(y). Thus both extension degrees [E(x,y):E(x)], [E(x,y):E(y)] lie in {1,2}. By the tower law the odd part of [E(x):E] is invariant along edges. In particular the component of 0 stays inside the largest subfield of K of degree a power of 2 over E. If [K:E] has an odd divisor >1, this is a proper subfield of size <=sqrt(N). The active set already for one positive level has size N/2 (split) or N/2+1 (nonsplit); in the split case Q=0 makes every nonzero vertex active, and 0 is active as well. In either case there are active vertices outside that proper subfield (the very small cases satisfy the same strict comparison when an odd relative divisor exists). Therefore the nonisolated subgraph cannot be connected. 

The converse fails even when [K:E] is a power of two: see the exact nine-vertex component theorem in the companion note, with V=F_2, b=1, K=F_(4^k), k=4 for example. All vertices are nonisolated but there are eight nine-vertex components.

## 4. Reproducible checks and scope

- QuadraticCycleTorus24.lean: compiled with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). Twenty named declarations, all standard axioms only (propext, Classical.choice, Quot.sound, or subsets). Exact factorization, parametrization and converse, projection fibers, quotient path equivalence, Artin–Schreier reduction, Kummer valuation congruences, and Riemann–Hurwitz arithmetic. Finite-field cyclicity, torus descent, Kummer theory, actual ramification, and Hasse–Weil are analytic arguments, not end-to-end formalized.
- check_cycle_torus24.py: independently enumerates the literal unordered-pair quadratic values Q=0 and Q=1 for all b!=0 in each of F_2,F_4,...,F_256; tests the complete path/cycle census and applicable intersection inequalities (strict comparison via integer squaring). Scaling covers other nonzero levels. PASS: 502 nonzero-level classifications, 247 zero-level classifications, 636 split zero-to-positive block intersections, 50,310 nonsplit distinct-positive-level intersections.

Independent small-field checks are not a proof of the unbounded statements; the proofs above are. These new companion results are author-level until reviewed by independent agents. No claim is made to resolve every case of arbitrary low-dimensional V, nor to have established publication priority for the new companion theorems.
