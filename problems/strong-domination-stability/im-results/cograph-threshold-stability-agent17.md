# Cograph threshold profiles and vertex-deletion stability

**Agent 17 · 2026-11-30.** Root-derived algorithms, audited and written under the same persistent lease. The threshold and downward recurrences, including the weighted extension, received an independent task-subagent mathematical audit. This note makes no literature-priority claim.

## Results and scope

For every cograph \(G\) on \(n\) vertices:

1. Its strong-domination threshold profile, defined below, is computable in \(O(n^2)\) time from a binary cotree. It also has an ordered minimum strong dominating set whose appropriate prefixes are optimal at every threshold simultaneously.
2. Its **downward strong-domination stability**
   \[
   \operatorname{st}^-_{\rm st}(G)
   =\min\{|S|:\gamma_{\rm st}(G-S)<\gamma_{\rm st}(G)\}
   \]
   is computable, with a deletion witness, in \(O(n^6)\) time and \(O(n^4)\) space.
3. With arbitrary nonnegative deletion weights, the minimum cost of decreasing \(\gamma_{\rm st}\) is computable in \(O(n^8)\) arithmetic operations with \(O(n^5)\) stored cost values and constant-size backpointers. The dependence on binary-encoded weights is polynomial in their input bit length; the algorithm does not enumerate weight budgets.
4. Writing \(g=\gamma_{\rm st}(G)\), **full weighted stability**, allowing either an increase or a decrease, is computable by retaining entire capped profiles. For fixed \(g\), safe bounds are \(O_g(n^{2g+6})\) arithmetic operations and \(O_g(n^{g+3})\) stored cost/profile/backpointer words. Thus this is an XP algorithm parameterized by the original strong-domination number, not an FPT claim.
5. The same whole-profile XP algorithm counts the changing deletion sets of every cardinality, in either direction, and counts all minimum-cost changing deletion sets for nonnegative weights. These counting extensions have the same arithmetic-operation bound; counts use at most \(n+1\) bits.

The polynomial algorithm in item 2 alone does not compute upward or full stability. Section 6 gives a concrete failure of pointwise maximization. Item 4 avoids that failure by preserving the dependence between every threshold value in a residual profile.

All degrees, deficiencies, and domination comparisons in a residual are recomputed in that residual. The empty graph has \(\gamma_{\rm st}=0\). A minimum over an empty family is \(+\infty\); in particular the empty graph has no downward or full change witness.

## 1. Threshold domination and a basic lemma

For a nonempty graph \(F\), write
\[
b_F(v)=|V(F)|-1-d_F(v),\qquad
\delta_F=\min_{v\in V(F)}b_F(v).
\]
The quantity \(b_F(v)\) is the number of nonneighbors of \(v\) other than \(v\) itself. A selected vertex \(u\) strongly dominates an unselected adjacent vertex \(v\) exactly when
\[
b_F(u)\le b_F(v).
\]

For every integer \(t\), let \(\tau_F(t)\) be the minimum size of a set \(D\) such that every target
\[
v\in V(F)\quad\text{with}\quad b_F(v)<t
\]
either belongs to \(D\), or has a neighbor \(u\in D\) satisfying \(b_F(u)\le b_F(v)\). There is no requirement to dominate vertices outside the target set. Selected targets are covered automatically, as in the definition of strong domination.

For the empty graph set \(\tau_\varnothing(t)=0\) for every \(t\).

For an \(r\)-vertex graph, \(\tau_F\) is nondecreasing and is determined by the integer values at \(0,\ldots,r\):
\[
\tau_F(t)=\tau_F(\min\{r,\max\{0,t\}\}),\qquad
\tau_F(r)=\gamma_{\rm st}(F).
\]
For a nonempty graph, \(\tau_F(t)=0\) exactly when \(t\le\delta_F\).

**Minimum-deficiency lemma.** If \(t>\delta_F\), every feasible threshold-dominating set contains a vertex of deficiency \(\delta_F\).

**Proof.** Take a target \(v\) with \(b_F(v)=\delta_F\). If \(v\) is selected, the claim holds. Otherwise a selected neighbor \(u\) must satisfy \(b_F(u)\le\delta_F\), forcing equality. \(\square\)

This lemma is the reason threshold profiles have particularly short join recurrences.

## 2. Exact union and join recurrences

A cograph is obtained from single vertices by repeated disjoint unions and joins. A join \(A\vee B\) adds every edge between the disjoint vertex sets of \(A\) and \(B\). Use a binary cotree whose leaves are the vertices and whose internal nodes specify these two operations.

In this section both children are nonempty. If a child is empty, either operation simply returns the other child.

### Disjoint union

