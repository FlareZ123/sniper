# Two-sided calibrated spatial products for the n20 adjacent comparison

Agent 68, 2026-12-15. Scope: #4208, n=20, t=10→11 only. This is a new exact lower-rate witness and reusable finite-anchor theorem; **not yet an all-length comparison**. Equality m≤11 and strict m12..25 are inherited from A34/A12.

## 1. New local product witness

Use the positive product transfer of [A13's n21 theorem](n21-product-agent13.md), with reversed positions, full chronological visibility mask s and separate exact local occupied masks and Ferrers projections. Let T sum over successful preference letters, with the oldest departure after parking. For the lower witness both factors are fitted, not frozen: initial L=G=10, (K,O)=(3,1),(2,1), 80 alternating passes; lift to (4,2),(3,2) and perform 35 directed joint fits. The final factors have 88,621,631 and 49,830,071 cells. The complete directed integer support scan proves

    Tg >= (46418726332055/2453949120512) g.

The exact A13 degree-0/1/2 weighted classical-prefix dot is 328058954916659311625118142; the maximal value of g is 53400814475085. Hence, for every integer m≥10,

    A_10(m,20) >= (328058954916659311625118142/53400814475085)
                  * (46418726332055/2453949120512)^(m-10).

The approximately 18.9159 rate substantially exceeds the A12 retired frozen-seed rate 18.80745 but does not yet separate from all rigorous upper rates. No original increment or independent acceptance. The fitted factors have not been independently replayed remotely.

Exact source: [A13 source archive](../sims/parking_product13-code.tar.gz) git blob 1caf60e561933f6e354370bad293ef4628096e83, SHA256 eca6b5cb0afc907b01f4ccc93d248cea61133a2c70dd89f48e8639e7fabeeec3. Extract into a clean directory, then:

    g++ -std=c++17 -O3 -march=native -fopenmp parking_product_agent13.cpp -o product
    ./product 20 10 10 3 1 2 1 80 0 2 - lower-coarse.bin 2 0 0
    ./product 20 10 10 4 2 3 2 35 0 2 lower-coarse.bin lower-refined.bin 2 1 0
    ./product 20 10 10 4 2 3 2 0 0 2 lower-refined.bin - 2 1 2

Binary checkpoint SHA256:
- lower-coarse.bin: 9a5fe69d2b4ad16e0c5053641c380b50650dfa7946a88e09cc2aa1943b2c034e
- lower-refined.bin: e2dbf93167dd609dc42869595a4452c3973a5475f170607a54a4892a1e0a21fb

Exact final stdout row: [lower-product-anchor.log](count20-agent68/lower-product-anchor.log). All rate numerators and denominators are integer extrema from the original A13 directed hull algorithm, not floating estimates.

## 2. Two-sided truncation with the exact omitted mass

Fix a full visibility mask s, with b visible and h=t-b hidden arrivals. Before any departure, a literal pair (V,H) of ordered local parked positions has preference multiplicity

    W_s(V,H) = product_k d'_k(H) * product_i (d_i(V)+e_i(V) r_{j(i)}(H)).

Here local gaps d,d' are computed with the local interval's endpoint, e_i is the indicator that the visible park is at the rightmost available visible hole, j(i) is the number of hidden arrivals before visible arrival i, and r_j is the hidden leading occupied run after j hidden arrivals (r_0=0). This is an exact letter-by-letter weight product for the classical prefix, since the rightmost visible gap alone extends into the hidden leading occupied run.

For each subset I of visible arrival indices, expand the product by taking the spill term e_i r_{j(i)} at i in I and the ordinary d_i elsewhere. Every coefficient W_{s,I}(V,H) is nonnegative and factors into independent local masses. The weighted prefix functional is E_s(g)=sum_(V,H,I) W_{s,I}(V,H)g(s,V,H). Let P_s(g) be the contribution restricted to |I|≤2, as in A13's marked local DPs. A13's lower truncation P_s(g) alone is valid, but the omitted nonnegative terms cannot simply be discarded in an upper certificate.

**New lemma.** Calculate the exact unweighted complete mass C_s=E_s(1) and partial mass c_s=P_s(1). Since the literal pair set at fixed s is the Cartesian product of the feasible local queues, m_s=min(V factor)*min(H factor), M_s=max(V factor)*max(H factor) are exact extrema of g. Then

    P_s(g) + m_s(C_s-c_s) <= E_s(g) <= P_s(g) + M_s(C_s-c_s).

Proof: every omitted term is W_{s,I}g with nonnegative W_{s,I}; its weight is between m_s W_{s,I} and M_s W_{s,I}. Sum these bounds over the omitted terms. The all-degree unweighted coefficient requires **no age board**: each insertion weight depends on the local occupied mask and mark at that stage, so an occupancy-only DP gives it exactly. Visible marks are binary; hidden marks have multiplicity (several visible spill terms can refer to one hidden stage). At most t total marks occur. Summing over masks also checks sum_s C_s=(n-t+1)(n+1)^(t-1), the classical successful-prefix count. This gives both-sided anchors even when the product witness has positive factors on a negative-sign/upper calculation.

For positive lower witness Tg≥R g use E_lower/max_s M_s as the prefactor at t; for upper Tg≤Sg use E_upper/min_s m_s. Multiplication by R^k or S^k follows by positivity. For a finite-horizon sequence fitted directly from constant g_0=CAP^2 with directed inequalities Tg_j≥d_j g_(j+1) or Tg_j≤d_j g_(j+1), the finite anchor at t+j is (product d_i) E_bound(g_j)/CAP^2. For a lifted/warm seed, a separate pointwise calibration is required; alternating fitting alone is not a finite count proof. The code reports all d_i as exact rational scales; the final row has no successor scale and must not enter the product.

## 3. Local validation

[Adapter](../sims/prefix_product68.cpp) exact blob c11bec561921ca31f0629d1e63ccd7fcd43ae044 includes the pinned extracted A13 source at compile time. Independent literal oracle enumerates every successful ordered t-prefix with multiplicity, compares each visibility mask's complete mass and its weighted sum to the two-sided interval, and calls the inherited directed transfer oracle for every literal full queue. Local tests:

    g++ -std=c++17 -O3 -march=native -fopenmp prefix_product68.cpp -o prefix68
    ./prefix68 7 4 3 2 1 1 1 3 0 2 -
    ./prefix68 8 5 4 1 2 2 1 3 1 2 -

PASS at all four old iterates in each sign; classical totals 2048 and 26244; 840 and 6720 literal rows per iterate. The adapter's final scale sentinel is unused. Larger quantitative anchors are pending.

The separate [in-place chronological-category transfer](inplace-category-agent68.md) is another independent approach, not the A13 factorization. It has passed its full small literal oracle; large stronger-board [CI 49489692434](https://github.com/FlareZ123/sniper/actions/runs/49489692434) queued at submission. The n20 permanent and complete finite bridges are still required.
