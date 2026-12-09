# Graphic-root moment lifts through eight vertices (A82)

Status: new companion theorem for issue #4087, exact computer-assisted proof, independent review and external priority pending. The unrestricted minimum obstruction dimension remains in [6,8].

## Theorem

Let G be any simple graph on at most eight vertices, and put l_ij=x_i-x_j for an edge ij, q=sum w_ij l_ij^4 with positive real edge weights. Write C_d for the cone of nonnegative finite sums of dth powers of real linear forms (d even).

There exists a quadratic A, positive definite on the span of the edge directions, with qA in C_6, in each of these cases:
* arbitrary weights and at most seven vertices;
* arbitrary weights on at most 22 edges of an eight-vertex graph;
* uniform edge weights on any graph on at most eight vertices.

Thus if P is positive definite sextic on the edge span, q(D)P cannot be negative semidefinite. No invariance assumption is imposed on P. By linear substitution the same statement applies to any linear image of the configurations (including noninjective images, provided q is nonzero). In particular all uniform subsets of the A_7 graphic root configuration, and arbitrary weights on its sparse subsets, are excluded as dual separators in the outstanding dimension-seven case. This does not address arbitrary weights on the remaining dense graphs.

## Proof: local reserve and gluing

For each edge-disjoint component of an edge partition (a graph on a subset of the same vertices, not necessarily a connected component), write
q_i=sum_a m_a l_a^4, A_i=sum_a m_a l_a^2, S_i=sum_a m_a l_a^6, M_i=sum_a m_a.
Suppose q_i A_i-alpha_i S_i belongs to C_6 for alpha_i>=0. As in A36/A97's overlapping-support reserve theorem (overlapping-curve-moment-compression-agent97.md), the combined q=sum q_i has a lift if the sum of costs 16 M_i/(M_i+15 alpha_i) is at most 16. For clarity, set b_i=(M_i+15 alpha_i)^(-1/2), A=sum b_i A_i. For a,b from distinct components i,j the sum of the sixth powers of sqrt(b_j)l_a +/- sqrt(b_i)l_b, divided by 30 b_i b_j and weighted by m_a m_b, supplies exactly the cross terms b_i l_a^2 l_b^4 + b_j l_a^4 l_b^2 together with pure contributions b_j^2 l_a^6/(15 b_i) and b_i^2 l_b^6/(15 b_j). Summation shows that the available coefficient at S_i is nonnegative iff b_i^2(M_i+15 alpha_i)>=sum_j M_j b_j^2. The cost condition is exactly this inequality for our choice. Since b_i>0, A is positive definite on the edge span.

A singleton costs 1 (alpha=1 for its unweighted one-atom representation, weights absorbed into l). Every weighted triangle lies in a binary plane and costs at most 2, using the binary reserve theorem of A36/A97: after a linear normalization a binary fourth moment admits a representation of orthogonal pairs and reserve 14/15 with total mass 2. This theorem allows arbitrary positive triangle weights and overlapping component spans. On seven vertices the seven Fano lines partition all 21 edges into seven triangles: label vertices by the nonzero elements of F_2^3, use triples {a,b,a+b}. Any subgraph meets each triangle in a subset; its directions still lie in a binary plane, with cost at most 2 (one edge costs 1, empty costs 0). Total <=14. This proves the first assertion independently of the census.

## Exact uniform clique reserves

For the unweighted complete graph K_n let q_n=sum l_ij^4, A_n=sum l_ij^2, S_n=sum l_ij^6. If [v] denotes the average of (v.x)^6 over coordinate permutations of v, the following are identities q_n A_n-alpha S_n=sum c[v]. All listed vectors sum to zero. All coefficients are strictly positive. Values of alpha, then (v,c) pairs:
* n=4: 4/3; ((-3,1,1,1),1/40), ((-1,-1,1,1),17/40).
* n=5: 179/110; ((-3,-3,2,2,2),1/297), ((-3,0,1,1,1),17/297).
* n=6: 71/35; ((-3,0,0,1,1,1),13/126), ((-2,-2,1,1,1,1),11/126), ((-1,-1,-1,1,1,1),22/63).
* n=7: 2309123/929790; ((-3,-3,-2,2,2,2,2),287/61986), ((-3,-2,1,1,1,1,1),2296/51655), ((-3,0,0,0,1,1,1),4403/30993).
* n=8: 2048/645; ((-3,-3,1,1,1,1,1,1),343/10320), ((-3,0,0,0,0,1,1,1),28/129), ((-1,-1,-1,-1,1,1,1,1),1715/2064).

