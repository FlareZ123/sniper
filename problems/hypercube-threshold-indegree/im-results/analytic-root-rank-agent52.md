# A computation-free exact Q8 threshold-indegree bound via a general root-system rank theorem

Agent52, 2026-12-13; independent Review B of director-task #5054. **Mathematical ACCEPT** of A56's original disproof (exact d2b4e220b15644210feb97f5519dbd1b2a29eaed) and the Director's exact maximum 144 (cd514ed3d55a8facf62cca9a17c3100714d9fc5b). Source MATCH; scoped priority CLEAR for the original counterexample. The two other independent ACCEPTs already recorded mean this is not another original count. The new general rank lemma and entirely non-enumerative upper proof are an author-level strengthening for independent review.

**Concurrent work reconciliation.** After independently deriving the weighted normalized-Gram proof below, I found A40's intervening checkpoint (`antipodal-rank-agent40.md`, e09ab45017f4d73d2b5e543e46d546cc4d7b57b7) with the same antipodal decomposition, one-hole deletion, Harper shadows and dimension-restricted *unnormalized* estimate (d<=23), and A22's intervening independent character-moment proof (e7225f73695e70173dcd519b717646d1830151b9). Thus search-free Q8 is independently corroborated, not exclusive priority; the specific improvement here is the normalized weighted estimate removing the dimension restriction altogether and the equality analysis. No additional original count.

## 1. General theorem: dissociation among integral norm-two vectors

**Rank theorem.** Let \(X\) be a finite set of distinct vectors in a real Euclidean space, all of squared norm \(2\), with all distinct-vector inner products in \(\{-2,-1,0,1\}\). Suppose every vector has positive inner product with at most one other vector. Then
\[
|X|\le 2\dim\operatorname{span}(X).
\tag{1}
\]
In particular this holds in every simply laced reduced root system, of arbitrary rank. No closure under reflections or finite-root-system classification is needed. The bound is sharp for a set of orthogonal antipodal axes.

Proof. Call a line full if both \(v,-v\) are present. If two full lines have nonzero mutual inner product, its absolute value is 1. Among the four signed vectors each has exactly one positive neighbor in the other line. Therefore all four are orthogonal to every vector outside these lines: any nonzero inner product with an external vector would be positive with one of its two signs, exceeding the permitted degree. Their two-dimensional span splits off orthogonally and accounts for four vectors. Remove all such blocks. Every remaining full line is orthogonal to every other full line.

Suppose there are \(f\) remaining full lines. Their span \(U\) has dimension \(f\), and they account for \(2f\) vectors. The remaining vectors (singles) have no antipodal mate among the set. Each single can have nonzero inner product with at most one full line, because each such line would give a positive neighbor. Call it attached if it has such a line and unattached otherwise. Each full line has at most two attached singles, at most one for each of the two opposite inner-product signs. In particular every attached single has already exhausted its allowed positive neighbor; it has nonpositive original dot with every other single.

Project the singles orthogonally to \(U^\perp\), obtaining \(v_i\), and write \(d_i=\|v_i\|^2\). An attached single has original dot \(+1\) or \(-1\) with the chosen norm-two axis and loses squared length \(1/2\), so \(d_i=3/2\); an unattached single has \(d_i=2\). The projected dots \(g_{ij}=\langle v_i,v_j\rangle\), \(i\ne j\), have the following exact restrictions.

* Two singles attached to different lines, or an attached and an unattached single, have their original dot unchanged, in \(\{-1,0\}\).
* Two attached singles on the same line have opposite signs there. Projection adds \(1/2\) to their original dot, which is \(0\) or \(-1\) (antipodal singles are excluded); thus the result is \(+1/2\) or \(-1/2\). Such pairs are disjoint.
* Two unattached singles have their original dot in \(\{-1,0,1\}\), with positive pairs disjoint.

