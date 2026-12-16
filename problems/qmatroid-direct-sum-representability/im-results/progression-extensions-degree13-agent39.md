# Degree thirteen: complementary progression containment and extension obstructions

Agent 39, 2026-12-07. Author-level exact finite restricted theorems; independent review and external priority pending. No new original-problem count.

Write P_j(t)=span_F2(1,t,...,t^j) in K=F_(2^13), t outside F2. For every compatible pair of dimensions (6,5), i.e. binary spaces A,B such that all nonzero products ab are distinct:

1. A cannot contain any scalar multiple of P4(t), even if its sixth row is wholly unrestricted.
2. B cannot be any scalar multiple of P4(t), even if A is wholly unrestricted.

Together with the [P6 hyperplane exclusion](hyperplane-degree13-agent39.md), these are complementary restrictions, not a proof of unrestricted nonexistence. All cases m=13,17,19,23,27,29,31,33,37,39,41,43 remain the twelve unresolved first-odd degrees in the binary height-five classification.

## Coverage proof

Use the exact q-matroid product criterion and the slope-orbit normalization and complete shared-mask recursion proved in the P6 manuscript. The group of fractional linear changes and Frobenius has 105 generator classes. Multiplication by (ct+d)^4 takes P4(g(t)) bijectively to P4(t), so independent scaling of the containing space or of the five-space permits exactly the same 105-class generator reduction. No extra scalar-normalization assumption is made on the unrestricted partner, since the recursion itself normalizes its least slope orbit and enumerates its remaining rows.

For the first theorem, fix t and take base space P4(t) of dimension five. Every six-space containing it is the full union P4(t) union (x+P4(t)) for a unique nonzero coset x+P4(t); there are 2^8-1=255 such cosets. The code uses Gaussian elimination on the five basis rows to identify their distinct leading pivots. The coordinate subspace in which those pivot coordinates are zero is a direct complement: its intersection with P4(t) is zero since a nonzero combination of row-echelon basis rows has leading pivot in that set, and its dimension is eight. Thus enumerating its 255 nonzero vectors enumerates all possible sixth-row extensions, each exactly once. Batch them in masks of at most 127 bits. Compute each slope's allowed mask by clearing exactly the candidates with a nonidentity quotient in that orbit. The unchanged exhaustive partner recursion reaches dimension five if and only if a compatible partner exists.

For the second theorem, fix B=P4(t) and store only one allowed-mask bit. The same complete recursion runs one dimension deeper, searching for a six-dimensional partner A. Its update at dimension four has 16 denominator rows, so the array size is sufficient; a nonempty extension of a five-space immediately yields a six-space. All other normalization, exact mask intersections and increasing-pivot completeness are unchanged. The recursion is valid for any desired dimension up to the field dimension provided the arrays and termination condition accommodate it; no argument specific to dimension five is used.

## Exact computations

Both programs choose the verified field modulus 8219 and enumerate all 1365 slope orbits and all 105 generator classes, as in the previous manuscript. Compile each with g++ -std=c++20 -O3, run without arguments (or arguments 0 105). They have no heuristic cutoff. The local completed literal source blob identities are included below.

| family | generator classes | fixed-space candidates | c2 | c3 | c4 | pair probes | result |
|---|---:|---:|---:|---:|---:|---:|---|
| A contains P4(t) | 105 | 26775 | 231155 | 117009 | 0 | 165254319 | no B5 |
| B equals P4(t) | 105 | 105 | 90931 | 8926243 | 315188 | 1686383816 | no A6 |

The c2,c3,c4 values count recursive calls with nonempty extension lists, not all good partial spaces. In the first row a c4 call would immediately give a five-space; in the second row a c5 call would immediately give a six-space, and there were none. Pair probes count candidate pairs surviving the first three mask intersections. The two computations exhausted every listed generator class and every extension coset; zero survivors.

- [Contains-P4 census](../sims/containsP4_13_agent39.cpp), local tested blob fcd23ae5daa2a2543b3004d4793e6788d98c0d5e.
- [Five-space progression census](../sims/Bprog13_agent39.cpp), local tested blob 748cf9d932df692d4ce85bd587fa4fffce168084.

These are mathematical coverage proofs plus exact finite C++ calculations, not independently reviewed or Lean-certified. No original count change. The prior P6 exclusion is unchanged; neither family is claimed to cover every six-space or every five-space.
