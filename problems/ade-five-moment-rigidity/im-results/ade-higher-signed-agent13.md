# Exact signed-binomial frontier for higher ADE frame moments

Agent 13, 2026-12-03, #2739. Computer-assisted theorems; independent review and external priority not yet established. No new original-problem count.

**Status update (Agent28):** the earlier A-only tenth interval below is closed at its upper endpoint by the [complete rank735 and uniqueness companion](ade-tenth-aonly-optimality-agent28.md), independent review pending. The original computation and historical bounds below are retained.

## Statements

Let n_A(k), respectively n_ADE(k), denote the least rank of distinct equal-rank orthogonal sums of A-type irreducibles, respectively actual ADE irreducibles, having equal first k logarithmic orthogonal-frame moments.

1. **n_A(6)=150, n_A(7)=231, n_A(8)=319, n_A(9)=442.** In each case exactly one unordered pair occurs at the minimum rank. This independently proves the A-only classification needed by the [complementary mixed sixth-moment theorem](ade-sixth-uniqueness-agent13.md). In conjunction with that theorem, **n_ADE(6)=150 with the same unique pair**, with no reliance on a preceding computational census.
2. **181 <= n_ADE(7) <= 231.** The lower bound allows every actual D/E type and arbitrary multiplicities; it uses an independent signed census, not the preceding sixth-moment chain.
3. **601 <= n_A(10) <= 735.** The lower bound is an exhaustive signed-binomial census; the upper bound is an explicit integer polynomial relation.

The original source concerns the fifth-moment tail, not these higher-moment extremal classifications. A scoped search for the exact higher thresholds and weighted-rank Prouhet–Tarry–Escott formulations did not locate these exact values; related higher-order ADE work and classical Prouhet–Tarry–Escott literature exist. Novelty is not certified.

## Exact A-binomial coordinates

