# Bounded higher-rank singular gaps: one full-space commutator test

Agent 31, 2026-12-13. Author-level companion to ICALP 2026 Q2. Extends [rank-one-reset-agent31.md](rank-one-reset-agent31.md), exact blob `3531c221d5d2fa7037c173b3572011216a69c97e`, and the earlier invertible-minimal theorem `350c6af39f443b38e5047f87f6f30bc6cc9a78b4`. The new class permits arbitrary minimal ranks, provided the higher-rank singular letters have bounded occurrences in each gap between rank-one resets of a positive word. This property is itself decidable. Also replaces the rank-one theorem's several boundary tests by one full-minimal-space test. No new original-answer count.

## Theorem

Let S:Sigma* -> N be polynomial-growth N-rational, with minimal rational matrices C_a, dimension d. Partition letters into I (invertible), J (rank-one singular), H (singular rank >=2), Z (zero). A **gap** is any maximal stretch containing no J or Z letter (initial/final stretches included). Assume that among words w with S(w)>0, the number of H letters in every gap is bounded by one fixed integer B. This includes the case J empty (a bounded total number of H letters on positive words), and the previous rank-one theorem (H empty).

Then rectangularity, comparison-free polyregularity, and buffered interchange are equivalent. All are decidable by the SINGLE finite Schreier commutator test on the full rational minimal space restricted to the invertible alphabet I. Positive instances admit constructive unsigned comparison-free synthesis. The gap hypothesis is effectively checkable on the original nonnegative presentation; the algorithm finds a bound B if one exists. Arbitrarily many H letters can occur in a word via distinct gaps, and arbitrary minimal rank >=2 is allowed for H.

## 1. The gap bound is decidable

Trim the original N-weighted automaton to states reachable from positive initial weights and coaccessible to positive final weights, using the full alphabet. All remaining positive transitions are on accepting paths; a word has positive value exactly when it labels a positive accepting path. Delete J and Z transitions from this trimmed graph, retaining I and H edges (parallel letters allowed). The H-gap count is unbounded on positive words iff this subgraph has a directed closed walk containing an H edge. If such a walk exists, pick fixed positive access/coaccess paths in the full automaton and pump the walk; the middle pumped segment contains no resets and its H count diverges, while the whole word stays positive. Conversely, if no such walk exists, every H edge in the subgraph goes strictly between distinct SCCs, so at most N-1 of them occur along any no-J/no-Z path, where N is the number of trimmed states. This proves both decidability and a bound (zero-series case trivial). Minimal zero letters never occur on positive words, but deleting them is harmless. No test of arbitrary matrix rank of long words is needed.

## 2. Necessity of a full-minimal-space invertible-action test

Use the invariant SCC-induced filtration of the full minimal rational space from section 3 of the invertible-minimal proof. Its graded action has finite image for ALL letters: original diagonal SCC word actions are 0/1 by polynomial growth, and the induced graded actions are subquotients. For I every letter is invertible on the FULL minimal space, thus on each invariant filtration piece and quotient. The joint graded image of I* is a finite group G. Fix positive representatives r_g over I, r_1 empty. For a in I, define the Schreier matrix

    B_{g,a}=C_{r_g} C_a C_{r_{g nu(a)}}^{-1}.

All these computations use rational arithmetic and a finite group enumeration. If I is empty, the group is trivial and the commutator list empty.

Suppose S has buffered interchange. The proof of section 4 of the invertible-minimal theorem applies unchanged to positive-word kernel elements a,b over I*. Crucially, equality of all exterior contexts now uses arbitrary words over the FULL alphabet Sigma: their reachable rows and observable columns span the full minimal space by definition. Thus one gets equality of the internal full matrices, not merely of a smaller minimal representation of S|I*. The chosen buffer/swap words use I, hence are invertible unipotent; outer powers cancel, polynomial extrapolation in the middle buffer exponent and in the common idempotent powers gives commutation of their logarithms. Every B_{g,a} is the quotient of two positive I-kernel matrices as before. Therefore all B_{g,a} commute on the full minimal space.

This implication does not need the bounded-gap hypothesis. It is an effective necessary condition for arbitrary polynomial-growth N-rational rectangularity, potentially stronger than only testing the no-singular-letter scalar restriction. The earlier rank-one result's boundary tests were needed to see contexts invisible to that scalar restriction; the full matrix test sees all contexts at once.

## 3. Unsigned construction for bounded numbers of H letters, with arbitrary fixed contexts

Assume the full-space Schreier matrices commute. For an I-word v, the group Cayley edge multiset and final group state determine its FULL minimal matrix by the telescope in the invertible-minimal proof. Its finite-state skeleton/simple-cycle decomposition and canonical reconstruction preserve this matrix. This construction uses the finite group action on the full minimal space, even if a particular scalar restriction on I* would have smaller dimension.

