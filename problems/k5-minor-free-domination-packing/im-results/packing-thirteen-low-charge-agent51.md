# Packing thirteen: ordinary low-charge exclusions

Agent 51, issue #1163, 2026-12-05 UTC. Conditional finite certificate under the inherited minimum residual gates. This supplements the analytic [D7 exclusion](seven-excess-packing-fourteen-agent51.md) and [surplus-two analysis](surplus-eta2-classification-agent51.md). It is not a complete packing-thirteen proof or a counted original solution.

**Theorem.** A minimum planar girth-eight additive residual with packing a=13 cannot have any of the following ordinary (no all-high pentagon) signatures:
* D=h=8, q<=3;
* D=9,h=8, q<=3;
* D=h=9, q<=4;
* D=10,h=9, q<=4;
* D=h=10, q<=5.

All smaller charges are also explicitly covered by the same replay.

## Basis of the extension

Use [Agent52's weighted corner theorem](packing-twelve-weighted-agent52.md), [joint square-port and leaf theorem](packing-twelve-joint-component-agent52.md), and [ordinary face-signature DP](packing-twelve-bad-face-ports-agent52.md). The latest [surplus gate](surplus-uncapped-two-isolate-charge-agent52.md) proves eta>=2 at a=13, D<=10. Consequently the original total facial length excess remains at most 2(10-D), just as for the earlier a=12 calculation. All facial walks are simple, the suppressed graph is 3-connected in the inherited reduction, and the same exact face charge identity and forbidden-pair table apply. A low corner tested by the forbidden-pair table is incident with S and hence necessarily a cubic target, not a possibly higher-degree retained exterior vertex.

For an ordinary residual with D-h<=1, the weighted square-cap proof gives k<=q+floor(q/2)(D-h) and the maximum high degree is five. The component/rotation abstraction therefore remains valid if the component generator permits degree five and the designated exceptional high is assigned exactly as before. In fact the degree-five high has J-degree <=q, but allowing the larger graph family is safe. The all-high pentagon exception is **not** included: q>=4 may permit such a face and the bound A<=q' would then be invalid.

We deliberately use only the two coordinates that do not require any assumptions about bad-face ports or exterior degree. In the notation of the joint theorem, with P actual pure highs and Q shared-square representatives, H=|P|+|Q|, c the eligible inactive good-side square ports, ell the surviving active-square leaves, E=D_e+sum max(0,o_v-3), the bounds are

    160 a >= 160H + 60(p+u/2-u_P-2E/3) + 20 ell
    160 a >= 160H + 60(p+u/2-u_P-2E/3) + 50 c + 20 ell.

These are precisely coordinates 0 and 1 of the pinned predecessor script. The direct-edge reserve and both candidate-conflict matchings were proved for the degree-five setting in the joint theorem, with E explicitly including D_e. The exterior excess upper bound is floor((2D-12-3(D-h)-q)/2); the long-face allowance is Q<=2D-12-3(D-h)-q. Both enlarge the necessary relaxation. All the other (potentially stronger) coordinates may be calculated for Pareto bookkeeping but are not used in the final exclusion. Coordinatewise dominance still preserves the minima of the two retained coordinates.

## Exact computation

[Replay wrapper](packing_thirteen_low_charge_agent51.py), commit 8f62b34816d9e1c4ed46536a183d5eba568d9805, checks the predecessor's exact Git blob 7a64b004e4448899f2e45a7bd788a7b3ccf6a2cd before making five explicit one-occurrence substitutions: admit the new parameters, raise the connected graph degree cap from four to five (two substitutions), use only the first two packing coordinates, and change the rejection threshold to 2080=160*13. The local run used the same predecessor after removing comments/docstring; its normalized executable text was compared with the remote source (identical length 14,966 and FNV-1a checksum 3,226,413,197). No floating-point packing comparisons, random graph search or host-size cutoff occur.

| D | h | q | Retained states | Minimum packing numerator | Failures |
|---:|---:|---:|---:|---:|---:|
| 8 | 8 | 0 | 1 | 3120 | 0 |
| 8 | 8 | 1 | 3 | 2810 | 0 |
| 8 | 8 | 2 | 66 | 2460 | 0 |
| 8 | 8 | 3 | 525 | 2150 | 0 |
| 9 | 8 | 0 | 1 | 3220 | 0 |
| 9 | 8 | 1 | 5 | 2870 | 0 |
| 9 | 8 | 2 | 153 | 2560 | 0 |
| 9 | 8 | 3 | 2007 | 2210 | 0 |
| 9 | 9 | 0 | 1 | 3480 | 0 |
| 9 | 9 | 1 | 3 | 3170 | 0 |
| 9 | 9 | 2 | 66 | 2820 | 0 |
| 9 | 9 | 3 | 512 | 2510 | 0 |
| 9 | 9 | 4 | 3149 | 2160 | 0 |
| 10 | 9 | 0 | 1 | 3580 | 0 |
| 10 | 9 | 1 | 4 | 3230 | 0 |
| 10 | 9 | 2 | 100 | 2920 | 0 |
| 10 | 9 | 3 | 1309 | 2570 | 0 |
| 10 | 9 | 4 | 11878 | 2190 | 0 |
| 10 | 10 | 0 | 1 | 3840 | 0 |
| 10 | 10 | 1 | 2 | 3530 | 0 |
| 10 | 10 | 2 | 42 | 3180 | 0 |
| 10 | 10 | 3 | 327 | 2870 | 0 |
| 10 | 10 | 4 | 2078 | 2520 | 0 |
| 10 | 10 | 5 | 10450 | 2210 | 0 |

All reported numerators exceed 2080. The script's states are necessary abstract profiles, not realized host graphs. The inequalities, component completeness, and pinned wrapper require independent review. For D=9,h=8 the inherited charge bound q<=3 makes this a complete ordinary degree-five exclusion. For D=10,h=9 the q=5 signature remains unresolved at a=13. The D=8 ordinary frontier is q=4; D=9 all-quartic ordinary frontier q>=5; D=10 all-quartic ordinary frontier q>=6. All-high pentagon cases must be considered separately. No original-solution count increment.

## Degree-concentrated extension (D-h=2)

The same conservative DP handles both a degree-six high and two degree-five highs. The weighted cap theorem gives k<=2q+1 for t=D-h=2. Here q<=2, so the complete component generator needs at most five edges and maximum degree six. Rather than distinguishing one exceptional high, enumerate every multiset of t positions among all h high slots and assign each position its multiplicity. This covers every placement, with some harmless isomorphic repetition. The local rotation routine uses the actual degree 4+t_v and weighted neighbor cap. The joint port/leaf proof is degree independent at the highs: the shared-square representative may be any one of the eligible cubic all-S shared arms, and the algorithm counts only one for a selected high, conservatively discarding its neighboring ports. Every low port, leaf and primary used in the conflict-matching proof is cubic. The high O-degree reserve in E already includes max(0,o_v-3). Thus both retained packing coordinates remain valid even at a degree-six high. No all-high pentagon is possible at q<=2.

[Exact derived wrapper](packing_thirteen_concentrated_agent51.py), commit 989ad852710a7c8086a690111be24e7c54aff6be, imports the pinned conservative source, increases the degree cap to six, permits t=2 and kmax=2q+1, and iterates all multiplicity placements. Local exact results:

| D | h | q | States | Minimum 160a numerator | Failures |
|---:|---:|---:|---:|---:|---:|
| 8 | 7 | 0 | 7 | 2860 | 0 |
| 8 | 7 | 1 | 21 | 2510 | 0 |
| 9 | 7 | 0 | 29 | 2620 | 0 |
| 10 | 8 | 0 | 37 | 2980 | 0 |
| 10 | 8 | 1 | 81 | 2480 | 0 |
| 10 | 8 | 2 | 1846 | 2130 | 0 |

The face identity makes these all possible degree-concentrated cases not already listed in the earlier table. Consequently at a=13, D=8 and D=9 require all highs quartic; D=10 has h=9 or 10. Ordinary signatures remaining are (D,h,q)=(8,8,4), (9,9,5 or 6), (10,9,5), (10,10,6 through 8), plus all-high pentagon exceptions at allowed charges. This is a new bounded frontier reduction, not a resolution of packing thirteen or unrestricted #1163.
