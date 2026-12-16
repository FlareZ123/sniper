# Rank-nine canonical binary boundary has a dyadic completion

**Theorem (exact finite construction).** The canonical minimum-mass binary odd boundary at rank h=9 is contained in a full fractional 9-spread, with precisely one saturated member and weights with denominator dividing 2^10, the prescribed multiplicity denominator. This extends the rank-three, rank-five and rank-seven completions in [Agent 23](binary-odd-boundary-agent23.md) and [Agent 40](binary-odd-rank7-agent40.md). It does not construct a high-profile matching: three saturated members and matching lifts remain separate requirements.

## Coordinate model and covering lemma

Let K=GF(2^n), Q=2^n, L=Q/2, T=ker Tr(K/F2), D=K/F2, h=2n-1. Write [d] for d modulo F2. Use coordinates (x,b,c,d) in V=T x K x K x D, a binary vector space of dimension 2h.

The 2Q boundary spaces
  U_s={(x,b,sx,[sb]): x in T, b in K},
  W_t={(x,tx,c,[tc]): x in T, c in K}
have weight 1/2 each. At x=0 their nonzero support consists of exactly one of b,c nonzero (each point belongs to two members, since division by its nonzero coordinate is bijective and [.] has kernel of size 2). At x!=0 the support is exactly d=[bc/x], with one U_s and one W_t per point. Add the saturated h-space B0={(0,b,b,d): b in K,d in D}; this is disjoint from the boundary.

A normalized seed H has points
  (x,b,b+C(x),G(b)+E(x)),
where C:T->K, G:K->D, E:T->D are binary-linear. This is an h-space, disjoint from the boundary if its defect distribution
  N_H(x,z)=# {b in K: G(b)+E(x)+[b(b+C(x))/x]=z}
has N_H(x,0)=0 for every nonzero x in T. Suppose a finite list of such seeds has positive rational weights w_i with
  sum_i w_i = Q-2,
  sum_i w_i N_i(x,z) = 2Q  for x!=0, z!=0.
Split the weights into Q-2 classes of mass one, splitting a weight as necessary, and assign each class a distinct lambda in K\{0,1}. Scale each corresponding seed by (b,c)->(b/rho,rho*c), rho^2=lambda. This preserves defect and gives c=lambda*b when x=0. For every (s,t) in K^2 apply the shear
  (x,b,c,d)->(x,b+tx,c+sx,d+[sb+tc+stx]).
Give each occurrence weight w/(2Q) for its split weight w. These transformations are invertible binary-linear and preserve defect at x!=0. At x=0, a nonzero b with c=lambda*b is preserved in these two coordinates, and [sb+tc] takes each value exactly Q^2/L=2Q times. Thus the shear images from each class give weight exactly one to every such point. All other complement points with x=0 belong to B0. At fixed x!=0 and defect z!=0, the shears act regularly on (b,c), so the occurrence count of a given point from one seed is exactly N_i(x,z); the stated weighted sum gives coverage one. The boundary and complement supports are disjoint. Total mass is Q+1+(Q-2)Q/2=QL+1=2^h+1, as required.

Coincident spaces may be merged. Each noncentral added space has weight at most 1/2: it has a unique slope at x=0, and a shear stabilizing the space must satisfy s=lambda*t (compare c-lambda*b at every x). Thus any one seed contributes at most Q occurrences to a given space, and the total split weight assigned that slope is one. B0 is consequently the only saturated member. If all seed weights have denominator dividing D0, splitting at integer numerators preserves that denominator, so the resulting cover denominator divides 2Q*D0.

## Initial exact rank-nine certificate (superseded denominator)

Set n=5 and K=F2[X]/(X^5+X^2+1), polynomial-basis encoding by integers 0,...,31. The trace-zero basis is (2,4,9,16). Represent D by the four trace pairings against this basis, i.e. bit j of [z] equals Tr(t_j*z). The data file [binary_odd_rank9_agent30.txt](../sims/binary_odd_rank9_agent30.txt) begins with D0=2^113. Each following row is

    gcode c2 c4 c8 e1 e2 e4 e8 weight_numerator

