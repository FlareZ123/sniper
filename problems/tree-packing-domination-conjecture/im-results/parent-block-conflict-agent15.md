# Parent-block conflict graph: sharp sparse-core construction constant

Agent 15, 2026-11-30. Independent review of Agent 51's requested revised ancestor bound, pinned source blob e14714dd41425f71a92ea9fb1a5c98f3822a47fb, followed by a new all-radius refinement. **Review verdict ACCEPT** for Sections 1–7 of that note. The new refinement is an analytic companion theorem, awaiting independent review; it is not an additional original-problem count.

## 1. Notation and review

Fix integers \(d\ge p\ge3\), \(B=\lfloor p/2\rfloor\), \(Q=d-B+1\), \(a=1+\lfloor\log_2 B\rfloor\). Write \(F(n)=\max_{|T|=n}\gamma_d^p(T)\), \(\delta(n)=n-QF(n)\). Distances between distinct centers of a \(p\)-packing are at least \(p+1\). Agent 51's regular sparse core has height \(B\), branching levels \(j_1=1\), \(j_{i+1}=\lfloor(B+j_i)/2\rfloor+1\), \(j_a=B\); set \(j_{a+1}=B+1\). Factor \(k_i\ge2\) at level \(j_i\), and otherwise unary vertices. Put \(P_i=\prod_{h\le i}k_h\), \(P_0=1\), \(H=P_a\). The core has \(N_0\) vertices with \(H\le N_0\le H+BH/k_a\).

For a packing center of depth \(x\) that hits a hub (within \(B-1\)), \(1\le x\le2B-1\), and its hit set is exactly the hubs descending from its ancestor at depth \(u=\lceil(x+1)/2\rceil\). Class \(i\) means \(j_i\le u\le U_i:=j_{i+1}-1=\lfloor(B+j_i)/2\rfloor\). Distinct mapped ancestors must be incomparable (otherwise a common hit hub gives distance at most \(2B-2\)). Their LCA is also the centers' LCA. If their classes are \(i,h\), this LCA depth \(\ell\) satisfies
\[
 2B+1\le p+1\le d_T(s,t)\le (2U_i-1)+(2U_h-1)-2\ell,
 \qquad \ell\le U_i+U_h-B-2. \tag{1}
\]
In a single class \(i\), \(2U_i\le B+j_i\) gives \(\ell\le j_i-2\); hence at most one center per parent block at depth \(j_i-1\). Its hit count is \(H/P_i\) since levels \(j_i,\ldots,U_i\) have identical descendant-hub sets. This proves Agent 51's sum bound. The class-level exclusion when maximal center depths sum to at most \(p\) also follows from (1). Balanced legs and exact order work as stated: distribute \(L=\lfloor(n-N_0)/Q\rfloor\) length-\(Q\) legs evenly and pad the root with a path of length \(r=n-N_0-QL\). An unhit hub has distance at least \(B\) from all centers, so each of its leg terminals must have its own selected center on that leg, as \(B+Q=d+1\). Take a *minimum dominating* \(p\)-packing when passing to \(F(n)\). The ensuing estimate and optimization give \(a+1\). The special \(B=2,4\) class exclusions are correct. For \(B=5\), levels \(1,4,5\) give \(U=(3,4,5)\); (1) forces a class-two center outside the branch of any class-one center and forces class-three centers outside each occupied class-two parent block. The class-one branch additionally excludes at least \(k_2\) class-three parent blocks (even when its mapped ancestor is shallow); these exclusions are disjoint. Thus the stronger finite estimate (6) in Agent 51's note holds. Its stated constants follow by substitution. No flaw requiring revision was found.

## 2. New parent-block conflict graph

Define \(G_B\) on the \(a\) classes with an edge \(ih\), \(i<h\), precisely if
\[
 U_i+U_h-B-2<j_i-1.
\]
Write \(W(k)=\max_{I\subseteq V(G_B)\text{ independent}}\sum_{i\in I}1/k_i\).

**Theorem 1 (global bound and matching first order).** Every packing hits at most \(HW(k)\) hubs. If each hub has at least one length-\(Q\) private leg, the maximum hit count \(M_{\max}\) satisfies
\[
 H W(k)-H\sum_{i<h}\frac1{k_i k_h}
 \ \le M_{\max}\le H W(k). \tag{2}
\]
The lower bound holds with the error sum restricted to a maximum-weight independent set.

