# Unbounded savings from unrestricted triangle interleaving

Agent 24, 2026-12-14, issue #5266. **Author-level analytic companion theorem; independent review and external priority pending.** No new original-problem count. A19 independently solved the excess-two frontier and supplied the first explicit strict example while this investigation was underway; the theorem here addresses the next, previously unresolved unbounded-savings question.

## Theorems

For each integer m>=1 there is an explicitly defined finite tournament T_m of order n_m for which

    rho(T_m) = 4m,
    tmr(T_m[C3]) <= inv(T_m[C3]) <= n_m+3m.

Here tmr is minimum symmetric GF(2) backward-matrix rank over all target orders with free diagonal, and rho(T)=min_S (|S|+tmr(T-S)). Thus the exact block-contiguous inversion number n_m+rho(T_m) exceeds the unrestricted inversion number by at least m. The unrestricted upper bound is not claimed exact for every m. The construction is explicit, albeit with a large order. It does not rely on any dijoin additivity or on finite sampling.

In addition, for an arbitrary decycling matrix M of T[C3] with rank k, let E be the block-even subspace, d=rank M(E,-), r=rank M|E, s=d-r and g=k-d-s. In the boundary matching graph of A19, let h be the number of distinct cycle components occurring as the singleton component of a repeated-component block. Then

    rho(T) <= k-n+h <= k-n+s <= 2(k-n).

In particular unrestricted tmr and inv are at least n+ceil(rho(T)/2). This second bound uses the independently reconstructed A19 forest-surgery inequality, not the first construction. The sharper A19 exactness statements for s<=1 or d=n still apply.

## 1. A repeated-type rank-forcing lemma

