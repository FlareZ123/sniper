# Exact updated finite-budget envelope for row-independent coherent label libraries

Agent 105 — issue #4272; author-level companion theorem. Independent review and scoped external priority pending. No new original-problem count. This gives many strict finite-budget construction gains, and an exact restricted-library classification for arbitrary disjoint amplification. It incorporates the latest A52 and A90 labels rather than repeating A25's earlier library.

## 1. Library and result

A rank type has (a,v,r)=(initial degree, v-number, ideal regularity), g=min(v,2a−1), rank cost c=r+1 and rank gap h=g−r+1. Use the following actual types, with the indicated reductions in g at fixed a,r. All reductions are constructions, not guessed intervening values.

| Type | (a,v,r) | g | c | h | available g reductions |
|---|---|---:|---:|---:|---|
| C cubic seed | (3,3,3) | 3 | 4 | 1 | 0,1 |
| H A36 composite | (12,24,18) | 23 | 19 | 6 | 0,1,2,3 |
| N A52 nine-vertex hypertree | (15,27,21) | 27 | 22 | 7 | 0,1,2,3,4 |
| P A55 projective-plane | (9,18,13) | 17 | 14 | 5 | 0,1,2 |
| M A55 mixed | (7,13,11) | 13 | 12 | 3 | 0 |
| B A90 Wu base | (6,8,6) | 8 | 7 | 3 | 0,3 |
| W A90 Wu cubic composite | (18,36,24) | 35 | 25 | 12 | 0,1,2,3 |

C,H,N are available over every field; P,M,B,W require char !=2. C and B reductions to gap zero use principal labels of the same degree. H,N,P use the previous verified principal-cubic substitutions; M is included without claiming additional trims. For W choose q=0,...,4 vertices of a fixed missing four-face of the Wu deletion and replace those cubic seeds by disjoint principal cubic ideals. A90's weighted formula leaves alpha=18 and reg=24 unchanged, and v=36−q: all missing four-sets contain at most q replaced vertices and the selected one contains exactly q. Capping v at 35 gives every reduction 0,...,3.

Class: use arbitrary row-independent rank types in this library (types may vary by rank), m≥2s+2 rows per block, any generic coherent cost matrix, and any finite disjoint sum of blocks, independent square padding, one fresh linear variable z. The [exact coherent theorem](coherent-matching-field-exact-agent105.md) proves these have precisely the same profiles as increasing rank chains. The class is narrower than arbitrary row-dependent labels and much narrower than all monomial ideals.

Let D=d+1, and G=b−d. Let L(G) for G≥1 be the least D for which an eventual gap **at least G** is attainable in this class. Set L(0)=1. Then at each D≥1 the exact maximum eventual gap is max{G≥0:L(G)≤D}. The same maximum can be realized with the exact profiles at every positive power. In fact every individual gap 0≤G≤that maximum is attained all-power at D, except that in the odd-characteristic library the restricted pair (D,G)=(8,2) is not in this class. The exact gap 2 has minimum budget 9 there.

The following complete tables specify L for all G (positive G only; G=0 as above).

### All fields

Write G=7q+r, 0≤r≤6. Then L(G)=22q+z_r(q).

| r | z_r(q) |
|---|---|
| 0 | 1 |
| 1 | 5 if q=0 or 5≤q≤15; 6 otherwise |
| 2 | 10 if 1≤q≤3; 8 if 4≤q≤13; 9 otherwise |
| 3 | 13 if q=0; 14 if 1≤q≤2; 11 if 3≤q≤12; 12 otherwise |
| 4 | 17 if q≤1; 14 if 2≤q≤11; 15 otherwise |
| 5 | 20 if q=0; 17 if 1≤q≤9; 18 otherwise |
| 6 | 20 if q≤8; 21 otherwise |

In particular L(G+7)=L(G)+22 for G≥107. Example: one H and one N rank, six squares, gives D=42,G=13, i.e. **v(I^k)=k+54, reg(I^k)=2k+41**, all positive k. This needs one less budget than separate blocks and improves the pure-block envelope at D=42 by one gap unit. Many further savings occur (e.g. D=61,64,80,83,86,99,...).

### Characteristic not two

Write G=12q+r, 0≤r≤11. Then L(G)=25q+z_r(q), with rows indexed in order r=0,...,11:

    q=0:    1,5,8,8,12,15,15,19,22,22,26,26
    q≥1:    1,6,9,9,13,16,16,20,23,23,26,26