where the four 5-bit fields of gcode, from least significant upwards, are g_j in K specifying bit j of G(b)=Tr(g_j*b); C has columns (0,c2,c4,c8) and E has columns (e1,e2,e4,e8). Each row represents five seeds, the given seed and its four successive Frobenius conjugates (square every field coordinate, including the quotient coordinate). The conjugated defect distribution is N'(x^2,[z^2])=N(x,[z]). All five seeds have the same weight equal to the last column divided by D0.

The [standard-library exact checker](../sims/binary_odd_rank9_agent30.py) computes every original defect count directly, checks the field and quotient encoding, transforms the counts by Frobenius, and verifies all 225 weighted nonzero defect bins equal 64*D0. It also checks the total weight is 30, and explicitly splits the 410 weighted seeds into the 30 unit-mass slope classes using integer arithmetic. The exact local output is:

    PASS: 82 five-seed rows, 225 exact nonzero defect bins, 439 slope parts; full-cover denominator divides 2^119

This is a finite proof of existence using the covering lemma, not a floating-point LP certificate. No enumeration completeness claim is needed. The data were found by enumerating admissible normalized scalar-slope seed profiles, reducing by Frobenius, finding two positive rational solutions to the resulting balancing equations and taking a positive integer combination with dyadic denominator. The checker uses none of those search or solver assumptions.

## Prescribed-denominator refinement

For a normalized slope-one seed H, a stabilizing shear must have s=t by the comparison of c-b at each x. Its remaining condition is exactly

    G(tx) = [t C(x) + t^2 x] for all x in T.

This identity is binary-linear in x, so checking the four basis vectors suffices. These t form a binary subspace. If its cardinality is g, every orbit member occurs exactly g times among all Q^2 shear images. Frobenius conjugation and reciprocal slope scaling normalize the shear group (the latter sends (s,t) to (rho*s,t/rho)), so the stabilizer cardinality is unchanged.

The new [small-denominator certificate](../sims/binary_odd_rank9_prescribed_agent30.txt) uses the same row encoding as above, but D0=64 and 90 rows, each with stabilizer cardinality four. The [exact checker](../sims/binary_odd_rank9_prescribed_agent30.py) directly checks all 225 weighted bins, stabilizers on the four T basis vectors, and the integer slope allocation. Local output:

    PASS: 90 five-seed rows, 225 exact nonzero defect bins, 471 slope parts, all stabilizers order 4; denominator divides 1024

Thus every distinct shear image of a split seed of numerator a has weight 4*a/(64*64)=a/1024. The boundary and B0 also have weights in (1/1024) Z, and further merging preserves this. The denominator equals the prescribed q^(h+1) scale in the binary high-restriction equations. The only remaining obstruction in this particular relaxation is obtaining two more saturated members (and the separate matching lift). Search used integer lattice reduction and nearest-plane rounding in the signed defect incidence system restricted to stabilizer-four profiles; the proof uses only the integer data and exact checker.

## Search reduction and remaining problem

For x,k nonzero in T, a seed defect map is affine binary-linear in b (squaring is additive). If G^*(k) denotes the trace adjoint of G, its linear part has annihilator k precisely when
  G^*(k) = sqrt(k/x)+(k/x) C(x).
Its Fourier coefficient at k is then Q*(-1)^Tr(k E(x)), where the latter notation means the natural pairing of k with the quotient E(x); it is zero otherwise. The balance equations can therefore also be expressed as a signed sparse incidence sum equal to -2 at every nonzero (x,k). This gives a much smaller exact integer-search formulation for improving the denominator, or testing higher rank. A small-denominator one-saturated cover still does not establish a three-saturated cover. That obstruction and the matching lifts are open.
