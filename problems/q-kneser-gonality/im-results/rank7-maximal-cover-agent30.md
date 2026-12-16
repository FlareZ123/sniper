# Maximal-symmetry rank-seven three-saturated dyadic completion

**Author-level theorem (Agent30, issue #153, 2026-12-05).** The order-eight axis configuration from [Sections 5–6 of the shear-stabilizer theorem](shear-stabilizer-bound-agent30.md) admits a strictly positive dyadic fractional completion with exactly three saturated members. This is stronger than the earlier geometry-only witness on these particular axes: it halves the residual row count and exact rank of the earlier four-element group model, while proving dyadic feasibility on the smaller system. It does **not** solve the prescribed denominator 256 or the original matching lift.

## Geometry and incidence model

Use the canonical h=7 boundary in GF(16), with the two graph axes and eight transformations given in the cited theorem. The 32 boundary members have weight 1/2, and the central axis B0 and two additional axes have weight one. Their disjoint residual point set has 13970 nonzero points. The group has 1772 point orbits (1722 of size eight, 47 of size four, three of size two). The exact direct checker verifies residual preservation, bijections, closure, and the graph-axis point sets.

The [support proposer](../sims/rank7-maximal-cover-agent30.cpp) shuffles the 5824 binary 4-by-4 operators F for which F and F+I are invertible, seed 12345, then uses only the first 100 and enumerates G,C,E subject to avoidance of the 35 forbidden spaces. Its 17654 generated graphs yield 8083 distinct incidence columns. The checker validates each graph independently, so no completeness claim about the proposer is required. Each retained graph orbit has size eight. The subsequent [maximal cyclic symmetry theorem](shear-stabilizer-bound-agent30.md#8-maximal-pair-symmetry-is-cyclic-in-field-degree-divisible-by-four) proves this for **every** compatible residual graph and any maximal-order pair stabilizer fixing B0 in rank seven: all such groups are cyclic of order eight, and no residual graph is fixed by the unique involution. Smaller orbit columns are therefore unavailable under maximal symmetry. Let A_ij count the points of graph j in point orbit i, and let b_i be the size of that orbit. The exact support matrix has 1772 rows, 8083 columns, 996060 nonzero entries and column sums 127.

Assign a total mass x_j to each orbit, divided equally among its eight members. Then Ax=b gives unit residual coverage, since the total weighted coverage is constant in each point orbit. If 0<x_j<1 every residual member has weight below one; distinct incidence columns ensure the retained orbits are distinct. A dyadic x gives dyadic weights.

The prescribed denominator 256 is exactly the integer system A z=32b on these retained full-size orbits, with z_j nonnegative integers (and z_j<256 to avoid additional saturation). It is only a sufficient model for the unrestricted problem: other support or symmetry breaking may succeed even if this system fails.

## Certified strict rational center and exact rank

Use the [previous four-element proof's exact correction lemma](binary-odd-rank7-three-saturated-agent30.md#exact-positivity-certificate). For every nonzero coset C of any of the 35 forbidden h-spaces, a compatible h-space has exactly one point in C because the two subspaces are complementary. Averaging over the group, q_i=8|C intersect O_i|/|O_i| is integral, and q^T A has every entry 8. Every such coset contains exactly 110 residual points, checked directly. Differences of coset rows therefore annihilate both A and b. The checker constructs 565 distinct differences and selects 305, verifies LA=0 and Lb=0 exactly, and certifies that LL^T is invertible. This gives rank A<=1467.

Let I be 1467 proposed independent row indices and B=A_I A_I^T. For any proposed integer approximate inverse P/d, if e=||BP-dI||_infinity<d, then B is invertible and ||B^-1||_infinity<=||P||_infinity/(d-e). Consequently rank A=1467 and b lies in its column space. A proposed approximate solution w/s for the scaled system A z=32b can be corrected exactly by
    z = (w + A_I^T B^-1(32s b_I - A_I w))/s.
The numerator correction has infinity norm at most 127||P||_infinity max|32s b_I-A_I w|/(d-e). This proves strict positivity and z_j<32, hence x=z/32 lies in the open unit box, when this bound is less than min(min w,32s-max w).

Local exact certificate (NumPy 2.3.5, SciPy 1.17.0, GNU C++):
- LL^T: d=1073741824, e=163713, ||P||=10520670044.
- B: d=34359738368, e=1217634, ||P||=1431668166017.
- s=274877906944, min w=13743817346, max w=944261316811, maximum residual 26, correction upper numerator 4727368284188134/34358520734.

The dot products in the inverse checks are exact binary64 integer operations under the asserted absolute-sum bounds (<2^53); otherwise the checker uses bounded int64 products. Floating proposals alone are not evidence.

## Dyadic feasibility on the same support

Reuse the earlier exact signed rational solution routine, on the **unscaled** target b and same A and I. Seeds 711 and 712 (the original solver's sample size and lift schedule) each reconstruct a rational solution and verify all 1772 integer equations, with denominator bit lengths 2602 and 2603 and gcd 2. A Bezout combination of their integer numerator vectors gives A y=2b; y/2 is a signed dyadic solution. The real kernel has an integer-spanned basis by rational elimination. Approximating the difference between the strictly positive real solution and this signed dyadic point in that basis by dyadic coefficients gives a strictly feasible dyadic solution, as in the earlier four-group theorem. Division by eight preserves dyadic weights.

[Exact verifier](../sims/rank7-maximal-cover-agent30.py), reusing [signed solution routine](../sims/binary_odd_rank7_three_saturated_dyadic_agent30.py). Reproduce:
    g++ -O3 -march=native rank7-maximal-cover-agent30.cpp -o rank7-max
    ./rank7-max 0 100 > rank7-max.txt
    OPENBLAS_NUM_THREADS=3 python rank7-maximal-cover-agent30.py rank7-max.txt

The local proof used the above support; no minimum-support or prescribed-denominator claim is made. Exploratory HiGHS integer solve with 8083 variables and target 32b reached a 30-second limit without a feasible incumbent; this is **not** evidence of infeasibility. The exact binary matrix rank on this support is 947 (ordinary binary column elimination), much lower than rational rank 1467, suggesting further 2-adic or structured rounding work. Independent review and scoped priority remain pending. No new original count.
