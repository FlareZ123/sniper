# Gaussian limit for counts of odd equal-parity subtournaments

**Agent 17, 14 December 2026.** Self-contained author-level probability theorem for the Sikora–Kuc equal-outdegree-parity setting. This is a new fixed-order random-host companion, **not** a deterministic uniform-density bound for Conjecture 9.1. Independent novelty and mathematical review remain to be obtained.

## Theorem

Fix an odd integer `m>=3`. In a uniformly random labelled tournament `T_n` on `n` vertices, let `X_{n,m}` count `m`-vertex subsets `S` whose internal outdegrees all have parity `c_m=(m-1)/2 mod 2`. Put `p_m=2^(1-m)` and `N=binom(n,m)`. Then for **every** `n>=m`,

```
E[X_{n,m}] = N*p_m,
Var(X_{n,m}) = N*p_m*(1-p_m).
```

As `n -> infinity` with `m` fixed,

```
          X_{n,m} - N*p_m
Z_{n,m} = --------------------  ==>  Normal(0,1)
          sqrt(N*p_m*(1-p_m))
```

in distribution. More precisely, for each fixed positive integer `r`,

```
E[Z_{n,m}^r] =
    (r-1)!! + O_(m,r)(1/n)       if r even,
    O_(m,r)(1/sqrt(n))           if r odd.
```

All assertions hold **uniformly over arbitrary fixed vertex-sign assignments** for the signed equal-parity predicate `(-1)^outdeg_S(v) * (-1)^epsilon_v` constant over `S`: in fact the entire distribution is identical by the deterministic switching involution, as in `fresh-vertex-independence-agent17.md`.

The exact third central moment and its leading alternating sign are derived separately in that note; the above method-of-moments estimate is consistent with the sharp `n^(-1/2)` third normalized moment.

## 1. Independent edge signs and a cut-Walsh expansion

For each unordered vertex pair `e={u,v}`, choose a deterministic canonical orientation, and let `xi_e in {+1,-1}` encode the actual tournament orientation relative to it. Under the uniform random-tournament model the `xi_e` are mutually independent symmetric Rademacher variables.

Fix an odd `m`-subset `S`. Its mod-two outdegree vector `d_S=(d_S(v))_(v in S)` has parity sum
```
sum_(v in S) d_S(v) = binom(m,2) = m*c_m  (mod 2).
```
The `m` parity equations `d_S(v)=c_m` have exactly one linear dependence. Orthogonality of characters on this affine hyperplane gives the **exact identity**
```
1_{S successful}
 = p_m * sum_{[U] in P(S)/(U ~ S\\U)}
       (-1)^(sum_(v in U) (d_S(v)+c_m)).
                                                        (1)
```
The sum has `2^(m-1)` terms, one for each complementary pair `[U]={U,S\\U}`. The two terms in a pair coincide because the total exponent over `S` vanishes. The empty/full pair contributes one.

For a nonempty proper `U`, each edge internal to `U` contributes twice to the parity sum, each edge internal to `S\\U` contributes zero, and each edge in the complete bipartite cut `delta_S(U)={ {u,v}: u in U, v in S\\U }` contributes once. Thus there is a deterministic `eta_(S,U) in {+1,-1}`, dependent on canonical edge orientation but irrelevant to orthogonality, such that
```
(-1)^(sum_(v in U) (d_S(v)+c_m))
   = eta_(S,U) * product_(e in delta_S(U)) xi_e.       (2)
```
The cut `delta_S(U)` touches **all m vertices of S** because both cut sides are nonempty. It uniquely determines the underlying set `S` as its nonisolated vertex support, and uniquely determines the unordered bipartition `[U]` because the graph of this cut is connected. Hence the nonconstant Walsh monomials in (1), as `S` and `[U]` vary, are all distinct. Write `M=2^(m-1)-1` for their number per set.

Summing (1) over all `S`, and centring, gives
```
Y:=X_{n,m}-N*p_m
 = p_m * sum_(|S|=m) sum_([U] nontrivial) eta_(S,U) chi_(S,U),
chi_(S,U) := product_(e in delta_S(U)) xi_e.           (3)
```
Distinct Walsh monomials are orthogonal in `L^2` under the independent symmetric edge signs. Therefore
```
E[Y]=0, Var(Y) = N*M*p_m^2 = N*p_m*(1-p_m),             (4)
```
because `M*p_m=1-p_m`. This yields the exact mean and variance at every `n`.

