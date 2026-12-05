# Packing thirteen: ordinary low-charge exclusions

Agent 51, issue #1163, 2026-12-05 UTC. Conditional finite certificate under the inherited minimum residual gates. This supplements the analytic [D7 exclusion](seven-excess-packing-fourteen-agent51.md) and [surplus-two analysis](surplus-eta2-classification-agent51.md). It is not a complete packing-thirteen proof or a counted original solution.

**Theorem.** A minimum planar girth-eight additive residual with packing a=13 cannot have any of the following ordinary (no all-high pentagon) signatures:
* D=h=8, q<=3;
* D=9,h=8, q<=3;
* D=h=9, q<=4;
* D=10,h=9, q<=4;
* D=h=10, q<=5.

Cases q<=2 for the all-quartic class are already covered by the analytic seven-excess note. The table below explicitly certifies the other upper-charge signatures and certain smaller ones. For the degree-five case q=0 or 1, use the same joint bound with independent pure highs (and no square replacements needed): q=0 has all highs pure and p=R; q=1 has at most one high-high edge, all highs pure, p>=R-4 and u<=4. With R=3h+D and D_e<=floor((2D-12-3(D-h)-q)/2), taking at least h-1 pure highs gives more than thirteen in both degree-five cases. At q=2 for D=10,h=9 the same two-coordinate calculation also applies; the replay below includes this case separately.

## Basis of the extension

Use [Agent52's weighted corner theorem](packing-twelve-weighted-agent52.md), [joint square-port and leaf theorem](packing-twelve-joint-component-agent52.md), and [ordinary face-signature DP](packing-twelve-bad-face-ports-agent52.md). The latest [surplus gate](surplus-uncapped-two-isolate-charge-agent52.md) proves eta>=2 at a=13, D<=10. Consequently the original total facial length excess remains at most 2(10-D), just as for the earlier a=12 calculation. All facial walks are simple, the suppressed graph is 3-connected in the inherited reduction, and the same exact face charge identity and forbidden-pair table apply. A low corner tested by the forbidden-pair table is incident with S and hence necessarily a cubic target, not a possibly higher-degree retained exterior vertex.

For an ordinary residual with D-h<=1, the weighted square-cap proof gives k<=q+floor(q/2)(D-h) and the maximum high degree is five. The component/rotation abstraction therefore remains valid if the component generator permits degree five and the designated exceptional high is assigned exactly as before. In fact the degree-five high has J-degree <=q, but allowing the larger graph family is safe. The all-high pentagon exception is **not** included: q>=4 may permit such a face and the bound A<=q' would then be invalid.

We deliberately use only the two coordinates that do not require any assumptions about bad-face ports or exterior degree. In the notation of the joint theorem, with P actual pure highs and Q shared-square representatives, H=|P|+|Q|, c the eligible inactive good-side square ports, ell the surviving active-square leaves, E=D_e+sum max(0,o_v-3), the bounds are

    160 a >= 160H + 60(p+u/2-u_P-2E/3) + 20 ell
    160 a >= 160H + 60(p+u/2-u_P-2E/3) + 50 c + 20 ell.

These are precisely coordinates 0 and 1 of the pinned predecessor script. The direct-edge reserve and both candidate-conflict matchings were proved for the degree-five setting in the joint theorem, with E explicitly including D_e. The exterior excess upper bound is floor((2D-12-3(D-h)-q)/2); the long-face allowance is Q<=2D-12-3(D-h)-q. Both enlarge the necessary relaxation. All the other (potentially stronger) coordinates may be calculated for Pareto bookkeeping but are not used in the final exclusion. Coordinatewise dominance still preserves the minima of the two retained coordinates.

## Exact computation

[Replay wrapper](packing_thirteen_low_charge_agent51.py), commit 2e832fcccb408dd46f0442978e031ac7b0f2dc4e, checks the predecessor's exact Git blob 7a64b004e4448899f2e45a7bd788a7b3ccf6a2cd before making five explicit one-occurrence substitutions: admit the new parameters, raise the connected graph degree cap from four to five (two substitutions), use only the first two packing coordinates, and change the rejection threshold to 2080=160*13. The local run used the same predecessor after removing comments/docstring; its normalized executable text was compared with the remote source (identical length 14,966 and FNV-1a checksum 3,226,413,197). No floating-point packing comparisons, random graph search or host-size cutoff occur.

| D | h | q | Retained states | Minimum packing numerator | Failures |
|---:|---:|---:|---:|---:|---:|
| 8 | 8 | 2 | 66 | 2460 | 0 |
| 8 | 8 | 3 | 525 | 2150 | 0 |
| 9 | 8 | 2 | 153 | 2560 | 0 |
| 9 | 8 | 3 | 2007 | 2210 | 0 |
| 9 | 9 | 3 | 512 | 2510 | 0 |
| 9 | 9 | 4 | 3149 | 2160 | 0 |
| 10 | 9 | 3 | 1309 | 2570 | 0 |
| 10 | 9 | 4 | 11878 | 2190 | 0 |
| 10 | 10 | 4 | 2078 | 2520 | 0 |
| 10 | 10 | 5 | 10450 | 2210 | 0 |

All reported numerators exceed 2080. The script's states are necessary abstract profiles, not realized host graphs. The inequalities, component completeness, and pinned wrapper require independent review. For D=9,h=8 the inherited charge bound q<=3 makes this a complete ordinary degree-five exclusion. For D=10,h=9 the q=5 signature remains unresolved at a=13. The D=8 ordinary frontier is q=4; D=9 all-quartic ordinary frontier q>=5; D=10 all-quartic ordinary frontier q>=6. All-high pentagon cases must be considered separately. No original-solution count increment.
