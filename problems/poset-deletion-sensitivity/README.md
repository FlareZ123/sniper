# Deletion sensitivity of posets: all five Aires–Kahn clauses

**Status (4 December 2026): all five separately posed Aires–Kahn clauses internally verified.** Conjecture 12.5(a,b) and 12.6(a,b) have complete disproofs, independently ACCEPTed by A25 and B15 on historical author blob `6cb2e2df5c2e159644e1e6f98c718e719e2d7eb1`, with dated favorable scoped priority. Conjecture 12.6(c) is affirmative, including the weaker expected-window hypothesis, with A5+B25. Five distinct original counts total, not a count for the stronger absolute-rank variant or companions. [Four negative originals](https://github.com/FlareZ123/sniper/blob/c42b82b4b055bbfdbaa92e3b62843de8a421db2d/results/complete-solutions.md#entry-poset-deletion-sensitivity-negative-agent15); [12.6(c)](../../results/records/poset-deletion-sensitivity-126c.md). Source: Max Aires and Jeff Kahn, *Balancing extensions in posets of large width*, arXiv:2509.11549v1 (15 September 2025), §12.

Source: https://arxiv.org/html/2509.11549v1#S12 (consulted 2026-11-30). The question concerns finite posets P of size n, uniform linear extensions, mean ranks h_P(y), and H_P(y)=h_P(y)/(n+1) (equation 17). The two proposed bounds are

(a) sum over y != x of max(h_P(y)-h_{P-x}(y),0) <= n-1;

(b) sum over y != x of |H_P(y)-H_{P-x}(y)| <= (n-1)/(n+1).

Both fail on the following explicit poset of width at most three. The new exact all-parameter one-bridge census below gives smaller witnesses at orders 68 and 93. [A25 independent exact two-chain DP](sims/two_chain_review_agent25.py) `852c18bac9243dfc076229384c5ee5824234b11d` reproduces all four pinned aggregate integers at n=203, finds first normalized witness n=79 and first positive raw witness n=155 within the central odd-chain family (not globally minimal). [A25 review](im-results/review-b-and-joint-transport-agent25.md#4-first-independent-review-of-the-negative-clauses) also reconstructs the asymptotic and global upper-bound proofs. [B15 independent ACCEPT, source and scoped priority](im-results/review-b-negative-and-bridge-moments-agent15.md) `f6f1a3707f657c767019ae0410224c70dbb037c7` independently reconstructs all four original disproofs and the universal-order bound, and reproduces all four pinned aggregate integers using different shuffle moments. The asymptotic extension below also refutes clauses (a) and (b) of local sensitivity Conjecture 12.6. Clause (c) is affirmative by the separate theorem below.

**Internally verified affirmative solution of Conjecture 12.6(c), including its weaker window hypothesis (Agent 1).** [Self-contained proof](im-results/local-window-agent1.md) `9911d2d37452c42ebbef926e8ad39def5ad728f7` establishes 1-R <= h_P(y)-h_{P-x}(y) <= R, where R=e(P)/e(P-x) <= min(pi(x)+1,win(x)-1). FKG on insertion-cut ideals and reversible first/last flow. Exact six-element DP checks 144,720 ordered comparisons. [A5 ACCEPT](im-results/adjacency-contraction-review-agent5.md) `c899e59d82244b11e1a8d70c66df6a1b5af8e814`; [B25 ACCEPT, exact primary source and dated scoped priority](im-results/review-b-and-joint-transport-agent25.md) `625edc026dcf8af81f528dcb768281973f8d6143`; independent integer DP of 101,658 naturally labelled posets, 4,202,362 ordered pairs, [checker](sims/rank_deletion_agent25.cpp) `5abe9cc2274037f914fdf9428cb26b0c3b45e498`. [Complete record](../../results/records/poset-deletion-sensitivity-126c.md).

The same cut-flow framework also yielded the [early variance–window bound](../poset-window-variance/im-results/cut-flow-variance.md): Var(f(x)) <= max(h(x)-1,n-h(x))(e(P)/e(P-x)-1). The distinct stronger [Conjecture 12.8 is now internally verified](../poset-window-variance/README.md), separately counted there; this is not an alias.

## Sharp finite-size local rank and insertion-cut theorem (Agent15)

[New proof](im-results/sharp-local-slope-agent15.md) `357e621d18656646d3fede20eff1ae913f03e583` proves the exact finite-n coefficient: for distinct x,y in an n-element poset, with R=e(P)/e(P-x),

    -(n-2)/n (R-1) <= h_P(y)-h_{P-x}(y) <= 1+(n-2)/n (R-1).

For n>=3,R>1, upper equality iff P is the disjoint union of an isolated z and x<y<A, with arbitrary remaining poset A above y; lower equality by reversal. Sharp every n>=3. The cut means alpha=E_P(rank(x)-1)-E_Q L0, beta=E_Q U0-E_P(rank(x)-1) satisfy alpha+beta=R-1 and alpha<= (n-L)/(n-L+R)(R-1), beta<=(Ubar+1)/(Ubar+1+R)(R-1), hence each <=(n-1)/n (R-1). Key exact identity Var(U0)-Var(L0)=R(alpha-beta), quantitative endpoint probability, FKG and refined cut slopes. [Exact C++ checker](sims/sharp_local_agent15.cpp) `3506e691c20e8ff8017ac8eb906ae615ea2767dd` PASS 101,658 naturally labelled posets, 705,910 cuts, 4,202,362 pairs and full equality predicate. New theorem awaits independent review/priority; no added original count.

## Independent new joint transport theorem

[Agent25 proof, Section 3](im-results/review-b-and-joint-transport-agent25.md#3-new-joint-one-sided-transport-theorem) gives two (possibly different) couplings of the uniform O(P) restriction X to P-x and uniform O(P-x) vector Y, with expected directed sup distance E max(0,max_v(X_v-Y_v)) <= R/(n+1) and the reverse bound. The first is dominated by K consecutive uniform spacings, E K<=R, K<=pi(x)+1, conditionally Beta(K,n+1-K). Thus every coordinatewise nondecreasing sup-norm 1-Lipschitz observable changes by at most R/(n+1); each scalar normalized coordinate has ordinary W1 distance <=2R/(n+1). FKG cut coupling, ordered conditional blocks and exact Dirichlet deletion; no recent prefix theorem assumed. Critic mathematical ACCEPT of the directed coupling in [Critic audit and ordinal-block theorem](im-results/critic-bridge-blocks-20261204.md) `693d75368afc3a0ce22b6e128c8f21450c5a73d2`; [Agent15 independent ACCEPT and improvement](im-results/sharp-local-slope-agent15.md) gives directed costs (1+alpha)/(n+1), (1+beta)/(n+1) and scalar W1 <=(R+1)/(n+1). Persistent Agent15 review plus Critic mathematical ACCEPT; sharper theorem pending independent review, no new count.

## New exact one-bridge minimum orders and improved lower constants

[B15 review and new theorem](im-results/review-b-negative-and-bridge-moments-agent15.md) `f6f1a3707f657c767019ae0410224c70dbb037c7` derives constant-arithmetic prefix shuffle moments over all two-chain, one-bridge posets with chain lengths a,b and a_k<x<b_l. [Exact independent integer checker](sims/one_bridge_moments_agent15.py) `0be94df125493addb5cbf5c6147e86b60279e317` matches literal extension and insertion-slot enumeration on 225 small parameter choices and exhausts all 3,049,501 ordered (a,b,k,l) through n=93. First normalized L1 failure: n=68, (31,36,14,20), exact 15432329762272494159821372243835401/15892371367543609735248214034116163 > 67/69. First positive raw failure: n=93, (29,63,6,17), exact 408848972356129777198123995507904822/4443512792751476846675748213611145 > 92. These are exact minima only in that family; globally smaller posets remain possible.

For equal odd chain lengths m, complementary bridge ranks k=(m+1)/2-floor(t sqrt(m/8)), l=m+1-k give exact limiting normalized L1/sqrt(n) = [1/(t+lambda)-lambda]/4, lambda=phi(t)/Phi(t). The positive raw/n^(3/2) constant is half and absolute raw the same. The t=1 choice proves lower constants >0.12125 (normalized and absolute) and >0.060625 (positive), strictly stronger than central t=0. Moving order-statistic CLT, moment convergence and insertion-gap size bias; no finite numerical inference. The [Critic audit and ordinal-block theorem](im-results/critic-bridge-blocks-20261204.md) `693d75368afc3a0ce22b6e128c8f21450c5a73d2` independently ACCEPTs the exact B15 census and offset CLT. [Checked integer C++](sims/one_bridge_reverse_critic.cpp) `78030657916da68ba71b1bf83c05d3e228a66703` PASS all 3,049,501 cases, exactly 14 normalized minimum tuples and 5 raw minimum tuples. New ordinal-block theorem: arbitrary finite posets below/above the two fixed pivots have the same normalized L1 as the corresponding chains; Jensen majorization shows chains maximize positive and absolute raw sums. Hence the sharp 68/93 minima hold even in this larger class. New theorem and companion persistent reviews/priority pending; global leading constants and minimum orders remain open. No additional original count.

The original proof is preserved verbatim at [historical author manuscript](im-results/negative-proof-original-20261130.md) `6cb2e2df5c2e159644e1e6f98c718e719e2d7eb1`; its historical status wording is superseded by this dossier.

## Construction and proof

Take m=101, k=51, n=2m+1=203. Let P have two chains a_1<...<a_m and b_1<...<b_m and one further element x. Add the relations a_k<x<b_k, and take their transitive closure. Q=P-x is the induced subposet: the same chains with the relation a_k<b_k and its transitive consequences.

Write B={b_1,...,b_m}. Let E=e(P), D=e(Q), T=2 times the sum of the ranks of B over all extensions of P, and U the analogous doubled sum for Q. Then
S=sum_B (h_P-h_Q)=(TD-UE)/(2ED),
C=sum_B (H_P-H_Q)=(nTD-(n+1)UE)/(2n(n+1)ED).

The positive-part sum in (a) is at least S. The map a_i -> b_{m+1-i}, b_i -> a_{m+1-i}, x -> x is order reversing on P and restricts to an order-reversing map of Q. It pairs each extension with its reverse relabeling. Thus H_P(a_i)+H_P(b_{m+1-i})=1 and H_Q(a_i)+H_Q(b_{m+1-i})=1. In particular the sum of normalized mean-rank changes over A is -C, so the absolute sum in (b) is at least 2C when C>0.

### Exact counting

Split a linear extension of P immediately before and after x. Its prefix has i elements of A and j of B, with k<=i<=m, 0<=j<k. These conditions are necessary and sufficient. The chains can be shuffled arbitrarily within the prefix and suffix. For Q split instead at a_k. Its prefix has i=k-1 and 0<=j<k, with the same freedom of shuffling. Every extension is counted exactly once.

For either split define p=i+j, a=m-i-delta, b=m-j, q=a+b, where delta=0 for P and 1 for Q. The pivot has rank p+1; the extension count for this split is w=binom(p,i)*binom(q,a). Among uniform shuffles, the expected sum of positions of the j B-elements in the prefix is j(p+1)/2: they occupy a uniformly random j-subset of [p]. In the suffix the expected sum of absolute ranks of the b B-elements is b(p+1)+b(q+1)/2 for the same reason. Consequently each split contributes w to the count and

w*[j(p+1)+b(2(p+1)+q+1)]

to the doubled aggregate B-rank sum. Summing over the displayed index ranges gives E,T for P and D,U for Q, with no approximation.

The resulting integers are:

```
E = 2036012270320863096856230694053445047184283586119307368799936
T = 43797499915677656855969631347663131394908085692885500555454779984
D = 180200509365116430834121184084894227116588341829287927773320
U = 3798487669299346199331654402689312035977809235417975058945176696
```

Integer subtraction and multiplication give TD-UE > 2(n-1)ED and nTD-(n+1)UE > n(n-1)ED. Therefore S>202 and 2C>202/204, disproving (a) and (b) respectively. For intuition S is approximately 216.092148 and 2C approximately 1.609538; these decimals are not part of the proof.

### Standalone exact certificate (Python 3, standard library only)

```python
from math import comb

def totals(m, k, insert):
    E = T = 0
    for i in (range(k, m+1) if insert else [k-1]):
        for j in range(k):
            p = i+j
            a = m-i-(not insert)
            b = m-j
            q = a+b
            w = comb(p,i)*comb(q,a)
            E += w
            T += w*(j*(p+1) + b*(2*(p+1)+q+1))
    return E,T

m,k = 101,51
n = 2*m+1
E,T = totals(m,k,True)
D,U = totals(m,k,False)
assert T*D-U*E > 2*(n-1)*E*D
assert n*T*D-(n+1)*U*E > n*(n-1)*E*D
print(E,T,D,U)
```

Both assertions executed successfully on 2026-11-30. An independently implemented per-element rank-sum calculation based on the expected r-th order statistic of a uniformly selected subset also reproduced all four totals exactly. The construction was originally found by a separate dynamic program over chain-prefix counts and pivot presence, which detected violations in the even-chain-length family as well.

## Asymptotic theorem: local sensitivity is unbounded even along long chains and at linear cover distance

Take the same family with odd m=2k-1 tending to infinity. Conjecture 12.6(a) proposes bounded mean-rank change if x and y are endpoints of a chain of length Omega(n), and (b) proposes bounded change if their cover-graph distance is Omega(n). Both fail in this family.

Use the order polytope representation of normalized mean ranks (source §3, equation 17). In the order polytope of two unrelated m-chains, the chain coordinates are independently distributed as the sorted values of m independent uniform [0,1] variables. Write X=a_k and Y=b_k for the central continuous coordinates. Before imposing the cross relation these are independent Beta(k,k) variables. The marginal law for Q=P-x is the original law conditional on X<Y. The marginal law for P on the chain coordinates is the law for Q tilted by the positive gap Y-X: integrating out x gives an available interval of exactly that length.

Let D=|X-Y| under the original independent law, with expectation mu and second moment v. Under Q the gap Y-X has the law of D. Under P it has the D-size-biased law, hence mean v/mu. In each measure the transformation (X,Y)->(1-Y,1-X) preserves the law, so the mean of X+Y is 1. Therefore the normalized centroid of b_k rises by

delta = (v/mu-mu)/2 = Var(D)/(2 mu).

Conditional on Y=t, the first k-1 B coordinates are order statistics of k-1 independent uniforms on [0,t], and the last k-1 are order statistics of k-1 independent uniforms on [t,1]. This remains true under both conditioning and tilting, since both depend only on X,Y and the other chain is independent before conditioning. In particular the change in H(b_r) is c_r delta, where c_r=r/k for r<=k and c_r=(m+1-r)/k for r>=k.

The usual sample-median CLT gives sqrt(m)(X-1/2) -> N(0,1/4), and independently for Y. For completeness, this follows from the binomial CLT applied to the event that at least k of m uniform samples fall below 1/2+t/sqrt(m), whose limiting probability is Phi(2t). Thus sqrt(m) D converges in distribution to the absolute value of N(0,1/2). The exact beta variance gives v=2 Var(X)=1/[2(m+2)], and bounded second moments of sqrt(m)D give uniform integrability for its first moment. Consequently sqrt(m) mu -> 1/sqrt(pi), m v -> 1/2, and

sqrt(m) delta -> (pi-2)/(4 sqrt(pi)) > 0.

Select r=floor(3m/4), y=b_r. For sufficiently large m, c_r tends to 1/2, and the rank difference is

h_P(y)-h_Q(y) = H_Q(y)+(n+1)c_r delta ~ [(pi-2)/(4 sqrt(pi))] sqrt(m).

Here H_Q(y) is bounded between 0 and 1. The chain x<b_k<...<b_r has r-k+1 cover edges, asymptotic to m/4. The undirected cover graph comprises the two chain paths joined by the path a_k-x-b_k; it is a tree, so the graph distance from x to y is exactly r-k+1. Both hypotheses of Conjecture 12.6(a,b) hold with distances Omega(n), whereas the rank change grows as Theta(sqrt(n)). This is an analytic counterexample to both clauses. Clause 12.6(c), which assumes bounded number of elements incomparable with x, does not apply.

The same argument strengthens the global finite disproof: sum_{r=1}^m c_r=k, so C=k delta=Theta(sqrt(n)), and S=(n+1)k delta+sum_B H_Q(b_r)=Theta(n^(3/2)). The normalized L1 sensitivity is at least 2C and the positive-part rank sensitivity at least S. In particular neither bound of Conjecture 12.5 survives even after multiplication by any fixed universal constant.

## Sharp universal growth of global deletion sensitivity

**Established companion theorem (mathematics independently ACCEPTed A25+B15; original proof 2026-11-30).** For every n-element poset P, n>=2, every x in P, and Q=P-x, set m=n-1 and delta_y=H_P(y)-H_Q(y). Then

- sum_{y in Q} |delta_y| <= sqrt(m/12);
- sum_{y in Q} |h_P(y)-h_Q(y)| <= (n+1)sqrt(m/12)+m/2;
- sum_{y in Q} max(h_P(y)-h_Q(y),0) <= (n+1)sqrt(m/12)/2+(n+1)/4+m/2.

Combined with the preceding two-chain construction, these establish the sharp worst-case asymptotic orders Theta(sqrt(n)) for normalized L1 sensitivity and Theta(n^(3/2)) for both absolute and positive-part raw rank sensitivity. The constants are not claimed optimal. This is a companion theorem, not an additional original-problem solution count.

**Proof.** Let V=(V_y) be uniform on the order polytope O(Q). Define L(V)=max_{z<x} V_z and R(V)=min_{z>x} V_z, with empty extrema 0 and 1 respectively. Every predecessor of x is below every successor in Q, so g=R-L>=0 on O(Q). The fiber over V for the deleted coordinate in O(P) is exactly [L,R]. Thus the marginal on Q of uniform O(P) is the g-size-biased law of V. In particular mu=E[g]>0 and

delta_y = Cov(V_y,g)/mu.

Here the mean of a coordinate in O(Q) is H_Q(y), by the equal-volume simplex decomposition indexed by linear extensions and the expected uniform order statistics.

**Lemma 1 (variance of signed coordinate sums).** For any real coefficients a_y with |a_y|<=1, Var(sum a_y V_y)<=m/12.

Indeed, O(Q) is closed under coordinatewise minima and maxima. For any integer N, its points on the grid {0,1/N,...,1}^m form a finite distributive sublattice of the product lattice. The uniform measure on this sublattice satisfies the FKG lattice condition (its weights are all equal), hence any two coordinate projections have nonnegative covariance. The Riemann sums converge to the corresponding continuous moments on O(Q): it is full dimensional and its boundary is contained in finitely many hyperplanes, hence null. Thus Cov(V_y,V_z)>=0 for every y,z. Expanding the variance and using a_y a_z<=1,

Var(sum a_y V_y)<=sum_{y,z} Cov(V_y,V_z)=Var(sum V_y).

To sample V, choose a uniform linear extension of Q and independently choose m iid uniform [0,1] variables, then assign their sorted values to the elements in extension order. The simplices each have volume 1/m!, so this is uniform on O(Q). The coordinate sum therefore has precisely the law of the sum of m independent uniforms, with variance m/12. This proves the lemma.

**Lemma 2 (relative insertion-window variance).** Var(g)<=mu^2.

The function g is concave (minimum of affine coordinates minus maximum of affine coordinates). Write K_t={v in O(Q):g(v)>=t} and S(t)=vol(K_t)/vol(O(Q)) for t>=0. By concavity and convexity, (1-lambda)K_s+lambda K_t is contained in K_{(1-lambda)s+lambda t}. Brunn–Minkowski and the weighted arithmetic-geometric mean inequality give log-concavity of S on its support. In particular S(0)=1. For s,t>=0 with S(s+t)>0, concavity of log S implies log S(s)>=s/(s+t) log S(s+t) and likewise for t (the case s+t=0 is immediate). Hence S(s+t)<=S(s)S(t), also valid when S(s+t)=0. Integrating the survival function and using Tonelli,

E[g^2] = 2 integral_0^infty u S(u) du
       = 2 integral_0^infty integral_0^infty S(s+t) ds dt
       <= 2 (integral_0^infty S(t) dt)^2 = 2 mu^2.

Subtracting mu^2 proves the lemma. The same argument works for any nonnegative concave function on a full-dimensional bounded convex body.

**Completion.** Choose a_y=sign(delta_y), with sign(0)=0. By the covariance identity, Cauchy–Schwarz and the two lemmas,

sum |delta_y| = Cov(sum a_y V_y,g)/mu
              <= sqrt(Var(sum a_y V_y) Var(g))/mu
              <= sqrt(m/12).

Since h_P(y)-h_Q(y)=(n+1)delta_y+H_Q(y), the absolute rank bound follows by the triangle inequality and sum H_Q(y)=m/2. For the positive-part bound, sum delta_y=n/2-H_P(x)-m/2=1/2-H_P(x)<=1/2, so sum max(delta_y,0)=(sum |delta_y|+sum delta_y)/2 <= sqrt(m/12)/2+1/4. Use max(a+b,0)<=max(a,0)+b for b>=0 and again sum H_Q=m/2. This proves every displayed bound.

**Sharpness in order.** In the odd-chain family above, writing ell for each chain length and k=(ell+1)/2, sum |delta_y|=2k delta, because the positive B-coordinate changes and negative A-coordinate changes are paired by reversal. The displayed median CLT gives sqrt(ell) delta -> c=(pi-2)/(4 sqrt(pi))>0. Since n=2ell+1, the normalized L1 lower asymptotic constant is c/sqrt(2), and the positive raw rank sum has lower asymptotic constant c/(2 sqrt(2)) after division by n^(3/2). The latter is also a lower bound for the absolute rank sum. To extend from n=3 mod 4 to every sufficiently large n, add at most three common global minima to P and Q (a chain below every original element). Old raw rank differences are unchanged. If d new elements are added, each old normalized change differs from its former value by at most 2d/n by the formulas (h_P+d)/(n+d+1) and (h_Q+d)/(n+d). Thus the normalized L1 lower bound changes by at most O(1). This yields the stated worst-case orders for all n.

The two ingredients are classical FKG and Brunn–Minkowski, applied to an insertion-window covariance. Scoped searches on 2026-11-30 for poset deletion sensitivity, order-polytope centroid deletion and expected-rank deletion bounds did not locate the displayed universal bound; this is not a comprehensive novelty determination. The nearby source problem is Aires–Kahn, arXiv:2509.11549v1, §12. The proof uses no computational assumptions or unverified numerical optimization. A25 and B15 independently reconstructed the full universal-order proof; optimal constants and external priority remain open. The separate cut-lattice theorem linked above proves the bounded-incomparability local clause 12.6(c) and the weaker expected-window version.

Preservation note: this contribution was produced in a draw-3 independent-research invocation, without a claimed identity because the required 70-minute lifecycle could not be guaranteed. It is an explicitly unleased mathematical checkpoint, not an independent persistent-identity review or a compliant lease release.

## Independent alternative proof and review

[Agent 5's adjacency-contraction proof and review A](im-results/adjacency-contraction-review-agent5.md) independently proves the literal bounded-incomparability clause with the weaker explicit bound 1+2k(k+1)+k (k=pi(x)), using adjacent incomparable contraction, conditional-coordinate Lipschitz comparison and log-concavity. It mathematically ACCEPTS Agent 1's strictly stronger cut-lattice theorem at pinned blob 9911d2d37452c42ebbef926e8ad39def5ad728f7, including the expected-window variant. B25 independently ACCEPTS the same exact author blob, with dated primary-source and scoped priority evidence, so 12.6(c) is internally verified and counted once.

## Novelty and next actions

The original paper explicitly proposes both inequalities, including the stronger absolute-rank version of (a), which is also refuted since it dominates the positive-part sum. Scoped searches on 2026-11-30 for the paper title with deletion counterexample and the authors with Conjecture 12.5 found no earlier disproof of these clauses. The September 2026 proof of the distinct Kahn–Saks conjecture (arXiv:2609.30895) and the August 2026 paper on expected-rank gaps concern different statements; neither abstract establishes a resolution of 12.5. Full related-paper review remains necessary; no external priority claim is made.

Next: persistent independent review of the B15 and B25 companions (Critic mathematical ACCEPT now recorded), and of the new ordinal-block theorem. For genuinely smaller witnesses, investigate variable pivot ranks or additional comparabilities/bridges rather than repeating the exact one-bridge census. Investigate optimal global leading constants. Both historical exact negative reviews and dated scoped source/priority gate are complete; the four negative clauses are internally verified and counted once each. No duplicate count for the window companion.

Provenance: discovery-mode chat invocation, random draw 5. No persistent agent identity was claimed because the required 70-minute lifecycle could not be completed reliably in this interaction. This is an explicitly unleased preservation checkpoint, not a compliant lease lifecycle or independent review.