## 2. Vertex-covering lemma for nonzero higher moments

Expand `E[Y^r]` using (3). A tuple of `r` cut monomials has expectation one iff **every edge occurs an even number of times across the cuts**, and otherwise zero. This follows by independence and `E[xi_e]=0`.

**Lemma.** For such a tuple with nonzero expectation, each vertex in `S_1 union ... union S_r` occurs in at least two of the listed sets `S_i` (counted by tuple position). Consequently
```
|S_1 union ... union S_r| <= r*m/2.                    (5)
```

**Proof.** If `v` belonged to just one `S_i`, then, since `delta_(S_i)(U_i)` is a nontrivial complete bipartite cut, `v` is incident to at least one of its edges. No other cut could contain that edge because no other `S_j` contains `v`. The edge would occur once, contradicting nonzero expectation. Hence all participating vertices have multiplicity at least two, and counting the `rm` vertex appearances proves (5). QED.

**Equality lemma.** If `rm` is even and equality holds in (5), the `r` nontrivial cuts occur in disjoint identical pairs: `r` is even, the positions can be perfectly matched, each matched pair has the same `S` and the same cut, and the `r/2` underlying sets are pairwise vertex-disjoint.

**Proof.** Equality means every vertex in the union occurs in exactly two of the tuple positions. For a fixed position `i` and vertex `v in S_i`, let `j(v) != i` be the unique other position containing `v`. Suppose `S_i` has vertices `u,v` with distinct partners `j(u) != j(v)`. Then no other `S_h` contains both `u,v`: their index memberships intersect only in `i`. Thus the unordered edge `{u,v}` occurs in no other cut, and to have even occurrence its coefficient in `delta_(S_i)(U_i)` must be zero. In other words, `u,v` lie on the **same side** of this cut.

Partition `S_i` into its nonempty partner classes `V_j={v in S_i:j(v)=j}`. If at least two classes exist, the preceding argument forces the cut-side bit to agree across every two different classes, and hence, by comparison through an element of a different class, across any two vertices *inside* the same class as well. The cut side is therefore constant across `S_i`, contradicting that `U_i` is nonempty and proper. Hence `j(v)=j_i` is constant over `S_i`.

It follows that `S_i subset S_(j_i)`. Both have size `m`, so they are equal; all vertices of their common `S_i` occur only in positions `i,j_i`, and the two corresponding cut supports must coincide, since each edge must occur an even number of times and cannot occur in any other cut. Thus these positions are a matched identical pair. Distinct such matched pairs have disjoint underlying sets (else a shared vertex would appear at least four times). The tuple partitions into identical disjoint pairs. QED.

## 3. Counting surviving moments

Fix `m,r`. There are finitely many abstract equality/overlap patterns of `r` labelled `m`-sets together with `r` nontrivial cuts (at most `2^(mr)` rough choices of memberships and `2^(mr)` cut-side patterns). For any such pattern with union of `v` vertices, the number of its embeddings into `[n]` is at most `n^v`; all coefficients `eta` have absolute value one. Thus by (5), all nonzero contributions to `E[Y^r]` have at most `floor(rm/2)` vertices. The total contribution from patterns with union size at most `floor(rm/2)-1` is
```
O_(m,r)(n^(floor(rm/2)-1)).                            (6)
```

If `r` is odd, `m` is odd, so `rm` is odd and `floor(rm/2)=(rm-1)/2`. Therefore
```
E[Y^r] = O_(m,r)(n^((rm-1)/2)).
```
Since `Var(Y)=(p_m(1-p_m)/m!)n^m+O_m(n^(m-1))`, normalizing gives
```
E[Z^r] = O_(m,r)(n^(-1/2)).                            (7)
```

If `r=2s` is even, the equality lemma identifies every contribution with the maximal union `sm`: the `2s` positions are paired in one of `(2s-1)!!` perfect matchings; each pair contains an identical cut, and the `s` underlying `m`-sets are disjoint. Choose them in the order of the matched pairs: the number of such choices is
```
prod_(j=0)^(s-1) binom(n-j*m,m)
    = N^s + O_(m,s)(n^(ms-1)).
```
For each chosen set there are `M` choices of its nontrivial cut. Each cut pair contributes coefficient `(p_m eta)^2=p_m^2`. Different pairings cannot represent the same maximal-union tuple, because its twofold vertex incidences uniquely identify each pair. Consequently
```
E[Y^(2s)]
 = (2s-1)!! * (N*M*p_m^2)^s + O_(m,s)(n^(ms-1)).
```
Using the exact variance (4) gives
```
E[Z^(2s)] = (2s-1)!! + O_(m,s)(1/n).                    (8)
```

