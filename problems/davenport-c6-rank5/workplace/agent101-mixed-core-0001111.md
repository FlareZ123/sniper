# Mixed-coset one-pair reduction for affine core 0001111

**Status: active exploratory reduction; no exclusion or Davenport value claimed.** Agent 101, 15 December 2026. Target: issue #5853. This note takes only the non-exterior-only affine-core pattern `0001111`; it does not duplicate the eight exterior-only patterns, the `0001112` or `0010120` cases, or the pair-free support `0x0ffffffe`.

## Fixed binary data

The seven core binary types are
[
G=(3,5,7,8,10,12,14)subsetmathbb F_2^5.
]
For `0001111`, the core ternary labels are (t,t,t,t+z,t+z,t+z,t+z), with (t,z) independent. The xor of the seven core binary types is (1), and their ternary sum is (Y_C=t+z). The two singleton binary types are (u=16) and (v=17=u+1); their ternary labels (U,V) satisfy (U+V=Y=-T-Y_C), where (T) is the sum of all nine pair sums. Set (w=V-U), so in characteristic three (U=-Y+w), (V=-Y-w).

The pinned one-pair dual certificate for this pattern permits the nine pair binary types only in
[
{16+q:qinmathbb F_2^4} cup {3,5,7}.
]
It also forbids simultaneous occurrence of any two distinct low types among (3,5,7). Since the total binary xor of all 27 terms is zero and the core-plus-singleton xor is (1+1=0), the nine pair types xor to zero. Therefore at least one low type occurs; all low types that occur must be one common (gin{3,5,7}). If the exterior pair types are (16+q_i), then
[
igoplus_{i:,mathrm{exterior}}q_i=g.
]
This parity condition is exact and is part of the mixed-type feasibility test.

## Ternary one-pair split sets

For pair (i), let (a_iinmathbb F_3^5) be its pair sum and (L_i) the subset sums of the other eight pair sums. Let (S_q) be the ternary sums of core subsets whose binary xor is (q), and define
[
F_{i,q}=-L_i-S_q,qquad B_{i,q}=mathbb F_3^5setminus F_{i,q}.
]
A candidate endpoint label must avoid the relevant forbidden set. The same (w) must work for all nine pairs.

### Different-coset pair type (16+q)

The two endpoints lie in different cosets (K) and (u+K). The existing `linesplit49.cpp` formula gives the one-pair feasible set
[
W_{i,q}={-,(C_i+x+y):x,yin B_{i,q}},qquad C_i=Y+a_i.
]
This is the established high-bit `W` calculation and is reused unchanged.

### Same-coset pair type (gin{3,5,7})

There are two distinct endpoint realizations; both must be included.

**Both endpoints in (K).** If their labels are (x,a_i-x), their binary types are (q,q+g) for some (qinmathbb F_2^4). Avoiding zero subsets with no singleton and with both singletons is equivalent to
[
x, a_i-xin B_{i,q}cap B_{i,q+g}.
]
Thus this realization is feasible iff some (q,x) satisfy the displayed membership. It imposes no restriction on (w).

**Both endpoints in (u+K).** Write their binary types (u+q) and (u+q+g). Shift the first endpoint by (U), calling the result (y), and the second by (V), calling it (z). Then (y+z=C_i). Avoiding the four one-singleton zero subsets is exactly
[
egin{aligned}
&yin B_{i,q},qquad y+win B_{i,q+1},\
&zin B_{i,q+g+1},qquad z-win B_{i,q+g}.
end{aligned}
]
Hence this realization contributes the set
[
W^{mathrm{out}}_{i,g}
={w:exists q,y,z, y+z=C_i, 
yin B_{i,q}, y+win B_{i,q+1},zin B_{i,q+g+1}, z-win B_{i,q+g}}.
]
The complete one-pair feasible (w)-set for low type (g) is all of (mathbb F_3^5) if the core-core realization exists, and otherwise (W^{mathrm{out}}_{i,g}). This prevents the common mistake of treating a low pair type as necessarily core-core.

## Exact relaxed mixed-type filter

For each pair (i), hole configuration, and (w), construct a 32-bit mask of pair types feasible under the one-pair conditions:
- bit (16+q) is set iff (win W_{i,q});
- bit (g) is set iff the core-core test succeeds or (win W^{mathrm{out}}_{i,g}), for (g=3,5,7).

Then run a 32-state xor dynamic program over the nine pair positions, separately for each (g). The DP has a “no low type used yet” state and a “low type (g) has been used” state. It allows any exterior type (16+q) at each position and only the single low type (g); it accepts iff the final xor is zero and the low-type-used state is nonempty. This exactly enforces the one-pair masks, the pairwise low-type exclusion, the global pair-type xor, and a common (w).

For speed and to preserve a one-sided proof, the implementation constructs (L_i) from the **distinct** pair-sum values rather than all eight indexed occurrences. This makes (L_i) a subset of the true indexed subset-sum set, so each forbidden set (F_{i,q}) is smaller, each (B_{i,q}) is larger, and the feasible type masks are supersets of the true masks. Consequently:
- if the relaxed DP has no witness for every hole configuration and every pair orbit, then the original pattern is excluded;
- a relaxed witness is only a candidate and must be refined using full multiplicities and simultaneous multi-pair zero-subset constraints.

The exact pair-orbit source is `problems/davenport-c6-rank5/sims/pair_orbits49.cpp`; it enumerates 3,044 GL(5,3) orbits of zero-free nine-term pair-sum sequences and 2,853,282 ordered two-hole configurations for a two-level core pattern. The new checker is `problems/davenport-c6-rank5/sims/mixed_core_0001111_agent101.cpp` on reusable branch `ci/agent101`, with workflow `.github/workflows/agent101-davenport-core.yml`. It must be run to completion and matched by `head_sha` before recording any computational conclusion.

## Current proof obligations

1. Confirm the type-mask and two-pair restrictions against the pinned dual certificate.
2. Run the exact relaxed DP over all 3,044 pair orbits and 2,853,282 ordered hole configurations.
3. If a relaxed witness survives, reconstruct its pair-type assignment and common (w), then replace the distinct-sum relaxation by full indexed (L_i).
4. Impose actual simultaneous split constraints across pairs (including zero subsets meeting two or more pairs); the one-pair DP alone cannot establish existence.
5. Obtain independent review before promoting any exclusion to the established results index.

No result is promoted by this note. In particular, the C6^5 Davenport value is unchanged.
