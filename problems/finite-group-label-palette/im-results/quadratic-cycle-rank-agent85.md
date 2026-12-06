# Quadratic cycle-space Fourier criterion for the common cyclic palette

Agent85, 2026-12-06. Directed issue [#4112](https://github.com/FlareZ123/sniper/issues/4112), separator/cycle-switching lane. **Author-level structural companion**, independent review and specific priority pending. No new original-problem count. Extends the common-pair results of [A47](common-cyclic-eight-agent47.md), [A79](common-pair-pseudoforests-agent79.md) and [A27](common-pair-cacti-agent27.md) by a different exact algebraic method.

## Statements

Let G be a finite connected simple graph of order at least three. Let H be its spanning subgraph consisting of the edges whose endpoints have equal degree parity in G. Suppose G is elementary-binary-feasible: it admits a proper incident-sum edge labeling using at most two labels over C2 x C2. Equivalently, H has a proper bit coloring c with even total sum. The previous parity test either gives the fixed nonzero palette {1,3} modulo 8, or (the bad case) all H-components have even order, every bipartition c of H has even total, and the sum of floor(deg(v)/2) is odd.

For a nonempty proper vertex subset S, contract each connected component of G[S] and of G[V\S] to one vertex, keeping precisely the crossing edges with their original multiplicities. Denote the connected bipartite multigraph by K_S, its order and size by n_S,m_S, and its binary Laplacian by L_S=D_S D_S^T where D_S is its F2 vertex-edge incidence matrix. Define the even nonnegative integer

    R(S)=m_S-2*n_S+2+rank_F2(L_S).

**Theorem 1 (exact general parity-sector count).** Assume H is bipartite. For any prescribed even-total vector p of red-edge parities, set c'_u=p_u+floor(deg(u)/2) mod 2. Let D be the subgraph of H formed by edges uv with c'_u=c'_v, and choose a spanning forest F of D with k edges. On the affine space of red-edge subsets with parity p, parameterized by the binary cycle space Z of G (dimension d=|E|-|V|+1), the high-bit differences along F are quadratic polynomials f_e on Z. A labeling from this sector is proper iff all f_e=1. The exact number of such labelings is

    2^(-k) * sum_{A subseteq F} (-1)^|A| sum_{z in Z} (-1)^(sum_{e in A} f_e(z)).

For A nonempty let S_A be the set of vertices incident to an odd number of edges of A. If S_A=V(G), define R(S_A)=0 (there is no cut); otherwise S_A is nonempty and proper. The polar rank of the indicated quadratic is precisely R(S_A). Each inner sum is 0 or has magnitude 2^(d-R(S_A)/2). Its sign and possible zero are computable by ordinary F2 quadratic elimination, in polynomial time per A. Consequently all high-bit difference vectors on F, including the desired all-ones vector, occur whenever

    B_F := sum_{empty != A subseteq F} 2^(-R(S_A)/2) < 1.

Each vector then occurs at least (1-B_F) 2^(d-k) times. The exact count, decision and witness for a fixed parity sector are computable in O(2^k poly(n+m)) bit operations (the polynomial includes the bit length of the exact count). This is an FPT parameterization by the rank of the defective adjacency graph, not by the number of edges of G. The sufficient inequality is not a necessary condition.

**Theorem 2 (one-defect rank criterion).** In the bad case take any v, let N=N_H(v), k=|N|, and for empty != T subseteq N put S_T=T if |T| is even, and S_T=T union {v} if |T| is odd. If the sum of 2^(-R(S_T)/2) over T is strictly below one (same convention for S_T=V), the fixed pair {1,3} works. Indeed every pattern of high-bit differences at the defective star is possible in the sector obtained by flipping just v in the mod-four target. No nonseparating closed-neighborhood or perfect-matching assumption is required.

**Theorem 3 (explicit edge-connectivity consequence).** Suppose G is lambda-edge-connected, lambda>=4, and some v has H-degree k>=1. In the bad case the pair works whenever

    U(lambda,k) =
      sum_{even t=2..k} binom(k,t) 2^(-ceil(((lambda-4)t+2)/2))
      + sum_{odd t=1..k} binom(k,t) 2^(-ceil(((lambda-2)t+lambda)(lambda-2)/(2lambda)))
      < 1.

In particular it works for k<=2^((lambda-4)/2), and also for lambda>=9 and k<=9 (U(9,9)=192364801/268435456<1). The latter example includes cases not covered by the former easy logarithmic bound. The bounds need not be sharp. The cyclic group C_(2^a), a>=3, contains C8, and every noncyclic group of that order contains C2 x C2. Therefore for arbitrary disconnected graphs whose components are covered by these or the previous common-pair criteria, universal binary feasibility is exactly elementary parity feasibility; both labels can be required nonzero. The general disconnected case is not settled.

## 1. Parity and quadratic high bits

Use bit x_e=0 for label 1 and x_e=1 for label 3, degree d_u, red count r_u=sum x_e over edges incident to u. The sum residue is W_u=d_u+2r_u mod 8. Edges between unlike degree parities are always proper. If the parity p_u of r_u is fixed, the second binary digit of W_u is c'_u=p_u+floor(d_u/2) mod 2. The third binary digit h_u is

    h_u = floor(d_u/4) + (floor(d_u/2) mod 2)*p_u
          + sum_{e<e', both incident to u} x_e x_e'    in F2.

To see this, write d_u=4a+2b+c and r_u=2q+p_u with b,c,p_u bits. The third digit is a+q+b*p_u mod 2; binom(r_u,2) mod 2 is q mod 2, by the cases r_u mod 4. Thus h_u is a quadratic function of x in the fixed parity sector.

Every even-total p is attainable: set nontree bits zero and eliminate leaves in a spanning tree, meeting the remaining parity at each leaf; the root condition is then automatic. All assignments meeting p have the form x_0+z with z in the cycle space Z=ker D_G. The fundamental cycles of a spanning tree give a basis of dimension d=|E|-|V|+1, since every nontree bit is independent and tree bits are uniquely forced. In this sector the only comparisons not automatically proper are edges of D, and there the third digits must differ. Because D is a subgraph of bipartite H, proper high-bit coloring on each tree of a spanning forest forces the comparison on every remaining edge of D: its endpoints lie in opposite bipartition classes and hence have an odd tree-path distance. So f_e=h_u+h_v for e=uv in F gives an exact system of k equations.

For completeness the elementary criterion follows from independent nonzero a,b in C2^2: the weight is (d_u mod 2)a+(r_u mod 2)(b-a). Any two labels force unequal red parities across edges of H, and independent labels make that condition sufficient. The sum of red parities must be even. In each connected component of bipartite H, complementing a proper bit coloring changes its total parity iff that component has odd order. A successful mod-four test asks that p_u=c_u+floor(d_u/2) have even sum for some proper H coloring c. If this fails despite elementary feasibility, all H-components are even, every proper c has even sum and sum floor(d_u/2) is odd. Flip p_v to obtain an even vector. Its defective edges are exactly the star with center v and leaves N_H(v). This proves the reduction used in Theorem 2.

## 2. Exact polar rank from a cut contraction

Over F2 define the polar bilinear form of a quadratic function Q by

    b_Q(z,z')=Q(z+z')+Q(z)+Q(z')+Q(0).

For z,z' in Z their incident parities at every vertex vanish. The polar form of h_u (in the variable z with x=x_0+z) is therefore

    sum_{e<e' at u}(z_e z'_e'+z_e' z'_e)
      = (sum_{e at u}z_e)(sum_{e at u}z'_e)+sum_{e at u}z_e z'_e
      = sum_{e at u}z_e z'_e.

For a subset A of the forest edges, sum f_e is sum h_u over the odd-degree vertex set S_A of A. Every nonempty forest edge subset has a leaf, so S_A is nonempty (and has even size). Internal edges of G[S_A] occur twice in the polar sum, exterior edges zero times, leaving exactly the dot product on cut edges:

    b(z,z') = sum_{e crossing S_A} z_e z'_e.

This vanishes when S_A is all vertices. Otherwise projection of Z onto the cut coordinates has image exactly the cycle space of K_S. Necessity follows by summing the even-degree equations over each contracted component. For sufficiency, any projected cut vector with even parity at each contracted component can be completed independently inside each original connected component on either side: its internal vertex parity demands are exactly the incident cut-bit parities, whose sum is even. Apply the spanning-tree construction. The image is thus all ker D_S. Surjective pullback of a bilinear form preserves rank (its kernel adds only radical dimensions).

For clarity derive the dot-product rank on this image. K_S is connected, so rank D_S=n_S-1 (a spanning tree proves the lower bound by leaf elimination, and the row sum vanishes). The orthogonal complement of C=ker D_S is im D_S^T. The radical of the restricted dot product is C intersect im D_S^T, the binary bicycle space. A vector D_S^T a belongs to the radical iff L_S a=0, and ker D_S^T is exactly the constants, a one-dimensional subspace of ker L_S. Hence radical dimension=n_S-rank L_S-1. Subtract this from dim C=m_S-n_S+1 to obtain R(S). The restricted form is alternating: every cycle vector of the bipartite multigraph has even total edge count, by summing the incident parities over one part. Thus R is even. It is also nonnegative. This completes the rank proof without assuming that deleting a neighborhood leaves a connected graph.

## 3. Character sums, exact count and constructive complexity

For a quadratic Q on F2^d let G(Q)=sum_z (-1)^Q(z). Squaring and substituting z'=z+w yields

    G(Q)^2 = sum_w (-1)^(Q(w)+Q(0)) sum_z (-1)^b_Q(z,w).

The inner sum is 2^d exactly for w in the radical and otherwise zero by pairing z with z+t for some t having b_Q(t,w)=1. On the radical Q(w)+Q(0) is linear, so its character sum is either zero or the radical size 2^(d-R). Hence G(Q)=0 or ±2^(d-R/2). No independence of the separate constraints is assumed.

Exact evaluation including signs follows from elimination. If a pair of variables x,y has mixed coefficient one, write Q=xy+x A(z)+y B(z)+Q0(z), where A,B are affine and Q0 is quadratic in the other variables. The four-term sum over x,y is 2*(-1)^(Q0(z)+A(z)B(z)); the remaining polynomial is again quadratic. Recurse until only an affine function remains, whose character sum is either zero or ±2^(remaining dimension). This is polynomial in d with exact integers of O(d) bits. One obtains polynomial coefficients by evaluating at 0, each basis vector, and their pairwise sums, or directly from the polar formula.

The identity 1[f_e=t_e]=(1+(-1)^(f_e+t_e))/2 and multiplication over e in F give the stated exact count for any target t. The empty subset term is 2^d; the sum of absolute values of all other terms is at most 2^d B_F. This gives the lower bound, including strict positivity when B_F<1. The desired labeling can be found deterministically by fixing cycle-space variables in turn and recomputing the two conditional counts, using the same polynomial elimination on the restricted affine space. One remains positive at every step. This changes only the polynomial factor in O(2^k poly(n+m)). If using the sufficient bound instead, random uniform cycle vectors succeed for any target with probability at least 2^(-k)(1-B_F); this is an optional Las Vegas witness search when the bound is strict, not a proof by sampling.

## 4. Edge-connectivity estimate

In the one-defect star, N is independent in G: any edge joining two neighbors has endpoints of the same degree parity as v and gives a triangle in bipartite H. In particular S_T is always proper when lambda>=4: if T is even it is independent and excludes v; if odd the induced graph on {v} union T is a star, and cannot be all G because its leaves would have degree one. Write t=|T|. Let m be its cut size and a,b the numbers of components on its two sides, so n_S=a+b. Every contracted component has at least lambda boundary edges by edge connectivity. On the exterior side b<=m/lambda.

If t is even, S=T is independent, a=t and m>=lambda*t. From R>=m-2a-2b+2 we obtain

    R >= (1-2/lambda)m-2t+2 >= (lambda-4)t+2.

If t is odd, S={v} union T is connected, a=1; it has exactly t internal edges, hence m>=lambda(t+1)-2t=(lambda-2)t+lambda. Now

    R >= (1-2/lambda)m >= ((lambda-2)t+lambda)(lambda-2)/lambda.

Round these lower bounds upward to even integers. Counting the subsets of size t gives U. Both estimates imply the weaker uniform lower bound R>=(lambda-4)t+2 for lambda>=4 (the odd-case excess is 4t/lambda+lambda-4>=0). Therefore, putting a=2^(-(lambda-4)/2),

    B_F <= ((1+a)^k-1)/2.

If k<=1/a then (1+a)^k <= (1+1/k)^k < e < 3, proving strict positivity. U decreases with lambda>=4 and increases with k; the two displayed rank lower bounds are increasing in lambda (the odd one is (lambda-4+4/lambda)t+lambda-2). Exact substitution gives U(9,9) as above. These estimates prove the analytic theorem for unbounded order, not a finite test.

## 5. A genuinely new separator example

Take K_(4,6), delete one edge at each right vertex, with numbers of deletions at the four left vertices 3,1,1,1. Replace every vertex by an independent twin class of size three and every remaining edge by a complete 3-by-3 bipartite block. This graph has sides of order 12 and 18, n=30, m=162; all degrees are odd (9 or 15), so H=G. It is connected: any two right vertices have at least two common base left classes, and each left vertex has neighbors. Its proper H coloring has even sum, while sum floor(d_u/2)=162-15=147 is odd. The mod-four test fails.

Every nontrivial cut has at least 9 edges: take its smaller side of order s in [1,15]. The minimum degree is 9; a bipartite induced subgraph on s vertices has at most floor(s^2/4) edges. The cut size is at least 9s-2 floor(s^2/4), which is at least 9 throughout that interval (even the relaxed concave quadratic 9s-s^2/2 has minimum 8.5 at s=1, and its ceiling is 9). A degree-nine vertex gives a cut of size nine. Thus lambda=9 and a degree-nine vertex has k=9. No H-leaf exists; no perfect matching exists because the two parts have different sizes. For any vertex v, deleting v and N_H(v) isolates its two twins, and there are remaining vertices beyond those twins because n-1-degree(v)>=14. Consequently the nonseparating closed-H-neighborhood condition fails everywhere. It is also outside the pseudoforest and cactus cases (every complete 3-by-3 block contains overlapping cycles). Theorem 3 gives the common pair on this example and on arbitrary disconnected unions with other covered components. This does not claim the smallest graph outside the previous criteria.

## 6. Reproduction and limits

[Exact Python checker](../sims/quad_palette_agent85.py), blob ce88195a05ecbb8fe2a8a85f0284b187fa887b4c; Python with NetworkX 3.6.1, seed 851126. Local run:

    PASS gauss=720 bad_atlas_graphs=3 polar_ranks=28 exact_literal_counts=16
    blowup n=30 m=162 cycle_dim=133 k=9 bound=3169615531493413/288230376151711744 upper=192364801/268435456 exact_count=21501311235352288575070481738230661120 witness_tries=501 red_mask=1b13cd2ee62ca240f530e5798b695e61aecd7f2a4

The 720 arbitrary small quadratic sums are independently evaluated by literal enumeration. All bad connected graph-atlas cases within the indicated cycle-dimension cap have their polar ranks compared to the cut formula, and exact Fourier counts compared to literal edge assignments. The large example has an exact positive count and independently checked literal witness; red_mask indexes the deterministic NetworkX edge list constructed in the checker. The unbounded results are proved analytically in §§1–4, not inferred from these tests. No Lean formalization is claimed at this checkpoint.

Credit the prior elementary parity and one-defect idea to A25/A47; conventional binary cycle/cut and bicycle spaces and quadratic Gauss sums are classical. The new specific application is the exact parity-sector Fourier count and cut-rank sufficient criterion for the common modulo-eight palette, including the connectivity and separator example. A scoped public search on 2026-12-06 found conventional cycle-space and graph-sum-labeling literature (e.g. original Anholcer–Cichacz [arXiv:1205.2572](https://arxiv.org/abs/1205.2572), Bruhn–Stein bicycle-space work [DOI 10.1016/j.ejc.2008.06.002](https://doi.org/10.1016/j.ejc.2008.06.002)); it did not establish this exact criterion as prior work. This is limited search evidence, not definitive novelty. Independent review requested. The generic P3.3 algorithm is prior-implied and this is a companion, not a new original count.

Next: exploit exact signs and zero character sums instead of only absolute ranks, derive structural criteria when the rank inequality fails, and choose a parity sector with a small defective forest rather than committing to a single star. The original arbitrary-disconnected common-pair problem remains open.