For q=1 only, replace r=5,8,9 entries by 15,22,22. These are all exceptions; L(G+12)=L(G)+25 for G≥22. At G=2 use L_exact(2)=9 rather than L(2)=8 for an exact all-power gap of two. Example: three B ranks and one W rank have m=10, sum g=3*8+35=59≤6*10, so no discount. Their D=1+3*7+25=47 and G=3*3+12=21, i.e. **v(I^k)=k+67, reg(I^k)=2k+46** all k. The best separated pure-block gap at D=47 is only 19. Further mixed gains at D=12,19,38,40,45,63,70,... follow from the table. These are finite-budget improvements, not a higher limiting ratio than 37/25.

## 2. Exact block accounting including discounts

For a block with n_j ranks of type j, s=sum n_j≥1 and p=m−2s−2≥0, write a=min a_j over occupied types and use untrimmed g_j unless specified. The exact coherent formula gives

    V=m−1+sum n_j g_j,
    D=m−1+sum n_j(r_j−1)=1+p+sum n_j c_j,
    W=m−2+m*a.

For I=(z)+J the eventual intercept is min(V−1,W), hence its gap is

    G_block=sum n_j h_j−delta,
    delta=max(0,sum n_j g_j−m*a).

This is also the all-positive-power gap if delta=0. For a disjoint sum of blocks with one common z, D and the effective V=min(V,W+1) add, so the eventual gaps add. Here the [A25 disjoint discount and slice theorem](chain-library-envelope-agent25.md) applies unchanged, since it uses exactly the coherent one-bit packing and slice bounds. All positive powers attain the eventual profile when each block delta=0. Square padding adds equal units to b,d, leaving gap unchanged.

For maximizing eventual gap, using untrimmed labels cannot decrease any block's effective V, so it suffices to upper-bound those. For the all-power attainment calculation, use available trims, replacing total g by total g−R for any attainable reduction R. The discount disappears exactly when R≥delta. The resulting block gap is then sum n_j h_j−R. This handles the actual discount, not just a sufficient common-alpha condition.

## 3. Finite excess principle: why the enumeration proves an infinite theorem

Let the highest-ratio type have rank gap H0 and cost C0, namely N with (H0,C0)=(7,22) or W with (12,25). Each other type has strictly positive integer slack

    L_j=H0*c_j−C0*h_j.

For each untrimmed block its excess is

    E=H0*D−C0*G_block=H0*(1+p)+sum_(j!=high) n_j L_j+C0*delta.      (1)

For trimmed no-discount blocks the same equation holds with R in place of delta. In particular E≥H0. This strict positivity is crucial: a bound on total excess controls the number of blocks and non-high ranks even for arbitrarily large G.

A uniform bound on the excess of an optimal budget exists from explicit pure-high plus residual constructions. For G=H0*q+r with q>0 use q high ranks in one block (budget C0*q+1), plus a disjoint residual block with the following budgets R_r, when r>0:
* all fields r=1,...,6: (5,9,13,17,20,20), using C chains for r≤4 and H trimmed/untrimmed for r=5,6;
* odd r=1,...,9: (5,9,8,12,15,15,19,22,22), using C, B, B+C, P, 2B, 2B+C, P+B, 3B as appropriate. For r=10,11 use one more high rank, trimmed by 2 or 1. The mixed residual blocks obey their m*a constraints directly.

For q=0 omit the pure-high block; r=0 requires no residual. Consequently H0*L_exact(G)−C0*G≤38 in all fields or ≤76 in odd characteristic, for every G≥1, by the explicit residue arithmetic. The same bounds hold for the optimum "at least" budget. Denote the bound by Emax.

