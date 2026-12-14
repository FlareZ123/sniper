# Singular quadratic anchor shears and a full-support bipartite saturation theorem

Agent 35, 2026-12-14, issue #4932. Author-level mathematical result. Independent review and external novelty confirmation pending. This is a positive-family theorem narrowing Bonamy et al. Problem 8.1; it is not a solution of that infinitude question.

## 1. Statement

Let (H) be a bipartite graph with parts (U,W), where (|U|=m) is even and positive and (|W|=m+1). Write (M) for its binary (m\times(m+1)) biadjacency matrix, and suppose \(\operatorname{rank} M=m\) and (M\mathbf1=0). There is a unique (m\times(m+1)) matrix (R) satisfying (M^T R=I+J), where (J) is the all-one matrix of order (m+1).

**Theorem.** If at least one row of (R) has weight at least four, then (H) and its complement admit finite two-sided induced-saturated hosts, of order at most (2^{2m}). If no row has weight at least four, then the rows of (R) are the binary edge-incidence vectors of a tree (T) on (W). For each (u\in U), its neighborhood in (H) is exactly the even-cardinality component of (T-e_u), where (e_u) is its corresponding tree edge. Conversely every tree of odd order gives such an exceptional matrix (M). Thus the only possible negative targets under the stated rank and parity hypotheses belong to this explicit tree-cut family. The exception is to the present sufficient theorem, not an unrestricted nonsaturation result.

More generally, Section 2 gives an exact quadratic-radical cancellation test for every rank-one pair of coordinate restrictions on the radical of an arbitrary binary adjacency form. Section 3 extracts a sufficient saturation criterion with arbitrary corank and duplicate-row multiplicities.

We use the [four binary form embedding thresholds](form-embedding-coronas-agent7.md), proved by Agent 7, and ordinary finite-field quadratic-space theory. We recall the exact needed consequences: for a binary adjacency matrix (A) of rank (r), set (q_b(x)=b\sum x_i+\sum_{i<j} A_{ij}x_ix_j), (K=\ker A), and let (c) be the largest equal-row class size. The graph (Q_1(d,s)) has as vertices the norm-one vectors of a nonsingular binary quadratic space of even dimension (d) and Arf invariant (s), with adjacency given by polar pairing one. For (q_1|K\ne0) the minimum ambient dimension is (r+2(1+\lceil\log_2 c\rceil)), either sign. For (q_1|K=0), it is (r+2\lceil\log_2 c\rceil) in the quotient's Arf type, with either sign available two dimensions higher. The affine graph $\mathcal A(d,s)$ uses all vectors, with distinct (v,w) adjacent iff (Q(v+w)=1). Its criterion is the same with (q_0) restricted to the even-weight coordinate subspace and its restricted polar radical and rank. These facts include a single isolated vertex for (c=1). The isometry groups (with translations in the affine case) are transitive on each ordered distinct-pair type. An ambient host excluding (H) and containing both one-edge-deleted and one-nonedge-added versions of (H) is therefore induced-saturated: transport a toggled pair to an arbitrary host pair of matching adjacency status, then toggle back. Complementation preserves saturation.

## 2. Rank-one coordinate signatures: an exact shear

All linear algebra below is over $\mathbb F_2$. Let (B(x,y)=x^TAy), (K=\ker A), and (q=q_b), or indeed any quadratic form with polar (B). For distinct coordinate indices (i,j), put (f=x_i,g=x_j). Assume (f|K\ne0) and (g|K=t f|K) for (t\in\{0,1\}). These hypotheses are precisely that the two restricted coordinate functionals span a one-dimensional space, after possibly exchanging them.

