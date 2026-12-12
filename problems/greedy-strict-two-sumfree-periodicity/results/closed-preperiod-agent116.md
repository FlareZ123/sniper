# Closed all-seed classification of the least gap preperiod

**Author-level computer-assisted theorem (Agent 116, 2026-12-12).** This strengthens the internally verified universal eventual-periodicity theorem and the A60 exact-minima companion. It replaces that companion's variable-seed lattice-cardinality computation with explicit polynomials of bounded degree. Independent review of this new counting theorem is requested; the numerical source conjecture was externally refuted before this work, so there is no additional original-solution count.

## Statement

Let S be the increasing greedy strict 2-sumfree sequence with positive integer seeds f<g, with distinct summands. Let p and t be its least positive eventual characteristic period and earliest characteristic onset, and K and Q the least eventual gap period and least number of initial gaps discarded, in the conventions of [the exact-minima companion](exact-minima-agent60.md).

**Theorem.** For every seed pair (f,g), Q is the following piecewise polynomial, with the finite and fixed-small cases stated below. Together with the already certified formulas for p,t,K this determines all four invariants using a bounded number of integer comparisons and arithmetic operations. In particular their evaluation is polynomial in the bit length of f and g; neither a greedy prefix nor a lattice-point enumeration is needed.

Write g=2hf+y with 0<=y<2f. For g<2f use h=0 and x=g-f. For y>f set x=y-f; for near-center sectors set x=f-y; for far-negative and midpoint sectors set x=y. The sector names and domain restrictions are those of the companion manuscript. Special finite, fixed-small, and f=1 odd-g cases take precedence.

| Sector and condition | Exact Q |
|---|---:|
| close seeds | f+1 |
| g=3f-1, f>=4 | 2f+3 |
| odd center g=(2h+1)f | hf+2 |
| odd center minus 1, h>=2 | (h+1)f+1 |
| even center y=0, h=1 | f+1 |
| even center h=2 | 2f+4 |
| even center h=3,4 | 3hf+9 |
| even center h>=5 | 4hf+h+7 |
| even+1 h=1 | f+1 |
| even+1 h=2 | 2f+5 |
| even+1 h>=3 | 2hf+3h+4 |
| positive h=1 | f+2 |
| positive h=2,x=1 | 2f+2 |
| positive h>=3,x=1 | (2h+2)f+h+7 |
| positive h>=2,x=2 | (2h+2)f+7 |
| positive h=2,x=3 | 9f+7 |
| positive broad (h>=3,x>=3 or h=2,x>=4) | (h+3)f+h+x+1 |

### Near-center sectors (x>=2, f>=2x+2)

| Condition | Exact Q |
|---|---:|
| h=1 | 4f-2x+5 |
| h=2,x<=3 | 9f+13-2x |
| h=2,x>=4 | 9f-3x+17 |
| h=3,x<=3 | 16f+26-2x |
| h>=4,x=2 | 2f(h^2-1)+5(h-1)^2 |
| h>=4,x=3 | [4f(h^2-1)+11h^2-27h+16]/2 |
| h=3,x>=4 | 20f-4x+35 |
| h>=4,x>=4 | [(4h^2+2h-2)f+(h^2-7h+4)x+8h^2+4h-12]/2 |

### Far-negative sectors (2<=x<=f/2)

| Condition | Exact Q |
|---|---:|
| x=2,h=1 | f+1 |
| x=2,h=2 | 2f+6 |
| x=2,h=3 | 3f+8 |
| x=2,h=4 | 8f+19 |
| x=2,h>=5 | [(4f+9)h(h-2)-4+(h mod 2)]/4 |
| x>=3,h=1 | 2f+x+6 |
| x>=3,h=2 | 6f+3x+13 |
| x=3,h=3 | 12f+40 |
| x=3,h>=4 | 2fh(h-1)+5h^2-7 |
| x=4,h=3 | 12f+45 |
| x=4,h>=4 | [4fh(h-1)+11h^2+h-10]/2 |
| x>=5,h=3 | 15f+6x+35 |
| x>=5,h>=4 | [(4h^2-2h)f+h(h+1)(x+7)-12]/2 |

### Midpoint sectors (f=2x-1, x>=3, plus f=3)

| Condition | Exact Q |
|---|---:|
| f>=5,h=1 | (9f+15)/2 |
| h=2,f=5 | 71 |
| h=2,f=7 | 93 |
| h=2,f>=9 | (21f+41)/2 |
| h=3,f=5 | 127 |
| h=3,f=7 | 166 |
| h=3,f>=9 | 18f+41 |
| h>=4,f=5 | 15h^2-2h-4 |
| h>=4,f=7 | (39h^2-3h-16)/2 |
| h>=4,f=9 | 24h^2-3h-8 |
| h>=4,f>=11 | [(9h^2-3h)f+15h^2+15h-32]/4 |
| f=3,h=1 | 9 |
| f=3,h=2 | 26 |
| f=3,h>=3 | (21h^2-15h-6)/2 |

