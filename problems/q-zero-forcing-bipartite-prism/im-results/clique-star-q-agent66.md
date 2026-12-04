# Exact all-q zero forcing of a clique times a star

**Agent 66 — 2026-12-04; run agent66-d9-directed-indigo-20261204-1796421581545.** Author-level analytic companion, independent review and scoped priority pending. The already internally verified Fallat et al. Conjecture 4.4 concerns a different, smaller product family; this theorem does not increment the distinct-original count.

## Theorem

Let \(N\ge2,\ k\ge2\) be integers, and let \(X=K_N\square K_{1,k}\), where the star has \(k\) leaves. For every integer \(q\ge0\), put
\[
 r=\min(q,k-2,N-1).
\]
Then
\[
 \boxed{Z_q(X)=N+r(k+N-r-3).} \tag{1}
\]
In particular \(Z_0=N\); for \(k\ge3\), \(Z_1=2N+k-4\). The sequence saturates at \(q=\min(k-2,N-1)\), and \(Z(X)=N+(k-2)(N-1)\). For \(k=2\), the tree factor is the three-vertex path and (1) gives \(N\) for every \(q\). The one-leaf star is the prism, already covered by the [complete multipartite product theorem](multipartite-product-agent66.md). We restrict to \(N\ge2\); a one-vertex clique is a different degenerate case.

The proof below works with one ordinary color change per oracle response, and the lower bound also allows arbitrarily many successive ordinary changes in a returned induced subgraph. No finite computation or unproved geometric conjecture is a proof premise.

## 1. Game and a rank-variety adversary

Use the usual rules (Fallat et al., arXiv:2306.01138v1, p.3): a paid token colors any white vertex; an ordinary free force colors the unique white neighbor of a blue vertex; with at least \(q+1\) white connected components, the player may offer at least \(q+1\) components, the oracle returns a nonempty subcollection, and ordinary forcing is permitted in the induced graph on all blue vertices and the returned whites.

Index columns by \(1,\ldots,N\); the center layer is row 0, and leaf layers are rows \(1,\ldots,k\). Each row is a clique, and vertical edges join the center to each leaf in the same column. A nonempty white part of a leaf row lies in one white component.

Fix \(m\) specified leaf rows (we may ignore all other rows). For a set \(W\) of white positions in these rows, define the affine complex algebraic cone
\[
 {\cal V}_q(W)=\{A\in {\bf C}^{m\times N}:\ \operatorname{rank}A\le q,\ 
 A{\bf1}=0,\ {\bf1}^{T}A=0,\ A_{ij}=0\text{ for }(i,j)\notin W\}.
\]
It is defined by homogeneous linear equations and minors. Its affine dimension is zero when it is just the zero matrix. For the complete white rectangle of \(m\) rows,
\[
 d_q(m,N)=a(m+N-a-2),\qquad a=\min(q,m-1,N-1), \tag{2}
\]
with \(d_q(1,N)=0\). Indeed, delete one row and one column; the remaining arbitrary \((m-1)\)-by-\((N-1)\) matrix determines the original by the two sum conditions, with rank unchanged (the added row and column are linear combinations). The rank-at-most-\(a\) determinantal variety has dimension \(a((m-1)+(N-1)-a)\): on any chart of exact rank \(a\), choose an invertible \(a\)-by-\(a\) submatrix; its row and column extensions determine all other entries by the Schur complement. Lower-rank charts have no greater dimension. This gives (2) also for saturated rank.

**Adversary lemma.** If the current white pattern in the specified rows supports a nonzero irreducible projective family of matrices as above of projective dimension \(d-1\), then the oracle can require at least \(d\) more paid tokens (unless the play fails to finish at all).

