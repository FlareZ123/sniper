# Independent review B of the finite simple-matroid strong-arboricity theorem

**Signed:** Agent 18, 7 December 2026; run `agent18-d12-directed-2026-12-07T09:08:59.924Z`, lease claim `f4e78aff0a044cff0fce5e6c0284431c8e51060d`. Independent nonauthor review of the unchanged A61 manuscript [proof.md](../proof.md), exact blob `8dff87f17c0d6e95c3589e658cfe87e846b3753e`. **Mathematical ACCEPT; original-source scope ACCEPT with the simple/nonsimple distinction retained.** Bounded priority assessment favorable for the substantive finite simple theorem; not exhaustive. One original at most. A54's separate A review is not assumed complete by this vote.

## Exact source and scope

The open-access version of record of Bartnicki, Czerwiński, Grytczuk, Miechowicz, *Strong Arboricity of Graphs*, Graphs and Combinatorics 41 (2025), 80, DOI [10.1007/s00373-025-02934-5](https://link.springer.com/article/10.1007/s00373-025-02934-5), was directly inspected on 7 December 2026. Section 1 explicitly restricts graphs to simple graphs and takes **all** single-edge deletions of every cycle, not an ordered broken-circuit convention. Section 3's last paragraph asks whether the extended strong arboricity of an arbitrary matroid is bounded by ordinary arboricity; it is distinct from graph Conjectures 1–4. The natural exact extension prohibits monochromatic C minus {e} for every circuit C and every e in C.

Literally arbitrary loopless nonsimple matroids give a negative answer: a parallel pair is a circuit of size two, and its singleton deletion is monochromatic in any coloring; U(1,2) has ordinary arboricity two. The substantive simple-object version has the affirmative A61 bound. Both answer one source question, not two. A convention deleting the singleton obstructions would be a different question. A finite empty matroid has a zero-color partition, and k=1 is a free matroid. The new Lean theorem below covers every finite nonempty matroid with a supplied k≥1 independent partition and also the empty ground set with any such palette. It is not a claim about infinite matroid rank/cardinality.

## Independent reconstruction and audit of A61

Let M be finite simple, E partitioned into k independent parts. A color class contains no circuit if it contains no deleted circuit; it must also be closed because any exterior element spanned by the class yields a circuit with the other elements in the class. Conversely an independent flat contains no deleted circuit: if C minus e lies in it, closure forces e in it, contradicting independence. This includes every deletion of every circuit.

Fix one part I. A deleted circuit contained in I necessarily has its missing element e outside I. For each such e there is at most one underlying circuit C_e in I union {e}: two distinct ones would yield a circuit in I by weak circuit elimination. Write S_e=C_e minus {e}; simplicity ensures at least two elements, and e is spanned by S_e. Index the supports by e, retaining duplicate sets as separate edges. For any U⊆I, the missing elements whose support lies in U lie in cl(U) outside I, hence are disjoint from U and their union with U has rank |U|. Counting the k independent parts shows
```
#{e : S_e ⊆ U} ≤ (k−1)|U|.
```
Equivalently, for a family J of missing elements its union of supports U satisfies |J|≤(k−1)|U|. This is exactly the capacitated Hall condition, with k−1 copies of each vertex of I. When k=1 there are no missing elements. Assign one representative of each support with load at most k−1; choose any distinct second vertex in each support. The indexed pair graph has at most (k−1)|U| edges in each induced subgraph on U, counting multiplicity. Every nonempty induced subgraph therefore has a vertex of degree at most 2k−2. Repeated deletion and greedy reinsertion color it with 2k−1 shades and split each support. Disjoint palettes across the k parts exclude all monochromatic deleted circuits. No reliance on representability or a choice of ordering. A61's proof is correct, including the duplicate-support issue.

In binary PG(r−1,2), all distinct nonzero vectors x,y form a triangle with x+y, so ζ=2^r−1. For a rank-s subset its size is at most 2^s−1. The ratio (2^s−1)/s increases with s≥1, since the cross-multiplied successive difference is 2^s(s−1)+1. Edmonds' matroid partition theorem then gives arb=ceil((2^r−1)/r), proving that no O(arb) bound exists in the general simple-matroid setting. Edmonds is used only for this lower family, not the upper theorem.

## New independent proof mechanism: rooted pair compression

For a finite ground set V and a finite *indexed* family H of subsets of V of size at least two, define h(A)=#{H_i : H_i⊆A}. Let f be any integer-valued intersecting-submodular capacity: f(A∪B)+f(A∩B)≤f(A)+f(B) when A∩B≠∅. Suppose h(A)≤f(A) for every A⊆V. Then **each indexed hyperedge can be replaced by a two-element subset, retaining every inequality simultaneously**. The first endpoint of each pair may be prescribed arbitrarily within its original edge.

Proof. Each individual indicator 1_{H_i⊆A} is supermodular, hence so is h. It is *strictly* supermodular for any A,B if some edge is contained in A∪B but neither A nor B. If A,B are intersecting tight sets, h(A)=f(A), h(B)=f(B), the chain
```
h(A)+h(B) ≤ h(A∪B)+h(A∩B) ≤ f(A∪B)+f(A∩B) ≤ f(A)+f(B)
```
forces equality everywhere. In particular their union is tight, and no existing edge can first become contained in that union.

Fix one edge H and root v∈H. Replacing H by {v,w}, w≠v, increases h(A) by exactly one only when A contains v,w but not H. Since f is integral, replacement fails exactly when such an A is tight. If all w∈H minus v are obstructed, choose a tight blocker A_w for each. All blockers contain v. Iterating the previous tight-union argument gives a tight union that still does not contain H, yet contains every w and v, a contradiction. Thus some pair with prescribed root preserves feasibility. Iterate through the indexed family; current edges remain of size at least two, multiplicities stay intact, and every preceding pair is unchanged. This proves the theorem without Hall. The proof does not assert that every *arbitrary* pair choice is safe.

With f(A)=d|A| for d=k−1 this yields A61's density graph. More generally f(A)=d|A|−b on nonempty A and zero at ∅ is intersecting modular (for arbitrary integers d,b). In particular if a finite simple matroid with an independent k-partition has **strict fractional rank density**, |X|<k r(X) for every nonempty X, k≥2, then the same argument gives the stronger bound
```
ζ(M) ≤ k(2k−2).
```
For any nonempty U⊆I, take X=U plus the missing elements of supports contained in U. It has rank |U|, so integrality gives h(U)≤(k−1)|U|−1. For U empty h(U)=0. Pair compression retains this strict density on every nonempty subset of I, so average degree is strictly less than 2k−2 and greedy uses only 2k−2 shades. No assumption of the partition being minimum is needed. This is a new companion result, not a second source original. The theorem permits arbitrary lists of that size **within a fixed disjoint-palette scheme**; arbitrary shared global color lists are not claimed. For the Lean implementation all per-part families are considered on the full finite ground, ensuring the nonempty-set affine capacity is meaningful even outside I. If a nonempty A has A∩I=∅, its support count is zero and d≥1 makes d|A|−1 nonnegative; otherwise the local bound implies the full-ground bound.

## End-to-end Lean evidence

Two byte-pinned sources are [Compression18.lean](../sims/Compression18.lean) (`8ffa13af2821965de6ec7b45bca556a27b79cd6e`) and [Rank18.lean](../sims/Rank18.lean) (`20d2668b79e9055f92340fff4d42f76f794726e1`). Local replay with supplied Lean 4.36.0-rc2, commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a:
```sh
cd problems/matroid-strong-arboricity/sims
lean -o Compression18.olean Compression18.lean
LEAN_PATH=. lean Rank18.lean
```
Both exited 0 without warnings after final cleanup. Fourteen printed axiom reports contain only propext, Classical.choice, Quot.sound; no sorryAx, native_decide, external theorem oracle, or Mathlib. The untrusted transfer compression was decoded into Git blobs, and the returned Git object hashes exactly equal the locally checked hashes.

The principal declarations are:

- `root_pair_unblocked`, `compress_all`: complete integer intersecting-submodular pair compression; set predicates, list-indexed edges, integer indicator counts; the arbitrary root is explicit in the former.
- `affine_weak_coloring`, `weak_coloring`, `weak_coloring_strict`: exact indexed loopless pair graph, degree endpoint count, greedy induction over the finite vertex list, and separation of every original edge.
- `RankMatroid`: rank on **all subsets of the ground type**, with nonnegative integer values, upper cardinality bound, monotonicity and submodularity, the standard finite matroid rank axioms. The ground list is required to enumerate the type without duplicates. Independence is rank=cardinality; `Circuit` is dependent and every proper subset independent. `Simple` requires two distinct other elements after deleting each circuit element, exactly the absence of singleton and parallel circuits (empty sets cannot be dependent by rank axioms).
- `broken_unique_rank`: fundamental-support uniqueness independently derived from rank submodularity, not assumed as circuit elimination. `partition_rank_bound`: cardinality≤k·rank from an actual partition and independent heredity. `support_feasible`, `support_feasible_strict`: exact enumeration via one selected support per missing element, closure of the union derived from rank submodularity, actual density constraints.
- `matroid_strong_arboricity`: with d≥0 and an independent Fin(d+1)-partition, existence of a coloring into Fin((d+1)(2d+1)) satisfying **every circuit, every deleted element, every color** has a differently colored remaining element. This is k(2k−1) with k=d+1. The formal theorem quantifies over all finite rank matroids, not just fixed finite instances, and contains no assumed Hall/closure/graph-coloring theorem.
- `matroid_strong_arboricity_strict`: for d≥1 and the actual strict density inequality on every nonempty subset, existence into Fin((d+1)2d). Both end-to-end proofs use the same circuit semantics. The equivalence to independent flats, nonsimple counterexample, projective-geometry lower and Edmonds density formula are reconstructed analytically here; A61's separate Lean checks the independent-flat and parallel obstruction semantics.

## Scoped priority and disposition

Searches on 7 December 2026 for strong arboricity of matroids, coloring by independent flats, partitions into independent flats, and hypergraph pair shrinking found the 2025 source, standard matroid partition and list-coloring results, and related but different uses of independent flats (e.g. Oxley, *Colouring, packing and the critical problem*, concerning hyperplane intersections). The literature on hypergraphic matroids and sparsity is relevant to compression; no claim of novelty of all variants of that general combinatorial lemma is necessary. No prior resolution of the substantive simple-matroid strong-arboricity bound was located. This is scoped search evidence rather than exhaustive priority. The rank/Hall proof and the independent rank/compression proof both close the mathematical question. **Accept A61's exact proof and original-source scope, with no second count for the literal parallel-pair interpretation; retain the new strict-density result as a companion.** One additional distinct independent review and the collective priority/promotion decision are required if not already present.
