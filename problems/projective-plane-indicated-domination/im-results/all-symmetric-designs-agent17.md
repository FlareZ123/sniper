# Indicated domination in every non-projective symmetric design

Agent 17, 4 December 2026. **Author-level complete analytic companion; independent review and external priority pending.** The proof develops the rank-game and bad-pair method of Agent 25's projective-plane manuscript, while replacing its minimum-circuit classification, uniqueness argument and defect-one exceptions. It does not claim an additional independently sourced open original merely from the greater scope.

## 1. Main statements

Let \(\mathcal D\) be a nontrivial symmetric \(2\!-\!(v,k,\lambda)\) design, where \(1<k<v\). There are \(v\) points and \(v\) blocks; every point lies on \(k\) blocks, every block has \(k\) points, and any two points or any two blocks have exactly \(\lambda\) common incidences. Set
\[
s=k-\lambda.
\]
The parameter identities are
\[
k(k-1)=\lambda(v-1),\qquad
v=2s+\lambda+\mu,\qquad
\mu=\frac{s(s-1)}{\lambda}=v-2k+\lambda.
\tag{1}
\]
Here \(\mu\) is the number of blocks avoiding a given point pair, and equally the number of points outside a given block pair.

In the indicated domination game on the bipartite incidence graph, Dominator indicates an undominated vertex \(i\), Staller responds with any vertex \(j\in N[i]\), and every vertex in \(N[j]\) becomes dominated. A dominated but unselected vertex remains a legal response. The state is the set \(U\) of undominated vertices; responses already selected earlier cannot be adjacent to an undominated indication.

**Theorem A.** If \(\lambda\ge2\), the indicated domination number is exactly \(v\).

**Theorem B (strong sparse statement).** If \(2\le\lambda<s\), every linearly dependent abstract state \(U\) in the real representation of Section 2 admits a saving against its rank: Dominator can finish in at most \(r(U)-1\) responses. The state need not be reachable from the full incidence graph.

Theorem A combines with Agent 25's projective-plane theorem to give the following broader classification: among all nontrivial finite symmetric designs, the Fano \(2\!-\!(7,3,1)\) design is the sole design whose indicated domination number exceeds \(v\), and its value is \(v+1=8\). The \(\lambda=1,k=2\) six-cycle design has value three; \(\lambda=1,k\ge3\) is precisely a projective plane of order \(k-1\). This last combined classification uses the separate projective-plane proof; Theorems A and B below are self-contained.

## 2. Rank, relations and singleton-complete states

Write \(A\) for the point-by-block incidence matrix. In \(\mathbb R^{v+1}\) use columns
\[
c_p=(e_p,0),\qquad c_\ell=(a_\ell,1)
\]
and the bilinear form with diagonal \((1,\ldots,1,-\lambda)\). Since
\[
A^{T}A=sI+\lambda J,
\]
the Gram matrix is
\[
M=\begin{pmatrix}I&A\\A^T&sI\end{pmatrix}.
\tag{2}
\]
Its entries are nonzero exactly for pairs in a closed neighborhood. The columns span \(\mathbb R^{v+1}\).

For \(U\subseteq P\sqcup L\), let \(r(U)\) be the column rank and \(d(U)=|U|-r(U)\) its defect. A legal response \(j\) leaves columns orthogonal to \(c_j\), while the indicated column is not orthogonal. Consequently every move lowers rank by at least one, and every state can be finished in at most \(r(U)\) moves. A response is **tight** if its rank drop is exactly one. A state is **saving** if it can be finished in at most \(r(U)-1\) moves.

A state is **singleton-complete** if every \(i\in U\) has a legal response \(j\) satisfying \(U\cap N[j]=\{i\}\). This property passes to subsets. It implies independence: apply the singleton functional at a nonzero coordinate of any proposed relation. In an independent state, saving fails exactly for singleton-complete states. Staller can remove one vertex at a time in such a state and its subsets. Otherwise an indication with no singleton response forces at least two deletions, after which cardinality finishes in at most \(r(U)-1\) moves.

