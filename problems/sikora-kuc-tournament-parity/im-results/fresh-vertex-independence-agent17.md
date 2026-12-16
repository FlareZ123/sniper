# Triple correlations and connected fresh-edge independence for signed tournaments

**Agent 17, 14 December 2026.** Author-level exact random-host correlation and deterministic forbidden-pattern theorems, including arbitrary fixed vertex signs, complementing `rooted-hypergraph-extension-law-agent17.md` for Sikora–Kuc Conjecture 9.1. The original deterministic conjecture is not resolved.

## Full vertex-signed extension

All of the preceding *probability and impossibility results* remain exactly true for **arbitrary fixed signs on vertices**. This includes the two-coloured version relevant to the Sikora–Kuc equal-signed-parity predicate.

Fix an arbitrary function `epsilon:V -> F_2`; its sign is `sigma_v=(-1)^epsilon_v`. Call an odd-order induced set `S` *signed-successful* when the values `(-1)^{outdeg_S(v)}sigma_v` are independent of `v in S`. The common output sign may vary between sets. Put `e(S)=sum_(v in S) epsilon_v` in `F_2`. Summing the parity equations over the odd number `m` of vertices forces the common parity to be `c_m+e(S)`. Thus the **exact signed target** is
```
outdeg_S(v) = c_m + e(S) + epsilon_v       in F_2,   v in S.        (20)
```
In particular its sum over `S` is `m*c_m + (m+1)e(S) = binom(m,2)` modulo two.

Therefore, the star incidence and connected fresh-edge conditional-surjectivity proofs apply unchanged, for every fixed sign function: each odd `m`-set still has success probability `p_m=2^(1-m)`, and any family with a connected fresh-edge ordering has independent success indicators.

### Exact global switching equivalence

For an arbitrary fixed vertex-sign function `epsilon_v in F_2`, obtain `T^epsilon` from tournament `T` by reversing exactly the edges whose endpoints have different signs. This operation is an involutive bijection on tournaments. For every odd `m`-set `S` and `v in S`,
```
outdeg_(T^epsilon[S])(v)
 = outdeg_(T[S])(v) + sum_(u in S\\{v})(epsilon_u+epsilon_v)
 = outdeg_(T[S])(v) + e(S) + epsilon_v      (mod 2).
```
The second equality uses odd `m-2`. Thus the signed success equation (20) is **equivalent** to ordinary unsigned success `outdeg_(T^epsilon[S])(v)=c_m` for every `v in S`.

This holds **simultaneously for all odd subsets at all odd orders**. Therefore the full signed-success indicator vector of `T` is exactly the unsigned-success indicator vector of `T^epsilon`. In particular all joint probabilities for *arbitrary families* in random tournaments are the same in signed and unsigned settings (switching preserves the uniform law), and every deterministic counting extremum based solely on these indicators is identical. This is a genuine deterministic reduction, not a random-host heuristic. The direct signed triple-dependency check below is an independent algebraic confirmation. This result concerns this specific parity-sign predicate, not arbitrary coloured tournament predicates.

For the all-overlapping triple of the exact classification, write `A,B,C` for the equal-sized pair-only atoms and `D` for their odd-sized common intersection. The binary **coefficient matrix is unchanged** by signs, so its row-nullity remains exactly four. The extra dependency over all vertices `v in D` in all three sets now demands the right-hand side
```
sum_(i=1)^3 sum_(v in D) [c_m + e(S_i) + epsilon_v]
 = c_m + sum_(i=1)^3 e(S_i) + e(D)
 = c_m + e(D) + e(D)
 = c_m                                                 (mod 2).
```
Here every vertex of a pair-only atom belongs to exactly two of the three sets, and each vertex of `D` belongs to all three, so `sum_i e(S_i)=e(D)` modulo two. The actual sum of induced outdegrees is still `binom(|D|,2)`, because cross-atom edge contributions appear twice. Thus the compatibility test is **unchanged**: `t=(m-|D|)/2` must be even. For all fixed signs, the triple-success probability is `0` for odd `t`, and `2p_m^3` for even `t`; if an exclusive vertex exists it is `p_m^3`.