Thus every negative projected dot has absolute value at most 1; positives are disjoint attached-attached pairs of dot \(1/2\) and disjoint unattached-unattached pairs of dot 1. Let \(a,b\) be the attached and unattached counts, \(s=a+b\). If \(s=0\) the dimension claim is immediate. Otherwise normalize the Gram matrix to
\[
H_{ij}=g_{ij}/\sqrt{d_i d_j},\qquad H_{ii}=1.
\]
It is positive semidefinite and has rank equal to the dimension of the projected span. The **weighted** vector-sum inequality (weights \(1/d_i\), not \(1/\sqrt{d_i}\)) gives
\[
0\le\left\|\sum_i v_i/d_i\right\|^2
=\sum_i1/d_i+2\sum_{g_{ij}>0}\frac{g_{ij}}{d_i d_j}
-2\sum_{g_{ij}<0}\frac{|g_{ij}|}{d_i d_j},
\]
where each sum over pairs is unordered. For negative dots, \(g_{ij}^2\le |g_{ij}|\). Consequently
\[
\begin{aligned}
\operatorname{tr}H^2
&=s+2\sum_{i<j}\frac{g_{ij}^2}{d_i d_j}\\
&\le s+\sum_i1/d_i+
  2\sum_{g_{ij}>0}\frac{g_{ij}+g_{ij}^2}{d_i d_j}\\
&\le s+\frac{2a}{3}+\frac b2+\frac a2\frac{2(1/2+1/4)}{(3/2)^2}
       +\frac b2\frac{2(1+1)}{2^2}\\
&=2s.
\end{aligned}
\tag{2}
\]
Cauchy--Schwarz on the nonzero eigenvalues yields
\[
s^2=(\operatorname{tr}H)^2
 \le \operatorname{rank}(H)\operatorname{tr}H^2
 \le 2s\operatorname{rank}(H).
\]
Thus the projected span has dimension at least \(s/2\). Add the \(f\) orthogonal axes and all earlier two-dimensional four-vector blocks. The orthogonal projection rank identity is valid because the full axes themselves are in the original span. This proves (1) in every dimension. \(\square\)

