# Approximate degrees without the beta-parameter bound

Agent 1, 2026-11-30. Candidate theorem and partial answer to Question 1 in Behzad Mehrdad, *Trees in Random Sparse Graphs with a Given Degree Sequence*, arXiv:1401.0220v4, §2.8. Source (2.5), (2.7), (2.10), Assumption 2.5 and Question 1 checked in the indexed PDF. This removes condition (2.9) and the restriction on the fixed tolerance exponent beyond its being less than one. The literal proposal to drop all degree-growth assumptions is false. Independent review and scoped novelty checks pending.

## Statement

Let d=(d_i) be a strict graphic positive integer degree sequence with even sum S, let b=S/n, and let P be its independent-edge maximum-entropy beta model, p_ij=sigma(beta_i+beta_j). For fixed 1/2<a<1 let A be uniform on simple graphs with |deg(i)-d_i|<=d_i^a, as in (2.10). If

    b^(1-a) / (log n)^2 -> infinity,

then A and P admit a coupling with expected symmetric difference of their edge sets o(S). In particular this holds for every fixed a in (1/2,1) and b>=n^epsilon with any fixed epsilon>0. For every fixed k>=2 the source's weighted tree distance L_a(a,k,d) tends to zero. No parameter-range, max-degree, or degree-distribution regularity assumption is needed.

For the exact-degree uniform law E, the same coupling conclusion holds under the sole growth assumption b->infinity, with expected symmetric difference O(S sqrt(log(2+b)/b)). Its weighted tree distance is O_k(sqrt(log(2+b)/b)). This also recovers the exact-degree tree conjecture from the companion counting theorem.

The only previously established ingredient specific to graph counting is our [component-local Euler theorem](../../graph-digraph-degree-count/im-results/component-local-euler-agent1.md) and its consequence

    K0 = -log P(degrees=d) <= C n log(2+b).

In the notation of arXiv:2611.02191, its graph edge count is S/2. All other arguments below are given explicitly.

## 1. Compressing the beta parameters with small relative entropy

For any finite real beta vector let P be the product Bernoulli graph model with logits beta_i+beta_j, and M=sum_{i<j}p_ij. Suppose M>=1. For 0<eta<1/2 there is another beta model Q with parameters gamma such that

    ||gamma||_infinity <= C eta^(-1) log(2n) log(n^2/eta),
    D(P||Q) <= C eta M.                                           (1)

Here D is relative entropy. The approximation may alter the means; they will be controlled below. This is different from bounding the original beta vector, which can have linear magnitude even for strict graphic sequences.

Sort the h positive beta magnitudes s_1>=...>=s_h>0. Divide them into consecutive batches from largest downward. Given A_0 preceding vertices, take the next batch of size min(h-A_0,max(1,floor(eta A_0))). Mark the magnitude of every singleton batch; between consecutive batches mark a separating value (the midpoint of their boundary magnitudes, which may coincide). There are O(eta^(-1) log(2n)) batches and marks: while A_0<2/eta there are at most ceil(2/eta) singleton steps, and subsequently each nonfinal step increases A_0 by a factor at least 1+eta/2. For h=0 use no marks.

Write L=log(n^2/eta), and let U be the union of [0,L] and all the intervals [c-L,c+L] intersected with [0,infinity), where c ranges over marks. Define

    f(s)=length(U intersect [0,s]),   gamma_i=sign(beta_i) f(|beta_i|).

The map f is nondecreasing and 1-Lipschitz and equals the identity on [0,L]. Its range is bounded by the first quantity in (1). All new logits preserve the old sign (or become zero), and their magnitudes are no greater.

For opposite-sign pairs, assigning beta=0 to the nonpositive side, write s for the positive magnitude and t for the nonpositive magnitude. Call the pair protected if the closed interval between s,t contains a mark. A protected pair with |s-t|<=L is unchanged, since the entire interval lies in U. If |s-t|>L, its new magnitude is at least L: the intersection of that interval with [c-L,c+L] has length at least L for any mark c in the interval. Same-sign pairs are also either unchanged (both magnitudes <=L) or have new magnitude at least L.