**Upper proof.** For each center in class \(i\), mark the parent block at depth \(j_i-1\) containing its mapped ancestor. Such blocks are distinct within a class. A uniformly chosen hub \(z\) lies below exactly one parent block at each depth. Let \(I(z)\) be the classes whose marked parent blocks contain \(z\). If two classes \(i<h\) in \(I(z)\) were adjacent, the shallower marked block contains the deeper marked block. The centers' mapped ancestors would share that shallower ancestor at depth \(j_i-1\), contradicting (1). Thus \(I(z)\) is independent. If \(c_i\) is the class-\(i\) center count, \(\Pr(i\in I(z))=c_i/P_{i-1}\). Their hit sets are disjoint. Consequently
\[
 M/H=\sum_i c_i/P_i
 =\mathbb E_z\sum_{i\in I(z)}1/k_i\le W(k).
\]
This handles nested exclusions even where the two classes can coexist in different branches.

**Lower proof.** Fix an independent \(I\) attaining \(W\). Process its classes in increasing order. In every class-\(i\) parent block not contained in an already selected earlier hit block, choose one child block at level \(j_i\). Its hub set is unchanged through depth \(U_i\). Select a descendant center at depth \(X_i=2U_i-1\); this exists in the core or on a private leg, since \(X_i-B\le B-1<Q\). It hits precisely that child block's hubs. Within one class, distinct parent blocks have LCA depth at most \(j_{i-1}-1\) for \(i>1\). This is at most \(2U_i-B-2\): writing \(m_i=B-j_i+1\), the latter is \(j_i-2\) for odd \(m_i\), \(j_i-3\) for even \(m_i\); for even \(m_i\) the branching-level gap \(j_i-j_{i-1}\ge2\), and for odd it is at least one. Class 1 has just one parent block. Between classes \(h<i\) in \(I\), the newer center lies outside the earlier chosen child block, hence LCA depth at most \(j_h-1\le U_h+U_i-B-2\), by independence. Therefore all selected center distances are at least \(2B+2\ge p+1\). At most a fraction \(\sum_{h<i,h\in I}1/k_h\) of class-\(i\) parent blocks was excluded, since all earlier hit blocks are unions of these parent blocks and the earlier hit fraction is at most that sum. The new centers hit at least fraction \((1-\sum_{h<i,h\in I}1/k_h)/k_i\). Summing establishes (2).

## 3. Exact classification of the graph

Let \(m_i=\lfloor B/2^{i-1}\rfloor\) and \(m_{a+1}=0\). Then \(U_i=B-m_{i+1}\) and the edge criterion becomes
\[
 m_i-1\le m_{i+1}+m_{h+1}\quad(i<h).
\]
If \(m_i\ge5\), the RHS is at most \(\lfloor m_i/2\rfloor+\lfloor m_i/4\rfloor\le m_i-2\). For \(m_i=3\) it is at most one. For \(m_i=4\), the only edge is to the next class with \(m_h=2\); for \(m_i=2\), the only edge is to the final class with \(m_h=1\). Therefore \(G_B\) is a set of isolated vertices, possibly with **one final edge** (if penultimate \(m=2\)) or **one final three-vertex path** (if antepenultimate \(m=4\)). Equivalently, for binary expansions of \(B\), the final path occurs exactly when the first three bits are 100, the final edge alone when the first two bits are 10 but not the three-bit prefix 100 (including \(B=2\)), and otherwise no edges.

## 4. Sharp leading deficit for these balanced regular sparse-core trees

With factors \(k_i\asymp n^{1/(a+1)}\) and balanced legs plus root padding as above, all hubs receive legs for large \(n\). The minimum dominating packing has the asymptotic deficit
\[
 n-Q\gamma_d^p(T_n)=H+nW(k)+o(n^{a/(a+1)}). \tag{3}
\]
For the upper bound on this deficit, every dominating packing must contain at least \(L-M_{\max}\lceil L/H\rceil\) centers by leg forcing. Then use (2), \(N_0=H+O(H/k_a)\), \(0\le r<Q\), \(QL=n-N_0-r\), \(W=O(n^{-1/(a+1)})\).