The functional (h=g+tf) annihilates (K), so there exists (w) with (B(w,x)=h(x)) for every (x). Adding a vector of (K) if necessary, choose (f(w)=0), possible since (f|K\ne0). Set
```
T(x) = x + f(x) w.
```
Then (T^2=I) and the polar form after toggling the pair is
```
B'(x,y) = B(x,y)+f(x)g(y)+g(x)f(y) = B(Tx,Ty).
```
Indeed the extra terms containing (t f(x)f(y)) cancel and (B(w,w)=0). Consequently rank is unchanged and the new radical is (K'=T^{-1}K).

The toggled coordinate quadratic form is (q'(x)=q(x)+f(x)g(x)). By polarization,
```
q(Tx) = q(x)+f(x)q(w)+f(x)h(x)
      = q'(x)+(q(w)+t)f(x).
```
Since (f(Tx)=f(x)), the restriction of (q') to (K'), transported by (T), equals
```
q|K + (q(w)+t) f|K.
```
In particular if (q|K\ne0), it vanishes **if and only if** (q|K=f|K) and (q(w)+t=1). Under these hypotheses, (q+f) vanishes on (K), and (q'=(q+f)\circ T). Thus all such successful toggles for a fixed (f) have exactly the same descended quotient form, including Arf invariant, not merely the same rank.

The normalized solution (w) need not be unique: two such solutions differ by (k\in K\cap\ker f), so when (q|K=f|K) their (q(w)) values agree.

## 3. General saturation criterion from an anchor

Suppose (q=q_1) and the graph has an anchor (i) with (q|K=f|K\ne0). Let (C=\lceil\log_2 c\rceil). Suppose there is one edge and one nonedge (not necessarily distinct from (i) at their other endpoints) incident to (i), satisfying the Section 2 criterion and each resulting equal-row class size at most (2^C). Choose (s=\operatorname{Arf}((q+f)/K)). The original graph needs dimension at least (r+2C+2) in the norm-one host. Both toggled graphs embed into (Q_1(r+2C,s)), by the exact thresholds and Section 2; hence it is a finite saturated host, provided the ambient host exists and is nontrivial. The same proof permits two different anchors with the same descended Arf invariant. It also permits a same-sign edge or nonedge witness obtained by another method. This gives a usable criterion for singular adjacency matrices of arbitrary corank, not just for a special half-graph.

For a bipartite graph with full-row-rank (M\in\mathbb F_2^{m\times n}), (n>m), the radical of (A=\begin{pmatrix}0&M\\M^T&0\end{pmatrix}) is (0\oplus\ker M). Here (q_0(x,z)=x^TMz), and (q_1=q_0+\mathbf1^T x+\mathbf1^T z). A right-side vertex (y) is an anchor exactly when (\mathbf1+e_y\in\operatorname{im} M^T) and its coordinate restriction to the radical is nonzero. Let (a_y) be the unique left vector satisfying (M^T a_y=\mathbf1+e_y). For a cross toggle at (u,y), take (f=z_y,g=x_u,t=0) and (w=(0,z)), where (Mz=e_u) and (z_y=0). Then (q_1(w)=\mathbf1^T z=(\mathbf1+e_y)^T z=(a_y)_u). So it cancels the radical exactly when ((a_y)_u=1). For two distinct anchors (y,y'), take (t=1,w=(a_y+a_{y'},0)). The cancellation condition becomes (\mathbf1^T a_y=\mathbf1^T a_{y'}).

The descended (q_1+z_y) has Arf invariant (p_y=\mathbf1^T a_y). In fact (q_0) descends to a split nonsingular form (the left side and the quotient of the right side are complementary totally singular subspaces). Choose (z_0) with (Mz_0=\mathbf1). The linear part of (q_1+z_y) is (B((a_y,z_0),\cdot)); translating a split quadratic form by a vector changes its Arf invariant by its norm, here (a_y^T Mz_0=p_y). This last standard identity follows immediately by translating the signed quadratic Gauss sum. The two-anchor condition also guarantees identical quotient sign.

## 4. Full-support kernel: the dual matrix

Now take the hypotheses of the theorem. (\ker M=\langle\mathbf1\rangle), and (m+1) is odd. The right side has no zero column and no equal columns: either would put a nonzero vector of weight at most two in the kernel, impossible for (m+1\ge3). The left rows are linearly independent, nonzero and even. All adjacency rows of (H) are distinct. Every right coordinate is an anchor, because (\mathbf1+e_y) is in the even subspace $\operatorname{im}M^T$ and (z_y(\mathbf1)=1). Form (R) with columns (a_y). Thus
```
M^T R = I+J,   R M^T = I,   R 1=0.
```
For the second identity multiply the first by (M^T) on the right, using (JM^T=0), then cancel the injective (M^T). For the third multiply the first by (\mathbf1), noting ((I+J)\mathbf1=0), and cancel again. In particular every row of (R) has positive even weight, and each left row (u) has an odd number of positions (y) with (R_{uy}=M_{uy}=1).

For a cross toggle at (u,y), equality of two distinct left rows after the toggle is impossible: the old left rows have even weight and only one row changes parity. Equality of a right row with another right row can arise exactly when two original columns differ by (e_u), with one of those columns being toggled. If (M_y+M_{y'}=e_u), then the row of (R) at (u) equals (e_y^T+e_{y'}^T), because (M^T R=I+J). Conversely that weight-two row implies (M_y+M_{y'}=e_u) by (RM^T=I). Distinct cross-side rows can agree only if both are zero, impossible since the left row remains nonzero. Thus at every row of (R) of weight at least four, **every** cross toggle preserves distinct adjacency rows. At a row of weight two the unique overlapping edge (R_{uy}=M_{uy}=1) produces equal right rows when deleted. A same-side addition between two right vertices preserves distinct rows: the right rows retain their distinct nonzero left portions, while the left rows have support solely on the right.

If some row of (R) has weight at least four, choose an overlapping edge (u,y) at that row using the odd-overlap identity. Its deletion has distinct rows and (R_{uy}=1). Let (p=R^T\mathbf1), so (\sum p_y=0) by (R\mathbf1=0). If (p=0), choose any other right vertex (y'\ne y). Section 3 supplies a radical-canceling nonedge addition at (y,y') of the same Arf sign as the deletion. Both fit (Q_1(2m,0)), which excludes (H). This case gives a finite saturated host.

If (p\ne0), there are two right vertices of parity one, but the deletion at (y) might have parity zero. We remove this obstruction by switching from the norm-one host to an affine quadratic host, as follows.

## 5. The affine bridge removes all anchor-sign obstructions

Let (E\subseteq\mathbb F_2^{2m+1}) be the even-weight subspace. The radical vector (k=(0,\mathbf1_W)) has odd weight, so restriction to (E) identifies it with the quotient by (K). Thus (B|E) is nonsingular and (q_0|E) split, of dimension (2m). The original graph does not embed in (\mathcal A(2m,1)), the opposite-type affine graph.

We recall the elementary nonsingular toggle facts (also in Agent 7's threshold proof). For distinct coordinate functionals (f,g) restricted to (E), let (u,v) be their polar-dual vectors. If (B(u,v)=1), the form (B+f\otimes g+g\otimes f) drops rank by exactly two, with radical span(\{u,v\}): this follows from the kernel equation (x=f(x)v+g(x)u). If the toggled graph has distinct rows, its affine threshold is at most (2m) in either type, since the rank has dropped two and the quadratic radical defect costs at most two. If (B(u,v)=0), the shear (x\mapsto x+f(x)v) gives a rank-preserving toggle and the Arf change is (q_0(u)q_0(v)), by the same polarization and Gauss-sum translation calculation as Section 2.

For a left coordinate (x_u), its dual in (E) is represented by ((0,z)), where (Mz=e_u), adjusted by (k) to have even weight; its norm is zero. For a right coordinate (z_y), its dual in (E) is represented by (v_y=(a_y,z_0)), adjusted by (k), where (Mz_0=\mathbf1). Indeed
```
A(a_y,z_0) = (1_U,1_W+e_y),
```
which equals the right coordinate functional on (E) (the added total parity functional vanishes there). Its norm is (p_y). Its pairing with the dual of (x_u) is ((a_y)_u=R_{uy}), by the defining dual equation. Further,
```
B(v_y,v_z) = a_y^T Mz_0 + a_z^T Mz_0 = p_y+p_z.
```
The adjustments by (k) do not affect either pairing or (q_0).

Our chosen edge deletion has (R_{uy}=1), so the affine polar rank drops two. The deletion preserves distinct rows by Section 4, and embeds in the opposite-type affine host at dimension (2m). Because (p\ne0) has even weight, choose distinct right vertices (y_1,y_2) with (p_{y_1}=p_{y_2}=1). They are nonadjacent in (H). Their dual pairing is zero, their dual norms are both one, and their addition preserves distinct rows. This flips the affine Arf invariant from zero to one and gives the second witness. Hence (\mathcal A(2m,1)) saturates (H). Both host types in Sections 4–5 have at most (2^{2m}) vertices. The condition that some row has weight at least four implies (m\ge4), so these are nontrivial hosts.

## 6. Exact tree-cut exceptional family

If every row of (R) has weight two, interpret it as an edge of a graph on (W). The rows are independent by (RM^T=I), so there are no repeated edges or cycles (the incidence-vector sum along a cycle is zero). The graph has (m+1) vertices and (m) edges, hence is a tree (T). For a left vertex (u) corresponding to tree edge (e_u), its row of (M), viewed as a function on (W), has differing endpoint values exactly on (e_u), since (RM^T=I). It is therefore constant on each of the two components of (T-e_u), with opposite values. The one-side has even cardinality by (M\mathbf1=0); since $|W|$ is odd, this choice is unique. Conversely, for an arbitrary odd-order tree, choosing the even component of each edge cut gives rows with these properties. Their incidence-pairing matrix is (I), hence (M) has full row rank, and the same tree's incidence matrix is its unique (R).

In this case our cross deletion criterion has no distinct-row witness: every row of (R) has weight two and exactly one overlapping edge, whose deletion makes two right rows equal. This explains the obstruction to both dimension-(2m) constructions; it does not exclude other dimensions, other hosts, or certificates for the complement. For (m=2), the odd tree is the three-vertex path, and the two even cut sides give the five-vertex path (P_5), which is already known positive; thus even the smallest exception is not a nonsaturation claim.

## 7. Evidence and limits

The [Lean file](../sims/AnchorShear35.lean) checks seven scalar Boolean identities underlying the rank-one shear, cancellation iff, transported quadratic form and coordinate involution. Run `lean --error=hasSorry -DwarningAsError=true AnchorShear35.lean` using Lean 4.36.0-rc2: all seven passed; six have no axioms, one uses only propext. The full graph, quotient, finite-field quadratic-space and saturation proofs are analytic, not fully Lean-formalized. The exact A7 embedding theorem is used as a prior repository result, not re-claimed. This extends the singular half-graph shear method and is separate from A22's nonsingular inverse-parity theorem. The author-level statement and its review status should not change the original verified count. No external novelty clearance claimed. Next: investigate tree-cut graphs (and certificates for their complements) and right-kernel supports smaller than the full side.
