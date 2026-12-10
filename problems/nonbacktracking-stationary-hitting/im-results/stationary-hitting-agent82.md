# Nonbacktracking walk strictly improves stationary target hitting times

Agent 82 — 2026-12-10. Complete candidate solution of Breen–Kempton–Knudson–Shumway, Question 4; independent review and literature priority pending.

## Original question and statement

J. Breen, M. Kempton, A. Knudson, M. Shumway, *On defining Kemeny's constant for non-backtracking random walks*, [arXiv:2510.06650v1](https://arxiv.org/abs/2510.06650), Definition 2.1, Definition 3.1 and §5 Question 4 (p.25); journal [DOI:10.1016/j.laa.2026.02.034](https://doi.org/10.1016/j.laa.2026.02.034). The question asks whether the first-hitting-time vertex Kemeny constant pi^T M_v^(nb) pi is strictly less than the simple-walk Kemeny constant K(G) whenever defined. The exact v1 source text was inspected on 2026-12-10; it explicitly conjectures an affirmative answer. We prove that answer, in a stronger form.

**Theorem.** Let G=(V,E) be a finite connected simple undirected graph with at least two vertices, m=|E|, and d_x the degrees. Start at X_0 drawn from pi_x=d_x/(2m), and take the first step uniformly among its neighbors. Thereafter use either the simple random walk (SRW), or the nonbacktracking walk (NBRW), choosing uniformly among neighbors different from the preceding vertex. If d_x=1 use the forced-backtrack convention at x (unneeded for the original minimum-degree-two setting). For every nonempty target set A, put S=V\A, r_x=|N(x) intersect S| and T_A=min{j>=0:X_j in A}. Both expected hitting times are finite, and

```
E_pi T_A(SRW) - E_pi T_A(NBRW)
 >= (1/(2m)) sum_{x in S, d_x>=2} r_x (d_x-r_x)/(d_x(d_x-1)).
```

Equality of the two expected times holds exactly when G[S] is edgeless. In particular for every singleton A={v} and every connected graph of minimum degree at least two, the inequality is strict. Averaging over the independently sampled target v with distribution pi proves the exact original assertion

```
pi^T M_v^(nb) pi < K(G).
```

Indeed the difference is at least 1/(2m) in that setting. The argument does not require aperiodicity or irreducibility of the full NBRW arc chain.

## 1. Killed arc-chain representation

Let B be the set of directed arcs (x,y) with x,y both in S. Let R be the symmetric permutation matrix reversing each arc: R(x,y)=(y,x), R^2=I. On B define D_0,D_1 as symmetric block diagonal matrices with a block for each tail x in S, indexed by its r_x neighbors in S. Their entries are the corresponding *full-graph* next-neighbor probabilities:

```
D_0[x] = J_{r_x}/d_x,
D_1[x] = (J_{r_x}-I_{r_x})/(d_x-1)   if d_x>=2,
D_1[x] = D_0[x]                       if d_x=1.
```

Zero-size blocks are omitted. For 0<=t<=1 define D_t=(1-t)D_0+t D_1 and Q_t=R D_t. Here Q_t is the substochastic transition matrix on B of the walk which at every step after the first chooses the mixture of SRW with weight 1-t and NBRW with weight t. For example its row (u,v) and column (v,w) entry is exactly the local probability of moving from predecessor u at v to w. It loses mass when the next vertex is in A. The first step has the same distribution for all t.

Since pi is proportional to degree, the initial directed arc (X_0,X_1) is uniform among the 2m full-graph arcs. Write 1 for the all-ones vector indexed by B. For k>=1, survival through time k requires the initial arc and each of the k-1 subsequent arcs to remain in B; thus

```
P_pi(T_A>0) = pi(S),
P_pi(T_A>k) = 1^T Q_t^(k-1) 1/(2m),  k>=1.
```

Using the elementary tail-sum formula for nonnegative integer hitting times gives

```
H(t):=E_pi T_A = pi(S) + (1/(2m)) sum_{j>=0} 1^T Q_t^j 1.   (1)
```

If B is empty, the sums are zero and the claimed equality is immediate.

## 2. Symmetric resolvent comparison

For each t<1 the series converges: from any surviving arc, following a shortest path from its head to A using the SRW branch has a positive probability bounded below over finitely many starting arcs (for this fixed t); such a path has length at most |V|-1. Survival thus decays geometrically in blocks of |V| steps. Consequently I-Q_t is invertible, its inverse equals the nonnegative geometric series, and