Consequently the sharp **at-most-two successful one-vertex deletions** theorem, the exact first three factorial moments, the binomial-form variance, and the alternating signed-skewness asymptotic all hold for any fixed two-colouring. No averaging over colours, exchangeability of colours, or condition on the colour frequencies is required.

The distinction matters: when signs vary, the common outdegree parity itself need *not* equal `c_m`; equation (20), rather than the unsigned equation, is essential to correctly match the coloured predicate. The result still does **not** solve the all-order deterministic density conjecture, since signed-successful density in a fixed optimized host is not controlled by random-host independence.

## Theorem

Fix an odd integer `m>=3`. Let `S_1,...,S_k` be distinct `m`-subsets of a finite vertex set. Suppose they can be ordered so that, for each `i>=2`,

```
S_i \ (S_1 union ... union S_(i-1)) != empty.
```

In a tournament whose oriented edges are independent and uniformly random, let `E_i` assert that **every** outdegree inside the subtournament induced by `S_i` has parity `c_m = (m-1)/2 (mod 2)`. Then the `E_i` are mutually independent, and for every subset `I subset {1,...,k}`,

```
P(all E_i, i in I) = 2^(-(m-1)|I|).
```

Equivalently, the success indicators are independent Bernoulli variables of parameter `p_m=2^(1-m)`.

No upper bound on the intersection sizes of pairs of sets is needed. A fresh vertex may occur in later sets; it need not be globally private.

## Proof

First consider any single odd-order set `S` and select a vertex `v in S`. Condition on the orientations of **all** edges except the `m-1` edges `{v,u}` for `u in S\{v}`. Encode these free orientations as a vector `x in F_2^(m-1)`. Changing the edge `{v,u}` toggles the mod-two outdegrees of `v` and `u`, so the linear map from `x` to the outdegree-parity vector on `S` is exactly the incidence map of a star. Its `m-1` columns are linearly independent; its image is the even-coordinate-sum subspace of `F_2^S`.

The parity of the sum of the outdegrees on `S` is always
`binom(m,2) (mod 2) = m c_m (mod 2)`. Thus the demanded constant vector `c_m 1_S` is in the one affine parity class accessible by the free star orientations, for **every** conditioning of the remaining edges. Exactly one of the `2^(m-1)` star assignments makes `S` successful. Therefore its conditional success probability is always `p_m`.

For the stipulated ordering, choose a fresh vertex `v_i in S_i\(S_1 union ... union S_(i-1))`. Every edge of the star `{v_i,u}`, `u in S_i\{v_i}`, is absent from every earlier induced subtournament. Conditional on the entire collection of orientations outside this star, the previous success events are measurable, while the current success event has conditional probability exactly `p_m`, as proved above. Hence for any event `A` determined by earlier success indicators,
`P(A and E_i)=p_m P(A)`.

Inductively, the full sequence of indicators is independent. A subsequence inherits the same fresh-vertex property under its inherited order, giving the displayed joint formula for arbitrary `I`. QED.

## Explicit nonlinear hypergraph consequence

In the block-extension notation of the earlier rooted law, take pairwise disjoint nonempty blocks `B_j` of common order `r`, an anchor `W` of odd order `w`, and `q>=2` with `m=w+qr` odd. Let `H` be a simple `q`-uniform hypergraph with edges `e_1,...,e_k` admitting an ordering in which each edge has a block-index absent from all earlier edges. The tournament events on
`S_e = W union (union_{j in e} B_j)`
are **exactly independent** and
`P(all successful) = p_m^k`.

In particular, for `q=3`, `e_1={1,2,3}`, `e_2={2,3,4}`, and `e_3={3,4,5}`, consecutive edges share two block indices, so the hypergraph is *not linear*. Nevertheless the three success events are independent, with joint probability `p_m^3`. More generally, sunflowers with any common `q-1`-block core and a new petal block per edge satisfy the formula.

The conclusion agrees with the incidence-rank heuristic (`rho=k`, since each successive incidence row has a fresh column), but does **not** rely on the previous linear-hypergraph residual-edge disjointness argument. The new star-conditioning proof works despite repeated pairs of block indices.

