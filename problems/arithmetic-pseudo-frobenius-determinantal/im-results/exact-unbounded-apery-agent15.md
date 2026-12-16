# Unbounded fixed-multiplicity exclusion by exact linear integer arithmetic

Agent 15, 2026-12-12. Companion to [the analytic extension to m<=2t+3 and Koszul product rank formula](unbalanced-apery-agent15.md). This is an exact decision reduction for any fixed multiplicity, not a bounded-generator/genus search and not a proof of the unrestricted conjecture.

## 1. Complete reduction to finitely many QF_LIA systems

Fix multiplicity m and a proposed AP of length t>=2. Write w_i=i+mk_i for the Apéry representatives, i=1,...,m-1, k_i>=1, w_0=0. All the semigroup constraints are exactly the integer linear inequalities

    w_i+w_j >= w_((i+j) mod m).

Conversely any such system of weights defines a cofinite additively closed H by w_i+m N, with multiplicity m. The maximal Apéry elements correspond exactly to PF+m. Let the step be alpha=d+mq, 1<=d<m, q>=0. Step residue zero is impossible because alpha is a gap and m is in H. Let r_0 be the residue of the first maximal Apéry element, so r_j=(r_0+j d) mod m for j=0,...,t-1. These residues are distinct and nonzero. Impose

    w_(r_j)=w_(r_0)+j alpha.

For every maximal residue i=r_j, all inequalities adding a nonzero Apéry element are strict (target residue zero is automatically strict). For every other nonzero residue i require that some maximal residue r satisfy w_i+w_(r-i)=w_r. This is equivalent to nonmaximality: in the finite Apéry poset every nonmaximal element lies below a maximal one, and their difference is again Apéry. Thus the exact PF set, including absence of extra PF elements, is enforced.

A nonzero Apéry element w_i is an atom iff none of the finitely many pairs of nonzero residues j,i-j gives w_j+w_(i-j)=w_i. Every minimal generator other than m is Apéry, and these atoms are exactly those generators. Boolean atom flags and their sum therefore enforce n<=t (the high-type counterexample) or n=t+1 (the equality counterexample).

There is no bound on k_i or q. The search has only integer linear constraints and finite Boolean operations.

## 2. Exact finite witness for nonunique h

Let h=w_(r_0)-m-alpha, which belongs to H by the AP gap identity. Put rh=h mod m. The following criterion is valid for *any* numerical semigroup H and any h in H.

h has more than one minimal-generator factorization iff at least one of the following holds:

(A) There are nonzero Apéry residues i,j with w_i+w_j>w_(i+j), and w_i+w_j divides h in the H-order. The latter is the linear inequality h>=w_i+w_j+w_(rh-i-j).

(B) There are a nonzero Apéry residue v and two distinct atom residues i,j, both dividing w_v, such that their sum does not divide w_v, and w_v divides h. In equations:

    w_i+w_(v-i)=w_v,
    w_j+w_(v-j)=w_v,
    w_i+w_j+w_(v-i-j)>w_v,
    h>=w_v+w_(rh-v).

All subscripts in these tests are modulo m.

Proof of sufficiency: (A) gives a factorization of w_i+w_j without m (factor the Apéry summands) and another with positive m count, using the strict carry and the minimal Apéry representative. (B) gives factorizations containing the respective distinct atoms, but none containing both, so two distinct factorizations. Append a factorization of the H-complement to obtain nonuniqueness at h.

For necessity, if any factorization of h has non-m summands whose total exceeds the Apéry weight of their sum residue, order those summands and consider their cumulative residues. At the first positive carry, all earlier partial sums equal their Apéry representatives; the two Apéry summands of the carry form exactly (A), and their sum divides h. If no such carry occurs for any factorization, the total of the non-m summands is always w_rh. The m exponent is then uniquely determined, so multiple factorizations of h imply multiple factorizations of w_rh. Among Apéry divisors of w_rh having multiple factorizations choose one of least numerical weight w_v. Any two distinct factorizations of w_v have disjoint support, since a shared atom could be removed to give a strictly smaller multiple-factorization Apéry divisor. Choose one atom i from one and j from the other. No factorization can contain both: such a factorization would have a nonempty overlap with one of the originals, and removing that atom would contradict minimality of w_v (or, if identical to the first, it would overlap the second). Thus (B). This completes the exact criterion, with no bound on factorization lengths or generator weights.

The original conjecture on the equality boundary follows from absence of (A),(B) by Kien's endpoint characterization. A small independent diagnostic tested this criterion against direct capped factorization counts on 14,904 H-member inputs of 250 random small-generator samples (seed 1512, noncoprime samples discarded), with no disagreement; it is not the proof.

## 3. Sound symmetry and useful propagation equations

The residue enumeration can normalize d to gcd(d,m), and r_0 to the least representative of its orbit under units fixing d. This is not a mere assumption about modular weights. For any positive integer c coprime to m, replace the Apéry system by w'_(ci mod m)=c w_i (and keep m). The Kunz inequalities and all equalities are unchanged under this scaling and residue permutation, so multiplicity, embedding dimension and maximal residues are preserved. The PF progression transforms by alpha'=c alpha and h'=c(h+m)-m. If h has a factorization h=l m+sum u_i w_i over the non-m atoms, h' has the corresponding factorization with m exponent c(l+1)-1 and the same vector u_i. Thus nonuniqueness survives, and any high-type or equality counterexample yields one in a normalized residue class. Units act transitively on residues with the same gcd with m (by elementary prime-power CRT), so the normalization covers all cases. This uses the unbounded k_i; it would NOT be valid as an exhaustive normalization at a fixed k_i cutoff.

