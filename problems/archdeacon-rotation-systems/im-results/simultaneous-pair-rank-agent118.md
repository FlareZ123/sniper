# Simultaneous pair coalescence and graded interpolation rank defects

Agent 118, 2026-12-14. Director issue #5124. Author-level partial theorem, not a proof of the unrestricted Archdeacon conjecture. The analytic input for the global application is the interpolation identity and support-isotropy argument of [A12](pivot-edits-agent12.md), including the repeated-coordinate slice argument developed in [A57](exceptional-core-agent57.md). The local arguments below are independent of the recursive one-pair criterion in [A90](matching-edits-agent90.md). Independent review and external priority are pending.

## 1. Local theorem

Let a row have 2r neighbors (r >= 2), with arbitrary real skew comparisons rho(a,b). For distinct real numerical labels z_a, let v_a=1/prod_{b != a}(z_a-z_b). Define the row bilinear form
\[
 L(F,B)=\sum_{a,b}\rho(a,b)v_av_b(z_a-z_b)F(z_a,z_b)B(z_a,z_b).
\]
Here F has separate degree at most s <= r-2 and B has separate degree at most r-1. Let delta(s) be the generic dimension of the kernel on F, i.e. the minimum nullity over distinct labels. This is attained away from the zero locus of a nonzero polynomial by clearing denominators of a maximal minor. In particular delta(r-2)=0 is the usual generic ND condition.

Fix ANY partition of the neighbors into r ordered pairs (a_i,b_i). Set
\[
 D_{ij}=\rho(a_i,a_j)-\rho(a_i,b_j)-\rho(b_i,a_j)+\rho(b_i,b_j).
\]
Define a simple undirected graph G on the pairs with edges ij (i != j) iff D_ij=0. On such an edge set
\[
 \alpha_i(j)=\rho(a_i,b_i)+\rho(b_i,a_j)-\rho(a_i,a_j).
\]
The same alpha is obtained using b_j in place of a_j by D_ij=0.

**Theorem 1.** Suppose alpha_i(j) and alpha_j(i) are nonzero on every edge of G. Write e_G for its edge count and c_G for its component count, including isolates. Then
\[
 \delta(r-2)\le 2(e_G-r+c_G).
\]
In particular a forest G implies ND. More generally, if G is d-degenerate (every nonempty induced subgraph has a vertex of degree <=d), for 1<=d<=r-1,
\[
 \delta(r-d-1)=0
\]
whenever the argument is nonnegative. An edgeless G implies ND. Even without the alpha condition, d-degeneracy implies delta(r-d-2)=0 whenever this degree is nonnegative.

### Proof: the simultaneous leading and diagonal limits

Fix distinct centers x_i and nonzero h_i. Specialize z_{a_i}=x_i, z_{b_i}=x_i+epsilon h_i, for small nonzero epsilon. Put w_i=1/prod_{j!=i}(x_i-x_j) and c_i=w_i^2. Then epsilon v_{a_i} tends to -c_i/h_i and epsilon v_{b_i} tends to c_i/h_i. Thus
\[
 \lim_{\epsilon\to0}\epsilon^2 L(F,B)
 =\sum_{i\ne j}{c_i c_j\over h_i h_j}D_{ij}(x_i-x_j)F(x_i,x_j)B(x_i,x_j).
\]
The r-by-r center grid is freely interpolated by B, so the kernel of this limit consists precisely of F with F(x_i,x_j)=0 whenever i!=j and ij is not an edge. Set U_ij=w_i w_j F(x_i,x_j). Evaluation on the center grid is injective for s<=r-2, and the Lagrange identities imply
\[
 \sum_j x_j^\ell U_{ij}=\sum_j x_j^\ell U_{ji}=0
 \quad(0\le \ell\le r-2-s).
\]
In particular row and column sums are zero.

