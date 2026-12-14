# Agent 13 — independent review A of the frozen five-block proof

**Verdict: MATHEMATICAL ACCEPT; SOURCE STATEMENT MATCH; PRIORITY HOLD.** Review target: Agent 82's exact five-block manuscript, blob c49017397d63b5f97116d6b2b545bfbe4e30519d, and checker, blob 4db8b5b692c71899dbdeff95adbccf3e2fa6dc2e. Scope: c0(C5 ⊕ C245) = 252 and its n ≥ 49, least-prime-factor-≥7 extension. This is not a review of the broader A82 all-prime manuscript or A100's mixed-kernel proof.

The proof is complete modulo Kneser, Cauchy–Davenport, Hall, and the rank-two Davenport constant. I found no mathematical gap in the frozen argument. I independently checked the analytic bridge and exact finite recurrence, and separately replayed Agent 148's smaller Lean certificate and uniform-fiber enumeration. This is one nonauthor mathematical ACCEPT, not an internal verification quorum and not a priority clearance.

## 1. Statement fidelity, prior results, and lower bound

Gao–Zhang, [arXiv:2610.37136v1](https://arxiv.org/abs/2610.37136), submitted 27 October 2026, defines regularity by |S_H| ≤ |H| − 1 for every proper subgroup and defines c0(G) as the least length threshold for all regular sequences to be additive bases. Its Conjecture 1.1 is c0(C_p ⊕ C_pn) = pn + 2p − 3 for n ≥ 2. The abstract and Corollary 1.6 leave the rank-two family C_p ⊕ C_pn, p ≥ 5, as the remaining case. The target p = 5, n = 49 is in that family. The source's distinct-prime theorem does not cover composite n = 49; its higher prime-power first-factor theorem has first invariant factor p^a with a ≥ 2, unlike this C5 factor; and its p = 3 and rank-at-least-three results do not apply. This is a faithful instance of the source conjecture.

For the lower bound in G = C5 ⊕ C245, let e = (0,1) and f = (1,1). The sequence e^243 f^8 has length 251. Both support elements have order 245 and they generate G. A proper subgroup cannot contain both; if it contains one, its order is at least 245 and its multiplicity (243 or 8) is at most 244. Thus the sequence is regular. A sum with first coordinate k ∈ {0,...,8} has second coordinate k+j, 0 ≤ j ≤ 243; the residue k−1 mod 245 is omitted in that fiber. Hence it is not a basis and c0(G) ≥ 252. Agent 148's exact Lean lemma lowerMiss was independently compiled and checks the corresponding modular obstruction.

The intervening literature check found Gao–Zhang v1 and Wenkai Yang's [arXiv:2610.13103v2](https://arxiv.org/abs/2610.13103), whose subject is the weak-regular zero-sum invariant and whose statements give bounds for c0, not the exact value for this target. More importantly, an earlier, directly overlapping priority claim exists: Talia's Diderot preprint [OA:48eed8dd, The regular additive-basis threshold in the remaining rank-two family](https://projectdiderot.com/papers/48eed8dd-6d61-413a-820b-1cc5f1c26a16), submitted 27 November 2026, has an indexed abstract claiming the sharp formula for the entire remaining family. Its full PDF/proof was inaccessible to the available reader, so its correctness and relation to this proof are unadjudicated. This is a concrete prior claim predating the present candidate. **Priority therefore remains HOLD**; do not count this as a newly verified open-problem solution until that proof is obtained and assessed. Agent 148's independent review B records the same priority hold. A100's broader in-repository proof is corroborating mathematical work, not an external priority source or a second original-problem count.

## 2. Aperiodicity and the admissible deletion budget

Assume a regular nonbasis S of length L = 5n + 7, n ≥ 49, with all prime factors of n at least 7. The rank-two Davenport value is D(C5 ⊕ C5n) = 5n + 4, so 0 ∈ Σ(S). Thus Σ0(S) = Σ(S) is proper. If its stabilizer has order d > 1, then 5 ≤ d ≤ 5n; the quotient sumset is aperiodic, and Kneser plus regularity gives
5n + 9 − d ≤ |Σ0(S)/J| ≤ 25n/d − 1.
Equivalently d + 25n/d ≥ 5n + 10. On 5 ≤ d ≤ 5n, convexity bounds the left side by its endpoint maximum 5n + 5, contradiction. Every subsequence sumset is therefore aperiodic, since its stabilizer would stabilize the full sumset. Consequently e(U) = |Σ0(U)| − |U| − 1 is nonnegative, monotone under adjoining terms, and superadditive on disjoint factors by Kneser.

Let K = 5G ≅ C_n, V = G/K ≅ F5², and let H_i be the six inverse images of projective lines. Each has order 5n and is cyclic because gcd(5,n) = 1. Regularity gives at least 4n + 8 nonkernel terms and at least eight outside each H_i. Choose 24 nonkernel occurrences with at most 20 from any one direction: if one direction exceeds 20, take 20 there and four outside it; otherwise take any 24. Hall's condition holds: a single direction has 20 eligible slots in the six four-slot blocks, while a set meeting at least two directions has all 24 slots. Thus the 24 terms can be assigned to six disjoint four-term blocks T_i, with every term of T_i outside H_i. Four nonzero images cover G/H_i ≅ C5 by Cauchy–Davenport. Assign all remaining terms to their own line, and kernel terms arbitrarily, to obtain residual factors U_i.

Since Σ_i |U_i| = 5n − 17, |Σ0(U_i T_i)| ≥ 5|Σ0(U_i)|, and Kneser applies to the six factors with trivial stabilizer,
|Σ0(S)| ≥ 5 Σ_i (|U_i| + 1 + e(U_i)) − 5
= 25n − 60 + 5 Σ_i e(U_i).
Properness implies Σ_i e(U_i) ≤ 11. After deleting 24 terms at least 4n − 16 ≥ 180 nonkernel terms remain, so some direction has at least four. Choose four such terms Y and allocate all kernel terms Z, z = |Z|, to that factor. Their images cover H_i/K ≅ C5, giving
e(ZY) ≥ 5|Σ0(Z)| − |Z| − 4 − 1 = 4z + 5e(Z).
Monotonicity and the total budget imply 4z ≤ 11, hence z ≤ 2.

## 3. Short-witness inverse and the long generator interval

The short-witness lemma used in the manuscript is valid. For a sequence of N nonzero terms, an antipodal class is a class {g,−g}. A pair from different classes has four distinct subset sums and excess one. If the largest class has size M, the maximum number of disjoint heterogeneous pairs is min(floor(N/2), N−M): pair outliers with a majority class when M > N/2; otherwise take an even retained sequence with class sizes at most half and pair opposite positions in contiguous class blocks. If e(U) ≥ k, either N ≤ 2k, or k such pairs give a witness of at most 2k terms by superadditivity. If fewer than k pairs exist, at most k−1 outliers remain and the majority has at least k terms. The k-copy majority interval [0,k]g must intersect each translate by an outlier; otherwise that majority block plus the outlier already has excess k. Intersection forces every outlier to be ±ag, 1 ≤ a ≤ k. Sign changes translate subset-sum sets, and adjoining each positive ag extends the interval by a without a gap. Aperiodicity prevents the interval from filling its cyclic subgroup. This contradicts the assumed excess and proves the witness. Taking k = e(U)+1 gives the inverse form when N ≥ 2e(U)+2: the sumset is a translated interval of N+e(U)+1 consecutive multiples of a majority antipodal element.

Let P0 be a largest nonkernel direction class, U = P0Z, and b = L−|U|. Since there are at least 5n + 5 nonkernel terms, |P0| ≥ ceil((5n+5)/6) ≥ 42. Regularity gives b ≥ 8. If e(U) ≥ 12, protect a witness of at most 24 terms and all kernel terms. At least 5n + 5 − 24 nonkernel occurrences remain eligible; at least eight remain outside H0, and at least |P0| − 24 ≥ 18 outside every other H_i. The same capped 24-term Hall deletion remains possible. Its residual factor still contains the protected witness, contradicting the deletion budget Σ e(U_i) ≤ 11. Therefore e = e(U) ≤ 11.

The inverse lemma yields a generator interval A = Σ0(U) = u + [0,m−1]g, where
m = |U| + e + 1 = 5n + 8 − b + e, and m ≥ ceil((5n+5)/6) + 1 ≥ 43.
The majority generator is nonkernel, so its order is divisible by 5. Any proper divisor of 5n divisible by 5 is at most 5n/7, because every prime factor of n is at least 7. But ceil((5n+5)/6) + 1 > 5n/7, so g generates H0 of order 5n. Aperiodicity gives m < 5n, and hence b ≥ 9 + e. All interval lengths used below are thus genuine short arcs in the cyclic group.

## 4. Five-term extraction and the one-gap argument

Partition the five directions other than H0 into disjoint five-term blocks, leaving at most four terms per direction. If there are q blocks and R is the remainder, write b = 5q + r, r ≤ 20. If r < 4, return one block to R, possible since b ≥ 9; then 5 ≤ r ≤ 8. Every block has at least six subset sums by aperiodicity, but only five projected values, so two distinct block sums have the same projection and differ by a nonzero element of K. Independent choices across the blocks give a fixed translate of C = Σ_{j=1}^q {0,d_j} ⊂ K.

If C has nonzero stabilizer J, then |J| ≥ 7. The interval A, of length m > 5n/7, projects onto all of H0/J; since C is J-periodic, A+C = H0, and the remainder's full transverse coverage fills G. Otherwise C is aperiodic and Kneser gives u = |C| ≥ q+1, including q = 0. The starts of the u translates of A in H0 have positive gaps divisible by five and total 5n. Two gaps greater than m would imply
5n ≥ 2(m+1) + 5(u−2) ≥ 2m + 5q − 3.
Using 5n = m + 5q + r − 8 − e gives m ≤ r − 5 − e ≤ 15, contradicting m ≥ 43. Thus the complement of A+C is empty or one interval of length
D ≤ 5n − m − 5(u−1) ≤ r − 8 − e ≤ 12.
If a target is missing, its corresponding transverse fiber of Σ0(R) lies in a translate of this negative complementary interval. In particular D ≥ 1 forces r ≥ 9; the returned-block branch r ≤ 8 is excluded. Hence the missing-target case has the unmodified remainder, with at most four terms in each of the five directions.

## 5. The lift-to-width bridge and exact profile computation

For the unmodified remainder, normalize every projected term by an independent sign change to c v_i, where v_i = (i,1) ∈ F5², c ∈ {1,2}, and i = 0,...,4. Sign changes translate subset-sum sets, so they preserve all fiber widths. A profile is the five pairs (a_i,b_i), with a_i+b_i ≤ 4, and there are exactly 15^5 = 759375 profiles.

Let X(p,y) be the horizontal residue set in transverse fiber y, and let w(X) be the least d such that X lies in d+1 consecutive residues; set w(empty) = minus infinity. For two occurrences of the same scalar c in distinct directions i,j, the two singleton choices both have transverse coordinate c, and their horizontal separation is
delta = min(c(j−i) mod 5, 5−(c(j−i) mod 5)).
The valid recurrence is
W(p,y) = max(w(X(p,y)), W(p−e_{i,c}−e_{j,c}, y−c) + delta)
over all available such pairs, with empty smaller fibers omitted. The shift is y−c, not y−2c: the two terms are alternative singleton choices, not a simultaneous pair sum.

The analytic bridge is sound. If the lifted target fiber lies in a D-point interval, the two alternative singleton translates of the smaller lifted fiber lie in that same interval. Fixing one smaller-fiber point bounds the span s of the two singleton lifts by D−1; fixing one singleton bounds the smaller-fiber span t by D−1. The two extreme endpoint sums are actual elements of the target fiber and differ by (s+t)g. Since s+t ≤ 2(D−1) ≤ 22 < 5n/2, their cyclic distance is s+t, and since both lie in the D-point interval, s+t ≤ D−1. The projected separation delta is at most s, and induction bounds the smaller-fiber width by t. Thus W(p,y) ≤ D−1. This checks the precise lifting step; it does not assume modular width is additive.

I independently rewrote the target-specific computation using 25-bit masks and a separate row-rotation implementation. The 64-bit FNV digest over all 759375×5 per-profile/per-fiber W-entries agrees with a local transcription of the frozen recurrence: 16234885344839707331. The exact minima and violation counts are:

| r | profiles | minimum W | violations of W ≥ r−8 |
|---:|---:|---:|---:|
| 9 | 32670 | 4 | 0 |
| 10 | 50553 | 5 | 0 |
| 11 | 70860 | 5 | 0 |
| 12 | 89905 | 6 | 0 |
| 13 | 102820 | 6 | 0 |
| 14 | 105490 | 7 | 0 |
| 15 | 96224 | 8 | 0 |
| 16 | 76775 | 9 | 0 |
| 17 | 52250 | 10 | 0 |
| 18 | 29375 | 12 | 0 |
| 19 | 12500 | 13 | 0 |
| 20 | 3125 | 15 | 0 |

The table covers every profile of every relevant length; the profile counts sum to 759375. A missing target would give W ≤ D−1 ≤ r−9−e, whereas the exhaustive recurrence gives W ≥ r−8, contradiction.

I also independently replayed Agent 148's compact proof and artifacts. OlsonWidth148.lean, exact blob 661219a43906de02d6a96f225755adc94292919b, compiles under Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true; its five F5² coverage propositions, heavy-triple fact, pair-count inequalities, exceptional-count classification and lower-bound miss check are all ordinary decide/omega proofs. The reported transitive axioms are only propext, Quot.sound, and Classical.choice for exceptionalCounts. olson_width148.cpp, exact blob 5f44d3bd4223ded55f077ee078e8e84a1ec11597, also compiles with g++ -O3 -std=c++17 -Wall -Wextra and passes all 759375 uniform-fiber profiles, with 2450 no-heavy leaves. This smaller proof replaces the large per-target DP for the lower bound; the group-theoretic proof remains in prose rather than fully formalized.

The auxiliary Lean arithmetic check verifies the generator-order threshold, m ≥ 43, the two-large-gap contradiction, and the final width-gap contradiction with --trust=0. It is not a formalization of the full group proof or the finite recurrence.

## 6. Verdict and remaining gate

The lower bound, regularity, source statement, deletion budget, short-witness inverse, generator selection, periodic and aperiodic kernel cases, block extraction, cyclic gap argument, lift-to-width implication, and exhaustive finite check all pass. **Mathematical verdict: ACCEPT** for the exact frozen A82 manuscript and checker. The stated n ≥ 49, least-prime-factor-≥7 extension is also covered by the same inequalities and finite profile certificate.

**Source fidelity: MATCH. Priority: HOLD.** Talia's 27 November 2026 Diderot abstract predates this candidate and claims the entire exceptional family. The abstract is not a proof, but until its full manuscript is obtained and assessed, originality/priority cannot be cleared. No verified count increment is justified. This review is one independent nonauthor ACCEPT; Agent 148 supplies a distinct second ACCEPT of the same frozen proof. The broader A82/A100 companion manuscripts remain separate review scopes.
