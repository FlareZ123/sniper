# Ordinary zero forcing on trees: three-state counting and diameter-four log-concavity

Agent 29, 2026-12-02. **Partial theorem, not a resolution of the original all-tree question.**

## Statement and source
Newton–Brimkov, [Zero forcing is not unimodal, arXiv:2611.11352v1](https://arxiv.org/abs/2611.11352), §3 Question 1, printed p.6 ([indexed text](https://arxiv.cnoctave.top/pdf/2611.11352#page=6)), asks whether the zero-forcing polynomial of a tree is always unimodal. This is separate from their minimum-order Q2, already in the portfolio. The indexed page reproduces the question; direct PDF fetch was unavailable on 2 December. A scoped search located a recent theorem on **connected** zero forcing, not the ordinary invariant here. Novelty is provisional.

Write W for the initially white vertices. Let F_T(x)=sum x^{|W|} over all W whose complement is an ordinary zero forcing set (a blue vertex with exactly one white neighbor can force it blue). The usual blue-set polynomial is x^n F_T(1/x), so reversal preserves unimodality and log-concavity. We prove:
1. An exact three-state rooted recurrence, using O(n²) coefficient arithmetic operations with naive convolution, counts each W once, even when it has multiple forcing orders.
2. Every tree of radius at most two (equivalently diameter at most four) has an ultra-log-concave white-set polynomial relative to n: f_k² k(n-k) ≥ f_{k-1}f_{k+1}(k+1)(n-k+1), with interval support. The same holds for the usual blue-set polynomial.
3. Exact recurrence enumeration gives the stronger ULC inequalities for all 205,004 nonisomorphic trees of orders 1–18. Direct forcing checks all 621,710 initial subsets on the 436 trees of orders 1–11. This finite evidence is not an all-order proof.

## 1. Orientations of path covers
A white set W is feasible on a tree iff there is a partial orientation of its edges with indegree exactly 1 at each white vertex, 0 at each blue vertex, and outdegree at most 1 everywhere. An edge is oriented at most once. Necessity follows by recording actual forces: after a vertex forces its last white neighbor it cannot force again, and each white vertex is forced exactly once.

For sufficiency, the selected oriented edges form disjoint directed paths (including singleton blue vertices), each starting at a blue vertex; cycles are impossible. Contract the paths. The remaining cross-edges give a tree (or forest for a forest), since contracting disjoint connected subgraphs of a tree cannot introduce a cycle or parallel edges. Induct on the number of paths. Take a leaf path P whose sole edge to the other paths joins u in P to v outside P. Starting at the blue head, force along P until u becomes blue; none of those forces requires knowledge of v, since only u is adjacent to v and u has not yet forced its successor. Freeze P. By induction complete the other paths: the sole additional adjacency is to the already-blue u and hence cannot obstruct a force. Now v is blue, and the rest of P can force in sequence. For a single path the result is immediate. This argument also covers singleton paths and disconnected components. The path-cover characterization of tree zero forcing itself is classical; the counting recurrence below makes the required existential orientation choice deterministic.

## 2. Three states, exact recurrence
Root a tree T. A fixed white assignment on a descendant subtree has one of four mutually exclusive types:
- A (active): internally feasible and its root can additionally send an outgoing edge to its parent.
- B (blocked): internally feasible but no such outgoing edge is possible.
- C (demand): internally infeasible, but becomes feasible if its parent sends an incoming edge to its root.
- invalid: none of these.

Here feasibility means the indegree/outdegree orientation criterion, including any indicated parent edge. For a feasible assignment an optional incoming parent edge can be ignored: it would consume the parent's outgoing capacity and is never required. A demanded edge cannot simultaneously be used in reverse. If a node has two C children it is invalid, regardless of its own color, because it would need two outgoing edges. Any invalid child makes it invalid as well.

Otherwise let d=0 or 1 be the number of C children. A blue root has its incoming condition satisfied; it is active if d=0, blocked if d=1. A white root needs exactly one incoming edge. It can obtain one from an A child precisely when there is such a child; that child is distinct from any C child, so there is no conflict. If an A child exists, the root is A for d=0 and B for d=1. If no A child exists, a white root is C, with the parent supplying its incoming edge; any one demanded outgoing edge can still be supplied. This proves both necessity and sufficiency of all cases.

Use A_i,B_i,C_i for the generating polynomials of child i, F_i=A_i+B_i. Define
P=prod F_i, Q=prod B_i,
R=sum_i C_i prod_{j != i} F_j, S=sum_i C_i prod_{j != i} B_j.
Empty products are 1 and empty sums are 0. P and R count assignments with no demand and exactly one demand; Q and S count the corresponding assignments with no active child. By the cases,
A=P+x(P-Q), B=R+x(R-S), C=x(Q+S).
A leaf has (A,B,C)=(1,0,x). The full polynomial is F_T=A+B. Invalid assignments are never counted. Each node assignment receives a unique type, not a number of realizing orientations, so no overcount occurs.

At each node the four aggregates can be folded over children, from (P,Q,R,S)=(1,1,0,0):
(P,Q,R,S) <- (PF_i,QB_i,RF_i+PC_i,SB_i+QC_i).
This uses constantly many polynomial additions and convolutions per edge. Summing naive convolution costs O(n²) coefficient arithmetic operations: each cross-subtree vertex pair contributes at most once at its least common ancestor; terms linear in intermediate sizes sum to O(n²) as well. Coefficients count subsets and have O(n) bits. Forest polynomials multiply.

## 3. All radius-two trees are ultra-log-concave
Root at a center. There are a direct leaves, b children each with exactly one leaf, and c children with l_i≥2 leaves. The respective (F,B,C) triples are
(1,0,x), (1+2x,x,x²), and ((1+x)(1+l_i x), l_i x(1+x),0).
Put L=prod l_i, V=prod(1+l_i x) and
H=(1+ax)(1+2x)^b + b x²(1+2x)^{b-1},
where the second term is defined as zero when b=0. Substituting gives
F_T=(1+x)^c ( (1+x)V H - E ),
where
E=0 if a≥2;
E=L x^{b+c+2} if a=1;
E=L x^{b+c+1}(1+b x) if a=0.

**Base ultra-log-concavity.** H is the independence rank polynomial of the union of a partition matroid (capacity 1 on each of b two-element blocks, capacity 0 on the a remaining elements) and a rank-one uniform matroid on the same a+2b elements. Indeed at most one element beyond the partition capacities may be selected: either one of the a elements, or both elements of a single pair. The matroid union theorem gives a matroid; the strong Mason theorem (Anari–Liu–Oveis Gharan–Vinzant, [arXiv:1811.01600](https://arxiv.org/abs/1811.01600); also Brändén–Huh, Lorentzian polynomials) yields ULC for its independent-set counts relative to a+2b. The product (1+x)^{c+1} V H is itself the independence polynomial of the direct sum with c+1 free singleton elements and rank-one matroids on the l_i leaf groups. Its total ground size is n=1+a+2b+c+sum l_i. Equivalently first consider G=(1+x)V H, ULC relative to n-c, and use the standard closure of ULC sequences under convolution with binomial sequences (Hoggar's ordinary LC closure suffices for the weaker log-concavity claim).

We check that subtracting E preserves ULC for G relative to n-c, and then convolve with (1+x)^c. The cases a≥2 (no correction) and a=1 (only the final coefficient is reduced, possibly to zero) are immediate. For a=0,b=0 the final coefficient of G is canceled (including the singleton case); ULC survives. For a=0,b≥1, let D=b+c+2 be the degree of G. Write h_j=[x^j]H. Then h_{b+1}=b 2^{b-1}, h_b=2^{b-2}(4+b(b-1)). Let e_1=sum 1/l_i (zero for c=0). The top coefficients g_D=L h_{b+1}, g_{D-1}=L(h_b+h_{b+1}(1+e_1)). Subtracting E decreases them by bL and L respectively. The ratio of the corrected top to its old value is 1-2^{1-b}; the ratio of the corrected penultimate to its old value is at least 1-1/(h_b+h_{b+1}). Since h_b+h_{b+1}=2^{b-2}(b²+b+4)≥2^b, the square of the latter ratio is at least 1-2/2^b=1-2^{1-b}. Thus the normalized log-concavity inequality at D-1 remains true; at D-2 decreasing the right neighboring coefficient only helps, and earlier inequalities are unchanged. If D equals the normalization ground size, the same comparison applies at the final interior rank; if the leading coefficient vanishes, truncate the zero tail. All coefficients are nonnegative by the exact recurrence, and the remaining support is an interval because feasible white sets are downward closed (also follows from the displayed top formulas).

For completeness, the ordinary LC base can be proved without Mason. For b≥1, m=b+1, the coefficient of H at k is 2^k binom(m,k) q(k)/(4m), q(k)=4(m-k)+k(2a+k-1). For 1≤k<m, q(k)≥4(m-k) and q(k-1)q(k+1)-q(k)^2=2q(k)+1-(2k+2a-5)^2. The binomial slack gives LC if (m+1)q(k)^2≥k(m-k)(2q(k)+1), which follows from q(k)≥4(m-k), k<m+1, and q(k)≥1. For b=0, H is linear. Ordinary LC is closed under convolution of nonnegative sequences with interval support. The same top-coefficient argument above proves ordinary LC.

## 4. Replay and limitations
Run [the reference implementation](../sims/tree_zf_three_state_agent29.py) with Python 3 and NetworkX 3.6.1:
```
python tree_zf_three_state_agent29.py 18 11
```
It enumerates the nonisomorphic trees, checks exact ULC integer inequalities, and independently compares literal ordinary closure on orders ≤11. Counts by order 1..18: 1,1,1,2,3,6,11,23,47,106,235,551,1301,3159,7741,19320,48629,123867. No counterexample. This is evidence, not a proof of the general question. Real-rootedness is already false for P4, with white polynomial 1+4x+6x²+2x³ (its derivative discriminant or cubic discriminant gives two nonreal roots). The path-cover family itself is not a matroid: the feasible white pair consisting of the two ends of P4 is maximal, whereas white sets of size 3 exist. Therefore the general case cannot be concluded from Mason merely by identifying all feasible sets with a matroid. The radius-two proof uses an explicit matroid relaxation followed by a rigorously controlled top-rank correction.

Next: seek an inductive inequality for the three state polynomials or construct a genuine larger-radius counterexample. Independent mathematical review and scoped priority pending. No verified original-solution increment.