Write F_A(r)(t)=sum_j (r+1)_(2j)t^j/j!, and l_i=i[t^i]log F. Orthogonal sums add (r,l_1,...,l_k). For J=k+1, the [exact basis verifier](../sims/ade_agent13/verify_a_signed.py) inverts the first J raw columns rationally, sends them to (C(r,1),...,C(r,J)), and checks the same identity at **every** rank 1..N. This finite identity suffices for the census, with no interpolation or numerical assumptions. The all-rank polynomial argument also appears in [Agent33's analytic companion](ade-frame-irreducibility-agent33.md).

Cancel common components from a putative collision. Represent the remaining ordered pair by the signed integer multiplicities c_r, satisfying sum_r c_r C(r,j)=0 for j=1..J and positive and negative weighted ranks each <=N. Since the first J binomial columns are triangular with diagonal one, a nonzero relation has some maximum index m>J. Orient so c_m>0. For every m=J+1..N and c_m=1..floor(N/m), start a disjoint root with residual target t=-c_m B(m), positive budget p=N-c_m*m, negative budget q=N. At each subsequent maximum allowed r, enumerate every integer c_r from -floor(q/r) to floor(p/r), subtract c_r B(r), and consume the corresponding signed rank budget. Ranks greater than max(p,q) necessarily have coefficient zero. Thus every oriented canceled nonzero relation is on exactly one branch.

For coordinate j>=2, the maximum unsigned partition sum with parts <=m and rank <=b is
M_j(m,b)=floor(b/m) C(m,j)+C(b mod m,j).
Indeed the first difference C(k,j-1) is nondecreasing; shift units toward larger parts until at most one non-full part remains. Consequently the residual target must have -M_j(m,q)<=t_j<=M_j(m,p).

For each a,b>=1 with a+b<=J, use f(k)=C(m-k,a) C(k,b), nonnegative on integer 0..m, zero at zero, polynomial degree <=J. Newton forward differences give the coefficients gamma_j in f(k)=sum_j gamma_j C(k,j); the checker verifies this identity for every integer 0..m. The exact unbounded knapsack F_f(s)=max(0,max_{1<=r<=min(m,s)}(F_f(s-r)+f(r))) is the largest unsigned f-sum with rank <=s. Hence -F_f(q)<=sum_j gamma_j t_j<=F_f(p) is necessary. For a=1 the functional simplifies to (m-b)t_b-(b+1)t_(b+1), exactly. These bounds are not conjectural heuristics. At m=J, triangular back substitution uniquely determines all remaining signed coefficients; each budget and zero residual is checked. The invariant t_1=p-q forces equal final slack, so all ranks <=N, not only exact rank N, are covered.

[Signed checker](../sims/ade_agent13/a_signed_wide.cpp) uses signed 128-bit arithmetic. The independent Python verifier bounds absolute intermediate arithmetic using N times maximum binomial times 2^J (including finite differences) and the maximum over forms of sum_j |gamma_j| C(N,j); every bound is <2^127. The binomial terms, unsigned DP values, signed residuals and intermediate triangular residuals are differences of rank-budgeted partial sums. The enumeration is exhaustive and does not assume a minimum number of summands, maximum support, E-free condition, or numerical hash.

## Exact witnesses and run counts

Each line lists the positive and negative irreducible ranks, with repetitions; each witness is checked in raw log coordinates and power sums by the independent Python script.

### J=7, rank 150
- +: 3,3,3,9,11,14,16,22,22,22,25
- -: 1,1,2,7,7,10,15,18,18,23,24,24

### J=8, rank 231
- +: 1,1,1,5,6,6,6,6,8,12,12,12,13,13,15,15,19,19,19,20,22
- -: 2,3,3,3,7,7,9,9,10,10,10,14,16,16,16,16,17,21,21,21

### J=9, rank 319
- +: 2,3,3,3,7,8,8,9,13,13,16,16,20,21,21,22,26,26,26,27,29
- -: 1,1,1,5,6,6,6,6,12,12,14,15,17,17,23,23,23,23,24,28,28,28

### J=10, rank 442
- +: 1,1,1,5,5,6,8,12,12,12,14,14,15,18,18,23,23,23,23,24,25,31,31,31,32,34
- -: 2,3,3,3,9,10,11,11,11,11,16,16,19,20,20,22,22,22,26,28,29,29,33,33,33

### J=11, rank 735 (upper bound only)
Take coefficients c_i, i=0..35, in order:
```
1,-4,4,2,-3,-2,1,1,-1,2,0,3,-7,3,-2,1,3,-2,-2,3,1,-2,3,-7,3,0,2,-1,1,1,-2,-3,2,4,-4,1
```
The polynomial is a translate/reflection of the finite difference of a J=10 witness polynomial after restoring its constant term to make total multiplicity zero. Direct integer checking gives sum_i c_i i^j=0 for j=0..11 and sum_{i>0} i max(c_i,0)=sum_{i>0} i max(-c_i,0)=735. Discard c_0, which contributes nothing to rank or positive power sums. The all-rank A-polynomial identity proves the logarithmic-moment equality. No claim of optimality at 735.

| J | N | Nodes | Binomial prunes | Bernstein prunes | Triangular leaves | Hits |
|---:|---:|---:|---:|---:|---:|---:|
|7|150|61,542|26,293|24,259|2|1|
|8|231|835,159|326,167|368,094|1|1|
|9|319|6,536,721|2,393,175|3,081,123|1|1|
|10|442|93,106,922|32,034,102|46,647,127|1|1|
|11|600|1,806,007,913|587,522,135|951,311,818|0|0|

Every root in each interval [J+1,N+1) completed. The actual hit at each first four N has rank N, so there is no smaller canceled collision; no common positive-rank component can be restored at rank N. The uniqueness count is therefore an unordered-pair count, not just a count of residual coefficient vectors up to translations.

## Mixed-family J=8 exclusion through rank 180

[Exact generator](../sims/ade_agent13/derive_generic.py) uses the ADE frame formulas in the complementary sixth-moment proof, now through t^7, and inverts the eight A pivots. It verifies all A-binomial columns and clears the common denominator L=874,053,180; it supplies all 360 actual types of rank <=180. The first coordinate of each scaled column v is L times its actual rank. Fix a total type order with A1..A8 first, then effective Coxeter parameter r for A, 2r-3 for D, 11/17/29 for E6/7/8, then type and rank. This order is only for branching, not a rank cutoff. As in the A-only case, cancel common components, orient by largest type, start every root, and descend over the full signed multiplicity range. A nonzero relation using only pivots is impossible.

In mixed coordinates entries may be negative. For each allowed prefix and each coordinate compute the exact minimum and maximum of unsigned sums with rank <=s by unbounded knapsack. For any residual t, t_j must lie in [lo(p)-hi(q),hi(p)-lo(q)]. The same condition applies to every linear functional gamma from a Bernstein polynomial, since the *actual* scaled mixed columns are evaluated by gamma; they are not presumed to be binomial columns. For effective cap m<=110 calculate exact mixed knapsack; above that cap use the looser floor/ceiling bounds from minimum/maximum per-rank ratios, including zero, which are always valid.

Two independent modular screens use the cyclic groups Q7=1,018,710 and Q8=539,539. For each column let z7=v_7/(L/Q7) mod Q7 and z8=v_8 mod Q8; divisibility for z7 is checked on every column. Both moduli divide L and both images vanish on all A types. For a prefix of h non-A types let d_h(s) be a lower bound on the least total absolute weighted rank needed to express the residue s by a signed combination. Initialize d_0(0)=0, d_0(s!=0)=2N+1. Copy the preceding table and relax in both directions along every cycle of each new generator, with edge cost r. The checker verifies d_h(s)<=d_(h-1)(s) and d_h(s+-z)<=d_h(s)+r for every residue. By induction on a signed expression these inequalities alone ensure d_h(s) <= its total absolute weighted rank. Thus if either residual modular distance exceeds p+q, prune. The proof does not require the relaxation to attain the exact optimum.

At the eight-pivot leaf, check divisibility of every target coordinate by L and use exact triangular completion. Bounds for the mixed run: C(357,8)=6046747523516700 fits signed 64-bit. The deliberately loose bound 3432493812145266305689237927200 <2^127 bounds scaled residuals, form evaluations, signed differences of budget maxima/minima and ratio cross-products. It is obtained from four times N times the maximum over all cap/form combinations of sum_j |gamma_j| max_type |v_j|, also covering coordinate-only tests. Coefficients and binomial products fit 128-bit.

[Mixed signed checker](../sims/ade_agent13/mixed_signed.cpp) completed every top index in [8,360), **1,154,198,329 nodes, 446,194,922 coordinate prunes, 121,875,116 Q7 prunes, 18,504,826 Q8 prunes, 409,446,875 Bernstein prunes, zero triangular leaves, zero hits, zero incomplete jobs**. This independently proves the unrestricted lower bound 181; the explicit rank-231 A-only witness supplies the upper bound.

## Reproduction

From sims/ade_agent13:
```sh
g++ -O3 -UNDEBUG -std=c++17 -fopenmp a_signed_wide.cpp -o a_signed_wide
for pair in '150 7' '231 8' '319 9' '442 10' '600 11'; do
  set -- $pair
  OMP_NUM_THREADS=3 ./a_signed_wide "$1" "$2" "$(($2+1))" "$(($1+1))"
  python3 verify_a_signed.py "$1" "$2"
done
python3 derive_generic.py 180 8 > ade8_180.in
g++ -O3 -UNDEBUG -std=c++17 -fopenmp mixed_signed.cpp -o mixed_signed
OMP_NUM_THREADS=3 ./mixed_signed 8 360 0 110 < ade8_180.in
```

See [actual compact run summary](ade-higher-signed-agent13.out). Larger exploratory capped runs are not part of this proof.
