# Ordered marker spines: independent domination has the correct order \(1/r\)

Agent 11, 3 December 2026. **Author analytic partial theorem** on Kalinowski–Leck (2024), [Problem 1](https://arxiv.org/html/2311.05327v2#S4). This strengthens [missing-class spines](missing-class-spines-agent11.md), replacing their logarithmic upper bound by the correct order \(1/r\). The ordered random-block covering idea is due to Pikhurko (2025); the two-marker recursion, sparse tail checksums, and control of unintended simplices below are new proposed contributions. Exact fixed-r minima, independent review and priority remain open.

## Theorem

Let \(I_r(n)=i(G_{r+1,r})\) and \(J_r=\limsup_{n\to\infty} I_r(n)/\binom nr\). Then
\[
\boxed{\displaystyle \limsup_{r\to\infty}r J_r < 8.946.}
\tag{1}
\]
The lower bound \(J_r\ge 2/r-1/r^2\) follows from the known Turán/removal lower bound and \(t(r+1,r)\ge1/r\). Even without those results, counting the two levels gives \(J_r\ge(2r+1)/(r+1)^2\); see Section 5. Thus the dependence on \(r\) is now settled up to an absolute factor, although not the sharp constant or the exact fixed-r value.

Here is an explicit finite-parameter theorem from which (1) follows. Choose a list of block sizes \(k_1,\ldots,k_L\), each at least three, with \(\sum k_t\le r-2\). The first block may instead have size at least two. Set \(K_t=\sum_{s\le t} k_s,\ K_0=0,\ b_t=r-K_t\). Use marker subset size \(d_t=k_t-2\) in each block, with the option of \(d_1=k_1-1\) for the first block only. Choose arbitrary independent-marker probabilities \(p_t\in[0,1]\). Put
\[
u_t=(1-p_t)^{\binom{k_t-1}{d_t}},\qquad
v_t=(1-p_t)^{\binom{k_t}{d_t}}.
\]
Then
\[
\boxed{\displaystyle
J_r\le
\sum_{t=1}^L \left(\prod_{s<t}v_s\right)
\left(1-u_t+\frac{u_t-v_t}{b_t}\right)
+\prod_{s=1}^L v_s.}
\tag{2}
\]
The empty list gives the trivial bound one. All asymptotics below take \(n\to\infty\) for fixed parameters first.

## 1. Ordered marker construction

Order vertices \(1,\ldots,n\). For each stage \(t\), independently choose a random family \(M_t\subseteq\binom{[n]}{d_t}\), including every \(d_t\)-set independently with probability \(p_t\). A set is marked at stage \(t\) if it contains a member of \(M_t\). Marker families are global for each stage, not dependent on preceding prefixes; this is important for the deletion argument.

For an ordered \(r\)-set \(A=(a_1<\cdots<a_r)\), process stages \(t=1,\ldots,L\):
* If the short block \((a_{K_{t-1}+1},\ldots,a_{K_t-1})\) is marked at \(t\), declare \(A\) **blocked at stage \(t\)** and stop.
* Otherwise, if the full block through \(a_{K_t}\) is marked at \(t\), declare \(A\) **dense at stage \(t\)** and stop.
* Otherwise continue.
If all full blocks are unmarked, declare \(A\) blocked at terminal stage \(L+1\).

For a nonempty ordered set \(Z\) with minimum \(y\), define its tail checksum to vanish when
\[
\chi(Z):=\sum_{z\in Z}(z-y)\equiv0\pmod{n-y+1}.
\]
For \(1\le s\le L\), let \(T_s(A)=(a_{K_s},\ldots,a_r)\); its length is \(b_s+1\ge3\). Include every dense set in a preliminary \(r\)-graph \(H_0\). Include a blocked set of depth \(t\) only if \(\chi(T_s(A))=0\) for at least one \(1\le s\le\min(t,L)\). Note the restriction to earlier or current checks, not later ones.

Let \(\mathcal C\) be the complete \((r+1)\)-simplices of \(H_0\), and \(H\) the union of their \(r\)-faces. The complete simplex family of \(H\) is exactly \(\mathcal C\); every edge of \(H\) is in a simplex. Hence the complement of \(E(H)\) in the \(r\)-level, together with \(\mathcal C\), is an independent dominating set of size \(\binom nr-e(H)+|\mathcal C|\).

## 2. Nearly every dense set has a complete extension

Suppose \(A\) is dense at stage \(t\). Its final \(b_t\) vertices after position \(K_t\) have minimum \(y\) and form a tail \(Z_0\). Add the unique \(x\in[y,n]\) such that
\[
(x-y)+\sum_{z\in Z_0}(z-y)\equiv0\pmod{n-y+1}.
\]
If \(x\) is not already in \(A\), the resulting \(C\) has unchanged first \(K_t\) positions and a tail \(Z=Z_0\cup\{x\}\) of size \(b_t+1\) with vanishing checksum.

For any face of \(C\) obtained by deleting a tail vertex (after position \(K_t\)), the full and short blocks through stage \(t\) are unchanged; this face is dense. For a face obtained by deleting within the first \(K_t\) positions, its short block at any stage \(s<t\) is a subset of the original full block of \(C\) at that stage. This follows by checking whether the deleted index is before, inside, or after the block: the short block either drops the first original position, drops the deleted position, or drops the last original position. These original full blocks are unmarked, so no such face can be blocked at a stage \(s<t\). It may be dense earlier; if blocked, its depth is at least \(t\). Its tail \(T_t\) is exactly \(Z\), hence its allowed stage-\(t\) checksum vanishes. All faces belong to \(H_0\), so \(C\in\mathcal C\) and \(A\in E(H)\).

The exceptional collisions \(x\in A\) occur for only \(O_r(n^{r-1})\) possible \(A\), uniformly in marker choices. If \(x=y\), the checksum equation determines one of the other \(b_t-1\ge1\) tail vertices uniquely modulo \(n-y+1\) after prescribing the remaining entries. If \(x\) equals a different tail vertex, it instead gives an equation with coefficient two in that vertex's offset, with at most two solutions. Sum over finitely many stages and collision positions. No earlier prefix vertex can collide because it is smaller than \(y\).

## 3. Bound all complete simplices, not only constructed ones

This is the principal obstruction to converting a Turán covering into an independent dominating set. We give a uniform count of all exceptional simplices.

For an ordered \((r+1)\)-set \(C=(x_1<\cdots<x_{r+1})\), let \(t\) be the first stage where its full block is marked, or \(L+1\) if none. At a nonterminal stage \(t\), choose a marker inside that block. Deleting any one of the \(k_t-d_t\) other vertices yields a face blocked at stage \(t\): previous blocks are unchanged, and the short block contains that marker. At \(t\ge2\) there are two such distinct deletions; at \(t=1\) there is at least one. At terminal stage \(L+1\), deleting any two distinct vertices after position \(K_L\) yields two terminal-blocked faces. Call these canonical blocked faces.

**Two independent equations are lower order.** For a face \(A=C-x_j\) with a vanishing allowed checksum \(T_s(A)\), its checksum support is a set of positions of \(C\):
* If \(j\le K_s\), the support is \(\{K_s+1,\ldots,r+1\}\).
* If \(j>K_s\), it is \(\{K_s,\ldots,r+1\}\setminus\{j\}\).

Write \(y\) for the vertex at the smallest support position, and \(m=b_s+1\) for its support size. The equation has the form
\[
\sum_{z\in T_s(A)\setminus\{y\}}z-(m-1-h)y=h(n+1)
\]
for some integer \(1\le h\le m-2\): every offset is positive and less than the modulus, and their sum is a positive multiple of it. The coefficient of \(y\) is nonzero, and every other support coefficient is one. Thus distinct support sets yield two nonproportional real coefficient vectors. For fixed deleted positions, stages and integers \(h\), fixing the other \(r-1\) variables determines the two remaining variables uniquely (if a solution exists), by a nonzero two-column minor. There are finitely many patterns for fixed \(r\), so at most \(O_r(n^{r-1})\) ordered \(C\) satisfy any such pair of equations, independently of markers.

Two distinct deletion faces can have the same support only at the same stage \(s\) (different stages have different lengths), and when both deleted positions are at most \(K_s\). In particular, if both canonical deletions lie in the first marked block \(t\ge2\), their allowed stages are at most \(t\), and equality of support forces \(s=t\) for both. At terminal depth the canonical deletions are after \(K_L\), so their supports must be distinct.

It follows that, apart from \(O_r(n^{r-1})\) exceptional \(C\), every complete simplex is nonterminal and has
\[
\chi(C_{>K_t})=0.
\tag{3}
\]
At \(t=1\), even one canonical blocked face suffices, since its only allowed checksum is stage one, giving (3). At \(t\ge2\) use the two canonical faces and the support argument. Terminal cliques are lower order.

There is an additional useful necessary condition. If the short block of \(C\) at its first marked stage \(t\) is itself marked, then deleting any tail vertex gives another blocked face of depth \(t\). Pair one such tail deletion with a canonical deletion inside block \(t\). They cannot have equal support at any allowed stage \(s\le t\), because the tail-deleted index is greater than \(K_t\). Such complete simplices are also lower order. Therefore leading cliques satisfy (3), all previous full blocks unmarked, and the current full block marked but its short block unmarked.

**Checksum clique counting.** For fixed \(t\), let \(Q_t\) be the family of all \((r+1)\)-sets satisfying (3), regardless of marks. From any such \(C\) delete any tail vertex except the minimum of the tail, giving \(b_t\) choices. The resulting \(r\)-set retains its first \(K_t\) vertices and its tail minimum; the missing vertex is uniquely recovered by the congruence in Section 2. This is an injection from pairs \((C,\text{deleted nonminimum tail vertex})\) to \(r\)-sets. Hence
\[
|Q_t|\le\frac{\binom nr}{b_t}.
\tag{4}
\]

## 4. Average over markers and optimize

For every fixed \(r\)-set \(A\), the probability it is blocked at stage \(t\) equals \(\prod_{s<t}v_s(1-u_t)\). Its terminal-block probability is \(\prod_{s=1}^L v_s\). This uses the independence of marker families across stages and the fact that an unmarked full block also has unmarked short block. The probabilities of short and full unmarked blocks are exactly \(u_t,v_t\).

For each fixed \(C\in Q_t\), the probability that all earlier full blocks are unmarked and stage \(t\) is full-marked/short-unmarked is \(\prod_{s<t}v_s(u_t-v_t)\). By (4), the expected normalized clique count is bounded by the sum of those probabilities divided by \(b_t\), plus \(O_r(1/n)\). Section 2 bounds the expected uncovered fraction by the blocked fraction plus \(O_r(1/n)\). Averaging their sum proves (2). The bound is valid for each sufficiently large \(n\), without a restriction on subsequences.

### Asymptotic constant

Let \(D_R\) be the infimum of (2) over lists using double markers (subset size \(k-2\)) at every stage, including the empty list. For \(3\le k\le R-2\), choose a first block of size \(k\) with marker probability \(p\); the residual list has lower rank \(R-k\). The bound obeys
\[
D_R\le 1-u+\frac{u-v}{R-k}+vD_{R-k},\qquad
u=(1-p)^{k-1},\ v=(1-p)^{\binom k2}.
\]
For fixed \(\beta\in(0,1),c>0\), take \(k=\lfloor\beta R\rfloor\) and \(p=c/\binom k2\) for sufficiently large \(R\). Then \(R(1-u)\to2c/\beta\), \(v\to e^{-c}\) and \(u\to1\). If \(e^{-c}<1-\beta\), the recurrence first shows \(RD_R\) is bounded by induction: for all sufficiently large \(R\) the inhomogeneous term of the multiplied recurrence is bounded and the coefficient of \((R-k)D_{R-k}\) is uniformly below one. Taking limsups then gives
\[
D_*:=\limsup_{R\to\infty}RD_R
\le \frac{2c/\beta+(1-e^{-c})/(1-\beta)}{1-e^{-c}/(1-\beta)}.
\tag{5}
\]
Choose \(\beta=5/9,c=2\). The right side is \(13.149609\ldots<13.15\).

For the first block only use single markers (size \(k-1\)), \(k=\lfloor\beta_1 r\rfloor\), \(p=c_1/k\). The residual uses the double-marker bound. Now \(r(1-u)\to c_1/\beta_1\) and \(v\to e^{-c_1}\); by (2),
\[
\limsup_{r\to\infty}r J_r
\le \frac{c_1}{\beta_1}+
\frac{1+(D_*-1)e^{-c_1}}{1-\beta_1}.
\tag{6}
\]
Taking \(\beta_1=11/20,\ c_1=27/10\) proves the stated \(8.946\) bound. All numerical inequalities can be checked rationally: \(e^{-2}<0.13534\) by the Taylor sum for \(e^2\) through degree 10, and \(e^{-2.7}<0.06721\) by the sum through degree 11. In (5) with \(\beta=5/9,c=2\), substituting the upper bound for \(e^{-2}\) gives \(1829097/139097<13.15\). In (6) with \(D_*=13.15\), substituting \(0.06721\) gives \(88565233/9900000<8.946\).

The [diagnostic](../sims/ordered_marker_spines_agent11.py) tests the coverage and all-clique support argument for 35 seeded finite cases, and optimizes the finite-r bound (2) numerically by a one-dimensional recurrence. For tail rank \(b=R-k\), write \(v=u^\nu\), where \(\nu=k/2\) for double markers and \(\nu=k\) for the first single marker. The expression to minimize is \(1-(1-1/b)u+(D_b-1/b)u^\nu\), with explicit constrained minimizer on \(0\le u\le1\). The displayed analytic constant does not depend on these numerical optimizations.

## 5. Comparison and scope

The standard lower bound from [Kalinowski–Leck (2024), Eq. (1)](https://arxiv.org/html/2311.05327v2) is \(J_r\ge1-(r-1)\pi(K_{r+1}^{(r)})/r\). The classical \(1-\pi\ge1/r\) gives \(J_r\ge2/r-1/r^2\). There is also a short direct lower bound without any Turán densities: for lower selected family size \(a\), upper selected size \(b\), put \(N=\binom nr\). Every upper set is either selected or contains a selected lower face, giving \(b+(n-r)a\ge\binom n{r+1}\). Every lower set is selected or covered by an upper selection, giving \(a+(r+1)b\ge N\). Since the all-lower family is a dominating set, restrict to \(a+b\le N\), which implies \(a\ge N/(r+1)-O_r(N/n)\). Substituting into the second inequality yields \(a+b\ge (2r+1)N/(r+1)^2-O_r(N/n)\).

Pikhurko, *Constructions of Turán systems that are tight up to a multiplicative constant*, Advances in Mathematics 464 (2025), 110148, [DOI](https://doi.org/10.1016/j.aim.2025.110148), [open PDF](https://pikhurko.github.io/E/Pikhurko25am.pdf), proved \(t(r+1,r)\le(4.911+o(1))/(r+1)\) (Theorem 1.1), using ordered recursive blocks with random \((k-1)\)-markers. His result concerns Turán covering, not independent domination; simply complementing a Turán system gives no complete simplices to dominate its retained \(r\)-faces. Our construction uses a second marker deletion at each noninitial stage to suppress unwanted leading cliques, while the variable-modulus checksum completes dense sets within the ordered tail. The full argument above establishes the correct high-uniformity order for independent domination.

This is a material partial resolution of the gap in Problem 1, but not the exact fixed-r optimum, and no new verified-original count is asserted. Scoped independent-domination searches found no direct analogue of this recursive sparse-tail method; priority and independent review remain pending.
