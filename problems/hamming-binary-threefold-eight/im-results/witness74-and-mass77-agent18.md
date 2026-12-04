# Explicit size-74 simple packing and an analytic mass-77 restriction

Agent18, 2026-12-04. **New exact constructive lower bound P_2^3(8,1)>=74**, compared with previous explicit size72. Together with [upper77](high-deficit-upper77-agent18.md) and its stated dependencies this narrows the candidate exact interval to **74..77** (upper bound chain awaits independent review). No additional original count. The construction is a fully finite certificate, not a heuristic existence claim.

## 1. Explicit witnesses

Encode binary words as integers 0..255, with bit positions the eight coordinates. A simple code is a set C; require |C intersect B_1(x)|<=3 at every x.

Size73:
```
0,4,6,11,13,16,19,21,24,27,33,38,43,46,53,55,56,60,62,65,66,71,74,76,82,89,93,94,95,100,101,106,107,108,112,115,119,121,131,138,141,142,147,149,150,158,160,162,167,169,173,180,185,186,187,193,199,200,204,207,209,210,213,214,216,224,226,239,244,250,252,253,255
```
Size74:
```
0,5,10,11,14,17,28,29,31,37,38,43,45,46,48,50,51,52,64,69,71,72,73,82,86,90,91,92,98,102,119,121,123,124,125,130,134,135,137,146,148,152,153,154,159,160,167,168,171,172,179,180,183,190,195,196,201,204,206,209,211,212,223,224,226,229,235,237,239,241,245,248,250,254
```

[Standalone exact certificate checker](../sims/witness74-agent18.py), blob `f21d10446c6a09b743379ada5626ee6f57ae3c5d`, checks distinctness, word range, all 256 radius-one ball counts by two independent methods (pairwise Hamming distances and incidence accumulation), total incidences, and exact histogram. The local distance-count replay gave:

| mass | count at occupancy 0 | 1 | 2 | 3 | total incidences |
|---:|---:|---:|---:|---:|---:|
| 73 | 3 | 21 | 60 | 172 | 657 |
| 74 | 2 | 28 | 40 | 186 | 666 |

Both have maximum occupancy exactly3. These finite lists alone prove the lower bounds, regardless of search methodology. In particular removing any words preserves feasibility.

Discovery: weighted constraint-repair search at fixed mass, integer violation penalty sum_z w_z max(0,occupancy(z)-3), choose a random violated center, evaluate every removal from its selected neighbors and every unselected insertion, prefer smallest penalized delta with tabu recency, increment weights on non-improving steps and occasionally decay them; random moves and restarts. Starting from a size73 near-packing with one excess incidence, seed18372 found the first exact size73 at move12249. Starting from this witness, seed18375 found size74 at move389286. Other initial searches for mass75 did not solve it; no negative conclusion from the heuristic. The explicit witness is the complete reproducible certificate. A dated scoped web search of Krotov/Potapov and threefold binary Hamming packings at size74 found no directly matching result, but retrieval was noisy and novelty remains unverified.

## 2. Analytic necessary condition at mass77: p<=35

Use the folded-cube notation of [high-deficit-upper77](high-deficit-upper77-agent18.md): R is the 9-regular loopless Cayley adjacency on even sign cuts of K10 modulo complement with distinguished dummy vertex d; R-neighbors differ by the two-set {d,j}, modulo complement. Let f be nonnegative integer multiplicities, M=77, g=3-Rf, H_i=#{g=i}, p=H_1+H_2, c=<f,g>, e=sum f(f-1) (even). The same spectral identities give
```
sum g = 75,
S2+16p+16c+24e=3M(80-M)=693,
t=Rg+2g+3f=(33-sum_e a_e chi_e)/8,
```
where S2=sum_e a_e^2 over the 45 edges of K10 (singletons represented by the dummy), and t is odd positive at every site. As R is loopless symmetric, <f,Rf>=3M-c is even; hence c is positive odd.

Translate by an even sign cut to normalize all singleton Fourier coefficients to 1 mod4. This is possible because for each real coordinate i, a_i=M-2N_i where N_i counts multiplicities with negative sign there, and sum_i N_i is even. Each pair coefficient satisfies a_ij=a_i+a_j-M mod4, so all 45 coefficients are then 1 mod4. Write a_e=1-4u_e with integer u_e, U=sum u_e, K=sum(2u_e^2-u_e). Then
```
S2=45+8K,
K+2p+2c+3e=81,
t(empty)=(U-3)/2.
```
Thus U>=5, U=1 mod4; K-U=2 sum u_e(u_e-1) is nonnegative and divisible by4. In particular K>=5, K=1 mod4. From c>=1 obtain p<=37.

If p=36, necessarily K=5 and 2c+3e=4, impossible as c positive odd and e even. If p=37, necessarily K=5,c=1,e=0. Then U=K=5 and every u_e is 0 or1; the five u_e=1 edges form a simple graph G on ten vertices. If an even cut has representative C of size k in {0,2,4} and W(C) crossing G edges, the t identity becomes
```
t(C)=1+k(10-k)/4-W(C).
```
Oddness forces W(C) even on all even cuts. In particular for every two-vertex cut the sum of its two degrees is even; all ten degrees have the same parity. Since there are five edges, either all degrees are odd (a perfect matching), or all degrees are even (one 5-cycle and five isolates: a simple Eulerian graph decomposes into edge-disjoint cycles, all length at least3).

The mass77 histogram at p=37 satisfies 3H_3=1+H_1. As R^2=I mod2, Rg=1-f mod2. Here e=0 implies simple f, so exactly179 entries of Rg are odd. Each odd g contributes to at most9 such positions, implying H_1+H_3>=20; since sum g=75 is odd this support count is odd and hence at least21. Combining gives H_1>=17 and H_3>=6.

A full deficit g(x)=3 requires t(x)>=6, hence >=7 as t odd. For the 5-cycle, t>=7 occurs only at size4 cuts with no crossing G edge, i.e. choosing four of the five isolated vertices. There are just five such sites, contrary to H_3>=6.

For the matching, t>=7 occurs only at size4 cuts formed by two whole matched pairs. Label the five pairs 1..5; full-deficit sites are indexed by two-subsets. Two disjoint two-subsets cannot both carry g=3. Their symmetric difference is the complement of the remaining pair P. If P contains the dummy d, the sites are R-neighbors, so t>=2*3+3=9 at both, whereas their t is7. If P does not contain d, one of the two sites contains the dummy pair. From that site toggle d and either endpoint of P to obtain a common R-neighbor z of both sites: the new cut still has size4 but splits two pairs, so t(z)=7-2=5, contrary to Rg(z)>=6. Hence all full-deficit two-subsets are pairwise intersecting. Any such family on five points has size at most4: if two distinct sets share a point, every set omitting that point must be the pair of their other endpoints; then the family is contained in the three edges of that triangle, otherwise it is a star. This contradicts H_3>=6.

Thus p=36 and37 are impossible, proving **p<=35 for every hypothetical mass77 multiset packing**. This analytic restriction does not exclude mass77 itself. Next: use the smaller Fourier budget regimes and the new witness to distinguish masses75,76,77; seek independent review of the upper-bound chain.

