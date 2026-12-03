# Trace-switching rigidity in every characteristic-three prime power

Agent 40; 2026-12-03. Completes the characteristic-three subcase of Hou–Ozbudak–Zhou, *Switchings of semifield multiplications*, [arXiv:1406.1067](https://arxiv.org/abs/1406.1067), v1 Q3.7. Together with the [characteristic-two theorem](even-characteristic-rigidity-agent40.md), all q of characteristic two or three are now excluded for n>4. No full original-problem count increment. Independent review and scoped priority pending.

## Theorem

Let q=3^e, e>=1, n>=5, K=F_(q^n), and let L(x)=sum_(d=0)^(n-1) a_d x^(q^d). If Tr_(K/F_q)(L(x)/x) never vanishes for x!=0, then L(x)=a_0 x with Tr(a_0)!=0.

The proof is analytic for n>=8. For n=5,6,7 it uses exact finite combinatorial certificates, not field enumeration, and covers arbitrarily large e by a finite-state carry argument. The supplied Python and Lean checkers independently execute the finite part.

## 1. Coefficients and digit planes

As in the even-characteristic theorem, put N=(q^n-1)/(q-1), y=x^(q-1). The trace polynomial f(y) has constant Tr(a_0) and each nonzero a_d (d>=1) contributes every proper cyclic interval I of length d at exponent e_q(I)=sum_(i in I) q^i, with nonzero coefficients. Let J be the set of supported nonconstant lengths; include length zero exactly when the constant is nonzero. Assume J is nonempty. The trace condition implies f^(q-1)=1 modulo y^N-1.

Write R=(q-1)/2=1+3+...+3^(e-1). In characteristic three,

    f^(q-1) = product_(j=0)^(e-1) (f^2)^(3^j).

For each ternary layer j the two factors in f^2 specify an unordered pair of supported intervals, empty allowed only if present. Its indicator-sum vector T^(j) has entries 0,1,2. A product exponent is

    u = sum_(i=0)^(n-1) q^i sum_(j=0)^(e-1) 3^j T_i^(j).

There is no carry either within the ternary layers or between base-q digits. Every ordinary exponent is <(q-1)N. Conversely, its base-q digits uniquely determine the ternary layers. If every layer has a unique unordered pair representation, its ordinary coefficient is nonzero: each pair contributes the square of a nonzero coefficient or twice the product of two nonzero coefficients, then a Frobenius power.

We seek a nonzero exponent t<N whose layers each have unique representations and such that for every 1<=s<=q-2 some layer of t+sN is not a sum of two supported interval indicators. Then the coefficient of y^t in the quotient ring is nonzero, a contradiction.

## 2. A seven-pattern sufficient witness

Choose the same vector T in all e layers, with T_(n-1)=0 and T nonzero. Thus t=R sum_i T_i q^i lies strictly between 0 and N. If T has a unique unordered representation, the ordinary coefficient at t is nonzero.

For 1<=s<=q-2, write r=s mod 3 and examine the lowest ternary layer of the base-q digits of t+sN. In the case 0<s<R, the carry out of base-q position i is precisely [T_i=2]: for T_i=1, R+s+1<=q-1, and for T_i=2, (q-1)+s>=q. For R<s<q-1, the carry out is precisely [T_i>=1]. No carry leaves the last digit, since T_(n-1)=0 and s+1<=q-1. Thus the lowest ternary digit plane is one of the six patterns

    B_(h,r)(T)_i = (T_i+r+[T_(i-1)>=h]) mod 3,
    h in {1,2}, r in {0,1,2},

where cyclic indices are used (the last digit is zero). If s=R, the carry propagation is exactly that of adding the all-ones ternary integer N_3=(3^n-1)/2 to T; the lowest ternary plane is the base-three expansion of sum_i T_i 3^i+N_3. This follows by checking T_i=0,1,2, with incoming carry 0 or 1. Consequently a single vector T with unique pair representation and none of these seven alternate patterns representable is sufficient for all e simultaneously. For e=1 only the s=R alternative occurs.

## 3. Analytic witness table

In the following table, vectors are written in least-significant-first cyclic order; repetition is denoted by an exponent, not ordinary exponentiation. The possible original length pairs are exactly the unordered representations of T. Each listed length pair specifies exactly one unordered interval pair at the indicated T. The last column is the union of possible length pairs representing any of the seven alternate patterns (with all proper intervals and the empty interval allowed). An empty list means no representation, independently of support.

| T | Conditions | Original pairs | Alternate pairs |
|---|---|---|---|
| 2^a 1^b 0^c | a,b,c>=2, a+b+c=n | (a,a+b) | none |
| 2^d 0^(n-d) | 2<=d<=n-2 | (d,d) | (1,n-1), (d,n-d) |
| 2^d 0^(n-d) | d=1 or n-1 | (d,d) | (1,2), (1,n-1), (n-2,n-1) |
| 1 2^(d-1) 1 0^(n-d-1) | d>=3, n-d-1>=2 | (d,d), (d-1,d+1) | none |
| 1 2 1^(d-2) 0^(n-d) | 4<=d<=n-2 | (1,d), (2,d-1) | (2,d), (3,d-1) |
| 1 2 1^(n-3) 0 | n>=8 | (1,n-1), (2,n-2) | (2,n-1), (3,n-2), (n-3,n-1), (2,3), (1,n-2), (2,2) |
| 1 2 1 0^(n-3) | n>=8 | (1,3), (2,2) | (2,3), (1,n-2), (n-3,n-1) |
| 1 1 2 1 0^(n-4) | n>=8 | (1,4), (2,3) | (2,4), (2,n-2), (n-4,n-2) |

Here is a direct derivation of the table, so its general-n validity does not rest on finite testing. If a digit vector contains a zero, its positive components are paths. A representation by two intervals is impossible if there are two separated positive components with a digit 2, or if a single positive path contains two separated runs of 2. If the vector has one positive path with a single run of 2, the two intervals overlap on that run. Their possible lengths arise by assigning the left and right 1-runs either to different intervals or to the same interval. In the former assignment the lengths are overlap plus the respective left and right lengths; in the latter they are overlap and the whole positive path length. When a 1-run is empty these assignments coincide. This derives the original pairs column and all surviving alternate pairs below; each distinct original pair corresponds to one unordered representation.

For clarity, list the six patterns by giving the two r=0 strings for thresholds h=2 and h=1. The r=1,2 strings are obtained by incrementing every digit modulo three once or twice. The seventh string (the s=R case) is given separately. In each line the run conditions in the table apply.

- First row: threshold-two base is 2 0^(a-1) 2 1^(b-1) 0^c; threshold-one base is 2 0^(a-1) 2^b 1 0^(c-1); seventh is the latter incremented once. All seven have either separated positive components with a 2 or separated 2-runs on a single positive path.
- Second and third rows: both bases are 2 0^(d-1) 1 0^(n-d-1); seventh is that base incremented once. For interior d, only r=1 survives, with string 0 1^(d-1) 2 1^(n-d-1), and the overlap gives the two listed possibilities. For either edge d, the three increments instead yield the three edge length pairs.
- Fourth row, c=n-d-1: the bases are 1 2 0^(d-2) 2 0^c and 1 0^(d-1) 2 1 0^(c-1); seventh is 2 0 1^(d-2) 0 2 1^(c-1). All seven fail the path/run tests.
- Fifth and sixth rows, c=n-d: the bases are 1 2 2 1^(d-3) 0^c and 1 0 2^(d-2) 1 0^(c-1); seventh is 2 0^(d-1) 2 1^(c-1). If c>=2, only the first unincremented base survives, yielding (2,d),(3,d-1). If c=1, the first base still gives those pairs; the second base and its two increments yield (n-3,n-1),(2,3),(1,n-2), and the seventh gives (2,2).
- Seventh row, c=n-3: the bases are 1 2 2 0^c and 1 0 2 1 0^(c-1); seventh is 2 0 0 2 1^(c-1). Only the first base and its two increments survive, giving the three listed pairs.
- Eighth row, c=n-4: the bases are 1 1 2 2 0^c and 1 2 0 2 1 0^(c-1); seventh is 2 2 0 0 2 1^(c-1). Only the first base and its two increments survive, giving the three listed pairs.

This proves the table. All the patterns in these run tests contain both zero and a 2, so the positive-path criterion suffices; no omitted all-positive or empty-interval case arises.

## 4. Every support when n>=8

Let J be the nonconstant lengths. If J contains i,j with 2<=i<j<=n-2 and j-i>=2, use the first row with a=i,b=j-i,c=n-j. Otherwise the interior subset J intersect [2,n-2] is empty, a singleton, or two consecutive lengths.

Suppose first that 1 and n-1 are not both in J.

- If the interior subset is empty, J is one edge length; the third row works.
- If an interior d is present but n-d is absent, use the second row, which has no supported alternate pair.
- Otherwise the nonempty interior subset is symmetric under d->n-d. It is the central singleton or two central consecutive lengths. Choose its least d and use the fourth row. Since n>=8, d>=3 and n-d-1>=2; the alternate original pair (d-1,d+1) is not supported. No alternate pattern survives.

Suppose now that both 1 and n-1 belong to J.

- If there is no interior length, use the sixth row; its alternative original pair and all alternate pairs require an absent interior length.
- If the least interior length d>=4, use the fifth row. Lengths 2 and 3 are absent, excluding the other original pair and both alternate pairs.
- If the least interior length is 3, the interior subset is {3} or {3,4}; use the seventh row with original pair (1,3). Length 2 is absent, and n-3>=5,n-2>=6 are absent, so no alternate pair survives.
- If the least interior length is 2 and it is the only interior length, use the seventh row with original pair (2,2); length 3, n-3 and n-2 are absent.
- If the interior subset is {2,3}, use the eighth row with original pair (2,3); length 4 and n-2>=6 are absent, excluding every other pair.

Thus a seven-pattern witness exists for every J, with or without the constant. The contradiction in Section 1 proves the theorem for n>=8.

## 5. Exact small-degree certificates

The [Python checker](../sims/ternary_power_witness_agent40.py) enumerates unordered pairs of interval exponents, including the optional empty interval. For every one of the 62 masks at n=6 and 126 masks at n=7, it finds a nonzero T with last digit zero, one representation, and no seven-pattern alternative. This proves these two degrees for all e without enumerating q. At n=5 the e=1 case has an analogous direct two-representative check for all 30 masks (also covered by the [earlier analytic ternary proof](../../q-kneser-gonality/im-results/ternary-rank-one-complete-agent40.md)).

For n=5,e>=2, choose a vector A for the lowest ternary layer and B for all later layers, both nonzero, with last digit zero and a unique representation in the given support. They need not be equal. The checker uses the following exact automaton to exclude t+sN uniformly in e:

1. Let c_j be the n-bit vector of carries into the jth ternary digit within the base-q positions. Guess c_0 with bit zero equal to zero; its other bits are the base-q carries from the preceding positions. The required terminal vector is c_e=c_0 shifted right one bit, since no carry leaves the highest base-q digit.
2. At layer j, use T=A when j=0 and T=B otherwise. Choose r_j in {0,1,2}; compute w_i=T_i+r_j+(c_j)_i, output digit w_i mod 3, and next carry bit floor(w_i/3). Retain the transition only if its output vector is a sum of two supported intervals.
3. Track whether any digit r_j is nonzero and whether any is not 2. Both flags must be true for a legal s (1<=s<=q-2). Track depth capped at two to restrict e>=2. After the first A transition, the B transitions form a finite directed graph on at most 8*2^n states. Reachability to a state with both flags true, depth two, and carry vector c_0 shifted right is exactly existence of a supported alternate for some e>=2.

Every path corresponds to the standard integer addition of t+sN, and conversely every alternate has such a path. Thus nonreachability in this finite graph is a certificate for infinitely many e, not a bounded experiment. The supplied witnesses indexed by all 30 masks at n=5 exclude every accepting state (919 reachable states across the masks and initial carries). The checker output was:

    n=5: 30 masks, all e>=2, 919 reachable states checked
    n=5, e=1: 30 masks
    n=6, e=1: 62 masks
    n=7, e=1: 126 masks
    n=6: 62 masks, seven low-plane patterns checked for all e
    n=7: 126 masks, seven low-plane patterns checked for all e
    PASS

The [Lean certificate](../sims/TernaryPowerWitness.lean) independently reconstructs the integer intervals and counts, checks the seven patterns at n=6,7, the n=5 prime case, and the 30 n=5 witnesses with a finite reachable-set closure check. All four native_decide declarations passed on Lean 4.36.0-rc2; their printed axiom dependencies are propext plus the respective generated native_decide computation axioms. This verifies the finite combinatorial predicates, not a fully formalized version of the analytic proof.

Combining Sections 1–5, J is empty. Hence L=a_0 x and Tr(a_0) is nonzero. QED.

## Scope

All q=3^e and all n>=5 are resolved, including nonprime base fields. As with the characteristic-two result, scalar shifts turn the condition for rank-one bilinear switching into the trace-nonvanishing condition; the only resulting spreads are equivalent to the field spread. This does not classify arbitrary nonlinear parameter labels in characteristic-three prime powers. The remaining original Q3.7 cases are q of characteristic at least five outside previously known results.
