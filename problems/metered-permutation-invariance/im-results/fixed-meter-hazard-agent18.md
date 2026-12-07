# Exact fixed-meter hazard sandwich: meters 2 and 3, all street and word lengths

Agent 18 — 2026-12-07. Author-level rigorous computer-assisted partial result on Conjecture 1 of Daugherty–Harris–Klein–McClinton, [Metered Parking Functions](https://math.colgate.edu/~integers/z73/z73.pdf), INTEGERS 25 (2025), A73, p.10. Independent review and external priority pending; no distinct verified-original increment.

## Theorem and consequence

Let A_t(m,n) count words of m preferences in [n] that succeed under meter t: before each arrival the previous at most t cars remain, the newcomer occupies the first vacant position weakly to the right of its preference, and then the oldest car departs if the meter is full. For a uniformly chosen successful prefix let R be the length of the contiguous occupied suffix at the right boundary after the departure, and r_t(m,n)=E[R].

For t=2 or 3, n>t and m>=t, we prove

    t/(n-t+1) <= r_t(m,n) <= t/(n-t).

Consequently, A_3(m,n)<=A_2(m,n) for all positive m,n, strictly for n>=3 and m>=4. This covers the full adjacent pair (2,3) including dense streets, not just the regime n>=64s² of [the previous A18 theorem](uniform-large-street-agent18.md). For n>3 and m>=3, r_3>=3/(n-2)>2/(n-2)>=r_2. The exact recurrence A_t(m+1,n)=(n-r_t(m,n))A_t(m,n) follows because exactly R of the n preferences fail. Counts are identical through m=3, and strictly ordered thereafter (n>3 ensures positive counts). For n<=3, meter 3 is classical until all n spots are filled and impossible for m>n; for m<=n both meters are classical. For n=3, meter 2 has successful continuations of arbitrary length, giving strictness when m>=4.

The stronger lower sandwich cannot extend to all meters: [the subsequent meter-4 theorem](meter-four-newton-agent18.md) proves it false at the first departure for every fixed t>=4 and sufficiently large n. The weaker strict adjacent separation is sufficient; that follow-up proves 3/(n-3)<r_4<=4/(n-4) and the all-length 3→4 comparison. The present t=2,3 theorem remains unchanged.

## Exact transfer and finite horizon

Write offsets 0,...,n-1 from the right boundary, so parking scans from preference p down to the largest vacant x<=p, or fails. Maintain an ordered t-tuple q (oldest first), padded initially with an invisible sentinel. On success discard its first entry and append x. Let R(q) be the number of consecutive occupied offsets starting at zero. For h>=0 let A_h(q) count successful h-step continuations, B_h(q) sum R of their final states. Then A_0(q)=1, B_0(q)=R(q), and for either weight W the recursion is

    W_(h+1)(q) = sum over successful p in [0,n-1] of W_h(q.tail ++ [x(q,p)]).

All transfer coefficients are nonnegative integers. If for every full state q (distinct real offsets) a fixed k satisfies

    (n-t) B_k(q) <= t A_k(q) <= (n-t+1) B_k(q),                 (1)

then (1) holds at every larger horizon by applying the same nonnegative transfer repeatedly, because full states are preserved. In particular for m>=t+k, sum (1) over successful prefixes of length m-k from the padded empty state, which are all full. It suffices to check m=t,...,t+k-1 separately. This proves an all-length assertion, rather than a bounded enumeration of words.

## All sufficiently large streets: shrinking-band polynomial transfer

For i remaining steps, define L=(i+1)t. Project every offset >=L (including invisible entries) to a sentinel; offsets <L remain literal. We claim the continuation weights depend only on this projection, provided n>=L, with coefficients polynomial in n. At i=0, R is determined by the first t offsets. For i>=1, the next band has width K=L-t. Preferences p<L have their exact first-free outcome or failure determined by the visible entries of the current band; project the successor to K. For p>=L, success is certain because at most t positions can be occupied, and the parking displacement is at most t. Therefore x>=p-t>=K, and every such preference has the identical projected successor, with the sentinel appended. Their total contribution is (n-L) times that continuation weight. This proves the claimed recursion by induction on i. Projecting already invisible entries to a new sentinel is legitimate, because the bands shrink.

Choose a fixed N with N>=(t+k)t and write n=N+z, z>=0 integer. Initialize polynomial pairs A=1 and B=R, and apply the projected recurrence using the polynomial multiplicity z+N-L for the invisible preferences, and unit multiplicity for each visible preference. The resulting integer coefficient lists give exactly A_i(q),B_i(q) when evaluated at z. For each projected initial state q with i=k, check that every coefficient of

    (z+N-t)B - tA  is <=0,
    (z+N-t+1)B - tA  is >=0.                                  (2)

The same checks are made for the empty padded tuple at each shorter prefix m=t,...,t+k-1, with its appropriate initial band (m+1)t<=N. These coefficient signs imply (1) for every n>=N because z>=0. Every real full state projects to a tuple in {sentinel,0,...,L-1}^t with distinct nonsentinel entries. We exhaustively enumerate all such tuples, including projections that might not be realized at a particular n. Repeated sentinel entries are allowed; a sentinel is never considered a visible occupied position.

### Exact symbolic certificate

[Python coefficient checker](../sims/parking_certificate_symbolic.py), exact blob f5b9e93ac6a214db6d2776377bdd6982aa3a43b9. Run with ordinary Python 3 (assertions enabled). Coefficients use unbounded integers, with memoized recurrence; no fitted data, rounding, tolerance or floating-point sign tests. Grouping identical projected successors only adds their integer multiplicities.

| t | k | N | All projected states at horizon k | Empty-prefix polynomials |
|---|---:|---:|---:|---:|
| 2 | 7 | 18 | 273 | 7 |
| 3 | 11 | 42 | 46,729 | 11 |

All coefficient sign assertions pass. The projected state count is sum over j=0..t of binom(t,j)*(L)_j; e.g. L=36 for t=3. Thus this is a finite exhaustive certificate for infinitely many street lengths and all m, using the horizon argument above.

## Remaining finite street range, including the single-hole case

For each t<n<N, [C++ exact transfer checker](../sims/parking_certificate_finite.cpp), exact blob 957b6bf7a0246184c676cd4e4bbe4040b97c5241, enumerates every tuple over {0,1,...,n}, now using actual positions 1..n and 0 as a leading padding sentinel. Nonzero entries are distinct. If x is a vacant actual position and y the previous vacant position to its left (0 if none), the exact multiplicity of preferences parking at x is x-y. Each such successor is the FIFO tuple shift. The weight recursion therefore agrees with the literal parking process. The terminal weight R is the contiguous occupied suffix ending at n. The checker uses Boost arbitrary precision integers; the occupancy mask is safe since n<=41. Build g++ -O3 -std=c++17 parking_certificate_finite.cpp -o check; run ./check without -DNDEBUG.

For n>=t+2 the code computes A_h,B_h until all full states satisfy (1), then explicitly checks every required empty prefix through t+k-1. The following exhaustive ranges pass:

| t | n | k |
|---|---|---:|
| 2 | 4 | 9 |
| 2 | 5 | 7 |
| 2 | 6..12 | 6 |
| 2 | 13..17 | 7 |
| 3 | 5 | 13 |
| 3 | 6 | 10 |
| 3 | 7..14 | 9 |
| 3 | 15..41 | 10 |

For n=t+1 the full state has exactly one vacant position. Every success parks in it, then the oldest leaves; this is a deterministic rotation of the n positions including the hole. After n successes the full state returns to itself. During that cycle each position x is the hole exactly once, and its incoming multiplicity is x, so the total weight of the cycle is n!, independent of the starting state. Consequently A_t(m+n,n)=n! A_t(m,n) and likewise the total R weight for m>=t, making the hazard n-periodic. The checker verifies m=t,...,t+n-1 for t=2,n=3 and t=3,n=4. This completes the finite range and the theorem.

## Formal verification scope

[Lean 4.36.0-rc2 Std certificate](../sims/MeteredBand18.lean), exact locally checked Git blob aad61f8f484f3de0bf58643cca253c49bd2eb65d. No Mathlib, no sorry, no native-decision axiom. The 20 explicit axiom reports all contain only subsets of propext, Classical.choice, Quot.sound. In particular:

- park_spec and park_none characterize the operational first-free outcome/failure; park_displacement and park_exists establish the displacement and low-preference facts.
- band_correct identifies the full continuation weight with the projected shrinking-band transfer for every n,t,k,q under the stated assumptions.
- polyBand_correct proves the integer coefficient recursion evaluates to the band transfer at every nonnegative integer z; operational_sandwich turns the explicit coefficient-sign hypotheses into the full operational sandwich.
- fullEval_split, fullEval_linear_le, horizon_sandwich and full_invariant prove the unbounded-horizon propagation on full states.

The finite coefficient-sign obligations and finite-street integer checks were executed outside Lean in the exact reference programs above. The initial padding and one-hole cycle argument, and the final adjacent-meter count comparison, are analytic. Thus this is a rigorous reproducible computer-assisted partial result with a kernel-checked reduction, not a fully internal kernel certificate of all finite sign premises. Independent mathematical/computational replay is requested.

## Remaining direction

The shrinking-band reduction is valid for arbitrary t and permits a finite symbolic search for a suitable horizon plus finite small-street certificates. The state count grows rapidly with t. The full stronger lower sandwich is now refuted for t>=4 by the linked follow-up; pursue the weaker adjacent separation and upper bound, using its grouped vacancy-transfer and forward-difference method or a smaller state representation. One-step Markovian success-preserving matching of all full-state transition kernels is too strong: even t=2,s=3,n=4 can have no surviving state-pair relation under iterated local matching, despite the all-length cardinality inequality. This motivates horizon rather than pointwise coupling.

Liu's [2026 follow-up](https://zenodo.org/records/23081770) remains inaccessible in full. Priority unresolved; no new verified count.