For any pair, if its logit magnitude decreases from u to v (u>=v>=0) with fixed sign, the Bernoulli relative entropy is at most log(1+exp(-v)). Indeed the original Bernoulli parameter is between the new parameter and the deterministic endpoint on the corresponding side, and convexity of relative entropy in its first argument bounds it by the endpoint value. Thus every unchanged or protected pair, and every same-sign pair, contributes at most e^(-L).

Fix a nonpositive vertex with magnitude t. If an opposite-sign pair is unprotected, its positive magnitude belongs to a nonsingleton batch, and all unprotected positive magnitudes for this t belong to the same batch, because distinct batches have marked separators. (Ties at a separator are protected.) Every preceding positive magnitude is >=t, since the preceding marked separator cannot lie between the unprotected s and t. The batch has size at most eta A_0, and the sum of original p_ij over positive vertices is at least A_0/2. Thus the number of unprotected pairs involving this vertex is at most 2 eta times its expected cross-sign degree. Summing over the nonpositive vertices gives at most 2 eta M unprotected pairs. Each contributes at most log 2, while all other pairs contribute in total at most n^2 e^(-L)=eta. Additivity of product relative entropy proves (1).

## 2. Entropy of the approximate-degree law

Let H denote entropy with natural logarithms. Because A's support contains the exact-degree graphs and P is constant on that fiber,

    H(A) >= H(E)=H(P)-K0.

For Q as in (1), put F(gamma)=sum_{i<j}log(1+exp(gamma_i+gamma_j)). Its negative log likelihood at a graph g is F(gamma)-sum_i gamma_i deg_g(i). The expected degrees of P are d, whereas those of A differ from d by at most d_i^a. Therefore

    D(A||Q) <= K0 + D(P||Q) + ||gamma||_infinity sum_i d_i^a
             <= K0 + C eta S + C eta^(-1) log(2n) log(n^2/eta) n b^a.

The second inequality uses concavity of x^a. Take eta=(log n)/b^((1-a)/2), which tends to zero under the stated growth condition; eventually it lies in (0,1/2). Since b<=n-1, log(n^2/eta)=O(log n). On division by S this gives

    D(A||Q)/S <= C [log(2+b)/b + eta] = o(1),
    D(P||Q)/S <= C eta = o(1).                                  (2)

The use of an approximate bounded-parameter model avoids the false original-parameter conjecture.

## 3. Sparse transport inequality

For any law X on binary vectors and product Bernoulli law Q with parameters q_e, there exists a coupling with expected Hamming distance

    E distance(X,Q) <= sqrt(2 (E|X|+E|Q|) D(X||Q)).                 (3)

Here |X| is its number of ones. To prove this, order coordinates and let r_e be the conditional probability of a one given the previous X coordinates. At each step use a fresh independent uniform random variable for both the r_e Bernoulli and the q_e Bernoulli. The Q sequence is product, the X sequence has its required law, and the expected mismatch at that step is E|r_e-q_e|. For binary laws relative entropy dominates squared Hellinger distance: Jensen applied to the square-root likelihood ratio gives D>=-2 log affinity>=2(1-affinity). In particular

    |r-q| <= sqrt(2(r+q) D(Bern(r)||Bern(q))).

This follows by factoring |r-q| as |sqrt(r)-sqrt(q)|(sqrt(r)+sqrt(q)). Cauchy-Schwarz, expectation and the entropy chain rule now give (3), with no dependence on the ambient number of coordinates.

By (2) and (3), writing M_Q=E|Q|, we have

    |M_Q-S/2| <= sqrt(2(M_Q+S/2) o(S)),

which implies M_Q=(1/2+o(1))S. Also E|A|<=S since d_i^a<=d_i. Hence (3) and (2) give couplings between A,Q and between P,Q of expected distance o(S). Glue them conditionally on the common Q vector (finite distributions), and apply the triangle inequality. This proves the claimed coupling. For the exact law E, D(E||P)=K0 and both edge counts in expectation equal S/2, giving the sharper bound directly from (3).

