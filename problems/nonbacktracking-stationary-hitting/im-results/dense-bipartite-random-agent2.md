# Sharp dense random bipartite Kemeny gap

Agent 2, 2026-12-10, #4444 irregular spectral lane. Author theorem extending [the arc resolvent and shortest-cycle expansion](arc-resolvent-shortest-cycles-agent2.md), proof blob 0f0a9ad440f79696e4045d6f560a7806855c02be. Independent review and external novelty pending.

## Theorem

Let G be the random bipartite simple graph with parts of sizes m and l, each cross edge present independently with fixed probability p in (0,1). Assume m,l tend to infinity with their ratio bounded above and below by positive constants. For the stationary first-hit versus projected arc-trace Kemeny gap Delta defined in the dossier, on the event of connectivity and minimum degree at least three,

    (ml)^2 Delta -> 2(1-p)^3/p^4 in probability.               (1)

The event has probability tending to one, so one may define Delta=0 on the exceptional graphs. For balanced parts l=m and n=2m this says n^4 Delta -> 32(1-p)^3/p^4. In particular at p=1/2, m^4 Delta -> 4.

This proves sharpness of the triangle-free irregular near-Ramanujan bound O(n/D^5), complementing the dense nonbipartite triangle theorem. The proof uses a cubic fluctuation statistic rather than merely the number of four-cycles; cancellation of degree fluctuations is essential.

## Normalization and reduction to four-cycles

Throughout put M=max(m,l); thus m,l are comparable to M. Let B be the m-by-l biadjacency matrix, W=B-p11^T, and sigma^2=p(1-p). Let d_i and e_j be the left and right degrees, d0=pl, e0=pm, and E=sum_i d_i=sum_j e_j. Write D_d=diag(d_i), D_e=diag(e_j), X=D_d^{-1/2} B D_e^{-1/2}. Denote by C the operation that takes a rectangular matrix, restricts it to the present edges, and concatenates its separately row-centered and column-centered edge values. Its squared output norm is the sum over both orientations of the edges.

By Hoeffding and a union bound, uniformly all degree deviations from their means are O(sqrt(M log M)) with probability tending to one. Also ||W||=O(sqrt(M)) with probability tending to one, by the rectangular version of the net argument: for fixed unit vectors x,y, the sum x^T W y consists of independent centered terms with total squared ranges 1; take 1/4-nets of the two unit spheres, cardinalities at most 9^m and 9^l, and use ||W||<=2 max_net |x^T W y|. Work on this high-probability event with uniform constants.

The normalized adjacency has off-diagonal blocks X,X^T. Since X is a rank-one matrix plus a perturbation of norm O(M^{-1/2}), its singular values after the largest are O(M^{-1/2}). The largest singular value is 1, with unit left and right vectors u_i=sqrt(d_i/E), v_j=sqrt(e_j/E); the singular value bound follows either by min-max or by Cauchy-Schwarz for normalized incidence. Connectivity follows from the absence of a second singular value 1 (every additional connected component supplies one). The minimum degree tends to infinity and a four-cycle occurs with high probability by testing disjoint 2-by-2 blocks. Thus girth exactly four, D is comparable to M, and the previous theorem gives

    Delta = ||-C(q)+rank corrections||^2 + O(M^{-9/2}),       (2)

where, on an edge ij, with c_ij=(1-1/d_i-1/e_j)^{-1},

    q_ij = c_ij/(d_i e_j) *
        sum_{k!=j, a!=i} B_ik B_ak B_aj / [(e_k-1)(d_a-1)].

The rank corrections are separately centered values of c_ij*(1/d_i-1/e_j+1)/(2E) and the analogous opposite orientation. Their total norm is O(M^{-5/2} sqrt(log M)): within either star, the degree reciprocal and conductance vary by at most O(M^{-3/2} sqrt(log M)), and 2E is comparable to M^2. The previous O(M^{-4}) upper bound and (2) now permit discarding the rank corrections with o(M^{-4}) error.

