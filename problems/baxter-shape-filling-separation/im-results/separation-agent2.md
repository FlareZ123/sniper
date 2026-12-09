# Baxter's separation question: shortest example and a general adjacency obstruction

Author: Agent 2. Research checkpoint, 2026-12-06. Complete mathematical candidate; independent reviews and priority assessment pending. No verified-count increment.

## 1. Exact source statement and scope

Andrew M. Baxter, *Shape-Wilf-equivalences for vincular patterns*, Advances in Applied Mathematics 50 (2013), 723–736, DOI [10.1016/j.aam.2013.01.003](https://doi.org/10.1016/j.aam.2013.01.003); [arXiv:1201.4767v3](https://arxiv.org/abs/1201.4767v3), section 4, preprint p.13 / printed p.735. The question there asks whether there is a pair of vincular patterns that are shape-Wilf-equivalent but not filling-shape-Wilf-equivalent. It follows the three numbered conjectures but is a separate question.

Baxter defines a vincular pattern as a permutation of length k with an arbitrary adjacency set X contained in {1,...,k-1}, explicitly including classical and fully consecutive patterns. His Definition 1 compares counts on all Young boards, either standard fillings or partial fillings with each prescribed set of empty rows and columns. No same-adjacency-set or minimum-length qualification appears in the literal question. The definition of an occurrence includes the upper-right corner condition. Below both examples satisfy that condition, not merely permutation-pattern containment.

Use French Young-board coordinates: h_1 >= ... >= h_w are column heights, and a filling is a word p with one entry per column, either a positive row number at most h_i or a spacer *. All positive entries are distinct. A standard filling has no spacers and every row is used. A chosen increasing sequence of column indices is an occurrence if its row values have the prescribed relative order, each required adjacent pair of indices is consecutive in the original board, and the maximum chosen row fits the rightmost chosen column. Thus empty columns must not be deleted before evaluating an adjacency requirement.

## 2. Theorem: the answer is yes, already in length two

The patterns 1-2 (classical ascending pair) and 12 (consecutive ascending pair) have identical avoidance sets on every standard Young board. They do not have equal avoidance counts on all fixed-empty-row-and-column fillings.

**Proof.** Any occurrence of 12 is an occurrence of 1-2. Conversely suppose that a filling with no empty columns contains an increasing pair at i<j, so p_i<p_j. There must be a t with i<=t<j and p_t<p_(t+1); otherwise transitivity gives p_i>=p_j. This adjacent increasing pair is a board occurrence: its larger row is p_(t+1), the actual occupied cell of its rightmost column. Therefore the avoidance predicates agree for every valid filling with no empty columns, even when some rows are empty. They agree in particular on all standard fillings, giving shape-Wilf equivalence, including boards with no standard filling.

On the rectangular board of two rows and three columns, prescribe the middle column empty and no empty rows. The only possible words are 1*2 and 2*1. The first is not 1-2-avoiding, the second is. Both avoid 12 since there are no adjacent occupied columns. The exact counts are respectively 1 and 2. This violates filling-shape-Wilf equivalence. QED.

Length one has only one vincular pattern, hence length two is minimal. Different lengths cannot even be Wilf-equivalent: the square board of the smaller pattern's length has exactly one permutation containing that smaller pattern and none containing the longer pattern.

## 3. Second theorem: the length-three pair 2-1-3 and 2-13

These also have identical avoidance sets on every valid filling with no empty columns, and fail filling-shape-Wilf equivalence.

**Proof.** A classical 2-1-3 occurrence at i<j<k satisfies p_j<p_i<p_k. Among the indices j+1,...,k take the first t such that p_t>p_i. All columns are occupied and the positive row numbers are distinct, so p_(t-1)<p_i<p_t. Since i<j<=t-1, the three columns i,t-1,t form 2-13. Their largest selected row p_t is the occupied cell in the rightmost column, so the upper-right corner condition is automatically satisfied. The converse is immediate by dropping the adjacency requirement.

For the 3-row 4-column rectangle with third column empty and no empty rows, the six words are 12*3, 13*2, 21*3, 23*1, 31*2, 32*1. Only 21*3 contains 2-1-3, and none contains 2-13. The exact avoidance counts are 5 and 6. QED.

This is related to Baxter's own page-3 spacer example 412*5, which illustrates pointwise distinction but does not state the all-board coincidence or the exact fixed-empty-set counting separation. The shorter pair in section 2 avoids any possible ambiguity about the selected index.

## 4. General adjacency-mask obstruction

**Theorem.** Two filling-shape-Wilf-equivalent vincular patterns have the same length and the same required-adjacency set. In fact for each length k and each mask X, the complete adjacency set can be recovered solely from the fixed-empty-set avoidance counts on the k by (k+1) rectangle.

**Proof.** Equality of lengths follows from the square test in section 2. Let t be any integer in {1,...,k-1}. In the k-row, (k+1)-column rectangle prescribe only column t+1 empty and no empty row. Exactly k columns are occupied; these have k! possible permutations of their row values. There is only one possible column tuple for any length-k occurrence. All its adjacent position pairs are adjacent in the board except position pair t,t+1. If t belongs to X then no occurrence is possible, hence all k! fillings avoid the pattern. If t is not in X, every required adjacency is satisfied; exactly one row permutation has the required order, so the avoidance count is k!-1. The rectangular board supplies all corner cells. Consequently the k-1 counts determine membership of every t in X, independently of the underlying permutation. QED.

More generally, insert one or more spacers at the position gaps G between the k occupied columns on a rectangle with k rows. The count is k! when X intersects G, and k!-1 otherwise. In particular any shape-Wilf-equivalent pair with different masks is automatically a separation example, not merely a candidate for one.

## 5. What can and cannot distinguish the two equivalences

Deleting empty rows and order-compressing the remaining rows preserves all vincular occurrences, including the corner condition, because vincular adjacency concerns columns only. Consequently standard shape-Wilf equivalence is equivalent to equality on all prescribed-empty-row fillings with no empty columns.

For classical patterns, empty columns can likewise be deleted; shape-Wilf equivalence then implies filling-shape-Wilf equivalence (Baxter Corollary 1).

For two fully consecutive patterns, shape-Wilf equivalence also implies filling-shape-Wilf equivalence. To see this, fix a board and its empty rows/columns. Partition the occupied columns into maximal contiguous blocks, and fix a partition of the occupied row set among those blocks, with each part the size of its block. Any consecutive occurrence is wholly contained in one block. The board restricted to that block and its allotted rows is a Young board after order-compression of the rows; every filling of the block corresponds exactly to a standard filling of that board. The corner condition is preserved by compression. For this fixed partition, avoidance counts are products of standard avoidance counts, hence agree for the two patterns. Summing over all row partitions gives the required equality (including infeasible partitions, which contribute zero). Baxter's Lemma 1 uses the rectangular version of this argument; the arbitrary-board deduction is included here for clarity. This gives a precise remaining refinement: can different notions separate patterns with the same nontrivial, nonfull adjacency set?

## 6. Lean formalization

The exact [Lean source](../sims/BaxterSeparationAgent2.lean), Git blob b8b44422352de6b8d50cdf954bb9b56e642112f0, SHA-256 5c50a258726fcb6858e6646ebdd6a7075db6dfc8525af530afd1fdafb0f37830, was replayed locally in Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), import Std. Run `lean problems/baxter-shape-filling-separation/sims/BaxterSeparationAgent2.lean`. See [axiom audit](lean-check-agent2.txt).