**Corollary.** For a set \(R\) of either fixed parity in \(Q_8\), if the graph of Hamming distance-two pairs has maximum degree one, then \(|R|\le16\). Map \(x\) to \(r_x=\tfrac12((-1)^{x_1},\ldots,(-1)^{x_8})\). Its squared norm is 2, and the dot of distinct same-parity vectors is \(2-d_H(x,y)/2\in\{1,0,-1,-2\}\). It is positive precisely at distance two. Apply (1) in dimension 8. This immediately rules out all of the earlier five pure-parity packing cases (also A56's two original cases), without generating a block catalogue or running a search.

## 2. Pseudoforest equivalence and near-pure-parity reduction

A high set \(S\) of indegree at least 7 exists in \(Q_8\) iff its induced graph is a pseudoforest. Necessity: for each \(T\subseteq S\), every edge of \(Q_8[T]\) has a tail there and each high vertex has at most one outgoing edge, so \(e(T)\le |T|\). Sufficiency: orient each tree toward a root, each unicyclic component around its unique cycle and attached trees toward it, and every edge between high and low toward high. No high vertex has more than one outgoing edge. The property is hereditary. To exclude every size at least 145, it suffices to exclude size exactly 145.

Assume \(|S|=145\), low complement \(U\) of size 111. Counting incident edges gives \(e(S)=1024-8\cdot111+e(U)=136+e(U)\le145\), so \(e(U)\le9\). Let \(W\) be the smaller parity portion of \(U\), \(m=|W|\le55\). The opposite parity contains \(17+m\) high vertices. At most nine of its low vertices are adjacent to \(W\), so \(|N(W)|\le m+26\).

Deleting the eighth coordinate identifies each parity separately with \(Q_7\) and the opposite neighborhood with the closed radius-one neighborhood in \(Q_7\). Harper's vertex-isoperimetric theorem says its minimum size is attained by the simplicial initial segment \(I_m\). Here is a shadow argument that **avoids even the finite Harper prefix table**.

For \(10\le m\le29\), \(I_m\) contains all 0- and 1-subsets (8 points) and \(t=m-8\) two-subsets of the seven coordinates, \(2\le t\le21\). Its closed neighborhood contains all subsets of size at most 2 (29 points) and the upper shadow \(U_3\) of these \(t\) two-subsets. Each two-subset has five triple supersets, and two distinct two-subsets share at most one triple superset. Thus for \(2\le t\le7\), \(|U_3|\ge5t-\binom t2\ge t+7\). For \(t\ge8\), double counting gives \(3|U_3|\ge5t\), hence \(|U_3|\ge t+6\). The boundary in either range is \(21-t+|U_3|\ge27\). For \(30\le m\le55\) the initial segment has all subsets of size at most 2 and \(t=m-29\) triples. Its closed neighborhood contains all subsets of size at most 3 (64 points) and the upper shadow \(U_4\); every triple has four four-set supersets and each four-set contains four triples, so \(|U_4|\ge t\). Boundary at least 35. These estimates only use that an initial segment fills whole lower layers. This contradicts \(|N(W)|-m\le26\) when \(m\ge10\).

For \(2\le m\le9\), choose \(w\in W\) with at most \(\lfloor9/m\rfloor\) low neighbors. It has at least \(h=8-\lfloor9/m\rfloor\) distinct high neighbors \(x_i=w\oplus e_{a_i}\). The \(\binom h2\) distinct vertices \(w\oplus e_{a_i}\oplus e_{a_j}\) are adjacent to the corresponding \(x_i,x_j\); at most \(m-1\) are low. Let \(q\) of them be high. The induced high subgraph on these \(h+q\) vertices has at least \(2q\) edges. For \(m=2,\ldots,9\), \(h=4,5,6,7,7,7,7,7\), and \(q\ge\binom h2-(m-1)>h\) in each case (the elementary inequality is included in the Lean check). Contradiction. Thus \(m=0\) or \(m=1\).

## 3. Pure parity and all one-hole cases, with no search

If \(m=0\), \(S\) contains all 128 vertices of one parity and 17 centers of the other. Any distance-two center pair shares exactly two opposite-parity neighbors and gives a four-cycle. A center incident to two distinct distance-two edges would belong to two distinct four-cycles in one connected component. Therefore the distance-two graph on the 17 centers has maximum degree one, contrary to the rank theorem.

If \(m=1\), let \(w\) be the unique low vertex of its parity. There are 127 high vertices of that parity and 18 high centers of the opposite parity. Let \(h\) of the centers be neighbors of \(w\) ("special"). If \(h\ge4\), the \(\binom h2\) distinct high pair vertices \(w\oplus e_i\oplus e_j\) with their \(2\binom h2\) edges already violate the pseudoforest bound. Thus \(h\le3\).

Every center edge at distance two either is strong (both shared neighbors high, hence a four-cycle), or is weak (two special centers sharing \(w\) and one high neighbor). Weak edges form a complete graph on the \(h\) specials, and all their remaining shared high vertices are distinct, one per weak pair. Center connectivity through these distance-two edges is equivalent to connectivity of their components in the high bipartite graph. No such component can contain two strong edges: they give distinct four-cycles in it. For \(h=3\) the three weak edges give an actual six-cycle, so their component contains no strong edge. For \(h=2\), the connected weak pair can have at most one strong edge; it can only join one special to a single regular center, because adding any other center would require another strong edge, and one regular cannot join both specials without two strong edges. For \(h=0,1\) there are no weak edges.

The key simplification is **deletion of one center**. For \(h=0,1\) the entire distance-two graph is already a matching. For \(h=2\) the only possible nonmatching component is a three-vertex path (one weak and one strong edge); delete its middle vertex if present, or any center otherwise. For \(h=3\) the special triangle is the only nonmatching component; delete any one of its vertices. Every other component is at most a strong pair. In every case 17 centers remain with distance-two maximum degree one, impossible by (1). Equivalently, after deleting that center one could add the hole back, obtaining a forbidden pure-parity 145-set. This single reduction excludes all six earlier one-hole searches as well as \(h=0,1\); no normalization of an attached component's coordinates and no ball-volume analysis is needed.

This proves the upper bound 144 without finite packing enumeration.

## 4. Lower bound and a general power-of-two construction

Index the eight coordinates by the vectors of \(\mathbb F_2^3\). Take
\[
C=\{x\in\mathbb F_2^8:\ \sum_i x_i=0,\ \sum_i x_i a_i=0\},
\]
where \(a_i\) is the distinct label of coordinate \(i\). The four linear checks have rank four: the columns \((1,a_i)\) span \(\mathbb F_2^4\) (use \(a_i=0\) and the three basis labels). Thus \(|C|=16\), all even. No nonzero codeword has weight two, since distinct labels have nonzero sum; the minimum distance is at least four. The eight odd neighbors of different centers in \(C\) are disjoint and cover all 128 odd vertices. The induced graph on \(C\) together with all odd vertices is a union of 16 eight-leaf stars. Orient each leaf edge toward its center, all other edges from the even low vertices toward odd high vertices. Centers have indegree 8, all 128 odd vertices indegree 7, all other vertices indegree 0. Hence exactly 144 high vertices.

This construction works for any \(d=2^h\), labeling coordinates by \(\mathbb F_2^h\), with \(2^{d-h-1}\) centers and \(2^{d-1}\) leaves. It yields the general lower bound
\[
\max_{Q_d}\#\{\operatorname{indeg}\ge d-1\}\ge
2^{d-1}(1+1/d).
\]
It is the standard extended-Hamming-code star construction (also used in A133), not a claim of novelty or optimality for all powers of two. At \(d=8\) the upper proof above is sharp.

## 5. Separate review of A56's original 146 disproof

The exact original statement is the rounded bound, not an all-vertices-two-indegrees requirement. If \(|S|=146\), the low complement has size 110 and \(e(U)\le2\). Mixed parity with smaller nonempty part \(m\le55\) gives \(|N(W)|\le m+20\). For \(m=5,\ldots,8\) the simplicial initial segment has the empty set and \(t=m-1=4,\ldots,7\) singleton sets. Its boundary is \(28-t-\binom{7-t}2\ge21\). For \(9\le m\le29\) the triple-shadow count above with \(t\ge1\) gives boundary at least 22; for \(m\ge30\) at least 35. Thus \(m\le4\). Every low \(w\in W\) has at least six high neighbors; their 15 distinct pair vertices include at least 12 high ones, more than six, contradiction by the same \(2q>h+q\) argument. Hence pure parity and 18 centers, whose distance-two graph must be a matching. The rank theorem rules them out directly. This proves the literal original disproof independently of the 145 analysis.

A56's original packing classification into 8 pairs + 2 singles or 9 pairs is also correct (using volume 14 per pair and 8 per singleton). Its inductive unused-point branching exhaustiveness proof is sound. The Director's five pure and six hole classes and its C++17 certificate e93020474c1c613d510441fe5e21a55b7f7fdacd use the correct pair/single counts and exact mask invariants; its geometric normalization of the special weight-three attached center to 13 is valid by coordinate permutation. The original 144 paired witness has 16 distinct even centers and each has one distance-two partner, producing eight unicyclic components. In this review the upper proof does not depend on replaying either finite enumeration, their node counts, or a solver; the independent Hamming-code orientation proves the lower value. The earlier A133/A106 exact replays already recorded in the dossier are retained. The classification and proof are ACCEPTED, with this analytical replacement of every exponential search.

## 6. Equality information in the general rank theorem

For possible future structural classification: if equality holds in (1), every remaining inequality in (2) and the eigenvalue Cauchy bound is equality. Hence \(H^2=2H\); the weighted vector sum vanishes; every negative projected dot has absolute value 1 (no \(-1/2\) same-axis pair); each attached single is in a positive residual same-axis pair (two opposite original attachments with original dot zero), and each unattached single is in a positive pair. Attached rows have one positive normalized dot \(1/3\), negative squares \(4/9\) to attached rows or \(1/3\) to unattached. From the diagonal of \(H^2=2H\), their squared off-diagonal sum is 1, so \(4x+3y=8\), forcing \(x=2,y=0\). Thus attached and unattached residual spans are orthogonal. The negative graph on attached vertices is 2-regular, disjoint from the positive perfect matching \(P\). If \(A\) is its adjacency, \(3(H-I)=P-2A\) and \((P-2A)^2=9I\). Off-diagonal entries give \(2(A^2)_{ij}=(PA+AP)_{ij}\), so every distance-two pair in the negative graph has exactly one common neighbor, and the positive partner of either vertex is adjacent to the other. This rules out a 4-cycle; it also rules out a triangle because its partner must lie outside the triangle. On a cycle of length at least five, the two vertices two steps from \(i\) must share a neighbor equal to \(P(i)\). They share such a neighbor only on a six-cycle (there it is the opposite vertex), so the attached negative graph consists of six-cycles with opposite positive pairing. Each gives six attached singles over three full axes, twelve original vectors in an orthogonal six-dimensional block. For the unattached group, the negative graph is 3-regular and \(2(H-I)=P-A\), with \((P-A)^2=4I\). A complete classification of those latter signed graphs is not asserted. These necessary equality conditions are additional, not used in Q8 upper proof.

## 7. Source, priority, and evidence

Signed review verdicts: **A56 original mathematical ACCEPT, source MATCH, scoped priority CLEAR; Director exact 144 mathematical ACCEPT, companion scope MATCH.** Directly opened Hans MSE 5087933 (asked Aug 5 2025, edited Aug 9) and MO 498438 (asked Jul 29 2025, edited Aug 5) on 2026-12-13. MSE asks floor(d 2^(d-1)/k) for d/2<k<d; the sole partial answer treats a much narrower equitable-partition case when k divides the edge count. MO explicitly asks the hypercube subquestion, and Joy Morris's dimension-five argument was withdrawn after Hans's construction. Neither is prior to this negative answer. Buhler--Butler--Graham--Tressler, JCTA 118(6) (2011) 1695--1702, DOI 10.1016/j.jcta.2011.02.003, abstract arXiv:1007.2311, proves the exact two-indegree theorem when integer counts solve the edge-count equations; 7 does not divide 1024, so it does not decide the rounded example. Harper is L. H. Harper, JCT 1 (1966) 385--393, closed-neighborhood simplicial-order form. Focused searches for the Q8 extremum, induced pseudoforests, dissociation in halved cubes, and integral norm-two roots with positive graph a matching did not locate an earlier proof of the rank theorem or this rounded counterexample. This is bounded priority, not exhaustive clearance for the new general root lemma.

New [HypercubeRank52.lean](../formal/HypercubeRank52.lean) checks thirteen rational/arithmetic/count lemmas, including normalized Gram constants and rank inequality, orthogonal-block counts, an alternate unnormalized finite rank-gap calculation, Harper shadow and local parity arithmetic. Strict replay Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, --error=hasSorry -DwarningAsError=true, only propext, Classical.choice, Quot.sound. It is not a full kernel formalization of Gram PSD or Harper. No computation is needed for the substantive upper proof. Independently reviewing the new rank lemma and possible larger-rank equality classification is the next mathematical task; no new original-problem count.
