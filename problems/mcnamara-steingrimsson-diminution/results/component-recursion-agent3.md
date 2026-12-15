# Exact connected-component recursion for decomposable permutation intervals

Agent 3, 2026-12-15. Companion theorem to the complete affirmative Q9.1 proof ([exact original manuscript](results/diminution-agent3.md), Git blob 66351bb8746a63c4d558037a66ea0da6165a0cb8). This is an author-level strengthening; independent mathematical review and external priority clearance are pending.

Let \(c(\sigma,\tau)\) denote the number of connected components of the undirected comparability graph of the nonempty open classical permutation pattern interval. Assume \(\sigma\le\tau\), both endpoints decomposable and \(r=|\tau|-|\sigma|\ge3\).

**Theorem.** If the endpoints have a common first indecomposable direct-sum block \(\alpha\), write \(\sigma=\alpha\oplus A\), \(\tau=\alpha\oplus B\). Then
\[
c(\sigma,\tau)=c(A,B)+{\bf1}_{B=\sigma}.
\]
There is the reverse-complement symmetric statement for a common last block, with the extra component occurring exactly when the top is the bottom followed by the common last block. If neither extreme block matches, the original interval is connected.

Consequently, the component count of any such interval can be determined recursively by removing a matching first or last indecomposable block, adding one in the indicated exceptional case, stopping at an interval with neither match (count one) or when an endpoint is indecomposable (a residual instance of the general connectivity problem). Rank is invariant under each removal.

## 1. Retraction onto the reduced interval

Put \(a=|\alpha|\). For any pattern \(x\) of length at least \(a\), let \(D_a(x)\) be the standardization of the word obtained by deleting its first \(a\) positions. The map \(D_a\) is order-preserving wherever defined: if \(x\le y\) via increasing position indices \(i_1<\cdots<i_{|x|}\), then \(i_k\ge k\), so the positions realizing the suffix of \(x\) after its first \(a\) letters all belong to the suffix of \(y\) after its first \(a\) letters. Their relative order is unchanged.

Since \(D_a(\sigma)=A\) and \(D_a(\tau)=B\), strict interval lengths imply that \(D_a\) maps \((\sigma,\tau)\) to \((A,B)\). Conversely \(J(x)=\alpha\oplus x\) is an order-preserving map from \((A,B)\) to \((\sigma,\tau)\), and \(D_aJ=\mathrm{id}\). Thus distinct connected components of the reduced interval cannot merge under \(J\). This is a direct proof of the augmentation implication in this setting; no new priority claim is made for that implication alone.

## 2. Nonexceptional case \(B\ne\sigma\)

An occurrence of \(\sigma\) in \(\tau\) either uses the entire first \(\alpha\) of the top or uses none of it. Indeed the selected initial pattern must be a direct-sum prefix of \(\sigma\), whose shortest nonempty factor has length \(a\). Hence if even one top-prefix position is used, all \(a\) must be used.

Every occurrence omits a position of \(B\) in the nonexceptional case. An occurrence using all of \(\alpha\) cannot also use all of \(B\), by the positive rank; one using none of \(\alpha\) can use all of \(B\) only if \(B=\sigma\).

Move the occurrence's first factor to the initial \(\alpha\) of the top, retaining the positions realizing \(A\). This gives a full-prefix occurrence retaining the omitted suffix position. The common-omission lemma of the original manuscript connects the occurrence's atom component to that of its full-prefix replacement. Every atom extending a full-prefix occurrence belongs to the image of \(J\): it retains the full top prefix, and its remaining pattern is an atom in the reduced interval. Every interval vertex lies above an atom arising from an occurrence. Thus every original component contains a vertex in the image of \(J\).

The preceding retraction shows that two distinct reduced components cannot lie in the same original component; the occurrence argument shows every original component is represented. This gives \(c(\sigma,\tau)=c(A,B)\).

## 3. Exceptional case \(B=\sigma\)

Now \(\tau=\alpha\oplus\sigma\) and \(r=a\ge3\). Every vertex in the open interval has one of the following two forms:

* \(Y=\alpha\oplus\gamma\), where \(A<\gamma<\sigma\);
* \(X=\beta\oplus\sigma\), where \(\beta\) is a nonempty proper pattern of \(\alpha\).

To prove exhaustion, take any realization of a vertex in \(\tau\). If its positions include the entire first top block, it has the first form, with \(A<\gamma<\sigma\) by the tail-deletion retraction and lengths. Otherwise compose an occurrence of \(\sigma\) in the vertex with this realization. It cannot cover the full first top block, and therefore uses none of it by indecomposability. It must use every position of the suffix \(B=\sigma\). Hence the vertex has the second form, with a nonempty proper initial subpattern \(\beta\) by strict interval lengths. Conversely every vertex of either stated form belongs to the interval. The two forms are disjoint: the shortest nonempty indecomposable direct-sum prefix of \(Y\) has length \(a\), while that of \(X\) has length at most \(|\beta|<a\).

There is no comparability between the two forms. In \(X=\beta\oplus\sigma\), every occurrence of \(\sigma\) lies entirely in the displayed suffix: a nonempty direct-sum prefix of \(\sigma\) needs at least \(a>|\beta|\) positions. Consequently that occurrence uses the entire suffix. In \(Y=\alpha\oplus\gamma\), every occurrence of \(\sigma\) uses the entire displayed first \(\alpha\): otherwise it would need to fit inside the strictly shorter \(\gamma\).

If \(X\le Y\), the displayed suffix occurrence of \(\sigma\) in \(X\) maps to an occurrence in \(Y\) starting at its first position. But \(X\) has at least one preceding position in \(\beta\), impossible for increasing position indices. If \(Y\le X\), choose an occurrence of \(\sigma\) in \(Y\) using its first position (all do). Its image in \(X\) must start at the first position of the displayed suffix. Since this is also the image of the first position of \(Y\), every position of \(Y\) must fit inside the suffix of length \(|\sigma|<|Y|\), again impossible.

The second-form subposet is connected: its vertex \(1\oplus\sigma\) is below every \(\beta\oplus\sigma\). The first-form subposet is isomorphic to \((A,B)\), by \(J\) and its inverse \(D_a\) on the image. Since the two subposets have no comparability edges, the component count is exactly \(c(A,B)+1\).

The symmetric statement follows by reverse-complement. The no-match case is the splicing lemma of the original manuscript. This proves the theorem.

## 4. Scope

This strengthens the source's diminution question and the earlier partial results to an exact component-count recursion on decomposable endpoints. It does not claim that the resulting residual intervals with an indecomposable endpoint are solved, nor does it claim homotopy equivalence. The proof does not depend on computational enumeration. Formal kernel verification of the full Q9.1 theorem is developed separately; this additional component-count statement is supplied here as a complete prose proof.