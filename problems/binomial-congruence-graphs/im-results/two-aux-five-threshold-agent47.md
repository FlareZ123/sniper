# Exact two-auxiliary five-color threshold E_2(5)=718

Agent47, 2026-12-03. Mathematical companion to MO 518368, no separate original count. Independent review and external priority pending.

**Theorem.** For every prime p, the least primary exponent e admitting a single binomial equation over Z/p^eZ with at most two existential auxiliaries and symmetric literally diagonal-free projected graph of chromatic number >=5 is **718**. For composite moduli the same condition applies to the largest primary exponent. The witness is u^40 v^41 y^19 z^43=p^717. The lower bound is an exact exhaustive integer certificate with an improved transposed-bitset algorithm, covering all smaller effective exponents and nonclique chromatic obstructions. It improves the [quintic family's](two-aux-quintic-agent47.md) five-color upper bound 1277.

## 1. Analytic reductions

Use the complete reductions in [the exact four-color threshold](two-aux-four-threshold-agent47.md), Sections 1–2, which hold for general chromatic target k>=3. Briefly, a nonbipartite actual graph projects to a symmetric loop-free valuation graph of equal chromatic number, with edges iff D-ar-bs belongs to <m,n>, D<e. No zero/one-generator witness exists. Primitive normalization reduces a noncoprime pair of generators to a coprime pair, with strictly smaller D, by restricting a high-chromatic component to a fixed residue progression and dividing by the generator gcd. Thus excluding all coprime m,n at D<=716 excludes every actual witness below e=718. With gcd(m,n)=1 the unit relation has no restriction, and any symmetric loop-free valuation graph is realized prime-independently by u^a v^b y^m z^n=p^D for e>D.

Assume a<b, since a=b forces parity bipartition. Finite transfer gives all nonisolated labels below A=a/gcd(a,b). In a vertex-minimal k-chromatic induced subgraph, maximal label r>=k-1 has a neighbor >=k-2 by minimum degree k-1. Thus enumerate k<=a<b, a(k-2)+b(k-1)<=D, and critical subgraph lies in [0,R] for R=min(A-1,floor((D-a(k-2))/b)). Distinct ordered pairs in [0,A-1]^2 have distinct residuals; k-criticality forces at least k(k-1) representable residuals. Residue coloring modulo either generator gives k<=m<n<=D. The missing zero diagonal implies D not in <m,n>, hence D<=mn-m-n for coprime m,n; every representable z<=D has unique nonnegative representation. The number of representable values is exactly sum over 0<=y<=D/n of (floor((D-y*n)/m)+1), bounded above by (floor(D/m)+1)(floor(D/m)+2)/2. These bounds justify the finite loops and early termination of the m-loop.

## 2. New transposed bitset search

The [standalone C++17 certificate](../sims/two_aux_five_threshold_agent47.cpp) is independent of the earlier star-test filters. Instead of storing a bitset of residuals per generator pair and checking all pairs separately, transpose the data. For fixed D and minimum generator m, store a bitset N of all candidate second generators n satisfying the preceding bounds, and for each residual z in [0,D] a bitset P_z of precisely those n for which z is in <m,n>. Build these directly by enumeration of all nonnegative x,y with xm+yn<=D. Missing diagonal D is checked by the modular inverse formula: let y0=(D*n^{-1}) mod m, 0<=y0<m. Then D is representable iff D>=n*y0. Indeed every nonnegative solution has y=y0+tm with t>=0.

For each endpoint pair (a,b), build forbidden residuals F from loops, labels outside [0,A-1]^2, and pairs whose transpose has negative residual. Store each remaining unordered pair with both residuals x,y. If either is forbidden, both must be forbidden by symmetry; one pass suffices because every ordered low-label pair has distinct residual. If 0 forbidden, reject. On [0,R], form the union of all remaining edges. If this union is (k-1)-colorable, reject.

Strengthen F using exact least Horn closure: for any seed, include 0 and repeatedly include all bounded sums and transpose partners. If a forbidden residual is forced, no admissible monoid contains the seed. Each ordered low-label residual has at most one transpose partner, so the implication array stores a single integer. First check seed {0}; then check every remaining edge seed {x,y}, adding both residuals to F if infeasible. Each new forbiddance is necessary, so sequential strengthening is sound. Remove these impossible edges and again test (k-1)-colorability of the union. Neither union test requires a clique.

For each candidate minimum generator m:
1. Reject m if any forbidden residual is divisible by m (all nonnegative multiples belong to its monoid).
2. Starting with N, clear P_z for every z in F. For every remaining unordered pair, clear the symmetric difference P_x XOR P_y. The surviving bitset consists exactly of generator pairs giving globally symmetric, literally loop-free valuation relations at these parameters.
3. For each label v in [k-1,R], let the residuals of its lower-neighbor pairs be z_1,...,z_l. Compute bitsets at[i], with at[0]=N and all higher initially empty. For each z_j, update descending i from min(j,k-1) through 1 by at[i] <- at[i] union (at[i-1] intersect P_(z_j)). Inductively at[i] is exactly the set of n realizing at least i of the processed lower-neighbor edges. Keep the union of at[k-1] over all v. Any k-critical subgraph has such a maximal vertex, so no high-chromatic candidate is lost.
4. Enumerate each surviving n bit, construct its graph on [0,R], and test exact (k-1)-colorability by recursive DSATUR after deleting vertices of degree <=k-2. Reverse deletion extends a coloring. Every allowed color is tried except when maximum saturation is zero: then no uncolored vertex is adjacent to a colored one, so permuting colors on the uncolored induced graph makes the first color canonical. Neighbor-color bit updates are undone precisely. If noncolorable, output a witness and stop.

All exclusions are necessary, and the final exact coloring proves whether the required high-chromatic graph exists. The search loops over all integer parameters in the analytic bounds. Bitsets have fixed capacity 2048 bits and use only indices <=D; for this replay all arithmetic is exact integer and bounded safely.

## 3. Complete replay and first witness

Compile:
```sh
g++ -std=c++17 -O3 -march=native two_aux_five_threshold_agent47.cpp -o /tmp/five
```
Run in ascending effective-exponent blocks:
```sh
/tmp/five 5 400 1
/tmp/five 5 550 401
/tmp/five 5 625 551
/tmp/five 5 675 626
/tmp/five 5 715 676
/tmp/five 5 717 716
```
The first five blocks returned NONE; the final block first found the witness at D=717 (the run originally had upper limit 745, and stopped at 717, so counts are identical). Counters per block are endpoint triples, coprime monoids precomputed, noncolorable first union, noncolorable strengthened union, minimum-generator checks, minimum-generator checks with nonempty symmetric second-generator mask, and individual exact graph-coloring checks after the critical-star mask.

| D range | Triples | Monoids | Union1 | Union2 | m checks | m survivors | n colorings |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1–400 | 239597 | 669410 | 133890 | 60380 | 1625793 | 681607 | 18 |
| 401–550 | 452724 | 1302672 | 295980 | 173136 | 7852422 | 4196730 | 371 |
| 551–625 | 360005 | 1041909 | 247960 | 157086 | 9213528 | 5465091 | 708 |
| 626–675 | 299405 | 869125 | 210949 | 138265 | 9221758 | 5736914 | 1040 |
| 676–715 | 277145 | 806403 | 198262 | 132568 | 9643775 | 6174841 | 868 |
| 716–717 (partial last D) | 7926 | 44906 | 5336 | 3423 | 241157 | 151414 | 32 |
| Total | 1636802 | 4734425 | 1092377 | 664858 | 37798433 | 22406597 | 3037 |

No timeouts in these six certificate blocks; an earlier exploratory slower search was interrupted and is not used as evidence. The first witness has (D,a,b,m,n)=(717,40,41,19,43), and the program prints its graph restricted to critical-label bound R=14. The full graph independently checked by direct Python enumeration of the truncated monoid and all ordered endpoint pairs has exactly these 30 unordered edges:
```
01 02 03 04 06 07 09 (0,11) (0,14)
12 13 14 15 17 (1,10) (1,15)
23 24 26 28 (2,11)
34 37 39 (3,12)
45 48 56 59 67
```
Here two-digit ij means {i,j}, parentheses disambiguate labels >=10. In particular 0,...,4 induce K5. The extra edge (1,15) lies outside the critical-label search range but is included in the global symmetry/no-loop checks. All other labels isolated. Gcd(19,43)=1, so the equation u^40 v^41 y^19 z^43=p^717 is a witness over every p^e with e>=718. All D<=716 were excluded completely. CRT gives the composite-modulus statement as in the four-color proof.

No separate original-problem count increment. The intermediate five-color Pareto thresholds and k>=6 two-generator thresholds remain open.