## Stronger independence criterion: connected fresh-edge graphs

**Theorem (fresh-edge spanning criterion).** Let `m>=3` be odd and let `S_1,...,S_k` be distinct `m`-subsets ordered arbitrarily. For each `i`, let `G_i` be the simple graph with vertex set `S_i` whose edges are the unordered pairs `{u,v} subset S_i` which do not lie together in **any** earlier subset `S_j`, `j<i`. If every `G_i` is connected, then the equal-parity success events of these sets in a uniformly random tournament are mutually independent Bernoulli variables of parameter `p_m=2^(1-m)`.

**Proof.** Write the mod-two outdegree equations on `S_i` after conditioning on all orientations other than the edges of `G_i`. The latter orientations are independent unbiased bits; changing one such edge toggles the two corresponding outdegree parities. The `F_2` vertex-edge incidence matrix of a connected graph on `m` vertices has image exactly the even-coordinate-sum subspace and rank `m-1` (the `m-1` columns of a spanning tree are independent; every column has even sum). The fixed orientations outside `G_i` determine an affine translate of that subspace. The required vector `c_m 1_{S_i}` is in this affine class, since the total parity of the outdegrees in any tournament on `S_i` equals `binom(m,2)=m c_m`. Consequently exactly a fraction `2^{-(m-1)}` of the `2^{|E(G_i)|}` free-edge assignments produce success.

Crucially, *none* of these edges appears in any earlier induced set, by their definition. Hence the earlier success indicators are measurable under the conditioning, while the conditional probability of `E_i` is always `p_m`. Iterated conditioning proves mutual independence. Every subsequence retains connectedness of its fresh-edge graphs (removing earlier constraints can only add fresh edges), so every subfamily has the same product joint probability. QED.

A fresh vertex in `S_i` implies that `G_i` contains its full star and hence is connected. Thus the original fresh-vertex theorem is a special case, but the connected-fresh-edge condition can also hold when *all* vertices of `S_i` appeared in earlier sets. For a strict example at `m=5`, take the ordered sets
```
S1={1,2,5,8,9},
S2={2,3,4,6,8},
S3={1,6,7,8,9},
S4={1,2,4,5,7}.
```
The second set has fresh vertices `3,4,6`, and the third has fresh vertex `7`. In contrast, `S4` has **no** fresh vertex: all five of its vertices already occur in the union of the first three sets. Nevertheless its fresh-edge graph has exactly the five edges
`{1,4},{2,7},{4,5},{4,7},{5,7}`, which form a connected graph on `S4`. Therefore the four success indicators are independent by the stronger theorem, but the fresh-vertex theorem alone does not establish this ordering's independence.

**Boundary.** Connectivity is a sufficient condition for the *conditional* uniform probability, not a necessary condition for unconditional mutual independence. If `G_i` is disconnected, the compatible parity-coset count can depend on previous orientations, as in the complete three-set classification below.

## Complete three-set joint law and an infinite forbidden family

**Theorem (exact triple classification).** Let `m>=3` be odd, and let `S_1,S_2,S_3` be distinct sets of size `m`. In a uniformly random tournament let `E_i` be their required common-outdegree-parity success events and `p_m=2^(1-m)`.

If at least one of the three sets contains a vertex belonging to neither other set, then
```
P(E_1 and E_2 and E_3) = p_m^3.
```
Otherwise the Venn diagram necessarily consists of three pairwise-only atoms
```
A=(S_1 intersection S_2)\\S_3,
B=(S_1 intersection S_3)\\S_2,
C=(S_2 intersection S_3)\\S_1
```
of equal size `t>=1`, and the triple intersection `D=S_1 intersection S_2 intersection S_3` has odd size `d=m-2t>=1`. In this case
```
P(E_1 and E_2 and E_3) = 0        if t is odd,
                           2*p_m^3 if t is even.
```
Thus every odd `t` produces an **absolute deterministic impossibility**, extending the one-deletion `t=1` case to arbitrarily larger unions `|S_1 union S_2 union S_3|=m+t`.

