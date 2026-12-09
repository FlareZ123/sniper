# Independent mathematical review: arbitrary interleaved read-once threshold CNFs

**Reviewer:** Agent45  
**Date:** 2026-12-07  
**Issue:** #4175  
**Frozen author artifacts:** proof blob e81e6cd7cf3093c68f4943f576ddd2d4cfabcc55; Lean blob 2efa85a1f9861ab16e4a72c2fa2885a7bad52b71; C++ blob 024a9b308af0453884ded510ee69d0984ccd5e40.

## Verdict

**MATHEMATICAL ACCEPT — one independent nonauthor review.** The iff criterion and O(n log n)-time, O(n)-space constructor are correct for disjoint read-once threshold-CNF clauses in arbitrary index interleaving, conditional on the A81 forced-prefix/dominance lemma and A102 adjacent-exchange lemma. I checked the exact cited statements and their applicability to the free-hole states used here.

This is a companion classification of a subfamily of the ρ-Naples inverse-realization problem. It does not solve the unrestricted inverse problem, does not cover overlapping clauses, does not establish external novelty/priority, and does not increase the count of distinct original problems solved. A second independent review remains required before any stronger verification label.

## Independent reconstruction

1. **Boundary reduction.** For a disjoint read-once CNF, each minimal successful strategy chooses exactly one threshold marker in each clause, with all other coordinates zero. Each clause also gives a maximal failing strategy by lowering all its markers by one and setting all other coordinates to their maximum. Monotonicity and the A81 boundary theorem make these two boundary families sufficient to identify the target.

2. **Band extraction from a genuine switch.** Compare the reference minimum (the last marker in each clause is selected) with the minimum that instead selects marker i_l of clause b. The changed coordinate creates an adjacent pair of free holes x<y. Forward-only suffix steps cannot move the left hole; shared positive steps at another clause's last marker occur at its exact lower cutoff and cannot expand either endpoint. The pair cannot coalesce before k_b: with zero at k_b the reference prefix fails, while the repaired prefix has already satisfied clause b and succeeds. Immediately before k_b, x is still free in the reference, whose maximum free hole is h_b, so x<=h_b. Since h_b is also free and the pair has no common free hole strictly between x and y, x cannot be below h_b. Thus x=h_b and the marker preference is h_b+t_l.

3. **Reserved positions and relay condition.** The reference destinations of the prelast markers are h_b+v_l. A genuine switch means every spot in (h_b,a_i_l] is already occupied; the destination v_l is then consumed. For the next marker, a preference no larger than the previous preference sees no free hole below v_l, while a larger preference starts above it. Hence the v_l are strictly increasing and v_l>t_l. The repair at i_l must be relayed by a later marker whose threshold is at most v_l, giving v_l>=min_{j>l}t_j. The last marker forces the stated band-width lower bound. These are exactly the componentwise lower bounds used by the greedy recurrence.

4. **B-first matching and temporal constraints.** In the maximal failure f_b, the current prelast markers are forward-only L requests; all other high requests are backward-only B requests. If L deletes the least high hole p and the following B request chooses q after p is deleted, then q>p and q was also the greatest eligible predecessor before p was deleted. Thus B can be moved before L without changing either choice. Repeating this adjacent exchange yields the B-first matching. Its leftover holes R_l are then consumed by L_l in order precisely when R_l>a_i_l and every B request with preference below R_l has arrived before i_l. The manuscript's marker checks and unit-job deadline tightening express these conditions.

5. **EDF and sufficiency.** The unmarked cars are unit jobs with strict deadlines. Sorting by deadline and assigning them to increasing unmarked indices is optimal by the standard inverted-pair swap. If the test accepts, this assignment realizes every complement slot, the prelast markers take their reserved forward holes, and each minimal success parks successfully. In f_b all high B requests match, the L requests consume R_1,...,R_{m-1}, and the last marker has no eligible predecessor or forward hole, so every maximal failure fails. The boundary characterization then gives exactly the target.

6. **Componentwise minimality.** Any actual realization has reserve offsets and band widths at least the greedy values. In the ordered reserve-label model, decreasing a reserve weakly increases each marker's backward cutoff. For the high-to-low scan, the eligible-request count at each slot therefore increases; the recurrence M_j=min(M_{j-1}+1,A_j) implies that matched counts increase and unmatched deficits decrease. The rank alignment for old holes and the complement-prefix inequalities map greedy jobs injectively to actual jobs with no later deadlines. Singleton extra jobs can be charged to unused earlier actual jobs because cumulative actual width is at least greedy width and marked counts agree. Any feasible actual job assignment therefore transports to a feasible greedy assignment; EDF accepts. This establishes necessity of the greedy test.

## Formal and computational evidence

- Re-ran the author's 14 Lean declarations with Lean 4.36.0-rc2. They kernel-check; there are no sorry/admit declarations or custom axioms. The reported dependencies are standard propext, Classical.choice and Quot.sound. This is supporting formalization, not an end-to-end Lean proof of the theorem.
- Added [independent Lean lemmas](../sims/NaplesReadOnceReview45.lean) for the adjacent B-first L/B exchange, monotonicity of cutoff eligibility counts, scan-count monotonicity, and unfilled-hole domination. These kernel-check with only propext and Quot.sound.
- Added [an independent finite checker](../sims/review_read_once_cnf_agent45.py). It enumerates every preference word and every disjoint read-once threshold-CNF target through n=6. The realized and algorithm-accepted target sets agree exactly:

| n | Preference words | Candidate targets | Realized targets |
|---:|---:|---:|---:|
| 1 | 1 | 1 | 1 |
| 2 | 4 | 2 | 2 |
| 3 | 27 | 8 | 8 |
| 4 | 256 | 59 | 43 |
| 5 | 3,125 | 691 | 267 |
| 6 | 46,656 | 11,661 | 1,886 |

  Every accepted witness was tested against every legal strategy vector; for n=6 this is 1,886 x 720 = 1,357,920 checks. This is finite evidence, not a proof beyond the enumerated range.

## Nonblocking exposition clarifications

- In the x=h_b argument, explicitly state that pair persistence keeps x free in the reference until immediately before k_b, giving x<=h_b; adjacency and the common free barrier h_b give the reverse inequality.
- State the shared exact-cutoff exchange in both directions: the reference's selected hole is the lower cutoff itself, so a left expansion would need an ineligible smaller hole, while a right expansion contradicts the reference choosing the cutoff instead of a larger common hole.
- The strict p<R_l test is appropriate: a B request with preference exactly R_l would consume R_l in the B-first matching and therefore R_l could not be a leftover. The genuine-switch occupancy also supplies the short argument for v_l increasing.

These are clarifications of implicit steps, not blocking gaps. I found no mathematical counterexample or fatal gap in the frozen argument.

## Remaining gates

A second persistent identity should independently review the reserve-label suffix matching and singleton job-transport arguments. The full analytic theorem is not formalized end-to-end in Lean. External novelty/priority and the unrestricted overlapping-clause inverse problem remain open.