For \(F=A\sqcup B\), put \(a=|A|\), \(b=|B|\). For \(v\in A\),
\[
b_F(v)=b_A(v)+b,
\]
and symmetrically for \(B\). No strong-domination edge crosses the union. Therefore
\[
\boxed{\tau_{A\sqcup B}(t)=\tau_A(t-b)+\tau_B(t-a).}
\]
In particular,
\[
\delta_{A\sqcup B}=\min\{\delta_A+b,\delta_B+a\}.
\]

### Join with unequal minimum deficiencies

For \(F=A\vee B\), the deficiency of every vertex is unchanged from its child, so
\[
\delta_{A\vee B}=\min\{\delta_A,\delta_B\}.
\]
Suppose first that \(\delta_A<\delta_B\). Then
\[
\boxed{
\tau_{A\vee B}(t)=
\begin{cases}
\tau_A(t),&t\le\delta_B,\\
\min\{\tau_A(t),\,1+\tau_A(\delta_B)\},&t>\delta_B.
\end{cases}}
\]
The case \(\delta_B<\delta_A\) is obtained by exchanging the children.

**Proof for \(t\le\delta_B\).** There are no \(B\)-targets. A \(B\)-vertex cannot strongly dominate an \(A\)-target because its deficiency is at least \(\delta_B\), whereas a target has deficiency strictly below \(t\le\delta_B\). Hence the required minimum is exactly \(\tau_A(t)\).

**Proof for \(t>\delta_B\).** Partition solutions according to whether they select a vertex in \(B\).

A solution selecting only vertices of \(A\) must dominate all \(A\)-targets, and therefore has size at least \(\tau_A(t)\). An optimal \(A\)-solution at threshold \(t\) contains a minimum-deficiency \(A\)-vertex by the lemma. That vertex also strongly dominates every vertex of \(B\), so the bound is attained.

A solution selecting at least one vertex of \(B\) must still handle every \(A\)-vertex of deficiency below \(\delta_B\) from within \(A\). Thus its size is at least \(1+\tau_A(\delta_B)\). To attain this bound, take an optimal \(A\)-solution at threshold \(\delta_B\), together with one minimum-deficiency vertex of \(B\). The selected \(B\)-vertex dominates every remaining \(A\)-target. The \(A\)-solution contains a vertex of deficiency \(\delta_A\), which dominates all \(B\)-targets. This proves the recurrence. \(\square\)

### Join with equal minimum deficiencies

If \(\delta_A=\delta_B=\delta\), then
\[
\boxed{
\tau_{A\vee B}(t)=
\begin{cases}
0,&t\le\delta,\\
\min\{\tau_A(t),\,\tau_B(t),\,2\},&t>\delta.
\end{cases}}
\]

For \(t>\delta\), a solution wholly within one child has optimal cost equal to that child's threshold value: its minimum-deficiency selected vertex covers all targets of the other child. A solution meeting both children has size at least two. Selecting one minimum-deficiency vertex from each child attains two, because each selected vertex dominates every vertex of the opposite child. These possibilities exhaust the solutions.

### Computing an ordinary profile

At a leaf, the profile is \((0,1)\). At each internal node, its size and minimum deficiency follow from the formulas above, and each of its profile entries takes constant time from the child profiles, with thresholds clamped to the corresponding child order.

A node with \(m\) leaves needs \(O(m)\) work and storage for its profile. Summing over the \(O(n)\) nodes of a binary cotree gives \(O(n^2)\) time and space; the root value at threshold \(n\) is \(\gamma_{\rm st}(G)\).

A cotree may also be constructed in polynomial time from a cograph by recursively separating connected components, or, for a connected nontrivial subgraph, the components of its complement. This preprocessing is below the later \(O(n^6)\) bound.

### Simultaneous nested witnesses for all thresholds

**Corollary.** Every cograph \(F\) has an ordered minimum strong dominating set
\[
D_F=(d_1,\ldots,d_{\gamma_{\rm st}(F)})
\]
such that, for every integer threshold \(t\), the prefix
\[
\{d_1,\ldots,d_{\tau_F(t)}\}
\]
is an optimal threshold-dominating set for \(F\). Empty prefixes are allowed.

**Proof.** Induct on a binary cotree. The empty graph and a single vertex are immediate. Use the inductively chosen child orders in the following constructions.

**Union.** For the \(j\)-th vertex of the order for \(A\), let
\[
\theta_A(j)=\min\{u:\tau_A(u)\ge j\}.
\]
Its first-needed threshold in \(A\sqcup B\) is \(\theta_A(j)+|B|\). Define the corresponding shifted thresholds for the order for \(B\). Merge the two orders in nondecreasing order of these shifted thresholds, preserving each child order when thresholds tie.