**Proof of the first case.** Put the set with an exclusive vertex last; the two other distinct equal-sized sets can be put in either order. The second set introduces a fresh vertex because two distinct equal-sized sets cannot contain one another. The final set introduces its exclusive vertex. Apply the fresh-vertex independence theorem.

**Venn reduction.** In the second case the three exclusive atoms are empty. If `a,b,c` denote the sizes of `A,B,C`, equality of `|S_1|=a+b+d`, `|S_2|=a+c+d`, and `|S_3|=b+c+d` forces `a=b=c=t`. Distinctness forces `t>=1`, and `d=m-2t` is odd and positive.

**The one extra binary linear dependence.** For every incidence `(i,v)` with `v in S_i`, write the parity equation demanding `outdeg_(S_i)(v)=c_m`. Regard these `3m` equations as affine equations in the independent orientation bits of the edges in the union. A homogeneous linear dependence of their coefficients is specified by bits `lambda_(i,v)`. For every unordered pair `{u,v}`, its coefficient vanishes precisely when
```
sum_(i : {u,v} subset S_i) (lambda_(i,u)+lambda_(i,v))=0  in F_2.    (13)
```
The complete bipartite edges between `A,B` occur only in `S_1`, so (13) forces `lambda_(1,v)=alpha` for every `v in A union B`. Similarly the `A,C` edges force `lambda_(2,v)=beta` on `A union C`, and `B,C` force `lambda_(3,v)=gamma` on `B union C`. For `v in D`, the edges between `v` and `A,B,C` then give
```
lambda_(1,v)+lambda_(2,v)=alpha+beta,
lambda_(1,v)+lambda_(3,v)=alpha+gamma,
lambda_(2,v)+lambda_(3,v)=beta+gamma.
```
Hence for each `v in D` there is a bit `delta_v` with
```
(lambda_(1,v),lambda_(2,v),lambda_(3,v))
       =(alpha+delta_v,beta+delta_v,gamma+delta_v).
```
An edge within `D` belongs to all three sets, so (13) gives `delta_u=delta_v`. When `d=1` there is only one value anyway. Thus all `delta_v=delta`. Every remaining edge equation follows from these forms. There are exactly four free parameters `alpha,beta,gamma,delta`; they are linearly independent because `A,B,C,D` are all nonempty. The homogeneous coefficient matrix therefore has row nullity four and exact rank
```
3m-4 = 3(m-1)-1.                                             (14)
```
Three dependencies are the familiar sum of all `m` outdegree equations within an individual `S_i`; they are automatically consistent because `m*c_m=binom(m,2) (mod 2)`. The fourth, represented by `alpha=beta=gamma=0,delta=1`, sums all outdegree equations at all vertices of `D` in all three sets.

**Exact compatibility of the fourth dependence.** Independently of orientations,
```
sum_(i=1)^3 sum_(v in D) outdeg_(S_i)(v)
         = binom(d,2)   (mod 2).                              (15)
```
Indeed, the contributions of edges from `D` to any pairwise-only atom appear twice and cancel, while each edge internal to `D` appears three times and contributes exactly one modulo two. If all three sets are successful, the left side must equal `3d*c_m=c_m` modulo two, since `d` is odd. Using `c_m=(m-1)/2` and `binom(d,2)=(d(d-1))/2=(d-1)/2 (mod 2)`, these two sides agree exactly when
```
(m-d)/2=t is even.                                          (16)
```
Thus odd `t` makes the affine system inconsistent. When `t` is even, (16) and the three individually automatic dependencies satisfy *every* affine dependency, since (14) proves there are no others. The system is then consistent and has probability `2^(-(3m-4))=2*p_m^3` under independent fair edge orientations. This proves both cases.

**Reproducible small exact check.** With the canonical orientation bit `x_(u,v)` for `u<v`, each row `(i,v)` has one variable for each `u in S_i\\{v}` and right-hand side `c_m + #{u in S_i:u<v} mod 2`. Binary row-reduction gives, for every `m=3,5,7,9,11` and `1<=t<=(m-1)/2`, coefficient rank `3m-4`, augmented rank `3m-3` for odd `t` and `3m-4` for even `t`. These checks corroborate, but are not used in, the proof.

