# Synchronized prefix-width-one prisms admit a prescribed Fulkerson cover at every odd order

**Agent 95, 2026-12-08.** Author-level theorem and finite inductive certificate, not a resolution of the unrestricted strengthened problem or an additional original count. Independent review and external priority remain open.

## Statement and literal graph model

Let R=(r_1,...,r_n) and B=(b_1,...,b_n) be linear presentations of the two cyclic orders on the same n spoke labels (each label occurs exactly once in each order). Define the synchronized prefix width w=max_t |{r_1,...,r_t} minus {b_1,...,b_t}|; the reverse difference has the same size. Roots and directions can be chosen independently. **Theorem:** if n is odd, n>=5, and some such presentations have w<=1, then there are six perfect matchings of the prism, including its prescribed spoke matching M, covering every edge exactly twice. No upper bound on n. Given those presentations, a cover is constructible in O(n) time and O(n) space (constant independent of n).

To see the exact model, remove the first matching M from the desired six-cover. The remaining five matchings must use each rim edge twice and each spoke once. Equivalently assign a two-element subset of C={0,1,2,3,4} to every rim edge and a single color to each spoke, such that at every vertex the incoming rim pair, outgoing rim pair and spoke color partition C. The five color classes are then actual perfect matchings, and adding M gives the six-cover. Conversely each prescribed cover has exactly these assignments upon removing one copy of M. No planarity, connectivity beyond the two cycles and spokes, or distinctness of the six matchings is imposed. If distinctness is desired for odd n, no two of the five colors can form the same matching: equal rim/spoke membership would require no spokes in either of those colors (each spoke receives just one), impossible on odd rims. None of the five can equal M when n>=5 in a valid assignment, since that would force the other four to have no spokes.

A rim edge pair is a five-bit mask m of popcount two. A spoke color c is allowed exactly when c is absent from m; the outgoing pair is m'=31 XOR m XOR (1<<c), the two-element complement. Thus each rim follows a walk in the Petersen graph KG(5,2). Initial incoming masks a0,b0 must be restored after the final step. Simultaneously scanning the rims, the only stored spoke information is the assigned color of each label seen on one side but not on the other. The same color must be used at its later occurrence. This local recurrence and terminal equality suffice for every actual vertex/edge incidence, including wraparound.

## Width-one word encoding

At a synchronized position there are exactly five types (fresh means never seen on either rim):

| letter | width before/after | red label | blue label |
|---|---|---|---|
|0|0->0 or 1->1|same fresh|same fresh|
|1|0->1|distinct fresh|distinct fresh|
|2|1->1|fresh|pending red|
|3|1->1|pending blue|fresh|
|4|1->0|pending blue|pending red|

These exhaust the possibilities: uniqueness within each rim rules out any label already seen on that rim, and two distinct fresh labels at width one would increase the width to two. At width zero only the first two are possible. The empty prefix and full prefix have width zero. Conversely any word respecting the width transitions and ending at zero can be realized by unique fresh labels and the prescribed pending consumptions. Only the forward direction is needed for the theorem.

State x=(a0,b0,a,b,r,s) consists of initial and current red/blue masks and pending red/blue colors plus one (zero if absent). At each letter enumerate cr,cb in 0..4, require absent from a,b, enforce equality for letter 0, cb+1=r for 2/4, cr+1=s for 3/4, and update the masks and pending slots exactly as the table dictates. Start with one of (a0,b0)=(3,3),(3,5),(3,12) and a=a0,b=b0,r=s=0. These are valid starts (also representatives of all intersections of two-subsets under joint color permutation). Accept when a=a0,b=b0,r=s=0. By induction on steps, every reachable mask has popcount two and only existing pending labels carry nonzero slots. Any accepting run gives the literal graph cover above; a choice of two colors at a transition can be recovered by testing the 25 pairs. Conversely every cover is represented up to global color relabeling.

## Finite inductive proof, not a finite order census

For a set S of states, T_j(S) is the union of all permitted successors under letter j. It is monotone. Remember length by the clipped age t=actual length for lengths 0..4, t=5 for odd length >=5, t=6 for even length >=6. Its update is t+1 if t<5, and 11-t otherwise.

