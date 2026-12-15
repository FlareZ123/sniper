# Forced Callan-successor prefixes when the prefix before 1 is decreasing

**Status:** proved structural result for a substantial subfamily of 23-1-4 avoiders; not a solution of the general direct-successor problem.

Let \(P=L1R\) be a 23-1-4-avoiding permutation, where \(L\) is the prefix before the minimum entry 1. Assume \(L\) is decreasing (the empty prefix is allowed). Write \(L+1\) for the sequence obtained by increasing every entry of \(L\) by one. Let \(k=\operatorname{rmin}(P)\), which equals the number of root children of \(\Psi(P)\).

## Theorem 1: the rightmost branch

If \(m=|L|\), the rightmost root child of \(\Psi(P)\) is a path with successive labels
\[
\operatorname{sort}(L)-1,\ n,
\]
where the first \(m\) labels are the entries of \(L\), decreased by 1, arranged in increasing order, and \(n\) labels the terminal leaf. In particular, if \(L=\emptyset\), the rightmost root child is the single leaf labelled \(n\).

## Theorem 2: forced prefixes of every transported successor

Let \(Q\) range over the exact Beaton--Britt successor set
\[
\operatorname{Succ}_{BB}(P)=
\{\Lambda(T'):T'\in\Omega_T(\Psi(P))\}.
\]
Classify a Callan growth operation as **right-branch-reaching** when its selected nonempty interval of root children ends at the rightmost root child.

- If the interval does not reach the rightmost root child (including the operation that adds a new left leaf), then \(Q\) begins with
  \[
  (L+1,\ 1).
  \]
- If the interval reaches the rightmost root child, then \(Q\) begins with
  \[
  (L+1,\ 2).
  \]

There are exactly \(1+\binom{k}{2}\) operations of the first type and \(k\) of the second type. Thus the theorem specifies the first \(m+1\) entries of every successor, as well as the exact multiplicity of each forced prefix.

For layered permutations \(P_{\mathbf a}=\delta_{a_1}\oplus\cdots\oplus\delta_{a_k}\), the prefix \(L\) is \(a_1(a_1-1)\cdots2\). The rightmost branch is therefore the path \(1,2,\ldots,a_1-1,n\), and the successor prefixes reduce to
\[
(a_1+1,a_1,\ldots,3,1)
\quad\text{or}\quad
(a_1+1,a_1,\ldots,3,2).
\]

## Proof

Write \(m=|L|\). Since \(L\) is decreasing, its standardization is the decreasing permutation \(\delta_m=m(m-1)\cdots1\). The recursive definition of \(\Psi\) takes
\[
V=\Psi(\delta_m),\qquad U=\theta(\Psi(\overline R)),
\]
and forms \(U\cdot V\), attaching \(V\) as the new rightmost root child of \(U\).

For every \(m\ge0\), \(\Psi(\delta_m)\) is the increasing labelled path \(0\to1\to\cdots\to m\). This follows by induction: in the factorization of \(\delta_m\) around its minimum, the left part standardizes to \(\delta_{m-1}\), the right part is empty, and the product attaches the inductive path as the sole child of the one-node tree. The base cases are the defining ones.

In the product \(U\cdot V\), the labels inherited from \(V\), other than the terminal rightmost leaf, are the entries of \(L\) decreased by 1. Their increasing order along the path is therefore \(\operatorname{sort}(L)-1\), and the terminal leaf receives label \(n\). This proves Theorem 1.

Now apply one operation of \(\Omega_T\). Every old label increases by 1. If the operation is a new left leaf or an interval among the first \(k-1\) root children, the rightmost root-child subtree remains the shifted path, with labels \(L,n+1\). The first inverse split in \(\Lambda\) therefore contributes the decreasing left factor \(L+1\), followed by the global pivot 1. This gives the first prefix.

If the selected interval ends at the rightmost root child, the new rightmost root child is the inserted node labelled 1, and its rightmost child is the shifted path. Applying the same inverse split inside this new subtree first contributes the same decreasing factor \(L+1\), but its local pivot is 2. This gives the second prefix.

Finally, the leaf operation contributes one operation of the first type. Among the \(k\) root children, the number of nonempty intervals contained in the first \(k-1\) children is \(\binom{k}{2}\), while exactly \(k\) intervals end at the rightmost child. The counts follow. \(\square\)

## What this does and does not solve

The theorem is stronger than the five-statistic update for \(\pi_1(P)\): it fixes an entire prefix of every exact Callan-tree successor and partitions the successor family by the selected root-child interval. It applies whenever the prefix before 1 is decreasing, not only to layered permutations.

It does **not** determine the remaining suffixes, so it is not a direct permutation-only succession rule. The remaining task is to express those suffixes from the interval operation without constructing the full Callan tree.


## Corollary: the complete rule when there is one right-to-left minimum

If \(P=L1\) (equivalently, \(\operatorname{rmin}(P)=1\)), no monotonicity assumption on \(L\) is needed. The exact successor set is
\[
\boxed{\operatorname{Succ}_{BB}(P)=
\{(L+1)\,1\,2,\ (L+1)\,2\,1\}.}
\]

Indeed, \(\Psi(P)\) has just one root child, namely \(V=\Psi(\overline L)\). There are exactly two Callan growth operations. Adding a new left leaf leaves \(V\) as the rightmost root-child subtree; its inverse image is \(L+1\), followed by the global pivot 1 and the new right suffix entry 2. Inserting a new node over the sole root child makes that node the rightmost root child; the inverse split inside it gives \(L+1\) followed by its local pivot 2, and the global pivot 1 follows. This proves both permutations and exhausts the two operations.

This solves the exact succession rule on the entire one-right-to-left-minimum subfamily, including cases where \(L\) is not decreasing. The finite audit checks this formula for every such avoider through size 7.

## Theorem 3: the complete rule with two right-to-left minima

For a 23-1-4 avoider \(P=L1R\) with \(\operatorname{rmin}(P)=2\), the four exact successors are
\[
\begin{aligned}
 &(L+1)\,1\,2\,(R+1),\\
 &(L+1)\,1\,(R+1)\,2,\\
 &(L+1)\,2\,(R+1)\,1,\\
 &(L+1)\,2\,1\,(R+1).
\end{aligned}
\]
No monotonicity condition is imposed on \(L\) or \(R\).

**Proof.** Since \(R\) has exactly one right-to-left minimum, its standardization ends in 1. Hence \(\Psi(\overline R)\) has one root child. The map \(\theta\) preserves root degree, so \(U=\theta(\Psi(\overline R))\) also has one root child. The Callan tree \(T=\Psi(P)=U\cdot V\) therefore has exactly two root children, the one from \(U\) followed by \(V=\Psi(\overline L)\).

We use the following elementary inverse-split observation. If \(U\) has one root child, write \(\rho=\Lambda(\phi(U))\). There are exactly two growth operations on \(U\): add a new left leaf, or put a new root child above its sole root child. Directly applying the inverse definitions gives, respectively,
\[
\Lambda(\phi(U_{\mathrm{leaf}}))=1\,(\rho+1),
\qquad
\Lambda(\phi(U_{\mathrm{parent}}))=(\rho+1)\,1.
\]
For the first identity, \(\phi\) removes the new left leaf and leaves the old tree together with the new rightmost sentinel; \(\Lambda\) then splits off that sentinel. For the second, \(\phi\) contracts the new parent and then reinserts it above the unique root child of \(\phi(U)\); the inverse product split places the new value at the end. This proves the observation.

Now \( \rho=\Lambda(\phi(U))=\Lambda(\Psi(\overline R))=\overline R\). In the ambient permutation, the local value 1 in the observation is the new value 2, and the remaining standardized values map order-preservingly to \(R+1\). Thus the two operations on \(U\) contribute suffixes \(2(R+1)\) and \((R+1)2\).

There are four operations on the two-root-child tree \(T\). The left-leaf operation and the interval consisting only of the first root child do not reach \(V\); splitting off \(V\) contributes \(L+1\), then the global pivot 1, followed by the two suffixes just obtained. They give the first two displayed permutations. The interval consisting only of \(V\), and the interval consisting of both root children, do reach \(V\); the new parent of \(V\) contributes the local pivot 2 after \(L+1\), while the remaining part contributes \(R+1\) on the appropriate side of the global pivot 1. These give the last two displayed permutations. The four intervals/leaf operations exhaust \(\Omega_T\). \(\square\)


## Source and reproducibility

The recursive maps and growth operation are those of Beaton and Britt, *23-1-4 avoiding permutations and the powered Catalan numbers*, arXiv:2612.16039v1, Definitions 3--7 and Section 6.1.

The colocated checker transcribes \(\theta,\phi,\Psi,\Lambda,\Omega_T\). Its layered audit checks all 255 layered parents of sizes 1--8 and 3,071 successors. Its general audit enumerates all 3,893 23-1-4 avoiders of sizes 1--7, checks \(\Lambda(\Psi(P))=P\), and checks the rightmost-branch and forced-prefix statements for all 2,075 avoiders whose prefix before 1 is decreasing, covering 16,958 successor trees. It also checks the exact \(k=1\) and \(k=2\) formulas on every relevant avoider through size 7, together with Callan validity, distinctness, 23-1-4 avoidance, and \(\theta(\phi(T))=T\) on generated successors. These finite computations corroborate the all-size proofs; they do not replace them.