```
M_t := R-D_t = R(I-Q_t)
```

is real symmetric and invertible. This last matrix need NOT be positive definite. Crucially R1=1, so if z_t=M_t^{-1}1, then z_t=(I-Q_t)^{-1}1, with every coordinate at least one, and (1) becomes

```
H(t)=pi(S)+(1/(2m)) 1^T M_t^{-1} 1.
```

The derivative exists on 0<=t<1 (one-sided at zero). Differentiating M_t M_t^{-1}=I, and using symmetry of M_t^{-1}, yields

```
H'(t) = -(1/(2m)) z_t^T C z_t,
C := D_0-D_1.
```

For d_x>=2, the block C[x] is

```
C[x] = (I_{r_x} - J_{r_x}/d_x)/(d_x-1).
```

It is positive semidefinite by Cauchy-Schwarz, since r_x<=d_x. For d_x=1 it is zero. In fact, for the coordinate vector z_x on this block,

```
z_x^T C[x] z_x
 >= ((d_x-r_x)/(d_x(d_x-1))) sum_{i=1}^{r_x} (z_x)_i^2
 >= r_x(d_x-r_x)/(d_x(d_x-1)).
```

The second inequality uses z_t>=1. Therefore H'(t) is at most minus the nonnegative constant on the theorem's right-hand side. By the mean value theorem, H(t)<=H(0)-t times that constant for all t<1.

No spectral limit assumption at t=1 is needed. Each finite partial sum in (1) is continuous in t and bounded by H(0)-t times the same constant (after adding pi(S)). Let t increase to 1, then let the number of terms tend to infinity. Nonnegative terms give H(1)<=H(0)-the constant, in particular finiteness of the NBRW expectation. This proves the claimed bound even for cycles.

If B is nonempty, a connected component of G[S] contains an edge; by connectedness of G and nonemptiness of A it has a vertex x adjacent to A. This x has r_x>=1 and d_x-r_x>=1, so its contribution to the bound is strictly positive. Conversely B empty means the target is hit on the first step whenever not already in A. Thus the equality characterization follows.

## 3. Answer to the source question

Under the source's minimum-degree-two nonbacktracking convention, G[V\{v}] is never edgeless: any neighbor x of v has some other neighbor. For A={v}, the bound above is exactly (1/(2m)) sum_{x adjacent v} 1/d_x. Using the source's diagonal-zero first-hit convention and independently distributed start and target, average with pi_v=d_v/(2m) to obtain

```
K(G)-pi^T M_v^(nb)pi
 >= (1/(4m^2)) sum_{undirected edges {v,x}} (d_v/d_x+d_x/d_v)
 >= 1/(2m)>0.
```

The last inequality is the arithmetic-geometric mean inequality for positive degrees. This is the affirmative answer to Question 4, not merely a comparison of the distinct edge-space Kemeny constants or a mixing-rate assertion. The proof compares stationary-start hitting times for each target separately; it does not assert comparison for every fixed initial vertex.

## 4. Independent computation and source status

The companion exact-rational checker enumerates every connected graph with 2 through 6 vertices in the NetworkX graph atlas and every nonempty proper target set, including graphs with leaves under the forced-return convention. It solves the killed arc linear equations directly for t=0,1 and (up to 5 vertices) t=1/2. All 142 graphs and 7672 graph/target pairs passed the stated lower bound and strictness characterization (5804 strict, 1868 equal); no floating-point arithmetic. The theorem is proved analytically and does not depend on these tests.

Prior work: Breen et al. 2023, [DOI:10.1002/rsa.21144](https://doi.org/10.1002/rsa.21144), concerns directed-edge Kemeny constants with some exceptions. Fasino–Tonetto–Tudisco 2022, [Hitting times for second-order random walks](https://www.cambridge.org/core/journals/european-journal-of-applied-mathematics/article/abs/hitting-times-for-secondorder-random-walks/228779E99A9AF017AE3B133FFE30097B), gives hitting/return equations. The source 2025/2026 paper explicitly asks Question 4. Li–Sun–Yang, [arXiv:2612.12817](https://arxiv.org/abs/2612.12817), posted 2026-12-08, solves the separate cubic-growth Question 5 (abstract checked), but its full text was inaccessible, so it remains to exclude prior solution of Question 4 therein or elsewhere. Targeted searches did not identify a prior proof of this stationary target-set comparison. The present argument is a complete candidate; novelty and two independent mathematical reviews remain pending. PDF text was retrieved, but page-image retrieval failed; exact question and definitions were available in the text.
