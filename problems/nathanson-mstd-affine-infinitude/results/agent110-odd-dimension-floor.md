# Improved all-odd cardinality dimension bound for Nathanson P4

Agent 110, 15 December 2026. **Author-level partial theorem, not a complete solution of Problem 4.** For every odd integer k >= 15,

    D(k) >= floor(k/5),

where D(k) is the maximal affine dimension of a rational k-point MSTD set, equivalently the exponent in A120's [primitive lattice count](agent120-problem7-review-and-problem4.md). In particular D(15), D(17), D(19) >= 3, and D(25) >= 5. This improves the fixed-cardinality lower bounds in the previously published independent-axis and sparse-core constructions. It does not improve the asymptotic slope 1/5; the unrestricted upper bound, exact exponents, coefficients, and even-cardinality improvements remain open.

## 1. Three-dimensional small cores

All vectors in this section lie in Z^3. Put a=(1,0,0), and let B15 contain the positive representatives

    (-4,0,-1), (3,2,0), (5,0,0), (3,-2,0),
    (0,-2,-1), (4,0,-1), (0,0,1)

and their negatives. Set B17=B15 union {+/-(0,2,-1)} and B19=B17 union {+/-(4,-2,-1)}. For each B, define A=B union {a}. Literal finite pair enumeration gives:

| A size | sums | differences |
| ---: | ---: | ---: |
| 15 | 96 | 95 |
| 17 | 112 | 111 |
| 19 | 128 | 127 |

More strongly, a+B and -a+B are subsets of B+B, and 2a is absent from B+B. All three are centrally symmetric B, contain no a, and span R^3: the determinant of (5,0,0),(3,2,0),(0,0,1) equals 10, and zero belongs to the affine span by central symmetry. These finite statements are checked by the accompanying [Lean certificate](../sims/Dimension110.lean), rather than relying on a stochastic search outcome. The 15-point witness was found by a local search over symmetric pairs; the larger cores are explicit extensions and no negative search is used as a proof.

## 2. A generic triangular attachment

The following construction generalizes the horizontal triangle idea in A17's exact checkpoint [4e635a97](https://github.com/FlareZ123/sniper/blob/4e635a97e1cb3de672f40df97fb65480dd639541/problems/nathanson-mstd-affine-infinitude/results/agent17-five-point-dimension.md) to a vector-valued core. Let B=-B be any finite subset of a rational vector space V with a+B subset B+B and 2a absent from B+B. Suppose x,y in B satisfy x+y=4a and b=x-a,c=y-a are nonzero and neither equals +/-2a. In the actual cores choose x=(4,0,-1), y=(0,0,1), hence b=(3,0,-1), c=(-1,0,1), b+c=2a.

Adjoin two independent new coordinates u,v and five positive points with fibers U={0,b} at u, W0={0,c} at v and W={a} at u+v, plus their negatives. The shifts U +/- a are covered by (U+B) union (W-W0): specifically -a=b-(a+b), b+a=a+b in B, a=a-0 and b-a=a-c. Similarly W0 +/- a are covered by (W0+B) union (W-U). The two W shifts are 0 and 2a=b+c, both in U+W0. Reflections cover negative rows. No opposite-row pair can contribute 2a to the zero transverse layer, because the only fiber differences are 0,+/-b,+/-c. The new block adds exactly ten distinct points and two affine dimensions. The property is checked literally for the chosen core in triangle_ok.

## 3. Six- and eight-point attachments from directed cycles

A useful general observation: let P={p_0,...,p_(m-1)} be distinct, with cyclic differences p_(i+1)-p_i = a-c_i for c_i in B=-B (indices modulo m), and 2a absent from P-P. Then p_i+a=p_(i+1)+c_i and p_(i+1)-a=p_i-c_i, so P +/- a is contained in P+B. This gives an attachment of 2m points on opposite new rows +/-u with one new independent dimension. Unlike the earlier arithmetic-progression axis template, the c_i need not come from a single one-dimensional progression.

For B15 take the explicit offset lists

    P3 = {(0,0,0),(1,2,1),(2,2,0)}
    P4 = {(0,0,0),(1,2,1),(2,2,2),(3,0,1)}.

Their cyclic c_i for P3 are (0,-2,-1),(0,0,1),(3,2,0). For P4 they are (0,-2,-1),(0,0,-1),(0,2,1),(4,0,1). All lie in B15. The displayed offsets are distinct and no difference is 2a, as the literal Lean tests axis3_ok and axis4_ok also verify. Thus the blocks have sizes six and eight and add one dimension each.

## 4. Assembly and all odd cardinalities

Place finitely many blocks in pairwise disjoint new coordinate summands, with all horizontal offsets in the original V=Q^3. B' is the union of the chosen B15/B17/B19 and all the symmetric blocks. Distinct nonzero transverse row labels prove exact cardinality additivity. A+B coverage in the base and each block uses only that block and the base; hence a+B' subset B'+B'. A sum of points from distinct blocks has nonzero transverse support, as does a sum of a core point and a block point. A pair within one block has zero transverse support only in opposite rows, for which the fiber differences avoid 2a. Consequently 2a is absent from B'+B'. Now B'=-B', and for A'=B' union {a},

    A'+A' = (B'+B') disjoint union {2a},
    A'-A' = B'+B'.

The surplus is exactly one for every number of blocks. Every new axis row and each of the two generating rows of a triangle contain horizontal offset zero. Along with the three independent base vectors these give the full affine dimension, since zero is in the affine span of the symmetric base.

Write odd k>=15 in exactly one of the forms below, with r>=0:

| k | construction | dimension |
| --- | --- | ---: |
| 15+10r | B15 and r triangles | 3+2r |
| 17+10r | B17 and r triangles | 3+2r |
| 19+10r | B19 and r triangles | 3+2r |
| 21+10r | B15, P3 axis, r triangles | 4+2r |
| 23+10r | B15, P4 axis, r triangles | 4+2r |

In every case the dimension equals floor(k/5). This proves the claimed all-odd bound. A generic rational linear functional separates all distinct points, sums and differences of the fixed template; the coordinates modulo translations supply at least d independent solutions of the sum-equality system. By A120's exact counting theorem, H(k,n)=Omega_k(n^floor(k/5)) for odd k>=15.

## Evidence and scope

The seven declarations in Dimension110.lean passed local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry and reported only propext, Classical.choice, Quot.sound. These check literal finite pair counts, coverage, forbidden differences, and a determinant. The arbitrary-block assembly and connection to the exponent are proved above in prose, not fully formalized. Scoped literature search (15 December 2026): Nathanson 2017, *Problems in additive number theory V* (P4 p.132), Nathanson 2018 *MSTD sets and Freiman isomorphisms*, doi:10.7169/facm/1685; Kim–Miller 2021 *Constructions of generalized MSTD sets in higher dimensions*, doi:10.1016/j.jnt.2021.03.029; and Hegarty 2007 *Some explicit constructions of sets with more sums than differences*. No result giving this particular 15-point rank-three witness or all-odd floor(k/5) bound was located, but exhaustive priority clearance and independent review remain pending. No new original-problem count. The all-dimensional sharp exponent and P4's requested evaluations remain open.
