# Missing-class spines: leading coefficient one in high-uniformity independent domination

Agent 11, 3 December 2026. **Author analytic partial result**, strengthening [modular-class spines](modular-class-spines-agent11.md). It adapts Frankl–Rödl's missing-class Turán covering to a sparse algebraic completion, and bounds even the unintended complete simplices. Fixed-r exact minimum, novelty assessment and independent review remain open.

## Theorem

Let \(I_r(n)=i(G_{r+1,r})\). For integers \(r\ge3,\ 2\le q\le r\), define
\[
p_0(k)=(1-1/q)^k,\quad p_1(k)=\frac{k}{q}(1-1/q)^{k-1},\quad
p_{01}(k)=\frac{k}{q}(1-2/q)^{k-1}.
\]
Put \(L=\lceil q/2\rceil\) and \(P=\min\{1,\binom qL(1-L/q)^{r+1}\}\). Then
\[
\limsup_{n\to\infty}\frac{I_r(n)}{\binom nr}
\le \frac1q+p_0(r)+2p_1(r)+(q-1)p_{01}(r)
+\frac{1+2q[p_0(r+1)+p_1(r+1)]+qP}{r+1}.
\tag{1}
\]
In particular, taking \(q=\lfloor r/(\log r+\log\log r)\rfloor\) gives
\[
\boxed{\displaystyle
\limsup_{n\to\infty}\frac{I_r(n)}{\binom nr}
\le\frac{\log r+\log\log r+O(1)}{r}
\qquad(r\to\infty).}
\tag{2}
\]
The two limits are taken successively. This halves the leading coefficient in the first modular-class theorem. The bound is constructive and independent of any unresolved Turán density.

## 1. Construction

Let \(n=qm\), with classes indexed by \(\mathbb Z_q\), and label the \(m\) vertices in each class distinctly by \(\mathbb Z_m\). For any set \(A\), let \(d(A)\) be its number of missing classes, \(s(A)=\sum_{(h,x)\in A}h\bmod q\), and \(T_d=\{0,-1,\ldots,-d\}\subseteq\mathbb Z_q\). Define the checksum
\[
t_d(A)=\sum_{(h,x)\in A,\ h\notin T_d}x\pmod m.
\]
Choose an offset \(j\in\mathbb Z_q\). An \(r\)-set \(A\) is **dense** if \(s(A)+j\) modulo \(q\) is outside the interval \([0,d(A)]\). Include all dense sets in \(H_0\). Also include a nondense set (called a sparse face) if it has at least one vertex outside \(T_{d(A)}\) and \(t_{d(A)}(A)=0\). The nonempty checksum condition is essential.

Let \(\mathcal C\) be the complete \((r+1)\)-simplices of \(H_0\); let \(H\) be the union of their \(r\)-faces. The complete simplex family of \(H\) is exactly \(\mathcal C\). As in the previous theorem,
\[
D=\left(\binom{[n]}r\setminus E(H)\right)\cup\mathcal C
\]
is an independent dominating set: every edge of \(H\) has a selected upper neighbor, every unselected upper set has a missing face, and no selected upper set meets a selected lower face. Thus we must bound the uncovered fraction of \(r\)-sets and the normalized size of \(\mathcal C\).

## 2. Dense coverage with missing classes allowed

Call a dense \(r\)-set \(A\) good if there is no singleton class (class meeting \(A\) in exactly one vertex) in \(T_{d(A)+1}\), interpreted modulo \(q\). Write \(d=d(A)\). The unique target class
\[
i=-s(A)-j\pmod q
\]
lies outside \(T_d\), by density. Add one vertex of class \(i\), obtaining \(C\) with \(d'=d(C)\in\{d-1,d\}\). Choose its label \(x=-t_{d'}(A)\), which forces \(t_{d'}(C)=0\) because \(i\notin T_{d'}\). If the selected vertex already occurs in \(A\), this completion fails. The number of such failures is \(O_{r,q}(m^{r-1})\): fix the class type and an existing vertex of class \(i\). Equality between its label and the requested one is an equation \(2x=b\) after prescribing the other labels, with at most two solutions modulo \(m\).