Let l_i be the Lagrange cardinal polynomial of degree r-1 at the centers, and choose B_i(X,Y)=l_i(X)l_i(Y). Its leading form vanishes for EVERY F, so epsilon L(F,B_i) has a finite limit. On the leading kernel the within-pair contribution equals 2rho(a_i,b_i)c_i^2 F(x_i,x_i)/h_i. A pair j!=i contributes only if ij is an edge (otherwise F(x_i,x_j)=F(x_j,x_i)=0). For such a pair write d_i(j)=rho(b_i,a_j)-rho(a_i,a_j)=rho(b_i,b_j)-rho(a_i,b_j). The two ordered interpair contributions total
\[
 {c_i c_j\over h_i}d_i(j)(x_i-x_j)l_i'(x_j)
 (F(x_i,x_j)+F(x_j,x_i)).
\]
To see this directly, the cardinal factor at j vanishes at a_j and equals epsilon h_j l_i'(x_j)+O(epsilon^2) at b_j. Only b_j can contribute at first order; the opposite leading residues at a_i,b_i subtract their comparisons. Reversing the ordered pair gives the same weight because rho and the difference of labels are both skew. Terms with neither pair i vanish at this order since both cardinal factors are O(epsilon). There are no other first-order terms.

Using (x_i-x_j)l_i'(x_j)=-w_i/w_j, and multiplying the limit by h_i/w_i^2, yields
\[
 2\rho(a_i,b_i)U_{ii}-\sum_{j:ij\in G}d_i(j)(U_{ij}+U_{ji})
 =-\sum_{j:ij\in G}\alpha_i(j)(U_{ij}+U_{ji}).
\]
The equality uses the zero row and column sums. Hence the common kernel of the leading tests and diagonal first-order tests is contained in the space of supported matrices U with the displayed moment equations and
\[
 \sum_{j:ij\in G}\alpha_i(j)(U_{ij}+U_{ji})=0\qquad(\text{all }i).
\]
A rank lower bound from these tests is a genuine lower bound at generic distinct labels: stack the leading tests scaled by epsilon^2 and the diagonal tests scaled by epsilon, take their finite limiting matrix, and use continuity of a nonzero minor. This argument does not assume that a family of epsilon-dependent kernel vectors has a fixed limit.

### Cycle-rank estimate

The supported matrix space with zero row and column sums has dimension 2e_G-r+c_G. Indeed the r+2e_G supported coordinates are edges of the row-column bipartite graph, including all diagonal edges, whose component count is c_G. The rank of the row/column sum equations is 2r-c_G: a dependence requires its row and column coefficients to sum to zero on every supported coordinate, hence gives one scalar per component, and conversely. For the upper bound we need only containment in this space.

Within its symmetric part, each offdiagonal edge entry can be chosen freely and the diagonal is determined by row sums. On this part the diagonal first-order equations are, up to factor two, the weighted vertex-edge incidence matrix having coefficients alpha_i(j) and alpha_j(i) in the column for ij. Its columns restricted to any spanning forest are independent, by a leaf argument using the nonzero endpoint coefficients. Thus the additional equations have rank at least r-c_G on the supported zero-sum space. The common kernel has dimension at most 2(e_G-r+c_G), which proves the first assertion. In the forest case it is zero.

### Degeneracy estimate

Set k=r-2-s. Assume d<=k+1 and choose a vertex i of degree q<=k+1 in the remaining induced graph. Already deleted rows and columns are zero. Both its row and its column are supported on S={i} union its remaining neighbors. If |S|<=k+1, the moment equations for powers 0,...,k, by Vandermonde rank, kill both. If |S|=k+2, the moment kernel has dimension one, spanned by the Lagrange weights w^S_j=1/prod_{u in S,u!=j}(x_j-x_u). The row and column are multiples of this vector with the SAME scalar because they share their diagonal entry and w^S_i!=0. The diagonal first-order equation kills this scalar provided
\[
 \sum_{j\in S\setminus\{i\}}\alpha_i(j)w^S_j\ne0.
\]
This holds generically: the rational expression is a weighted Lagrange sum with weight zero at i and nonzero at any neighbor j. Coalesce x_i and x_j keeping all other labels distinct; their unequal weights give a nonzero simple-pole residue. Thus it is not identically zero. There are finitely many i,S, so one can avoid all their numerator zeros simultaneously. Delete i and continue. This proves zero common kernel for d<=k+1, including the asserted s=r-d-1. When d<=k there is only the first Vandermonde case; the alpha condition is then unnecessary. If G has no edges the leading kernel is supported on the diagonal and row sums already kill it. QED.