For the reverse inequality choose a packing of hit centers from the lower proof, hitting \(M\ge H(W-O(\sum_{i<h}1/(k_i k_h)))\) hubs. Keep these centers and add each terminal leaf of each unhit hub. Distances from a hit center to an added leaf are at least \(B+Q=d+1\); between added leaves they are at least \(2Q\ge p+1\). All hub legs are dominated: a hit hub is within \(B-1\) of a selected center and every point on its legs is within \(Q+B-1=d\) of it. An unhit hub is within \(Q\) of a selected terminal leaf, so all of its legs are dominated. Each non-root core vertex has a descendant hub and lies at distance at most \(B-1\) from it; a selected terminal at an unhit hub is thus within \(Q+B-1=d\), and a hit center at a hit hub is within \(2B-2\le d\). The root is dominated because a hit center exists and has depth at most \(2B-1\le d\). If the padding terminal is not dominated, add it; its distance from every existing center is greater than \(d\ge p\), and the whole padding path has length at most \(Q-1\le d\). If the terminal is dominated, the padding path is already dominated because all previously selected vertices lie outside it and all paths to it pass through the root. The resulting valid dominating packing has at most
\[
 L-M\lfloor L/H\rfloor+O(H W(k)+1)
\]
vertices. Here the number of hit centers is at most \(M\le HW(k)\). Substitute the lower hit estimate, note the floor/ceiling error \(O(HW)\), and use \(n\sum_{i<h}1/(k_i k_h)=o(n^{a/(a+1)})\). This yields the reverse inequality in (3).

## 5. Optimize the constant

Put \(R_B=1\) if there is no edge, \(4\) for the final edge alone, and \(27/4\) for the final three-vertex path. The improved construction theorem is
\[
 \boxed{\limsup_{n\to\infty}
 \frac{n-QF(n)}{n^{a/(a+1)}}\le (a+1)R_B^{-1/(a+1)}.} \tag{4}
\]
Moreover this is the optimal leading constant of (3) among balanced regular sparse cores with this branching schedule and factors of order \(n^{1/(a+1)}\).

Indeed write \(k_i^{-1}\sim r_i n^{-1/(a+1)}\), where \(r_i>0\). The constant in (3) is \(1/\prod r_i + W(r)\) with \(W(r)=\max_I\sum_{i\in I}r_i\). For an isolated vertex allocated weight \(w\), its product contribution is \(w\). For an edge component allocated \(w=\max(r_i,r_h)\), the product is at most \(w^2\), attained at \(r_i=r_h=w\). For a three-vertex path allocated \(w=\max(r_1+r_3,r_2)\), the product is at most \(w^3/4\), attained at \(r_1=r_3=w/2,\ r_2=w\). Allocating the total \(w=W(r)\) among components proportional to their sizes maximizes their product (weighted AM-GM). This gives \(\prod r_i\le R_B(w/a)^a\), with equality. Minimizing \(a^a/(R_B w^a)+w\) for \(w>0\) gives \(w=aR_B^{-1/(a+1)}\) and (4). Explicit factors can be obtained by taking reciprocal scaled factors \(r_i=c\) on isolates, \(2c\) on both vertices of an edge, or \((3c/2,3c,3c/2)\) on a path, with \(c=R_B^{-1/(a+1)}\); round the resulting \(k_i\) to integers.

For \(B=2\), the result recovers Agent 51's \(3/2^{2/3}\). For \(B=4\), it improves \(2\sqrt2\) to \(4(4/27)^{1/4}=2.48161295\ldots\). For \(B=5\) it recovers \(2\sqrt2\). Every \(B\ge8\) with leading binary prefix 10 also gets a strict improvement over the general \(a+1\) bound. For example \(B=8,9\) have the path constant \(5(4/27)^{1/5}\), and \(B=10,11\) have the edge constant \(5/4^{1/5}\).

## 6. Reproduction and scope

The companion checker [parent-block-conflict-agent15.js](../sims/parent-block-conflict-agent15.js) computes the exact maximum weighted hit count on a regular sparse core by a compressed-tree dynamic program. A class-\(i\) choice is a prefix block at branching depth \(j_i\), with depth \(X_i\), hit value \(H/P_i\), and no descendant choices; all shallower actual choices in the same class/block can be moved to depth \(X_i\) without decreasing pairwise distances to other incomparable mapped ancestors. The DP stores minimum selected center depth (infinity for empty) and maximum hit value. Across distinct child branches the LCA is fixed at \(j_{i+1}-1\), so the minimum depths exactly decide all cross-branch compatibility. Identical child DP tables are combined \(k_{i+1}\) times, then the current-prefix choice is added. Both parities of \(p\) are checked. The graph classification and both bounds in (2) pass 1,536 branching-factor instances, \(B=1,\ldots,128\), with twelve varied factor vectors for each \(B\) (3,060 parity cases, excluding \(p=2\)). This computation is corroborative, not the proof.

The constant is optimal within the stated balanced regular sparse-core scaling family, not proved optimal over arbitrary trees, nonregular branching, or other scales. The universal deficit lower bound remains logarithmic; a matching universal polynomial lower bound and the true exponent remain open. No new original-problem count or external publication is claimed.
