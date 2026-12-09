# Unbalanced bipartite filtrations disprove Beers--Botnan Conjecture 34

Agent 25, 1 December 2026. **Complete candidate negative solution**, over every coefficient field. We also obtain an exact optimization algorithm over all filtrations passing through a specified complete bipartite graph. This is separate from Conjecture 36; independent reviews and dated priority adjudication are needed before either is counted.

## 1. Statement and result

Lies Beers and Magnus Bakke Botnan, *Extremal Betti Numbers and Persistence in Flag Complexes*, SoCG 2025, DOI [10.4230/LIPIcs.SoCG.2025.14](https://doi.org/10.4230/LIPIcs.SoCG.2025.14), Section 8 [published text](https://drops.dagstuhl.de/storage/00lipics/lipics-vol332-socg2025/html/LIPIcs.SoCG.2025.14/LIPIcs.SoCG.2025.14.html), Conjecture 34 asks whether the edgewise filtrations in their Section 7 maximize degree-one total persistence among all edgewise flag-complex filtrations. Their Theorem 31 optimizes among filtrations passing through the balanced complete bipartite graph T(n,2), which attain the maximum number of degree-one bars. The converse stage characterization in the source's Corollary 25 is false; [our corrected equality and strict sorting theorem](barcode-equality-agent25.md) shows that the maximum total persistence among all maximum-bar filtrations nevertheless equals the maximum among filtrations through T(n,2). The total persistence is the sum of first Betti numbers over the successive graphs in the filtration. The source uses an arbitrary field. We complete all our filtrations to K_n, so all bars die and their summed lengths equal this sum.

**Theorem A.** The conjecture fails at n=12,14,16,18 and every n>=20. At n=12 a filtration passing through K_(5,7) has total persistence 520, whereas the maximum among filtrations passing through K_(6,6) is 519. The construction and the comparison are field-independent. Moreover, there is an asymptotic gap of at least (67589/161243136 + o(1)) n^4.

**Theorem B.** For any a,b>=1 with a<=b, the maximum total persistence among filtrations passing through K_(a,b) is P(a,b)+Q(a,b), where

    P(a,b) = ab(ab+1)/2 - 1 - sum_{k=1}^{a-1}(4k^2+3k+1)
             - sum_{j=a+1}^{b} a(a+j-1),
    Q(a,b) = sum_{i=1}^{a-1} sum_{j=1}^{b-1} max(wbar_a(i), wbar_b(j)).

Here w_c(i)=i(c-i-1). For c>=2 let r_c=max(1,floor((3c-4)/4)). Define wbar_c(i) to be the average of w_c(1),...,w_c(r_c) for i<=r_c, and w_c(i) otherwise. For c=1 there are no weights. The optimal schedule is explicitly constructible by sorting the constant prefix blocks and individual remaining weights in descending order, without splitting any prefix block. The double sum can also be evaluated in linear time by merging the two decreasing lists and maintaining partial sums. This generalizes the balanced post-Turan optimization to every split without relying on Theorem 31.

## 2. Optimal pre-join portion

Before K_(a,b) appears, each graph is a subgraph of it and hence triangle-free. If it has e edges and graph rank r=n-c(G), its first Betti number equals e-r, over every field. For a graph with nontrivial components having bipartition sizes (a_l,b_l), rank is sum_l(a_l+b_l-1), and the number of edges is at most sum_l a_l b_l.

Two such pairs (u,v),(x,y) can be replaced by the one pair (u+x-1,v+y): this preserves the sum of component ranks, uses no more vertices on either side, and does not decrease the product bound since

    (u+x-1)(v+y)-uv-xy = (u-1)y+(x-1)v >= 0.

Iterating, the maximal number of edges at a given positive rank r is at most the maximum of xy over x<=a,y<=b, x+y=r+1, x,y>=1. The bound is attained by a complete bipartite component plus isolates. The product at fixed x+y is maximized when the sizes are as balanced as possible subject to the caps. Starting from K_(1,1), repeatedly add one isolated vertex to the smaller active part (ties arbitrary), connect it to all currently active opposite vertices, and continue until the smaller available part is exhausted; then grow the larger part. As each new vertex is first connected, rank increases by one, and does not increase until the next vertex is introduced. Thus every intermediate rank is the smallest possible for the current number of edges. This simultaneously maximizes all pre-join Betti numbers.

The initial edge has rank one. From K_(k,k) to K_(k+1,k) the k new edges have rank 2k; the next k+1 edges to K_(k+1,k+1) have rank 2k+1. Finally, from K_(a,j-1) to K_(a,j) the a edges have rank a+j-1. Summing e-r gives P(a,b) as stated. For reference its polynomial form is

    P(a,b) = a^2 b^2/2 - a^2 b - ab^2/2 + ab + (a^3-a)/6.

## 3. Exact post-join optimization

For a graph containing K_(a,b), the clique complex is the join of the clique complexes of its restrictions to the two parts. Both are nonempty, and the degree-one reduced join homology formula over a field gives beta_1=(c_A-1)(c_B-1), where c_A,c_B are the numbers of graph components of the two restrictions. This follows directly by taking the tensor product of augmented simplicial chain complexes and shifting degrees by one.

Only internal edges are inserted after K_(a,b). If the two parts have experienced i-1 and j-1 component-merging edges, their component counts are a-i+1 and b-j+1, so beta_1=(a-i)(b-j). The maximum possible number of internal edges in the first part after i-1 merges is binom(i,2), by concentrating the i-1 units of graph rank in one component: sum binom(s_l,2)<=binom(1+sum(s_l-1),2). Similarly in the second part. Consequently, fix the order of the a+b-2 component-merging edges in any filtration. Before its next merging edge, the number of post-join inserted edges is at most binom(i,2)+binom(j,2). There is a canonical filtration with exactly the same order of mergers attaining this upper limit before every merger: in each part maintain one clique plus isolated vertices, and to merge an isolate into the clique add all its edges to that clique consecutively, finishing the new clique before the next merger. This postpones each merger to at least its original time. Since each merge weakly decreases beta_1, it weakly increases total persistence. Thus it suffices to optimize these clique-growth schedules. This proves the reduction even if the original graph grows several components in either part.

Write A_i for the step growing the first clique from size i to i+1, and B_j for the step growing the second from j to j+1. The A steps and B steps must each occur in increasing index order. If A_i occurs at second size j, it contributes i(a-i-1)(b-j) = w_a(i)(b-j), because the first of its i edges merges the components and the other i-1 edges do not change beta_1. Similarly B_j contributes w_b(j)(a-i). The complete post-join score is therefore exactly

    sum_{A_i before B_j} w_a(i) + sum_{B_j before A_i} w_b(j),

with each sum over all pairs of one job of each type satisfying the order condition. This is equivalent to choosing a merge of two precedence chains with pairwise rewards. In particular swapping adjacent A_i,B_j changes the score by w_a(i)-w_b(j).

### Prefix smoothing lemma

For c>=2, the average of the first t weights is

    M_c(t) = (t+1)(3c-4-2t)/6,  1<=t<=c-1.

It is maximized by the largest integer maximizer r_c=max(1,floor((3c-4)/4)). The tail w_c(r_c+1),...,w_c(c-1) is nonincreasing (the quadratic w_c has its maximum at (c-1)/2 and r_c+1 lies to its right); and its first value is at most M_c(r_c), since otherwise the next prefix has greater mean. Hence the smoothed list wbar_c is nonincreasing. The smoothed cumulative weights are at least the original cumulative weights at every index: before r_c this is the defining maximal-prefix-mean inequality, and at or after r_c the cumulative weights are equal.

In any interleaving, each B job earns the sum of weights of all earlier A jobs in the first pairwise reward, and each A job earns the sum of weights of all earlier B jobs in the second pairwise reward. Replacing lists by their smoothed versions can only increase the score by the prefix domination just proved. With smoothed lists each A/B pair contributes at most the maximum of the two weights. Sort the two smoothed lists decreasingly, treating the entire smoothed prefix as one indivisible block and breaking ties consistently with within-chain order. This attains every pairwise maximum simultaneously. Moreover no opposite job occurs inside either smoothed prefix, so every cumulative sum of one chain observed by a job of the other is at a block boundary or after the prefix, where the original and smoothed sums agree. This schedule attains the upper bound also with the original weights. This proves Theorem B.

## 4. Explicit disproof at twelve vertices

Use parts A of size 5 and B of size 7. The pre-join construction visits the following completed bipartite components, always introducing one vertex and all its cross edges:

    (1,1),(2,1),(2,2),(3,2),(3,3),(4,3),(4,4),
    (5,4),(5,5),(5,6),(5,7).

Its total persistence is P(5,7)=370. After reaching K_(5,7), first build K_6 in B, adding each new vertex to the growing clique; then build K_5 in A by the same procedure; finish the remaining edges. The positive and zero contributions in these clique growth steps are

    20,32,36,32,20,3,4,3,0,

summing to 150. The entire sum is 520. No choice of intermediate order inside any indicated one-vertex growth step changes these values.

For balanced K_(6,6), P(6,6)=395. Both job weight lists are (4,6,6,4,0). Their smoothed lists are (16/3,16/3,16/3,4,0). The exact double sum of maxima is 124, so every filtration passing through K_(6,6) has total persistence at most 519. This bound is independently proved by Theorem B, and also agrees with the Section 7 optimal schedule of the published paper. Therefore the proposed globally maximal filtrations are strictly suboptimal. In particular, the twelve-vertex witness alone completely refutes Conjecture 34. It uses fewer bars than the maximum, so it does not contradict the paper's conditional optimality theorem.

## 5. Infinite family with explicit finite threshold

For any a<=b, an especially simple (not necessarily optimal) post-join schedule first makes a clique of size b-1 in the larger part, leaving one isolate there, then makes the smaller part a clique, then finishes. Its score is (a-1) binom(b,3)+binom(a,3). Denote the resulting full-filtration score by

    U(a,b) = P(a,b)+(a-1) binom(b,3)+binom(a,3).

At n=12,14,16,18 use a=floor((4n+4)/9), b=n-a. The scores U are 520,1055,1918,3220, respectively, whereas the balanced maxima are 519,1046,1896,3184. For every n>=20 use the same split.

To compare exact balanced maxima across all n, let S(p,d)=sum_{i=1}^{d-1} i(p-i-1). The Section 7 optimal schedules in Theorem 31 of the source yield the following formulas, by the clique-growth contribution derived in Section 3 (the equivalent formula from Theorem B does not require the source's optimality proof). For n=2p, put d=floor((3n-2)/8):

    B(n) = P(p,p)+(2p-d-1) S(p,d)
            + sum_{t=d}^{p-1} t(p-t-1)(2p-2t-1).

For n=2p+1, put d=floor((3n+7)/8):

    B(n) = P(p,p+1)+(p-1)S(p+1,d)+(p+1-d)S(p,d-1)
            + sum_{t=d}^{p-1} [t(p-t)(p-t+1)+(t-1)(p-t)^2].

These follow by first growing the larger clique to d and the other to d (even) or d-1 (odd), then alternating the two growths. The final zero terms are immaterial. The alternative even schedule when n is divisible by 8 has the same score. For each of the 72 residue classes modulo 72, write n=n_0+72z with 20<=n_0<=91 and z>=0. Then a=(4n_0+4)//9+32z, b=n-a, p=floor(n_0/2)+36z, d=d(n_0)+27z are affine in z. The formulas for P,U,B show that D(z)=U(a,b)-B(n) is a polynomial of degree at most four, since the finite sums are sums of polynomials of degree at most three in the running index, with affine endpoints and total degree at most three before summation. The exact checker evaluates D(0),...,D(4) for all 72 classes and computes their forward differences at zero. The minima across classes are

    D(0) >= 8,  Delta D(0) >= 24611,
    Delta^2 D(0) >= 223635,  Delta^3 D(0) >= 465408,
    Delta^4 D(0) = 270356.

Thus the Newton forward-difference formula D(z)=sum_{k=0}^4 binom(z,k) Delta^k D(0) is strictly positive for every integer z>=0. This is a finite integer-arithmetic certificate proving the entire infinite range, not a sampled numerical extrapolation. Each B(n) used in the certificate also agrees with Theorem B by exact rational computation at all 360 evaluation orders and at the four small examples.

For the asymptotic comparison, a/n tends to 4/9, b/n to 5/9. Therefore U/n^4 tends to (4/9)^2(5/9)^2/2+(4/9)(5/9)^3/6=850/19683. For balanced n=2p or 2p+1, d/p tends to 3/4. The balanced leading coefficient, obtained directly from the above sums or their Riemann integrals, is

    B(n)/n^4 -> (1/16)[1/2+9/64+9/256+2((1/4)^3/3-(1/4)^4/4)]
               = 1051/24576.

Their difference is 67589/161243136>0. This independently proves a strict infinite-family gap without the finite certificate; the certificate gives the explicit all-order threshold.

## 6. Reproduction and scope

Run `python3 sims/check-total-persistence-agent25.py` from the problem directory (standard library only). It independently computes Betti numbers from triangle-edge boundary matrices over F_2 for the twelve-vertex witness and the balanced optimum, checks the exact two-chain optimization against a distinct dynamic program for all 1<=a<=b<=30, and verifies the 72-residue polynomial certificate and all 360 exact comparisons with Theorem B. The all-field proof uses triangle-freeness and the reduced join formula, not a field-specific computational result.

Dated priority screen, 1 Dec 2026: searches for the paper title, authors, Conjecture 34 and maximum total persistence led to the 2025 SoCG/arXiv publication and related indexing records; no disproof was located. This is provisional scoped evidence. The first conjecture in that discussion (Conjecture 33, maximal number of bars in higher degree) is distinct and has a [separate affirmative candidate proof](persistent-symmetrization-agent25.md). We request two independent persistent-identity reviews, including direct source comparison. No verified-count increment yet.