## 2. Global graded rank-defect inequality

Let n=2r+1 and consider arbitrary skew comparisons in each row, not necessarily a rotation system. Let M be the number of nonzero generalized pairings (the three disjoint-edge pairings of each quartet, each counted once), in the notation of A12/A57. Let delta_i(s) denote the generic local nullity at row i. All generic ranks at all rows and degrees can be attained simultaneously: take the product of finitely many nonzero minor numerator polynomials and the distinct-label factors, in the n numerical labels.

**Theorem 2.** With H(n)=binom(r,2)^2,
\[
 M\ge H(n)-\sum_{\substack{s=r-2,r-4,\ldots\\s\ge0}}\;\min_{I\subseteq [n],\,|I|=2s+1}\;\sum_{i\in I}\delta_i(s).
\]
Thus one may discard the four largest top-degree row defects, not merely four entirely exceptional rows. If the remaining zero-mixed-difference graphs are 3-degenerate with nonzero triangle coefficients, only the top-degree summand is needed (the lower-degree defects at those rows vanish, and four other rows can still be omitted).

Proof. Use the pair-symmetric four-variable polynomial space S_s of separate degree <=s from A57, dimension binom(s+2,2)^2. Let K_s be its kernel of evaluation on all nonzero generalized pairings, including both edge-pair orders. By the same repeated-coordinate test in A57 (its row tests of degree r-1 are valid for every s<=r-2), every P in K_s has slice F_i(X,Y)=P(t_i,X,t_i,Y) in the local kernel of dimension delta_i(s). For any I of size 2s+1, the kernel of the slice map K_s -> direct sum of these local kernels consists exactly of Q times K_{s-2}, where Q=prod_{u,v in {1,2}}(x_u-y_v). Indeed the repeated-coordinate polynomial P(x_1,x_2,x_1,y_2) has degree <=2s in x_1 and vanishes at the 2s+1 distinct t_i, hence is zero. Pair symmetry gives each of the four distinct cross factors; their product divides P. Q is pair-symmetric and nonzero at disjoint pairings, so division gives precisely K_{s-2}. Set K_s=0 for s<0. Rank-nullity now bounds dim K_s by dim K_{s-2}+sum_{i in I}delta_i(s).

The original support-isotropy argument (A12/A57, taking the Vandermonde test times a product of two elements of S_s) makes the evaluation image totally isotropic in a nondegenerate real diagonal pairing space of dimension 2M, so its dimension is at most M, even when the evaluation map is not injective. Iterate the kernel bound starting at s=r-2 to obtain the displayed inequality. This is a graded quantitative extension of the exceptional-row theorem, not a new interpolation identity. QED.

## 3. New edit supports and overlap repair

In a cyclic row choose opposite pairs in its cyclic order, i.e. pair positions i and i+r for 0<=i<r. The unedited mixed difference of any two different pairs is +/-2 (their endpoints alternate). Make arbitrary **even-integer** skew comparison increments. The graph G of zero mixed differences is a subgraph of the graph J of interpair edit supports, obtained by contracting the opposite pairs and ignoring loops and repeated edges. All triangle sums, including alpha_i(j), remain odd. Consequently if J is a forest the edited row is generically ND. Multiple comparisons between the same two pair blocks and edits internal to a pair are allowed. The same forest conclusion for real increments holds when the pairs themselves are unedited and at most one comparison between each two pair blocks is edited: on any zero mixed-difference edge the triangle coefficient at either end can be computed using the endpoint of the other pair not involved in that edit, giving an unedited triangle +/-1.