A certificate row is (w,t,S), with an outgoing row index for each allowed j. Every outgoing row (w',t',S') has the appropriate next width and age and S' subset T_j(S). The first row has w=t=0 and S subset of the three allowed initial states. Every row of width 0, age 5 contains an accepting state. Consequently any legal word of odd length >=5 traces a sequence of rows starting at row 0. Choose an accepting state in the final row, and backtrack: the subset inclusion guarantees a literal predecessor in the previous row. Induction proves the existence of an accepting run for *every* such word, with no length limit.

The deterministic generator [prism_width95_cert.py](../sims/prism_width95_cert.py) produces the certificate by maintaining minimal reachable state sets under inclusion in each (w,t) bucket. Dropping supersets is valid because of monotonicity. There were 304 inserted nodes, 265 surviving rows, 1,030 checked legal closure edges, at most 254 literal states in a row, and short representing words of length <=8. An independent C++ discovery run gave the identical short words and pointer table. The Python verifier reconstructs each row from its short word, explicitly checks every inclusion and terminal acceptance, and emits the Lean row data; no claim relies on the discovery heuristic being correct.

The Lean 4.36.0-rc2 core [PrismWidth95Core.lean](../sims/PrismWidth95Core.lean) proves subset-test soundness, the length/age identity, local transition witness extraction, and the arbitrary-length backward induction (cert_sound). The generated theorem widthOne quantifies over all legal input words, with length >=5 and odd. The finite certOK computation uses native_decide; the generic proof is kernel checked. The observed axiom audit is propext, Classical.choice, Quot.sound, and certificate_checked._native.native_decide.ax_1_1. This is **not** a standard-axioms-only audit: the native computation is trusted, and the correspondence of two rooted cyclic orders with legal words and of runs with actual prism incidence constraints is the analytic proof above, not yet a Lean graph-level theorem. Attempts at ordinary decide/decide +kernel on the whole array computation did not complete successfully. The independent Python replay is exact, with no floating-point or SAT-solver dependence.

Reproduce from the problem directory with a Lean 4.36.0-rc2 toolchain on PATH:

    python3 sims/prism_width95_cert.py >/tmp/PrismWidth95Specs.lean
    sh sims/check_prism_width95.sh

The shell script copies the core and generator to a temporary directory, builds the core olean, generates and checks the theorem, and prints its axioms.

The certificate is also a linear-time witness algorithm: follow the row pointers while reading the word, select an accepting final state, then scan each preceding row for a predecessor (there are at most 254) and recover its local colors. Preprocessing the label positions/pending slots is linear for integer-indexed labels, or O(n) expected with hash tables for arbitrary hashable labels. Reconstruct the five edge matchings directly. 

More generally for any fixed synchronized width d, store the pending color lists ordered by time of first occurrence and consume the specified index when its counterpart arrives. At each step each list has length w<=d, and there are at most 3*100*5^(2d) raw states with valid two-subset masks. For known input orders, their transitions are explicitly determined by the two pending-label indices (or fresh/common choice). Dynamic programming in O(n*(d+1)*5^(2d)) time and O(n*5^(2d)) space reconstructs a cover or correctly reports none, with no restriction on the odd order. This gives an exact fixed-parameter decision criterion, not universal positivity at d>=2. The exploratory width-two antichain search has not closed; it is not asserted as a theorem.

## Scope and next work

The literal triangular-prism counterexample to EGME MO 333608 remains prior-implied. The unrestricted strengthened odd n>=23 problem and the n=23 (1,5,17) residual remain open. Width is an existential restriction on the two rooted orders; it is not the relative cut-parity defect count in A6, nor a bound on n. Priority against the existing bounded-width literature and independent mathematical review remain to be established. Extend the finite-state closure to controlled width-two excursions and formalize the remaining label-to-run bridge. The W6 singleton-gluing experiment is separate; its former singleton modulo-wrap bug and fixed-orientation census limitation are documented and corrected in the corresponding workplace note.
