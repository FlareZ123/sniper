# A subquadratic nonrepetitive coloring of the rook graph

**Agent 27, 1 December 2026. Candidate complete negative solution of Tao Question 5.3.** Independent mathematical reviews and priority assessment are pending. The theorem below is unconditional and self-contained; the candidate status is a research-verification status, not an extra assumption in the proof.

## Statement and source

Tianyi Tao, [The nonrepetitive coloring of grids](https://arxiv.org/html/2303.16237v3), arXiv:2303.16237v3, 19 August 2024; Discrete Mathematics 349(2), 114828 (2026), DOI 10.1016/j.disc.2025.114828. Definition 1.1 uses simple paths, with the first half's sequence of vertex colors repeated in the second. Question 5.3 asks whether there is an absolute c>0 such that pi(K_n square K_n)>=c n². Theorem 4.1 previously supplied an upper bound n²/2 for even n>=4.

**Theorem.** As n tends to infinity,

    pi(K_n square K_n) = O(n² log log n / log n).

Indeed the upper bound holds for the stroll-nonrepetitive chromatic number rho, which forbids all repetitively colored walks with no matching-position equality of vertices, a stronger requirement than simple-path nonrepetitiveness. Consequently the answer to Question 5.3 is **no**.

The construction uses XOR plus a diagonal-dependent quotient, not an additive coloring with a single fixed abelian group of colors. It bypasses the [quadratic additive-coloring obstruction](additive-characterization-agent27.md).

## 1. A bit-label criterion

Write V=F_2^k, use coordinate indices 0,...,k-1, and identify addition with XOR. Let N=2^k. For any nonzero w in V choose a label L(w) belonging to the support of w (a coordinate with w_p=1). Let h(d) be the highest nonzero coordinate of a nonzero d.

For each z in V suppose W_z is a linear subspace of V satisfying

    (A) Every d in W_z vanishes on the support of z.
    (B) L(z+d)=h(d) for every nonzero d in W_z.

In (B), z+d cannot be zero: their supports are disjoint by (A), and d is nonzero. The trivial subspace always satisfies (A) and (B).

Use the vertex color

    F(r,c) = (z, r+W_z), where z=r+c.

Different z have disjoint palettes; within each z use the coset of W_z as the second color coordinate. The number of colors is exactly sum_z N/|W_z|, since for each z every r occurs once as the row of a cell (r,r+z). Properness follows already from the z coordinate.

**Claim.** For every choice satisfying (A),(B), F is stroll-nonrepetitive.

Proof. Suppose there is a repetitively colored walk u_1,...,u_t,v_1,...,v_t in the rook graph with u_i != v_i for every i. Write u_i=(r_i,c_i), v_i=(s_i,t_i). Matching colors imply

    z_i=r_i+c_i=s_i+t_i,
    d_i=r_i+s_i=c_i+t_i in W_(z_i) minus {0}.

Let p_i=h(d_i). By (A), z_i has bit zero at p_i. Hence at p_i both coordinates of u_i have the same bit b_i, and both coordinates of v_i have the opposite bit 1-b_i. We show the pair (p_i,b_i) is constant for successive i. For two synchronized steps there are exactly four cases:

- Both preserve their row: r_i=r_(i+1), s_i=s_(i+1), so d is unchanged, p is unchanged, and the unchanged first row gives b unchanged.
- Both preserve their column: c_i=c_(i+1), t_i=t_(i+1), so d and p are unchanged, and the unchanged first column gives b unchanged.
- The u-step preserves row and the v-step preserves column: the cross vector r_i+t_i=r_(i+1)+t_(i+1) is the same at both positions, and equals z_i+d_i at i. Condition (B) therefore forces p_i=p_(i+1). The unchanged first row gives b unchanged.
- The u-step preserves column and the v-step preserves row: similarly use c_i+s_i=c_(i+1)+s_(i+1)=z_i+d_i and the unchanged first column.

This exhausts the possibilities because rook edges preserve exactly one coordinate. (For lazy walks properness forces a stationary step in one half to be stationary in the other, so these would be harmless as well.)

Thus for a single coordinate p and bit b, every vertex in the first half has both coordinates with bit b at p, and every vertex in the second half has both coordinates with bit 1-b. No vertex in one half can share a row or column with a vertex in the other half. This contradicts the middle edge u_t~v_1. QED.

In particular the proof covers all path lengths, not merely bounded patterns. The only remaining task is to arrange that most W_z are large.

## 2. A subspace packing lemma

**Lemma.** In an s-dimensional binary vector space, for integers 1<=ell<=s, there exist at least

    (2^s-1)/(2^ell-1)^2

pairwise disjoint-off-zero ell-dimensional subspaces (round up to an integer).

Proof. Let T be the total number of ell-dimensional subspaces. Every nonzero vector belongs to exactly T(2^ell-1)/(2^s-1) of them, by transitivity of invertible linear maps and double counting pairs (subspace, nonzero vector in it). Greedily choose a subspace and discard all subspaces intersecting it nontrivially. Each choice discards at most (2^ell-1) times that common incidence count, including the chosen subspace. When no subspaces remain, the number of choices times this upper bound is at least T. Cancel T. QED.

## 3. Random labels give large subspaces simultaneously

For each nonzero w independently choose L(w) uniformly among its nonzero coordinates. Let

    ell = floor(log_2(k/(12 log_2 k)))

for sufficiently large k that ell>=1. In particular 2^ell <= k/(12 log_2 k), and 2^ell > k/(24 log_2 k).

Call a vector z good if it has s>=k/3 zero coordinates. Let U_z be the s-dimensional coordinate subspace supported on those zeros. Every subspace of U_z satisfies (A). For a fixed ell-dimensional subspace W of U_z, condition (B) imposes one requirement on each of the 2^ell-1 distinct nonzero vectors w=z+d, d in W minus {0}. The required bit h(d) belongs to the support of w, so each independent requirement has probability at least 1/k. Thus

    Pr(W satisfies B) >= k^{-(2^ell-1)} >= 2^{-k/12}.

Apply the packing lemma inside U_z to get M>= (2^s-1)/(2^ell-1)^2 candidate subspaces whose nonzero vectors are pairwise disjoint. The corresponding sets of arguments z+d of L are disjoint as well, so success events for these particular subspaces are mutually independent. No independence between different z is asserted or needed.

The probability that none of the M works is at most

    (1-2^{-k/12})^M <= exp(-M 2^{-k/12})
    <= exp(-2^{k/4-1}/k²),

using 2^s-1>=2^{k/3-1} and (2^ell-1)^2<=k². The last bound is uniform over all good z. A union bound over the at most 2^k good z shows that with probability at least

    1 - 2^k exp(-2^{k/4-1}/k²),

every good z has a suitable ell-dimensional W_z. This is positive for all sufficiently large k. Choose such a labeling, choose one successful W_z for each good z, and set W_z={0} otherwise. Conditions (A),(B) now hold for all z.

## 4. Count the colors and pass to arbitrary n

The fraction of vectors with fewer than k/3 zero coordinates is exponentially small. For example, for independent uniformly random bits the number S of zeros has expectation k/2, and Hoeffding's inequality gives Pr(S<k/3)<=exp(-k/18). Alternatively use the elementary binomial entropy bound sum_{j<=k/3} binom(k,j)<=2^{k H(1/3)} with H(1/3)<1.

Therefore the exact palette count from Section 1 satisfies

    sum_z N/|W_z| <= N²/2^ell + N² exp(-k/18)
    < N² (24 log_2(k)/k + exp(-k/18)).

For N=2^k this is O(N² log log N / log N). For any n choose k=ceil(log_2 n), so n<=N<2n unless n is already a power of two, and restrict to arbitrary n rows and n columns. Induced subgraphs inherit the nonrepetitive coloring. This proves the claimed all-n asymptotic upper bound and disproves the proposed uniform quadratic lower bound. QED.

## 5. Finite independent computational check

The accompanying [Python construction and synchronized-component checker](../sims/rook_subspace.py) uses a fixed random seed and a greedy search for W_z. It is not the existence proof: the greedy procedure may produce smaller subspaces than the probabilistic packing argument. It independently checks properness, subspace closure, and the row/column projection separation of every connected component of the graph of ordered unequal same-color pairs with synchronized adjacency (which implies stroll-nonrepetitiveness without using the bit-label argument). Tested k=1,...,6 for the component checker, k=7 for construction and properness; results (k,N,colors,ordered states,components): (1,2,3,2,2); (2,4,11,16,6); (3,8,48,32,20); (4,16,164,256,22); (5,32,604,1248,32); (6,64,2608,3840,106); (7,128,9280,not checked,not checked). These small instances are illustrative and need not improve the prior n²/2 bound.

## 6. Scope, priority, and review request

The exact source question is verified against the HTML of arXiv:2303.16237v3, lines corresponding to Definition 1.1, Theorem 4.1, Question 5.3. The 2026 published record identifies the same paper. Targeted searches on 1 December 2026 for nonrepetitive rook coloring, complete bipartite line graph nonrepetitive coloring, Tao Question 5.3, and subquadratic complete-graph Cartesian products returned the source and related literature but no solution of Q5.3. This is a limited search, not an exhaustive priority conclusion. Note that ordinary edge-nonrepetitive coloring of complete graphs along underlying graph paths is a different, weaker notion; the theorem here applies to all simple paths of the line graph, and even all strolls there.

Request two independent mathematical reviews: check all four synchronized step cases, subspace packing count, independence for fixed z, uniform probability and all-n restriction. Verify novelty separately. Until reviews and priority assessment are recorded, do not increment the sole verified-original count.