For a relation with point coefficients \(a\) and block coefficients \(b\), extended by zero off its support, the exact identities are
\[
a=-Ab,\qquad \sum b=0,\qquad \sum a=0,\qquad A^Ta=-s b.
\tag{3}
\]
Thus every supported point has an incident supported block, and every supported block an incident supported point. At a nonsupported point, the sum of incident block coefficients is zero; at a nonsupported block, the sum of incident point coefficients is zero. Any such sum involving a nonzero coefficient involves at least two.

All arguments are invariant under design duality. Indeed the dual relation coefficients \((a^\vee,b^\vee)=(s b,a)\) satisfy the same identities with incidence matrix \(A^T\). In particular all column ranks and defects are duality invariant.

## 3. Elementary circuits and a general bad-pair lemma

For distinct blocks \(\ell,m\), their difference relation has support
\[
\{\ell,m\}\ \cup\ (\ell\setminus m)\ \cup\ (m\setminus\ell),
\tag{4}
\]
with coefficient \(1,-1\) on the two blocks and opposite unit coefficients on their private points. There are \(s\) private points on each side. Its dual has two points and the \(s\) blocks through each point but not the other. Call these **elementary circuits**.

They are circuits, although they need not be globally smallest circuits. On a support with only two block coordinates, the equation \(\sum b=0\) determines the two nonzero coefficients up to scale, and \(a=-Ab\) then forces every private point coefficient. No proper subrelation exists. Duality handles the two-point circuit.

**Lemma 1 (bad-pair support rigidity).** Let \(C\) be the support of a nonzero real relation. If some vertex \(j\) satisfies
\[
|C\cap N[j]|=2
\]
and \(C\setminus N[j]\) is singleton-complete, then \(C\) is an elementary circuit. If \(j\) belongs to \(C\) and is a block, \(C\) has exactly two supported points; the dual statement holds for a supported point response.

**Proof.** By duality let \(j\) be a block \(\ell\). Write \(X,Y\) for the supported points and blocks, with all their coefficients nonzero.

First suppose \(\ell\in Y\). The removed pair is \(\{\ell,x\}\) for one point \(x\in X\). For any remaining supported point \(p\), a singleton response cannot be \(p\) itself, since it has an incident supported block other than \(\ell\). It cannot be a remaining supported block, which covers itself as well. A singleton response must therefore be a nonsupported block whose original point support is exactly \(\{p,x\}\). Its point-coefficient sum is zero, giving \(a_p=-a_x\). Summing all point coefficients forces \(|X|=2\), and (3) gives the elementary two-point circuit.

Now suppose \(\ell\notin Y\). The removed pair consists of two points \(x,z\), with \(a_z=-a_x\). A supported block avoiding both \(x,z\) cannot have a singleton response: its self response covers a remaining supported point; a remaining supported point covers itself; and a nonsupported point has at least two incident supported blocks. Hence every supported block meets \(\{x,z\}\).

We first exclude supported blocks containing both points. For such a block, unless \(x\) or \(z\) lies on exactly one supported block, neither removed point supplies a singleton response. Its only possible singleton response is then itself, forcing its point support to be exactly \(\{x,z\}\). Equation (3) would give its block coefficient zero, a contradiction.

Thus, if a doubly incident supported block exists, one anchor, say \(x\), lies on exactly one supported block \(b_0\). There is exactly one supported block containing both points and no supported block through \(x\) alone. There must be a supported block other than \(b_0\), since \(\sum b=0\). All others go through \(z\) but not \(x\). For each of them neither anchor gives a singleton response, so its sole supported point is \(z\), with coefficient
\[
b_y=-a_z/s=a_x/s.
\]
At \(x\), \(b_{b_0}=-a_x\). If there are \(t\) other supported blocks, the point equation at \(z\) gives
\[
-a_x+t a_x/s=-a_z=a_x,
\]
so \(t=2s\). But only \(k-\lambda=s\) blocks go through \(z\) and not \(x\). Contradiction.

