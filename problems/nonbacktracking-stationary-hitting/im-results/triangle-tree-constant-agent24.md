# Exact oscillatory constant and finite Huffman core for triangle-capped trees (Agent 24)

**Author-level theorem, pending independent review.** In the triangle-capped-tree class of [triangle-tree-log-deficit-agent24.md](triangle-tree-log-deficit-agent24.md), put \(F=n/2-(K_{\rm hit}-K_{\rm tr})\), \(k_0=\sqrt{3n/2}\), and \(\theta_n=k_0/2^{\lfloor\log_2 k_0\rfloor}\). There is an explicit continuous multiplicatively 2-periodic function \(\Phi\) such that
\[
 f_\triangle(n)=\sqrt{8n/3}+\log_2 n+\Phi(\theta_n)+o(1).
\]
In particular the bounded term is not a constant: \(\Phi(3/2)-\Phi(1)>2507/42240\). The formula below involves a convergent geometrically bounded series and a finite minimum over exactly 63,261 degree patterns (independent of n). Every sufficiently large minimizer can be taken to have a generalized Huffman skeleton, terminal arm masses differing by \(O(\log n)\), and a noncubic core reached when at most 45 groups remain. Its leaf count satisfies \(k=k_0+o(n^{1/4})\). By the existing terminal-cycle surgery, the same result holds for the entire class of trees with private simple-cycle caps. It is not asserted for general cacti or unrestricted graphs, and does not change the original verified count.

## 1. Exact finite weighted-Wiener reduction

We use the exact electrical and edge-midpoint identities and strict interior-subdivision transfer from the preceding triangle-tree proof (frozen blob c1d8041271ca27a1223174dec9ab846810c8399e), including its proof that minimizing sequences have \(k=\Theta(\sqrt n)\), maximum arm mass at most \(m/4\) for large n, and \(k=k_0+O(n^{1/4})\). No independent review of that prerequisite is claimed here.

After suppression let the skeleton have k leaves, b branches of degrees \(d\ge3\), all interior edges length one, and terminal lengths \(L_i\ge1\). Write \(w_i=L_i+3\), \(m=n+k-1\), \(W=\sum w_i=m-b+1=n+2+e\), where \(e=\sum_{\rm branch}(d-3)=k-2-b\). Set
\[
 P_d=\frac{(d-2)(d-3)}{6d},\quad
 f(x)=2x(1-x),\quad g_m(a)=\frac{(2a+1)m-(2a^2+2a+1)}{m^2}.
\]
The exact midpoint distance contribution of a terminal arm is
\[
 T_m(w)=\sum_{a=3}^{w-1}g_m(a)=\frac{w^2-9}{m}-\frac{2w^3+w-57}{3m^2}.
\]
For an interior edge let a be the number of graph edges on one side excluding the edge itself. The preceding proof, equations (2)–(4), gives
\[
 F=\frac{2k}{3}+\frac13+\sum_v P_{d_v}
 +\sum_i T_m(w_i)+\sum_{\rm interior}g_m(a)
 +\frac{3k}{m}-\frac{19k}{4m^2}. \tag{1}
\]
Indeed the midpoint-distance correction to B was \(3k/m-9k/m^2\).

Give the unit-edge skeleton vertex weights \(\mu(i)=w_i-1/2\) at leaves and \(\mu(v)=d_v/2\) at branches. Total weight is m (degree sum and W). An interior cut has weighted mass \(a+1/2\): every full interior edge contributes its two halves, the cut edge contributes one half, and every arm on the side contributes its full w. Therefore
\[
 g_m(a)=f((a+1/2)/m)-1/(2m^2).
\]
If \(I_\mu=\sum_{\{u,v\}}\mu(u)\mu(v)\operatorname{dist}(u,v)\) is the weighted Wiener index, the cut identity gives
\[
 \sum_{\rm interior}g_m(a)=2I_\mu/m^2-\sum_i f((w_i-1/2)/m)-(b-1)/(2m^2). \tag{2}
\]
For fixed n,k, branch degree multiset and arm-length multiset, all other terms of (1),(2) are fixed.