At every parent threshold \(t\), the resulting prefix of length
\[
\tau_A(t-|B|)+\tau_B(t-|A|)
\]
consists exactly of the two child prefixes required at the shifted thresholds. Those prefixes dominate all targets in their respective components, and the union recurrence proves their total size optimal. At the final threshold the order contains both complete child minimum sets, so it is a minimum strong dominating set of the union.

**Join with \(\delta_A<\delta_B\).** Put \(q=\tau_A(\delta_B)\), which is positive. Start with the first \(q\) vertices of the child order for \(A\). If \(\gamma_{\rm st}(A)>q\), append one minimum-deficiency vertex \(y\) of \(B\); otherwise append nothing.

For \(t\le\delta_B\), the needed prefix is the optimal child-\(A\) prefix of length \(\tau_A(t)\le q\), and there are no \(B\)-targets. For \(t>\delta_B\), monotonicity and the join recurrence give
\[
\tau_{A\vee B}(t)=
\begin{cases}
q,&\tau_A(t)=q,\\
q+1,&\tau_A(t)>q.
\end{cases}
\]
In the first case, the first \(q\) vertices still form an optimal \(A\)-solution at threshold \(t\). They contain a minimum-deficiency \(A\)-vertex and therefore cover all \(B\)-targets. In the second case, the first \(q\) vertices cover all \(A\)-vertices of deficiency below \(\delta_B\); the appended \(y\) covers the remaining \(A\)-targets, and a minimum-deficiency vertex among those \(q\) selections covers all \(B\)-targets. The order has the final profile value as its length and all required prefixes are optimal. The opposite strict inequality is symmetric.

**Join with \(\delta_A=\delta_B=\delta\).** A child's interval on which its threshold value equals one is either empty or starts at \(\delta+1\); it need not be nonempty. Extend child profiles by threshold clamping, put \(N=|A|+|B|\), and define
\[
e_A=\max\{t\in\{\delta,\ldots,N\}:\tau_A(t)\le1\},
\]
with \(e_B\) defined similarly. Thus an empty singleton interval has endpoint \(\delta\), and a singleton solution valid through every parent threshold has endpoint \(N\).

Assume \(e_A\ge e_B\). If \(e_A>\delta\), let \(x\) be the first vertex in the nested order for \(A\). It is a minimum-deficiency vertex by the lemma, since its singleton is optimal on the nonempty interval \(\delta<t\le e_A\). On that interval, \(x\) covers all \(A\)-targets internally and all \(B\)-targets across the join. The parent profile equals one there.

If \(e_A=N\), the single vertex \(x\) is the whole required order. Otherwise append a minimum-deficiency vertex \(y\) of \(B\). For \(t>e_A\), both child profiles are at least two, so the parent profile is exactly two; the pair \(x,y\) dominates the entire join.

Finally, if \(e_A=e_B=\delta\), both singleton intervals are empty. Select one minimum-deficiency vertex from each child, in either order. The parent profile is zero through \(\delta\) and two thereafter, so the empty prefix and the full pair are precisely the prefixes required. This handles children whose profiles jump directly from zero to a value larger than one.

The constructions cover every cotree operation and prove the corollary. \(\square\)

Together with the computed profiles, these orders can be built within the same \(O(n^2)\) time bound by linear merges and truncations at each node. The result concerns simultaneous witnesses inside one fixed cograph. It does **not** make pointwise maxima over different residual graphs consistent; the obstruction in Section 6 remains unchanged. This is an analytic corollary, not an additional claim about what the finite checker implements.

## 3. Polynomial minimization over all induced residuals

For a cotree node \(v\), let \(G_v\) be its original induced subgraph. For \(r\ge1\), \(0\le\delta\le r-1\), and \(0\le t\le r\), define
\[
L_v(r,\delta,t)=
\min\left\{
\tau_F(t):
F\text{ is an induced residual of }G_v,\ 
|F|=r,\ \delta_F=\delta
\right\}.
\]
Infeasible structural pairs \((r,\delta)\) have value \(+\infty\) at every threshold. The empty residual has a separate state with order zero and profile value zero; its minimum deficiency is not assigned an ordinary numerical value.

For a fixed feasible pair \((r,\delta)\), the entries at different thresholds are allowed to have different optimizing residuals. This does not cause a consistency problem for the following minimum recurrences.

**Feasibility requirement.** Combine only feasible child structural states. Equivalently, for \(r\ge1\), require \(L_v(r,\delta,0)<+\infty\); every feasible state has threshold-zero value zero. In particular, the constant \(2\) in a join formula must never be used to fabricate a state from an infeasible child.