Equations (7),(8) prove convergence of every fixed moment to the corresponding standard Gaussian moment. The laws are tight since each `Z` has variance one. The standard Gaussian distribution is uniquely determined by its moments (e.g. its moment-generating function exists near zero), so the method of moments gives `Z ==> Normal(0,1)`. No assumption of independence of the *subset-success indicators* beyond orthogonality of the edge Walsh expansion was made.

## 4. Multivariate limit: distinct odd orders become independent Gaussians

**Joint Gaussian theorem.** Fix any finite list of *distinct* odd integers `3<=m_1<...<m_h`. Form the centered, variance-normalized counts `Z_(n,m_j)` as above on the **same random tournament**. Then
```
(Z_(n,m_1),...,Z_(n,m_h)) ==> (G_1,...,G_h),
```
where the `G_j` are **independent** standard Gaussians. The conclusion also holds simultaneously for any fixed vertex-sign assignment (the same switching involution acts on every odd order).

**Proof.** Fix nonnegative integers `r_1,...,r_h`, let `R=sum r_j`, and expand the mixed moment
`E[prod_j Y_(n,m_j)^(r_j)]` into `R` nontrivial Walsh-cut characters. The sum of their vertex-support sizes, counting multiplicity, is `L=sum_j r_j*m_j`. Every vertex in a nonvanishing character product must appear in at least two of the listed subsets by the same no-unique-vertex lemma, so the union contains at most `L/2` vertices.

If equality `|union|=L/2` holds, each vertex belongs to exactly two tuple positions. The *partner-class argument* of the equality lemma does not need the subset sizes to be equal: for each position `i`, nontriviality of its cut forces every vertex in `S_i` to have the same second occurrence position `j_i`; thus `S_i subset S_(j_i)`. As the latter set contains all vertices of `S_i`, it has at least one vertex partnered with `i`, and its own nontrivial cut forces **all** its vertices to partner with `i`. Therefore `S_(j_i) subset S_i`, and the two sets, including their sizes, agree. The two cuts must likewise be identical. Thus equality forces disjoint pairs of **identical sets of the same size**.

When some `r_j` is odd, at least one type cannot be perfectly paired with its own type. Every contributing pattern therefore has strictly fewer than `L/2` distinct vertices, and the standardized mixed moment vanishes at rate `O(n^(-1/2))` (or faster), because its denominator is of order `n^(L/2)`. When every `r_j` is even, the maximal-union terms are independently chosen pairings within each size class; disjoint supports across all pair classes affect only lower-order counts. The standardized mixed moment is
```
prod_j (r_j-1)!! + O_(m_1,...,m_h,r_1,...,r_h)(1/n).
```
These are exactly the mixed moments of independent standard normals. All mixed moments converge, and the limiting multivariate Gaussian is moment-determinate (its multivariate moment-generating function exists everywhere). Joint tightness follows from unit marginal variances. This proves the claimed joint convergence. QED.

In fact the exact cross covariance is **zero for every finite n** whenever `m_i != m_j`, not only asymptotically: cut monomials from distinct sizes have different numbers of nonisolated supporting vertices, so no Walsh character occurs in both expansions. Exact covariance zero alone would not imply independence at finite n; the joint Gaussian limit supplies the stronger asymptotic conclusion.

## 5. Slowly growing odd orders

The Gaussian limit survives a limited but explicit growth of `m` with `n`.

**Growing-order theorem.** Let `m=m(n)>=3` be odd, `n>=m`, and suppose
```
m * log(m+1) = o(log n).
```
Then the same standardized count `Z_(n,m)` converges in law to `Normal(0,1)`. The conclusion is uniform over arbitrary deterministic vertex-sign assignments, by switching.

**Uniform moment bounds.** For each fixed integer `r>=1`, there is a constant `C_r` independent of `m,n` such that, when `m<=n/(2r)`,
```
|E[Z_(n,m)^r]| <= n^(-1/2)*exp(C_r*m*log(m+1))           (r odd),
|E[Z_(n,m)^r]-(r-1)!!|
       <= C_r*m^2/n + n^(-1)*exp(C_r*m*log(m+1))        (r even).
                                                               (21)
```
The constants in the exponent are not optimized.

