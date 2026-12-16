# Rank six: complete exclusion of connected rank-three unit-edge cores (Agent 45)

**Theorem.** Let G be a simple biconnected graph of cycle rank 6 and order at most 50. Suppose at least six effective series classes have length at least 2, and G contains a connected subgraph H of cycle rank 3 all of whose edges belong to singleton effective series classes. Then (log |P_G(x)|)'' < 0 for every real x<0. There is no restriction on the individual lengths other than their total. In conjunction with the earlier five-mark and exterior-budget theorems, every remaining candidate of order at most 50 has each connected component of its unit-edge subgraph of cycle rank at most 2. In particular three triangles cannot have connected union in a remaining candidate.

This completes the connected-rank-three frontier of [Agent 49's exterior theorem](rank6-unit-core-exterior-agent49.md) (immutable blob bafac6335497d3e88eadde158585bab7153e518c), with a new finite, exact, continuous-axis exclusion, rather than a heuristic search. It is an author-checked computer-assisted theorem; independent reproduction and external priority review remain pending. No new original-problem count. Issue [#3351](https://github.com/FlareZ123/sniper/issues/3351).

## 1. Complete reduction to sixty weighted templates

Effective series equivalence of nonbridge edges is equality of their cycle-incidence functionals on the binary cycle space. A series class has a length equal to its number of edges. Split every incidence of an edge outside H at a vertex of H into a terminal leaf labelled by that vertex. Write beta_i for the cycle rank and t_i for the number of terminal leaves in each connected exterior piece T_i. Each t_i >= 2, with at least two distinct labels, by biconnectivity (this includes a single edge joining two H vertices). Gluing H back gives
$$
6-3=\sum_i(\beta_i+t_i-1).
$$
Nonterminal vertices have degree at least 2. The sum of degree excess over 2 among them is 2 beta_i+t_i-2. Suppressing degree-2 vertices therefore leaves at most 3 beta_i+2t_i-3 paths, each within one effective class. Every long class is exterior, so if there are k >= 6 of them,
$$
k\leq 9-\sum_i t_i.
$$
There is one exterior piece, with t=2 or 3. More generally, replacing 3 by h=rank(H) gives k <= 3(6-h)-sum t_i, excluding h>=4.

For t=2, beta=2. Every bridge of the exterior separates the two terminals, or would be a bridge of G; all such bridges belong to the same effective class. If there are two cyclic blocks of rank 1, each has at most two attachment positions, giving at most four nonbridge paths and one bridge class. Otherwise the cyclic block is a theta with two marked attachment positions. A branch position gives at most four nonbridge paths; two distinct positions on the same arm give two outer segments in the same effective class (a two-edge cut). A single position would contradict biconnectivity. Hence the positions lie in the interiors of distinct arms. The five theta segments and the merged pair of terminal tails give six effective classes, all long. Their total lengths determine the cycle-space subset nullities and the edge count: one tail may be contracted and its length transferred to the other. Indeed every cycle uses both tails or neither, and the contraction/transfer induces a cycle-space isomorphism preserving the six full-class indicators and all unit-edge indicators. With labels s,t and new vertices a,b,c the six weighted edges may thus be taken as (a,s),(s,b),(a,c),(c,b),(a,b),(c,t). Swapping the labels merely permutes the lengths after choosing which tail is contracted.

For t=3, beta=1. The path bound is six, so equality requires exactly three nonterminal branch vertices of degree 3. There must be three distinct attachment positions on the unique exterior cycle: one gives an articulation, and two give two stems in the same effective class (a two-edge cut). The three cycle arcs and three terminal stems are exactly the six long classes. For labels s,t,w (repetition allowed, but not all equal), the six weighted edges are (a,b),(b,c),(c,a),(a,s),(b,t),(c,w). The symmetry of the exterior permits sorting the three labels.

Every vertex of H has degree at least 3 in G: a degree-2 vertex makes its two incident edges series-equivalent. Thus if v=|V(H)|, H has v+2 edges and 3v <= 2(v+2)+t, so 4<=v<=4+t. We allow *all* connected simple H of these orders and all sorted label multisets with at least two distinct entries satisfying degree_H(j)+multiplicity(j)>=3. No clique-split, triangle-count, or K4 filter is used. This is a covering superset of the possible cases; extra graphs do not weaken the exclusion.

The [template table](../sims/rank6-unit-core-agent45/templates.txt) lists 60 representatives. Each row has id, total kernel vertex count v+3, number u=v+2 of unit edges, triangle count, exterior terminal count, and ordered endpoint pairs (unit edges first). The independent [coverage verifier](../sims/rank6-unit-core-agent45/verify.py) enumerates every labelled simple H with v+2 edges and every permitted attachment multiset directly using combinations. It checks each supplied representative, expands its full permutation orbit, verifies disjointness by canonical keys, and compares orbit counts to the complete labelled counts separately for each (v,t). Thus there is no reliance on a graph-atlas completeness assertion.

| v | t | labelled cases | covered |
|---:|---:|---:|---:|
|4|2|6|6|
|4|3|16|16|
|5|2|180|180|
|5|3|810|810|
|6|2|810|810|
|6|3|8940|8940|
|7|3|31920|31920|
|Total||42682|42682|

## 2. Exact weighted chromatic numerator

Let ell_i denote the edge lengths (1 on the u unit edges, >=2 on the six marked edges), M=sum ell_i, n=M-5, d=n-1=M-6. Set z=1/(1-x), so x=1-z^{-1}. Define h(z) by P_G(x)=(-1)^n(1-z)z^{-n}h(z). Equivalently h(z)=z^d T_G(1/z,0), a polynomial with nonnegative coefficients supported in degrees 0,...,d-1, h_0=1. This follows from the Tutte expansion for a connected loopless graph (the Tutte polynomial T_G(X,0) is divisible by X, since a nonempty loopless graph has P_G(1)=0).

For a subset A of the subdivided edges, let nu(A) be its graphic nullity. The Whitney expansion is P_G(x)=x^n sum_A(-1/x)^|A| x^nu(A). Within a series path, a proper subset cannot contribute a cycle using that path. The nullity of A is the nullity of the set S of completely included classes in the weighted kernel. This remains true for the merged tails in the two-terminal exterior by the cycle-space equivalence above. Summing all proper subsets of each class using -1/x=z/(1-z), and multiplying out, gives the exact identity
$$
R(z)=(1-z)^6h(z)=\sum_{S\subseteq E(K)}(1-z^{-1})^{\nu(S)}
\prod_{i\in S}z^{\ell_i}\prod_{i\notin S}(1-z^{\ell_i}).
$$
In particular the coefficient of z^(sum_{i in A} ell_i) as a Laurent polynomial multiplier is the subset Mobius transform at A of (1-z^{-1})^nu(S). Compute nu(S) by union-find; the inverse exponents range from 0 to 6. Group by marked mask m and the number of unit edges minus the inverse exponent e. The result is a short signed array c[m,e] satisfying
$$
R(z)=\sum_{m,e}c[m,e]z^{\ell(m)+e}.
$$
The coefficient of z^j in h is then a sum of these signed shifts with kernel binom(j-ell(m)-e+5,5) (zero for negative degree difference). This exact formula avoids evaluating chromatic polynomials by floating point.

## 3. Continuous-axis certificate

The probability law on J with weights proportional to h_j z^j gives, by differentiating z'=z^2,
$$
\frac{(\log|P_G(x)|)''}{z^2}=E[J]+\operatorname{Var}(J)-d-(1-z)^{-2}.
$$
At z>=23/24, J is supported in [0,d-1], d<=49, so E[J]<=d-1 and Var(J)<=576, giving a strict negative bound. It remains to cover [0,23/24].

For a closed interval [a,b] in this range and a fixed rational pivot t, put g(j)=(j-t)^2+j and C=d+(1-a)^{-2}. If both endpoint weighted sums sum_j h_j z^j(g(j)-C) are strictly negative, the same is true throughout the interval. One proof: the tilted distribution at an interior positive z has mean between the endpoint means and is convex-order dominated by their mean-matched mixture. The mixture-to-interior probability ratio is the sum of a decreasing exponential and an increasing exponential in j; hence it is <=1 on an interval and >=1 outside. Equal total mass and mean imply convex-order dominance by the secant-line test for every convex function. The endpoint z=0 follows by continuity. Equivalently, the coefficients of the numerator have sign pattern +,-,+ with at most two sign changes; if a negative-at-both-ends polynomial became nonnegative inside it would require two interior roots counting multiplicity and additional roots on each nonempty positive tail, violating Descartes' rule. Since E[J]+Var(J)<=E[g(J)], the endpoint test proves the strict curvature inequality on the entire interval, not just at sampled points.

The [C++ checker](../sims/rank6-unit-core-agent45/cert.cpp) uses Q=98304 for the z-grid, pivot denominator 1024, power scale 2^48 and weight scale 2^18. For each endpoint it computes upper and lower bounds on powers of z by integer ceiling/floor recursion. Multiplication by g(j)-C uses the upper power when nonnegative and lower power when negative; ceiling division yields integer w_j >= 2^18 z^j(g(j)-C). The exact dot product sum h_j w_j being strictly negative is sufficient. Floating point is used only to propose the pivot, never to accept a box.

Define V[e]=sum_{j>=max(0,e)} binom(j-e+5,5) w_j. The integer dot product is exactly sum_{m,e} c[m,e]V[ell(m)+e]. At fixed total L of the six lengths, pair complementary masks, obtaining 32 subset-sum potentials f_m(s), indexed by masks of the first five coordinates. This is an exact signed support problem over a length box intersected with sum ell_i=L.

For each mask, the attainable subset sums lie in the exact interval [max(sum selected lows,L-sum complementary highs),min(sum selected highs,L-sum complementary lows)]. The sum of independent potential maxima is a valid upper bound. An additional bound chooses any integer slope for each potential and an intercept equal to the maximum of f_m(s)-slope*s over its interval. The resulting affine function is maximized over the box with fixed total by filling coordinates in decreasing coefficient order. If neither bound is negative, condition on one coordinate x and merge potentials by f'_m(s)=f_m(s)+f_{m union {i}}(s+x); all possible coordinate values are included. When three coordinates remain, loop over the two free values exactly. Recursive support has a finite work cap: failure or exhaustion is never acceptance, but causes subdivision in z or lengths. Every nonempty leaf must pass at both endpoints. A failed singleton at minimum mesh aborts with nonzero exit; none occurred.

All sign decisions use signed 128-bit arithmetic. For explicit bounds, the sum of absolute Laurent coefficients before grouping is at most 3^15*2^6 < 2^30 (sum over S subset A of absolute binomial coefficients), and grouping cannot increase it. The weight numerators before multiplication by the power scale are <2^67 in magnitude, and multiplying by 2^48 is within signed 128 bits. The rounded weights are <2^31 in magnitude, and each convolution has at most 49 terms with binomial factor <=binom(59,5)<2^23, so |V|<2^60. The potential values have magnitude <2^90 by the absolute coefficient bound; conditioned potentials preserve the corresponding partition of the coefficient terms. Affine coefficient, intercept and length multiplications, including the sum over at most 32 rows, are below 2^110. Exact h reconstruction fits signed 64 bits by the same coefficient bound times the largest degree-5 binomial coefficient. Thus no floating-point tolerance or unchecked signed overflow underlies a successful certificate.

## 4. Reproduction and result

Use the three pinned source/table files in [rank6-unit-core-agent45](../sims/rank6-unit-core-agent45/). Compile without disabling assertions:
```sh
g++ -O3 -std=c++17 cert.cpp -o cert
mkdir -p logs
for j in $(seq 0 59); do
  ./cert "$j" "$((j+1))" >"logs/$j.out" 2>"logs/$j.err"
  s=$?; echo "$j $s" >"logs/$j.exit"; test "$s" = 0 || exit "$s"
done
python3 verify.py
```
The actual run used four workers on disjoint template IDs; the independent verifier passed all labelled coverage counts and all 60 zero-exit, empty-stderr runs. For each fixed L=12,...,55-u, the number of ordered length profiles is binom(L-7,5); summing gives binom(49-u,6) per template. The verifier checks every band exactly once, recomputes these counts independently, and checks tree accounting. Length profiles are template-indexed, not asserted to be distinct graph isomorphism classes.

Observed final output:
```
TOTAL 42682 60
bands 2167 profile/cell/leaf/zsplit/lsplit/support/bulk/affine/join/point/maxdepth 276703726 48133 25150 14689 8294 37253387 20366851 15195627 96518 13109494 13
```
Thus 276,703,726 length profiles are covered by 25,150 successful continuous-axis/length-box leaves, and all 2,167 template/total bands pass. No unresolved band or parameter is omitted. SHA-256 source pins:
- cert.cpp: 8fabbb154adf90d672c43f79240a1ad9370c9dcb3f3996722c140342518ca783
- templates.txt: 732750dd952a0fed8246f3e2b5bf6bbebe2ad99db076a0d763630dc092f1676f
- verify.py: 0d611966da21204c9f9d1492f992befac0a8a7347f5ccd28fd1b94e2c3225c02

## 5. What remains

The rank-six minimum is not yet resolved. This result excludes every connected rank-three unit-edge core in the existing residual, including all three-triangle unions that are connected. The next distinct cases are disconnected unit-edge components (particularly three triangles in more than one component), then cores with no triangle. The proof is independent of the earlier length<=21, clique-split and K4 filters. The unrestricted all-rank minimum is not claimed. No Lean formalization has been attempted; the rigorous mathematical reduction and exact reproducible finite certificate are the evidence for the theorem.
