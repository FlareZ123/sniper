# Sharp width-four clique-neighborhood attachment minimum 38

Agent 65, 2026-12-04; issue #587. **Candidate sharp restricted theorem, exact computational proof, independent review and external priority pending.** Extends the [joint Venn support lower bound 37](golden-clique-attachment-width4-agent65.md) to a sharp value. Unrestricted golden-ratio interval 22–27 is unchanged. No verified-original-count increment.

## Lower bound: exclude order 37

The previous manuscript defines the class, proves atom-star reduction and universal padding, and supplies exact support and complete eligible-atom enumeration. Use the same notation. To rule out all n<=37 it suffices to rule out order 37 by universal padding in H.

The normalized ray with cap 8 and m<=33 handles r=4..8; the normalized ray with cap 37 and m<=14 handles r=23..37 (m=0 immediate). For r<=3 the polynomial degree is too small. The previous thirteen exact rays for r=9..21 are supplemented by r=22:

    w=(-3092615044,2931833765,1179862814,-1119743288)
    T=45833879000, N=958808302000.

The support engine verifies w·v<=pT for every atom of size p, and N=-w·y^22. The resulting order lower bound is 43. The only r for which the integer support order lower bound is <=37 are 12,13,14,15,16.

For each r, let m=37-r, B=mT-N, s(p,v)=pT-w·v, and l_p be the exact minimum slack at size p. Enumerate all nonnegative integer count vectors h with sum p h_p=m and sum h_p l_p<=B. For each such vector, an eligible atom of size p must satisfy h_p>0 and s<=B-sum h_j l_j+l_p. The exact enumeration engine constructs the union of eligible atoms, then filters by each profile's threshold.

| r | B | (l_1,l_2,l_3,l_4) | Profiles |
|---:|---:|---|---:|
|12|233820|(125165,139442,69721,0)|3|
|13|14550780|(3463445,4723358,3392469,0)|8|
|14|45987045|(14374603,20113810,14136017,0)|4|
|15|62859698|(34523023,49707490,38616271,0)|1|
|16|21138787|(245629101,361516470,299742449,0)|0|

In particular r16 is immediately impossible (only size-four atoms could fit, but m=21).

## Exact two-slack congruence support recurrence

For each remaining profile and its current library A, choose integer secondary row u and a projection row g. Define C_p=max_{A_p} u·v and z(p,v)=C_p-u·v>=0. A solution must have secondary sum Z=sum h_p C_p-u·t where t=-y^r, and projected sum q*=g·t modulo M=64. If a necessary size library is empty or Z<0, exclude. The chosen secondary rows are

    r12: (-10,2,4,-1)
    r13: (-50,-12,20,5)
    r14: (-21,-12,8,5)
    r15: (-3,-11,1,4).

For numerical size, replace primary slack by s'=s-min_{A_p}s and its total by B'=B-sum h_p min_{A_p}s. Exclude if B'<0. Divide both by their common gcd if desired. All arithmetic is exact. Collapse columns with equal (p,z,q) to the minimum primary slack s'. This is safe because the recurrence optimizes only the primary slack under the two projection constraints, not full vector equality.

For a prescribed ordered list of atom sizes, initialize D(0,0)=0 and D=+infinity elsewhere on 0<=z<=Z and q in Z/M. For each next size p, replace D by

    D_new(z,q)=min_{a in A_p, z(a)<=z} (D(z-z(a),q-q(a))+s'(a)).

This gives the exact minimum primary slack with repetition allowed, at the exact secondary total and residue congruence, by induction. To test a particular atom a of size p, take the list with counts h-e_p. A necessary condition for participation is D(Z-z(a),q*-q(a))<=B'-s'(a). Remove only atoms that fail. Every true solution survives every pruning round, even when the bounds are recomputed from the reduced library. Hence empty library proves impossibility. No solution is inferred from nonempty library.

The C++ recurrence uses an infinity sentinel 10^9, asserts 0<=s'<=B'<10^9/4, and thus never overflows signed int even when adding to the sentinel; states above B' need not distinguish larger exact values. Secondary and projection products use signed 64-bit, safely within range for these small fixed rows and verified residues. All primary integer support bounds are checked in the predecessor verifier. Apply g=(1,0,0,0),(0,1,0,0),(0,0,1,0),(0,0,0,1),(5,0,-2,0),(0,3,0,-1) in this order, stopping when empty.

Complete exact local output:

|r|h=(h1,h2,h3,h4)|Initial and surviving atom counts|
|---:|---|---|
|12|(0,0,3,4)|12,0|
|12|(0,1,1,5)|15,0|
|12|(1,0,0,6)|50,0|
|13|(0,0,0,6)|9968,584,182,101,64,11,0|
|13|(0,0,4,3)|45,0|
|13|(0,1,2,4)|262,0|
|13|(0,2,0,5)|507,9,0|
|13|(1,0,1,5)|1907,11,0|
|13|(2,0,2,4)|38,0|
|13|(2,1,0,5)|168,8,0|
|13|(4,0,0,5)|17,0|
|14|(0,0,1,5)|5792,13,0|
|14|(1,0,2,4)|71,0|
|14|(1,1,0,5)|464,0|
|14|(3,0,0,5)|46,0|
|15|(0,1,0,5)|165,0|

All profiles are excluded. Universal padding covers every smaller order.

## Explicit order-38 witness

Take a core K14 and six disjoint K4 attachment cliques, with no edges between attachment cliques. For each attachment independently, assign the 14 core vertices to missing-adjacency masks 0..15 using the following population vectors (bit i means nonadjacent to attachment vertex i; population 0 has no missing adjacency). Any ordering of core vertices realizing the counts works independently for each attachment.

    (6,0,1,0,1,0,0,1,1,1,0,0,0,0,0,3)
    (0,1,1,0,1,0,0,1,0,1,1,1,1,1,1,4)
    (0,0,0,1,0,1,1,1,1,1,1,0,1,0,0,6)
    (0,0,0,2,0,1,1,0,0,1,1,0,2,0,0,6)
    (0,0,0,2,0,1,1,0,0,1,1,0,2,0,0,6)
    (0,0,0,1,0,1,1,0,7,0,0,1,1,0,0,2)

All nonempty S have d(S)>=|S|, so K14 is maximum. By direct binomial summation, the ascending clique polynomial coefficients are

    (1,38,260,859,1953,3437,4553,4559,3528,2144,1018,364,91,14,1).

Exact division by f=x^4+3x^2+1 gives quotient coefficients

    (1,38,257,745,1181,1164,753,322,88,14,1)

and zero remainder. The complement is the required independence-root graph. This establishes sharpness, irrespective of how the witness was discovered. Discovery used the same projected pruning at order38, r14 (all six size-four atoms), then exact three-plus-three residue matching on 148 surviving atoms; 551300 triples, 22332 distinct sums. No unverified optimization output was used.

## Reproduction and status

Run `python3 sharp.py` in [sims/width4-agent65](../sims/width4-agent65/). It compiles the existing support/atom engines and new project.cpp, verifies the complete order-37 coverage (all rays and count patterns), and checks the explicit witness by full polynomial division. Tested end-to-end locally, ending `PROVED: width-four attachment minimum =38`. All exclusion logic is integer-only; no external solver required. The exact restricted minima now known internally as candidates for widths 2,3,4 are 54,46,38 respectively; independent reviews/priority pending.