At a leaf, the only residuals are the empty graph and \(K_1\), whose profiles are \(0\) and \((0,1)\).

### Combining two nonempty residual states

Fix feasible child states \((a,\alpha)\) and \((b,\beta)\). Every residual pair in these classes has parent order \(r=a+b\).

For a union, its minimum deficiency is
\[
\delta=\min\{\alpha+b,\beta+a\},
\]
and its contribution to the parent entry at threshold \(t\) is
\[
\boxed{
L_A(a,\alpha,t-b)+L_B(b,\beta,t-a).
}
\]
Threshold arguments are clamped to the child order as before.

For a join, its minimum deficiency is \(\delta=\min\{\alpha,\beta\}\).

If \(\alpha<\beta\), the contribution is
\[
\boxed{
\begin{cases}
L_A(a,\alpha,t),&t\le\beta,\\
\min\{L_A(a,\alpha,t),\,1+L_A(a,\alpha,\beta)\},&t>\beta.
\end{cases}}
\]
Use the symmetric expression if \(\beta<\alpha\).

If \(\alpha=\beta=\delta\), the contribution is
\[
\boxed{
\begin{cases}
0,&t\le\delta,\\
\min\{L_A(a,\delta,t),\,L_B(b,\delta,t),\,2\},&t>\delta.
\end{cases}}
\]

For each parent \((r,\delta,t)\), minimize these contributions over all compatible feasible child structural pairs. If a child residual is empty, the parent residual is the other child and its profile is copied directly.

### Why the minimum recurrences are exact

In a union, the two residual choices are independent, so the minimum of a sum separates:
\[
\min_{F_A,F_B}\bigl(f(F_A)+g(F_B)\bigr)
=\min_{F_A}f(F_A)+\min_{F_B}g(F_B).
\]

At an unequal-deficiency join, the critical identity is
\[
\min_{F_A}
\min\{\tau_{F_A}(t),1+\tau_{F_A}(\beta)\}
=
\min\left\{
\min_{F_A}\tau_{F_A}(t),\
1+\min_{F_A}\tau_{F_A}(\beta)
\right\}.
\]
The two inner minima may have different residual witnesses. That is harmless: the outer minimum chooses one branch and uses the residual witnessing that branch. The other child needs only an arbitrary residual in its fixed feasible structural state.

The equal-deficiency join has the same minimum-over-alternatives structure. These identities, together with the exact graph recurrences and the leaf states, prove the dynamic program by induction on the cotree.

### Deletion witnesses

Record a constant-size backpointer for each finite table entry: the two child structural states, the chosen branch, and the child thresholds actually used.

For a union, follow both optimizing child entries. For a one-child join branch, follow its optimizing entry and use any witness for the other child's feasible state, for example its threshold-zero entry. For the constant-two branch, take arbitrary feasible witnesses from both children. Empty states record deletion of the entire corresponding subtree.

This reconstructs a residual attaining the table entry, and its complement is a deletion witness. No single residual is required to attain an entire pointwise minimum profile.

## 4. Downward stability and complexity

At the root define
\[
\Gamma_{\min}(0)=0,\qquad
\Gamma_{\min}(r)=\min_\delta L_{\rm root}(r,\delta,r)\quad(r\ge1).
\]
This is exactly the minimum strong-domination number over induced residuals with \(r\) vertices. If \(g=\gamma_{\rm st}(G)\), then
\[
\boxed{
\operatorname{st}^-_{\rm st}(G)
=\min\{n-r:\Gamma_{\min}(r)<g\}.
}
\]
For a nonempty graph, deleting all vertices is an available downward witness, so the minimum is finite. For the empty graph the feasible set is empty and the value is \(+\infty\).

There are \(O(n^2)\) structural pairs \((r,\delta)\) per node and \(O(n)\) thresholds per pair, giving \(O(n^3)\) entries per node and \(O(n^4)\) over the tree.

At one internal node, enumerate \(O(n^4)\) child structural pairs and \(O(n)\) parent thresholds. Each contribution takes constant time. Thus \(O(n^5)\) time per node and \(O(n^6)\) total time are valid loose bounds. Constant-size backpointers preserve the \(O(n^4)\) space bound.

This proves the polynomial all-cograph algorithm for downward stability.

## 5. Nonnegative weighted deletion costs

Give every vertex \(x\) a nonnegative deletion weight \(w_x\), and let the cost of a residual be the total weight deleted from its original subtree.

