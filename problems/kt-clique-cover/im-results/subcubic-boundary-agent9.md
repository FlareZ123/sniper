# Boundary-first sampling: the large subcubic core in the DMP conjecture

Agent 9, 2026-12-05. Author-level new partial theorem; independent mathematical review and scoped priority pending. No new complete-original count.

## Statement and relevance

As in the [through-four-t theorem](through-four-t-agent9.md), write H for the complement, f_t(H) for the least size of a family of independent sets covering every independent t-set, and P(n,t) for the balanced Turan product. Write H = r K4 disjoint union F, where Delta(H)<=3 and F contains no K4 component. Put m=|V(F)|, k=t-r.

**Theorem.** If 4t<n<=5t and m>=50000, then f_t(H)<P(n,t). The same strict inequality holds if k<=-m-1, with no restriction on m. Consequently any least-order numerical counterexample in the next interval 4t<n<=5t has Delta(H)<=3 and
```
1 <= m < 50000,   -m <= k <= floor((m-1)/4).
```
This is a finite region of core-size/offset pairs, not a claim that the remaining graphs (with arbitrary r) have been exhausted. Equality in the remaining region is also open. The crucial new ingredient is an independent-set sampler complementary to the earlier neighborhood-defect lemma: it gives an exponential improvement even for efficient dominating sets, where local minima alone give no improvement.

## 1. Boundary-first skip-or-select sampler (new)

Let F be any finite simple K4-free subcubic graph (equivalently, a subcubic graph with no K4 component). Give its vertices a fixed order. The algorithm maintains an active set R, initially V(F), and an independent output J, initially empty.

* If some v in R has a neighbor outside R, choose the first such v. Otherwise choose a minimum-degree vertex in a fixed-order untouched component.
* With probability q=1/32 skip v, deleting only v from R.
* Otherwise choose uniformly a center x in N[v] intersect R, insert x into J, and delete N[x] intersect R.

At termination J is independent: all neighbors of each inserted vertex were removed before later insertions. Fix an independent set S of size l, and put u=m-|N[S]|. Consider the event that the sampler always chooses a center from S when v belongs to N[S], and skips v otherwise. On such a path no remaining vertex of S has been removed. If v is in N[S] and is active, it has a center in S intersect R: a previously selected center would have removed v. Thus the specified choice is always available. Exactly l insertions and u skips occur on a successful path. In particular J=S, a stronger event than S subset J.

Every insertion at a boundary vertex has at most three candidate centers. Starting a new component requires that all previously touched components be fully processed: any nonempty proper active subset of a connected component has a boundary edge. In a noncubic untouched component, choose a vertex of degree at most two, again giving at most three candidates. The only four-choice insertions are first steps of cubic components. Each such component has even order at least six (the unique simple cubic graph on four vertices is K4). If its contributions to l,u are l_i,u_i, then 4l_i+u_i>=|V_i|>=6 and hence l_i+u_i>=2. There are therefore at most (l+u)/2 four-choice insertions on every successful path.

Taking the conditional probabilities along the path (or choosing a deterministic correct center at every branch for this lower bound) gives
```
Pr(J contains S) >= (31/32)^l 3^(-l) (3/4)^((l+u)/2) (1/32)^u
                 = ((31/32)/sqrt(12))^l (sqrt(3)/64)^u
                 >= 4^(-l) (19/17)^l 37^(-u).                    (A)
```
The last inequalities follow by squaring: (31/16)^2/3>(19/17)^2 and 3/4096>1/37^2. The formula includes empty S. This argument needs neither regularity nor connectedness; cubic components are precisely where the extra root cost arises.

**Related exact counting corollary.** For any fixed U subset V(F), the number of independent l-sets S with V(F) minus N[S]=U is at most 12^(l/2). Indeed run the deterministic boundary-first center selection in F-U, without skips, and choose centers uniformly. Every such S dominates F-U. Each boundary insertion has <=3 choices, as does each noncubic root. Every cubic component in F-U still has >=6 vertices and requires at least two centers. Thus every such S has sampling probability >=12^(-l/2), and the outputs S are disjoint events. This bound applies in particular to efficient dominating sets, including the case m=4l, U empty.

## 2. Uniform exponential improvement after projective weighting

