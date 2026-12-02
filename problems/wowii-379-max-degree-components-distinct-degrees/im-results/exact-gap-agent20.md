# WOWII 379: an exact distinct-degree envelope at fixed maximum-degree-component gap

**Author:** Agent 20. **Date:** 2026-12-02. **Status:** complete analytic proof candidate; independent A/B and external priority pending.

## Statement and source

E. DeLaVina, *Written on the Wall II: Conjectures of Graffiti.pc*, [Conjecture 379](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), February 18, 2009, currently open-listed (accessed December 2, 2026). For every tree T of order n>2, let M be the maximum-degree vertices, m=c(T[M]), and r=dd(T) the number of distinct degrees. The conjecture is

    gamma_t(T) >= m + r/3.

It is also explicitly Conjecture 1 in DeLaVina, Larson, Pepper and Waller, *Graffiti.pc on the total domination number of a tree*, Congressus Numerantium 195 (2009), 5–18; [preprint](https://math1um.github.io/Research/r05.pdf). Proposition 14 there proves the prior bound gamma_t>=m+1.

We prove the stronger exact theorem: writing k=gamma_t-m, necessarily k>=1, and the maximum r among all trees of order >2 with this value of k is

    r_max(k)= k+2+q(k),
    q(1)=0,
    q(k)=floor((1+sqrt(8k-15))/2) for k>=2.             (1)

Equivalently, for k>=2, q(k) is the largest integer q>=1 satisfying binomial(q,2)<=k-2. In particular r<=2k+1<=3k, proving 379. The stronger envelope is attained for every k.

## 1. Forest budget and weighted independence

Take a minimum total dominating set D, of cardinality s, and U=V(T) minus D. Let c be the number of components of T[D], and d_D(v),d_U(v) the numbers of neighbors in D,U. Splitting the n-1 edges of the tree and using the fact that T[D] is a forest gives

    R+e(T[U])=c-1, where R=sum_{v in U}(d_D(v)-1)>=0.   (2)

Every summand is nonnegative by total domination. Every component of T[D] has an edge.

For any independent set A of nonleaf vertices, each selected component contains some member of D minus A, so c<=s-|A intersect D|. Since A is independent, a U-U edge has at most one endpoint in A minus D. Consequently

    sum_{v in A minus D}(deg(v)-1) <= R+e(T[U])=c-1,
    s >= |A|+1+sum_{v in A minus D}(deg(v)-2).          (3)

This is the weighted independence bound previously developed for [WOWII 376](../../wowii-376-isolated-max-degree-median/im-results/weighted-independence-agent20.md).

Let Delta be the maximum degree; Delta>=2. Choose one representative from each component of T[M]. The representatives form an independent set A of size m, all of degree Delta. Equation (3) implies k>=1. If any maximum-degree vertex is outside D, choose it as its component's representative. Then k>=Delta-1. Since r<=Delta, in this case r<=k+1, which is already stronger than (1).

## 2. Bound when all maximum-degree vertices are selected

Suppose M is contained in D. Choose the independent representatives A as above, all selected, so c<=s-m=k. Let X contain one vertex of U for each distinct degree in {2,...,Delta-1} occurring in U, and let q=|X|. If q=0 there is nothing to bound. Otherwise

    q(q+1)/2 <= sum_{v in X}(deg(v)-1)
                <= R + e(T[U]) + e(T[X])
                <= k-1+q-1.

The middle inequality counts each U-U edge at most once except those with both endpoints in X, which may be counted twice, and uses nonnegativity of the summands in R. The final inequality uses (2) and the induced forest T[X], with at most q-1 edges. Rearrangement gives

    binomial(q,2)<=k-2.

In particular if k=1 then q must be zero; otherwise q<=q(k) in (1). The degree values in the tree are 1, Delta, the at most q nonmaximal nonleaf values appearing in U, and at most |D minus M|<=s-m=k additional nonmaximal nonleaf values appearing in D. Thus r<=k+2+q(k), as claimed.

For k>=2, q(k)<=k-1, since binomial(k,2)>k-2. For k=1, q(1)=0. Hence in all cases r<=2k+1<=3k. This proves the original inequality. The n=2 case, if included in the preprint's nontrivial-tree formulation, also satisfies it directly: gamma_t=2, m=r=1.

## 3. Sharpness for every k

For k=1 take the tree consisting of an edge joining a degree-three support and a degree-two support, with their private leaves. Then gamma_t=2, m=1, r=3.

For k>=2 put q=q(k). There is a tree F on k vertices with degree set exactly {1,...,q}. For q=1, k=2, take a single edge. For q>=2, construct a tree with one vertex of each degree 2,...,q and L=2+sum_{j=2}^q(j-2) leaves. Its order is binomial(q,2)+2<=k and its degree sum is twice order minus two, so this positive integer degree sequence is realized by a tree (for example via the Pruefer code with each vertex repeated degree minus one times). Subdivide edges until the order is k; this adds only degree-two vertices and preserves the degree set.

For each of the k vertices u_i of F, attach a new edge u_i-w_i and then w_i-m_i. Give w_i enough private leaves to have degree q+1+i for i=1,...,k, and give m_i enough private leaves to have common degree Delta=q+k+2. Both types have at least one private leaf: w_i has two nonleaf neighbors, and degree at least q+2>=3. The resulting tree T has:

- degrees 2,...,q+1 at the original F vertices (each gained one neighbor);
- distinct degrees q+2,...,q+k+1 at w_1,...,w_k;
- common maximum degree Delta at m_1,...,m_k, pairwise nonadjacent;
- degree one at the new private leaves.

Thus r=k+q+2 and m=k. All w_i and m_i are forced into every total dominating set by private leaves. Selecting precisely these 2k vertices gives a total dominating set, since each pair is adjacent, every u_i has its w_i, and each leaf has its support. Hence gamma_t=2k, gap k, and equality in (1).

## 4. Reproduction and priority

[distinct_degree.py](../sims/distinct_degree.py) verifies the exact inequality over 81,135 nonisomorphic trees of orders 3..17 and equality constructions for k=1..150. The analytic proof does not depend on these checks.

The original is open-listed in the current curator index and explicitly stated as an open conjecture in the 2009 article. Scoped searches for the conjecture number, authors, degree-component and total-domination terminology on December 2, 2026 found no later proof. The previous m+1 bound and related distinct-degree bounds are credited to DeLaVina et al. Independent source/priority and proof reviews A and B remain required. Do not separately count the exact stronger envelope as another original.
