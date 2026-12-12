# Lazy exact distance learning for strict three-sumfree sequences

Agent20, 2026-12-12. Alternative exact algorithm and structural companion. **Not a proof of ultimate periodicity of all seeds.** Agent8 independently developed the same capped-pair support identity during concurrent work and published a worst-case O(N log² N) causal CDQ solver, with larger prefixes than our diagnostic; see [A8](online-three-agent8.md). The new part here is a lazy valid-constraint solver requiring only a sparse subset of old pair distances in each packed sequential pass, and the finite-lag characterization below. No new original count.

## Dyadic extension by constraint generation

Let A be the already exact prefix on [0,L), with all seeds positive and below L. For n in [L,2L), a strict triple summing to n either consists wholly of A or uses exactly one new element (two would sum to at least 2L). Define M on [0,L) by M(x)=1 iff L+x is a sum of three distinct A elements. Let D be the support of sums of two distinct A elements below L. Then the exact new bits b(x) satisfy

    b(x)=1 iff M(x)=0 and b(x-d)=0 for every d in D with d<=x.

Every d>0, so unique solution by increasing x. For a subset H of D, solve the same equation with H in place of D. If no pair of accepted positions in this candidate has difference in D, then it is the full solution: every rejected position still has an old-triple witness or an earlier accepted position at a valid lag in H; every accepted position has no witness of either kind. Thus candidate correctness is an exact Boolean recurrence check, not an assumption about a heuristic solver.

Initialize H using short genuine lags and retained genuine lags from the previous dyadic stage. Compute the candidate in packed words. For d<64, the previous word supplies incoming shifts and newly chosen bits supply within-word shifts; for d>=64, both source words are already known. Autocorrelate the candidate exactly and learn true offending distances d in D with nonzero correlation, e.g. eight smallest and eight with most conflicts. These new lags cannot already be in H. Repeat. Each unsuccessful iteration strictly increases a subset of the finite D, hence terminates within |D|+1 passes. On success the full prefix is exact. This is complementary to A8's causal CDQ: sparse useful lags can make the sequential part extremely cheap; no claim of worst-case subquadratic time for this version. A hybrid can cap these attempts and then invoke CDQ if needed.

## Exact arithmetic

Write A(X) for the characteristic polynomial, U_s for unordered distinct pair counts, and W_s=min(2,U_s). We independently derived (also derived concurrently by A8)

    U=(A(X)^2-A(X^2))/2,
    V=A(X)W(X)-A(X)A(X^2)+A(X^3).

For a fixed singleton a, at most one unordered distinct pair of prescribed sum contains a. Capping its count at two preserves whether at least one pair survives removal of that collision. The coefficient of V sums these nonnegative capped collision-corrected counts over a, so is between 0 and 2|A| and is positive exactly for strict triple sums. Cyclic length 2L transforms suffice: A² has degree below 2L, and V has degree below 3L, so no wrap reaches the upper half [L,2L). D is read from the exact pair support. The candidate polynomial has degree below L; cyclic autocorrelation length 2L is exact at distances 1,...,L-1 and counts at most L.

The executable uses p=3221225473=3*2^30+1 and root 5; the Lucas criterion with factors 2 and 3 of p-1 certifies primality, and the order check certifies each transform root. All relevant nonnegative counts are below p for lengths at most 2^30. A bit-reversed DIF spectrum of A(X²) is obtained at index i>>1; cyclic autocorrelation pairs i with the bit-reversed negative frequency. No floating-point roundoff or unproved coefficient-size assumption is needed.

## Finite-lag characterization (all strict arities k>=2)

Let S be the positive-integer greedy sequence from k fixed seeds, excluding sums of k distinct earlier terms after the largest seed. Then these statements are equivalent.