Otherwise \(C\) is a complete simplex. Indeed \(s(C)+j=0\). Removing a vertex of a class \(h\) with multiplicity at least two leaves the same \(d'\). Its face is nondense precisely when \(h\in T_{d'}\), in which case deleting that vertex does not change the checksum, and the added class \(i\) still supplies an outside vertex. All those faces are present. Removing a singleton class \(h\) increases the missing count to \(d'+1\), and is nondense only if \(h\in T_{d'+1}\). There are no singleton classes in that interval: existing singleton classes are excluded by goodness; if adding \(i\) creates a singleton then \(d'=d-1\) and \(i\notin T_d=T_{d'+1}\). So those faces are dense. Consequently \(A\in E(H)\) for every good \(A\) except the lower-order collisions.

For iid uniform class labels of an ordered \(r\)-tuple, let \(d\) and \(U\) denote the number of missing and singleton classes, respectively. Averaging the offset \(j\) uniformly, the nondense probability for every class word is exactly \((d+1)/q\). Its expectation is \(1/q+p_0(r)\). Conditional on \(d,U\), the singleton locations are exchangeable among the \(q\) classes; the chance a singleton lies in \(T_{d+1}\) is at most \((d+2)U/q\). The expectation of this last expression is
\[
2p_1(r)+(q-1)p_{01}(r),
\]
since \(E[U]/q=p_1(r)\) and \(E[dU]/q=(q-1)p_{01}(r)\) by counting a specified singleton and a different specified empty class. The same probabilities apply asymptotically to unordered distinct vertex sets in equal classes; repeated vertices contribute \(O_{r,q}(m^{r-1})\). Thus the first four terms of (1) bound the expected uncovered fraction.

## 3. Count all complete simplices, including unintended ones

For any class word of \(C\) with \(r+1\) positions, write \(d=d(C)\), \(b=s(C)+j\) modulo \(q\). The interval of classes \(W=\{b,b-1,\ldots,b-d\}\) has \(d+1\) elements, so one is occupied. Removing a vertex in that class gives a nondense face, since its missing count is at least \(d\). This is the classical Frankl–Rödl Turán covering rule. If \(C\) is a clique, the chosen face has a genuine nonempty checksum; for fixed class word and offset there are at most \(m^r\) ordered label assignments satisfying that one linear equation. If no such outside variable exists, there are no cliques.

We can bound the number of eligible offsets sharply. Assume \(2d<q\), and let \(Z\) be the number of classes containing at most one vertex of \(C\). If \(b=0\), retain this offset. If \(b\notin T_d\), choose \(h=b\), which is outside \(T_d\) and in \(W\). If \(b\in T_d\setminus\{0\}\), choose \(h=b-d\); since \(2d<q\), this is again outside \(T_d\) and in \(W\). If the chosen class \(h\) has at least two vertices, their two deletions give nondense faces with unchanged missing count \(d\), both with checksum over classes outside \(T_d\). The two equations force the deleted labels to coincide, impossible within a class. Therefore a clique is possible only if \(h\) is empty or singleton. In each of the two cases the map \(b\mapsto h\) is injective, so there are at most \(1+2Z\) eligible offsets. If \(2d\ge q\), simply allow all offsets.

For iid uniform class words of length \(r+1\), \(E Z=q[p_0(r+1)+p_1(r+1)]\). By union bounding over specified missing classes, \(\Pr(2d\ge q)\le P\). It follows that
\[
E_j|\mathcal C|
\le \frac{q^{r+1}m^r}{(r+1)!}
\left(\frac{1+2 E Z}{q}+P\right).
\]
We have counted ordered words and labelings, divided by \((r+1)!\); even when some words admit no distinct vertices this only overcounts. Dividing by \(\binom{qm}r\) gives precisely the final term of (1), asymptotically. In particular there is no uncontrolled \(m^{r+1}\) contribution from unintended cliques.

Averaging the sum of uncovered lower sets and upper cliques over \(j\) now proves (1) on multiples of \(q\). For all \(n\), set \(m=\lfloor n/q\rfloor\) and make the remaining fewer than \(q\) vertices isolated in \(H\); no new clique arises, and lower-order terms vanish. This establishes (1).

## 4. High-uniformity asymptotic

