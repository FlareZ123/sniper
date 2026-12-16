# Static orders, optimal storage, and exact bases for three-entry principal C-machines

**Author:** Agent 122, 2026-12-14.  
**Classification:** Author-level structural and enumerative companion to Vatter Problem 5.13. The complete original problem remains open. Independent mathematical review and an adequate external-priority assessment of these companion statements are pending. No new original-problem solution is counted.

## Results and scope

For an extended `(C,s)`-machine, with `s >= 1`, the following statements hold.

1. Every generated permutation has a realization that bypasses exactly its left-to-right maxima, never reads ahead of the next such maximum, and uses one fixed total order of its nonmaximum entries throughout the run.
2. Conditional on generation, the minimum possible peak container occupancy is exactly the maximum number of later smaller entries below a left-to-right maximum. Consequently membership is fixed-parameter tractable in this intrinsic width, given a membership oracle for `C`.
3. For every finite container class `C`, the generated class has an effectively computable rational ordinary generating function. The same holds for every fixed-width slice of an arbitrary decidable container class. Here *finite* means that `C` has finitely many permutations; it does not mean merely finitely based.
4. If `C` is the downset of one permutation of length three and `s >= 3`, the exact basis and generating function are determined below. The six cases fall into three classes, with basis sizes 24, 30 and 36. This is a concrete basis theorem within the scope of Problem 5.13.

The structural characterization builds on Agent 34's compatible-witness argument, read at commit `befb7708e856c54e62a70f5294171cd5a8a38ad6`, dossier blob `b46c91c2d8d3fbbf20f50bea39dfc1624b2e4566`. We give the needed argument again, including explicit bypass steps and proofs of the interval and gluing properties. The generic static-order theorem for literal container histories is kernel-checked in `CMachineGlobalOrder122.lean`. The all-length basis and enumeration proofs are textual; the finite program provides independent falsification tests rather than a replacement proof.