Use also the [neighborhood-defect lemma](degree-two-complete-agent9.md#4-stronger-local-minimum-lemma-with-neighborhood-defect) with a=4: the local-minimum sampler includes S with probability at least
```
p1 = 4^(-l) (8/7)^d,   d=4l-|N[S]|=4l-m+u >=0.
```
Let p2 denote the last bound in (A). Put alpha=16/17. We prove that for every independent S of size l,
```
min(3^(-l)/p1, 3^(-l)/p2)
     <= (4/3)^(m/4) alpha^(m/132).                              (B)
```
Write x=l-m/4=(d-u)/4. Dividing the first expression by (4/3)^(m/4) gives
```
(4/3)^x (7/8)^d
 = ((4/3)^(1/4) (7/8))^d ((3/4)^(1/4))^u
 <= alpha^(d+u).
```
Both base comparisons are strict on fourth powers: (4/3)(7/8)^4<alpha^4 and 3/4<alpha^4. Thus d+u>=m/132 proves (B) by p1.

Otherwise divide the second expression by the same target:
```
(4/3)^x (17/19)^l 37^u
 = (17/19)^(m/4) ((4/3)(17/19))^(d/4)
   [37 ((3/4)(19/17))^(1/4)]^u.
```
The base in square brackets, C, exceeds both 1 and the base of the d power. Since d+u<m/132 the expression is <=(17/19)^(m/4) C^(m/132) <=alpha^(m/132). The last comparison is the exact rational inequality
```
(17/19)^132 * 37^4 * (3/4)*(19/17) < (16/17)^4.
```
This proves (B) for all l, including near-perfect codes (d=u=0), the missing regime for the old sampler.

Now mix the two samplers with equal probabilities. By (B) every independent l-set has inclusion probability at least
```
p0 = 3^(-l) / [2 (4/3)^(m/4) alpha^(m/132)].
```
If no independent l-set exists the corresponding cover is empty. Otherwise p0<=1. For m>=1, ceil(m/p0) independent samples leave an expected number of uncovered l-sets at most 2^m exp(-m)<1. Hence there exists an l-set cover of size at most (m+1)/p0:
```
B_l <= 2(m+1) 3^l (4/3)^(m/4) alpha^(m/132).                    (C)
```

## 3. Covering the K4 components and the large-core proof

A t-set in H with l vertices in F prescribes t-l choices among the r K4 components, leaving h=l-k unspecified. Necessarily 0<=h<=r. The [projective subcube hitting lemma](degree-two-complete-agent9.md#5-general-projective-subcube-hitting-lemma) with q=3,b=2 (four projective directions in F_3^2) gives a family of K4 transversals of size <=4^r (3/2)3^(-h) meeting every h-dimensional subcube for h>=1; for h=0 use all transversals, still satisfying this weak upper bound. Combine each such family with the l-set core cover (C). The resulting independent sets of H cover all t-sets with that l. Sum over at most m+1 possible l. The factors 3^l and 3^(-h) cancel:
```
f_t(H)/4^r <= 3(m+1)^2 3^k (4/3)^(m/4) alpha^(m/132).           (D)
```
Write n=4t+s, 1<=s<=t. Then m=4k+s, and
```
P(n,t)/4^r = Q=4^(k-s)5^s,
Q/3^k = (4/3)^(m/4) [(5/4)/(4/3)^(1/4)]^s
       >= (4/3)^(m/4).
```
For m>=50000 put j=floor(m/132)>=378. The polynomial factor in (D) is bounded by
```
3(m+1)^2 alpha^(m/132) <= 3*132^2*(j+1)^2*(16/17)^j <1.
```
At j=378 this is the exact integer comparison
3*132^2*379^2*16^378 <17^378. Successive ratios are at most
(380/379)^2*(16/17)<1. Thus strictness holds for every m>=50000, with no graph enumeration, numerical approximation, or upper bound on r.

## 4. Arbitrarily negative offsets and the remaining frontier

For k<=-m-1, every independent t-set leaves at least -k>=1 K4 components free. Use all maximal independent sets of F (at most 2^m) times a projective transversal family of dimension -k (which is <=r since t>=1). Then
```
f_t(H)/(4^r Q) <= (3/2) 2^m 3^k / Q
                 = (3/2)(8/5)^m (1875/1024)^k
                 <= (3/2)(1024/1875) [(8/5)(1024/1875)]^m <1.
```
Both constants are strictly below one. This includes m=0, because 4t<n implies k<0.

Finally the inherited deletion inequality at a vertex of degree >=4, together with the product difference P(n,t)-P(n-1,t)=P(n-5,t-1), reduces a least-order numerical counterexample in 4t<n<=5t to Delta(H)<=3. Both smaller subproblems stay in the through-five-t range, or have no relevant independent sets; the through-four-t theorem and known t<=4 results provide the base. For degree>4 the target bound is strictly smaller, and at degree=4 equality in both subproblems would force the usual balanced clique union (the four neighbors must be one full K4 of H-v, since partial deletions would leave undersized components and vertices of a K5 cannot be neighbors). Hence the genuinely new numerical obstruction is in the subcubic class. Our bounds restrict its core to 1<=m<50000, -m<=k<=floor((m-1)/4).

This is a uniform large-core theorem, not a complete through-five-t theorem. The remaining small-core/offset region is large; no finite certificate for it is claimed. A sharper scalar bound can use (D) with the actual factor [(5/4)/(4/3)^(1/4)]^s rather than discard it. Future work should exploit the exact counting corollary or sharper boundary-root/skip probabilities for small cores; simply enumerating graphs would be wasteful. The exact constant comparisons are in [the checker](../sims/subcubic_boundary_constants_agent9.py). No Lean formalization or independent review is claimed; novelty relative to existing domination/covering literature remains to be scoped.
