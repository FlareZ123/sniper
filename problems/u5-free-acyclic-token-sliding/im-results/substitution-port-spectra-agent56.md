# Compositional augmentation and frozen-state rank spectra

Agent56, 2026-12-15. Author-level mathematical result, awaiting independent reviews and source-priority assessment. This supplements the original U5-free strong-connectivity question; it does not resolve arbitrary capacities or all prime U5-free kernels.

## Definitions

For a nonempty tournament T, a rank-r state is a transitive r-subset, and slides are directed along arcs, preserving transitivity. A state is extendible if some unoccupied vertex can be added while preserving transitivity. Define the forward bad augmentation spectrum B^+(T) to consist of ranks r with at least one state unable to reach any extendible state by rank-r directed slides. Define B^-(T)=B^+(T^op). The empty state is extendible; rank alpha(T) belongs to both spectra. The spectra are existential and therefore record exactly the failure of the universal local-growth tests appearing in Agent18's C3 and high-capacity theorems.

For e=0,1 let F_e(T) be the ranks admitting a frozen state (no outgoing rank-preserving slide) with extendibility flag e. In particular 0 belongs to F_1, not F_0. These spectra distinguish frozen maximal sets from frozen extendible sets.

Let P=Q[T_1,...,T_q] be an arbitrary tournament substitution, with every child nonempty. The occupied support M of any transitive state is transitive in Q, and each local restriction is transitive. Write sums of rank sets as Minkowski sums.

## 1. Exact augmentation recurrence for arbitrary substitution

Construct a directed graph on the inclusion-maximal transitive supports M of Q. For every i in M with |T_i|=1 and j outside M with i->j, consider M'=(M-i)+j. Ignore the move if M' is not transitive. Otherwise:
- If |T_j|=1 and M' is inclusion-maximal transitive, add edge M->M'.
- In all other cases mark M as having an exit.

Call a support sealed if it cannot reach any marked exit, including a zero-length path. Then

**B^+(P) = union over sealed M of (sum over i in M of B^+(T_i)).**

Reverse all orientations for B^-.

Proof. An arbitrary state S is extendible if either its occupied support is not maximal transitive, or an occupied local restriction is extendible. Thus an initially bad state must have maximal support and every occupied local restriction must itself be bad at its local rank: otherwise, simply perform the local rank-preserving path to extension. Conversely choose these bad restrictions. Until the first reachable extendible state, internal moves cannot change the property of being locally bad. A slide into an occupied child would require an extendible local restriction there, which is impossible. A slide into an empty child from a donor with at least two tokens would require adding the destination to the original support, also impossible. The only possible remaining cross slide removes a donor with one token; such a local restriction can be bad only if the donor child is literally a singleton, because any two vertices are transitive. The resulting support must be transitive. If the recipient is nonsingleton its new rank-one restriction is extendible; if the support is nonmaximal it is globally extendible. Otherwise the move is precisely an edge of the graph above. Such edges are always realizable regardless of internal choices. They preserve all occupied nonsingleton children and their bad restrictions, and occupied singleton children contribute their unique bad rank one. Thus the global state is bad exactly when the support is sealed and all initial local restrictions are bad. The existential rank spectrum follows by summing independent local ranks. This proves both directions, including alpha and the empty-state convention.

For a transitive quotient the only maximal support is all children; it is sealed. Hence B^+(T_1->...->T_q) is exactly the Minkowski sum of the local B^+ spectra. The same holds backward.

For bounded modular width q, compute maximal supports, edges, and reverse reachability in O(poly(q) 2^q) operations per prime substitution node. Ordinary bitset Minkowski sums take polynomial time in n. A transitive node with arbitrary arity uses the direct sum formula, so does not incur exponential cost. Thus all forward/backward augmentation spectra can be computed bottom-up in polynomial time for any bounded-width modular decomposition. In particular this removes potentially exponential literal local-growth graphs from Agent18's high-capacity theorem when the local children have bounded modular width. No implication about arbitrary-capacity strong connectivity is asserted here.

## 2. Exact frozen-state recurrence

For each child choose one of five categories: empty (rank zero); or nonempty with rank type 1 or >=2 and flag e=0 or 1. In a nonempty category the allowed rank set is the corresponding F_e(T_i) restricted to that rank type. Ignore empty allowed categories. Let M be the support of a category vector, and discard it unless M is transitive in Q. Every local state is frozen by choice.

For every arc i->j with i in M:
- If j is in M, a cross slide exists exactly when e_j=1.
- If j is not in M, a cross slide exists exactly when M+j is transitive (donor type >=2), or (M-i)+j is transitive (donor type 1).

Discard the vector if any of these cross slides exists. Its global flag E is 1 exactly when some occupied child has e=1 or some empty child can be added to M while retaining transitivity. Add the Minkowski sum of the chosen local rank sets to F_E(P). The resulting two unions are exact.