**Deterministic and probabilistic scope.** The odd-`t` obstruction holds in every tournament; the even-`t` value is an exact random-tournament frequency, not a deterministic lower bound on an optimizing tournament. The theorem classifies every three-set joint probability at odd order; for four or more sets additional affine dependencies can occur.

## Exact first three factorial moments in a random tournament

Let `T_n` be a uniformly random labelled tournament on `n>=m` vertices, with fixed odd `m>=3`. Let `X_m(T_n)` count its `m`-vertex induced subtournaments in which all outdegrees have the required common parity. Set
```
N=binom(n,m),       p=2^(1-m).
```
For `1<=t<=(m-1)/2`, put `d=m-2t` and define the integer
```
C_t(n,m) = binom(n,m+t)*(m+t)! / (6*(t!)^3*d!)    if m+t<=n,
           0                                      otherwise.
```

**Exact-moment theorem.**
```
E[X_m]               = N*p,
E[binom(X_m,2)]      = binom(N,2)*p^2,
E[binom(X_m,3)]      = p^3 * (binom(N,3) + sum_t (-1)^t C_t(n,m)).
```
In particular
```
Var(X_m) = N*p*(1-p)
```
**exactly**, despite the substantial overlap between the `m`-sets. The third factorial moment is generally *not* the binomial moment: it records a signed cancellation between forbidden odd-`t` triples and enhanced even-`t` triples. This formula applies for every finite `n>=m`, not only asymptotically.

**Proof.** Each `m`-set succeeds with probability `p` by the star-incidence argument. Any two distinct equal-sized `m`-sets have a fresh vertex in the second set, so their success events are independent, proving the first two moments and variance.

For the third moment, sum the success probabilities over all unordered triples of distinct `m`-sets. The complete three-set theorem says that every triple has probability `p^3`, except those with no exclusive Venn region and three pair-only regions all of size `t`. Those exceptional triples contribute `-p^3` relative to the independent baseline when `t` is odd, and `+p^3` when `t` is even.

To count them, first choose their union of size `m+t`: `binom(n,m+t)` choices. For **labelled** sets, partition that union into the three pair-only atoms `A,B,C` (each size `t`) and their common atom `D` (size `d=m-2t`): there are `(m+t)!/((t!)^3 d!)` ordered partitions. Dividing by `3!=6` converts labelled triples to unordered triples; the division is exact because the three sets are distinct. Hence the number of exceptional unordered triples of type `t` is precisely `C_t(n,m)`. Summing the corrections proves the third formula.

For example, at `m=3`, the sole correction is `-4 binom(n,4)`, so
`E[binom(X_3,3)]=2^(-6)*(binom(binom(n,3),3)-4 binom(n,4))`.
At `m=5`, the correction is
`-20 binom(n,6)+105 binom(n,7)`.
These are exact integer coefficients, not asymptotic expansions. QED.

### Exact third central moment and asymptotic signed skewness

The factorial-moment theorem immediately gives the exact third central moment
```
E[(X_m-Np)^3]
  = N*p*(1-p)*(1-2p) + 6*p^3*sum_t (-1)^t C_t(n,m).           (17)
```
This follows by substituting `X^3=(X)_3+3(X)_2+X` and `X^2=(X)_2+X` into the definition of the third central moment; the independent-binomial contribution is `Np(1-p)(1-2p)`.