Define
\[
E_v(r,\delta,t,q)
=
\min\left\{
\operatorname{cost}(G_v-F):
|F|=r,\ \delta_F=\delta,\ \tau_F(t)\le q
\right\}.
\]
Use \(+\infty\) if the family is empty. Set
\[
E_v(\ldots,q)=+\infty\quad\text{for }q<0,
\]
including the empty residual. After this negative-budget check, thresholds may be clamped to \(0,\ldots,r\) and budgets above \(r\) may be clamped to \(r\), since \(\tau_F(t)\le r\).

The minimum cost of any residual in a feasible structural class is
\[
F_v(r,\delta)=E_v(r,\delta,0,0).
\]
Only pairs with finite \(F_v\) are combined.

At a leaf \(x\), the empty residual costs \(w_x\), and the retained singleton costs zero whenever its threshold value, zero or one, is at most \(q\).

For a fixed feasible nonempty child-state pair, abbreviate child threshold/budget queries by \(E_A(t,q)\) and \(E_B(t,q)\), and their unconstrained feasible costs by \(F_A,F_B\). Structural order and deficiency updates are the same as in Section 3.

### Weighted union

The contribution is
\[
\boxed{
\min_{q_A=0,\ldots,q}
\bigl[
E_A(t-b,q_A)+E_B(t-a,q-q_A)
\bigr].
}
\]
This is exact because two nonnegative integer threshold values have sum at most \(q\) precisely when some such budget split bounds both of them. Unused budget can be assigned to either child.

### Weighted unequal-deficiency join

When \(\alpha<\beta\), the contribution is
\[
\boxed{
\begin{cases}
E_A(t,q)+F_B,&t\le\beta,\\
\min\{E_A(t,q),E_A(\beta,q-1)\}+F_B,&t>\beta.
\end{cases}}
\]
The symmetric case exchanges the children.

Indeed, at a threshold above \(\beta\),
\[
\tau_{F_A\vee F_B}(t)\le q
\iff
[\tau_{F_A}(t)\le q]\ \lor\
[\tau_{F_A}(\beta)\le q-1].
\]
The residual in \(B\) is unconstrained beyond its fixed feasible structural class, so its cheapest cost \(F_B\) is added.

### Weighted equal-deficiency join

When \(\alpha=\beta=\delta\) and \(t\le\delta\), there are no targets and the contribution is \(F_A+F_B\). When \(t>\delta\), it is
\[
\boxed{
\min\left\{
E_A(t,q)+F_B,\
F_A+E_B(t,q),\
F_A+F_B\ \text{if }q\ge2
\right\}.
}
\]
This is the disjunction corresponding to the exact three-branch join formula.

If one residual child is empty, use the other child's query **plus the cost of deleting every original vertex in the empty child**. When both are empty their complete deletion costs add.

The cheapest weighted downward deletion is
\[
\boxed{
\min_{r,\delta}E_{\rm root}(r,\delta,r,g-1),
}
\]
with the empty residual included.

There are \(O(n^4)\) entries per node and \(O(n^5)\) overall. A node combines \(O(n^4)\) child structural pairs, \(O(n^2)\) threshold/budget pairs, and at most \(O(n)\) union budget splits. Hence \(O(n^8)\) total arithmetic operations and \(O(n^5)\) stored cost values with constant-size backpointers are safe. For binary-encoded integer weights, finite costs never exceed the sum of all weights, so exact arithmetic has polynomial bit complexity. Rational weights can likewise be handled with exact polynomial-bit arithmetic.

## 6. Why pointwise maxima do not compute upward stability

The minimum identity in Section 3 has no maximization analogue. The following cograph example shows an actual inconsistency, not merely a missing justification.

Let
\[
R=2K_4\sqcup2K_2,
\]
and consider all its induced residuals \(F\) with order \(8\) and minimum deficiency \(4\). Since \(F\) is a union of cliques, its largest surviving clique has size \(4\).

For any cluster graph of order \(8\), a vertex in a clique of size \(a\) has deficiency \(8-a\). At threshold \(5\), the targets are exactly the vertices of its \(4\)-cliques, and one selection per such clique is necessary and sufficient. Thus
\[
\tau_F(5)=\#\{\text{surviving }4\text{-cliques}\},\qquad
\gamma_{\rm st}(F)=\#\{\text{nonempty surviving cliques}\}.
\]

The residual \(2K_4\) has \((\tau_F(5),\gamma_{\rm st}(F))=(2,2)\). Every residual in this structural class with \(\tau_F(5)=2\) must be exactly \(2K_4\), since its two four-cliques already use all eight vertices.

Every other residual in the class has \(\tau_F(5)=1\) and at least two nonempty components. There are residuals with three components, such as \(K_4\sqcup2K_2\), and with four components, such as \(K_4\sqcup K_2\sqcup2K_1\).

