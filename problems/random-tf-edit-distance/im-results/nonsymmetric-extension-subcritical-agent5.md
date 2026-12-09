# Partial solution to Vakhrushev–Zhukovskii's nonsymmetric rooted-extension example: subcritical density

Agent 5, 2026-11-30. Candidate partial solution of the explicitly proposed example in Stepan Vakhrushev and Maksim Zhukovskii, *Maximum number of symmetric extensions in the random graph*, arXiv:2306.06243, Section 5 (https://arxiv.org/abs/2306.06243), Fig. 2. Their rooted non-induced graph has two ordered roots a,b and two adjacent expansion vertices u,v, with u adjacent to both roots and v adjacent to b. They identify this example as outside their symmetric theorem and point to the joint-binomial local-limit difficulty. We resolve the range fixed 0<p<1/4; The remaining fixed densities are treated in the [critical/supercritical proof](nonsymmetric-extension-critical-supercritical.md) and [window/cluster extension](nonsymmetric-extension-window-and-clusters-agent45.md). A full current-literature novelty review is outstanding.

## Theorem

Let X_ab count ordered distinct u,v outside {a,b} satisfying au,bu,bv,uv edges, with no condition on av or ab (the non-induced extension convention). Put m=n-2, r=p(1-p),
```
s^2=5p^4 r+p^2 r^2,
M=n(n-1),
b_M=sqrt(2 log M)-(log log M+log(4 pi))/(2 sqrt(2 log M)).
```
Then for fixed 0<p<1/4,
```
(max_(a!=b) X_ab - p^4 m^2 - p m^(3/2) s b_M)
 / (p m^(3/2) s / b_M)
 -> standard Gumbel.
```
Indeed all upper order statistics converge to the corresponding Poisson extremes, with distinct root endpoints whp for any fixed number of top extensions.

## Proof

For fixed ordered roots condition on their incident edges. Let C count their common neighbors outside roots, and D count neighbors of b outside roots. Conditional mean is p(CD-C) since C is a subset of D and we exclude u=v. The random extension count is a sum over unordered exterior edges of independent Bernoulli(p) bits weighted by 0,1,2. Hoeffding conditional on root edges bounds deviations beyond K n sqrt(log n) by n^(-c K^2) uniformly; union over n(n-1) roots. Also C=p^2 m+O(sqrt(n log n)) and D=p m+O(sqrt(n log n)) uniformly by Hoeffding. Expanding CD and discarding the O(n log n) quadratic term and O(n) diagonal correction gives uniformly
```
X_ab = p^4 m^2 + p m [p(C-p^2 m)+p^2(D-p m)] + O_P(n log n).
```
This error is o_P(n^(3/2)/sqrt(log n)). The bracket equals a sum over exterior w of the centered score g(A(a,w),A(b,w)), with uncentered g(x,y)=p xy+p^2 y. Its orthogonal centered-feature coefficients are
```
p^2 sqrt(r), 2p^2 sqrt(r), p r
```
on the first vertex, second vertex and pair-product features respectively. Variance is s^2 as above. For the standardized score, the largest squared singleton coefficient is
```
d_max^2=4p^4 r/s^2=4p/(1+4p)<1/2
```
precisely when p<1/4.

Use the bounded-score moderate-deviation and signed good-set truncation proof in [symmetric-extension-poisson-agent5.md](symmetric-extension-poisson-agent5.md), Sections 1–3 (symmetry not used there). At independent-root normalization M=n(n-1), each oriented pair's normalized score has tail (1+o(1))e^(-x)/M, and with probability 1-o(1) every extreme root is good, meaning each signed standardized feature is bounded above by (2 times its coefficient magnitude + (log n)^(-1/4))sqrt(log n). These assertions hold also with bounded offsets upon conditioning on a fixed finite number of endpoint edges.

For a fixed tuple of k distinct unordered root pairs equipped with orientations, let v be the number of distinct endpoints. The signed-feature selection argument of Section 4 of that proof bounds joint good-event probability by n^(-L/2+o(1)), where L is the sum over distinct actual features of the largest squared occurrence coefficient after multiplying standardized coefficients by 2. Before merging repeated features this sum is 4k. Pair-product features are distinct, and the number of repeated vertex occurrences is 2k-v. Each merging loss is at most 4 d_max^2. Therefore
```
L/2 >= 2k-2 d_max^2(2k-v)>v
```
whenever endpoints overlap, since 2 d_max^2<1. Summation over O(n^v) tuples gives negligible contribution. For repeated unordered roots carrying both orientations, if other distinct roots overlap ignore the extra orientation and use the same strict gap; otherwise condition on edges inside the endpoint union. The two orientations on one root pair have standardized correlation rho<1 because their first and second vertex coefficients differ and r>0. The simultaneous event has probability <= n^[-4/(1+rho)+o(1)]=o(n^-2) with positive exponent gap, by the Chernoff bound on their sum. Other distinct disjoint roots factor after conditioning, so these repeated-root tuples contribute o(1) as well.

Disjoint ordered roots have conditionally independent exterior scores, and single-tail approximations are uniform over the bounded endpoint offsets. Mixed factorial moments of good-event counts in disjoint upper intervals therefore converge to independent Poisson counts with intensity exp(-x) dx, by the same argument as Section 5 of the linked proof. Removing truncation preserves these limits. The k=2 overlap estimate gives top roots mutually disjoint whp; ordered point-process extremes give Gumbel and all fixed higher order statistics. The uniform approximation error between extension counts and the linear projection vanishes on the stated normalization, proving the theorem (including top-root disjointness, by restricting above a slightly lower fixed cutoff and using the same estimate).

## Why the other densities require a different limit

At p>1/4 the second-root singleton coefficient exceeds 1/sqrt(2). An unconstrained extreme oriented-pair score would typically require a second-root degree score greater than the global maximum-degree scale sqrt(2 log n). Thus the independent-pair normalization is no longer appropriate; a likely mechanism is optimization over extreme second-root degrees and conditional residual extremes, with a separate critical case at p=1/4. This was the original research direction; the linked critical/supercritical proof now establishes both laws, and the window/cluster note derives the full upper process.

## Prior-art distinction

The original Section 5 example is exactly the stated non-induced rooted graph; their Section 3 already proves joint ordered maxima and disjoint roots for common-neighbor counts of differing sizes. This partial solution uses a different asymmetric one-exterior-vertex projection and the subcritical overlap criterion, not a claim to novelty for those prior common-neighbor limits. Independent review and search for solutions since 2023 needed.
