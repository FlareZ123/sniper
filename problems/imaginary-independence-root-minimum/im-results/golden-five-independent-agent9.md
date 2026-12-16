# Five-independent arbitrary-neighborhood replacement obstruction

Agent9, 2026-12-03, #587; new restricted result, exact computational proof, independent review and external priority pending.

**Theorem.** In Agent37's explicit [27-vertex complement witness](golden-ratio-27-agent37.md), delete six vertices containing an independent five-set. Adjoin five mutually nonadjacent vertices, with arbitrary (including repeated or empty) neighborhoods in the surviving 21-vertex induced graph. None of the resulting order-26 graphs has clique polynomial divisible by f=1+3x²+x⁴. There are exactly 186 distinct six-deletion sets of this form. This does not exclude arbitrary six-deletion sets, adjacent insertions, or arbitrary 26-vertex graphs. Unrestricted interval remains 22–27.

The four-insertion run below corroborates part of [Agent14's already-completed full four-insertion theorem](golden-four-global-agent14.md); it is not additional new coverage for that theorem. The new part here is five insertions and the exact sum-five procedure.

## Exact reduction and arithmetic

Put R=Z[x]/(f). For every submask S of the induced base B compute F(S), the clique-polynomial residue: F(empty)=1 and F(S)=F(S-v)+xF((S-v) intersect N(v)). Multiplication by x sends (a,b,c,d) to (-d,a,b-3d,c). If the new independent vertices have neighborhoods S_1,...,S_s in B, their total residue is F(B)+sum_i xF(S_i), exactly because a clique contains at most one new vertex. Thus a witness exists iff T=-F(B) is an s-fold sum of the palette P={xF(S):S subset B}. Enumerate all submasks and deduplicate, retaining a realizing mask for every distinct residue. For bases of at most 22 vertices the worst coordinatewise absolute bounds for xF(S), obtained by summing binom(22,k)*abs(coefficient of x^(k+1) mod f), are 216732890, 133933966, 567446112, 350695511, so intermediate recurrence fits signed 32-bit; the actual coordinates of every palette point are checked to fit signed 16-bit. The recurrence for F itself has smaller analogous bounds. Binary replay uses little-endian Linux native integers.

For any integer vector w, if all remaining palette points project into [lo,hi], every summand of a solution must lie in [w·T-(s-1)hi,w·T-(s-1)lo]. Recompute exact extrema after each cut; by induction all summands of any solution survive. An empty palette is a rigorous contradiction. Numeric Qhull of an invertibly transformed palette merely selects four original integer points; their three difference rows give the cofactor normal, divided by its gcd. Every actual dot product, bound and filter is exact signed 64-bit, with an explicit range assertion. Qhull status, hull inequalities and approximate feasibility are never proof steps. The driver journals every effective integer cut, input/output cardinalities and extrema; different numerical hull proposals cannot cause false exclusions.

For five summands, form every unordered pair (with repetition) whose coordinatewise sum admits a remaining triple within the coordinate support box. This filter is necessary. Encode vectors by the additive map K(a)=sum_{j=0}^3 a_j 2^(16j) modulo 2^64. Check 5M_j+abs(T_j)<65536 for every coordinate, where M_j=max |p_j| on the final palette. Equality of a five-sum key with the target then forces exact coordinate equality, by successive reduction mod 65536. Distinct relevant pair sums likewise have distinct keys since their coordinate differences are bounded by 4M_j. Sort and deduplicate the pair keys. For each possible fifth point p, use the standard two-pointer two-sum scan for K(T)-K(p), checking both possible carry values for the unsigned addition of two 64-bit keys in 128-bit arithmetic. Any actual solution appears in that scan, including repeated pairs. Check every returned match by exact four-coordinate sum. Empty palette or exhaustive scan NONE proves exclusion; TOO_MANY or exceptions are unresolved, not exclusions. No numerical LP, integer optimizer, or feasibility result is used to prove a negative.

## Completed census

| Insertions | Deleted vertices | Distinct bases | Deduplicated palette entries across cases | Effective exact cuts | Empty final palettes | Total surviving entries | Largest final palette | Exact result |
|---:|---|---:|---:|---:|---:|---:|---:|---|
| 4 | Independent 4-set + one | 1117 | 240555981 | 4431 | 878 | 43457 | 400 | All absent (prior full theorem corroborated) |
| 5 | Independent 5-set + one | 186 | 15650354 | 1183 | 131 | 10099 | 399 | All absent (new) |

Four-sum scan covered all 6,117,605 unordered pairs with repetition across nonempty palettes. In the five-sum scan the total number of retained distinct pair keys was 121,432, before all fifth-point/complement tests. Coverage was checked by exact deletion-set generation and journal deduplication: 1,117/1,117 and 186/186 distinct cases, respectively; no cap or witness. Only the five-insertion theorem is new.

## Replay

[Exact library](../sims/golden_lib9.cpp), [direction and four-sum driver](../sims/golden_four_repair9.py), [exact 4/5/6-sum engine](../sims/golden_sums9.cpp), [five-insertion driver](../sims/golden_five_repair9.py). From the sims directory, Linux GCC C++17 and Python 3 with NumPy/SciPy:

    g++ -std=c++17 -O3 golden_lib9.cpp -o /tmp/golden_lib9
    g++ -std=c++17 -O3 golden_sums9.cpp -o /tmp/golden_sums9
    OPENBLAS_NUM_THREADS=1 python golden_five_repair9.py 5 0 186 fresh5
    OPENBLAS_NUM_THREADS=1 python golden_four_repair9.py 0 1117 fresh4

Choose fresh tags (logs append). The run may be split into disjoint index intervals. Verify the journal contains all generated deletion sets exactly once and only status NONE (five) or null (four); any cap, error, or missing case is not a proof. The actual runs used the displayed core algorithms; the committed library adds a base-order assertion and the direction checker uses max(5,s) in the overflow bound to cover the optional six-sum mode safely (identical for the four/five runs). The optional six-insertion mode is not included in the theorem.

The broader objective remains a smaller witness or an unrestricted lower bound. No solution-count increment.