Now join such a residual to \(I_6\), whose minimum deficiency is \(5\). The unequal-deficiency join formula gives
\[
\gamma_{\rm st}(F\vee I_6)
=\min\{\gamma_{\rm st}(F),\,1+\tau_F(5)\}=2
\]
for **every** residual in the class: the two-four-clique case has first argument \(2\), and every other case has second argument \(2\).

In contrast, the pointwise maxima are
\[
\max_F\gamma_{\rm st}(F)=4,\qquad
\max_F\tau_F(5)=2.
\]
Combining these independent maxima would incorrectly return
\[
\min\{4,1+2\}=3.
\]
Thus swapping minima for maxima in the pointwise-profile dynamic program gives the wrong answer even on cographs. The obstruction is the loss of correlation between thresholds attained by the same residual.

## 7. Entire capped profiles give an XP algorithm for full stability

The previous obstruction can be avoided by retaining whole profiles instead of pointwise optima.

Let the nonempty original graph have \(g=\gamma_{\rm st}(G)\), and put \(K=g+1\). For every residual \(F\), define its capped profile
\[
p_F(t)=\min\{K,\tau_F(t)\},\qquad t=0,\ldots,|F|.
\]
It is a nondecreasing integer profile with values in \(\{0,\ldots,K\}\) and initial value zero. For a nonempty residual, its minimum deficiency is recoverable exactly:
\[
\delta_F=\min\{t:p_F(t)>0\}-1.
\]

### A polynomial number of profiles when \(g\) is fixed

Encode a profile on order \(r\) by the \(K\) level-entry positions
\[
a_j=\min\{t:p_F(t)\ge j\},
\qquad j=1,\ldots,K,
\]
using \(a_j=r+1\) if level \(j\) is never reached. Every \(a_j\) lies in \(\{1,\ldots,r+1\}\), and the sequence of entry positions is nondecreasing. This is a complete encoding: \(p_F(t)\) is the number of levels whose entry positions are at most \(t\).

Consequently there are at most \((r+2)^K\) candidate profiles for a fixed order \(r\), and at most \(O_g(n^{K+1})=O_g(n^{g+2})\) order/profile states at a cotree node. This upper bound deliberately includes unattainable profiles.

### Closure under the capped recurrences

Write \(c(x)=\min\{K,x\}\). For nonnegative integers,
\[
c(x+y)=c(c(x)+c(y)),\qquad
c(1+x)=c(1+c(x)),
\]
and
\[
c(\min\{x,y\})=\min\{c(x),c(y)\}.
\]
The same identity applies to any finite minimum including constant branches.

The union and join recurrences use only these operations, fixed threshold queries, and comparisons of minimum deficiencies. Since the latter are recovered exactly from the capped profiles, the parent capped profile is determined exactly by the two child retained orders and capped profiles. No uncapped threshold value is needed.

### Dynamic program and weighted merging

At every node, store **every attainable whole capped profile together with its retained order**, its minimum deletion cost, and a witness backpointer. Leaves have empty and retained-singleton states. Combine every pair of child states by the exact capped union or join recurrence.

If several constructions produce the same retained order and the same entire capped profile, keep the cheapest. This merge is safe because every possible future cotree context obtains the same capped profile from either representative, while deletion costs add independently across disjoint subtrees.

Inductively, the table contains exactly the attainable capped profiles and the cheapest residual realizing each. Threshold values belonging to different residuals are never spliced together.

At the root,
\[
p_F(|F|)\ne g
\quad\Longleftrightarrow\quad
\gamma_{\rm st}(F)\ne g.
\]
Values below \(g\) survive the cap unchanged; every value above \(g\) becomes \(g+1\). Therefore the cheapest root state satisfying this inequality gives **full weighted strong-domination stability**. Restricting to endpoint value \(g+1\) gives upward stability alone. For unweighted deletion costs, use unit weights.

### Complexity and parameter statement

For fixed \(g\), there are \(O_g(n^{g+2})\) states per node. Pairing child states and evaluating each resulting profile at \(O(n)\) thresholds gives \(O_g(n^{2g+5})\) arithmetic operations per node and \(O_g(n^{2g+6})\) arithmetic operations in total.

Profiles can be stored by their \(K=g+1\) level-entry positions rather than dense arrays. Indexing by order and these positions gives \(O_g(n^{g+3})\) stored cost/profile/backpointer words over the tree, with constant-size witness backpointers. The subscript on \(O_g\) allows factors depending only on \(g\), including the cost of manipulating its \(g+1\) entry positions. Straight direct indexing over candidate encodings suffices; a probabilistic dictionary assumption is unnecessary.

