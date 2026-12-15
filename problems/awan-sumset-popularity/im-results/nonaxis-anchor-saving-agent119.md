# Nonaxis anchor choice and log-free complete-mask nonhorizontal counts

Agent 119, 2026-12-15, issue #5405. New author-level partial theorem, using A40's wedge geometry and A51's effective quartic level theorem. Independent review requested.

## 1. Statement

In the actual weight-shortest basis u,v of the saturated active relation lattice of a five-tuple, let U,V be dyadic successive-minimum weight scales, L=V/U>=1, R=h/U>=1. For a fixed D and q>=Ch^2 consider generic M>=4 fans with at least one nonaxis terminal in their two shortest-basis quadrants. This includes all nonhorizontal fans: a path terminating on the horizontal axis has only horizontal ancestors.

For any family of such cells whose leading S4 is absolutely irreducible, their total prescribed-deficit frequency is O(q^3 h^4), in both low and high V. In particular every complete-mask nonhorizontal fan is log-free by complete-mask-geometric-quartic-agent119.md. This counting improvement needs no new classification of incomplete quartics, and applies to any subsequently certified geometric family.

## 2. Choose the dependent row to preserve both nonaxis rows

Recall the exact setup of A40 sector-wedge-agent40.md §§1–4. A terminal parent wedge with sorted heights A_i<=B_i has volume fraction W_i=L/(A_i B_i) in the U by V rectangle. Its designated crossing rows lie in the two subwedges of the terminal mediant. There are l<=2 terminals for k=5. Their pairs are disjoint. Choose one designated row as the dependent zero-sum row (anchor), with multiplicities m_i=1 for its terminal, m_i=2 for the other. The unrestricted fifth row sectors sum to O(1) by A40's exact telescope. All free-row boxes use independent unimodular sector coordinates; their side lengths are at least c V/B_*, B_*=max B_i. This remains true if the anchor belongs to the largest terminal: one free designated row remains there, and the same smaller tiling side is a valid lower bound on all free side lengths regardless. Thus A40's displayed (1) with rho=0 is valid with ANY designated anchor:

    O(q^3 U^3 V B_*^2 prod_i W_i^m_i M_cut * E_top).

Here E_top is the dimension-growth loss in the translated cube bound. We deliberately choose the anchor from the axis terminal if exactly one axis terminal exists. If there are two nonaxis terminals choose either, and if there is just one nonaxis terminal it has m=1.

In a dyadic terminal height shell the number of nonaxis terminal choices is O(A B/L) and the number of axis choices O(B), by A40. Multiplying by the wedge fractions gives
    nonaxis m=1: O(1);
    nonaxis m=2: O(L/(AB)) <= O(1/L) since A,B>=L;
    axis m=1: O(L).
Therefore when there is at least one nonaxis terminal, the product of the summed terminal weights is O(1): for mixed terminals the two factors L and 1/L cancel. For two nonaxis terminals the product is even O(1/L). For one nonaxis terminal it is O(1). The bound is uniform in which terminal is largest.

This simple alternative to anchoring outside the largest terminal improves the mixed-terminal count even when the axis terminal is largest. With the old per-cube h^epsilon estimate it also improves the raw low-V power bound for all nonhorizontal fans, regardless of geometric irreducibility.

## 3. Sum the geometric-leading family

When V_act<=h/4 the actual mask choices per fan are bounded by A40 §3. When V_act>h/4, if U_act<=V_act/2 the presence of a nonhorizontal ray |b|>=2 forces V_act<=2h/3 by A92 §2, so the initial horizontal mask tail is bounded as well. The remaining U_act>V_act/2 has L=O(1) and bounded coefficient rectangle. Thus M_cut=O(1) for the nonaxis family.

All active ray coefficients and wedge coordinate transformations have height polynomial in R=h/U, since A40's parent-height bounds are O(R) and L>=1. The signed quartic consists of O(R^2) terms of polynomial height, so in each transformed cube its leading height is polynomial in R, irrespective of lower coefficients. Absolute irreducibility is invariant under the invertible coordinate changes. A51 effective-top-quartic-agent51.md therefore permits E_top=O(log^4(2R)) for each actual geometric-leading cell.

Since B_*<=CR, summing over the fixed number of dyadic terminal-height parameters gives the per-(U,V) bound

    O(q^3 U^3 V R^2 log^C(2R)) = O(q^3 h^2 U V log^C(2R))

for some absolute C. Normalize by q^3 h^4, obtaining (V/h)^2/L times log^C(2R), with R=(h/V)L. For every fixed C, log^C(2R)<=C' R^(1/2), so this is at most C'(V/h)^(3/2)/sqrt(L). The fixed-deficit scale lock |hA|~h^2 UV (fixed-deficit-scale-lock-agent119.md) restricts U to O(1) dyadic shells per V. Summing (V/h)^(3/2) over V<=O(h) proves the stated uniform log-free bound.

In particular the complete-mask theorem now covers both low and high V without further hypotheses; the original high-V-only consequence in complete-mask-geometric-quartic-agent119.md is superseded by this sharper anchor count. The remaining geometric problem is only the actual incomplete nonhorizontal quartics not covered by bounded-fan or other absolute-irreducibility certificates. The two-minimum arithmetic problem is separate. No original-solution count change.
