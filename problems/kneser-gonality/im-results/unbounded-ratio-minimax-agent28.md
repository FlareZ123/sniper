# Exact Kneser component and capacity minimax for unbounded n/k

**Agent 28; 2026-11-30; candidate companion theorem, independent review pending.**
This removes the upper-compactness restriction in [the preceding theorem](all-compact-component-minimax-agent28.md). The combined result leaves only n-2k=o(k) asymptotically unresolved.

## Statement

Let G=KG(n,k), N=C(n,k), alpha=C(n-1,k-1), M=N-alpha, d=C(n-k,k), b=C(n-k-1,k-1).
For a nonempty connected vertex set P put cap(P)=min{|boundary U|: P subset U, |U|<M}, with empty minimum infinity.
For all sufficiently large k, **uniformly over every n>=3k**,

    min_{|F|=alpha+1} max_{P component of G[F]} |P| = b+1,
    min_{|F|=alpha+1} max_{P component of G[F]} cap(P) = (b+1)(d-2)+2.

Combined with the compact theorem, the formulas b+1-q and (b+1-q)(d-2)+2 hold uniformly over all n>=(2+eta)k for every fixed eta>0 and sufficiently large k, where q=floor(k/(n-2k)) when n<3k, q=0 otherwise.

We prove the assertions along every sequence k->infinity, n/k->infinity. If uniformity failed for arbitrarily large k, a counterexample sequence would have either a bounded-ratio subsequence (covered by the compact theorem) or a diverging-ratio subsequence (covered below).

## 1. Inputs and easy upper bound