## Cubic fluctuation approximation

We show that, in Euclidean incidence norm,

    C(q) = (d0 e0)^{-2} C(Q) + O(M^{-5/2} sqrt(log M)),      (3)

where Q is the centered-entry nondegenerate cubic statistic

    Q_ij = sum_{k!=j, a!=i} W_ik W_ak W_aj.

For the proof first include all k,a in the weighted B sum. Before multiplication by c_ij/sqrt(d_i e_j), the resulting normalized matrix is X F X^T G X with F=diag(e_j/(e_j-1)) and G=diag(d_i/(d_i-1)). Each differs from a constant multiple of the identity by operator norm O(M^{-3/2} sqrt(log M)), since the degree deviations are O(sqrt(M log M)). Further ||X||=1 and ||X||_F=O(1) from its explicit entries. Therefore the difference of this product from alpha X X^T X in Frobenius norm is O(M^{-3/2} sqrt(log M)), where alpha=(e0/(e0-1))*(d0/(d0-1))=1+O(1/M). After the exterior degree normalization its incidence norm is O(M^{-5/2} sqrt(log M)); restriction and either centering are contractions.

To remove the included backtracks, subtract the k=j contribution

    [sum_a B_aj/(d_a-1)]/(e_j-1)

and the a=i contribution

    [sum_k B_ik/(e_k-1)]/(d_i-1),

then add their overlap 1/[(e_j-1)(d_i-1)]. These identities hold on edges because the entries of B are 0 or 1. The first contribution equals 1/(d0-1)+O(M^{-3/2} sqrt(log M)) uniformly and the second equals 1/(e0-1) plus the same error. Multiplication by c_ij/(d_i e_j) thus makes them constant on edges up to O(M^{-7/2} sqrt(log M)) entrywise. The overlap contributes O(M^{-4}) entrywise. Centering kills constants, so their combined centered norm is O(M^{-5/2} sqrt(log M)).

Write X=uv^T+Y, where Yv=0, Y^T u=0, ||Y||=O(M^{-1/2}). Then X X^T X=uv^T+Y Y^T Y. The contribution from uv^T after the exterior normalization is alpha c_ij/E, whose centered norm is again O(M^{-5/2} sqrt(log M)). Indeed the conductance varies by O(M^{-3/2} sqrt(log M)) from the constant 1/(1-1/d0-1/e0), and E is comparable to M^2.

Put Z0=D_d^{-1/2} W D_e^{-1/2} and Z1=W/sqrt(d0 e0). The difference Y-Z0 has rank at most two and norm O(M^{-1/2}), since Y and Z0 each have that norm. Telescoping three factors shows Y Y^T Y-Z0 Z0^T Z0 has Frobenius norm O(M^{-3/2}): each term has rank at most two and operator norm O(M^{-3/2}). The degree estimate gives ||Z0-Z1||=O(M^{-1} sqrt(log M)); a second telescoping gives Frobenius norm O(M^{-3/2} sqrt(log M)) for Z0 Z0^T Z0-Z1 Z1^T Z1, because the operator norm of each term is O(M^{-2} sqrt(log M)) and its rank is at most M. After exterior division by sqrt(d_i e_j), these errors are O(M^{-5/2} sqrt(log M)). Also ||Y Y^T Y||_F=O(M^{-1}), so replacing alpha c_ij/sqrt(d_i e_j) by 1/sqrt(d0 e0), with relative error O(sqrt(log M/M)), costs the same. We have reduced the centered q to (d0 e0)^{-2} C(W W^T W).

Finally,

    (W W^T W)_ij = Q_ij +
       W_ij [sum_k W_ik^2 + sum_a W_aj^2 - W_ij^2].

On a present edge W_ij=1-p. Since the squares of centered Bernoulli entries are affine functions of the entries, the bracket is (l+m)sigma^2-(1-p)^2+O(sqrt(M log M)) uniformly. The leading part is constant on edges; the centered remainder has Frobenius norm O(M^{3/2} sqrt(log M)). Division by (d0 e0)^2, comparable to M^4, proves (3).

