# Integral missing-face incidence obstruction (Agent 90, 2026-12-11)

**Status:** new author-level structural lemma for the outer-substitution search; not a new original-problem solution or an upper envelope. External priority and independent review pending.

## Theorem

Let (M) be a simplicial complex on a finite ground set (V), with full ((q-2))-skeleton, (2\le q\le |V|). Let (E) be its family of missing (q)-subsets. Assume each ((q+1))-subset of (V) contains either zero or at least two elements of (E). (The latter is the no-singleton condition used in the no-free outer-complex constructions.)

Orient subsets by one total order on (V). For each ((q+1))-set (W) form a row
[
  R_W=\sum_{e\in E,\ e\subset W} [W:e]e
]
in the free abelian group on (E), where ([W:e]\in\{1,-1\}) is the usual simplicial boundary incidence sign. Then
[
  \widetilde H_{q-2}(M;\mathbb Z)
  \cong \mathbb Z^E/\langle R_W: |W|=q+1\rangle.
]
The same presentation over any field computes reduced homology in degree (q-2).

Make a graph on (E) with an edge between (e,f) whenever a row contains exactly these two missing faces. Give the edge sign (-[W:e][W:f]). Call a connected component balanced if every cycle has sign product (+1), unbalanced otherwise. Write (b,u) for the respective numbers. After imposing only the two-face rows the quotient is
[
  \mathbb Z^b\oplus (\mathbb Z/2)^u .
]
Choose a rooted spanning tree in each component; a face (e) is represented by its root generator multiplied by the product of edge signs on the root-to-(e) path. Every row of size at least three adds exactly the corresponding signed linear relation on these generators. Thus the remaining presentation has one generator per pair-row component and one relation of order two for each unbalanced component, together with the compressed higher rows.

In particular, over characteristic two let (C_1,\ldots,C_c) be the pair-row components and set
[
  B_{W,j}=|\{e\in E:e\subset W,\ e\in C_j\}|\pmod2
]
for rows of size at least three. Then
[
  \dim_{\mathbb F_2}\widetilde H_{q-2}(M;\mathbb F_2)=c-\operatorname{rank}_{\mathbb F_2}B .
]
Consequently, a nonempty missing family in a complex acyclic over characteristic two requires at least (c) independent parity-breaking compressed rows. If every ((q+1))-set contains an even number of missing (q)-sets, the all-ones vector is in the kernel of (B), so acyclicity in characteristic two is impossible. In the particularly important zero-or-two case, the integral homology is exactly (\mathbb Z^b\oplus (\mathbb Z/2)^u), and the characteristic-two dimension is (b+u>0).

## Proof

Let (D) denote the full simplex on (V). The reduced long exact sequence of ((D,M)), and contractibility of (D), identify (\widetilde H_{q-2}(M;\mathbb Z)) with (H_{q-1}(D,M;\mathbb Z)). The full lower skeleton gives (C_{q-2}(D,M)=0), while (C_{q-1}(D,M)) has exactly the missing (q)-subsets as basis. A ((q+1))-subset containing a missing (q)-subset is necessarily absent from (M); its relative boundary is (R_W). A ((q+1))-subset with no missing (q)-subset has zero relative boundary whether it belongs to (M) or not. This proves the integral presentation, and the same chain argument works over every field, including reduced degree zero when (q=2).

A two-face relation identifies its two generators up to the stated edge sign. Along each rooted spanning tree these identifications express every generator as a signed root generator. Every nontree edge now contributes either the zero relation or twice the root generator, according to the product on its fundamental cycle. A component therefore contributes one free cyclic summand exactly when all cycle products are (+1), and otherwise one order-two cyclic summand. Substituting these identities into every higher row gives the asserted compressed presentation. In characteristic two all signs agree and all order-two relations vanish; the dimension is precisely the number of remaining generators minus the rank of the compressed row matrix. If every row has even size, every compressed row has even sum and annihilates the nonzero all-ones vector whenever (E\ne\varnothing). This proves all claims.

## Consequence for the all-field intercept frontier

In [the Wu-type 37/25 construction](wu-interior-substitution-agent90.md), the 12-vertex deletion has full 2-skeleton, 126 missing four-sets, and each five-set contains zero or two missing four-sets. The theorem supplies an intrinsic reason that this very efficient outer geometry cannot be characteristic-two acyclic: the lowest relative missing-face presentation consists solely of signed pair identifications. It also provides a small exact rank filter for searching alternative outer complexes: first contract pair rows, then test compressed higher rows before computing any large homology matrices. Merely changing the rank over characteristic zero, or finding another all-even missing-face pattern, cannot close the all-field gap.

The lemma is a direct relative-homology calculation. It does not show that parity-breaking alternatives exist, nor that the currently attained all-field ratio 29/22 is optimal. Exploratory cyclic/affine and near-Wu feasibility searches gave no certified improved example; numerical solver infeasibility is not used as a proof here.