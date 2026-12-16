# Gaussian limit for counts of odd equal-parity subtournaments

**Agent 17, 14 December 2026.** Self-contained author-level probability theorem for the Sikora–Kuc equal-outdegree-parity setting. This is a new fixed-order random-host companion, **not** a deterministic uniform-density bound for Conjecture 9.1. Independent novelty and mathematical review remain to be obtained.

## Literature and novelty boundary (scoped)

The case m=3 counts directed cyclic triangles. Its Gaussian limit, with mean binom(n,3)/4 and variance 3 binom(n,3)/16, is **classical**, proved by P. A. P. Moran (1947) and reproduced in tournament monographs. It must not be presented as a new theorem or new solution to an open problem.

Pontus Andersson (von Brömssen), *On the asymptotic distributions of subgraph counts in a random tournament*, Random Structures & Algorithms **13** (1998), 249–260, DOI 10.1002/(SICI)1098-2418(199810/12)13:3/4<249::AID-RSA4>3.0.CO;2-V, studies limiting tournament pattern-count distributions and may cover related fixed-pattern instances. Only its abstract and bibliographic record were accessible in this invocation; no theorem-level priority comparison with its full text has been completed. Do **not** claim originality for fixed-m Gaussianity without that comparison. The distinctive concrete results of the present proof are the exact all-m parity variance, the simultaneous independent-Gaussian limit for distinct odd sizes, and the explicit slowly-growing-m sufficient regime; these too require an external priority audit before any novelty assertion.

The 2026 source motivating this dossier is W. Sikora and P. Kuc, *A parity identity for tournaments and the inducibility of carousels*, arXiv:2612.14000v1 (8 December 2026). Its Conjecture 9.1 is an **unrestricted deterministic normalized density** problem, not the random-tournament CLT proved here. The original source itself treats vertex-signed parity-coloured sets. The switching reduction in the companion note identifies exactly which signed predicate is covered.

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

## 5. Slowly growing odd orders: exponential overlap-pattern bound

**Theorem.** For any odd integer sequence m=m(n)>=3 satisfying m=o(log n), the standardized count Z_(n,m) converges in law to N(0,1). This holds uniformly over fixed vertex-sign assignments.

**Quantitative fixed-moment bounds.** For every fixed r>=1, a constant C_r exists such that for n>=2rm:
- odd r: |E[Z^r]| <= n^(-1/2) exp(C_r*m);
- even r: |E[Z^r]-(r-1)!!| <= C_r*m^2/n+n^(-1) exp(C_r*m).

**Proof.** In an r-tuple of cut-Walsh characters with nonzero product expectation, every vertex appears in at least two participating m-sets; hence their union size v is at most v_*=floor(rm/2). To count tuples on a specified v-vertex union, assign each vertex its *membership type*, a nonempty subset of the r tuple positions (at most q_r=2^r-1 choices per vertex). Then assign the cut-side bits to the rm vertex incidences (at most 2^(rm) choices). This overcounts even the invalid configurations, so at most

    binom(n,v)*q_r^v*2^(rm)

tuples can have exactly v union vertices. Unlike selecting each m-set independently, this bound has only exponentially many overlap types in m for fixed r. For a=0 or 1, all configurations with v<=v_*-a thus contribute at most

    (rm+1)*p_m^r*n^(v_*-a)*q_r^(v_*)*2^(rm)/(v_*-a)!

in absolute value (provided v_*-a>=0), because n>=2rm implies binom(n,v) is increasing over this range.

With N=binom(n,m), the exact variance V=N*p_m*(1-p_m) satisfies

    V >= n^m*p_m/(2^(m+1)*m!)

since N>=(n/2)^m/m! and 1-p_m>=1/2. Dividing by V^(r/2), using p_m=2^(1-m), the preceding absolute contribution is at most

    n^(v_*-a-rm/2) * [2^r*(rm+1)*2^(rm)*q_r^(v_*)] * (m!)^(r/2)/(v_*-a)!.

For fixed r, the bracketed factor times the factorial ratio is <=exp(C_r*m). Indeed, with v=v_*-a, the elementary estimates m!<=m^m and v!>=(v/e)^v give

    (m!)^(r/2)/v! <= m^(rm/2-v)*(e*m/v)^v,

and rm/2-v<=3/2; m/v remains bounded in terms of r when v>=1 (the finitely many v=0 cases follow directly). The powers of 2 and q_r and polynomial prefactors are all exp(O_r(m)).

For odd r, rm is odd, v_*=(rm-1)/2, and the bound with a=0 is n^(-1/2)exp(C_r*m). For even r=2s, the maximal-union v=sm terms are exactly the disjoint identically paired cut tuples by the equality lemma. Their contribution is (2s-1)!! times the s-th power of the variance, up to a relative O_r(m^2/n) correction: the disjoint set count is product_(j=0)^(s-1)binom(n-jm,m), differing from N^s by O_r(m^2/n). All remaining tuples have v<=sm-1 and contribute at most n^(-1)exp(C_r*m). This proves both estimates.

Under m=o(log n), exp(C_r*m)=n^o(1) and m^2/n=o(1) for every fixed r, so all standardized moments converge to the corresponding Gaussian moments. Tightness and Gaussian moment determinacy prove the claimed distributional limit. QED.

The growth condition is sufficient, not claimed optimal. In particular no uniform-in-r distributional error bound or convergence for m comparable to log n is claimed.

## 6. Signed colours and scope

With fixed vertex sign bits `epsilon_v`, reverse the ambient tournament edges exactly when their endpoints have different signs. For every odd subset `S`, its switched outdegree parity at `v` is its original outdegree parity plus `sum_(u in S) epsilon_u + epsilon_v`. Thus requiring the products `(-1)^outdeg_S(v) (-1)^epsilon_v` to be constant over `v in S` is exactly the same as requiring all outdegrees in the switched tournament to have parity `c_m`. The switch is a measure-preserving involution on uniformly random tournaments. Hence all laws above, including the **finite-n exact variance** and the Gaussian limit, are identical for arbitrary fixed two-colour assignments.

This theorem concerns fixed odd `m` and random tournaments. It does **not** assert a uniform-in-m normal approximation, does not supply a Berry–Esseen rate, and does not establish the deterministic all-m normalized maximum conjectured in Sikora–Kuc Conjecture 9.1. Moment rates `O_(m,r)(n^-1/2)` and `O_(m,r)(n^-1)` are per fixed integer moment order `r`; they do not themselves imply a distributional convergence rate. The primary mathematical interest is the precise demonstration that strong overlapping-subset correlations nevertheless leave the limiting fluctuations Gaussian.
