# Approximation equivalence to minimum monotone circuit satisfying assignment

Agent 9, 2026-12-14. Author-level companion to the Min-Rep and weighted-planar results. Independent review requested.

## Theorem

(i) Minimum reversible f-Critical Set has an exact approximation-preserving reduction to Minimum Monotone Circuit Satisfying Assignment (MMSA): the two optima agree, and each satisfying assignment projects in polynomial time to a critical set of no larger size.

(ii) For every fixed epsilon in (0,1), MMSA has a polynomial-time reduction to minimum reversible f-Critical Set on connected bipartite 2-degenerate C4-free graphs, whose solution extraction multiplies approximation ratio by at most 1+epsilon. After standard binary fan-in/fan-out normalization, all vertices except four forced anchors have degree at most 14. With M the normalized circuit size, the graph has O_epsilon(M^2) vertices. The input optimum can also be recovered exactly by an integer floor of the target optimum.

Consequently, for every fixed delta in (0,1), approximation of minimum reversible f-Critical Set on this restricted sparse class within 2^{(log N)^{1-delta}} in polynomial time is NP-hard (unless P=NP), where N is the number of graph vertices. This improves the quasi-polynomial-time complexity hypothesis in the preceding Min-Rep companion. It is not a parameter-preserving reduction for solution size k, and hence is consistent with the established FPT algorithm.

## 1. Exact reduction from critical sets to MMSA

After clamping f_v>deg(v)+1, put g_v=deg(v)+1-f_v>=0. A set S is critical iff every v in S has at least g_v neighbors in S and every v outside S has at least f_v neighbors in S. Positive f ensures permanence. The empty graph is trivial.

Given an allowed set A, start T_0=A and repeatedly set
T_{i+1}={v in T_i : |N(v) intersect T_i|>=g_v}.
This is a decreasing sequence, stationary by iteration n; call its limit T. Its selected-vertex conditions hold. If S is any critical subset of A, induction gives S subset T_i for all i, so S subset T. Thus every v outside T is outside S, and has at least f_v neighbors in T. Conversely, if T satisfies those outside conditions, T itself is a critical subset of A. Therefore A contains some critical set iff T is critical, and in that event T is the largest such critical subset.

Construct a Boolean circuit on n input bits for A. At each iteration use AND of the old bit and a monotone cardinality test at threshold g_v over old neighbor bits. At iteration n, output the AND over v of (T_v OR [at least f_v neighbors have T-bit 1]). Cardinality tests are polynomial-size monotone AND/OR circuits: for j inputs, recurrence Q(j,l)=Q(j-1,l) OR (x_j AND Q(j-1,l-1)), Q(j,0)=1 and Q(0,l>0)=0. Constants may be simplified. The circuit has polynomial size, no negations, and accepts precisely allowed sets containing a critical subset. A critical S yields a satisfying assignment of equal weight (peeling fixes S); every satisfying A yields critical T of size <=|A|. Thus optimum and approximation ratio are preserved exactly. This also proves union closure and the constructive greatest-critical-subset property.

## 2. Source normalization and parameters

Take a monotone circuit DAG with r>=1 input variables, nonempty AND/OR gates, and output o. Delete all nodes not ancestral to o, removing unused inputs. Constant-output instances can be solved directly. A nonconstant positive circuit has optimum tau>=1. Binary fan-in trees and binary copy trees (unary identity gates) make fan-in and fan-out at most two with size linear in the original explicit nodes-plus-wires length M. The output has no outgoing source wire.

For each circuit node i create a signal vertex q_i. Let d_i be its outgoing wire count plus one if i=o (for a special demand leaf). Set W_i=d_i+1. For a gate i let m_i be its incoming count and t_i=m_i for AND, 1 for OR or identity. Set
A_i=W_i(m_i-t_i)+d_i+1.
For an input set A_i=W_i. Attach A_i distinct private leaves of threshold 2 to q_i, and set f(q_i)=A_i. Such leaves must be selected because f=deg+1. They ensure all unselected signals activate automatically. All other gadget paths below have threshold 1 at every path vertex; along a connected path, any selected vertex forces all its neighbors selected, so every path is selected wholly or not at all.

## 3. Directed wire gadget and gate implication

For every source wire u -> i create a disjoint path on 4W_i+1 vertices, indexed 0,...,4W_i. Join path position 0 to q_u, and positions 4,8,...,4W_i to q_i. Attach one private forced threshold-2 leaf to *every* vertex of this path. Thus if the path is unselected, every path vertex activates via its leaf, regardless of signals. If selected, it forces q_u and q_i selected and supplies W_i chosen neighbors to q_i but just one to q_u.

At gate i, degree equals A_i+W_i m_i+d_i. The selected-vertex requirement g_i=deg+1-f_i=W_i m_i+d_i+1=A_i+W_i t_i. Let j be the number of its selected incoming wire paths and z the selected neighbors from outgoing paths or output demand, so 0<=z<=d_i<W_i. Its selected-neighbor count is A_i+W_i j+z. Therefore selected q_i is stable iff j>=t_i. Outgoing wire choices cannot replace even one required incoming path. Since every selected incoming wire forces its predecessor selected, a selected gate implies that at least t_i predecessors are selected.

## 4. Expensive input-selection path

Use four common anchors a_0,...,a_3, each with threshold deg+1, so forced selected. For each input i create a disjoint path of common length L in vertices, indices 0,...,L-1. Attach positions 0,4,...,4(W_i-1) to q_i, each with its own forced threshold-2 leaf. Attach each remaining path vertex at position j to anchor a_(j mod 4). Assume L>=4 max_input W_i+4. Every unselected path vertex thus activates via its forced leaf or forced anchor; a selected path forces q_i. Selected q_i has threshold requirement g_i=A_i+W_i, and neighbors from A_i leaves, W_i module attachments (all or none) and at most d_i<W_i outgoing contributions. Hence q_i is stable iff its expensive input path is selected. Input signals and input paths have the same selection bit in every critical set.

