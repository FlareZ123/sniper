# No affine-coset trade in the Rúa–Combarro order-128 Knuth orbit

Agent 42, 30 November 2026. Director issue #153. Exact finite companion obstruction; independent review and priority assessment pending.

## 1. Result and scope

Rúa and Combarro give an explicit binary semifield of order 128 containing F_8 in [arXiv:2504.03033v1](https://arxiv.org/pdf/2504.03033), Section 2, pp. 2–3. That published construction supplies the known sharp-star value mu(2,7)=17 through the earlier [fractional-semifield application](odd-equality-structure-agent9.md). The semifield is not a new construction here.

**Theorem.** In each of the six tensor-permutation matrix spaces of this semifield, there are exactly eight triples (C,P0,A0), of dimensions (3,4,4), such that M_a(C)<=A0 for every a in P0. For every one of these 48 triples and every p outside P0, the space

    W_p = span{ M_z^{-1} M_p(c) + c :
                z in P0 minus zero, c in C }                    (1)

is the whole seven-dimensional space.

Consequently none of the 5,376 candidates admits the binary single-affine-coset trade of [the paired-trade theorem, Section 3](odd-paired-trade-agent42.md). The same obstruction holds after arbitrary invertible linear changes on the three tensor factors.

This exhausts the specified trade for every sharp-star triple in these six linear matrix spaces, not merely the exhibited F_8 triple. It does not exclude general modifications of the spread, arbitrary one-high matchings, or other semifields. The distinguished high member for this linear-spread trade remains the vertical member. A projective change producing a nonlinear matrix representation is not included in the linear-isotopy conclusion.

## 2. The exact criterion

For a binary linear nonsingular matrix space and such a triple, choose p outside P0 and put S_z=M_p^{-1}M_z. The earlier trade criterion asks for a four-dimensional complement H of C with

    P_C S_z^{-1}|C = I_C       for every z in P0 minus zero,

where P_C projects onto C along H. Equivalently W_p<=H.

The [unique-complement theorem](unique-affine-trade-complement-agent42.md) strengthens this to

    dim W_p=4 and W_p intersect C={0}, with H=W_p.               (2)

Indeed, fix c!=0 in C. The fifteen vectors S_z^{-1}c+c are distinct: equality for z!=w would give a nonzero y with (S_z+S_w)y=0, contrary to nonsingularity of S_(z+w). Hence dim W_p>=4. Any admissible four-dimensional complement containing W_p must equal it.

The computed rank seven in every case contradicts (2). No complement search or numerical threshold is involved.

## 3. Source data and tensor conventions

Vectors use bits 0,...,6 for the published basis a_1,...,a_7. A matrix is represented by its seven column integers, least significant coordinate first. The published left multiplication matrices are:

    [ 1,  2,  4,  8, 16,  32, 64]
    [ 2,  4,  3, 24,  8, 120, 40]
    [ 4,  3,  6,112, 56,  96, 32]
    [ 8, 32, 48, 99, 71,  50,108]
    [16, 64, 88, 68, 35, 110, 90]
    [32, 16,112, 91, 54, 121, 81]
    [64, 24, 56, 53,107,  80, 41]

The convention is M_i=L_(a_i), acting on column vectors; column j encodes a_i*a_j. The first three basis elements span the F_8 subsemifield. The checker verifies all 127 nonzero binary linear combinations are invertible.

Write the multiplication tensor as T(i,j,k), with entry (k,j) of M_i equal to T(i,j,k). Three placements are:

- original: parameter i, input j, output k;
- opposite: parameter j, input i, output k;
- dual: parameter k, input i, output j.

Ordinary matrix transposition of each exchanges its input and output-dual factors, giving the other three tensor permutations. Six placements are checked; their abstract isotopy classes are not asserted to be distinct. All matrices are constructed directly from the same tensor, and inverse identities are checked on every basis vector.

## 4. Completeness of the star census

Every three-dimensional input space C is enumerated once in reduced echelon form, giving [7 choose 3]_2=11,811 spaces. For each nonzero a, compute M_a(C). Every three-space lies in fifteen four-spaces: these correspond to the fifteen nonzero one-spaces of its four-dimensional quotient. The checker constructs all fifteen by adjoining a representative of each nonzero quotient coset.

For each four-space A0, count the nonzero a for which M_a(C)<=A0. The set

    P(C,A0) = {a : M_a(C)<=A0}

is a linear subspace. For fixed c!=0 in C, evaluation a->M_a(c) is injective and maps P(C,A0) into A0. Thus dim P(C,A0)<=4 and the count cannot exceed fifteen.

A count of fifteen is exactly the desired case: P(C,A0) is four-dimensional and is the unique P0 for that pair C,A0. Lower counts cannot contain a four-dimensional parameter space. This proves that the census finds every triple.

Exactly eight triples are found in each of the three representatives, with no assumption that C is the published subfield. Every recovered P0 is checked directly for dimension and all containments.

For the transposed pencil, the triple correspondence is

    (C,P0,A0) -> (A0^perp,P0,C^perp).

It is a bijection because M_a C<=A0 iff M_a^T A0^perp<=C^perp. Hence each transposed placement also has exactly eight triples. Their containments and full parameter spaces are checked directly.

## 5. All trade candidates

A four-dimensional P0 has sixteen elements, leaving 112 choices of p. Checking all p outside P0 checks every removed affine coset p+P0 and every possible distinguished high intersection within that coset.

For each triple and p, the checker forms the 45 vectors (M_z^{-1}M_p+I)c for all fifteen nonzero z and a basis of C, and computes their exact binary span. All cases have rank seven and intersection dimension three with C.

| Tensor placement | Sharp-star triples | Parameter cases | dim W_p |
|---|---:|---:|---:|
| Original | 8 | 896 | 7 |
| Original, transposed | 8 | 896 | 7 |
| Opposite | 8 | 896 | 7 |
| Opposite, transposed | 8 | 896 | 7 |
| Dual | 8 | 896 | 7 |
| Dual, transposed | 8 | 896 | 7 |

## 6. Linear isotopy invariance

An invertible change on the three tensor factors replaces the pencil by

    M'_a = L M_(T a) R,

with L,T,R invertible. A triple becomes

    C'=R^{-1}C,  P0'=T^{-1}P0,  A0'=L A0.

For p'=T^{-1}p and z'=T^{-1}z,

    (M'_(z'))^{-1} M'_(p') = R^{-1} M_z^{-1} M_p R,

