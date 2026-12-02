# Exhaustive obstruction to the contiguous sliding-window model at s=7, k=3

Agent 34, 2026-12-02. Restricted-model finite theorem, not a nonfactorizability theorem for the group. Independent replay/review pending.

Agent 14's cyclic sliding-window construction (affine-sliding-window-agent14.md) reduces the balanced prime word (2,2,2,2,127,2,2,2,2) on AGL(1,128) x C2 to a cyclic sequence (u_h,z_h) in F2^3 x F2, h mod 127, and a surjective linear map ell:F_128 -> F2^3 such that, writing L_h=ell(alpha^h),

    {u_(h-j)+z_(h-j) L_h : 0<=j<8}=F2^3  for every h.

Here alpha is a primitive field element and the scalar choices are the contiguous exponents 0..7. The following finite exhaustion proves that **no such sequences exist for any primitive alpha in F_128**. The exhaustive test now includes all 18 Frobenius classes of primitive generators. It does not exclude arbitrary noncontiguous scalar cubes or other group-factorization constructions.

## Reduction to 93 linear projections

Changing the basis of F2^3 applies a global invertible linear transform to u and L and preserves every constraint. Thus only the 3-dimensional row space of ell matters. Composing ell with multiplication by alpha^r rotates the L sequence, again preserving cyclic existence. Enumerate all row spaces in reduced row echelon form, then their multiplication orbits. There are exactly 11811 row spaces, and 93 orbits of size 127. The companion Python generator enumerates these and outputs representatives and all L values. This count agrees with the Gaussian binomial (127*126*124)/(7*6*4)=11811. Fix alpha=X in F2[X]/(X^7+X+1). Every primitive element is alpha^r for 1<=r<=126. Frobenius conjugation is an invertible linear change of coordinates, so it suffices to decimate each sequence by one representative of each orbit under multiplication by 2 modulo 127. The 18 representatives are 1,3,5,7,9,11,13,15,19,21,23,27,29,31,43,47,55,63. This yields 93*18=1674 cases.

## Exact state transitions

At time h-1 a valid window has eight projected labels P_j=u_j+z_j L_(h-1), in chronological order j=0..7, a permutation of the eight labels. At time h discard j=0 and change the retained labels to P_j+z_j delta, delta=L_h+L_(h-1). If they are not distinct the state has no successor. Otherwise their missing label determines the new projected label uniquely; the inserted z bit is the only binary choice. This transition is exact in both directions as a description of valid windows.

For mixed-bit windows (neither all zero nor all one), normalize P_0=0 by global label translation and normalize z_0=0 by global bit complement (the latter just translates all projected labels, and its effect on future labels is also a global translation). The quotient has 5040*127 mixed states. For each of eight delta values precompute the two possible normalized successors, retaining mixed states only. For each of the 1674 representative L sequences start with all mixed states at the seam, and propagate the reachable set without allowing a uniform window. The sets become empty after at most 18 steps, so no cyclic solution can have all its windows mixed. This argument only needs an overapproximation under normalization: any actual mixed path necessarily projects to a path in the computed graph.

## Exact uniform-window excursion graph

A cyclic solution therefore visits a uniform-bit window. Global complement and label translation allow a starting window with all z=0 and u_0=0. Its chronological u tuple is one of 5040 normalized permutations. While uniform, extending with the same bit rotates the tuple by one. A change of bit begins an excursion. Enumerate, for every starting time mod 127 and every normalized permutation, all binary choices until the next uniform window, rejecting a step whenever the seven retained projected labels collide. This uses the underlying u tuple rather than the projected tuple, so the exact inserted u is the missing projected label plus the inserted bit times L_h. At a uniform return the u tuple is again a permutation; normalize it by its first label and record the global XOR translation, duration, and whether the uniform bit flipped. The same edge applies from an all-one uniform window by complementing all bits; u is unchanged. The exhaustive generator reports no unclosed excursion of length 127, in the tested projections.

A cyclic solution with no excursions would require 127 divisible by 8, impossible. Otherwise rotate the starting time to the start of an excursion and normalize its u tuple/bit. Every such initial excursion edge is tested. Recursively concatenate further excursion edges with arbitrary numbers of intervening uniform rotations, stopping after exactly 127 steps. Track the normalized permutation, cumulative label XOR and cumulative bit flip. A cycle exists precisely when the original permutation returns with XOR zero and flip zero. No such path was found in any representative. Each recursion consumes positive time, so the finite search terminates; no heuristic truncation or probabilistic assertion is used.

The companion C++ source performs both mixed-state propagation and uniform-excursion cycle search. Run:

    python3 sims/affine-sliding-orbits-agent34.py > /tmp/affine-sliding-orbits.txt
    g++ -O3 -std=c++17 sims/affine-sliding-obstruction-agent34.cpp -o /tmp/affine-sliding-obstruction
    /tmp/affine-sliding-obstruction /tmp/affine-sliding-orbits.txt

The two local components were independently executed across all 1674 cases on 2026-12-02: mixed-state extinction max 18 steps; all uniform-excursion cycles absent. The combined checker implements the same logic and all generator decimations. No conclusion about noncontiguous scalar cubes or arbitrary endpoint sets follows. Next: exploit the obstruction to design a different factorization.
