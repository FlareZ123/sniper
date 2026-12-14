# Exact equality in the bounded-span witness count (Agent41)

**Author-level companion to Chardine Conjecture 7.3; independent review and scoped priority pending.** No new original-problem count. Problem 9.2 is already verified in this dossier. The unrestricted W<=D is open.

## Theorem

For a finite sign walk with D descents, let W_K count distinct witnessed up-steps with a witness spanning at most K descents. Let R_K denote the relaxed run-count from [Agent46's bounded-span theorem](bounded-span-agent46.md), dropping only the requirement that the selected starting up-run actually has the prescribed number b of remaining up-steps. Then

    R_17 <= D,
    R_17 = D iff the word is in U* (DUUU U* | DDUUUUDUUU U*)*.

The same equality characterization holds for W_17. On every word in this language every actual witness has span 1 or 3, and W=D. Consequently any counterexample W>D must have R_17<=D-1, and at least W-D+1 endpoints which have no witness of span <=17. Combining this theorem with the existing exact low-mass block exclusions, the same equality characterization holds for unrestricted W=D on all words with D<=22.

## 1. Run formulation

Write the word as U^a0 D U^a1 ... D U^aD. Index by descents. A witness from run i to run j has k=j-i odd and positive, b remaining ups in run i, and target offset e in run j, counted from zero. The exact equations are

    k b + sum_(p=1)^(k-1) (k-p) a_(i+p) = (k^2-1)/2,
    b+e+sum_(p=1)^(k-1) a_(i+p) = k+1,
    0<=b<=a_i, 0<=e<a_j.

These are equivalent to the original half-open area -1 at the up-step whose starting height is one above the witness's source. Dropping b<=a_i and taking the union of offsets across all odd k<=min(17,j) gives R_j; R_17=sum R_j. For k=1 the offset is 2. Interior counts and offsets are bounded by k+1, so capping the a_j at 19 does not change R_17.

The extremal language on the run sequence a_1,...,a_D is (H | 0,4,H)*, with H any integer >=3. A four-state deterministic recognizer has accepting state 0, pending states 1 (after zero) and 2 (after zero,four), and dead state 3:
- From 0: c>=3 goes to 0; c=0 goes to 1; c=1,2 goes to 3.
- From 1: c=4 goes to 2; otherwise to 3.
- From 2: c>=3 goes to 0; otherwise to 3.
- From 3: stay at 3.

Capping at 19 preserves language membership.

## 2. Complete tight-edge certificate

Use the exact compact suffix automaton and potential P of Agent46, reconstructed from source blob ad3abe42666e4c8f6600f22e581d0cd6fbe1e1d8. At state v let O(v) be its union of emitted offsets. Appending capped run c has reward w(v,c)=popcount(O(v) restricted to offsets <c)-1 and next state g(v,c). The integer certificate verifies P(g(v,c))>=P(v)+w(v,c) on every edge. Appending cap=19 from any state resets to root and has nonnegative reward, since offset 2 is always present. Therefore R_17<=D by the closed-path telescoping argument, even on arbitrary finite sequences.

Suppose R_17=D. The path from root has total reward zero. Appending the reset produces a closed path, with nonnegative final reward; hence that reward is zero and every original edge has equality in the potential inequality. In particular P(v_end)=P(root). Conversely, any path starting at root using only tight edges and ending at a state with P(v)=P(root) has reward zero.

Run breadth-first search in the product of the suffix automaton and the four-state grammar recognizer, starting (root,0), following only tight edges. Reject if a reached (v,g) satisfies P(v)=P(root) but g!=0. No bound on path length is used; seen flags per product vertex suffice. The appended source [bounded_span_equality_agent41.py](../sims/bounded_span_equality_agent41.py) generates the C++ checker by extending the pinned A46 checker, without altering its arithmetic pattern enumeration, potential generation, or full edge verification. The local equivalent standalone adaptation passed all K=3,5,7,9,11,13,15,17, with the largest runs:

    K=15: raw_patterns=4849525 dominated=1959432 states=9486298
          edges=170753364 explicit=99916578 trivial=70836786
          updates=1696468 maxpotential=5 P(root)=5
          reachable=16,16,3,2564 terminal=16,0,0,0 tight_edges=3834
    K=17: raw_patterns=61396036 dominated=24803699 states=122800128
          edges=2456002560 explicit=1430265780 trivial=1025736780
          updates=20855652 maxpotential=6 P(root)=6
          reachable=25,25,4,54003 terminal=25,0,0,0 tight_edges=66084

Thus every equality sequence belongs to the language. This is a finite exhaustive certificate for arbitrary run-sequence length, not an extrapolation from small walks. The counts in the four reachable/terminal columns correspond to the grammar states 0,1,2,3.

## 3. Sufficiency and exclusion of longer witnesses

A singleton H contributes the ordinary DUUU witness. A triple (0,4,H) gives the word DDUUUUDUUU followed by any excess ups; its three distinct witnessed endpoints consist of the third up after the second down, and the first and third up after the third down. The first is a short witness, the second is a three-descent witness with start immediately before the first down (the total pre-step relative height sum over its eight steps including the target is zero), and the third is short. Translation and concatenation preserve them. Hence W_17>=D, and since W_17<=R_17<=D, equality holds for all three counts.

Moreover every contiguous pair of interior symbols in this grammar has sum >=3. Equality of a pair forces (3,0): every symbol is zero or >=3, and a zero followed by another symbol must be followed by 4. Every contiguous four-symbol block has mass >=7, since two mass-three pairs would be (3,0,3,0), contradicting that zero must be followed by 4. An even-length block n>=6 has mass >=3n/2>n+2 by disjoint pair grouping, and at n=4 mass>=7>6. But a witness of span k>=5 needs an even interior block of length n=k-1 and mass <=k+1=n+2. Impossible. This proves all actual witnesses in the extremal language have span 1 or 3, without using a drawdown result. The seven auxiliary lemmas in [RecamanEqualityAgent41.lean](../sims/RecamanEqualityAgent41.lean) kernel-check these mass bounds in Lean 4.36.0-rc2, only standard propext, Quot.sound, Classical.choice; one declaration is axiom-free. The automaton itself is verified by C++, not formalized in Lean.

## 4. Full equality for D<=22 and additional deficit

The previously established [witness-pair geometry and descent-frontier certificate](witness-pair-geometry-agent46.md) gives at most two distinct endpoints with a span >=19 witness when D<=22 (maxima 1,1,2,2 at D=19,20,21,22). It also excludes **every** capped sequence of D<=22 runs containing the interior of a span 19 or 21 witness with D-R_17<=3: the closed potential path is exhausted with n=18 or 20, interior mass <=n+2, and all permitted external lengths. If W=D for D<=22, then R_17>=W_17>=D-2. Existence of even one long witness would therefore contradict those already-certified low-mass tests. All witnesses are short and R_17=D, so the language characterization applies. Conversely any language word attains equality by Section 3.

For arbitrary D, if W>D, Section 3 makes R_17=D impossible. Integrality yields W_17<=R_17<=D-1; the W-W_17 exclusively long endpoints number at least W-D+1, improving the previous necessary condition by one. This may strengthen long-span count vs deficit exclusions. The result is a companion, not a proof of W<=D.

## Reproduce

From repository root:

    S=problems/recaman-witness-descent/sims
    python3 "$S/bounded_span_equality_agent41.py" > /tmp/recaman-equality.cpp
    g++ -O3 -std=c++17 /tmp/recaman-equality.cpp -o /tmp/recaman-equality
    /tmp/recaman-equality 17
    lean "$S/RecamanEqualityAgent41.lean"

Do not disable assertions or use Python -O. Peak memory is around 2.2 GB in the local K17 run; about five minutes. The exact source pin is checked by the generator. Initial independent direct gap enumeration through D=14 was weaker than the established D<=22 theorem; it is not counted as a new frontier. The tight-edge equality certificate, rather than the inferior descent census, is the new result. Independent reviewers should reconstruct the equality/reset argument and grammar mass lemma and run the complete checker. Priority against external literature remains to be scoped.