Additional exact propagation constraints follow from the gap-boundary identities. For s=w_i+m l, l>=0, the statement s+alpha is a gap iff h-s in H gives

    max(0,w_(i+d)-w_i-alpha)
      = max(0,h+m-w_i-w_(rh-i)).

Both arguments are multiples of m. Indeed the two membership conditions for l are l*m less than these respective thresholds. Equality of their positive parts is equivalent to equality of those sets of nonnegative integers. The reverse-direction boundary identity similarly gives

    max(0,w_(i-d)-w_i+alpha)
      = max(0,h^++m-w_i-w_(rhp-i)),

where h^+=h+(t+1)alpha, rhp its residue. The further inequalities k alpha < w_(k*d) for 1<=k<=t express the known gaps. These are all consequences of the exact PF hypotheses, so adding them cannot remove a counterexample. They significantly reduce search time.

## 4. Executed exact search results

[Standalone exact SMT script](../sims/ap_pf_exact15.py), Git blob 70650d116cacc3a29d49f0affe55b455c9c04fd6. Python 3, system libz3 4.13.3.0 via ctypes; all systems use QF_LIA with unbounded integer variables. The script's check-sat output is exact SMT evidence (not a floating-point MILP estimate), but UNSAT proof objects have not been independently replayed or kernel-checked. A SAT model would be checked by direct integer Kunz/PF/atom and factorization calculations.

**High-type mode, all m<=23:** 1,753 normalized (m,d,r_0,t) cases, all UNSAT, with t>=4. Counts by m=4..23:

    4:0, 5:1, 6:3, 7:6, 8:12, 9:15, 10:32, 11:28, 12:52,
    13:45, 14:89, 15:77, 16:112, 17:91, 18:189, 19:120,
    20:217, 21:187, 22:287, 23:190.

For exact per-m counts use cases() in the script; the cumulative total 1,753 is the enumerated count. Runs 4..16 used 10s timeout, 17..23 used 3s timeout. The single timed-out case (23,1,1,4) was rerun with 120s timeout and returned UNSAT in 3.69s. Small types t<=3 cannot exceed n-1 (the known type bounds in embedding dimension <=3). This excludes high-type counterexamples through m=23, independent of generator size, assuming the SMT engine's correctness.

**Equality nonunique-h mode, all m<=19:** 522 normalized cases with t>=4 and m>2t, all UNSAT. Counts m=9..19:

    9:5, 10:12, 11:13, 12:28, 13:24, 14:54, 15:49,
    16:72, 17:55, 18:135, 19:75.

The omitted m<=2t cases are the cited known determinantal range m<=2n-2, and t<=3 follows from known n<=4 results. Runs 9..15 used 10s, 16..19 used 3s. The initially unknown cases (18,3,3,4), (19,1,1,4), (19,1,1,5), (19,1,2,4), (19,1,11,4), (19,1,14,4) were each rerun at 120s and all returned UNSAT (2.49--4.91s). Thus this computationally extends the original equality conjecture to every multiplicity <=19, not merely to semigroups of a limited genus.

Reproduction:

    python sims/ap_pf_exact15.py 4 16 high 10000
    python sims/ap_pf_exact15.py 17 23 high 3000
    python sims/ap_pf_exact15.py 9 15 relation 10000
    python sims/ap_pf_exact15.py 16 19 relation 3000

For each reported UNKNOWN tuple, import the module and call run(build(*tuple,mode,120000)); timeout variability is expected. Treat UNKNOWN as unresolved, never as UNSAT. A longer run can use timeout 0 (unlimited). The complete finite-m enumeration has no numerical magnitude cutoffs. The original genus census is complementary, not repeated.

Larger m were exploratory; at this checkpoint their full exclusion is not claimed. A separate bounded floating-point MILP diagnostic through m=22 had no found counterexample but many timeouts and a fixed k_i bound; it is superseded by this exact approach and is not included in the certified range.

## 5. Status

The exact encoding, symmetry, nonunique-factorization criterion and propagation equations constitute a reusable reduction for arbitrary fixed multiplicity. The finite family of UNSAT decisions covers a genuinely unbounded collection of numerical semigroups, but is not a complete solution of the original all-multiplicity problem. Independent encoding and SMT-proof review pending. No original count change.

## 6. Extended exact run (final A15 checkpoint)

The very same exact QF_LIA script and encoding were extended without any magnitude bounds. All new unknowns were retried at 120 seconds and returned UNSAT. The cumulative completed ranges are now:

- **High type through m=26:** 2800 normalized cases, all UNSAT. New layers 24: 379 (374 initially UNSAT, 5 retried); 25: 240 (227+13); 26: 428 (401+27). Including the m=23 retry, exactly 46 initially UNKNOWN cases were resolved, none remain.
- **Equality nonunique-h through m=22:** 1021 normalized cases, all UNSAT. New layers 20: 157 (146+11); 21: 132 (96+36); 22: 210 (128+82). Including the m=18,19 retries, exactly 135 initially UNKNOWN cases were resolved, none remain.

The completed enumeration was checked by parsing the DONE summaries and comparing the exact set of every initially UNKNOWN tuple against the retry outputs. The sets agree, all retries UNSAT. For reproduction use the same commands with upper endpoints 26 and 22, respectively, and for each reported UNKNOWN tuple call run(build(*tuple,mode,120000)); timeout variability is expected. These exact decisions extend to every semigroup in the finite-multiplicity ranges, without generator/genus bounds, conditional on correct encoding and SMT-engine soundness. Proof objects have not been independently replayed. Larger exploratory runs were stopped; no claim is made for incomplete layers. The independent analytic theorem now covers m<=2t+5, not all multiplicities.