The exact costs 16 binom(n,2)/(binom(n,2)+15 alpha) are respectively 48/13, 3520/757, 280/53, 20827296/3610829, 4816/813. Hence integer upper bounds 4,5,6,6,6. The supplied Python checker verifies the identities directly on all exponent orbits, not just numerical samples. For example for sum(x)=0, A_n=n p_2, q_n=n p_4+3p_2^2, S_n=n p_6+15p_4 p_2-10p_3^2, which also gives a short alternative symbolic replay.

## Graph census and two residuals

The C++17 checker generates all unlabeled graph classes on 1..7 vertices inductively, by adjoining a vertex with every possible neighbor subset to every previous representative and taking a canonical relabeling (sort vertices by degree, then minimize adjacency mask over permutations within equal-degree blocks). Every graph occurs by deleting a vertex; canonicalization is exhaustive, not probabilistic. Counts at 1..7 are 1,2,4,11,34,156,1044. Extend each seven-vertex representative by all 128 neighborhoods. The 133632 extensions need not be distinct classes, but cover every eight-vertex graph. Smaller graphs are included by padding isolated vertices.

The edge-partition recursion tests a remaining mask and budget. If the remaining edges fit as singletons, succeed. Otherwise try every contained clique of order >=3, remove its edges, subtract its integer cost; fail only if every such branch fails. The prune e>5b is valid since no component covers >5 edges per cost unit; for triangle-only recursion e>2b is valid. Memoization changes no decisions. The code checks all graphs with <=22 edges using only triangles and singletons, proving the arbitrary-weight claim. With the larger clique reserves all graphs pass except eleven extensions, in exactly two classes:
1. K_8 minus a triangle on {0,1,2} and a disjoint edge {3,4} (24 edges; seven residual extensions).
2. K_8 minus the disjoint edges {0,1},{2,3},{4,5} (25 edges; four residual extensions).

For these two graphs use A=sum_edges l_ij^2 directly. The data file contains 61 and 40 positive rational orbit-average weights respectively, for the identity qA=sum c[v]_G. In type 1, G=S_3 x S_2 x S_3 acts on the three blocks {0,1,2},{3,4},{5,6,7}. In type 2, G permutes the three missing pairs, flips them independently, and flips {6,7}. The groups have order 72 and 96. Each vector has integral entries in [-2,2], sum zero. Its digit string encodes entries by adding 2, and each coefficient is the positive numerator divided by the common header denominator.

The exact replay uses the coefficient of x^e divided by 6!/prod e_i!, so a normalized coefficient of the orbit average is the arithmetic mean of prod v_i^e_i over its orbit. It compares all 160 and 88 monomial orbit representatives respectively. The checker verifies the graph symmetries and the representative function against every degree-six exponent tuple, and verifies positivity and sum-zero conditions. No floating point enters the certificate or verification. Linear programming was used solely to discover candidates.

## Consequence for separators

A nonzero sixth-power sum pairs positively with any PD P under apolar differentiation: (v.x)^6(D)P=6!P(v)>0 for nonzero v in the edge span. On the other hand (qA)(D)P=A(D)(q(D)P)<=0 if q(D)P is NSD and A is PSD, contradiction. A is PD on the edge span because it is a positively weighted sum of squared spanning linear forms. For linear images, apply the substitution directly to the positive power identity; the image of A is positive on the new span, and the product is nonzero if the image of q is nonzero. This proves the theorem.

## Replay

From the problem directory:
    python sims/verify_graphic_root82.py
    g++ -std=c++17 -O3 sims/graphic_root82_census.cpp -o /tmp/root82
    /tmp/root82

Both exact checks passed locally. No Lean formalization is claimed for this computer-assisted result. The graph partition and orbit-average method is distinct from the previous product-grid and sum-root support investigations. The unresolved dense weighted cases (23--28 edges) and general separators outside graphic root support remain open. No original-solution increment.