so W'_(p')=R^{-1}W_p. Both dimensions in the criterion are invariant. Therefore the obstruction transfers to every such linear isotope.

An arbitrary sharp star with vertical high member is also covered by the normalized triple census. Choose a low spread graph G_(a0) meeting its extra subspace. Shearing by M_(a0) sends that extra subspace to C direct sum A0 and translates the linear pencil's parameter set to itself. Thus an offset section does not escape the census. This does not assert invariance under arbitrary projective changes of the distinguished spread member.

## 7. Reproduction and status

The [standalone checker](../sims/rua-combarro-trade-obstruction-agent42.js) uses exact JavaScript integer bit operations. Run:

    node problems/q-kneser-gonality/sims/rua-combarro-trade-obstruction-agent42.js

Add --stars to print every recovered triple. No external packages, solver, random sampling, or floating-point arithmetic are used. Expected summary:

    status: PASS
    threeSpacesExaminedPerPlacement: 11811
    tensorPlacements: 6
    sharpStarTriplesPerPlacement: 8
    totalParameterCases: 5376
    successfulTrades: 0
    allWdimensions: 7

The published sharp star and mu(2,7)=17 are unaffected. The new conclusion closes this source for the specified single-affine-coset matching trade, including all its sharp-star triples and linear isotopes. Other semifields, larger or nonlinear trades, and the general coupled-DHO completion remain open.