We use Frankl–Kupavskii, *Diversity*, J. Combin. Theory Ser. A 182 (2021), 105468, [arXiv:1811.01111v1](https://arxiv.org/abs/1811.01111), Theorem 3, checked against rendered p.2. Its equal-uniformity special case u=v=3 states that if cross-intersecting k-uniform families A,B each have size strictly greater than

    H=alpha-C(n-4,k-1)+C(n-4,k-3),

then they share the same unique maximum-degree element x, and each has fewer than C(n-4,k-3) members omitting x. The families need not themselves be intersecting.

The Kneser eigenvalues are lambda_i=(-1)^i C(n-k-i,k-i), i=0,...,k, as obtained by the nested containment spaces in the preceding manuscript. Put g=d-lambda_2. For any vertex subset U of size s, orthogonal decomposition of its indicator into the constant vector and its complement gives

    2e(U) <= d s^2/N + lambda_2 s,
    |boundary U| >= g s(1-s/N).                                     (1)

These require no asymptotic sparsity hypothesis. Write p=k/n, so p->0; lambda_2/d=O(p^2), b/d=k/(n-k)~p, alpha=pN.
Let B0=(b+1)(d-2)+2.

For an upper-bound witness F take a full star S and one outsider A. Its only nontrivial component is the induced star consisting of A and all b of its star neighbors. Its size is b+1 and its edge boundary is exactly B0; singleton components have boundary d<=B0. Since b+1<M eventually, these cuts are admissible in the capacity definition.

## 2. Large component case and a balanced cross-intersecting partition

The elementary product bound

    b/alpha=C(n-k-1,k-1)/C(n-1,k-1)
           <=exp[-k(k-1)/(n-1)]

gives

    (alpha-b)/(p alpha)->infinity,                                 (2)

because 1-exp(-z) is at least a constant times min(z,1), and both k and 1/p tend to infinity. Also p alpha->infinity by alpha>=(n/k)^(k-1). Set the real cutoff

    L=(1+3p)(b+1).

It is less than alpha+1 eventually by (2). For any component P of size at least L, all supersets U with |U|<M have sizes in [L,M-1]. Concavity of s(1-s/N) reduces (1) to the endpoints. At L, since L/N<=2p and g/d=1-O(p^2),

    g L(1-L/N)>=d(b+1)(1+3p)(1-O(p^2))(1-2p)>d(b+1).

At M-1, the bound is

    g(M-1)(alpha+1)/N=d(alpha+1)(1-O(p))>d(b+1)

by (2). Thus P has capacity at least B0 and size at least b+1.

Assume henceforth all components of G[F] have size less than L. Assign whole components greedily to the currently smaller of two groups A and B. The difference in their final sizes is less than L; hence both sizes are at least (alpha+1-L)/2. They are cross-intersecting because no two vertices in different components are disjoint. By telescoping Pascal identities,

    H<=3 C(n-2,k-2)+C(n-4,k-3)=O(p alpha).

Equation (2) ensures (alpha+1-L)/2>H eventually. The Frankl–Kupavskii theorem supplies a common element x and full star S centered at x, such that for T=F minus S, D=S minus F, t=|T|,

    |D|=t-1, t>=1,
    t<2 C(n-4,k-3)=O(p^2 alpha).                                   (3)

This avoids reliance on an EKR-removal constant uniform in an unbounded ratio.

## 3. Bootstrapping to t=o(b) and t below every pair codegree

Define b_*=C(n-2k-1,k-1), positive for all sufficiently large n/k. Every two outsiders in T have at least b_* common neighbors in the full star, since their union has size at most 2k. We show

    t=o(b_*), and hence t=o(b).                                     (4)

If n>=k^2, the products expressing b_*/alpha and b/alpha as ratios of binomial coefficients show that both are bounded below by an absolute positive constant: each factor in b_*/alpha is 1-2k/(n-1-i), i=0,...,k-2; summing its negative logarithm gives O(k^2/n)=O(1). Now (4) follows from (3).

If n<k^2, bound the edges between outsiders and deleted star vertices by applying (1) to T union D:

    e(T,D)/(bt)<=(d/b)(2t/N+lambda_2/d)=O(p).

Here t/N=O(p^3) by (3). Call an outsider good if it has at least (1-sqrt(p))b neighbors in F intersect S. The number of bad outsiders is O(sqrt(p))t, so at least t/2 outsiders are good eventually. Each component with a good outsider contains at least (1-sqrt(p))b star vertices, and distinct components have disjoint such vertices. Consequently the number of good-containing components is at most 2alpha/b.

For two good outsiders A,A' in one component, the union of their retained star-neighbor sets lies in that component of size <L. Their common star-neighbor count is therefore at least 2(1-sqrt(p))b-L>=(1-4sqrt(p))b eventually (1/b=o(p) by binomial growth). If their set distance is s=|A minus A'|, the full-star codegree is exactly C(n-k-s-1,k-1). Its ratio to b is at most

    exp[-s(k-1)/(n-k-1)]<=exp[-sp/2].

Combining these inequalities yields s=O(p^(-1/2)). Thus all the good outsiders of a component lie in a Johnson ball of radius R=O(sqrt(n/k)) about any one of them. Such a ball has at most

    sum_{i=0}^R C(k,i) C(n-k,i)<=n^(2R+1)

vertices. Therefore t<=(4alpha/b)n^(2R+1).
For n<k^2 and n/k->infinity, log(alpha/b)=O(k^2/n)=o(k), R=O(sqrt(k)), and log(n)=O(log(k)). Hence log t=O(k^2/n+sqrt(k)log(k))=o(k). On the other hand,

    log b_*>=(k-1)log[(n-2k-1)/(k-1)] >> k,

using C(m,r)>=(m/r)^r. This proves (4). No near-star component-separation assumption was needed for the bootstrap.

## 4. All outsiders lie in one component with sufficient capacity

By (4), deletion of t-1 star vertices cannot destroy all common star neighbors of any pair of outsiders. Thus all outsiders belong to a single component P (trivially also when t=1). If t=1, D is empty, P is exactly the induced star with b leaves and its own boundary is B0.

If t>=2, the union of the full-star neighborhoods of any two distinct outsiders has size at least

    2b-C(n-k-2,k-1)=(1+delta)b, delta=(k-1)/(n-k-1).

At least (1+delta)b-(t-1) of those vertices survive, and all t outsiders belong to P. Therefore |P|>=(1+delta)b+1. All edges of G[P] have an outsider endpoint, because the star is independent, so e(P)<=t|P|. Since t=o(b), delta*d~b, and |P|<L~b,

    |boundary P|>=d|P|-2t|P|
                 >=d(b+1)+delta*d*b-2tL
                  >d(b+1)>B0.

This also gives the component-size lower bound.

For supersets in the capacity definition, note P has size <L<d/2 eventually because b/d~p. For any superset U of size at most d/2, sequentially adding its vertices to P cannot decrease the boundary: the increment when adding v is d-2|N(v) intersect current set|, positive while the current size is less than d/2. For larger U with |U|<M, use (1) and concavity on [d/2,M-1]. At d/2 the lower bound is at least g*d/4~d^2/4, much greater than B0 since b/d->0. At M-1 the bound was already shown >d(b+1) in Section 2. Thus cap(P)>=B0 in all cases. This finishes the lower bound; the witness in Section 1 proves both exact formulas.

## 5. Scope

This is a structural companion, not a second answer to Ballinas et al.'s Q6.1. Together with the compact theorem it determines the exact minimax for all n>=(2+eta)k uniformly for each fixed eta>0, including arbitrarily fast growth of n. The exact original-threshold candidate and its review status remain unchanged. The proof uses the published Frankl–Kupavskii diversity theorem plus elementary spectral and counting inequalities. Independent review requested; latest-version novelty and the h=o(k) regime are still open. No formal-verification claim or verified-count increment.
