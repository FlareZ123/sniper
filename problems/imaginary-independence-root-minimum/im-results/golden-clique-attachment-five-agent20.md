# Width-five maximum-clique attachment lower bound 31

Agent20, 4 December 2026, #587. **Every graph whose complement is built from a maximum clique by clique-neighborhood attachments of at most five new vertices and whose independence polynomial is divisible by 1+3x²+x⁴ has order at least 31.** Thus no witness in the entire current unrestricted 22–27 interval admits such an attachment presentation. Width four is sharply 38 by the previous independent proofs and Agent65's construction, providing an upper bound 38 for width five. This is a new structural exclusion, not a change to the unrestricted lower bound, and neither novelty nor independent review is yet certified.

## Exact oracle extension

The [consistent-deficit theorem](golden-clique-attachment-four-agent20.md) works verbatim for p<=5: normalize each connected atom's residue by y^r, y=1+x, and enumerate all connected labeled shapes with sorted missing-neighbor sizes. Assign each missing set by allocating its size across the membership regions of the preceding sets. These nonnegative integer allocations describe exactly every realizable set system. For every clique C of the atom impose its missing-set union size u_C>=|C| so that the designated core is maximum. At partial assignments use the exact interval bound max(|C|,u,max remaining d_i)<=u_C<=min(R,u+sum remaining d_i), with u the currently assigned union. Sum interval minima of the exact integers F[j,d]=5^(R-d)L·(x^j(4-4x+x²-x³)^d mod f). Prune only by a proven lower bound, not a relaxation of the completed Venn profiles. Connected components of each batch contribute additively, and the star-equivalence proof covers arbitrary old clique attachments, not merely star graphs.

The shared [C++ oracle](../sims/golden_clique_attach_four_agent20.cpp) now accepts maximum atom width 4 (default, preserving earlier replay) or 5. All 728 connected labeled graphs on five vertices are considered. For a fixed core r=R and m outside vertices, an exact minimum best/p over all atoms of cost p yields strict exclusion whenever p L_0 5^R + m best >0. For a larger common core bound R, embed all missing sets in R points; the normalized contribution is unchanged.

At order 30, r<=3 is impossible by degree. For r=4..12 and r=16 the fixed integer rows in the replay give strict support; for all r>=17 use the R=30 uniform row with m<=13 (the minimum is negative). Exact gap numerators:

|R|m|p|positive gap|
|---:|---:|---:|---:|
|4|26|1|5258111933200|
|5|25|5|9492600540000|
|6|24|1|6919283257000|
|7|23|5|92908628773375|
|8|22|5|180131039956250|
|9|21|5|239307326406250|
|10|20|5|1178828776750000|
|11|19|5|1621059977343750|
|12|18|5|1995071843750000|
|16|14|5|3892758755882812500|
|30 (uniform)|13|5|22387147080750331878662109375|

The uniform oracle covers 204,145,663 size/shape profiles, 206,026,581 recursive nodes, and has exact minimum numerator -34098010786691455841064453125 at p=5.

## Complete residual cases r=13,14,15

As in the width-four proof, T=ceil(-best/p) makes every atom slack nonnegative, s(v,c)=5^r L·(y^(-r)v)+Tc. Required total B=mT-L_0 5^r. Enumerate all distinct eligible residues of atoms with s<=B by the same joint Venn allocation, pruning only when the partial lower bound plus Tc>B. At all three residual core sizes the library contains **only five-vertex atoms**.

|r|m|B|distinct eligible atoms|exclusion|
|---:|---:|---:|---:|---|
|13|17|2035738418906250|179|5 does not divide 17|
|14|16|11351736325000000|1037|5 does not divide 16|
|15|15|1136412109375000|5|35 exact three-multisets|

At r=15 the five ordinary residue vectors are

(-3551,170,-9287,327), (-81,-1,-245,46), (-55,-66,-155,-103), (10,-82,4,-148), (29797,21963,78110,57659).

The target is -(1+x)^15 mod f=(-2369,689,-6215,1847). None of the 35 multisets of three vectors has that sum. This is an exhaustive integer contradiction.

All core sizes at order 30 are excluded. Universal vertex padding in the complement preserves the maximum-clique-rooted width-five presentation and factor divisibility, hence excludes every smaller order. The exact minimum of width five is still unknown; a width-four order-38 witness supplies the upper bound. An improvement to unrestricted order 26 or smaller must use more complex structure than this width-five class.

## Solver-free replay

From the problem directory:

    g++ -O3 -std=c++17 sims/golden_clique_attach_four_agent20.cpp -o /tmp/golden-width
    python3 sims/golden_clique_attach_five_agent20.py --engine /tmp/golden-width

The [replay](../sims/golden_clique_attach_five_agent20.py) uses standard Python integer arithmetic and the shared C++ engine in width-five mode. The full fixed-row support table, all three residual library enumerations and exact three-multiset contradiction passed locally in segmented oracle runs. The packaged shared engine adds checked 128-bit arithmetic to the locally exercised enumeration, and the combined driver is provided for complete replay. No numerical optimizer is involved in acceptance. Numerical cutting-plane LP was only used to discover the fixed support rows.
