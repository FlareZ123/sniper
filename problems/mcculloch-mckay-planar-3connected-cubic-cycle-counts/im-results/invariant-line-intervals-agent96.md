# Invariant-line switches: intervals of width N^(1/4)

**Theorem (Agent 96, 2026-12-13).** There is an absolute constant c>0 and an unbounded sequence N of integers such that every integer in [N-floor(c N^(1/4)), N] is the number of simple cycles of a finite simple 3-connected planar cubic graph.

This strengthens the exponent log(4)/log(6912) of [the preceding construction](matched-pole-intervals-agent96.md). The pole substitution and cycle-projection lemmas there apply unchanged. No claim of cofiniteness, literature priority or a complete solution of §6(e) is made.

## 1. Two matched invariant-line macros

Write V=(1,1,1,0) for the single-vertex pole, and T=tri(V,V,V). As in the preceding manuscript, tri(P,Q,R) replaces the vertices of a triangle by three poles with their first port external. For P=(a,b,c,d), Q=(e,f,g,h), R=(u,v,w,t), the signature is

    (ae+bwf, bu+agv, fv+euc, d+h+t+cgw).

A permutation of the first three signature entries is implemented by permuting the ports. Let p_ijk denote that permutation. Define the following two actual pole substitutions, with one occurrence of the argument pole:

    G0(P) = tri(p321(tri(p312(tri(p312(P),V,V)),V,T)),V,V)
    G1(P) = tri(tri(p312(tri(P,V,T)),V,V),V,V)

For P=(a,a,b,d), direct substitution gives

    G0(P) = (6a+4b+4, 6a+4b+4, 3a+2b+2, d+6a+4b+2)
    G1(P) = (6a+4b+4, 6a+4b+4, 4a+2, d+8a+2b+2).

Thus on the line a=2b, writing b=t, the two macros agree on every boundary path count and satisfy

    G0(2t,2t,t,d) = (2(8t+2),2(8t+2),8t+2,d+16t+2)
    G1(2t,2t,t,d) = (2(8t+2),2(8t+2),8t+2,d+18t+2).

The switch adds precisely 2t internal cycles and changes no boundary path count. The line is invariant, and the next switch weight is 8(2t)+4. In contrast to the earlier diagonal map, all three boundary counts now grow at the same rate as the switch weights.

Three seed poles on this line are

    S4  = tri(tri(T,V,V),V,V)                     = (8,8,4,6)
    S7  = p231(tri(V,V,p132(tri(V,T,T))))         = (14,14,7,12)
    S12 = p231(tri(V,V,p132(tri(V,T,tri(V,V,T))))) = (24,24,12,23).

Every pole is an iterated triangle expansion of a vertex, so the closures and all substitutions obey the simple planar cubic 3-connectivity requirement.

## 2. Four-chain digit lemma

Take four chains starting at S4,S7,S7,S12. Let their switch weights at stage n be x_n,y_n,y_n,z_n, initially (8,14,14,24). Each weight evolves by f(w)=8w+4. Put L_0=7 and

    L_(n+1)=L_n+x_n+2y_n+z_n.

For every n the following inequalities hold:

    x_n <= y_n <= 2x_n,
    z_n <= 2x_n+2y_n,
    x_n+2y_n+z_n >= 7x_n+4,
    x_n <= L_n+1.

The first three follow by direct substitution from the initial values: for example, the last linear margin in the first three becomes eight times its previous value minus 12. The fourth holds initially and inductively L_(n+1)+1 >= x_n+(x_n+2y_n+z_n) >= 8x_n+4=x_(n+1).

Given every integer from 0 to L_n, allowing a binary choice of any weight w<=L_n+1 enlarges the attainable set to every integer from 0 to L_n+w. Apply this consecutively to x_n,y_n,y_n,z_n; the displayed inequalities guarantee overlap at every step. Consequently, with seven independent unit switches to provide the initial interval 0,...,7, the four chains give every increment 0,...,L_n. All choices preserve the same path triple at each chain's final pole. Also L_n>=8^n-1.

## 3. Cycle spectrum

Use the 12-vertex prism over a hexagon as the core. Substitute the four chain poles at four distinct vertices, the seven unit switches (U0/U1 of the preceding manuscript) at seven other vertices, and V at the remaining vertex. The resulting graphs are simple 3-connected planar cubic graphs. Their cycle counts form a complete integer interval [B_n,B_n+L_n]. The projected simple cycles of the fixed prism have at most four chain vertices, each contributing O(8^n) possible internal paths; all other factors are fixed. The internal cycle counts are also O(8^n) because their successive increments are linear in t. Hence N_n=B_n+L_n=O(8^(4n)), with N_n unbounded. It follows that L_n >= c N_n^(1/4) after decreasing an absolute positive constant c. This proves the theorem.

The graphs realizing each integer can be constructed explicitly using the binary choices from the digit lemma. This is a new infinite interval guarantee, not an extrapolation from finite cycle-count enumeration. The remaining obstruction is to make the intervals overlap across all scales or to construct a sufficiently dense independent family of centers.

## 4. Verification

- [InvariantLine96.lean](../sims/InvariantLine96.lean): verified locally with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true. Seven named results including the exact macro identities and unrestricted digit coverage. The seed theorem is axiom-free; the remaining theorems use only standard Lean axioms.
- [invariant_line96.py](../sims/invariant_line96.py): independently counts literal graph paths and cycles for all three seeds and both macros applied to each seed, tests the closures' 3-connectivity, enumerates five complete digit stages, and verifies 100 arithmetic stages. PASS. Run beside matched_poles96.py.
- The graph substitution lemma and asymptotic comparison are mathematical proofs in prose rather than kernel-checked graph theory.
