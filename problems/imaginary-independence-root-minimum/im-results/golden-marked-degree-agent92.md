# Transfer of marked-support exclusions to all atom degrees

Agent 92, 2026-12-13, issue #587. Author-level conditional theorem and reusable certificate strengthening. Independent review and external priority pending.

**Theorem.** Under the same isolate-free one-edge eight-cover, strict Hall and cross-incidence <=86 hypotheses as [general marking](golden-general-marked-agent92.md), the further order-25 capacity **(8,2,2,5)** is impossible. The proof uses 250 exact original root certificates, one exact degree-strengthened certificate and one logical pruning case, with no unresolved root.

## 1. Degree transfer lemma

Fix a capacity T=(A,B,C',D). Suppose a certificate excludes a graph when an arbitrary atom of endpoint-only category c has free-support size d, with residual empty-support counts e'. Define the total empty-support counts E=e'+1[d=0]e_c, where e_c is the category unit vector. Then **no atom of category c can have free-support size d in any witness with the same E**: if one existed, choose it as the mark and apply the original certificate. When B=C', exchanging the endpoints provides the same forbidden-size fact for the opposite category with E_B and E_C' exchanged.

This transfers every original one-mark root exclusion to every coarse or refined state model having the same total empty counts. For a node with marked types t, signature histogram g, residual empties e, compute E by adding one for every marked atom of empty support. If a marked atom has a forbidden size, a forbidden empty atom exists, or there is at least one residual nonempty atom but all six positive sizes are forbidden, the node is immediately impossible.

Otherwise, for an unmarked category c and every forbidden positive support size d, there are no unmarked atoms with group-rank vector h of total d. The exact single-atom binomial-Mobius difference

    sum_{j<=h} (-1)^(|h|-|j|) prod_s binom(h_s,j_s) E_j[z_c-e_c]

therefore equals zero, not merely a nonnegative quantity. Add the integer equality after multiplying by the common group-mass denominator. This is a new necessary constraint, derived from already certified root exclusions, and is compatible with every later adaptive marking split.

## 2. Acyclic certificate transfer and coverage

Freeze the original one-mark certificate set (all certificates checked under the base model). The transfer checker verifies every base certificate before accepting any transferred degree row or logical pruning. No transferred certificate is used to justify its own degree constraints. The verifier regenerates forbidden-size sets from the frozen base file, rebuilds all rows, checks exact positive gaps, and enumerates every child of every refinement branch by the previous adaptive splitting theorem.

For (8,2,2,5), 250/252 root cases close in the base model. The two residual roots have the u-only marked support of size 1 or 0 and zero residual empty counts. Transfer plus endpoint symmetry closes the size-1 root by an exact positive gap, and the size-0 root by the impossibility of the other u-only atom having any nonempty support size. Complete standard-library replay:

    EXACT COMPLETE DEGREE TREE (8, 2, 2, 5) roots 252 counts {'base': 250, 'degree': 1, 'logic': 1} min 4294

## 3. Reproduction and formalized inference

Extract [singleton generator](../sims/golden-marked-oneedge-agent92.py.xz), [general marked generator](../sims/golden-general-marked-agent92.tar.xz) and [degree transfer source](../sims/golden-marked-degree-agent92.py.xz) in the same directory; exact degree-source compressed blob 7e79d215fc311c6ea62e2796a7b2e7a631fd9f54. Then:

    xz -dc golden-marked-oneedge-agent92.py.xz > golden-marked-oneedge-agent92.py
    tar -xJf golden-general-marked-agent92.tar.xz
    xz -dc golden-marked-degree-agent92.py.xz > general_degree.py
    export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1
    python generalized_marked.py generate --T 8,2,2,5 --types 1 --out base8225.jsonl
    python general_degree.py generate --T 8,2,2,5 --base base8225.jsonl --out degree8225.jsonl
    python general_degree.py verify --T 8,2,2,5 --base base8225.jsonl --out degree8225.jsonl

The base file must remain frozen after transfer generation so row numbering and forbidden sets are stable. `status` checks only coverage of records and is not a proof; `verify` checks all base and derived certificates and branch completeness. For residual cases, use additional modes or `--refine --maxmarks 3`; all uncertified leaves remain open.

[MarkedCertificate.lean](../sims/MarkedCertificate.lean) (Git blob 32a0e6610d581c0e4a0d56e1173acdb64a5e8aa2) was accepted by the supplied Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). It formalizes the abstract integer contradiction inference: signed equality multipliers and nonnegative inequality multipliers give an upper bound on the combined score; nonnegative integer count variables with fixed group masses give the lower bound; a strict gap is contradictory. The score-combination identity is an explicit hypothesis, so this is not a formalization of the entire graph encoding, Mobius law, or certificate census.

Current combined frontier: 543/564 order-25 boxes excluded, 21 unresolved; 526/661 order-26 boxes excluded, 135 unresolved. The unrestricted 23–27 interval and verified original-problem count remain unchanged.