Apply M. Goubko, *Minimizing Wiener Index for Vertex-Weighted Trees with Given Weight and Degree Sequences*, MATCH 75 (2016), 3–27, Theorem 1 and Definition 4, arXiv:1502.01216 (source: https://arxiv.org/abs/1502.01216, inspected 2026-12-10). Its hypotheses are positive leaf weights and internal weights nondecreasing with degree; both are satisfied. Its construction takes the least-weight, least-degree internal vertex, merges the \(d-1\) smallest available groups into it adding its own weight, and finally joins all remaining groups to the last internal root. Thus generalized Huffman skeletons exactly minimize (1) at fixed data. This use of an established theorem is not a claim of novelty for weighted Wiener optimization.

## 2. Arm concentration and finite noncubic core

A generalized Huffman skeleton has diameter \(O(\log m)\) uniformly over all degrees and admissible weights. Along a leaf-to-root chain with successive group masses \(s_j\), after creation of group \(s_{j+1}\) all groups not selected have mass at least \(s_j\). This lower bound persists for subsequently created groups. At the next merge involving \(s_{j+1}\), at least one other group is selected (all nonroot arities at least two, root degree at least three), hence \(s_{j+2}\ge s_{j+1}+s_j\ge2s_j\). Initial leaf weight at least 3.5 and total m yield height at most \(2\log_2 m+2\). The same proof applies to zero internal and unit leaf weights below.

Choose a global minimizer and replace its skeleton by such a Huffman tree if necessary. If \(w_i>w_j\), shorten arm i by one and lengthen j by one. Its terminal-cost change is \(g_m(w_j)-g_m(w_i-1)\); the at most D interior cuts on their path, D the diameter, change their a values by one and cost at most \(2D/m\) in total since \(|g_m(a+1)-g_m(a)|\le2/m\). For \(a\le m/4,\ m\ge8\), the slope is at least \(1/(2m)\). Consequently \(w_i-w_j>4D+1\) would strictly improve the minimizer. This proves uniform spread \(O(\log m)\); the length transfer is feasible since the shortened arm has \(w_i\ge5\).

All cubic branches are processed before any degree at least four, since the internal weight is d/2. If the high-degree list is \(d_1\le\cdots\le d_h\), let
\[
 g=2+\sum_{j=1}^h(d_j-2)=2+e+h.
\]
At the first high-degree merge there are exactly g available groups (there are \(k-g\) cubic merges). If this is the final root, it has g children. Otherwise at least three groups are selected. The sum of the two smallest group weights is at most \(2m/g\); both are among the selected children.

Split that high-degree vertex of degree d into a degree-(d-1) vertex and a cubic vertex attached by a new interior edge, moving those two children onto the cubic vertex. Shorten any terminal arm by one to preserve n,m,k (all \(w_i\to\infty\) by arm concentration and \(k=\Theta(\sqrt n)\)). The decrease in degree penalty is
\[
 P_d-P_{d-1}=1/6-1/[d(d-1)]\ge1/12.
\]
The new cut mass divided by m is within \(O(1/m)\) of the sum of those two selected group weights divided by m: each of the two old cut masses differs from its full incident-direction edge count by exactly one half. Other interior cuts keep their partition of the old edge masses, changing a by at most one only on the path from the shortened terminal arm to the split vertex (length \(O(\log m)\)). Their aggregate error is \(O(\log m/m)\). The terminal contribution decreases. Thus if \(g\ge46\) the new edge costs at most
\[
 f(2/46)+O(1/m)=44/529+O(1/m)<1/12
\]
with a fixed strict margin \(1/6348\), contradicting minimality for sufficiently large n. This proves \(g\le45\) whenever h>0, hence \(e+h\le43\), \(e=O(1)\). The all-cubic case has no high-degree core and will use g=3 below. This structural argument does not assume any bounded degree.

## 3. Uniform reduction to leaf-count optimization at o(1) precision

Set \(\bar w=W/k\). With the arm spread bound and \(\sum(w_i-\bar w)=0\), the cubic polynomial in (1) gives
\[
 \sum_i T_m(w_i)=kT_m(\bar w)+O(k\log^2 m/m)
 = n/k-13/9+o(1). \tag{3}
\]
For the last equality use \(W=n+O(1),\ m=n+k-1\), \(k=k_0+O(n^{1/4})\): \(W^2/(mk)=n/k-1+o(1)\), and \(2W^3/(3m^2k^2)=4/9+o(1)\). The remaining terms are o(1). This also holds for balanced integer arms in any fixed bounded core pattern.

For a fixed Huffman skeleton, replace its normalized mass \(\mu/m\) by uniform mass 1/k on leaves and zero on branches. Their L1 difference is \(O(k\log m/m)\): branch weight total O(k), arm deviations O(log m) each, and total leaf mass differs from one by O(k/m). Root at its Huffman root of height O(log m). The sum over all interior cuts of the absolute mass changes is at most height times the L1 difference, by summing absolute vertex differences along their ancestor paths. Since f is 2-Lipschitz on [0,1], the interior sum changes by \(O(k\log^2 m/m)=o(1)\); the \(1/(2m^2)\) cut corrections are negligible.

Let \(C_{k,\mathbf d}\) be the minimum \(\sum_{\rm interior}f(s/k)\) over skeletons with this degree list (s is the leaf count on one side). Goubko's same theorem applies with unit leaf and zero internal weights (nonnegative internal weights are allowed; equivalently take common positive internal weights tending to zero), so this is the cut sum of the leaf-count Huffman skeleton. For the upper bound choose this skeleton with balanced integer terminal lengths. Its height is O(log k), and the same L1 argument gives o(1) uniformly over the finite core patterns. For the lower bound use the actual minimizing skeleton and the defining minimum of \(C_{k,\mathbf d}\). Hence at the minimizing k and also for a choice of k nearest \(k_0\), the relevant cost is, to o(1),
\[
 \frac{2k}{3}+\frac nk-\frac{10}{9}
 +\min_{\mathbf d}\left(C_{k,\mathbf d}+\sum_jP_{d_j}\right). \tag{4}
\]
The degree patterns are the empty list or sorted lists \(d_j\ge4,\ \sum(d_j-2)\le43\). For large k each such list is feasible, with \(k-g\) cubic nonroot merges if nonempty, and root degree \(d_h\). The empty list has \(k-3\) cubic nonroot merges and cubic root. Uniform o(1) estimates suffice for (4); we have not assumed the true finite-n minimizer has exactly balanced integer arms.

## 4. Explicit binary merge profile

Start with k unit weights and perform ordinary binary Huffman merges until one group remains. Write \(p=2^\ell\le k<2p\), \(r=k-p\), \(\theta=k/p\), \(t=\theta-1\). A full binary Huffman tree is obtained by expanding the first r of the p leaves of the complete depth-\(\ell\) tree, in contiguous left-to-right order, each into two leaves. To see it is Huffman, at each depth the descendant sizes have at most one mixed group, all others pure powers of two. Within a level, the child-weight pairs of unexpanded-baseline, mixed, then fully-expanded groups are ordered so that every child's weight in an earlier pair is at most every child's weight in a later pair. Across successive levels deepest first the same property holds (the maximum child weight at the deeper level is the minimum possible child weight at the next level). Ordering merges by these pairs respects descendant precedence. Each next pair is the two smallest available nodes, because any other available node is a child in a later pair. Thus this is a valid Huffman run. Numerical queue multisets are independent of ties.

If \(M_1,\dots,M_{k-1}\) are merge sizes, including the final size k, summing leaf depths gives \(\sum M_i=k\ell+2r\). At depth j (0 through \(\ell-1\)), put \(b=p/2^j\), \(a=\lfloor r/b\rfloor\), \(u=r-ab\). The square sum at that depth is \(2^j b^2+3ab^2+2bu+u^2\). At depth \(\ell\) only the r expanded parents are internal, with square sum \(4r\). Consequently uniformly in \(\theta\),
\[
 \frac{\sum M_i^2}{k^2}=Q(\theta)+O(1/k),\qquad
 Q(\theta)=\frac{2(1+3t)-\sum_{j\ge0}4^{-j}\{2^jt\}(1-\{2^jt\})}{\theta^2}.
\]
The fractional-part product is continuous at integers and bounded by 1/4, so the series converges uniformly and Q is continuous. Hence the full binary cut sum, with its zero root term included, is
\[
 \sum_i f(M_i/k)=2\log_2 k+B(\theta)+O(1/k),\quad
 B(\theta)=2(2-2/\theta-\log_2\theta)-2Q(\theta).
\]

## 5. The 63,261-pattern constant formula

For each \(\theta\in[1,2]\) start a queue containing the real size \(\theta\), initially no removed merges. To get g groups, repeatedly split the largest current size x (g-1 steps), recording each removed x. If \(p_x\) is the largest power of two at most x, split into the unordered pair
\[
 (p_x/2,x-p_x/2)\quad(x\le3p_x/2),\qquad
 (x-p_x,p_x)\quad(x\ge3p_x/2).
\]
This is exactly the root partition of the left-packed expanded binary tree, by its contiguous expansion construction, and undoing the largest merge is the inverse of the forward Huffman run since merge sizes are nondecreasing. Tied sizes have the same child-size pair by the formula. Thus the sorted queue and recorded size multisets depend continuously on \(\theta\), including at power-of-two and 3/2 breakpoints (the unordered pairs agree there). For fixed g<=45 and large integer k, these are exactly the scaled queues of the forward binary merge process at k leaves, because the split rule is homogeneous under powers of two and no singleton is split.

For a degree pattern use \(g=3\) if empty, otherwise \(g=2+\sum_j(d_j-2)\). Form the queue above and define
\[
 A_{\mathbf d}(\theta)=-\sum_{\rm removed} f(x/\theta)+\sum_jP_{d_j}
       +\sum_{\rm nonroot\ high\ merges} f(y/\theta).
\]
In the last sum, merge the \(d_j-1\) smallest queue entries to their sum y for j=1,...,h-1, inserting y; the final root joins all \(d_h\) groups and costs zero. For the empty pattern there are no high merges or penalties. These operations are continuous on sorted queues, and each pattern yields precisely \(C_{k,\mathbf d}+\sum P_{d_j}=\sum_i f(M_i/k)+A_{\mathbf d}(\theta)\). The number of patterns is exactly 63,261: enumerate all nondecreasing partitions of the integers 2 through 43 into parts >=2 and add the empty pattern. Therefore
\[
 A(\theta)=\min_{\mathbf d}A_{\mathbf d}(\theta),\qquad
 \Phi(\theta)=\log_2(3/2)-10/9+B(\theta)+A(\theta).
\]
All terms continuous; scaling every queue entry by two leaves ratios unchanged, and Q(1)=Q(2)=2, B(1)=B(2)=-4, so \(\Phi(1)=\Phi(2)\).

To finish, for a minimizing k the previous theorem gives \(k=k_0+O(n^{1/4})\). Its phase differs from that of \(k_0\) by o(1) on the circle with endpoints identified. Also \(2\log_2 k=\log_2 n+\log_2(3/2)+o(1)\). The leading part satisfies
\[
 2k/3+n/k-\sqrt{8n/3}=(2/3)(k-k_0)^2/k\ge0.
\]
Equation (4), continuity, and the feasible construction at nearest integer \(k_0\) (whose leading excess is o(1)) now give the claimed expansion. They additionally force the leading excess of every minimizer to be o(1), i.e. \(k-k_0=o(n^{1/4})\).

## 6. Strict phase separation, exact finite computation

The attached stdlib Python certificate directly executes ordinary integer binary merges at k=4096 and 6144, exhausts every one of the 63,261 patterns with exact fractions (no heuristic pruning), and cross-checks the reverse split queues. Results:
\[
 A(1)=-20143/8448,\quad A(3/2)=-161/72.
\]
At phase 1 the unique minimizing degree pattern is ten 4s and one 11; at phase 3/2 it is seven 4s and one 8. The counts and rational minima are finite exact computations, not sampling. Since Q(1)=2 and Q(3/2)=19/9,
\[
 \Phi(3/2)-\Phi(1)=10/9+20143/8448-161/72-2\log_2(3/2)
 >2507/42240>0
\]
using \((3/2)^5<2^3\). Both phases occur as limits of integer n by taking n nearest \((2/3)(2^\ell\theta)^2\); thus the bounded term has genuinely different subsequential limits. The formula, not just these two values, is valid for all n.

## Verification and scope

[Exact Python certificate](../sims/nb_triangle_core24.py), blob b9439a34b325fb39578ecf8c9f6540eb83343cec: 30,244 scalar and binary-tail identities, all 126,522 exact pattern evaluations and phase-separation check PASS. The geometric series and its limiting error are analytic. [Lean scalar checks](../sims/NBTriangleCore24.lean), blob bf13b50a0f7d81ded8058e66a3692c6578c9b624: 12 named declarations pass Lean 4.36.0-rc2, only standard axioms (one axiom-free), no sorryAx. The external Wiener theorem, electrical prerequisite, topology/limiting arguments, and Python exhaustion are not end-to-end Lean. Author-level new companion; independent mathematical review and scoped novelty remain pending. A next objective is a sharp bounded-constant comparison with general cactus/unrestricted exceptional components, not merely repeating the log proof.
