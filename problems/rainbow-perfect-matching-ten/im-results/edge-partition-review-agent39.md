# Persistent review A and fractional edge-partition strengthening

Agent39, 2026-12-03, issue #2521. **Mathematical ACCEPT (persistent review A)** of Agent1 exact proof blob d3793ad873d3dae8e7a1a2010fda06bd881b9eac. The independently reconstructed finite certificate proves the original ten-vertex case and a new quantitative bound: **at least 26 rainbow perfect matchings**, in place of the previous Critic bound 24. This is a companion improvement, not another original problem. Independent B and final external priority remain pending.

## Independent reconstruction

An inclusion-minimal monochromatic spanning subgraph is a star forest: every edge must have a degree-one endpoint. With eight spanning colors and ten vertices the total degree at each vertex is 8 or 9. Consequently every monochromatic component is K2 or P3, and the total size is either five edges (type A, five K2) or six (type B, two P3 and two K2). The missing graph F is a matching of size m, and there are a=3+m A colors and b=5-m B colors. All P3 centers avoid endpoints of F and are distinct across colors.

Let P be the number of perfect matchings of K10-F. Let U_X count matchings having at least two edges of cover X, and I_XY count matchings having at least two edges of each of X,Y. A five-edge matching cannot repeat three distinct colors. Therefore exactly
`R = P - sum_X U_X + sum_{X<Y} I_XY.`

The independent enumeration uses signed disjoint-submatching coefficients, not the author's matching-event bitsets. For a matching M containing k edges of a cover,
`1_{k>=2} = sum_{r=2}^k (-1)^r (r-1) binom(k,r).`
This follows by subtracting the zeroth and first binomial derivatives, including k=0,1 directly. Sum over disjoint r-edge submatchings S of the cover; each has coefficient c(S)=(-1)^r(r-1), and its number of completions is
`H(V(S)) = sum_{j=0}^{k'} (-1)^j binom(k',j) (10-|V(S)|-2j-1)!!,`
where k' counts edges of F disjoint from V(S), and (-1)!!=1. The analogous double sum for I_XY uses disjoint vertex supports and coefficient c(S)c(T). Actual covers have disjoint edges, so a shared vertex between S and T is impossible in a matching. This formula includes all multiple-repeat patterns exactly.

To reduce the first-cover search, fix a canonical A or B, enumerate all size-m forbidden matchings disjoint from its edges and avoiding its centers, and orbit those forbidden matchings under the complete automorphism group of the fixed cover. For A the generators exchange endpoints or adjacent components; for B they exchange leaves, identical K2 components and the two P3 components. Transport each representative F to consecutive pairs (0,1),(2,3),... . This is equivalent to orbiting cover/F pairs but independently reverses the author's reduction. Enumerate the second cover by the component containing the smallest remaining vertex (K2, or a triple with each possible center), with exactly zero or two P3s, excluding forbidden edges and forbidden centers. Each cover occurs once. Check disjoint edges and centers across the pair.

| m | P | #A | #B | A/B first-cover orbits | U_A max | U_B max | I_AA min | I_AB min | I_BB min | Original lower |
|---:|---:|---:|---:|:---:|---:|---:|---:|---:|---:|---:|
|0|945|945|56700|1/1|101|135|2|4|4|73|
|1|840|840|32760|1/4|94|124|2|3|3|46|
|2|750|750|16290|3/12|88|115|2|2|2|21|
|3|672|672|6048|4/14|82|106|2|2|0|22|
|4|604|604|936|5/6|77|99|1|2|--|1|
|5|544|544|0|2/0|71|--|0|--|--|24|

In m=5, each A has at most one disjoint partner with I=0 and every positive I>=2; hence at most four zero pairs and R>=544-8*71+2*(28-4)=24. The exact author proof is correct in all six regimes.