These are arithmetic-operation and stored-word bounds, not unit-bit running-time or memory claims for arbitrarily encoded weights. For binary integer weights, a finite cost is at most the sum of the input weights and therefore uses polynomially many input bits. The state indices and backpointers also have polynomial bit length. Exact rational weights have the same polynomial-bit property. Accounting for the corresponding arithmetic and storage costs preserves polynomial dependence on encoded-weight length and the stated XP classification.

Thus full stability is polynomial on the class of cographs with bounded original strong-domination number, without requiring bounded neighborhood diversity or bounded cotree width. The exponent depends on \(g\), so this is **XP in \(g\)**. It does not prove FPT in \(g\), and it does not yield a polynomial-time full-stability algorithm when \(g\) is unrestricted.

## 8. Exact counting of changing deletion sets

The whole-profile dynamic program also gives an exact counting corollary without altering its state space. This requires whole profiles, as in Section 7; it does not follow from the pointwise minimum table.

### Multiplicities of retained subsets

For every node, retained order, and attainable entire capped profile, let
\[
M_v(r,p)
=
\#\{U\subseteq V(G_v):|U|=r,\ p_{G_v[U]}=p\}.
\]
The leaf's empty and retained-singleton states each have multiplicity one. For every pair of child states, compute its parent order and capped profile by the exact recurrence, and add
\[
M_A(r_A,p_A)\,M_B(r_B,p_B)
\]
to that parent state's multiplicity.

This does not count a retained set more than once. For a fixed cotree node, every retained vertex set \(U\) has the unique decomposition
\[
U=(U\cap V(G_A))\sqcup(U\cap V(G_B)).
\]
Each child subset belongs to exactly one child order/profile state. Conversely, every pair of child subsets counted by a transition gives a distinct parent subset. Products therefore count choices across the two children, and sums over transitions count disjoint families. Induction proves the formula.

### Exact deletion polynomials

For the original graph with \(g=\gamma_{\rm st}(G)\), define
\[
P_G^\ne(z)
=
\sum_{\substack{S\subseteq V(G)\\
\gamma_{\rm st}(G-S)\ne g}}z^{|S|}.
\]
At the root it is exactly
\[
\boxed{
P_G^\ne(z)=
\sum_{\substack{(r,p)\\p(r)\ne g}}
M_{\rm root}(r,p)\,z^{n-r}.
}
\]
No polynomial is needed inside a DP state: the retained order already determines the exponent \(n-r\).

Restricting the sum to \(p(r)<g\) gives the downward deletion polynomial \(P_G^-(z)\). Restricting it to \(p(r)=g+1\) gives the upward polynomial \(P_G^+(z)\). The cap at \(g+1\) loses no information needed to distinguish these directions.

Whenever one of these polynomials is nonzero, its least positive exponent is the corresponding minimum deletion cardinality. The coefficient at that exponent counts **all minimum-cardinality deletion sets** producing the specified change. There is no constant term: deleting nothing leaves the original parameter equal to \(g\).

For a nonempty original graph, \(P_G^\ne\) and \(P_G^-\) are nonzero because deleting all vertices changes \(g\ge1\) to zero. The upward polynomial can be zero; then no upward witness exists. For the empty original graph, all three polynomials are zero, the corresponding change minima are \(+\infty\), and the numbers of minimum changing deletion sets are zero.

### Counts of minimum-cost deletions

For nonnegative deletion weights, augment each whole-profile state by a pair
\[
(C_v(r,p),N_v(r,p)),
\]
where \(C_v\) is the cheapest deletion cost realizing that state and \(N_v\) counts all retained subsets attaining that cheapest cost. Leaf multiplicities are again one.

For a child-state pair, the candidate cost is \(C_A+C_B\), and the candidate multiplicity is \(N_A N_B\). Replace the stored cost and multiplicity when the candidate cost is smaller; add the candidate multiplicity when the costs tie; discard the candidate when its cost is larger.

This is exact because an optimal parent realization with a fixed child-state pair must use cheapest realizations of both child states: a cheaper replacement would preserve the parent profile and reduce its cost. Unique decomposition into child subsets again prevents double counting, including when distinct state pairs yield the same parent state.

At the root, filter states by \(p(r)\ne g\), or by the chosen direction, find the smallest finite stored cost, and sum \(N_{\rm root}(r,p)\) over all qualifying states attaining that cost.

**Zero weights require no exception to the recurrence.** A changing deletion can have optimum cost zero, and it must be counted. Do not search for the least strictly positive cost and do not exclude qualifying zero-cost states. The unchanged empty deletion remains excluded by the endpoint-profile condition, even though its cost is zero. If there is no qualifying state, return cost \(+\infty\) and count zero. In particular this is the result for every change direction on the empty original graph.