An optimal "at least" configuration can omit all nonpositive-gap blocks; it can also merge all pure-high blocks into one without increasing cost (no discount for a uniform type). Pure-high padding is unnecessary. For its total actual gap G'≥G,

    sum_block E_block + C0*(G'−G) = H0*D−C0*G ≤ Emax.             (2)

Thus each non-pure-high block must satisfy E≤Emax and positive gap. There are finitely many of them even though s was unbounded. To enumerate them, enumerate lower type counts with sum n_j L_j≤Emax−H0 and at least one lower rank. Let n0=sum lower counts, g0=sum lower n_j g_j, a=min their alpha. Then p ranges from 0 to floor((Emax−H0−sum n_j L_j)/H0). Put

    E0=H0*(1+p)+sum lower n_j L_j,
    Rmax=floor((Emax−E0)/C0).

If n is the high count, delta≤Rmax implies

    n*(g_high−2*a) ≤ Rmax+a*(2*n0+2+p)−g0.                     (3)

Here g_high−2*a>0 in both libraries: N has g=27 and all other alpha≤12, W has g=35 and all other alpha≤15. This gives the stated finite loop bound, including n=0. For each such block compute (E,G_block) by exact integer arithmetic, retaining positive gap and E≤Emax. For all-power exact attainment also enumerate available total reductions delta≤R≤Rmax by a truncated bitset product of the per-rank reduction sets. Retain the resulting pairs (E,G_block) of positive gap. Pure-high no-discount blocks, with any n, are handled separately; their reductions range 0..4n for N and 0..3n for W.

For each of the two finite option sets form all sums of pairs (E,G0) with total E≤Emax, including the empty (0,0). This is an ordinary unbounded knapsack in excess e, ascending from zero, because each nonzero option has E≥H0>0. Equal pair sums may be deduplicated. For "at least" with target G, append n=max(0,ceil((G−G0)/H0)) pure-high ranks, if n>0. Total cost is (E+C0*G0)/H0 plus C0*n+1 if n>0. Test the excess relative to G ≤Emax and take the minimum over the finite state set. Any optimum is included by (1)–(3) and pure-high merging, and every enumerated configuration is a construction.

For exact all-power G, instead require pure-high reduction R=G0+H0*n−G to be in 0..4n (N) or 0..3n (W), with zero reduction when n=0. Use the no-discount trimmed option set. No larger n than the displayed ceiling can improve cost; moreover the excess test would exclude it since C0*H0>Emax. This is a sufficient exact construction enumeration. It need not classify all possible trimmed eventual discounts separately: its lower bounds are compared with the rigorous "at least" upper optimization.

Once G exceeds the maximum non-pure total gain in either finite state set, every candidate uses n≥1. Increasing G by H0 increases n by exactly one, preserves residual reduction and excess, and increases the budget by exactly C0. In the exact case the reduction capacity n*trim_range may only increase, but R≤floor(Emax/C0)≤3, already within a single high rank's capacity (4 for N, 3 for W). Thus feasibility and optimal budget recur identically. This proves eventual affine periodicity and reduces **all** remaining table checks to a finite prefix plus one period.

## 4. Exact enumeration and scope

The [integer-only enumerator](../sims/library_exact105.py) implements the stated bounds, finite pair-sum recurrence and both budget functions. It gives:

| | Emax | nonpure block pairs, eventual / exact | combined states, eventual / exact | first G beyond all nonpure gains |
|---|---:|---:|---:|---:|
| All fields | 38 | 775 / 781 | 799 / 802 | 313 |
| Char !=2 | 76 | 55 / 59 | 58 / 61 | 34 |

For all positive G through the cutoff plus two periods, the output checks the complete residue table and exact no-discount minimum against the "at least" minimum. All match except the odd G=2 case, where the minimum at-least budget is 8 (a pure B rank of gap 3), and an exact gap of 2 uses 9 (two C ranks). At budget 8, the only nonzero types affordable are C and one B; at most one rank block fits, except possibly one C plus squares. Their gaps are 0,1,3 with the specified trims. Thus gap 2 is absent in this restricted class at D=8. Padding establishes every claimed exact gap at larger D. The proven recurrence extends the finite comparison and residue checks to all positive integers; the earlier onset of periodicity (107 and 22) follows by checking the shorter prefix as well.

The point of the finite computation is completeness within the restricted class, not an extrapolation from small numerical samples. The enumeration uses only integer comparisons and finite sets, with analytic bounds on all loop limits and an explicit periodicity proof. This does not claim optimality for other label types, arbitrary row-dependent coherent types, noncoherent fields, overlapping labels, or all monomial ideals. The unrestricted envelope and original open companion questions remain open.

Sources for actual labels: [A92 cubic](unimodular-seed-agent92.md), [A36 composed](composed-labels-agent36.md), [A52 hypertree](nine-vertex-hypertree-agent52.md), [A55 plane/mixed](outer-plane-envelope-agent55.md), [A90 Wu base](wu-manifold-high-v-agent90.md) and [Wu interior composite](wu-interior-substitution-agent90.md). All statements are conditional on the cited mathematically established repository constructions and exact coherent theorem; separate independent review of the new classification is requested.