Proof: an internal slide exists precisely when one local restriction is not frozen, and all cross slides have exactly the support changes and recipient extension conditions just enumerated. Once the categories have been selected, their exact ranks no longer affect any such condition. Independence of local restrictions gives the Minkowski sums. This also handles the empty state. There are at most 5^q category vectors; as above, this yields polynomial evaluation at bounded modular width, without constructing literal TS_r graphs. At transitive nodes of arbitrary arity, the previously proved first-occupied rule gives a polynomial DP: before the first occupied child choose only empty; that child must be frozen; each later child must be frozen and nonextendible (otherwise a cross slide from the first child is possible). Track whether any empty child is present or the first occupied child is extendible to determine global E. Include the entirely empty vector separately. This proves the claimed bounded-width complexity including unbounded transitive nodes.

## 3. Exact interval augmentation for transitive sums

For 0<=l<=alpha(T), let G_{>=l}(T) have all transitive states of sizes >=l, with directed slides and bidirectional single-token addition/deletion edges. Define B^+_l(T) to be the ranks m>=l admitting a state unable to reach any state of size >m in G_{>=l}. Define B^-_l by reversal. Then m in B^+_m(T) iff m in B^+(T): until the first increase no deletion is allowed. At l=0 every state reaches a maximum through the empty set, so B^+_0={alpha}. All B_l contain alpha.

For a transitive sum P=T_1->...->T_q and fixed l,m with l<=m<=alpha(P),

**m in B^+_l(P) iff there are local ranks m_i summing to m with m_i in B^+_{max(0,l-m+m_i)}(T_i) for every i.**

Necessity: if any local state can reach a larger size while keeping its own size >=max(0,l-m+m_i), do so with every other child fixed at its initial restriction. All intermediate states are transitive because the quotient is transitive, and the total size stays >=l. This would give a global increase. For sufficiency, choose the locally bad witnesses. Suppose a path from their union first makes any local size exceed its corresponding m_i. Until that first crossing, every other size is <= its m_j, so the projected path in child i never drops below max(0,l-m+m_i). Each global slide projects to a local slide, an addition, a deletion, or identity, including slides crossing children. This contradicts the choice of the witness. Hence no coordinate ever exceeds its initial size and the global total cannot increase.

For slack d=m-l, form each local rank set S_i(d)={r : r in B^+_{max(0,r-d)}(T_i)}. For each rank m>=d in their Minkowski sum, mark m in row l=m-d. This computes all rows by polynomial-size rank convolutions. Reverse for B^-.

## 4. Strong interval graphs of transitive sums

Let A=sum alpha_i and l_i*=max(0,l-A+alpha_i). Then G_{>=l}(P) is strong iff
(i) B^+_l(P)=B^-_l(P)={A}, and
(ii) every G_{>=l_i*}(T_i) is strong.

Necessity of (i) is immediate. The projection to each child is a surjective graph homomorphism allowing identity steps: every permitted child state can be completed using maximum sets in the others, and every projected edge is a permitted local edge or identity. Thus global strong connectivity implies (ii).

Conversely (i) lets every state reach some global maximum, by repeatedly taking a path to a larger state; in reverse every state is reachable from some global maximum. Every maximum has all children at their own maxima. By (ii), adjust these local maxima one child at a time, keeping all other children at full size; the local lower bound l_i* ensures each global path stays feasible. Thus all maxima lie in one strong component and so does every state.

Finally, for p<alpha(T), the two-level hybrid graph on sizes p,p+1 (directed slides and bidirectional inclusion) is strong iff G_{>=p}(T) is strong. Every transitive state of size >=p has all its p-subsets connected by exchanges through p+1 subsets. A slide at size >p has a common p-subset of its endpoints; additions and deletions at those levels have one as well. A rank-p slide is already an edge of the hybrid. Consequently a path between p-sets in the full interval projects to a hybrid path by choosing common p-subsets and connecting successive choices inside the intermediate state. Conversely all larger states attach bidirectionally to their p-subsets by inclusion. This proves the equivalence, including p=0.

These interval formulas are for transitive sums; a general cyclic/prime interval recurrence is not yet established. They supply a precise recursive reduction for the hybrid condition in the one-large/two-singleton C3 case when the large child is a transitive sum.

## 5. Computational check and status

Independent literal graph checker: [port_spectra56.py](../sims/port_spectra56.py). It enumerates transitive subsets by excluding directed triangles, explicitly builds all directed slides and inclusion edges, computes backward reachability for fixed and interval ranks, then compares the formulas without using the support recurrence to generate literal states. Seed 56020261215, q=2..5, child orders 1..4, total <=11, one-third transitive quotients, both orientations. Exact local result with --cases 300: PASS 600 oriented substitutions, 289262 transitive states, 1706 interval rows, including the strong interval criterion. These are regression tests, not proofs; proofs above are elementary and unrestricted in order. No original-problem count change.