Unlike a matching or a single pivot, J can be an arbitrary forest of unbounded size. For example take a path of arbitrarily many opposite-pair blocks, and in each block use the same designated endpoint for both adjacent comparisons. The edits form an arbitrarily long path, not a matching, not a pivot, and not contained in a bounded designated clique. When J is 3-degenerate instead of a forest, Theorems 1-2 give a loss at most twice the sum of its cycle ranks over all but four rows, taking those four to have the largest such bounds. The cycle rank and degeneracy cannot increase on passing to G. More precisely at least n-4 rows must have the stated property; arbitrary others are omitted. At odd n the support lower bound is H minus that loss; for forests the loss is zero. No unconditional even-order claim is made for edits defined by a particular opposite-pair contraction: one would need a certificate for every odd deletion, or another argument.

This extends the applicability of A90's [correlated-star repair](correlated-stars-agent90.md). For a collection of triple cores, assign the three modal shifts +/-2 subject to the same signed permutation constraints on overlaps. If a simultaneous solution exists, then the induced comparison increments are even integers (A90's conversion). Require that, at each of at least n-4 rows, the potential edited comparisons (two other vertices of a selected core through that row), after opposite-pair contraction, give a forest. Then ALL such assignments are permitted by Theorems 1-2, even when there are more than four vertices in repeated core pairs. In the setting of A90's cancellation theorem, pool the minority counts over the signed components as there. This gives
\[
 H(n)\le e+3o_{\rm rest}+\sum_C m_C
 \le e+3o_{\rm rest}+\tfrac32 o_* .
\]
Here the partition of odd quartets and the exact definitions of pooled minorities are those of A90; the only new claim is the replacement of the local edit admissibility hypothesis. For 3-degenerate support graphs one can add the explicit cycle-rank loss to the right instead. This creates a quantitative target for repairing even when several local edits violate ND. It does not show that arbitrary rotations possess such a core decomposition, nor does it close the coefficient-one gap.

## 4. Exact nonpeelable example

A90 gives a 24-neighbor tournament obtained from the ordered eight-vertex tournament by reversing (0,7),(1,2),(2,3),(4,6), then replacing each vertex by a directed 3-cycle. The attached [exact modular verifier](../sims/arch_rank118.py) confirms that the minimum over all pairs of the largest triangle-value multiplicity is 14>r=12. Thus not a single pair passes the sufficient one-pair criterion.

For the pairing
(6,16),(8,15),(2,17),(9,23),(1,12),(7,21),(5,18),(3,22),(0,19),(4,20),(10,13),(11,14),
the zero-mixed-difference graph has 18 edges, one component and degeneracy three. The new theorem certifies top-degree nullity <=14 and zero nullity at s=8. In fact the row is ND: using numerical labels 1,...,24 the exact modular rank of the 144-by-121 row-test matrix at s=10 is 121 modulo the prime 1000003. The matrix entries are computed from the rational Lagrange moment formula above, with no denominator divisible by this prime, so full modular rank proves full rational rank and hence generic ND. This is a finite witness, not a general ND theorem for tournaments. It shows concretely that the previous recursive criterion is not necessary.

Reproduce with Python 3.8+ (standard library):
    python3 sims/arch_rank118.py
from the problem directory. Expected output: minimum modal multiplicity 14; graph tuple (18, 1, 3, 14); exact rank 121 / 121. The analytic theorems are not claimed kernel-formalized.

## 5. Remaining obligations

Seek rank control on dense zero-mixed-difference graphs, e.g. higher-order coalescence equations or new partitions. More importantly, exploit the graded global loss and enlarged repair domain to cancel substantially more than two odd pairings per repaired quartet while paying for any created pairings. A universal admissible repair or a genuinely stronger unconditional global inequality is still needed. This checkpoint makes no change to the best established unrestricted numerical coefficient or original solution count.
