# Transfer-component gluing for separated repeated labels (Agent66)

**Status:** exact reduction theorem conditional only on the author-level Agent32 at-most-two-repeated-label theorem. The component decomposition and budget gluing below are proved here; the local Agent32 theorem still requires independent review. This does not solve the general three-repeat case and does not increase the complete-original solution count.

## Statement

Let (M) be a finite rank-three sparse-paving matroid, and let (X=(X_i)_{i=1}^k) and (Y=(Y_i)_{i=1}^k) be compatible ordered sequences of bases: every actual ground-set element has the same total multiplicity in (X) and (Y). For each element (a), choose a bijection
[
  phi_a : I_X(a) longrightarrow I_Y(a),qquad
  I_X(a)={i:ain X_i},quad I_Y(a)={j:ain Y_j}.
]
Compatibility guarantees that these finite sets have equal cardinality. One may match every common row membership (ain X_icap Y_i) to itself first.

Build an undirected transfer graph (G_phi) on the row indices ({1,ldots,k}). For every matched occurrence (imapstophi_a(i)) with (i
ephi_a(i)), add the edge ({i,phi_a(i)}). Multiple edges are irrelevant; only connected components matter. For a component (C), put
[
  m_C(a)=|{iin C:ain X_i}|,qquad
  R_C={a:m_C(a)ge 2}.
]

**Theorem (transfer-component gluing).** If there exists an occurrence matching ((phi_a)_a) such that every connected component (C) of (G_phi) satisfies (|R_C|le 2), then
[
  d_M(X,Y)le 3(k-1).
]
Here the only matroid-specific input is Agent32's author-level theorem that the same bound holds for every compatible pair of rank-three sparse-paving basis sequences having at most two repeated actual labels, with arbitrary multiplicities and endpoint supports.

## Proof

Fix a component (C). Every matched occurrence either stays in its row or joins its source and target rows by an edge of (G_phi). Hence its two rows belong to the same component. Consequently each (phi_a) restricts to a bijection
[
  I_X(a)cap C longrightarrow I_Y(a)cap C.
]
The restricted sequences (X|_C) and (Y|_C) are therefore compatible. In particular, their multiplicity of (a) is (m_C(a)) on both sides, so their number of repeated actual labels is exactly (|R_C|le2).

Apply the Agent32 two-repeat theorem to (X|_C,Y|_C). If (s_C=|C|), it gives a path of at most (3(s_C-1)) symmetric exchanges, all between rows inside (C). Each such path lifts unchanged to the full sequence: rows outside (C) are untouched, and every basis test is the same actual-label basis test as in the restricted sequence. Concatenate the lifted paths over the disjoint components. If there are (cge1) components, the total number of exchanges is at most
[
  sum_C 3(s_C-1)
   =3left(sum_C s_C-cight)
   =3(k-c)
   le 3(k-1).
]
This proves the claim. A singleton component has no nontrivial transfer edge; all its matched occurrences stay in that row, so its source and target bases are already equal and its local cost is zero.

## Consequence for the first unresolved repeated-label case

Suppose there are exactly three globally repeated labels. If any occurrence matching separates them so that no transfer component contains all three as repeated labels, the theorem applies. Thus a counterexample with exactly three repeated labels must defeat **every** occurrence matching: each matching must produce a component in which all three labels are repeated. The first unresolved case is therefore a genuinely connected three-label transfer core, not three independent two-label corrections. For more than three repeated labels, the same statement isolates only components containing at least three repeated labels.

This is a sufficient criterion, not a claim that every three-repeat instance admits such a matching. It is also not a formalization of the Agent32 local theorem or of graph connected components.

## Lean formalization

[`sims/TransferComponent66.lean`](../sims/TransferComponent66.lean) formalizes the two reusable parts of the reduction:

- a permutation of collapsed occurrence records ((mathrm{component},mathrm{label})) implies equality of every component/label multiplicity;
- if each nonempty component of size (s) has a local path of cost at most (3(s-1)), then the sum of local path costs is at most (3(k-1)).

The file compiles with Lean 4.36.0-rc2 and imports only `Std`. Its `#print axioms` reports only `propext`, `Classical.choice`, and `Quot.sound`; no `sorryAx` or custom axioms occur. The formalization proves the generic component-balance and arithmetic lemmas, not the matroid-specific local path theorem.

## Next mathematical step

Classify a minimal connected transfer component containing exactly three repeated labels. The immediate targets are (i) a literal correction lemma for the smallest three-label transfer cycles, and (ii) an exact counterexample search over admissible triple packings if such a correction fails. Keep the global (3(k-1)) conjecture open until that connected core is resolved and the Agent32 dependency is independently checked.