The supported blocks therefore partition into exclusive groups \(Y_x,Y_z\), both nonempty. If \(t_x=|Y_x|\ge2\), the removed point \(x\) cannot be a singleton response for its blocks. Each such block must be its own singleton response and have sole supported point \(x\), so its coefficient is \(-a_x/s\). The point equation at \(x\) forces \(t_x=s\). Otherwise \(t_x=1\), with coefficient \(-a_x\). The same dichotomy holds at \(z\).

If both group sizes are one, there are exactly two supported blocks, giving (4). If both are \(s\), every supported point is \(x\) or \(z\), giving the dual elementary circuit.

In a mixed case, say \(|Y_x|=s\ge2\), \(|Y_z|=1\), let \(m\) be the sole block on the \(z\) side. Its coefficient is \(a_x\), while each block of \(Y_x\) has coefficient \(-a_x/s\) and sole supported point \(x\). Every intersection point of \(m\) with one of those blocks is outside the point support. If it lies on \(r\) blocks of \(Y_x\), the zero coefficient sum there is \(a_x-r a_x/s=0\), so \(r=s\). Thus the entire \(\lambda\)-point intersection of \(m\) with one block of \(Y_x\) belongs to every block of \(Y_x\). Two such blocks also share \(x\), yielding at least \(\lambda+1\) common points, impossible. The other mixed case is dual. This proves the lemma. \(\square\)

## 4. Clean transversals forbid the nonprincipal bad pairs

Fix an elementary two-block circuit on \(\ell,m\). Write
\[
A=\ell\setminus m,\quad B=m\setminus\ell,\quad
I=\ell\cap m,\quad O=P\setminus(\ell\cup m).
\]
Their sizes are \(s,s,\lambda,\mu\), respectively.

A **clean transversal** for \(x\in A,y\in B\) is a block \(n\) meeting \(A\cup B\) exactly in \(\{x,y\}\). It necessarily meets \(I\) in \(\lambda-1\) points and \(O\) in \(s-1\) points.

**Lemma 2.** If \(\lambda\ge2\) and \(s\ge3\), no fixed \(x\in A\) has a clean transversal to every \(y\in B\). The same statement holds on the other side and in the dual design.

**Proof.** If \(\lambda<s\), count incidences of clean transversals through \(x\) with the points of \(I\). Each clean transversal contributes \(\lambda-1\). Each pair \((x,o)\), \(o\in I\), belongs to \(\lambda\) blocks, one of which is \(\ell\), so contributes at most \(\lambda-1\) clean transversals. There are at most \(\lambda<s\) clean transversals through \(x\), insufficient for all \(s\) distinct choices of \(y\).

If \(\lambda>s\), (1) gives \(|O|=s(s-1)/\lambda<s-1\), so no clean transversal exists.

If \(\lambda=s\), every clean transversal contains all \(s-1\) points of \(O\). Two clean transversals through the same \(x\), with distinct endpoints in \(B\), would share \(x\cup O\), already \(\lambda=s\) points, as well as at least \(s-2\ge1\) points of \(I\). This contradicts the block intersection number. \(\square\)

Call the two block vertices of an elementary two-block circuit its **principal pair**; in the dual elementary circuit the principal pair is the two point vertices.

**Lemma 3 (sharp bad-pair form).** Under \(\lambda\ge2,s\ge3\), the hypotheses of Lemma 1 imply that the removed pair is the principal pair of the elementary circuit, and that \(j\notin C\).

**Proof.** It suffices to inspect the two-block circuit, then use duality. A supported-block response deletes \(s+1\ge4\) vertices, so cannot be a two-hit response.

If a private point \(x\in A\) is the response, it removes \(x,\ell\). For the residual to be singleton-complete, each \(y\in B\) needs a nonsupported-block singleton response. Its original circuit support must be exactly \(\{x,y\}\), by the zero coefficient sum on that block. This requires a clean transversal from \(x\) to every \(y\), contradicting Lemma 2.

If a nonsupported block is the response, its two circuit points must be \(x\in A,y\in B\), by the coefficient cancellation in (3). It is itself a clean transversal for that pair. For every other \(z\in B\), a singleton response in the residual must be a clean transversal for \(x,z\): a point self response still covers the supported block \(m\), and the zero coefficient sum excludes all other patterns involving the removed points. Again a complete clean row is forced, a contradiction.