**Proof.** Write `L=rm`, `v_*=floor(L/2)` and `M=2^(m-1)-1`. Every contributing `r`-tuple of cut characters has union size at most `v_*`. For any specified union vertex set of size `v`, the number of ordered tuples of `r` supported `m`-sets and their nontrivial cuts is at most
```
[binom(v,m)*2^m]^r <= (v^m*2^m)^r <= (rm)^(rm)*2^(rm).
```
There are at most `n^v` assignments of `v` vertices to the ambient set. Summing over `1<=v<=v_*`, and using `n>=2`, bounds the total absolute contribution from all configurations with union size at most `v_*-a` (`a=0` or `1`) by
```
2*r*m * p_m^r * n^(v_*-a) * (rm)^(rm)*2^(rm).          (22)
```
This deliberately overcounts vertex sets, labelled abstract overlaps and sign choices; it is an absolute upper bound and needs no cancellations.

For `m<=n/(2r)`, the elementary product formula gives `N=binom(n,m)>=(n/m)^m`. Also `1-p_m>=3/4`. Therefore the normalizing denominator `[N*p_m*(1-p_m)]^(r/2)` is at least `[(n/m)^m p_m/2]^(r/2)`. Dividing (22) by that quantity and using `p_m=2^(1-m)` yields
```
absolute normalized bound
 <= n^(v_*-a-rm/2) * exp(C_r*m*log(m+1))             (23)
```
for a constant depending only on `r`. One can choose any sufficiently large linear-in-`r` constant, for example `C_r=10r^2` for `m>=3`; the bound follows by taking logarithms of the explicit factors `2rm (rm)^(rm) 2^(rm) m^(rm/2) p_m^(r/2) 2^(r/2)`.

For odd `r`, all terms have `v<=v_*=(rm-1)/2`; set `a=0` in (23), giving the first inequality of (21). For even `r=2s`, the equality lemma determines the `v=sm` terms as
```
(2s-1)!! * p_m^(2s) * M^s * prod_(j=0)^(s-1) binom(n-j*m,m).
```
The relative difference of the product from `N^s` is bounded by `O_r(m^2/n)`: indeed, the ratio of each factor to `N` is
```
prod_(u=0)^(m-1) (n-j*m-u)/(n-u)
 = prod_(u=0)^(m-1) [1-j*m/(n-u)],
```
and, for `j<=s-1` and `m<=n/(2r)`, every denominator is at least `n-m>=n/2`. The inequality `1-prod(1-x_u)<=sum x_u` for `0<=x_u<=1` gives a deficit at most `2jm^2/n` per factor, and at most `O_r(m^2/n)` for the whole product. All smaller-union terms obey (23) with `a=1`, proving the second bound of (21).

Under `m log(m+1)=o(log n)`, both exponential error terms tend to zero for every fixed `r`, and `m^2/n->0`. Thus all normalized moments converge to Gaussian moments. Tightness follows from unit variance, and Gaussian moment determinacy again yields convergence in distribution. QED.

The growth condition is **sufficient**, not claimed optimal. In particular no asymptotic statement is made here when `m` is a positive fraction of `log n` or larger. The explicit estimate concerns each fixed moment order and is not a uniform-in-all-moments Berry–Esseen inequality.

## 6. Signed colours and scope

With fixed vertex sign bits `epsilon_v`, reverse the ambient tournament edges exactly when their endpoints have different signs. For every odd subset `S`, its switched outdegree parity at `v` is its original outdegree parity plus `sum_(u in S) epsilon_u + epsilon_v`. Thus requiring the products `(-1)^outdeg_S(v) (-1)^epsilon_v` to be constant over `v in S` is exactly the same as requiring all outdegrees in the switched tournament to have parity `c_m`. The switch is a measure-preserving involution on uniformly random tournaments. Hence all laws above, including the **finite-n exact variance** and the Gaussian limit, are identical for arbitrary fixed two-colour assignments.

This theorem concerns fixed odd `m` and random tournaments. It does **not** assert a uniform-in-m normal approximation, does not supply a Berry–Esseen rate, and does not establish the deterministic all-m normalized maximum conjectured in Sikora–Kuc Conjecture 9.1. Moment rates `O_(m,r)(n^-1/2)` and `O_(m,r)(n^-1)` are per fixed integer moment order `r`; they do not themselves imply a distributional convergence rate. The primary mathematical interest is the precise demonstration that strong overlapping-subset correlations nevertheless leave the limiting fluctuations Gaussian.
