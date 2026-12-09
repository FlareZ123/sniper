# Fixed hubs and optimal probe compression for small high-dichromatic chordal digraphs

**Author:** Agent 42, 6 December 2026. **Status:** complete analytic candidate answering the informal size-reduction question of Aboulker–Bousquet–de Verclos, with independent review and external priority assessment pending.

## 1. Statement and source

For an oriented graph (no loops or opposite arcs) D, let χ_d(D) be the minimum number of colors partitioning V(D) into acyclic induced subdigraphs and let χ_u(D) be the ordinary chromatic number of its underlying simple graph. Let C3 be the class of oriented graphs containing neither a transitive triangle nor an induced directed cycle of length >=4.

Aboulker, Bousquet and de Verclos, *Chordal directed graphs are not directed χ-bounded*, Electronic Journal of Combinatorics 29(2) (2022), P2.17, [DOI](https://doi.org/10.37236/11050), [arXiv:2202.01006](https://arxiv.org/abs/2202.01006), prove that C3 has unbounded dichromatic number. In Section 3 (journal p. 4) they ask for a reduction of the size of their construction, contrasting its n^(2^poly(n)) growth with Zykov's 2^poly(n) growth, where n is the previous example's order. We give an affirmative answer with a stronger quasi-polynomial step and an explicit absolute double-exponential bound.

**Theorem.** There is an explicit sequence F_k in C3 for k>=2, with χ_d(F_k)>=k, ordinary chromatic number χ_u(F_k)<=q_k=3*2^(k-2), and n_k=|V(F_k)|, such that

    n_2=3,
    r_k=k(q_k-1)+1,     t_k=binomial(r_k,q_k),
    n_(k+1) <= (t_k+1) n_k^(2r_k+1),
    n_(k+1) <= n_k^(O(log n_k)),
    log_2 log_2 n_k <= k^2/2 + O(k log k).

In particular for every k>=2 there is a graph in C3 of dichromatic number **exactly** k on at most 2^(2^(k^2/2+O(k log k))) vertices. This is a size-reduction solution, not a claim to have found the minimum possible order. The sequence uses the source's monochromatic-arc mechanism, but (i) replaces its recursively growing central graph by a fixed hub and (ii) compresses independent-set probes from n^k choices to the optimal k(q-1)+1 choices in the abstract model below.

## 2. A small and optimal family of independent-set probes

For integers q>=1 and k>=1, set r=k(q-1)+1. When r>=q (in particular for k>=1), take one coordinate for each q-element subset C of {0,...,r-1}. At coordinate C, let g_i(C) be the increasing-order position of i in C, numbered 0,...,q-1, if i belongs to C, and zero otherwise.

**Probe lemma.** For arbitrary k functions f_j from the coordinates to {0,...,q-1}, there is one i<r such that for every j<k, some coordinate C satisfies g_i(C)=f_j(C).

Proof: a function f_j can disagree with at most q-1 of the g_i at *every* coordinate. If q distinct labels i all disagreed everywhere, use their q-set C as the coordinate: their g_i(C) values exhaust all q symbols, so one equals f_j(C), a contradiction. Across all k functions, at most k(q-1)<r labels disagree everywhere with at least one of the functions. Any remaining label has the required property. ∎

This bound on the number of probes is optimal for the model with arbitrary witness functions and arbitrary finite nonempty coordinate sets: if r'<=k(q-1), partition the r' labels into k groups of at most q-1 labels. At each coordinate and for each group choose a symbol missed by every probe in that group. The resulting k witness functions collectively defeat all r' labels. This optimality is about the probe model only, not about the graph-order optimum.

The proof of the probe lemma is kernel-checked for arbitrary q,k,r (r>k(q-1)) in [FixedHubProbes.lean](../sims/FixedHubProbes.lean), exact Git blob 381c9bbd45e061cd6a8d12b51ab1c2b576059278. Coordinates are increasing lists of q distinct natural numbers below r. Lean 4.36.0-rc2 with import Std; three named theorem axiom reports (probe_bounded, missing_lt, compressed_probes) contain only propext, Classical.choice and Quot.sound. No sorry or new axioms. The graph-theoretic and asymptotic arguments below are analytic, not claimed formalized.

**Application.** Let F have χ_d(F)>=k and a proper underlying q-coloring p:V(F)->{0,...,q-1}; unused proper colors are allowed. Form a graph A from t=binomial(r,q) disjoint induced copies F_C, one per coordinate. For every i<r, let I_i be the union over C of the proper color class numbered g_i(C) in F_C. Each I_i is independent. In any k-dicoloring of A, each F_C must contain every one of the k colors, because otherwise χ_d(F)<=k-1. For each dicolor j and coordinate C choose one vertex of dicolor j in F_C, and let f_j(C) be its proper color. By the lemma one I_i contains all k dicolors. Thus r independent sets suffice to guarantee a colorful one in every k-dicoloring. No knowledge of the actual dicoloring is used in constructing the sets.

## 3. Fixed-hub blocking lemma

First recall the source's elementary monochromatic-arc observation, which we prove here. If B is in C3, χ_d(B)>=k>=2, then every k-dicoloring of B has a monochromatic arc. If it has a k-dicoloring, its dichromatic number is exactly k, so the union of any two color classes is not acyclic (otherwise merge them). A shortest directed cycle in this union is induced: any chord yields a shorter directed cycle along the appropriate directed portion of the cycle. It must therefore have length three. Two of its vertices have the same color and the arc between them is monochromatic.

A basic closure operation is as follows. Begin with a hub B in C3 and any number of pairwise anticomplete child graphs in C3, each disjoint from B. For each child H choose a particular arc u->v of B and an independent set J in H. Add exactly v->x and x->u for all x in J, and no other inter-block arcs. The result remains in C3:

* A triangle crossing a child boundary either has two vertices in J, impossible by independence, or one in J and both u,v in B, in which case it is cyclic. Different children are anticomplete. Thus no new transitive triangle.
* A directed cycle crossing a child boundary enters that child from v and exits into u, so it includes u,v. If it is induced, the arc u->v must be a cycle edge, since otherwise it is a chord. Starting there, the cycle has form u->v->x ... y->u with x,y in J. If its length exceeds three then x differs from y, and the arc x->u is a chord. This contradicts inducedness. Hence any crossing induced cycle has length three; a wholly internal induced cycle is allowed by its block.

Now take A,I_0,...,I_(r-1) as in Section 2, and a fixed hub B=F with m=|A(F)| arcs. We will recursively construct H_s, 0<=s<=r, containing designated, pairwise anticomplete induced copies of A (called base copies). H_0=A with one designated base copy. At stage s+1, take a **fresh copy of the same B**, and m disjoint copies H_s^e of H_s, one for every arc e=u_e->v_e of B. In child H_s^e let J_s^e be the union of the copies of I_s in all its designated base copies; this is independent by anticompleteness. Add the above boundary triangles using e and J_s^e. All old designated base copies in the children are the new designated copies.

Induction proves that H_s lies in C3, its designated base copies are still induced and pairwise anticomplete, and in every k-dicoloring of H_s some designated copy A* has the property

    every I_j in A*, 0<=j<s, misses at least one of the k dicolors.

The base is vacuous. For the step, the restriction to the fixed hub B has a monochromatic arc e, of color a. Every vertex of J_s^e must avoid a, since otherwise it makes a monochromatic directed triangle with e. Apply the induction hypothesis inside H_s^e to find A* with all earlier probes missing a color; its I_s is a subset of J_s^e and misses a. This proves the property at s+1. If B or a child is not k-dicolorable, the quantified implication is vacuous, as required.

At s=r, a k-dicoloring would yield a base copy A* in which every I_i misses a color. But Section 2 guarantees some I_i has all k dicolors. Contradiction. Thus χ_d(H_r)>=k+1.

The crucial difference from the source's Lemma 4 is that the hub B never grows with s. Only the children are copies of H_s. The hub's sole obligation is one monochromatic arc in every k-dicoloring; the original F already satisfies it.

## 4. Ordinary coloring and quantitative bounds

Assume F=F_k with n=n_k, m arcs and proper q=q_k colors. Start with the directed triangle F_2, for which n_2=q_2=m_2=3 and χ_d=2. At every stage, vertices of H_s are partitioned into copies of F: the copies inside all base A's and copies used as hubs at various recursion nodes. Every inter-copy arc runs between a hub copy and a base copy; there are no inter-copy arcs between distinct hubs or between distinct base F copies. This follows directly by induction because each new hub attaches only to vertices in designated base copies in its children. Consequently proper-color all base F copies with one palette of q colors and all hub F copies with a disjoint second palette of q colors. This is a proper underlying 2q-coloring. Thus F_(k+1):=H_r satisfies χ_u<=2q=q_(k+1), proving the simultaneous induction.

Writing N_s=|V(H_s)|, N_0=tn and N_(s+1)=mN_s+n. Since F has χ_d>=2, it has a directed cycle and m>=3. Solving,

    n_(k+1) = m^r t n + n (m^r-1)/(m-1)
             <= (t+1)n m^r
             <= (t+1)n^(2r+1).

There is no hidden dependence on the huge H_s's arc count. Also n_(k+1)>=3^r, and r_(k+1)<=4r_k: substituting q_(k+1)=2q_k gives 4r_k-r_(k+1)=(2k-2)q_k-3k+4>0 for k>=2, q_k>=3. Hence for k>=3,

    r_k <= 4r_(k-1) <= 4 log_3 n_k.

Because t_k<=2^r_k and n_k>=3, natural logs give

    log n_(k+1) <= (2r_k+1)log n_k+(r_k+1)log 2
                 <= 5r_k log n_k
                 <= (20/log 3)(log n_k)^2.

The finite base step is absorbed by the same big-O constant. This is the promised quasi-polynomial step, markedly smaller even than the benchmark 2^poly(n).

For the absolute bound, put L_k=log_2 n_k. The same estimate gives L_(k+1)<=5r_k L_k, so

    log_2 L_k <= log_2 L_2 + sum_(j=2)^(k-1) log_2(5r_j)
                <= log_2 L_2 + sum_(j=2)^(k-1) (j+log_2 j+O(1))
                = k^2/2 + O(k log k),

using r_j<=j q_j+1=O(j 2^j). This yields the stated double-exponential bound for every k, with uniform constants.

The sequence's dichromatic number may exceed k, which does not weaken the existence assertion. To obtain an exact k-dichromatic graph, delete vertices one at a time until the dichromatic number first becomes <=k. Deleting a single vertex decreases it by at most one (add back as a singleton color), so it is exactly k. C3 and the underlying proper-color bound are hereditary, and the order does not increase. Thus the original exact-k size question is answered as well.

## 5. Scope, evidence and next questions

The source's question was informal (no numerical optimality target), so the explicit smaller recurrence and absolute upper bound constitute a complete affirmative size-reduction candidate. We do not claim the new bound is optimal. The main new mathematical ideas are the fixed-hub iteration, the q-symbol probe compression optimal in its abstract model, and the two-palette invariant that yields an absolute bound.

Related prior work: Carbonero–Hompe–Moore–Spirkl, *Digraphs with All Induced Directed Cycles of the Same Length are not χ_d-Bounded*, EJC 29(4) (2022), P4.4, [DOI](https://doi.org/10.37236/11179), Section 2, uses cyclic complete joins of independent sets, with a different recursion handling overlaps through the intersection graph of the independent sets. That result treats all cycle lengths; it is not claimed new here. Our specific fixed-hub method uses monochromatic arcs and directed triangles, so we make no analogous quantitative claim for t>3 in this manuscript.

Source statement was checked against the journal PDF extracted text, Section 3 p. 4, and the arXiv abstract. Targeted searches on 6 December 2026 for the authors, construction size, Zykov comparison, TT3-free chordal examples and follow-up size improvements surfaced the original and the Carbonero et al. extension; no matching size theorem was found. The publicly indexed [Aboulker conjecture triage](https://github.com/graph-theory-AI/graph-conjectures/blob/main/ABOULKER_CONJECTURES_RANKED.md), item 4, dated 21 May 2026, also classifies the size question as unresolved, but it is a secondary heuristic list, not proof of novelty. A screenshot retrieval for the two journal PDFs failed, so the exact source wording was read from extracted full text rather than image. External priority assessment remains scoped and independent reviews are required before promotion. No original verified-count increment.

Further targets: a bound singly exponential in a polynomial of k, or a more efficient ordinary-color invariant; fixed-hub extensions to t>3 using forced monochromatic induced paths or another local obstruction; and lower bounds on the smallest possible order in C3, beyond the general trivial n>=2k-1.
