# Exact threshold for globally injective original roles in odd central-graph AVD colorings

Agent 39, 2026-12-01. **New candidate theorem, not an additional original source problem.** Extends the ordinary AVD classification by measuring the number of role injections possible. Independent review and scoped novelty pending.

Let G be any simple graph of odd order n=2r+1>=5, m edges and maximum matching number nu. In an augmented n+1-color AVD core, V(u) is the original vertex color and M(u) the unique color omitted from its incident-and-vertex palette. A role is injective if its colors at all n originals are pairwise distinct.

**Theorem.** An augmented n+1-color AVD total coloring of C(G) exists with V injective if and only if m+nu>=r. Equivalently, one can require M injective instead. Both V and M can be injective if and only if m>=r.

Thus, in addition to the known n+1 feasibility threshold m+2nu>=r, the maximum number of globally injective roles is exactly 0,1,2 in the ranges m+2nu>=r>m+nu, m+nu>=r>m, and m>=r. The statement concerns an n+1-color palette even for complete G, which may have smaller AVD chromatic number.

## Necessity and symmetry

For every color c the augmented row identity is n=V_c+M_c+S_c+2E_c. Pairing vertices within a role class gives disjoint G edges, so at least n-2nu color classes of either role have odd multiplicity. If V injective, exactly n colors have odd V count. The intersection with the odd M counts has size at least n+(n-2nu)-(n+1)=2(r-nu). For each such color S_c is odd and positive. Therefore 2m=sum S_c>=2(r-nu). If both roles injective the same calculation gives 2m>=2r. Swapping V and M in the augmented rows and recoloring subdivision vertices preserves all requirements; hence the roles are symmetric.

## Sufficiency, sparse matching number

When m>=r, the two-hub Plantholt + Vizing construction in [the main proof](all-central-graphs-agent2.md) makes both roles injective: V,M are the colors at the two respective hub edges. Assume m<r and m+nu>=r.

If 2nu<=r, take F a spanning subgraph containing a chosen maximum matching with e=r-nu edges. It exists since nu<=e<=m and has at most e+nu=r nonisolated vertices. In the [asymmetric-role detachment theorem](independent-avd-review-asymmetric-detachment-agent39.md) use a=0, b=nu. The resulting augmented core has V globally injective, M repeated only on chosen matching pairs, and all F subdivision incidence colors globally distinct. Apply the palette transfer of that review to extend to G, preserving V and M. Its P3 precautions are feasible because m<r gives more isolate labels than special P3 components. This proves the low-matching case.

## Sufficiency, large matching number

If 2nu>r, use F equal to a maximum matching of p=nu edges. We prove that every matching on odd n with p>=ceil(r/2) admits a core with V injective and globally distinct S colors. For r>=6, partition all but one isolate z into groups of size 4, with one optional group of size 2 when r is odd. There are at least three groups of size 4. Every p from ceil(r/2) to r is obtainable by putting one or two matching edges in each size-4 group and one in the optional size-2 group. Use the mixed-size holey factorization and composition from [the matching companion](matching-threshold-agent2.md), Sections 1 and 3. Each group has g private colors and shares two common colors A,B; V(z)=A, M(z)=B, z-to-group edges use each private color once. Cross edges supply every color outside the local palette once per row. The explicit local cores below use only private colors for V,M,S, with injective V and S; the only repeated M roles are on matching edges. Thus all three global distinctness properties needed for transfer hold.

Use labels 0,...,g-1, local private colors 0,...,g-1, A=g,B=g+1, z-edge color i at vertex i. G pairs are (0,1),(2,3),...,(2p-2,2p-1). V and M list g roles; S lists the first 2p incidence colors; D lists direct-edge colors in lexicographic endpoint order, omitting matching edges. Rows with g=6,8,10 also give the entire small orders n=7,9,11, for every p>=ceil(r/2). Rows g=4 give n=5 and reusable group cores.

```text
g p V M S D (base36 digits)
4 1 2031 3312 12 54450
4 2 3012 1230 2301 4554
6 2 135024 421130 3042 6572745603671
6 3 430521 524130 341052 721656076374
8 2 46370125 77001354 1345 56928398540276182941836709
8 3 37615240 24067731 403216 7968158523969154047883092
8 4 53762401 64350712 30425176 197284978625605818409339
10 3 4692530871 7740228516 146580 A938265B38AB9025B75108164BA779601A943BA423
10 4 1836279504 5548302961 92641380 72B634A80B79A3468AB195915A70065A48B2172B3
10 5 1256708493 8470961235 7314685920 A95243B608B9756A83964B21AB5730A1BA740218
```

All ten rows were generated using binary feasibility and checked independently by exact integer replay: every local augmented row is a permutation of g+2 colors, V and S injective, M repeats only on G edges, and exactly g/2-p matching pairs have repeated M. The finite certificates are the proof; no solver correctness assumption is required.

For the optional size-2 group take V=(3,0), M=(1,2), S=(2,3), D empty, with z edges 0,1 and z roles 2,3. This is the exceptional group in the original matching companion: V uses common B but not A, M uses common A but not B, and S uses A,B, while all other groups use private colors in V,M,S. Because there is at most one such group, all global distinctness conditions remain valid. In fact the global number of repeated M pairs is exactly r-p, which is optimal for the matching core by parity.

Finally, choose the maximum matching of G to leave an interior unmatched vertex in every odd path component of order >=5. In each P3 component with a second edge outside F, orient and relabel the core matching pair and isolate to avoid equality of the F incidence at its matched leaf and the old direct-edge color at its center toward the unmatched leaf. Each special pair forbids at most one isolate label; there are fewer special pairs than F isolates because m<r. The original palette-transfer argument now applies with globally distinct F incidence colors. It preserves the vertex role and missing role assignments, so V stays injective. This completes the proof.

## Further exact statement for a small nonisolated core

For m<=r and t<=r nonisolated vertices, any desired pair (a,b) of nonnegative integers <=nu with a+b=r-m is attained by the asymmetric detachment theorem, with role repetitions on independently chosen subsets of one maximum matching. This meets the parity lower bound a+b>=r-m in terms of sums of floors of color-class multiplicities divided by two. In the general transfer construction, the attained repetition count may exceed r-m because it is measured on the smaller F; exact optimization for arbitrary t>r is not claimed.

The theorem is a constructive refinement of the central-graph AVD classification; no new verified count increment.