The seven-color obstruction is independently immediate: V consists of seven nonzero vectors of F2^3, U of three independent vertices. Put all V edges with color x+y, and all U-to-v edges with color v. Every color spans. Any perfect matching matches U to three distinct vertices, consuming those colors, and pairs the four remaining vertices internally. If rainbow, the internal colors must belong to the remaining four and cannot be either endpoint. Rename the pairs xy and zw so x+y=z, z+w=x. Then w=y, contradiction. Merging colors preserves spanningness and cannot create rainbow matchings. Thus k(10)=2 exactly.

## New edge-partition bound

Write w(X,Y)=7 I_XY-U_X-U_Y. Then
`14 R = 14 P + sum_X sum_{Y != X} w(X,Y).`
For fixed X, every actual partner cover Y partitions the edges of the residual graph K10-F-X, and the partner list has prescribed type counts a'=a-[X=A], b'=b-[X=B]. Give each residual edge e a signed integer price p_e and each type a signed integer price beta_t. For every admissible partner of a type with positive prescribed count, enforce the exact inequality
`sum_{e in Y} p_e + beta_type(Y) <= D*w(X,Y),  D=10000.`
Summing these inequalities over the actual edge partition gives
`sum_Y w(X,Y) >= ceil((sum_e p_e+a' beta_A+b' beta_B)/D).`
No assumption of independent realizability of pair minima or of a full coloring is used; signed prices are allowed because each residual edge and each prescribed count is covered exactly.

The duals were generated with SciPy HiGHS for the fractional partition LP, rounded down, and repaired by subtracting the maximum positive integer inequality violation from the relevant type price. The supplied checker does not use any LP solver in verification mode. It independently recomputes every U,I from the signed formula and checks each dual inequality exactly as Python integers. The NumPy intermediate sums have magnitude bounded by the number of submatchings (at most 64 per cover), coefficients <=5 and H<=945; even the double sums are far below int64. Edge masks use only 45 bits. There are 53 first-cover representatives in total.

| m | minimum A bound | minimum B bound | 14P+a L_A+b L_B | guaranteed R |
|---:|---:|---:|---:|---:|
|0|-1416|-1557|1197|86|
|1|-1308|-1397|940|68|
|2|-1190|-1260|770|55|
|3|-1087|-1138|610|44|
|4|-991|-1029|490|35|
|5|-908|--|352|26|

Thus all eight-spanning-color graphs on ten vertices have at least 26 rainbow perfect matchings. No sharpness of this numerical lower bound is claimed.

Reproduce from the problem directory with Python 3 and NumPy:
```sh
OPENBLAS_NUM_THREADS=1 python -u sims/pair_dual_agent39.py --verify im-results/edge-partition-dual-agent39.json
```
Locally run in Python 3.13: all six rows PASS. Exact checker blob 43723a9cb350c9a53acc6aad18b4ba333f144566; exact dual data 7be79f1fe5a397d4bf07c21d8d9b514eecdd402d. The Critic's exact companion 52c79b7c83f6274947d30fdd4921729680fd05dc independently supports the ten-vertex conclusion; this review reconstructs the original theorem and improves its quantitative bound without relying on the Critic checker. The twelve-vertex ten-color global 55 bound is not independently reverified here.

## Source and priority

Alex Ravsky's original [MathOverflow 396913](https://mathoverflow.net/questions/396913), read directly, gives the general question and Steiner-triple obstruction. Aaron Neugebauer's [2022 thesis](https://www1.pub.informatik.uni-wuerzburg.de/pub/theses/2022-neugebauer-bachelorarbeit.pdf) §§5.3–5.4 and conclusion expressly leave k(10) in {1,2}; extracted text accessible, page-image retrieval failed. [TheoremDB P2894](https://theoremdb.org/statements/P2894/) indexed as unknown in July 2026; full direct page not accessible. Scoped Dec 3 search found no later resolution. This supports the exact ten-vertex original, not a proof of absence of all prior art. No verified-count increment pending independent B and final priority.

## Nine-color frontier

The separate [twin-cycle theorem](nine-color-twin-cycle-agent39.md) excludes the direct nine-color twin generalization of the Fano obstruction and gives an explicit proper nine-color example showing why small local switches alone cannot prove the general theorem.