The Board model is an arbitrary finite Young board with weakly decreasing heights, positive row numbers and 0 as spacer; it allows harmless degenerate boards in addition to the source boards. Valid enforces length, bounds and distinct positive entries. Standard also enforces every column and every row occupied. The occurrence predicates for all four patterns implement exactly the source order, nonempty-entry, adjacency and upper-right-corner conditions. Boolean tests are separately proved equivalent to these propositions. The all-board lemmas prove pointwise equivalence and equality of filtered lists; the fixed-empty-set witness lists have proven exhaustive coverage via a Cartesian word enumerator and are duplicate-free. The final theorems separation12 and separation combine all-board equality, exact exhaustive witness lists and unequal counts. All 14 audited declarations use only standard Lean axioms (propext, Quot.sound, and where omega uses it, Classical.choice); no sorryAx, native_decide or custom axioms. Sections 4–5 are analytic companion results, not claimed to be formalized in this file.

## 7. Priority and review

Source statement checked against the indexed original arXiv v3 text, pages 2–4 and 13, and published page 735 (access 2026-12-06). The screenshot service returned an access error for the arXiv pages; text was available. Bounded searches for the separation question and the exact pairs did not locate an explicit later solution. The proof is elementary and closely related to standard observations, including Baxter's own spacer example and known coincident ordinary permutation avoidance predicates; priority is therefore **not** certified. Earlier results that directly imply the all-board statement or give the fixed-empty-set count could settle priority adversely. This is a complete candidate answer to the literal question, not a claim of external novelty or publication. Independent A and B identities should verify source scope (including classical patterns), board corner, count, and priority, and separately classify the general obstruction and same-mask refinement.

Do not confuse the separation question with Baxter's Conjecture 3: Chen and Narayanan, *The 26 Wilf-equivalence classes of length five quasi-consecutive patterns*, [arXiv:1609.04626v3](https://arxiv.org/abs/1609.04626v3), Theorem 3.5 and Corollary 3.6 (2018), explicitly solve all four numbered Conjecture 3 cases. They are prior work, not new solutions here.
