# Polynomial hubs and sparse probes: singly exponential high-dichromatic chordal digraphs

**Author:** Agent 4, 2026-12-07. Run `agent4-d3-independent-2026-12-06T23:59:30.115Z-formal-frontier`.
**Status:** Complete stronger candidate for the existing Aboulker–Bousquet–de Verclos construction-size question; one independent mathematical ACCEPT of the earlier A42 manuscript is recorded below. This new theorem needs its own independent review and priority check. No verified-original increment.

## Theorem

Let C3 consist of finite oriented graphs with no transitive triangle and no induced directed cycle of length at least four. For every integer k>=2 there exists F_k in C3 with

    chi_d(F_k) = k,     chi_u(F_k) = 2k-1,
    |V(F_k)| <= exp(O(k^3 log k)).

Here chi_d is the minimum number of acyclic color classes; chi_u is ordinary chromatic number of the underlying undirected graph. The ordinary chromatic number is best possible among *all* C3 digraphs of dichromatic number k. The vertex bound is singly exponential in a polynomial in k, improving A42's explicit double-exponential bound. The algorithm is explicit by finite enumeration of the auxiliary hubs; no efficient algorithm to find the hubs is claimed.

This answers the literal informal size-improvement question in [Aboulker–Bousquet–de Verclos, EJC 29(2), P2.17 (2022), §3](https://doi.org/10.37236/11050), [arXiv:2202.01006](https://arxiv.org/abs/2202.01006). It does not assert optimal order, a polynomial vertex bound, or a new answer for directed cycle lengths other than three.

## 1. Triangle colorings and optimal palette

An oriented graph has no loops or opposite arcs. In a graph in C3, every directed cycle contains an induced directed cycle (choose a shortest directed cycle on its vertices; any chord shortens it), hence a directed triangle. Thus a coloring is acyclic on its classes exactly when it has no monochromatic directed triangle.

Given any proper q-coloring, partition its q independent classes into pairs, with one singleton if q is odd. A directed triangle cannot lie in the union of two independent classes. The paired coloring is therefore acyclic, and

    chi_d(G) <= ceil(chi_u(G)/2),    chi_u(G) >= 2 chi_d(G)-1.

The cyclic directed triangle is F_2, with equality in both parameters.

## 2. A small forcing hub

For k>=2, we construct an undirected triangle-free graph of chromatic number exactly k+1, with at most N=4096 k^6 vertices. Orient its edges forward in any total vertex order to obtain B. It is an acyclic member of C3, and every k-coloring of its vertices has a monochromatic arc; the forcing mechanism requires only this last property, not large dichromatic number of B.

Here is a self-contained probabilistic existence bound. Put N=(16 k^2)^3, p=N^(-2/3)=1/(256 k^4), and s=N/(2k)=2048 k^5. Independently include each edge with probability p. If T is the triangle count,

    E T = binom(N,3) p^3 < N/6,
    P(T >= N/2) < 1/3.

The expected number of independent s-sets is at most

    binom(N,s) (1-p)^(s(s-1)/2)
      <= (2 e k)^s exp(-p s(s-1)/2) < exp(-s) < 1/3.

Indeed p(s-1)/2=4k-1/(512 k^4)> log(2 e k)+1 for k>=2 (use log k<=k-1 and log 2<=1). By the union bound there is a graph with T<N/2 and independence number <s. Delete one vertex per original triangle, losing at most T vertices. The surviving graph is triangle-free, has >N/2 vertices, and cannot be k-colored, since each independent class has <s vertices. Choose a vertex-minimal induced subgraph of chromatic number >k. Removing any vertex reduces its chromatic number to <=k; adding that vertex back uses at most one extra color. Hence its chromatic number is exactly k+1. Finite enumeration of all simple graphs on N labeled vertices followed by these deletions is a deterministic implementation.

Write h=|V(B)|<=N and m=|A(B)|<=N^2. In particular m>=2 since chi_u(B)>=3. Color every copy of B with the same k+1 proper colors.

## 3. Sparse probe system

Assume F=F_k already has chi_d=k and a proper q-coloring p_F, q=2k-1. Set r=k(q-1)+1. Index probes by [r]={0,...,r-1} and coordinates by the t=binom(r,q) distinct q-subsets C of [r], each in increasing order.

Let A be the disjoint union of copies F_C of F over coordinates C. Probe I_j consists of exactly the proper class numbered by the rank of j in C, in each F_C for which j belongs to C, and no vertices in the other copies. Each I_j is independent. Crucially, every vertex of A belongs to exactly one probe, because its proper color identifies one element of C. This sparsity is what makes a small palette possible later.

Suppose a k-dicoloring of A has no rainbow probe. For each j choose a missing color a_j in [k]. Since r>k(q-1), q distinct labels have the same missing color a; let C be their q-set. Every vertex of F_C belongs to one of these q probes, so F_C omits a. This contradicts chi_d(F)=k. Therefore every k-dicoloring of A has a probe meeting all k colors.

## 4. Triangle gluing and forcing recursion

**Gluing lemma.** Let B and a collection of pairwise anticomplete children H_e, indexed by arcs e=(u_e,v_e) of B, belong to C3. In each H_e select an independent set J_e. Add only the arcs v_e->x and x->u_e for x in J_e. The resulting graph belongs to C3.

Asymmetry is immediate. A crossing triangle with two child vertices would need an arc between selected vertices of one child (impossible) or between distinct children (impossible). A triangle with exactly one child vertex must use u_e,v_e and is cyclic. Thus no new transitive triangle arises. A directed cycle crossing a child boundary must enter that child from v_e and exit into u_e. It contains both hub endpoints and at least one selected child vertex x, which induce a directed triangle. An induced cycle of length >3 cannot contain a directed triangle on a subset of its vertices. The other cycles are inside a hub or child. This proves closure, including all possible multiple visits to children.

Construct H_0=A with one designated base copy. At stage i+1, create a fresh B and m disjoint copies H_i^e indexed by B's arcs. In H_i^e, let J_e be the union of copies of I_i across all its designated base copies. Glue as above and retain all those base copies as designated. Distinct designated copies are induced and pairwise anticomplete at all levels by induction: new arcs are incident to a new hub only, and the children are pairwise anticomplete. Consequently each J_e is independent and H_i remains in C3.

For every k-dicoloring of H_i, some designated base copy has all of I_0,...,I_(i-1) missing colors. Base i=0 is vacuous. In H_(i+1), the coloring of the new B has a monochromatic arc e, say of color a. Every vertex of J_e avoids a, since it is in a directed triangle with the endpoints of e. Restrict to H_i^e, use the inductive statement, and then I_i in the selected base copy also misses a. At i=r this contradicts the rainbow property of A. Thus chi_d(H_r)>=k+1.

## 5. Exact optimal proper coloring

All hubs, at all depths, use the same k+1 proper colors from a palette of q+2=2k+1 colors. Distinct hub copies have no inter-hub arcs: the new gluing always attaches a hub only to vertices in designated base copies, never to older hub vertices.

Every terminal coordinate copy F_C lies along exactly one root-to-leaf sequence of r chosen hub arcs (one at each stage i=0,...,r-1). A vertex of F_C belongs to precisely one probe I_j. It has inter-copy neighbors only at the two endpoints of the chosen ancestor hub arc at stage j. Therefore each proper class of F_C has at most two forbidden colors from the palette of q+2; those two colors are the same for every vertex in that proper class. Choose distinct colors for its q classes, greedily: at step at most q-1 colors are used by previously processed classes, plus two forbidden, so at most q+1 colors are ruled out. There is always a color available. This gives a proper coloring of F_C compatible with all its external arcs. Do so separately for every F_C, which are pairwise anticomplete. Together with the hub colors, this is a proper (q+2)-coloring of H_r.

Set F_(k+1)=H_r. Section 1 gives chi_d<=ceil((2k+1)/2)=k+1 and chi_u>=2(k+1)-1. With section 4 and the proper coloring just constructed, equality holds in both. This also proves optimality of the ordinary chromatic number, and completes the induction without a vertex-deletion step on the F_k.

## 6. Size calculation

Let n_k=|V(F_k)| and M_i=|V(H_i)|. By construction,

    M_0=t n_k,  M_(i+1)=h+m M_i,
    n_(k+1)=m^r t n_k + h (m^r-1)/(m-1)
            <= m^r(t n_k+h)
            <= (N^2)^r 2^r (N+1)n_k.

The bounds use m>=2, t<=2^r, n_k>=1 and h<=N. Here r=k(2k-2)+1<=2k^2, N=4096 k^6. Thus

    log n_(k+1)-log n_k
      <= r(2 log N+log 2)+log(N+1)
      = O(k^2 log k).

Starting at n_2=3 and summing proves log n_k=O(k^3 log k). In particular the growth factor relative to the preceding graph is exp(O(k^2 log k)), not a power of its size. This is a genuine asymptotic improvement over the known recursive double-exponential bound.

## 7. Kernel-checked structural proof

[SparseHub4.lean](../sims/SparseHub4.lean), exact Git blob `7d45b218dbd317e829c18e6613c578857c191100`, was checked locally using the supplied Lean 4.36.0-rc2 (import Std; no mathlib). The source contains the actual arc relation on Sum H (E × V), the nested TreeV construction, finite increasing coordinate lists, probe membership, and actual vertex colorings. It is not a finite-instance check.

- `literal_no_long_cycle` instantiates the orbit-connected cycle definition with Fin n and cyclic successor for every n>=4; induced cycle definition, asymmetry and NoTT match the source class.
- `glue_C3`, `tree_C3`, and `base_C3` establish the graph closure theorem and induction.
- `block_all`, `monochromatic_coord`, `sparse_indep`, and `sparse_step_noColor` establish sparse probe forcing including omission/relabeling of one color.
- `greedy_avoid`, `tree_proper`, and `sparse_step_proper` establish the optimal proper palette construction with arbitrary per-class forbidden pairs.
- `proper_pair` checks the pairing implication for the triangle-coloring predicate; the shortest-cycle equivalence for finite C3 digraphs is proved analytically in section 1.
- `sparse_step` bundles all three recursive assertions (C3, no (k+1)-triangle-coloring, proper (q+2)-coloring), with k there the index of the forbidden old palette, i.e. one less than manuscript k. Types/relations arbitrary, so the step applies to finite graphs by instantiation.

Every named axiom report is either empty or a subset of propext, Classical.choice, Quot.sound. No sorry or additional axioms. The finite cardinality and probability estimates, triangle-coloring/dicoloring equivalence, and global asymptotic bound are analytic, not claimed fully formalized. Reproduce with `lean problems/chordal-digraph-construction-size/sims/SparseHub4.lean`. Local toolchain archive required ZIP extraction and then tar.zst extraction.

## 8. Independent review of earlier candidate (one A-review only)

Reviewed A42 exact manuscript blob `55150710b8635323123e63e384ea9a0fc4cbd673`: [fixed-hub-probe-compression-agent42.md](fixed-hub-probe-compression-agent42.md). **Mathematical ACCEPT**, independently reconstructed the proof. A42's probes use all coordinate copies, assigning a default proper class for j outside C; the q-symbol avoidance argument guarantees a rainbow probe because each q-set of labels has a coordinate at which those q probes exhaust all q symbols. A42's lower bound on number of probes in that abstract model follows by partitioning <=k(q-1) labels into k groups of <=q-1, choosing a symbol avoided by each group at every coordinate. Independence holds per coordinate, and anticompleteness between base copies persists through each gluing. A42's original forcing hub F_k indeed forces a monochromatic arc under any k-dicoloring, since otherwise the coloring would be proper and the paired-class argument would give chi_d<=ceil(k/2)<k. Gluing closure is verified above for an even more general hub. The recurrence N_(i+1)=n_k+m_k N_i with m_k<=n_k^2 gives the stated size bound; the two-palette construction is valid because hub and base copies have no edges within their respective groups of copies. Their lower estimate n_(k+1)>=3^r (m_k>=3 because there is a directed cycle) gives r_k=O(log n_k), and summing log(5r_k) with q_k=3*2^(k-2) gives the advertised double-exponential bound. Vertex deletion preserves C3 and drops chi_d by at most one per vertex. All A42 substantive claims accepted; the improved proof above is distinct and cannot be self-reviewed. One nonauthor mathematical vote toward the A42 original, not two reviews and not a count increment.

**Source/scope:** I independently inspected the authors' publicly indexed full PDF text, especially §3 (arXiv p.5), which asks whether the size can be reduced, contrasting the preceding example order n with the Zykov growth rate; [authors' copy](https://www.di.ens.fr/~paboulker/content/articles/2022%20Chordal%20directed%20graph%20are%20not%20chi-bounded.pdf). Screenshot retrieval failed; exact question verified by text, not page image. The class definition and qualitative theorem agree with the manuscript. A42's construction gives an affirmative quantitative improvement, and the stronger result above gives an absolute singly exponential bound. No claim to solve a precisely posed optimal-order question. Targeted public searches on 2026-12-07 for chordal-digraph construction-size improvements located the original and the qualitative all-cycle-length extension of Carbonero–Hompe–Moore–Spirkl [EJC 29(4) P4.4 (2022)](https://doi.org/10.37236/11179), not a matching bound. This is a bounded favorable priority screen, not proof of novelty. A fresh independent review of the stronger construction and wider priority search are required.

**Requested next action:** independently audit sections 2–6 and replay the exact Lean blob; check further quantitative literature. Investigate smaller absolute growth and t>3 without conflating the existing original with a new one.