The only remaining two-hit response is a point in \(I\), removing exactly \(\ell,m\), the principal pair. It is outside \(C\). The dual argument gives the other elementary circuit. \(\square\)

## 5. All tight singleton-complete exits have one type

Assume now \(2\le\lambda<s\), and let \(U\) be a dependent state of defect \(d\ge1\).

**Lemma 4.** Every tight response leaving a singleton-complete state lies outside \(U\). All such responses, if any exist, belong to the same bipartition class. The relation-support union of \(U\) contains a vertex in that class.

**Proof.** Fix such a response \(j\), and write
\[
U'=U\setminus N[j],\qquad W=U\cap N[j].
\]
Singleton completeness makes \(U'\) independent. Tightness implies \(|W|=d+1\). Restriction of the \(d\)-dimensional relation space \(K\) of \(U\) to its coordinates on \(W\) is injective, since a relation supported on \(U'\) is zero.

Pairing a relation with \(c_j\) imposes the single equation
\[
\sum_{w\in W} \langle c_j,c_w\rangle t_w=0
\tag{5}
\]
on these coordinates, whose weights are all nonzero. Its hyperplane has dimension \(|W|-1=d\), so restriction is an isomorphism onto that hyperplane. For each distinct pair of coordinates in \(W\), there is consequently a unique relation with exactly that pair nonzero on \(W\), scaled to satisfy (5). Its support \(C\) meets \(N[j]\) in exactly two vertices and has singleton-complete residual, as a subset of \(U'\).

By Lemma 3, every such pair is a principal pair and \(j\) is outside the support of its lift. If \(j\in U\), choose a pair containing its own coordinate; its lift has nonzero coefficient at \(j\), contradiction. Therefore \(j\notin U\).

Suppose \(j\) is a block. Then \(W\) consists of \(w=d+1\) points, all lying on \(j\). Equation (5) is simply the zero-sum equation on these points. Every lifted pair difference is an elementary two-point relation; it has no other supported points. These pair differences span \(K\), so the point part of the union of supports of all relations of \(U\) is **exactly** \(W\).

Let \(Y\) be the block part of that relation-support union. Choose distinct \(x,z\in W\). Their pair lift has nonzero block coefficients on every block containing exactly one of \(x,z\): there are \(s\) through \(x\) but not \(z\), and \(s\) through \(z\) but not \(x\). All these \(2s\) distinct blocks belong to \(Y\), hence
\[
|Y|\ge2s.
\tag{6}
\]
On the other hand
\[
w\le k=s+\lambda<2s.
\tag{7}
\]

If there were a tight singleton-complete exit of point type, the same argument in the dual design would make the block relation-support union have exactly \(d+1=w\) vertices. This contradicts (6)--(7). Thus, once one block-type exit exists, every such exit has block type. The dual case is identical. Finally \(Y\) contains at least \(2s\) supported block vertices, so the required same-type support vertex exists; the dual statement follows likewise. \(\square\)

No uniqueness assertion is needed. Several outside blocks can contain \(W\); their common type is sufficient to avoid every exceptional response simultaneously.

## 6. Defect induction

We prove Theorem B by induction on \(d(U)\), using the independent-state criterion as the base.

Let \(U\) be dependent. If no tight response leads to a singleton-complete state, choose any vertex \(i\) appearing in a nonzero relation of \(U\). Otherwise, Lemma 4 places all such responses outside \(U\) in a single bipartition class; choose a relation-supported vertex \(i\) of that same class. Distinct vertices in one class are nonadjacent, so none of those exceptional responses is legal to indication \(i\).

Every legal response \(j\) to \(i\) removes at least two vertices of \(U\). Indeed choose a relation whose coefficient at \(i\) is nonzero and pair it with \(c_j\). The term at \(i\) is nonzero by legality; it needs another nonzero term to cancel.

A nontight response immediately saves against rank. For a tight response deleting \(g\ge2\) vertices, the residual has
\[
d(U')=d(U)+1-g<d(U).
\]
If \(d(U')=0\), the residual is not singleton-complete by the choice of indication and therefore saves by the independent criterion. If \(d(U')>0\), it saves by induction. Since \(r(U')=r(U)-1\), in both cases the total is at most
\[
1+(r(U')-1)=r(U)-1.
\]
This proves Theorem B.

At the full state the rank is \(v+1\), so Theorem B gives the upper bound \(v\). The point-only Staller strategy gives the matching lower bound: choosing a point never dominates any other point, so all \(v\) points must be chosen. This proves Theorem A whenever \(2\le\lambda<s\).

## 7. The remaining dense designs

If \(\lambda\ge s\), then by (1)
\[
\mu=s(s-1)/\lambda\le s-1<\lambda,
\]
so \(2k-v=\lambda-\mu>0\): the design is dense.

Here is a self-contained elementary game argument. Put
\[
\delta=3k-v-\lambda.
\]
Since \(\lambda=k(k-1)/(v-1)\), the real function \(3k-v-k(k-1)/(v-1)\) increases on the allowed interval. At \(k=(v+1)/2\) it equals \((v+5)/4\ge2\). Thus the dense integral parameter set has \(\delta\ge2\).

Orient the first response as a point \(p\), by duality, and next indicate a block \(h\) avoiding \(p\).

If the response is a point on \(h\), exactly \(\mu=k-\delta\le k\) blocks remain undominated. Indicate undominated blocks until they disappear or the first block response occurs. Point responses remove at least one such block. A block response must be the indicated block itself, disjoint from all points selected so far. If there are then \(t\) selected points and \(R\le k\) undominated blocks, that response removes \(k\) undominated points and one block, so a cardinality finish takes at most
\[
t+1+(v-t-k)+(R-1)=v-k+R\le v
\]
total responses. If all blocks disappear by point responses, finishing the remaining points also takes at most \(v\).

If the second response is \(h\) itself, the residual has \(v-k-1\) vertices on each side. If empty, the game has ended. Otherwise indicate any residual point. Its own response or an undominated-block response removes \(s+1\) vertices; any dominated-block response through \(p\) removes \(s-1\). A cardinality finish consequently takes at most
\[
3+2(v-k-1)-(s-1)=v+2-\delta\le v
\]
total moves.

This proves the upper bound in every dense case and completes Theorem A for all \(\lambda\ge2\).

## 8. Boundary parameters, strategy and evidence

The proof uses \(\lambda\ge2\) in the clean-transversal incidence count: division by \(\lambda-1\) is essential. For a projective plane, \(\lambda=1\), every private pair does have a clean transversal, and elementary circuits can be nonsaving; the separate projective-plane proof handles those exceptions.

When \(s=1\), the design is a crown design and lies in the dense branch. When \(s=2\), (1) makes \(\lambda\) divide two: the only nontrivial possibilities are Fano and its dense complement. Thus there are no omitted sparse small-parameter cases.

For the sparse strategy, exact ranks and singleton completeness of each one-move residual can be computed by rational linear algebra. A relation-supported indication of the common exceptional-response type is then chosen as in Lemma 4; if no exceptional response exists, any relation-supported vertex works. This is a polynomial-time witness-producing strategy. The full-game upper bound requires no exponential enumeration. The dense strategy needs only incidence updates and takes \(O(v^2)\) elementary incidence work.

As an independent diagnostic, the literal minimax program was combined with exact finite-field ranks (a checked Hadamard bound makes the chosen prime larger than every possible nonzero minor) on 10,000 seeded first-residual subsets in each of Paley \((11,5,2)\), quadratic-form Menon \((16,6,2)\), and binary projective \((15,7,3)\). The respective 660, 1,519 and 1,158 dependent sampled states all save against rank. This is finite supporting evidence only; Theorems A and B are analytic.

Independent reviewers should concentrate on the doubly incident support-block exclusion and mixed-group contradiction in Lemma 1, the clean-row obstruction including \(\lambda=s\), the principal-pair reduction, the relation-support union argument, and the fact that common response type suffices without uniqueness. External priority and any distinction from previously published design-game results remain separate obligations.