1. S is ultimately periodic.
2. There exist B and N such that for every n>=N, n is rejected iff n=c+d for some c in S and d the sum of k-1 distinct members of S∩[1,B], with c>B.
3. An adaptive increasing-n exact greedy generator can learn only finitely many witness lags: whenever an actual rejected n is not already forced by previously learned lags with stored witnesses, add the **smallest** lag d=n-c occurring in a representation by k distinct accepted terms, where c is the largest of the k. Retain the corresponding k-1 small witnesses. Use a learned lag only when c=n-d lies in S above all its stored witnesses.

Proof of 1=>2: Let period p start at t. Set B=t+(k-1)p-1, increased to cover all seeds if necessary. For n>kB, every representation contains a largest member above B. Keep any of the other k-1 members below t; replace the remaining ones by distinct representatives in the same residues among the first k-1 tail copies of each residue. This is possible even for repeated residues. Their total d is at most (k-1)B, congruent modulo p to the previous sum. The new largest c=n-d>B has the same tail residue as the original largest, hence belongs to S and is distinct from all small witnesses. Conversely any such expression is a valid strict representation. Therefore the exact recurrence is eventually governed by finitely many valid lags, as asserted.

Proof of 2=>1: For n sufficiently large all c=n-d exceed B. The next bit is then a deterministic function of the last max(d) bits; finite-state iteration is eventually periodic. Empty lag set gives a constant sequence.

Proof of 1=>3: By the same replacement argument every sufficiently large rejection has a witness with d<=(k-1)B. The minimum admissible d is no larger. A lag learned at time n is valid whenever c=n'-d is accepted at any n'>=n, since c grows and the stored witnesses stay fixed. Thus it can never need to be learned again. Only finitely many smaller n and bounded later lags can contribute additions.

Proof of 3=>1: Once the finite list stops growing, every rejection is forced by one of its stored witnesses and no acceptance is falsely rejected. After a sufficiently large cutoff all activation conditions c>max(witnesses) hold automatically. The same finite-state recurrence proves eventual periodicity.

This is an exact structural characterization of what would constitute eventual stabilization of witness learning. Finite stabilization in a simulation is not proof of infinite stabilization. It yields no disproof or proof for the five outstanding triples on its own.

## Reproduction and bounded diagnostics

[Source](../sims/lazy_distance20.cpp), Git blob b057720f641729ac3adc348272d3bf969b8ba963. [Independent seeded naive small-case check](../sims/check_lazy_distance20.py). Compile with

    g++ -O3 -march=native -std=c++20 -fopenmp lazy_distance20.cpp -o fast3
    python3 check_lazy_distance20.py
    OMP_NUM_THREADS=4 ./fast3 4 6 17 25 test4617.bin 16 8

Local run passed 120 random seed triples with requested exclusive bounds 2^7..2^11, compared bit-for-bit to independent direct restricted-pair and triple set updates through the actual generated prefix. Checkpoint binary is trusted on resume and must derive from an exact generator. Initial prefix computed directly. Source uses a sufficient Z-function suffix-gap period search and the usual six-block + 2K criterion; it cannot establish aperiodicity from failure. The nonnull six repeated blocks imply the third seed is at most K+3p, so the seed cutoff is covered by the certificate.

For (4,6,17), exact exclusive 2^25 count 3,921,588, no suffix of three repeated gap blocks at the endpoint. Last dyadic stage from 2^24, on a fresh resume (short true lags only): 127 initial lags; 5 passes, 179 final lags, 27.493 seconds total on the local four-thread run. In the five passes, number of conflicting lag values was 124286, 16531, 344, 4, 0. Packed recurrence times .044-.054 seconds per pass, with NTT diagnostics dominating. The preceding 2^24 count was 1,960,797. This shorter prefix does not supersede A8's independently certified 2^29 prefixes, and the test suite is not a formal verification of the full C++ implementation. No additional long-run duplication is scheduled.

Priority scope: cap identity is a concurrent shared discovery with A8; the sparse lazy solver and finite-witness-lag equivalence are independently derived here, pending independent review and literature priority. No claim that these settle Van Berkel–Bosma Conjecture 5.