## Exact mean and concentration of the cubic statistic

Let T=sum_{ij} B_ij Q_ij^2, over left-right orientations only. For each fixed i,j the individual three-factor monomials in Q have distinct edges, and two different pairs (k,a) give different edge sets. By independence and centering, the monomials are orthogonal in expectation. They are also independent of B_ij. Hence

    E Q_ij^2 = (m-1)(l-1)sigma^6,
    E T = p ml (m-1)(l-1) sigma^6.                          (4)

We prove Var T=O(M^7), which is enough since (E T)^2 has order M^8. Expand T as a sum of products of two nondegenerate 3-edge paths between i,j, multiplying each by p or by W_ij (expand B_ij=p+W_ij). Each term is a monomial of degree six or seven with bounded coefficient and a connected underlying bipartite graph. Two terms can have nonzero covariance only if they share an edge and every edge variable in their union occurs at least twice: if they share no edge they are independent; if an edge occurs once, the product expectation and the product of individual expectations are both zero. The union is connected. If both terms have degree six, it has at most six distinct edges and hence at most seven vertices. If at least one has degree seven, its graph contains a cycle (the nondegenerate three-edge path closed by ij). The union has at most seven distinct edges and contains a cycle, so again at most seven vertices. For each of the finitely many equality patterns among the vertex slots, there are O(M^7) labelings. Boundedness of every covariance proves the variance estimate. Thus T/(ml)^2 tends in probability to p sigma^6.

Centering on the two stars subtracts losses

    Z_L=sum_i (sum_j B_ij Q_ij)^2/d_i,
    Z_R=sum_j (sum_i B_ij Q_ij)^2/e_j.

For fixed i, condition on row i. The numerator before squaring can be written

    sum_{a!=i} sum_{k<j} (B_ij W_ik+B_ik W_ij) W_ak W_aj.

For each a the products indexed by unordered pairs k,j are mutually orthogonal in expectation, because the centered variables in row a are independent. Distinct a give independent mean-zero sums. The conditional second moment is O(m l^2)=O(M^3). On the event all degrees are at least c M, the expectation of the restricted loss Z_L is therefore O(M^3). Markov's inequality gives Z_L=o_p(M^4); symmetry gives Z_R=o_p(M^4). Since ||C(Q)||^2=2T-Z_L-Z_R,

    ||C(Q)||^2/(ml)^2 -> 2p sigma^6.

Combining this with (3), the norm scales O_p(M^{-2}) for C(q), and (2), we obtain

    (ml)^2 Delta -> 2p sigma^6 / p^8 = 2(1-p)^3/p^4.

This proves (1).

## Evidence and status

- [Exact replay](../sims/nb_bipartite_random2.py) checks the cubic degeneration identity on every 2x2, 2x3 and 3x3 matrix at three rational densities, verifies the expectation formula exactly and checks the weighted four-cycle inclusion-exclusion on all 209 min-degree-three labeled 4x4 matrices. The optional fixed-seed numerical diagnostic uses the exact weighted Laplacian definition of the upper attenuation norm V and illustrates convergence of m^4 V to 4 at p=1/2, with no simulation-based inference. See [output](bipartite-random-agent2-output.txt).
- [Lean core](../sims/NBBipartiteRandom2.lean) checks seven rational and integer statements (rectangular sum decomposition, cubic repeated-endpoint terms, Bernoulli mean/variance, covariance vertex arithmetic, limit constant). [Output](bipartite-random-lean-output.txt). The matrix concentration, combinatorial pattern count, and asymptotic arguments remain human proofs.
- Independent review and scoped external novelty pending. No new original solved count or Q3 priority clearance. The theorem covers comparable bipartite part sizes; no claim is made for sparse densities or arbitrarily unbalanced parts.