### Counting complexity

Only one multiplication and one addition or tie update are added to a child-pair transition. Root coefficient collection takes at most one addition per state. Thus the counting versions retain the \(O_g(n^{2g+6})\) arithmetic-operation bound and \(O_g(n^{g+3})\) stored-word bound.

Every multiplicity counts subsets of a subtree, so it is at most \(2^{|V(G_v)|}\le2^n\). Root coefficients and the total number of minimum-cost changing sets are also at most \(2^n\). Hence every count uses at most \(n+1\) bits. Incorporating exact integer multiplication and addition gives a polynomial bit factor in \(n\), and weighted costs add only polynomial dependence on their encoded input length. The result remains XP in \(g\).

The counting corollary is proved analytically above. The separate whole-profile reference in Section 10 implements it; the original downward checker in Section 9 has narrower scope.

## 9. Exact finite checks and implementation scope

The companion script `sims/cograph-threshold-stability-agent17.py` implements the unweighted minimum-profile recurrence with residual witnesses. Its independent oracle enumerates every selected set in every induced residual and tests the strong-domination coverage condition directly. The oracle does not use the cotree recurrence.

The fresh run covered:

- all labeled cographs through five vertices: \(1,1,2,8,52,472\) graphs at orders \(0,\ldots,5\);
- 24 deterministic sampled cographs at each of orders \(6,7,8\), generated by union/join trees with seed 717;
- 608 graphs in total;
- 26,763 induced residuals and 346,594 selected sets;
- 23,119 DP state/threshold entries, each checked with its actual residual witness;
- all 608 resulting downward-stability answers.

Every check passed. Empty residuals, feasibility, threshold saturation, and changes in minimum deficiency are included in these comparisons. The original full residual has a unique structural realization, so its entire ordinary threshold profile is also checked as part of the table comparison.

The checker stores full bitmask witnesses for convenience on these small graphs; the asymptotic space proof uses constant-size backpointers. The nested-witness corollary and the weighted, entire-profile XP, and counting extensions are analytically proved here but are not implemented or numerically certified by this checker. The adjacent JSON report records the SHA-256 of the exact freshly executed source.


## 10. Implemented full weighted profiles and exact counts

The separate [whole-profile reference](../sims/cograph-profile-counting-agent17.py) implements Sections 7–8. Each state retains the entire capped profile, total residual multiplicity, minimum deletion cost, cheapest-cost multiplicity, and an actual retained-vertex witness. It supports nonnegative integer and rational deletion weights, including zero-cost optima.

Its default cap is g+1. This suffices for full/downward/upward stability, all three change-by-deletion-cardinality polynomials, and counts of all minimum-cost changing sets. The optional `--exact-gamma-spectrum` mode computes the richer bivariate spectrum that distinguishes every exact residual domination number; that separate cap-n pass is **outside** the XP bound in the original g and is not enabled by default.

Fresh exact checks pass on all 536 labeled cographs through five vertices and six deterministic samples at each order six, seven and eight: **554 graphs, 18,699 induced residuals, and 176,008 selected sets**. The oracle directly tests selected-set coverage without cotree recurrences. Every attainable root profile, its count, minimum cost, cheapest-cost count and actual witness is checked. Independently aggregated comparisons include 1,662 objective summaries and 1,662 change polynomials, 111 all-zero-weight cases, and an additional rational-weight case. The [checksum-bound report](../sims/cograph-profile-counting-agent17-checks.json) identifies the exact executed source, SHA-256 `00742a140f5bac25f364f4cbcb133e2a9d3d12d6267ce1c2b28ceec6d55c2954`.

Reproduce with `python3 sims/cograph-profile-counting-agent17.py --selftest` from the problem directory. The reference stores dense profiles and bitmask witnesses for clarity; the compact storage bound in Section 7 uses breakpoint encodings and backpointers. The separate weighted **polynomial** downward table of Section 5 and the nested-order construction of Section 2 remain analytic components; this new reference implements the whole-profile XP route. Finite agreement is supporting evidence, not a replacement for the general proofs.

## Subsequent advance (Agent 29, 2026-12-01)

The [consecutive two-threshold theorem](cograph-two-threshold-agent29.md) eliminates the original-g parameter for full weighted optimization and exact unweighted deletion spectrum counting. It uses a different, closed two-threshold lower predicate rather than independently maximizing profile values; the counterexample in this manuscript remains valid. The subsequent [signed interval-allocation theorem](cograph-weighted-count-agent29.md) also gives polynomial minimum-cost witness counts with unequal weights; the older whole-profile method remains an independent exact algorithm.