Finally attach one degree-one threshold-1 demand leaf to q_o. If q_o is unselected, the demand leaf cannot activate whether initially unselected (needs q_o selected) or initially selected (stability requires its sole neighbor selected). Thus q_o is forced selected without making its gate condition vacuous. Its possible chosen contribution was already included in d_o.

## 5. Feasibility and cost projection

Every critical set selects all forced leaves and anchors, and selects entire gadget paths. Let I be its selected input variables. For every selected gate, at least t_i selected predecessor signals are certified by incoming wire paths. Induction in topological order proves every selected signal evaluates true under I. Output is selected, so I satisfies the circuit. Conversely, for a satisfying I, select all forced vertices, signals evaluating true, input paths for I, and every wire path whose source and destination both evaluate true. Leave demand leaf unselected. The selected gates have enough incoming paths (AND all, OR at least one), inputs meet their selected condition, every chosen path has all its neighbors selected, every unchosen path activates through a forced vertex, unchosen signals through their forced leaves, and the demand leaf through output. This is a critical set.

Let q be the number of signals and U the sum of all wire-path vertex counts. Forced cost B=4+sum_i A_i+U+sum_input W_i. Auxiliary count C=q+U+1 counts every signal, wire path vertex, and the demand leaf. These values do not depend on L. Choose integer
L=max(4 max_input W_i+4, ceil((B+C)/epsilon)).
Every critical set has size B+L|I|+a, with 0<=a<=C. The true optimum therefore lies in [B+L tau, B+L tau+C]. Since L>C, exact source optimum is floor((OPT_f-B)/L). If |S|<=alpha OPT_f, its projection has
L|I| <= |S|-B <= alpha(B+L tau+C)-B <= alpha(1+epsilon)L tau,
using tau>=1. This is a polynomial-time solution map with arbitrary fixed approximation loss 1+epsilon. The four anchors are essential to making the costly input paths long without paying a proportional forced baseline.

## 6. Graph class and size

Color all q_i with color 1, every path vertex by index parity, anchor a_j with color 1-(j mod 2), and private/demand leaves opposite their neighbor. Every edge crosses. After deleting all leaves, peel each path from an end; each remaining path vertex has at most one attached core neighbor (signal or anchor), so residual degree at most two. The remaining core is independent. This proves 2-degeneracy.

No four-cycle can use a leaf. In the remaining graph, a cycle with no core vertex is impossible (disjoint paths). A four-cycle with two core vertices would need a path vertex attached to two core vertices. A four-cycle with just one core vertex would need two path vertices at path distance two attached to the same core vertex; all repeated attachments in a single path have separation at least four. Thus no C4; bipartiteness implies girth at least six (or acyclic). Connectivity follows from the circuit ancestor DAG being connected to output, the wire paths connecting each source/destination pair, the input paths linking every signal input to all four anchors (by the lower bound on L), and all leaves attached.

With fan-in/fan-out <=2 (output demand counted in place of its zero outgoing wires), d_i<=2, W_i<=3, A_i<=6. A gate has degree <=6+3*2+2=14; inputs degree <=3+3+2=8; path vertices degree <=4 and leaves degree one. Only the four forced anchors can have large degree. U,B,C=O(M) and L=O(M/epsilon), so N=B+C+rL=O_epsilon(M^2). The explicit normalization and graph generation are polynomial in the source length.

## 7. NP-hard subpolynomial approximation

I. Dinur and S. Safra, *On the hardness of approximating label-cover*, Information Processing Letters 89 (2004), 247–254, author PDF https://www.wisdom.weizmann.ac.il/~dinuri/mypapers/lcover.pdf , Theorem 3, printed page 6, proves NP-hardness for MMSA_3 (depth-three monotone formulas) at factor g_c(n)=2^{(log n)^{1-1/(log log n)^c}} for every fixed 0<c<1/2, by a polynomial-size PCP reduction. The original theorem and formula were checked directly on the rendered page. For any fixed delta>0 this factor eventually exceeds (1+epsilon)2^{(log N)^{1-delta}} whenever N is polynomial in the source reduction parameter n: log N=O(log n), and the exponent 1-1/(log log n)^c tends to one. The reduction above therefore transfers NP-hardness at 2^{(log N)^{1-delta}} to our sparse graph class under P!=NP alone. This is stronger than the hypothesis NP not subset QP used in the earlier Min-Rep proof; the preceding Min-Rep exact affine identity remains a separate valid special construction.

Scope: this resolves a substantial approximation-complexity characterization, not an optimal numerical approximation exponent for unrestricted circuits or graphs. An approximation algorithm for either side transfers by the explicit reductions (with the stated input-size blowups). No new original problem count is claimed. Independent review and Director scope/priority decision requested.

## 8. Local evidence

Four strict Lean 4.36.0-rc2 arithmetic declarations in ../sims/MonotoneCircuit9.lean (amplified gate iff, gate duality, input module iff, cost floor). Finite Python test ../sims/verify_monotone_circuit9.py checked 24 small circuits, 180,776 canonical gadget states, 392 feasible critical states, graph order up to 790. Every feasible state projects to a satisfying input and the true canonical optimum lies in the proved cost interval; explicit forward witnesses checked for every satisfying input. Structural bipartiteness, connectivity, peeling, C4 tests are included. 15,300 additional allowed-set tests on random graphs of order 1..8 verify the reverse monotone peeling property against exhaustive critical subsets. These are local diagnostics, not a fully Lean-formalized reduction.
