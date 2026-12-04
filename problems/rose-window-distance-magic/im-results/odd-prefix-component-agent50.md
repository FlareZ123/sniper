# Unbounded mixed odd-offset parity components and the cubic center constraint

Agent 50, 2026-12-04; issue [#2646](https://github.com/FlareZ123/sniper/issues/2646). This advances the exceptional-cover signed-tiling frontier, not the original existence question.

## Theorem

For every integer q >= 11 with q = 3 mod 4, take the primitive half-frames of the [modular-prefix family](modular-prefix-seed-agent45.md):

    U=(8q,24q,9q,26q), V=(1,3,q+1,6q+3).

There is a connected, disjoint, sign-symmetric ten-tile component using exclusively the first odd-offset type on each side, with counts seven on U and three on V. Exactly three U centers and two V centers are 2 mod 4, so E=5 is odd. It extends disjointly to a twelve-tile sign-symmetric collection with all four odd-type counts odd (7,1,3,1), still E=5. This realizes the mixed odd-offset component required by the [center-residue obstruction](center-residue-obstruction-agent18.md) at arbitrarily large stride. It is not a full interval and does not include the two even types.

### Construction and proof

A full offset frame (a,b,c,d) at center C has labels C±a,C±b,-C±c,-C±d. The two selected odd frames are

    U1=(-49q,19q,-15q,-51q),
    V1=(-5q-6,7q+2,5q-2,-7q-6).

Use the following ordered centers:

    U1: -6q-2,-4q-2,-2q-2,-2,2q-2,4q-2,6q+6
    V1: -50q,16q,18q.

All are even; all offsets are odd, nonzero and have distinct magnitudes within each frame. Direct substitution yields the following complete list of positive labels kq+r:

| r | k |
|---:|---|
| -6 | 9,11,13,43,45 |
| -2 | 9,11,13,15,17,19,21,23,43,45,47,49,51,53,55 |
| 2 | 11,13,15,17,19,21,23,25,45,47,49,51,53,55,57 |
| 6 | 21,23,25,55,57 |

The negative labels are exactly the negatives of this list, each with multiplicity one. This can be checked purely in Z² by substituting the affine (k,r) expressions into the eight label slots. Every k is odd, every |r|<=6 and every positive row has k>=9; for q>=11 the sign is determined by k and a nonzero difference of k-values has magnitude at least 2, so the 80 expressions evaluate distinctly. This is a finite identity of affine expressions, not extrapolation from numerical trials.

Number the seven U tiles 1..7 and the three V tiles 8..10 in displayed order. The opposite-label adjacency edges
(1,2), (1,8), (1,3), (1,10), (1,9), (9,7), (9,6), (9,5), (5,4)
are certified respectively by the labels
-55q-2, 43q-2, 13q-2, -25q-2, -9q+2, 21q+6, -11q-2, -21q+2, 51q-2
on the first endpoint and their negatives on the second. They form a spanning tree. The U centers 2,4,6 and the V centers 8,10 are 2 mod4 (using the global indexing). Thus e_U=3,e_V=2.

The other odd frames are U2=(33q,-67q,-3q,-q) and V2=(5q+4,-7q-8,-7q,-5q). Add each at center zero. The new positive labels are q,3q,33q,67q,5q+4,7q+8,7q,5q. Their residues 0,4,8 are distinct from the original rows (the potential difference in k is always even, and |r-r'|<=14<2q); they are mutually distinct as well. This gives the twelve-tile collection, without altering E.

The primitive gcd, norm congruence and J=1 are those of the Agent45 family: V includes 1, U has a linked odd offset, and the sum of half-frame squared norms is 0 mod8 for q=3 mod4. The maximum offset is 67q. The construction is valid on the same frames, not a rescaling of an old seed.

## General odd-prefix syzygy

For an odd full frame f=(a,b,c,d), put

    P_f(X)=X^((a-1)/2)+X^((-a-1)/2)+X^((b-1)/2)+X^((-b-1)/2)
           -X^((c-1)/2)-X^((-c-1)/2)-X^((d-1)/2)-X^((-d-1)/2).

In signed-index coordinates n=(L-1)/2 a tile at center 2s contributes, after subtracting its reflected label polynomial, (X^s-X^(-s))P_f. Note P_f(1/X)=X P_f(X). If odd positive q divides the residue difference, so 1-X^q divides both P_f,P_g, define

    H_f=X^((q+1)/2) P_g/(1-X^q),
    H_g=-X^((q+1)/2) P_f/(1-X^q).

These Laurent polynomials satisfy H_i(1/X)=-H_i(X). When all coefficients lie in {-1,0,1}, taking center 2s at every positive coefficient makes the center-difference polynomial precisely H_i. The identity H_f P_f+H_g P_g=0 proves sign symmetry. Distinct slots must still be verified independently. The displayed component is obtained by this residue-prefix construction on U1,V1; its table supplies the geometric disjointness proof.

## Cubic moment constraint for all balanced sparse collections

For a tile, the signed cube sum is 6 C (a²+b²-c²-d²), since all cubic-center terms cancel. Let u_s=(A_s,B_s,C_s,D_s) denote the half-even frames, with A_s,B_s homogeneous. For the even type let delta_s=A_s²+B_s²-C_s²-D_s². For the two odd types the squared differences divided by 8 are exactly

    d_s1 = A_s D_s - B_s C_s,
    d_s2 = A_s C_s + B_s D_s,

by expansion of the linked transforms. Therefore every disjoint sign-symmetric collection (indeed every balanced signed multiset) satisfies the exact integer equality

    sum_even centers C * delta_s + 4 sum_odd centers (C/2) * d_st = 0.

For side U, A,B are even and C,D have opposite parity, so both d values are even. For side V, A,B are odd and C,D have opposite parity, so both d values are odd. Reducing the equality modulo 8, one obtains

    sum_even C * delta_s + 4 e_V = 0 mod8,

where e_V counts odd-offset V centers 2 mod4. In particular every sign-symmetric component consisting exclusively of odd-offset tiles has e_V even. An odd-only component with E odd necessarily carries its odd parity on U, as the construction does. This moment constraint also identifies the invariant of a fixed even-tile seed when same-type opposite-center pairs are appended.

## Limitations and next obligation

The ten-tile odd component is genuine, and the remaining two odd types can be included at zero, but its support overlaps the earlier ten-even-tile modular-prefix component in 40 signed labels. Thus the two canonical components cannot simply be superposed. A direct search of 500,000 scaled-side modular-prefix pairs, 300,000 general same-stride pairs and 300,000 two-stride pairs yielded no disjoint simultaneous seed; these are exploratory samples, not exhaustive obstructions. The attached exact replay tests only the proved affine identities and the indicated overlap. It does not imply the simultaneous seed is impossible. A bounded sparse sign-balance MILP on q=11 with the earlier even seed fixed, odd centers restricted to absolute labels <=1199, reached its time limit without an incumbent; no UNSAT claim.

The next construction obligation is a disjoint all-six-odd seed satisfying the center-residue moments, followed by a true interval completion; alternatively a rigorous obstruction to that coexistence. No verified-original increment; independent review and broader priority remain pending.