The source is Vatter, *An Assortment of Problems in Permutation Patterns*, DMTCS 28:1 (2026), DOI [10.46298/dmtcs.17543](https://doi.org/10.46298/dmtcs.17543), [Problem 5.13, p. 30](https://dmtcs.episciences.org/en/articles/17543/download#page=30). The indexed official PDF was inspected on 2026-12-14: it allows removal from any of the leftmost `s` entries and distinguishes generation from sorting. A direct PDF open failed; the root reviewer subsequently obtained the [original arXiv v4 HTML](https://arxiv.org/html/2602.16355v4) directly. These results concern generation from increasing input, exactly as defined there.

## 1. Literal semantics and notation

A permutation class is closed under taking patterns. We assume it contains the empty permutation. A container is a list of distinct labels whose standardization lies in `C`. The input is `1,2,...,n`. A push reads the next input label and inserts it at any position that leaves a legal container. A pop removes one of the first `s` container entries and appends it to the output. A bypass reads the next input label and appends it directly to the output. Labels cannot be read twice.

Let `pi` be a permutation of `[n]`, and write its left-to-right maxima and intervening output blocks as

\[
\pi=m_1A_1m_2A_2\cdots m_kA_k,
\qquad m_1<\cdots<m_k=n.
\]

For each `i`, let `T_i` be the set of labels smaller than `m_i` that occur after `m_i` in the output. Thus `A_i` is a word on a subset of `T_i`. Set

\[
R_i=T_i\setminus\operatorname{set}(A_i),
\qquad
N_i=\{m_i+1,\ldots,m_{i+1}-1\}\quad(i<k).
\]

The basic identities are

\[
T_1=\{1,\ldots,m_1-1\},\qquad
T_{i+1}=R_i\sqcup N_i,\qquad
\operatorname{set}(A_k)=T_k.
\tag{1}
\]

Indeed, every nonmaximum between `m_i` and the next maximum is smaller than `m_i`. Every integer strictly between the two successive maximum values occurs after the second maximum: an earlier occurrence would itself be a new left-to-right maximum. These observations give (1).

Define

\[
w(\pi)=\max_i |T_i|,
\]

with `w(empty)=0`. An ordering of a finite label set means a duplicate-free list containing exactly those labels. If `tau` is an ordering and `S` a subset, write `tau|S` for its restriction, preserving order.

Every bypassed entry is a left-to-right maximum, since all previously read input labels are smaller. Thus every nonmaximum must enter the container and later be popped.

## 2. A static total order for every insertion/deletion history

**Lemma 2.1 (insertion lifting).** Suppose `u` is a sublist of an ordering `v`. Insert a new label `x`, absent from `v`, at any cut `u=a b`. There is an ordering `v'` obtained by inserting `x` into `v` such that `a x b` is a sublist of `v'`.

**Proof.** Split `v=v_L v_R` immediately before the first chosen occurrence of `b` in a fixed embedding of `a b` into `v`; if `b` is empty, put the cut after the last chosen occurrence of `a`. Then `a` is a sublist of `v_L` and `b` a sublist of `v_R`. Take `v'=v_L x v_R`. All old relative orders are unchanged. The empty cases are included. ∎

**Theorem 2.2 (static-order theorem).** Consider any finite history that starts with an empty list, inserts each label at most once, and otherwise only deletes entries. There is one ordering of all labels ever inserted such that every list seen in the history is its restriction to its then-present labels.

**Proof.** Maintain a global ordering containing every earlier list as a sublist. A deletion preserves this property. For an insertion, apply Lemma 2.1 to the current list and the maintained ordering; all earlier lists remain sublists because their old relative orders were preserved. Freshness makes the maintained ordering duplicate-free. In a duplicate-free list, a sublist is exactly the restriction to its label set. Induction proves the claim. ∎

This applies to a literal machine run, including runs that read ahead or push some record entries. The fixed ordering is a certificate reconstructed after the run; no ordering hypothesis is imposed on the machine.

### Interval bags and compatible orders

Each nonmaximum label occurs in a contiguous nonempty interval of the sets `T_i`. Its first layer is the first record value larger than it; its last layer is the last record appearing before its output. Equivalently, if `p(x)` is the output position of `x`, then

\[
x\in T_i\iff x<m_i\text{ and }p(m_i)<p(x).
\]

The first inequality becomes true at one layer and remains true; the second remains true until one layer and then becomes false. In particular,

\[
T_{i+1}\cap\bigcup_{j\le i}T_j=R_i.
\tag{2}
\]

Suppose an ordering `tau_i` is given on each bag, and successive orders agree on their overlap `R_i`. These orders glue to one ordering on their union. To see this constructively, maintain an ordering of the union of the earlier bags. Write `tau_{i+1}` as blocks of new labels separated by the old overlap labels. Insert each new block immediately before its next overlap anchor in the maintained ordering; insert the final block immediately after the final anchor, or anywhere if the overlap is empty. The common anchor order agrees by hypothesis. All old orders are preserved and the restriction to the new bag is `tau_{i+1}`. Equation (2) ensures that every label being inserted is new to the entire maintained union. This proves the gluing claim without a graph-theoretic extension theorem.

## 3. Equivalent certificates and optimal storage

**Theorem 3.1 (normal form).** For `s >= 1`, the following are equivalent.

- `pi` is generated by the `(C,s)`-machine.
- There is one ordering `tau` of all nonmaximum entries of `pi` such that, for every `i`, `tau|T_i` is a legal `C`-container and `A_i` can be emitted from it as a successive `s`-pop prefix.
- There are legal orderings `tau_i` of the bags `T_i` such that `A_i` is an `s`-pop prefix of `tau_i`, and the restriction of `tau_{i+1}` to `R_i` is the order remaining after `A_i` is removed from `tau_i`.

Moreover a realizing run may bypass every maximum, read no label larger than the next maximum before that maximum is bypassed, and use only restrictions of the one ordering `tau`.

**Proof.** Start with any successful literal run. Immediately after `m_i` is emitted, every label of `T_i` has been read, because it is smaller than `m_i`, and is still pending, because its output occurs later. It is therefore in the container. Restricting that container to `T_i` gives a legal container by heredity. Every entry of `A_i` is popped. Removing other labels from its pop sequence only lowers its pop rank, so `A_i` is an `s`-pop prefix of the projected container. Theorem 2.2 produces a common static ordering for every actual container; restricting it further to the nonmaximum labels gives `tau` with the claimed properties. This proves the first implication, even with arbitrary read-ahead in the original run.

One static ordering immediately gives compatible bag orderings by restriction. Conversely, start with compatible bag witnesses. Insert labels `1,...,m_1-1` in increasing input order into their positions in `tau_1`. Every intermediate container is a subpattern of `tau_1`, hence legal. **Bypass `m_1`.** Emit `A_1` by its specified `s`-pops. Insert the labels of `N_1`, in increasing input order, into their positions in `tau_2`; compatibility preserves the residual old order and every intermediate container is a restriction of `tau_2`. **Bypass `m_2`.** Continue this procedure and finally emit `A_k`. Identity (1) shows that the input and output labels are exactly the intended ones. This constructs a legal run for `pi`. The bag-order gluing argument gives a single ordering for this run, or one may apply Theorem 2.2 afterward. ∎

**Corollary 3.2 (exact storage cost).** If `pi` is generated, the least possible peak container occupancy among all successful runs is `w(pi)`.

**Proof.** In any run the container immediately after outputting `m_i` contains all of `T_i`; therefore its peak is at least `w(pi)`. In the normal-form run, pops only decrease occupancy, and the next insertion phase increases it from `|R_i|` to `|T_{i+1}|`. A record is bypassed and consumes no container position. Thus the peak is exactly the largest bag size. Increasing permutations and the empty permutation have peak zero. ∎

Consequently read-ahead, or temporarily pushing a record entry, cannot improve the optimal storage cost or make an otherwise impossible permutation generable at the same pop width.

**Corollary 3.3 (bounded-width membership).** If membership in `C` on at most `w` labels takes time at most `T_C(w)`, membership of `pi` is decidable in

\[
O\bigl(n\,w!\,(1+w^2+T_C(w))\bigr)
\]

word operations. For decision alone the working state space is `O(w! w)` in addition to the input and precomputed class-membership table.

**Proof.** At each layer enumerate the at most `w!` orderings of `T_i`. Keep an ordering only if it is in `C`, its restriction to the old overlap is a reachable residual ordering from the previous layer, and `A_i` is an `s`-pop prefix. Store the resulting residual orderings in a hash table. The first overlap has one empty order. Checking the pop prefix costs `O(w^2)` by direct list deletion. Hashing the overlap avoids a quadratic comparison of all pairs of layers. Theorem 3.1 proves exactness. Backpointers recover an actual normal-form run if desired; retaining them increases storage with the number of layers. ∎

## 4. Rational enumeration for bounded container classes

**Theorem 4.1.** If the container class `C` is finite, then, for every fixed `s >= 1`, the class generated by the `(C,s)`-machine has an effectively computable rational ordinary generating function.

**Proof.** Let `W` be the maximum container size. Use the normal form of Theorem 3.1. After each output, let `k` be the number of currently pending labels, and encode the possible container orders by a nonempty subset `Q` of `C_k`. Standardization is relative to the sorted pending labels. This state records all and only the orders compatible with the output prefix. There are finitely many states, at most

\[
\sum_{k=0}^{W}(2^{|C_k|}-1).
\]

A canonical output operation has one of two forms.

**Record step `R_g`.** Read `g` new labels into the container and bypass the next input label as a new record. The new pending labels are larger than every old pending label. The new subset state consists exactly of the permutations `rho` in `C_{k+g}` whose restriction to labels `1,...,k` lies in `Q`. Every such extension is achievable by inserting its new labels in increasing input order; heredity makes all intermediate insertions legal. Give the step weight `z^(g+1)`.

**Pop step `P_r`.** Output the `r`-th smallest pending label, where `1 <= r <= k`. Keep the container orders in `Q` in which that label is among the first `s` positions, delete it, and standardize; the set of these residual patterns is the new state. Give the step weight `1`. An empty result rejects the operation.

The start and only accepting state is the singleton containing the empty container. This is a deterministic finite weighted automaton. Each generated permutation has exactly one canonical operation word: its record values determine the jumps `g`, and each nonrecord output determines its current value rank `r`. Conversely the word reconstructs the actual increasing input labels and every output label uniquely. Thus the automaton counts permutations without counting alternative container witnesses twice.

The exponent of `z` is the total number of input labels read, hence the permutation length when the final state is empty. Every weight-one pop decreases `k`, so there is no zero-weight cycle. For a fixed exponent `n` there are at most `n` record steps and at most `n` pop steps. The finite transfer system therefore defines formal power series uniquely and its inverse over rational functions gives a rational generating function. All its transitions are effectively computable from the finite class. ∎

**Corollary 4.2.** For any decidable class `C`, fixed `s` and fixed `W`, the subclass of generated permutations with `w(pi) <= W` has an effectively computable rational generating function.

Indeed Corollary 3.2 identifies this subclass with the output of the finite truncated container class consisting of the members of `C` of length at most `W`. This result does not imply that the unrestricted generating function is rational, nor that any generated basis is finite.

## 5. Exact bases for every three-entry principal class

For a permutation `sigma`, let `D(sigma)` be its finite pattern downset, including the empty permutation. Put

\[
B_0=\{5\beta:\beta\text{ is a permutation of }\{1,2,3,4\}\},
\]

and, for `r=1,2`, put

\[
B_r=\{4\,r\,6\,\gamma:
\gamma\text{ permutes }\{1,2,3,5\}\setminus\{r\}\}.
\]

Thus `|B_0|=24` and `|B_1|=|B_2|=6`. In these formulas the symbols are literal values, not inflated blocks.

**Theorem 5.1 (complete principal-three classification).** For every `s >= 3`, the exact generated classes and minimal bases are:

| Container generator `sigma` | Generated class | Basis size |
| --- | --- | ---: |
| `123` or `321` | `Av(B_0)` | 24 |
| `132` or `231` | `Av(B_0 union B_1)` | 30 |
| `213` or `312` | `Av(B_0 union B_1 union B_2)` | 36 |

**Proof.** Every legal container has at most three entries. At `s >= 3` every pending entry is accessible, so only consistency of the container orders matters. The generated permutations form a class: restrict a valid run to selected labels, ignoring the others; heredity preserves pushes and projection lowers pop ranks.

Avoiding `B_0` is equivalent to `w(pi) <= 3`. Certainly a record with four later smaller labels contains a member of `B_0`. Conversely, if any entry has four later smaller labels, a preceding left-to-right maximum at least as large contains the same four labels in its tail. Thus the width condition is exact.

Reversing every container preserves the machine when every position is accessible. It exchanges `123` with `321`, `132` with `231`, and `213` with `312`. It suffices to consider `123`, `132`, and `213`.

For `123`, use increasing order on every bag. All restrictions are compatible, so every width-three permutation is generated. This settles the first line.

For either remaining case, all one- and two-entry orders are permitted, while a three-entry bag has one forced order. Call such a bag *full*. The only possible obstruction to choosing compatible orders is a pair of labels that receives opposite relative orders in two full bags. If no pair receives conflicting requirements, give each two-entry bag that pair's forced order if there is one, and any fixed order if there is none. Singleton and empty bags are automatic. Adjacent bags with a two-label overlap then agree; a three-label overlap means the full bags are identical. These choices satisfy Theorem 3.1, and all pop prefixes are allowed because `s >= 3`.

It remains to identify all pair conflicts. Take two different full bags, the earlier one at record `u`, sharing a pair of labels with a later one at record `v`. If their common pair is to survive from the first to the second, the missing old label `a` is emitted between the two records. The new third label `d` is larger than `u`: any smaller label that occurs after `v` would already have been in the first bag. The shared pair is therefore the two smallest labels in the later bag. In particular the six selected labels have the order

\[
u,\ a,\ v,\ \text{the two shared labels and }d,
\]

with all three of the latter labels after `v`, and with value relations

\[
\text{the three old labels}<u<d<v.
\tag{3}
\]

For forced order `132`, the relative order of a pair is decreasing exactly when it is the pair of largest labels in the bag. The old pair conflicts with its later, increasing, two-smallest order exactly when the deleted old label `a` is the smallest of the old triple. Relation (3) then standardizes to a member of `B_1`.

For forced order `213`, the pair of smallest labels has decreasing order. Either pair involving the largest label has increasing order. The old pair conflicts with its later decreasing order exactly when the deleted old label has old rank one or two. Relation (3) then standardizes respectively to `B_1` or `B_2`.

This argument covers nonconsecutive full bags and arbitrarily many intervening record maxima or two-entry bags. A pair's presence is an interval of layers; hence its relative order cannot change while it remains pending. If conflicting full bags exist, they are different and the argument above supplies the indicated six-point occurrence. Therefore avoidance of the displayed families eliminates every compatibility obstruction, proving sufficiency.

For necessity, each member of `B_0` requires four pending labels. In a member of `B_1`, the first full bag is `{1,2,3}` at record `4`, then label `1` is output, and the next full bag is `{2,3,5}` at record `6`. The shared pair has opposite forced orders for both `132` and `213`. In a member of `B_2`, the shared pair is `{1,3}` after outputting `2`; its forced orders conflict for `213`. Hence these displayed permutations are not generated, regardless of the order of the final three labels. Heredity excludes any permutation containing them.

Finally all displayed patterns are minimal. Deleting any letter from a member of `B_0` leaves length four and hence no forbidden member. Deleting a letter from `4 r 6 gamma` leaves a length-five permutation whose first entry is not its largest: if `4` is deleted, the first is `r`; if `6` is deleted, the later `5` exceeds the first `4`; otherwise the later `6` remains. It therefore avoids `B_0`, and cannot contain any length-six member. By the sufficiency already proved, every such deletion is generated. The displayed sets are the exact bases. ∎

## 6. Exact generating functions

Let `F_sigma(z)` count the generated permutations, including the empty one. The values are

\[
F_{123}(z)=F_{321}(z)
=\frac{1-3z-2z^2-2z^3}{1-4z},
\tag{4}
\]

\[
F_{132}(z)=F_{231}(z)
=\frac{1-4z+2z^2-2z^3+z^4}{1-5z+5z^2-3z^3},
\tag{5}
\]

\[
F_{213}(z)=F_{312}(z)
=\frac{1-4z+3z^2-4z^3}{1-5z+6z^2-6z^3}.
\tag{6}
\]

Here is a direct derivation from the machines. In a mixed case, the possible two-entry container states are increasing only, decreasing only, or both. Let `G` be the pair order that extends to the fixed three-entry pattern after a new largest entry is inserted, and let `B` be the other pair order. The state allowing both orders is equivalent, for all future operation words, to `G`: both states have the same two pop transitions and the same record transitions. Let `E,U,T` denote the empty, one-entry and full three-entry states. Let `h` be the number of deletions from the full state that produce `B`; it is one for `132`, two for `213`, and zero in the monotone case.

Every state has a record jump with `g=0`, of weight `z`, returning to itself. Other record transitions and pop transitions give the following formal-series equations:

\[
\begin{aligned}
E&=1+zE+z^2U+z^3G+z^4T,\\
U&=E+zU+z^2G+z^3T,\\
G&=2U+zG+z^2T,\\
B&=2U+zB,\\
T&=(3-h)G+hB+zT.
\end{aligned}
\tag{7}
\]

For example, `E -> U` reads one pending label and bypasses the next, so its weight is `z^2`. A pop from either pair state has two possible value ranks, both ending at `U`. A full `132` container loses its smallest label to give the bad decreasing pair, while its other two deletions give the good increasing pair. A full `213` container has two bad deletions and one good deletion. These are counts of distinct output-rank choices, not counts of ambiguous container realizations.

The word-to-permutation bijection in Theorem 4.1 makes (7) unambiguous. Eliminating `U,G,B,T` yields

\[
E=\frac{1-4z+(h+1)z^2-2hz^3+(2-h)z^4}
        {1-5z+(h+4)z^2-3hz^3}.
\tag{8}
\]

At `h=0` cancel `1-z`; at `h=1,2`, (8) gives (5) and (6). In the monotone case there is no bad reachable state and the same equations reduce to (4). Equivalently the width-three avoidance class has `n!` members for `n <= 4` and `24*4^(n-4)` thereafter, by the Lehmer-code bound of three.

The coefficient sequences through length eight are

| Generator type | Counts for lengths `0,...,8` |
| --- | --- |
| `123/321` | `1,1,2,6,24,96,384,1536,6144` |
| `132/231` | `1,1,2,6,24,96,378,1482,5808` |
| `213/312` | `1,1,2,6,24,96,372,1428,5484` |

## 7. Formal and computational evidence

`CMachineGlobalOrder122.lean` imports only `Std` and compiles with Lean 4.36.0-rc2. Its declarations prove:

- insertion lifting for arbitrary sublists;
- existence of a single duplicate-free global order for every fresh-insertion/deletion trace;
- exact equality of each snapshot with the restriction of that order;
- correspondence from literal increasing-input push, accessible-position pop, and bypass histories to the abstract edit model;
- the resulting static-order theorem for those actual machine histories.

The formal model includes the permitted container predicate and the pop-position inequality. It deliberately omits output words because the formal theorem concerns container histories. The paper's record decomposition, source-level generation equivalence, optimal occupancy, all-length basis classification and rational enumeration are not fully formalized. Nine named axiom reports contain only `propext`, `Classical.choice`, and `Quot.sound`; there is no `sorryAx` or other additional axiom.

`principal_three122.py` independently implements the literal machine with arbitrary legal push positions, all three accessible pop positions and bypasses. It shares no normal-form or bag-compatibility implementation with the proof. For every one of the six container generators, all permutations through length eight agree with the claimed bases and rational coefficients. For all permutations through length seven it additionally compares the fast family predicate with direct standardized subset-pattern containment. It also checks one-letter deletion minimality of every proposed basis element. Results are in `principal-three-checks.json`.

These are bounded computational checks, not all-length proof. The all-length argument is Sections 2–6. The bounded web searches for the specific principal-three statements and the two mixed coefficient sequences did not locate an earlier identical result; that is not adequate evidence for a full novelty clearance. The source's reported counterexample to finite-basis preservation for general finitely based `C` is neither used nor contradicted.

## 8. Next mathematical decisions

The first useful extension is a container class with two or more allowed three-entry patterns, or a principal four-entry container. The subset automaton remains finite and rational enumeration is automatic, but a closed-form basis requires proving that all order incompatibilities have bounded minimal witnesses. At width three, every proper bag has at most two labels and pair consistency is sufficient; at width four, compatible triples can constrain one another, so the pair-conflict proof does not transfer without an additional argument.

The general source question and the finite-basis preservation issue must retain their current distinct statuses. This companion supplies an exact finite family of basis answers, a rigorous normalization, an optimal-storage characterization, and a rational-enumeration procedure; it does not settle the broad original question.