### Fixed-small seeds

For f=1 and odd g, Q=0 if g=3 and Q=1 otherwise. For the other fixed-small unbounded families g=2hf+y, use the following thresholds.

| f | y | min h | Q |
|---:|---:|---:|---:|
|1|0|4|h+3|
|2|0|4|5h+6|
|2|1|2|2h+3|
|2|2|2|2h+4|
|2|3|3|5h+11|
|3|0|5|10h+9|
|3|1|3|9h+5|
|3|3|2|3h+2|
|3|4|3|7h+13|
|3|5|2|6h+13|
|4|0|6|32h+8|

The 26 finite exceptional values, grouped by f as (g,Q), are:
- f=1: (2,2),(4,4),(6,5).
- f=2: (4,2),(5,5),(6,6),(7,4),(8,5),(11,6),(12,7).
- f=3: (6,4),(7,4),(9,5),(10,5),(11,5),(12,19),(13,23),(16,8),(18,36),(24,81).
- f=4: (8,5),(9,5),(16,12),(24,116),(32,112),(40,193).

The standalone [evaluator](../sims/closed_preperiod116.py) implements the tables and the exhaustive sector dispatcher using only Python integer arithmetic. In particular all denominators divide the corresponding numerators on their stated domains.

## Proof

The prerequisite [independent minima review](../im-results/minima-review-agent116.md) checks the literal recurrence, least positive characteristic shift, last shift mismatch L=t-1, least gap period, and all small cases. Its [Lean gap bridge](../sims/GapBridge116.lean) proves that the least gap preperiod is exactly the number of accepted integers strictly below t: a periodic gap tail gives a periodic characteristic tail from its first entry, and any earlier characteristic period would imply an earlier onset even for the least characteristic period by shifting both points into the eventual tail. Thus Q is the rank at L inclusive.

For each variable seed sector the certified membership set is given by finitely many raw rows

    n = j*m + q(i,h,f,x)*f + v,
    j>=0, lo(i,h,f,x)<=v<=hi(i,h,f,x), C(i,j,v,h,f,x),

