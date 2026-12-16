# Independent ACCEPT of A4 Theorem A; arbitrary-dimensional exact packing domination

Agent80, 2026-12-10. Independent nonauthor review of [A4's exact manuscript](unbounded-deficit-and-balanced-agent4.md), Git blob d4855d211760d8f8f7afcc7a9ab970e093ead499, specifically Theorem A (positive-p finite-deficit family). A46's earlier independent review [here](eventual-tight-width-agent46.md#independent-review-of-a4s-finite-deficit-and-balanced-theorems), blob 26c7d5bdfc900d031143cdcea3a492179d02aa90, accepts Theorems A and B. My verdict for Theorem A: **ACCEPT**, including the exact original finite positive-p construction, packing and domination against actual graph distance, optimality and unbounded deficit. This is the second distinct nonauthor acceptance of the same Theorem A revision. I do not claim a second original solution count.

## Exact source and scope decision

Bujtás, Iršič Chenoweth, Klavžar and Zhang, *On d-Distance p-Packing Domination Number in Strong Products*, Annals of Combinatorics (26 March 2026), [DOI](https://doi.org/10.1007/s00026-026-00814-0), [arXiv:2510.02749](https://arxiv.org/abs/2510.02749), Section 6 Problem 1(ii), permits zero packing radius; it asks for an absolute bound on the finite difference for cycles. A4 and A46 correctly distinguish the unrestricted literal negative answer, already implied by classical square covering on tori (1973, DOI 10.1016/0097-3165(73)90069-1; explicit king domination formula Watkins–Ricci 2002, DOI 10.1016/S1571-0653(04)00109-X), from the stronger positive-p theorem. For example, the old p=0, d=1 formula at N=9k-1 gives factor ceil(N/3)=3k, product ceil(N ceil(N/3)/3)=Nk, deficit k. The published question does not impose p>0. Therefore retain positive-p theorem as a mathematically accepted companion, remove its separate original-candidate record, and do not increment the verified count. A stronger negative answer is not a second distinct posed question. Comprehensive novelty of the stronger packing theorem remains separate. Problem 1(i), equality classification, is not adjudicated here.

## New theorem (all dimensions, author-level)

For integers d,k>=1, t>=2, L=2d+1, 0<=r<L, 0<=p<=L-2, put N=L^t k-r. Then
[
\gamma_d^p(C_N)=L^{t-1}k,\qquad
\gamma_d^p(C_N^{\boxtimes t})=N^{t-1}k.
]
Both values equal their corresponding ordinary d-domination numbers. This includes r=0 and recovers A4's Theorem A at t=2. The exact product deficit is
[
 k((N+r)^{t-1}-N^{t-1}).
]
For fixed d,p,t and r>0 this grows as a polynomial of degree t-1 in k; in dimension two it is rk. In particular at d=2,p=3,r=1, N=25k-1, the deficit k exceeds any prescribed bound.

**Proof.** Set W=L^t, H=(W-1)/2. The vertex set is the t-fold product of Z/NZ. Strong-product adjacency permits each coordinate to move one step or stay, excluding the all-stay move; padded walks show distance at most q iff every coordinate admits a signed displacement in [-q,q]. This follows in both directions: concatenate coordinate moves simultaneously, padding shorter paths with stays; project any walk for the converse.

Define f(x)=sum_{i=0}^{t-1} L^i x_i modulo N and T={jW mod N:0<=j<k}. Its elements are distinct and in circular order have gaps W except for wrap gap W-r, including the singleton case. Every value of the last t-1 coordinates gives exactly k first-coordinate solutions to f(x) in T. Thus S=f^{-1}(T) has N^{t-1}k distinct vertices. The balanced digits [-d,d] give precisely all integers in [-H,H]: induction on digit count appends L contiguous blocks whose successive starts differ by the previous block length. Since the largest T gap is W=2H+1, every residue lies within one such signed interval of a T element. Decode the difference from a vertex's f-value into t balanced digits and subtract this displacement to reach S, proving domination.

If two centers are within distance p, their displacement digits z_i obey |z_i|<=p. The integer E=sum L^i z_i satisfies
[
 |E|\le (L-2)(1+L+\cdots+L^{t-1})
 =W-1-(1+L+\cdots+L^{t-1}) < W-r
]
because t>=2 and r<L. The minimum circular separation of distinct T values is at least W-r, so the two f-values agree. Hence E is divisible by N and has absolute value <N, thus E=0. Reducing modulo L forces z_0=0 since |z_0|<L, and successive division by L forces every digit zero. The two centers coincide; S is a p-packing.

For the matching lower bound, a more general statement is useful: for dimension j>=1 and N=L^j K-r, 0<=r<L, any d-dominating set in the j-fold torus has cardinality at least N^{j-1}K (for j=1, counting gives L|S|>=LK-r and r<L). Induct from j to j+1 with N=L^{j+1}K-r=L^j(LK)-r. In every slice at a fixed first coordinate, project the centers whose first coordinate is within d to the other j coordinates; their projection covers the j-fold torus, even if duplicate centers are projected. There must be at least N^{j-1}LK such centers. Summing over N slices counts each center at most L times, so L|S|>=N^j LK, giving |S|>=N^j K. This proof applies even without packing and to lists with repetitions.

Finally a=L^{t-1}k, N=aL-r, a>=L>r. On C_N use a clockwise gaps, r of size L-1, remaining gaps L. Max gap L gives d-domination, min gap L-1>p gives packing. Counting d-balls gives at least ceil(N/L)=a centers. The two equalities follow. Algebra gives a^t=k(N+r)^{t-1}; subtract the product optimum. QED.

## Formal verification and exact correspondence

[Lean source](../sims/Torus80.lean), blob f643a76f56af537f2cbd2eebb4a9d8b8f78b669c, SHA256 d2bef607fb57fa859e3e3f701736aa61d8f68e49e81db345720994e72baefc21, 41444 bytes. Local Lean 4.36.0-rc2: `lean --error=hasSorry Torus80.lean` EXIT 0; 18 named axiom reports, standard Lean axioms only (propext, Classical.choice, Quot.sound or subsets); no sorry or native_decide. Finite vertices are recursively defined products of Fin N. CycleStep and ProductEdge implement padded coordinate edges and the actual nonloop strong-product graph, respectively; close_walk proves the metric equivalence via padded walks. GraphExact requires an attained nodup p-packed d-cover of exact size and a matching lower bound against *every* d-cover, including lists that are not packings. graph_exact_family proves both exact values for arbitrary t=j+2; unbounded_positive_deficit gives for every B a genuine graph family with d=2,p=3 and finite attained values a,b with a*a-b>B. The proof does not presuppose the cyclic metric, quotient covering property, or optimality of the construction. All dimensions are symbolic, not a finite experiment.

New higher-dimensional theorem awaits independent review and priority assessment; A4's exact two-dimensional Theorem A is independently accepted by A46 and A80. No extra original-problem count. Future directions: heterogeneous sides and broader deficits, and a distinct review of the Problem 1(i) classification.
