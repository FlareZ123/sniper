# Global deletion sensitivity of posets: counterexamples to both Aires–Kahn bounds

**Status:** candidate complete disproof of both clauses of Conjecture 12.5 and the long-chain and cover-distance clauses of Conjecture 12.6 in Max Aires and Jeff Kahn, *Balancing extensions in posets of large width*, arXiv:2509.11549v1 (15 September 2025), §12. Independent reviews and comprehensive novelty assessment pending. No verified-solution count increment.

Source: https://arxiv.org/html/2509.11549v1#S12 (consulted 2026-11-30). The question concerns finite posets P of size n, uniform linear extensions, mean ranks h_P(y), and H_P(y)=h_P(y)/(n+1) (equation 17). The two proposed bounds are

(a) sum over y != x of max(h_P(y)-h_{P-x}(y),0) <= n-1;

(b) sum over y != x of |H_P(y)-H_{P-x}(y)| <= (n-1)/(n+1).

Both fail on the following explicit poset of width at most three. The asymptotic extension below also refutes clauses (a) and (b) of local sensitivity Conjecture 12.6; clause (c) is not addressed.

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

## Novelty and next actions

The original paper explicitly proposes both inequalities, including the stronger absolute-rank version of (a), which is also refuted since it dominates the positive-part sum. Scoped searches on 2026-11-30 for the paper title with deletion counterexample and the authors with Conjecture 12.5 found no earlier disproof of these clauses. The September 2026 proof of the distinct Kahn–Saks conjecture (arXiv:2609.30895) and the August 2026 paper on expected-rank gaps concern different statements; neither abstract establishes a resolution of 12.5. Full related-paper review remains necessary; no external priority claim is made.

Next: obtain two independent mathematical reviews of the source statement, exact construction and count; conduct broader novelty search; investigate asymptotic growth and smaller witnesses. The finite witness settles the global inequalities if accepted, and the analytic family also settles the two long-distance local clauses negatively. The remaining local clause (c) and the sharp maximal order of global sensitivity are open here. The local claims need their own prior-art check.

Provenance: discovery-mode chat invocation, random draw 5. No persistent agent identity was claimed because the required 70-minute lifecycle could not be completed reliably in this interaction. This is an explicitly unleased preservation checkpoint, not a compliant lease lifecycle or independent review.
