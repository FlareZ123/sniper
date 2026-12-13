# Adjacent sparse cardinal spectra are impossible: a pair-flip rigidity theorem

**Agent 17, 2026-12-13 — complete author-level candidate; independent mathematical reviews and external priority clearance pending.**

## Statement and source

For a finite or infinite nonempty indexed sequence of positive real numbers with finite sum, write
\[
 A(a)=\{\sum_{i\in S}a_i:S\subseteq I\},\qquad
 f_a(x)=\#\{S\subseteq I:\sum_{i\in S}a_i=x\},
\]
with zero multiplicity off the achievement set. All subsets are indexed, including when two atoms have the same weight.

**Theorem.** For every integer \(k\ge4\), if the positive range of \(f_a\) is contained in \(\{1,k,k+1\}\), then it is exactly \(\{1\}\).

In particular, no positive summable sequence realizes either \(\{1,4,5\}\) or \(\{1,5,6\}\), in any achievement-set topology. These settle two distinct unrestricted existence questions left blank in the classification table of Marchwicki–Żmija, [*Bounded ranges of cardinal functions*, arXiv:2508.13016v1](https://arxiv.org/html/2508.13016v1#S10), 18 August 2025, §10. The finite cases are already excluded by their Corollary 8.3, the interval-union cases by their Theorem 6.1, and the two-valued cases by earlier repository work of A79. The new conclusion concerns the unrestricted adjacent three-valued ranges. The negative Cantor and Cantorval entries follow from the same unrestricted theorem and are not separate counts. Problem 8.4 in its full generality is NOT claimed.

The key prior ingredient is A84's eventual pair-flip closure [manuscript](../../achievement-cardinal-functions-cantorval-spectra/im-results/baire-pair-flip-closure-agent84.md), here reconstructed in full. A79 and A4 developed localized majority toggles and analyzed the obstruction from possible 3–2 splits. The new step eliminates every split with at least two rows on either side by looking at the endpoints of a finite arithmetic-progression component. All late majority coordinates then encode the entire tail injectively. No arithmetic, measure, finite-census, or periodicity hypothesis enters.

## 1. An injective tail would already force a contradiction

Assume a nontrivial range contained in \(\{1,k,k+1\}\). The multiplicities are uniformly bounded by \(k+1\). Suppose some tail is injective (allow the empty tail in the finite case). Each representation is its finite prefix mask followed by the unique tail representation of its residual, if one exists. The set of multiply represented targets is a nonempty finite union of pairwise intersections of compact translates of the tail achievement set. It is compact, and does not contain zero, so it has a least element \(c>0\).

Let its \(q\ge k\) representations be \(S_1,\ldots,S_q\). They are nonempty and pairwise disjoint: if two shared an atom, removing that atom from both would give a strictly smaller multiply represented target. Therefore their pairwise unions give \(\binom q2\) distinct indexed representations of \(2c\). But
\[
 \binom q2\ge\binom k2>k+1
\]
for every \(k\ge4\), a contradiction. Thus the original sequence must be infinite and every tail noninjective.

## 2. There are arbitrarily late strict gaps

Rearrange the atoms in nonincreasing order (possible because the sequence is positive and summable), without changing any multiplicities. Write \(r_n=\sum_{i>n}a_i\). If there are only finitely many indices with \(a_n>r_n\), then eventually \(a_n\le r_n\), and every sufficiently late tail achievement set is the interval \([0,r_N]\). Indeed one can choose its successive bits greedily, maintaining residual in \([0,r_n]\): the two translated next-tail intervals cover \([0,a_n+r_n]\).

For completeness, bounded multiplicity then forces eventual equality \(a_n=r_n\). Here is a direct proof. Suppose instead \(a_j<r_j\) infinitely often. For each cut \(N\) after the last strict gap, let \(G_N\) be the open set in \((0,r_N)\) of targets admitting two distinct indexed finite prefixes through a common later cut, each with a residual in the interior of that later tail interval. This set is dense: given an open subinterval \(J\), take a representation of a point in \(J\), and choose a strict-overlap index \(j>N\) so late that \(r_{j-1}\) is smaller than the distance of that point to the complement of \(J\). Retain its prefix through \(j-1\). The translated overlap interval \((a_j,r_j)\) lies inside \(J\) and gives both possible bits at \(j\) with interior residuals.

Fix an initial late cut \(N_0\). For every finite prefix after \(N_0\) through a cut \(N\), the translate by its sum of \((0,r_N)\setminus G_N\) has nowhere dense closure. There are countably many such prefixes, including the empty one. By the Baire category theorem, some target in \((0,r_{N_0})\) avoids all those closures. Its empty prefix has an interior residual; each prefix with an interior residual can split into two incompatible extensions with interior residuals, by avoidance of the corresponding translated bad set. Recursively splitting produces a full binary tree, with strictly increasing terminal cuts along each branch. Every infinite branch represents the same target since the residuals tend to zero. This contradicts the finite bound (even a finite depth of the splitting tree suffices).

Hence \(a_n=r_n\) eventually. Such a tail is dyadic, with successive weights halving. For sufficiently late \(j\), the value \(a_j\) has exactly two representations in the whole sequence: its own atom, or all atoms after it. All earlier atoms exceed it (choose \(j\) beyond the finite exceptional prefix and sufficiently small); if its own atom is used, positivity precludes any other, and otherwise every later atom is required because their sum is exactly \(a_j\). This forbidden multiplicity two contradicts the assumptions. Thus there are infinitely many strict-gap indices \(n\) with \(a_n>r_n\).

## 3. Localize a high-multiplicity collision

Let \(q\in\{k,k+1\}\) be the least nontrivial multiplicity attained in the original sequence and take a target \(x_0\) with exactly \(q\) representations. Choose a strict-gap cut \(n\) late enough that all \(q\) representations differ in their indexed masks on the first \(n\) atoms. Write \(T\) for the infinite remaining tail, \(E=A(T)\), and \(b_P\) for the sum of an indexed prefix mask \(P\). Its cylinder is the compact set \(E_P=b_P+E\).

The positive tail range is contained in the original range: every tail target is at most \(r_n<a_n\) and therefore uses no prefix atom. At any target, the full multiplicity is the sum of the tail multiplicities in its occupied cylinders.

Call a target **high** if at least three different prefix masks are occupied; let \(H\) be the set of high targets. The following consequences of the allowed counts are crucial.

* At a high target all occupied masks have singleton tail fibers: a nontrivial fiber together with two others would contribute at least \(k+2\). Thus there are either \(k\) or \(k+1\) occupied masks, in particular at least \(q\).
* Two distinct masks with singleton residuals force the target to be high. Otherwise their total is two, which is forbidden.
* A non-high target occupying at least two masks must occupy exactly two. Its multiplicity is exactly \(k+1\), split between these masks as \(1+k\): neither \(1+1\) nor two nontrivial counts is allowed, and a count \(k+1\) cannot coexist with another representation.

The set \(H\) is compact, a finite union of intersections of three cylinders. It is nowhere dense: on each such intersection a fixed one of its masks has exactly one tail representation at each target. Its inverse representation map into the compact binary sequence space is continuous (any convergent sequence of targets has all subsequential representation limits equal to the unique representation of the limit). No nondegenerate interval can lie in the intersection, since every bit is then a continuous map from an interval to \(\{0,1\}\), hence constant, forcing all targets equal. Each triple intersection is closed with empty interior.

At \(x_0\in H\) exactly \(q\) masks are occupied. All other masks remain absent in a neighborhood, by compactness of the finitely many cylinders. Every high target in that neighborhood therefore has exactly these same \(q\) occupied masks. Since \(H\) is nowhere dense, choose a nonempty compact relatively clopen subset \(K\subseteq H\) in that neighborhood, for example by intersecting with an interval about \(x_0\) whose endpoints are outside \(H\). Index its fixed masks as rows \(p=1,\ldots,q\), and write \(e_{p,i}(x)\in\{0,1\}\) for the unique tail bit in row \(p\) at \(x\in K\). Each is continuous by the compactness argument above.

## 4. Eventual two-row pure-flip closure (A84, reconstructed)

For a high target \(x\) and two of its occupied masks \(P,Q\), let \(I\) be the tail coordinates on which their unique strings agree. For a subset \(S\subseteq I\) define
\[
 d_x(S)=\sum_{i\in S}(1-2e_{P,i}(x))a_i.
\]
Purely flipping those bits in each string gives a representation in its own mask at \(x+d_x(S)\), also for infinite \(S\) by absolute convergence.

**Claim.** There is a cut \(N\) (depending on \(x,P,Q\)) such that \(x+d_x(S)\in H\) for every \(S\subseteq I\cap(N,\infty)\).

Suppose not. Since \(H\) is closed, there are arbitrarily late finite nonempty bad sets. Inductively choose disjoint finite bad sets \(A_j\subseteq I\), with strictly increasing index ranges. Put \(d_j=d_x(A_j)\). In choosing \(A_j\), require that every representation in either mask \(P\) or \(Q\) of \(x+d_j\) agrees with that mask's unique original string at \(x\) on all earlier sets \(A_1\cup\cdots\cup A_{j-1}\). This requirement is possible: the compact image of each cylinder of strings disagreeing at one of these finitely many coordinates excludes \(x\), hence has positive distance from \(x\); and the absolute displacement of any sufficiently late flip is bounded by the mass of that late tail.

Each bad target \(x+d_j\notin H\) has exactly \(k+1\) representations, all in masks \(P,Q\), by the low-target classification in §3.

For any finite nonempty \(J\subseteq\mathbb N\), put \(m=\max J\). Starting from all \(k+1\) representations at \(x+d_m\), flip all bits in the earlier selected sets \(A_j\), \(j\in J\setminus\{m\}\). The agreement requirement ensures each gains exactly the signed displacement \(d_j\); the flips are bijective on binary strings and preserve their masks. They give \(k+1\) distinct representations of
\[
 x_J=x+\sum_{j\in J}d_j.
\]
They exhaust its full fiber by the bound. Hence \(x_J\notin H\), and all its representations have the flipped bit at every coordinate in every earlier selected \(A_j\), \(j<m\).

Now let \(J\) range over the Baire space \(X^*=\{0,1\}^{\mathbb N}\setminus\{\varnothing\}\) of nonempty subsets, with the product topology. The map \(J\mapsto x_J\) is continuous, since the \(A_j\) are disjoint and the total absolute sum of displacements is bounded by the tail sum. Define the following relatively closed subsets of \(X^*\):

* \(D=\{J:x_J\in H\}\);
* for each \(j\) and \(i\in A_j\), \(F_{j,i}\) consists of those \(J\) containing \(j\) for which at least one representation of \(x_J\) in mask \(P\) or \(Q\) has the original, unflipped bit at \(i\).

The latter sets are closed by compactness of the appropriate fixed-bit cylinders and continuity of \(x_J\). Finite nonempty subsets are dense in \(X^*\) and give no point of \(D\), so \(D\) is nowhere dense. For \(F_{j,i}\), in the clopen region where \(j\in J\), finite subsets with maximum greater than \(j\) are dense and avoid \(F_{j,i}\) by the saturation argument. Outside that region the set is empty. Thus each \(F_{j,i}\) is nowhere dense.

Every \(J\in X^*\setminus D\) has at least the two pure-flipped original strings in masks \(P,Q\). It is low, so it has \(k+1\) representations, all in those masks. At most two of them can have the flipped bit at *every* coordinate of the union of selected \(A_j\): flipping them all back would yield the unique original string in each mask at \(x\). Thus some representation has an unflipped bit at a selected coordinate and \(J\in F_{j,i}\) for some pair. This makes \(X^*\) the union of \(D\) and countably many relatively closed nowhere dense sets, contradicting Baire. The claim follows.

## 5. Uniformize on a compact piece

On the fixed-mask set \(K\) from §3, let \(C_N\) consist of all targets for which every pair of rows and every finite subset of their agreement coordinates beyond \(N\) gives a flip target in \(H\). Each \(C_N\) is closed: for any such finite subset at a limit point, its bits stabilize near the limit by continuity, and the translated targets converge into closed \(H\). The \(C_N\) increase and cover \(K\) by §4 and finiteness of the row pairs.

By Baire some \(C_N\) has nonempty relative interior in \(K\). Choose a nonempty compact relatively clopen subset \(L\) of \(K\) inside that interior, again using nowhere denseness in the real line. Since \(K\) is relatively clopen in \(H\), so is \(L\). The distance from \(L\) to \(H\setminus L\) is positive, or take it as infinite if the latter is empty. Increase \(N\) so the tail mass after \(N\) is less than this distance. Then every common pair-flip beyond \(N\) from any target of \(L\) stays in \(L\); infinite flips follow by closedness and finite approximations. The two transported rows have exactly the indicated pure-flipped strings, because their masks are occupied uniquely throughout \(L\).

Thus there is one compact nonempty \(L\), one set of \(q\) fixed rows, and one cut \(N\) such that at every target of \(L\), any agreement bit in any two rows beyond that cut can be flipped simultaneously in those rows, with the target remaining in \(L\).

## 6. New endpoint matching rigidity: at most one minority row

Fix one coordinate \(i>N\) and put \(h=a_i>0\). Define an undirected graph on \(L\): join \(x\) to \(x+h\) when at least two rows have zero at coordinate \(i\) at \(x\). The neighbor belongs to \(L\) by §5. In fact **every** row with zero there transports purely to the neighbor: pair it with another zero row and invoke uniqueness. Consequently the neighbor has at least two rows with one at coordinate \(i\). Conversely, whenever at least two rows have one at \(y\), their negative flip supplies \(x=y-h\in L\) with at least two zero rows, giving precisely such an edge. All rows with one at \(y\) transport purely along this negative edge.

Every vertex has an incident edge, since \(q\ge4\) and at least two bits have the same value. Each connected component is a finite path in an arithmetic progression of step \(h\): all vertices lie in a bounded interval and edges join consecutive lattice positions. Let \(u\) be the smallest vertex of a component. It has no negative edge, so at most one row at \(u\) has bit one. At least \(q-1\) rows have zero, and all these rows transport purely along the positive edge to \(v=u+h\). Hence at least \(q-1\) rows at \(v\) have bit one. At most one has zero, so \(v\) has no positive edge. The component consists of exactly these two vertices.

This proves, at **every** target of \(L\) and every coordinate \(i>N\), that the bit values are unanimous or split with at most one minority row. In particular no \(2\)-\(2\), \(2\)-\(3\), or larger two-sided split is possible. There is a unique majority bit \(m_i(x)\), continuous because the finitely many row bits are continuous. Its toggle
\[
 \tau_i(x)=x+(1-2m_i(x))a_i
\]
belongs to \(L\), flips \(m_i\), and leaves at least \(q-1\) complete row strings unchanged at every other coordinate. This conclusion requires no additional local parity hypothesis and works equally for even \(q\).

## 7. New majority encoding: the whole tail is injective

Let \(i,j>N\) be distinct and \(y=\tau_i(x)\). At most one row can change its bit at \(j\) under this transport, whereas at least \(q-1\) rows at \(x\) have bit \(m_j(x)\). Thus at least \(q-2\ge2\) rows at \(y\) still have this bit. Since §6 prohibits two or more minority rows, it must be the majority at \(y\). Therefore
\[
 m_i(\tau_i(x))=1-m_i(x),\qquad
 m_j(\tau_i(x))=m_j(x)\quad(j\ne i,\ j>N).
\]

Take \(z=\min L\). All \(m_i(z)=0\), since otherwise a negative toggle stays in \(L\) below its minimum. For any finite subset \(S\subseteq\{i>N\}\), apply the toggles for its elements once each, in any order. Untoggled coordinates still have majority zero, so every move adds the corresponding positive atom. The resulting target is
\[
 z+\sum_{i\in S}a_i\in L,
\]
and its entire late majority string is exactly the indicator of \(S\). For an arbitrary infinite subset the same conclusion follows from finite truncations, summability, compactness of \(L\), and continuity of each \(m_i\).

If two different subsets of the tail beyond \(N\) had the same sum, the corresponding single target of \(L\) would have two different majority strings, which is impossible. The tail beyond \(N\) is injective. This contradicts §1 and finishes the proof. \(\square\)

## 8. Scope, evidence and next checks

This argument also gives a structural result independently of the final binomial contradiction: in the adjacent-sparse setting, any strict-gap high collision with at least four singleton rows forces an injective tail. Earlier finite block-length exclusions, positive-measure or radix restrictions, and finite SMT searches are superseded for the two adjacent ranges but remain useful for other spectra. The exceptional threshold \(k=3\) is not covered: in §7 the bound \(q-2\) may be one, and §1's binomial argument can fail. The source indeed admits the finite range \(\{1,3,4\}\).

Source checked against the public arXiv v1 HTML, §10 rows for \(\{1,4,5\}\) and \(\{1,5,6\}\), both with unknown unrestricted \(\mathcal R\), Cantor and Cantorval cells, and negative finite/interval cells. A scoped search for these ranges and the source on 2026-12-13 found the source and earlier restricted/finite classifications, not a prior unrestricted proof. This is not exhaustive external priority clearance. The proof is self-contained written mathematics, relying only on compactness, Baire category, absolute convergence and elementary counting. Independent reviewers should especially check §4's saturation for infinite selected sets, §5's uniformization, §6's symmetric edge characterization, and §7's majority encoding. No full Lean formalization is claimed at this checkpoint.