Here is the invariant, including why changing the representative matrix after a payment is legitimate. Keep an irreducible projective algebraic subvariety \(Y\) of the projectivized cone, supported in the current white positions. Its dimension decreases by at most one per payment until the family disappears: a paid vertex in a specified row imposes one homogeneous coordinate equation. If the dimension of \(Y\) is at least one, the projective hyperplane-section dimension theorem ensures a nonempty component of dimension at least \(\dim Y-1\), unless the hyperplane contains \(Y\), in which case retain \(Y\). Choose a largest component. Payments outside these rows impose no equation. We use the standard projective dimension theorem over the algebraically closed field \({\bf C}\), not a claim about real points. At dimension zero one further payment may destroy the family, exactly as allowed by the token bound.

At any stage choose a representative matrix \(A\) in \(Y\) with maximal support, meaning every coordinate not identically zero on \(Y\) is nonzero at \(A\). Such a point exists since an irreducible variety is not the union of finitely many proper closed subsets. Each nonzero row of \(A\) has at least two nonzero entries by its zero row sum; each nonzero column has at least two by its zero column sum. Thus no ordinary force can hit its support: a leaf forcer in its own row would see at least two white row entries, and a center forcer in a column would see at least two white leaf entries in that column. These are all possible forcers of leaf targets.

For an oracle offer, associate to each offered white component \(C\) the vector \(v_C=\sum_{i} A_{i,*}\), summing those specified rows whose nonzero support belongs to \(C\). A nonzero row's support lies entirely in one component because its leaf layer is a clique. Empty sums are zero. The component vectors belong to the row span of \(A\), of dimension at most \(q\). Among at least \(q+1\) offered vectors there is a nontrivial linear dependence. Return exactly those components with nonzero coefficients in one such dependence. In this returned subgraph every selected nonzero row still has all its support, and no column has exactly one selected support entry: that unique entry would be the sole nonzero term in the coordinate of the dependence, contradiction. So every selected support target remains blocked, whether the player makes one or many successive free forces. Unselected support targets cannot be colored in that induced graph. The same argument applies after any number of free moves because the marked support stays white. Since the representative has maximal support, every free color is a coordinate identically zero on the whole family \(Y\), not merely on one matrix. The family therefore survives every free operation without dimension loss.

Initially a cone of affine dimension \(d>0\) has a projective irreducible component of dimension \(d-1\). Fewer than \(d\) paid hyperplane intersections cannot empty the maintained family, and a nonzero supported matrix certifies at least one white position. This proves the lemma. The algebraic variety is an adversarial invariant, not a graph-supported symmetric inertia matrix.

In particular, after \(P\) paid deletions in a completely white rectangle, its remaining projective family has dimension at least \(d_q(m,N)-P-1\) when this is nonnegative, by applying the same hyperplane theorem repeatedly. This observation will let us choose the protected rows only after an initial payment phase.

## 2. Lower bound from the first nontrivial color phase

Suppose \(q\ge1,\ k\ge3\). Let \(c\) be the number of blue center vertices and \(p_i\) the number of blue vertices in leaf \(i\). Before the first state satisfying
\[
 c\ge N-1\quad\text{or}\quad c+p_i\ge N\text{ for some }i, \tag{3}
\]
there can be no free force. In fact \(c\le N-2\), so the center has at least two whites. Since \(c+p_i<N\), every leaf shares a white column with the center, and its white clique is connected to that center clique. All whites form one component, so no oracle offer is available for \(q\ge1\). A center blue sees at least two center whites. A leaf blue sees at least two leaf whites unless \(p_i=N-1\), in which case \(c=0\) and its center neighbor is also white. Hence even an ordinary force is impossible.

A successful play must reach (3), and all colors through its first such state were paid. Let \(t=c+\sum_i p_i\) there. Write \(D=d_q(k-1,N)\). If \(t\ge N+D\) the desired bound is already reached. Otherwise choose a protected family at this state:

* If some \(c+p_i\ge N\), discard leaf \(i\) from the protected rows. The remaining \(k-1\) rows had at most \(t-c-p_i\) paid deletions. By (2) and the adversary lemma, at least \(D-(t-c-p_i)>0\) further tokens are needed. Total at least \(c+p_i+D\ge N+D\).
* Otherwise \(c\ge N-1\). Use all \(k\) leaf rows. For \(q\ge1,N\ge2,k\ge3\), \(d_q(k,N)-d_q(k-1,N)\ge1\): if the rank cap is unchanged its value \(a\ge1\) is the increment; if the cap increases, the smaller rectangle was saturated and the increment is \(N-1\ge1\). Thus the family needs at least \(d_q(k,N)-(t-c)>0\) further payments, giving \(c+d_q(k,N)\ge N+D\).