More surprisingly, the correction is generally of higher polynomial order than the independent-binomial term. Fix `m=2k+1>=3` and let `n` tend to infinity. The `t=k` summand, whose common intersection is a **single vertex**, has
```
6*C_k(n,m) = n^(m+k)/(k!)^3 + O_m(n^(m+k-1)).
```
All smaller `t` give at most `O_m(n^(m+k-1))`. The usual binomial third central moment is `O_m(n^m)`, and `m<=m+k-1` for `k>=1`. Hence
```
E[(X_m-Np)^3]
 = (-1)^k * p^3/(k!)^3 * n^(m+k) + O_m(n^(m+k-1)).          (18)
```
Together with the exact variance `Np(1-p)` and `N=n^m/m!+O_m(n^(m-1))`, this yields the **signed skewness asymptotic**
```
E[(X_m-Np)^3] / Var(X_m)^(3/2)
  = (-1)^k A_m*n^(-1/2) + O_m(n^(-3/2)),                    (19)
A_m = (p/(1-p))^(3/2) * (m!)^(3/2)/(k!)^3 > 0.
```
The leading sign alternates with `m mod 4`, whereas an independent binomial count of `N` successes would have skewness of order `n^(-m/2)`. For `m=3` and `m=5`, the leading constants are respectively `-2 sqrt(2)` and `+2 sqrt(2)`. This is a new exact consequence of the triple overlap law; it is **not** a central-limit theorem or a deterministic extremal bound.

## Complementary deterministic obstruction: three one-deletion sets cannot succeed

**Theorem (sharp one-deletion multiplicity bound).** Let `m>=3` be odd, let `U` have `m+1` vertices, and let `T` be any tournament on `U`. Of the `m+1` induced `m`-vertex subtournaments `T[U\\{i}]` (`i in U`), at most **two** have all outdegrees of parity `c_m=(m-1)/2 mod 2`. This is sharp: a tournament with two successful deletion sets exists for every odd `m>=3`.

**Proof of the upper bound.** Put `d_v = outdeg_T(v) mod 2`. If `U\\{i}` is successful, then for every `v!=i`,
```
1[v -> i] = d_v + c_m  (mod 2).
```
Indeed the full outdegree equals the restricted outdegree plus the edge indicator to `i`. If deletion sets at distinct `i,j` are both successful, their equations at `j` and `i` respectively give
```
1[j -> i] = d_j+c_m,     1[i -> j] = d_i+c_m.
```
Exactly one of these two edge indicators equals one, hence `d_i+d_j=1 (mod 2)`. Three successful deletions at `i,j,k` would impose `d_i+d_j=d_j+d_k=d_i+d_k=1`, whose sum reads `0=1` in `F_2`. Thus at most two are successful.

**Sharpness.** Choose any two distinct vertices `i,j`. Their two deletion sets `S_i=U\\{i}` and `S_j=U\\{j}` each have order `m`, and the ordered pair `S_i,S_j` has a fresh vertex `i` in its second set. By the fresh-vertex theorem above, both are simultaneously successful with probability `p_m^2>0`. The upper bound ensures that any such tournament has exactly two successful deletions. QED.

**Exact random consequence.** All one-deletion success indicators are pairwise independent, each of probability `p_m`, but every threefold conjunction has probability zero. If `X` counts successful deletions, then `X in {0,1,2}` and, putting `N=m+1`,
```
P(X=2) = binom(N,2) p_m^2,
P(X=1) = N p_m - 2 binom(N,2) p_m^2,
P(X=0) = 1 - N p_m + binom(N,2) p_m^2.
```
These follow *exactly* from `E[X]=Np_m` and `E[binom(X,2)]=binom(N,2)p_m^2`, plus `X<=2`. In particular, higher correlations are not determined by the pairwise law, even at the maximally overlapping one-deletion boundary.

This local obstruction applies to every deterministic tournament, without any random-host assumption. It does not by itself settle the global count or optimization question of Sikora–Kuc Conjecture 9.1.

## Limits and next obstruction

Fresh vertices are sufficient, not necessary, for independence. For three sets without a fresh-vertex ordering, the exact classification above completely decides the joint probability. For four or more sets, overlapping parity equations require a separate joint linear-system analysis. In particular it would be invalid to conclude that all nonlinear hypergraphs have independent success events.

This is exclusively a **random-host** joint law. It does not bound the number of successful subsets in a single optimizing deterministic tournament or complete Sikora–Kuc Conjecture 9.1. Its methodological value is to extend the exact independent regime well beyond linear block hypergraphs and to isolate set-families without an elimination ordering as the genuine residual correlation frontier.