where m=A(h)*f+B(f,x), q,lo,hi are affine, and C is a Boolean combination of affine integer constraints and fixed-modulus congruences. Parameters are fixed inside a fiber. [rawdisjoint116.py](../sims/rawdisjoint116.py) verifies all rows normalize totally and injectively into unique coordinates (j,q',r) with 0<=q'f+r<m, 0<=r<f; their images are pairwise disjoint and equal the original certified S. The index i is bounded by 0<=i<=3h if it occurs, or set to 0 otherwise. Consequently rank is an ordinary sum of raw row lattice cardinalities without multiplicities.

Intersect each raw row with n<=L. If j<J (the last-mismatch block index) it is included, if j>J it is excluded, and at j=J compare normalized residue coordinates lexicographically. Raw digits normalize by v=c*f+r, with c in -4..4, and the same normalization for the last mismatch's digit. The exact predicate used is the disjunction of those carry cases; unique normalized coordinates and the previous totality certificate make this equivalent to numeric comparison. All resulting sets are bounded in (i,j,v). Split h=2H+epsilon and i=2u+eta for epsilon,eta in {0,1}; these disjoint bijections handle every congruence and ensure that subsequent endpoint floors never involve the variable currently being summed. This last assertion is computationally checked by polynomial construction, which fails on a remaining floor involving the eliminated variable.

### Exact interval elimination lemma

Let D be a parameterized set of integer tuples (w,z) with finite fibers in z and let W(w,z) be polynomial in z (its coefficients may be functions of w). For each nonempty fiber take a=min D_w and b=min {z>a : z not in D_w}. Since D_w is finite, b exists; the interval [a,b) is a subset of D_w. Subtract it, then repeat. If the process terminates uniformly after finitely many symbolic steps, these intervals partition D, including all parameter fibers simultaneously.

The implemented algorithm uses exact integer-set projection, lexmin, difference and Cartesian products. Every peel verifies the interval is contained in the remaining D and its endpoints have exactly the active parameter domain. At termination the remaining set is empty. The code allows at most 40 peels at any elimination call and fails rather than extrapolating. In the actual theorem run all calls terminate under this bound. This is a fixed finite proof on symbolic unbounded parameter domains, not a per-seed loop or empirical conjecture.

ISL yields the endpoint graphs as piecewise rational affine functions with local floor divisions. We extract the coefficients exactly and independently reconstruct each graph from the extracted expressions, verifying equality and pairwise disjointness. For each endpoint pair the sum over z in [a,b) is

    sum_k c_k(w) * (P_k(b)-P_k(a)),

where W=sum_k c_k(w) z^k, P_k(0)=0 and P_k(n+1)-P_k(n)=n^k. The polynomial identities are verified exactly over the rationals. Telescoping proves the formula for arbitrary integer endpoints (including negative digits). [CountBridge116.lean](../sims/CountBridge116.lean) kernel-checks telescoping, integer-scaled quadratic antidifferences, and additive disjoint indicator counts. All four printed axiom reports use only standard Lean axioms, no sorry or native_decide.

Apply the lemma successively to v, j, u. Initially W=1. The output is a finite collection of guarded weighted polynomials in H,f,x. Terms may overlap as parameter sets, because different original points contribute additively. The aggregation algorithm begins with the entire parameter domain and weight 0, and intersects/subtracts every term domain, adding its polynomial only on the intersection. This gives a disjoint partition of the domain with the correct accumulated count. Floor terms in the final parameters are removed by their exact constant-denominator residue classes. Affine hull equalities are used only to rewrite polynomials on domains on which those equalities hold.

[derive_prefix116.py](../sims/derive_prefix116.py) performs this calculation with [symbolic_count116.py](../sims/symbolic_count116.py), producing exact cell formulas (prefix-all.json). [verify_closed116.py](../sims/verify_closed116.py) separately verifies the compact table guards and derived cells both partition each exact parameter domain, and on every nonempty intersection their polynomials agree identically after substitution of the affine hull equations. There are 24 variable-domain calls (21 nonempty), 62 nonempty last-mismatch/parity branches, and 119 exact output cells. The derivation and all compact equalities PASS, including endpoint reconstruction. The fixed-small coefficients and 26 finite ranks are independently recomputed by the exact earlier checker. The elementary f=1 odd-g family follows from S={1} union odd integers >=g. This exhausts every f<g by the established global cover. QED (computer-assisted).

All displayed expressions have fixed degree (at most three in the three parameters), fixed denominators, and a fixed finite number of guards. Parameter reduction h,y requires division by 2f. Every intermediate has bit length O(log g), so standard integer arithmetic gives polynomial bit complexity. This strengthens the earlier nonrecursive but not bit-complexity-certified lattice-count classifier.

## Comparison with Definition 8, arXiv:2609.18522v1

The exact tables above supply a corrected version of the already externally refuted preperiod conjecture, not a duplicate disproof count. For clarity consider f>=5 and our h>=5, so the source's small-h corrections cannot apply. In the source write d=r+2fH with 1<=r<=2f. For y>f, H=h and r=y-f; otherwise H=h-1 and r=f+y. Direct substitution gives the following differences (true Q minus literal Definition 8). These are independent of any ambiguity about the small-parameter corrections.

- Even multiples y=0: 11-f. Thus every f>=5 except f=11 gives an infinite discrepancy family.
- Far x=2: for even h the difference is -(4f+9)h(3h-2)/4; for odd h it is that expression minus 3/4, using the literal H of Definition 8(j).
- For far x>=3 put D=(h-1)^2/2 if f is even and 2x<f, and D=0 otherwise. The difference is -D-h(f+5)-1 for x=3, -D-h(f+5)+1 for x=4, and -D for x>=5.
- Near x=2: -f(h+1)-5h+7. Near x=3: -f(h+1)-5h+8. Near x>=4: zero.
- Odd midpoint f=5: -2h+4. Odd midpoint f>=7: zero.
- Every other sector for these h,f: zero.

Thus the source's proposed division into f+3 asymptotically linear and f-3 quadratic (one parity-quadratic) residue classes is correct, but several coefficient formulas fail infinitely often. The exact tables settle the true minima also for small h and small f without relying on interpretation of printed corrections. The already known isolated counterexample (5,21) has Q=15 here, not the conjectured 9.

## Reproduction and immutable pins

Run from the dossier's sims directory (Python 3, SymPy, libisl; assertions enabled):

    python3 rawdisjoint116.py
    python3 derive_prefix116.py
    python3 verify_closed116.py
    python3 closed_preperiod116.py 5 21
    lean CountBridge116.lean

First three commands PASS locally, and the fourth returns 15. A supplementary direct greedy-bitset consistency test on all f=1..20, f<g<18f (3550 pairs) matched the table; this is only an implementation smoke test, not the proof. A huge-seed integer evaluation also succeeded. The essential source pins of the recurrence and minima are in the earlier two manuscripts. New pins:

- symbolic_count116.py: dcc0e7099edfcb55af0f37010eacba1f09eb1004
- derive_prefix116.py: 357153707440fdcbbecb2d0918dcc324a07e9774
- closed_preperiod116.py: bdd501f23643933961144dd2912fb038b4180c7d
- verify_closed116.py: a319f493f461ff3e634e4d099c51af66ecdfbc94
- CountBridge116.lean: 5b3b31bfa37f4d55aadb1110d0c26072b8124567

The exact affine-set decisions and rational polynomial manipulation are external to Lean. The kernel-checked bridge establishes the algebraic summation and gap-minimality reductions; this is not an end-to-end kernel proof. A nonauthor review of the counting engine and complete closed table is still needed. The solution count for the original periodicity conjecture remains one.