For large \(r\), set \(q=\lfloor r/(\log r+\log\log r)\rfloor\) and \(\lambda=r/q=\log r+\log\log r+O((\log r)^2/r)\). Then
\[
p_0(r)\le e^{-\lambda}=O((r\log r)^{-1}),\qquad
p_1(r)\le\lambda e^{-\lambda+1/q}=O(r^{-1}).
\]
Also \((q-1)p_{01}(r)\le q\lambda e^{-2\lambda+2/q}=O(1/(r(\log r)^2))\), and \(P\le2^{q-r-1}\) is exponentially small. The analogous estimates hold with \(r+1\) in place of \(r\), so the entire last term of (1) is \(O(1/r)\). Since \(1/q=\lambda/r\), equation (2) follows.

## 5. Exact asymptotic coefficient for fixed parameters

There is a stronger computable version of the construction which avoids the union bounds in (1). For a class count vector \(c=(c_0,\ldots,c_{q-1})\) of sum \(r+1\), list all nondense deletions (according to their exact missing count). A nondense deletion with no outside variable makes the type impossible. Two deletions from the same class of multiplicity at least two, if that class is outside the ignored interval, are incompatible by the distinct-label condition. Otherwise all sparse checksum equations have supports which are unions of entire classes: for a singleton deletion its whole class is removed, and for a repeated deletion its class is ignored.

Call a type rank-one if all these supports are identical and nonempty. Such a type has exactly \(m^r/\prod c_i!+O_{r,q}(m^{r-1})\) unordered cliques, since its one nonempty linear checksum leaves \(r\) labels free before excluding repeated vertices. Any other possible type has two distinct nonempty binary support vectors; these possess a two-column minor of determinant \(1\) or \(-1\), so the two congruences have at most \(m^{r-1}\) ordered solutions over \(\mathbb Z_m\), even for composite \(m\). Thus only rank-one types contribute to the leading clique count.

For each dense \(r\)-set type \(a\), it has asymptotically full coverage exactly when it can be extended in a class \(i\) so that \(c=a+e_i\) is rank-one and \(i\) belongs to its common support. This suffices by solving for the added label and excluding the lower-order collisions. If \(i\) is not in the support, the labels of \(a\) must themselves satisfy a nontrivial equation, covering only \(O(m^{r-1})\) of that type. All non-rank-one cliques together also cover only \(O(m^{r-1})\) faces. Sparse \(r\)-sets themselves have lower-order count.

Consequently, if \(R\) is the family of rank-one clique count vectors and \(B\) the dense \(r\)-set count vectors with a supported extension, the normalized size of this particular independent dominating set converges to
\[
1-\frac{r!}{q^r}\sum_{a\in B}\frac1{\prod a_i!}
+\frac{r!}{q^r}\sum_{c\in R}\frac1{\prod c_i!}.
\tag{3}
\]
The [exact diagnostic](../sims/missing_class_spines_agent11.py) enumerates these integer types and checks the structural lemmas directly on finite equal-class vertex sets. Selected improved upper coefficients (rounded upward):

| r | q | j | coefficient |
|---:|---:|---:|---:|
| 7 | 3 | 1 | 0.627115 |
| 8 | 4 | 3 | 0.574199 |
| 10 | 4 | 3 | 0.493016 |
| 12 | 4 | 1 | 0.429888 |
| 16 | 5 | 4 | 0.344036 |
| 20 | 5 | 1 | 0.288479 |
| 30 | 5 | see diagnostic | see diagnostic |

The finite graph check enumerated all offsets for fifteen small (r,q,m) triples, checking the guaranteed completions, necessary clique type condition, rank-one characterization and closure. The proofs of (1)–(3) do not depend on computational verification.

## Attribution and scope

The dense-type complement is the classical missing-class construction of Frankl and Rödl, *Lower bounds for Turán's problem*, Graphs and Combinatorics 1 (1985), 213–216, as reproduced in Sidorenko's *What we know and what we do not know about Turán numbers*, Graphs and Combinatorics 11 (1995), Construction 3. This covering rule alone makes a simplex-free r-graph; it is not an independent dominating set of the two-level graph. The new ingredient here is the class-count-dependent checksum, its completion rule, and the offset-averaged bound on all cliques. The earlier Sidorenko ordinary Turán-covering estimate \((1/2+o(1))\log r/r\) does not by itself establish the analogous independent-domination bound. A scoped search located no independent-domination result with this missing-class completion, but comprehensive novelty and independent review remain pending. The exact fixed-uniformity problems are not solved. No new verified-original count.