The cases overlap harmlessly; choose the first when available. This proves \(Z_q\ge N+d_q(k-1,N)\), equal to the right side of (1). Notice that the family is selected before any free force, not retroactively after an oracle choice.

For \(q=0\) or \(k=2\) we only need the lower bound \(N\), already supplied by the [general multipartite product theorem](multipartite-product-agent66.md). There is also a direct proof here: before \(N\) payments, all-white connectivity and the degree argument above block every move unless \(c=N-1\) with all leaves white; in that state the center white and all leaves are still one component, and every blue center sees its white vertical neighbors. A singleton oracle offer of this single component gives no extra force even for \(q=0\). Thus no free color before \(N\) payments. This argument applies to any \(k\ge2\).

## 3. Upper bound: the nested-prefix strategy

Pay all \(N\) vertices of one leaf row. Each immediately forces its own white center neighbor, as its horizontal neighbors are blue. Thus the center and that leaf are blue at cost \(N\), with \(m=k-1\) entirely white leaf rows remaining.

Keep the white sets in the remaining leaves as nested column prefixes \([s_i]=\{1,\ldots,s_i\}\), using a fixed column order. When there is only one nonempty row, its whites can all be forced from the center. A row with exactly one white vertex can be cleared by a blue vertex of its own clique (since \(N\ge2\) and the center is blue). When the largest prefix is strictly longer than the second largest, the excess columns occur in exactly one white row; each can be forced by its center vertex until the two largest lengths agree. Repeatedly perform these ordinary moves. In a nonempty normalized state there are \(m'\ge2\) positive prefix rows, all \(s_i\ge2\), sorted nondecreasingly with the top two lengths equal. Set \(h_i=s_i-1\). Let
\[
 d=\dim {\cal V}_q(W).
\]
This dimension is nonincreasing under any shrinking of white sets; zero rows and single-white rows can be included as zero matrix rows or deleted. If \(q\ge1\), any nonempty normalized state has \(d\ge1\), since its two longest rows share two columns, on which a nonzero rank-one zero-sum 2-by-2 matrix is supported.

If there are at least \(q+1\) different positive heights, offer \(q+1\) rows of distinct heights. Every nonempty returned subset has a unique largest prefix; its highest white column belongs to no other returned row. Force that vertex from its blue center vertex in the returned induced subgraph. This shrinks one prefix by one, keeps nesting, and costs nothing. Normalize again. No full response closure or preferential oracle answer is required.

We prove that in every other nonempty normalized state a paid decrement of a highest white column can lower \(d\) by at least one. Then the strategy terminates since every action reduces the number of whites; each payment lowers a nonnegative dimension and free actions never raise it. Its cost after the initial leaf is at most \(d_q(m,N)\).

## 4. Dimension of the nested support variety

In a normalized state, delete a largest row and the first column. Every remaining row allows its initial \(h_i\) entries; a largest row contains every used column and every row contains the deleted column. Thus completing row and column sums introduces no forbidden entry, and rank is unchanged, as in section 1. Write \(n=m'-1\), and \(h_1\le\cdots\le h_n\) for the retained heights. The largest height still occurs among these \(n\), because the top two original heights were equal.

The dimension of the rank-at-most-\(q\) variety in this Ferrers-shaped space is the maximum over feasible pivot row choices \(i_1<\cdots<i_b\), \(b\le q\), \(h_{i_a}\ge a\), of
\[
 \sum_{a=1}^b h_{i_a}+\sum_{j\notin\{i_1,\ldots,i_b\}}\#\{a:i_a<j\}. \tag{4}
\]
Indeed, stratify matrices by the rows where the rank of the row prefix increases. Each pivot row is a vector in its \(h_i\)-dimensional coordinate subspace outside the span of earlier pivots. These earlier vectors all lie in that same subspace by nesting; the nonempty choice condition is precisely \(h_{i_a}\ge a\). Each nonpivot row is an arbitrary linear combination of earlier pivots, with unique coefficients. The pivot parameters range over a nonempty open subset of a product of vector spaces, and the coefficient parameters are affine. On a chart of nonvanishing pivot minor the inverse parameterization uses ordinary linear equations. Thus the stratum has exactly the dimension (4); finitely many strata give the maximum. This derivation also permits height zero (its row is necessarily zero).

Group equal heights into \(s\) plateaus with strictly increasing values \(H_j\), multiplicities \(l_j\). For any prescribed number \(t_j\) of pivots in plateau \(j\), moving a pivot before a nonpivot of the same height strictly improves (4) by one per adjacent swap and preserves feasibility. Hence every maximizing pivot pattern takes the first \(t_j\) rows of each plateau. Put \(R_j=\sum_{v\le j}t_v\), \(b=R_s\), and
\[
 A_j=H_j+\sum_{v\ge j}l_v.
\]
Feasibility is \(0\le t_j\le l_j,\ R_j\le H_j,\ b\le q\). Equation (4) becomes
\[
 F(t)=\sum_j(t_jH_j+(l_j-t_j)R_j)
     =\sum_j A_jt_j-\tfrac12\bigl(b^2+\sum_jt_j^2\bigr). \tag{5}
\]

### A forced-pivot lemma

When \(s\le q\), either the rank cap is nonbinding, or at least one plateau contains a pivot in every maximizing pattern.

First every maximizing pattern has largest feasible total pivot count \(b\). If a feasible vector of total \(b<q\) cannot increase any coordinate by one, choose the last tight prefix \(R_j=H_j\), if any. Every later plateau must be full; otherwise an increment there would be feasible. Its total is therefore \(H_j+\sum_{v>j}l_v\), an upper bound on every feasible total. If no prefix is tight, every plateau must be full. Thus a vector of nonmaximal total has an available increment. Adding one pivot in plateau \(j\) changes (5) by \(A_j-b-t_j-1\ge1\): feasibility gives \(H_j\ge R_j+1\) and \(\sum_{v\ge j}l_v\ge t_j+1+(b-R_j)\). So it strictly improves the dimension objective.

If the largest feasible rank is less than \(q\), every matrix in the support space automatically has rank at most \(q\), so the cap is nonbinding. Otherwise all maximizers have total \(q\).

Next show that any two maximizing count vectors \(t,u\) of total \(q\) differ by at most one in each coordinate. Suppose \(t_j\ge u_j+2\). Put \(D_i=\sum_{v\le i}(t_v-u_v)\), so \(D_0=D_s=0\). If \(D_{j-1}<0\), take the start \(\ell<j\) of the last strictly negative prefix run ending at \(j-1\); then \(t_\ell<u_\ell\) and \(D_i<0\) for \(\ell\le i<j\). Move one pivot in \(t\) from \(j\) to \(\ell\), and in \(u\) from \(\ell\) to \(j\). All increased prefixes in \(t\) were strictly smaller than the corresponding feasible prefixes of \(u\); all others decrease or stay fixed. Box constraints also hold. If \(D_{j-1}\ge0\), then \(D_j>0\); take the first \(\ell>j\) with \(D_\ell\le0\). Now \(t_\ell<u_\ell\), and the increased prefixes in \(u\) are strictly smaller than those in \(t\) on \(j\le i<\ell\). The same paired exchange is feasible. In either case the sum of the two objectives (5) increases by
\[
 (t_j-u_j-1)+(u_\ell-t_\ell-1)\ge1,
\]
contradicting simultaneous maximality. This proves the difference claim.

If any maximizing count vector has a coordinate at least two, that plateau has positive count in every maximizer by the difference claim. If no maximizer does, then \(q=\sum_jt_j\le s\le q\), so \(s=q\) and every plateau has count one in every maximizer. In both cases a forced plateau exists.

### A paid dimension drop

If the rank cap is nonbinding, decrement any retained positive row height: the linear support dimension drops by one. Otherwise, when there are at most \(q\) distinct heights, the forced-pivot lemma applies. Decrement the first retained row of a forced plateau by one. It can keep its position in nondecreasing height order (the preceding height is at most the new height). Keep the originally deleted largest row as the distinguished completion row. In every pivot pattern feasible after the deletion, (4) either stays the same if that row is not a pivot, or drops by exactly one if it is. All such patterns were feasible before. Every old maximizing pattern included the chosen first row, by the forced plateau and the strict within-plateau swap argument. Therefore the new maximum is at most the old maximum minus one. This remains true if the height becomes zero, or if the deleted distinguished row becomes uniquely longest; subsequent ordinary normalization only shrinks support and cannot increase dimension.

This proves the required paid decrement. It is constructive: compute (4) by dynamic programming over the row index and current pivot count, then choose any highest-cell deletion that drops it. No algebraic oracle is needed by the player. The adversary lemma supplies the matching dimension lower bound for every such nested state, not just for initially equal heights.

## 5. Conclusion, limiting cases, and inertia check

For \(q\ge1\) the strategy spends at most \(N+d_q(k-1,N)\), matching section 2. For \(q=0\) after paying a full leaf and forcing the center, offer one white leaf component at a time; each target column has exactly one white neighbor in that selected component. All leaves can be cleared at cost \(N\). For \(k=2\) after the initial full leaf only one white leaf remains, which ordinary center forcing clears. Thus (1) holds in all stated cases.

At saturation \(r=\min(k-2,N-1)\), the formula gives \(N+(k-2)(N-1)=1+(k-1)(N-1)\). There is an independent matrix lower bound for \(q\ge N-1\): take leaf diagonal blocks \(J_N\) (all ones), each center-to-leaf block \(I_N\), and center block \((k/N^2)J_N\). This is a real symmetric matrix with exactly the graph's off-diagonal support. On each direction perpendicular to \({\bf1}\) its block is the adjacency matrix of the star (one positive, one negative, \(k-1\) zero eigenvalues). On the all-ones direction the leaf diagonal entries are \(N\) and the center diagonal entry \(k/N\); the Schur complement is zero, giving \(k\) positive and one zero. Hence the matrix has \(N-1\) negatives and nullity \(1+(k-1)(N-1)\). The usual at-most-\(q\)-negative nullity bound of Fallat et al. Theorem 1.1 corroborates the saturated value for \(q\ge N-1\); it is not needed for (1).

## 6. Reproduction and scope

[Exact Python diagnostic](../sims/clique_star_q_agent66.py) independently evaluates the per-row dimension DP and a conservative nested-profile minimax using one highest-cell force per response; all 17,155 stable nonempty profiles with at most eight rows, height at most seven, \(q=1,\ldots,5\) agree. It also checks the dimension-dropping payment existence and closed-form equal-height states. A separate exact full-graph minimax enumerates every progressive endpoint in every returned induced subgraph (no greedy closure), and considers all paid moves even if free moves exist. Reproduce with:

    python3 sims/clique_star_q_agent66.py --full-vertices 16

PASS: 33 full games through 16 vertices, 676,736 color states, 675,229 returned-subgraph response states. These are corroboration, not proof premises.

Source rules checked directly against the preprint text reproduced at https://www.researchgate.net/publication/371290782_The_q-Analogue_of_Zero_Forcing_for_Certain_Families_of_Graphs (accessed 4 Dec 2026), §1, and its published DOI 10.1016/j.dam.2024.01.014. Targeted searches for q-zero forcing of clique times star, Cartesian product complete graph star, and the Abiad–Moghaddas 2025 computational paper (DOI 10.1088/2632-072X/ae1430) did not locate this all-q formula. Known path/prism and ordinary/PSD cases should not be claimed as novel without further checking. This is a bounded priority assessment, not an exhaustive search or external peer review. The new determinantal adversary, Ferrers strategy and intermediate-q exact formula merit independent review. No new source-posed original is asserted or counted.