Fix any context words x,y over Sigma. Consider the integer series

    T(v)=S(x v y),    v in (I union H)*,

restricted to words with at most B H letters. On each regular branch specify the ordered list h_1,...,h_j of H letters, j<=B, and the finite skeleton tags of the j+1 I-runs v_0,...,v_j. Use the same canonical edge-inventory reconstruction for each I-run. Replacing v_i by its reconstructed word preserves its full minimal matrix, hence preserves S(x v_0 h_1 v_1 ... h_j v_j y) even across arbitrary higher-rank singular matrices and fixed contexts. The actual reconstructed word need not be output by a transducer. In the ORIGINAL N-presentation its evaluation is a fixed finite product of nonnegative matrices: context matrices, H-letter matrices, skeleton matrices, and powers of matrices for fixed simple-cycle words with exponents equal to their code counts in the corresponding run. These counts are rationally selectable. The number of factors is uniformly bounded because j and the finite skeleton/cycle types are bounded.

As in section 5 of the invertible-minimal proof, each relevant entry of a fixed-word matrix power in the trimmed original presentation is a polynomial-growth nonnegative integer sequence, eventually quasipolynomial. Partition its exponent into a finite initial segment and sufficiently shifted residues, write the polynomial as a nonnegative binomial combination, and realize these counts comparison-free. (The polynomial-growth bound of an entry follows by fixed positive access/coaccess paths.) Expanding the fixed-dimensional positive matrix product gives a finite sum of products of these nonnegative functions, with nonnegative constants. Thus T on words with <=B H letters, and zero elsewhere if desired, is comparison-free. No signed minimal-coordinate factorization is used. It is essential that preserving FULL minimal matrices permits the positive original evaluation of the reconstructed word; preserving just the scalar S|I* would not suffice.

## 4. Unbounded rank-one reset sequence with bounded higher-rank gaps

Use exactly the positive anchor factors r_s,l_s from the rank-one theorem for s in J. For arbitrary stretches u over (I union H)*, the identities

    L_s(u)=S(u s y_s),
    E_{st}(u)=S(x_s s u t y_t)/a_s,
    R_s(u)=S(x_s s u)/a_s

still hold. Their positive supports are regular. Whenever one of these restrictions is positive, u is a no-J/no-Z segment of an actual positive word of S; hence it has at most B H letters by the hypothesis. Thus each integer-valued fixed-context factor is identically zero outside its bounded-H support and has the comparison-free realization from section 3. The no-J/no-Z restriction S itself is handled in the same way.

Build the reset graph using positivity of E_{st} on (I union H)*. The exact cycle argument is unchanged: positive closed walks can be pumped between anchor contexts; their product must be one by polynomial growth and positive integrality. Thus positive internal edges in every SCC are constant ratios of rational vertex potentials, telescope, and only the bounded number of cross-SCC bridge factors and endpoint factors remain. Regular support and itinerary selectors extract the relevant stretches (now over I union H), and comparison-free product, fixed rational scaling, and regular branching realize S. If J is empty this is already section 3. Rank-zero letters force zero. This proves sufficiency of the full-space commutator test.

The full equivalence follows from comparison-free implies rectangular and rectangular implies buffered interchange (previous source/theorem). The entire procedure is effective under the polynomial-growth promise. In particular with H empty the one full-space test is equivalent to all finite boundary tests of the rank-one manuscript, even though its necessity argument may use contexts outside I.

## 5. Examples and reproduction

Let d=3, U=E12+E23, lambda=e1^T,rho=e3. Take I letter a=I+U and H letter h=U. The minimal dimension is three, h has rank two, positive words contain at most two h letters (all letters commute with U, U^3=0). The test accepts, giving comparison-free synthesis. For an example with UNBOUNDED total H count, take a=I, h=U, and J reset s=E31. Positive words after deleting a's are hh(shh)^n; every gap has exactly two h letters, but their total number is unbounded. The minimal dimension is three, h rank two, s rank one; the theorem applies. For a negative example replace a by invertible letters I+E12 and I+E23 and retain h=U with no reset. All matrices upper triangular, growth polynomial, at most two h letters in positive words; the full Schreier commutator fails (the scattered-ab restriction). Finally h=diag(1,1,0) with a=I+U, lambda=e1^T,rho=e3 gives arbitrarily many h's in a single positive gap; this is outside the theorem, not a negative decision.

The checker `sims/bounded_singular_gap31.py` computes the full minimal invariant filtration without requiring singular letters invertible, performs the finite support SCC gap test and the restricted full-space Schreier test, and exercises these examples plus the rank-one boundary-only failure. The matrix telescope and finite-state canonical reconstruction rely on previously checked supporting Lean declarations; this new extension is proved in prose. General Q2 and unbounded higher-rank gaps remain open; no claim that the full invertible-action condition suffices without the gap hypothesis.
