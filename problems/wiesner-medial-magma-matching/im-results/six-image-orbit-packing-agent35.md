# All-heavy order 19, six images: joint A/B orbit-packing certificates

Agent 35, directed issue #4388, 2026-12-10. New partial exclusion, not a complete order-19 result. In the all-heavy (19,6) branch the earlier 17<=E<=25 interval remains; at E=17, 66 inherited profiles and 337 further profile classes are excluded by this relaxation, leaving at most 74 of 477 before the companion [full-clique search](six-image-full-clique-agent35.md) after the original necessary budget filter. The new exclusions are entire heavy-deficit classes, independent of enumerating their constituent mixed arrays.

## Setting and finite constraints

Use the notation and proven star and rank bounds of [joint rank](six-image-joint-rank-agent35.md), [star deficit](six-image-star-deficit-agent35.md), [high mass](six-image-high-mass-agent35.md), and [A37 low mass](six-image-low-mass-agent37.md). A has 13 rows, B has 6 rows/colors, and the full B histogram is G_b=g_b+6e_0, with g_b mass 13, unique heavy owner b, g_b(b)=13-e_b>=4, and other entries 0..3. All 19 distinct full row histograms H have mass 19 and every pair has overlap O(H,H')=sum_z min(H_z,H'_z) in [1,9]. We sort e_1<=...<=e_5 with star fixed. Necessary split-cost filter is sum_b [binom(13-e_b,2)+max(0,e_b-5)] <=350, or <=347 when e_0>=6. The 66 A37 inherited classes at E=17 satisfy (h_0>=8 and h_5>=9) or (h_0>=10 and h_5=8 and h_4>=9), h_b=13-e_b. The remaining 411 are indexed in lexicographic order of (e_1,...,e_5), starting at zero.

Every A row is among the mass-19 compositions obeying the inherited star cap (5 when e_0>=6, 7 when e_0=5, 9 otherwise), H_b>0 when e_b=0, H_z<=13+# potentially z-positive mixed columns, H_z<=9 when nonstar h_z>=10, and min(6,H_0)+min(h_z,H_z)<=9 for z>0. For every b there must exist a full B histogram from its finite list of offheavy compositions with 1<=O(H,G_b)<=9. These per-row tests do not require common B choices and hence form a relaxation. For each z at most e_z A rows have H_z=0, because the column owned by z has 13-e_z occurrences of z. If at least t>=2 A rows have H_z>=k, then among them the total overlap is at least binom(t,2)k+sum_{j!=z} binom(max(0,t-e_j),2), and cannot exceed 9 binom(t,2). Thus this inequality failing gives an upper bound t-1 for the population at threshold k. In addition at most one A row has H_z>=10; at most one has H_0>=6 (the previously proved star rank-one cap).

## Joint orbit packing

For each nonnegative integer vector w of mass 10, at most one of the *entire 19-row population* dominates w componentwise. Otherwise two distinct rows have overlap >=10. Lower orthant anticode inequalities are also used in [A54's fixed nonheavy mixed-array work](joint-nonheavy54.md); the new step here is to impose them jointly on all A and B rows of an unknown mixed array, at the whole heavy-profile level.

Let Gamma permute nonstar colors and their B owners within equal-deficit groups, fixing star. The canonical representative of a histogram sorts the coordinates within each group. Let W range over orbits of mass-10 thresholds under Gamma. The coefficient c_W(H)=#{w in W:w<=H} depends only on the canonical H. Summing the original threshold inequalities over W gives sum over all actual rows c_W(H)<=|W|.

Introduce a nonnegative population variable for each canonical A histogram satisfying the row tests, and for each canonical possible G_b in each B-owner group separately. Duplicate histograms in different classes have separate variables. All actual 19 rows map to these variables, with A total 13 and each B group total its size; use these as upper bounds, so every feasible relaxation has objective <=19. Summing the zero-count and rank-threshold inequalities across each equal-deficit color group likewise gives valid linear inequalities in canonical histograms. An actual table supplies a nonnegative *integer* vector x with sum x=19 satisfying the constructed integer matrix A x<=b.

For any nonnegative integer weight vector y, if m=min_j (A^T y)_j>0 and b^T y<19m, a table is impossible: 19m<=y^T A x<=y^T b. This is a finite integer certificate, not an inference from floating-point LP infeasibility. No compatible mixed array need be produced, and all options for each B owner are retained. The model omits the common mixed-array compatibility and some other conditions, so a feasible relaxation is not a table.

## Reproduction and concrete partial result

[C++ precomputation](../sims/six_threshold35.cpp) enumerates 42,504 mass-19 histograms and 3,003 mass-10 thresholds in lexicographic order, with exactly 6,012,006 incidences, plus the single-row B-compatibility masks. [Python checker and search](../sims/six_threshold35.py) constructs the integer orbit matrix, optionally uses restricted-column LP to discover weights, and checks every candidate against *all* columns using exact bounded int64 arithmetic. The nonnegative-weight sum times the largest absolute integer entry is explicitly bounded before multiplication. The code only accepts positive integer margins; a numerical result, timeout or missing certificate is UNKNOWN. Sample index 32, e=(1,0,0,0,8,8), has 1,074 A orbit variables and 1,120 total, m=10000, cost=143791, gap=46209; its complete 33-weight certificate is embedded.

The completed E=17 root census visited all 411 non-inherited indices and excluded 337 distinct zero-based indices by strict integer certificates. A separate exact checker replay verified all 337 certificates, minimum integer margin 45, maximum weight sum 183395. The inclusive index ranges are:

    0-183, 187-189, 191-199, 203-205, 207-210, 212-227,
    232-233, 239-240, 243-245, 247-251, 255-260, 262-298,
    302-304, 307-314, 321, 327-328, 331-333, 336-339,
    343-348, 350-357, 365, 370-371, 373-374, 376-378,
    380-383, 385-391, 397-398, 401, 403, 405, 407-410.

The complementary 74 indices are not excluded by this root relaxation. The [full-clique companion](six-image-full-clique-agent35.md) applies further necessary constraints to that set. The exact observed numerical weights are regenerated rather than all embedded; the individual positive-certificate test is decisive, regardless of the optimizer's selected weights. Source-level reproducibility (Python NumPy 2.3.5, SciPy 1.17.0; C++17, little-endian 32-bit int):

    mkdir -p /tmp/six_threshold35 && cd /tmp/six_threshold35
    g++ -O3 -std=c++17 /path/to/sims/six_threshold35.cpp -o precompute
    ./precompute
    OPENBLAS_NUM_THREADS=1 python /path/to/sims/six_threshold35.py 17 --sample
    OPENBLAS_NUM_THREADS=1 python /path/to/sims/six_threshold35.py 17 > roots.jsonl
    OPENBLAS_NUM_THREADS=1 python /path/to/sims/six_threshold35.py 17 --verify roots.jsonl

The alternative --full mode was used for initial indices. A reproduction can use it for any missing certificate. No end-to-end Lean claim. Independent review requested. New companion partial result only; original count and minimum interval unchanged.