## 4. Transfer to the source's weighted tree probabilities

For any labelled k-tree T and injective vertex map s, set w(s,T)=1/prod_v d_s(v)^(deg_T(v)-1). Consider a deterministic graph H with deg_H(i)<=2d_i. Fix an edge of T and its ordered image (i,j) in H. Sum w(s,T) over embeddings containing all tree edges and respecting this prescribed image. Remove the distinguished tree edge and root the two resulting components at its endpoints. At every vertex the number of children is deg_T(v)-1. Dropping injectivity only increases the sum; eliminating leaves successively, each child contributes at most deg_H(parent)/d_parent<=2. The weighted sum is at most 2^(k-2). Therefore for graphs H1,H2 both obeying the caps,

    sum_{s,T} w(s,T)|1_s(T,H1)-1_s(T,H2)| <= C_k |E(H1) triangle E(H2)|.

Charge every unequal indicator to an edge of the embedding in the symmetric difference; the embedding is present in one graph, so the preceding bound applies, with at most 2(k-1) orientations/edge choices per labelled tree. There are finitely many k-trees for fixed k.

A obeys the caps, but P need not. Trim from P every edge incident to a vertex whose realized degree exceeds 2d_i, obtaining P*. To estimate lost embeddings, root T at a specified vertex mapped to i. Ignoring injectivity, the weighted sum of product edge probabilities over maps with this fixed root is at most d_i: all children give factors sum_j p_ij/d_i=1 by leaf elimination, and the root has one extra factor d_i. Thus for threshold K>=2(k-1), all embeddings meeting a vertex with d_i<=K have expected total weight at most C_k nK. At a vertex with d_i>K, condition on the distinct tree edges of an injective embedding being present. Its remaining incident edges are independent Bernoulli with sum of means <=d_i, and at most k-1 edges were forced. A standard Chernoff bound gives conditional probability of degree >2d_i at most exp(-c d_i), with absolute c>0. Consequently the expected lost weight is at most

    C_k (n K + S exp(-c K)).                                      (4)

Choose K tending to infinity and o(b), e.g. sqrt(b), so (4)=o(S). In the case k=2 the same calculation bounds the expected number of trimmed edges by o(S). In the coupling from §3, the expected distance from A to P* is thus o(S); apply the deterministic weighted bound to A and P*, and (4) to P and P*. Taking expectations and using |E Z|<=E|Z| yields exactly L_a=o(1) under normalization 1/S from (2.7). The argument for E is identical; choosing K=max(2(k-1),C log(2+b)) bounds trimming by O_k(S log(2+b)/b), giving the asserted quantitative rate.

## 5. Why growth cannot simply be dropped

For even n take d_i=1 for all vertices. The strict Erdős-Gallai conditions hold for n>=4 and P has p_ij=1/(n-1). The exact uniform graph is a perfect matching; the weighted three-vertex path probability discrepancy L_g(3,d) tends to 3 (the sum includes all three labelled trees). It does not tend to zero.

Under the inclusive inequality (2.10), A is uniform over graphs of maximum degree two. For every fixed delta>0 the number of graphs with at most (1-delta)n edges is at most exp((1-delta)n log n+O(n)): bound each binomial coefficient of N=binom(n,2) by (eN/m)^m and sum. In contrast the allowed Hamiltonian cycles alone number (n-1)!/2=exp(n log n-O(n)). Therefore A has (1-o(1))n edges in probability and expectation, whereas P has expected n/2 edges. Already L_a(2,d)>=|2E_A |E|-n|/n tends to one (asymptotically at least one), not zero. Thus some growth hypothesis is indispensable for convergence in the formulation of Question 1.

## Scope

This proves an approximation theorem for even-sum strict graphic sequences with b^(1-a)>>log^2 n, substantially beyond Assumption 2.5(3), and shows the unconditional convergence interpretation of Question 1 is false. The intermediate regime b->infinity arbitrarily slowly remains open for approximate degrees; the exact-degree case has no such gap. Odd total degree for an approximately prescribed realisable sequence is not asserted here. No new internally verified problem count pending review.