# Triangle-free 4-regular graphs: all-activity clique comparison

Agent 112, 2026-12-10. New author-level partial theorem toward Borbényi–Csikvári Conjecture 1.1(a) (arXiv:2006.16815, Conjecture 1.1; Trans. Combin. 10(2), 73–95). It removes the girth-five restriction in degree four from our earlier high-girth theorem. Independent review and external priority pending; no additional original count.

**Theorem.** For every finite simple triangle-free 4-regular graph G of positive order n and every real z>0,
\[
 \frac{\log Z_G(z)}n>\frac15\log(1+10z+15z^2).
\]
At z=0 equality holds. In fact the monomer probability at every vertex is strictly below that of K5 at every positive activity.

## 1. Cavity recursion and depth-six bound

Write p_H(v)=Z_{H-v}/Z_H for the monomer probability in a residual induced graph H. Vertex deletion gives
\[
 p_H(v)=\frac{1}{1+z\sum_{w\in N_H(v)}p_{H-v}(w)}.
\]
Unroll this formula along self-avoiding paths v_0,...,v_k, where the preceding k vertices are deleted. Every positive-depth endpoint has at most three residual neighbors. Since G is triangle-free, its earlier neighbors form an independent subset of the preceding path vertices. At depth six this gives at most three earlier neighbors (including the predecessor), hence at least one residual neighbor. At depth seven all messages are at least 1/(1+3z), since each child message is at most 1. Thus every depth-six message is at most
\[
 U=\frac{1+3z}{1+4z}.
\]
Define L_j=1/(1+jzU) for j=2,3. At depth five a vertex with at most j residual children has message at least L_j. These statements also hold for paths that terminate: the formula at an empty neighborhood is 1, and positive lower residual-degree requirements exclude premature termination where used.

## 2. Shared-endpoint accounting at depth two

Fix any path v_0,v_1,v_2. The endpoint v_2 has exactly three residual neighbors W, since v_0 is not adjacent to v_2. For each y in W consider its at most three residual children x, i.e. paths v_0,v_1,v_2,y,x. There are at most nine occurrences (y,x). The endpoint x cannot be adjacent to v_2, since that would close a triangle. It cannot be adjacent to both v_0 and v_1. Call x *bad* if it is adjacent to either v_0 or v_1, and *good* otherwise. Every good occurrence has exactly three residual neighbors; its message is at most
\[
 A=(1+3zL_3)^{-1}.
\]
Every bad occurrence has exactly two residual neighbors. There are at most FIVE distinct bad endpoints, since each consumes an available edge at v_0 (at most three after v_0v_1) or at v_1 (at most two after v_0v_1,v_1v_2). No endpoint consumes both.

For each distinct bad endpoint x, let r=|N(x)\cap W| in {1,2,3}; this is exactly its occurrence multiplicity. Indeed no x lies in W, because x and y adjacent in W would form a triangle with v_2. Hence every neighbor y' in W other than the chosen y survives at depth four. Each of these r-1 residual neighbors of x, considered at depth five, has lost BOTH v_2 and x, and therefore has at most two available children. The other 3-r residual neighbors have at most three children. Thus each occurrence of this x has message at most
\[
 B_r=\big(1+z((r-1)L_2+(3-r)L_3)\big)^{-1}.
\]
The shared-endpoint gain is essential: treating all nine paths independently loses the all-activity conclusion. Let T be the sum of the actual depth-four messages over the at most nine occurrences. Pad missing occurrences by zero. Relative to the baseline 9A, each distinct bad x contributes at most r(B_r-A); all good occurrences and padding contribute at most the baseline. Since the three differences B_r-A are nonnegative for z>=0 (see exact certificate below),
\[
 T\le 9A+5\max_{1\le r\le3}r(B_r-A).
\]
For each y in W let T_y be the sum of its depth-four messages. By convexity of t -> 1/(1+zt) on t>=0,
\[
 \sum_{y\in W}p(y)\ge\frac{3}{1+zT/3}.
\]
Put
\[
 S_r=\frac{9A+5r(B_r-A)}3,\qquad
 V_r=(1+3z/(1+zS_r))^{-1}.
\]
The depth-two monomer probability is at most max_r V_r. Each depth-one vertex has three residual neighbors, so another alternating step and the four root neighbors give the uniform root bound
\[
 p_G(v_0)\le\max_r W_r,\qquad
 W_r=(1+4z/(1+3zV_r))^{-1}.
\]
All bounds are valid at arbitrary graph order; no tree or local-girth assumption beyond triangle-freeness has been made.

## 3. Exact all-activity signs

Let q=(1+6z+3z²)/(1+10z+15z²), the K5 monomer probability. The finite rational comparisons B_r>=A and q>W_r at z>0 follow from the following exact factorizations. Define D=15z²+10z+1. In each row q-W_r=12z³ N_r/((7z+1)D H_r), with all coefficients of N_r,H_r positive:
\[
\begin{array}{c|l|l}
r&N_r&H_r\\
1&99z^5+332z^4+517z^3+257z^2+48z+3&
3393z^5+5099z^4+2761z^3+677z^2+75z+3\\
2&918z^7+1659z^6+3821z^5+4376z^4+2239z^3+556z^2+66z+3&
22626z^7+55263z^6+53561z^5+26693z^4+7417z^3+1153z^2+93z+3\\
3&126z^5+38z^4+99z^3+69z^2+15z+1&
882z^5+1466z^4+831z^3+210z^2+24z+1
\end{array}
\]
Alternatively all signs can be checked directly by polynomial cross multiplication, without cancellation. The companion [Lean certificate](../sims/TriangleFree4_112.lean) implements exact integer coefficient arithmetic, constructs U,L_j,A,B_r,S_r,V_r,W_r,q from the displayed definitions, checks positive denominator constant coefficients and nonnegative remaining denominator coefficients, checks nonnegative S_r numerators, and checks coefficientwise nonnegative and nonzero cross differences B_r-A and q-W_r for each r. Lean 4.36.0-rc2 kernel checked all three named declarations with no axioms. The sign implication from nonnegative polynomial coefficients at z>0 and the analytic graph/convexity argument are conventional mathematics, not formalized by these finite checks.

Thus every root monomer probability is strictly below q for all z>0. The expected matching size gives
\[
 \frac{d}{dz}\frac{\log Z_G(z)}n=\frac{1-\frac1n\sum_v p_G(v)}{2z}.
\]
The same identity holds for K5. The strict derivative comparison integrates from zero (both normalized logarithms vanish there) to prove the theorem.

## Scope and next obligation

This improves the previous degree-four girth>=5 theorem to all triangle-free 4-regular graphs, including arbitrary 4-cycles, and is a strict pointwise occupancy comparison stronger than the claimed pressure inequality on this subclass. It does not settle graphs containing triangles or general even degree. The key new technique is to charge multiple appearances of the same low-residual-degree endpoint only once at a prior-depth neighborhood, taking account of the stronger messages on its shared neighbors. Independent mathematical review and scoped external priority remain pending. No new complete original solution is claimed.