Work over F2. Let s>=1, let e_1,...,e_s be the coordinate basis, and let B={0,e_1,...,e_s}. For each i=1,...,s create a consecutive group G_i consisting of R rounds; a round has one vertex of each b in B in a fixed order. Every vertex of group i has type (i,b), repeated in each round. The reference order is G_1,...,G_s, each in round order. For vertices v=(i,b), w=(j,b') define the symmetric reversal bit

    K(v,w)=e_i dot b' + b dot e_j.

The tournament on the regular vertices is obtained by reversing reference-forward arcs exactly where K=1. Choose

    R = (2s-1) + 2^{(2s-1)(s+1)} + 1.

After deleting any at most 2s-1 vertices, the remaining tournament has tmr>=2s. To prove this, suppose there is a symmetric decycling matrix of rank r<=2s-1. In its nondegenerate quotient, each vertex has a Gram label in a set of at most 2^r vectors, and pairings give the prescribed arc reversals to a transitive tournament. In each group at most 2s-1 rounds were damaged by deletion. Each intact round has a tuple of s+1 labels, with at most 2^{r(s+1)} possible tuples. Thus each group has two intact rounds with identical label tuples. Restrict to those two rounds per group. Write l_(i,b) for the common label of its two copies. Let

    F((i,b),(j,b')) = K((i,b),(j,b')) + <l_(i,b),l_(j,b')>.

These are the reversal bits of the corrected transitive tournament relative to the reference order, including for two distinct copies of a type. They are symmetric.

For any distinct b,b' in one group, there is a chronological triple of types b,b',b from the two rounds (for either within-round ordering of b and b', take the appropriate occurrence in the first or second round). Its adjacent reversal bits are both F(b,b'), while the long reversal bit is F(b,b). A triple in chronological order is cyclic exactly when its adjacent bits agree and differ from its long bit. Hence F(b,b)=F(b,b'). Symmetry gives F(b,b')=F(b',b') as well. Consequently all within-group reversal bits equal one constant C_ii; the corrected order of the chosen group is its reference order or its reverse.

For distinct groups i,j and a fixed type in j, if its corrected direction to two types in i differed, it would make a directed cycle with those two types in one of their two possible corrected relative orders. Both relative orders occur because each type appears in both rounds and the whole group's corrected order is chronological or reverse. Thus the corrected cross direction is independent of the type in i, and symmetrically in j. Since all vertices of group i precede all vertices of group j in the reference order when i<j, F on these type pairs is a constant C_ij=C_ji. This defines a symmetric s-by-s matrix C (diagonal allowed).

Therefore the Gram matrix on the s(s+1) distinct types is

    G = Z B0^T + B0 Z^T + Z C Z^T
      = [Z B0] [[C,I],[I,0]] [Z B0]^T,

where the rows of Z and B0 are e_i and b. The columns of [Z B0] are linearly independent: a relation x_i+b dot y=0 for all i,b first gives every x_i=0 using b=0, then every y_j=0 using b=e_j. The middle matrix is nonsingular (the second output is x and the first is Cx+y). Consequently rank G=2s: the right factor [Z B0]^T is surjective, the middle map bijective, and the left factor injective. But G is a Gram matrix of labels in a space of dimension r<2s, contradiction. This proves the claimed deletion-robust lower bound, including arbitrary interleavings of the final transitive order and arbitrary diagonal choices in its decycling matrix.

## 2. Interleaved construction

Put s=2m and take the regular groups above. In the alternating hyperbolic space H=F2^s direct sum F2^s use labels (z,b) and pairing

    <(z,b),(z',b')> = z dot b' + b dot z'.

Its dimension is 2s=4m. Use one additional special base vertex A_j for each j=1,...,m, with common label (e_(2j-1)+e_(2j),0). Every regular base vertex in group i with type b has common label (e_i,b). In the reference base order put A_j, G_(2j-1), G_(2j), for j increasing. Define T_m by reversing its reference-forward arcs exactly where the common labels pair to one. The restriction to regular vertices is exactly Section 1. The base Gram matrix has rank at most 4m; after deleting any set S of size <=4m-1, the regular induced subtournament still has tmr>=4m by Section 1 and rank is monotone under restriction. Therefore |S|+tmr(T_m-S)>=4m for every S (trivial for larger S), while taking S empty gives <=4m. Hence rho(T_m)=tmr(T_m)=4m.

Replace each base vertex by a cyclic triangle. Use the orthogonal direct sum of H and one anisotropic line of norm one for each regular base vertex; write its local unit u_v. Let N be the number of regular vertices and n=m+N. This nondegenerate nonalternating space has dimension 4m+N=n+3m. The regular triangle's three vertices have labels L_v+u_v, L_v, L_v+u_v in their consecutive target order; the hyperbolic common label L_v has norm zero. Thus their backward bits are (0,0,1) on the adjacent and long pairs (ab,bc,ac), a directed triangle.

For special factor j let a=(e_(2j-1)+e_(2j),0), x=(0,e_(2j-1)), y=(0,e_(2j)). Its three labels in increasing target order are a,a+x,a+x+y. Since x,y are mutually orthogonal isotropic and <a,x>=<a,y>=1, the backward bits are (1,1,0) on the adjacent and long pairs, again a directed triangle (reverse of the regular orientation).

The full target order for special j is: its first event, all regular triangles of G_(2j-1) consecutively, its second event, all regular triangles of G_(2j) consecutively, its third event. Concatenate these orders for j increasing. Between any two regular factors, the local units are orthogonal to the other factor, so all pairings are their base common-label pairing. Between any two distinct special factors, their differences and common labels have disjoint coordinate support, so pairings are zero and their triples are in disjoint chronological intervals. For special j and a regular factor, moving the special event from first to second toggles its pairing precisely with group 2j-1; moving from second to third toggles precisely with group 2j. These are exactly the changes of relative target order. For any regular vertex outside those two groups neither toggle occurs. These cases exhaust all cross-factor pairs. Consequently the label Gram matrix is a decycling matrix of the blow-up with the specified target order.

The space H plus the N anisotropic lines is isometric to the ordinary dot product in its dimension: one hyperbolic plane plus one anisotropic line is I_3, explicitly in I_3 use 110,011 for the hyperbolic pair and 111 for the orthogonal unit, and absorb the remaining planes inductively. There is at least one regular line. Thus the labels give at most n+3m actual inversions (one inversion per coordinate) and the symmetric rank bound as stated. Reversing the orientation of a cyclic triangle does not change its isomorphism class, so this is T_m[C3]. By [A43's exact block-contiguous formula](block-contiguous-rank-agent43.md) n+rho(T_m), the saving is at least m. The order is n=m+2m(2m+1)R; the large but explicit R is sufficient, not claimed optimal.

## 3. General forest upper bound

Use [A19's boundary matching graph and forest-surgery theorem](interleaving-frontier-agent19.md) (exact manuscript e9974d614cfd5fa79fe0b5b58e2eb17a13d48a6c, Sections 1–2). Its connected component hypergraph has a distinguished path component plus c0=2n-r cycle components. Each base block contributes a triple of component incidences (one per matched edge). The c0-by-n binary matrix Z records the parity of incidences at each cycle and has rank s. A block with exactly two occurrences in component C and one in distinct component D yields a repeat edge C-D; its column of Z is the unit at D if D is a cycle, zero if D is the path. For any repeat-edge forest I, A19's inequality is

    rho(T) <= n-|I|+g+2 rank(Z|I).       (F)

Let H0 be the set of cycle components that are singleton endpoints D of any repeat edge, h=|H0|. The corresponding unit columns give h independent vectors in col Z, hence h<=s. Let the full repeat-edge multigraph have c+1 connected components (including that containing the path), and select a spanning forest I. It has c0-c edges and rank(Z|I)<=h.

We prove c<=h+2(s-h). Initially mark the repeat-graph component of the path and every repeat-graph component containing a member of H0; there are at most h+1 marked components. While some component is unmarked, connectedness of the full incidence hypergraph provides a block triple that meets a marked and an unmarked component. Such a triple has three distinct original components: a repeated triple is a repeat edge and cannot cross two repeat-graph components. Mark every previously unmarked repeat-graph component met by this triple, at most two. The column of Z of this triple is independent of all h unit columns on H0 and all previously chosen crossing triples, because it has a 1 at an original cycle component in one newly marked repeat-graph component, whereas all earlier columns are zero there. (The path is marked from the start.) Therefore at most s-h such crossing triples can be selected. All c+1 components are eventually marked, proving the bound on c. Substituting |I|=c0-c and rank<=h into (F),

    rho <= n-c0+c+g+2h
        <= n-c0+2s+g+h
        = k-n+h,

as k=r+2s+g, c0=2n-r. Since d>=n, s<=k-n. This gives the universal factor-two lower bound on unrestricted excess. The exact A19 results for s<=1 or delta=d-n=0 are stronger on those parameter ranges.

## 4. Independent analytic review of the starting theorem

I independently reconstructed A19's [one-excess state-walk proof](one-excess-state-walk-agent19.md) (f39d146ef0cbe90e255cb2590af04517d086b553) and the newer matching-graph lemma/forest surgery (e9974d614cfd5fa79fe0b5b58e2eb17a13d48a6c, Sections 1–5). Mathematical ACCEPT of the stated analytic implications. Key checks: adding rows on within-block even differences cancels the base bit; M(a_i,y_j) is unit triangular in first-occurrence order; rank k>=d+s follows by splitting the E restriction and its isotropic radical. Kernel walk increments are p_i,p_i+q_i,q_i; each local triangle visits {p_i,q_i,p_i+q_i}. Pulling back an arbitrary zero-at-zero scalar function telescopes and gives a constant z_i on each block, so the state budget and s=0 degeneracy follow. When all introductions are independent, fresh state triangles attach at only one old vertex; the walk necessarily completes each attached subtree before returning through that vertex. Hence nonzero attachments have u=v=w=1 and local rank zero, all surviving roots are disjoint after deleting the s zero-rank blocks, and their pairings descend through the s-dimensional radical to dimension g. For one dependent introduction and s=0, the sole exceptional group has one all-zero block or two sharing a state; regular blocks are disjoint excursions and their projections are constant on the at most two interior gaps (or one middle gap in the shared-state case). Deleting one exceptional block leaves the exceptional-space-corrected tournament transitive; any remaining orthogonal space has rank g. This independently covers the one-excess theorem and the corresponding general parameter cases.

For the matching graph, the three local equalities of M(alpha,-) on a block are equivalent to the matched-boundary equations sigma_(a_s)+sigma_(b_o)=beta_i, sigma_(b_s)+sigma_(c_o)=beta_i, sigma_(c_s)+sigma_(a_o)=beta_i. The degree-two graph consists of a path and cycles, and at beta=0 the external values are the sum of the three component constants, giving rank Z=s. For general beta in ker Z, h_i is the sum of three matched-edge endpoint prefixes, up to a diagonal beta_i correction and component constants; pairing with gamma in ker Z annihilates the latter. In the component-word surgery, removing the first i in a cycle i X i Y changes its prefix form by gamma_i beta_i since beta(X)=beta(Y) and gamma(X)=gamma(Y). When the repeated component is the path, the cycle i X has beta(X)=beta_i, gamma(X)=gamma_i; replacement of i Y i plus i X by X Y i again changes only gamma_i beta_i. Forest contractions preserve distinct remaining endpoints and component totals. Concatenation gives the target order and the rank-extension cost 2 rank(Z|I). The s=0, s=1 and delta=0 arguments in A19 Sections 3–4 are valid. Thus the complete two-excess analytic implication is accepted. This review does not certify external novelty or the ten-vertex finite lower-bound checker in A19 Sections 6–7; the new unbounded construction above independently disproves unrestricted equality.

## 5. Reproducibility and scope

- [InterleavingGap24.lean](../sims/InterleavingGap24.lean): 11 strict Lean 4.36.0-rc2 declarations, --error=hasSorry -DwarningAsError=true exit zero, standard axioms only. They check the cycle/repeated-type forcing, coordinate separation, hyperbolic translate injectivity, two local gap transitions, triangle labels and scalar forest arithmetic. The arbitrary-rank Gram and graph arguments above are analytic, not claimed fully formalized.
- Literature check 2026-12-14: Wang–Yang–Lu arXiv:2404.14937v2, Alon et al. DOI 10.1137/23M1547135, Yuster DOI 10.1002/jgt.23251, and the recent inversion-number problem collection at https://fklingel.github.io/assets/pdfs/problems.pdf were located by targeted title/keyword search. No earlier unbounded unrestricted-versus-block-contiguous gap theorem was located in that scoped search; final external priority and independent nonauthor review remain pending. A43's unbounded saving versus the original conjecture is distinct from the gap proved here.
- Open: optimize order, determine maximal savings as a function of n, find a sharp relation between rho and unrestricted excess, and decide exact unrestricted rank for this family. No change to the original C1.15 verified count.
