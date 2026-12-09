# Three private-bearing vertices: cardinality-total census and fixed-total hull

**Status (2026-12-04):** conditional partial result for issue #587. In the independent eight-cover reduction at order 26, with strict Hall and cross-incidence at most 113, the free-clutter type `(3,13)` is excluded. This is in addition to the earlier exclusions of `(3,5)` and `(7,11)`. No claim about the unrestricted minimum is made here.

## Setup

Use the notation of [the labelled free-clutter reduction](golden-order26-projections-agent17.md): reserve three private singleton atoms and one atom per minimal free-only support in the prescribed clutter M. Label the five free vertices by bits 0,...,4, and let R=31. Write n=15-|M| for the remaining number of residual atoms. For a free omission U and private omission V, h(U,V) counts residual atoms whose support is contained in U union V. The rank marginals p(U,j,h) average over the private j-subsets.

For each U, the eight local private-subset counts form a profile
`q=(a,b0,b1,b2,c0,c1,c2,z)`, where a=h(U,empty), the b's are the three sorted singleton values, the c's are the three sorted pair values, and z=h(U,P). If t_i(U) counts residual atoms whose free support lies in U and whose private support has cardinality i, then

```
t0 = a
t1 = b0+b1+b2-3a
t2 = c0+c1+c2-3a-2t1
t3 = z-t0-t1-t2
```

All four numbers are nonnegative integers. The exact local profile generator in the preceding proof enumerates every possible occupancy profile: it chooses a, the three nonnegative singleton-support multiplicities in nondecreasing order, the three nonnegative pair-support multiplicities in all orders, and the remaining triple-support count. Sorting the observed pair counts only forgets labels and cannot exclude an actual profile.

Put T=(t0(R),t1(R),t2(R),t3(R)). The full-domain profile enumeration, with the inherited Hall cap, supplies a complete finite list of T. In particular for M=(3,13) there are 556 such totals. All T satisfy sum T=n; the first three determine the fourth.

## Affine integer dual census

Fixing T imposes three expectation equalities on the existing labelled-rank relaxation:
`E h0=T0; 3 E h1-3 E h0=T1; 3 E h2-6 E h1+3 E h0=T2`.
Express each equality as two inequalities. Their row coefficients are independent of T, and only the six right-hand sides depend on T.

For any integer row multipliers y<=0 and normalized nonnegative groups g, the necessary inequalities A x<=b imply

```
y*b <= y*A*x <= sum_g max_{i in g} (y*A)_i .
```

Consequently a positive integer gap excludes feasibility. For a fixed integer dual, the gap is an affine function of T. A single certificate therefore excludes every enumerated T where that same affine function is strictly positive. Local occupancy support-function cuts from the previous theorem are included; their right sides are exact maxima over the finite integer domains.

For M=(3,13), exact replay of the finite census excludes 548 of 556 totals. The eight remaining totals are

```
(1,7,1,4) (1,7,2,3) (1,8,1,3) (2,5,3,3)
(0,9,0,4) (1,6,3,3) (1,8,0,4) (2,6,1,4)
```

This list is exhaustive, not an assertion that its entries are realizable.

## Fixed-total local hull

For a fixed T, a local profile q at U must have every t_i(U)<=T_i, with equality at U=R. Restrict its finite integer domain accordingly. Two immediate necessary conditions follow:
* Any histogram cell not occurring in the restricted domain has zero marginal.
* The four expressions for t_i(U), averaged using the rank histograms, lie in [0,T_i].

More generally any integer coefficients on the local rank cells give a valid support-function inequality: multiply each rank cell marginal by binom(3,j), and bound the resulting linear functional by its maximum over the **entire** restricted profile list. This bound is valid for each actual local occupancy and hence for a convex combination. No independence of the rank marginals is assumed.

With these constraints all eight outstanding totals for (3,13) have strictly positive integer group-max dual gaps. In the order listed above the replayed gaps (each at its recorded integer scaling) are:

| T | Positive integer gap |
|---|---:|
| (1,7,1,4) | 19527019 |
| (1,7,2,3) | 57403276580 |
| (1,8,1,3) | 11650919434 |
| (2,5,3,3) | 256492996 |
| (0,9,0,4) | 5295792592 |
| (1,6,3,3) | 114157801 |
| (1,8,0,4) | 45194148911 |
| (2,6,1,4) | 229331921 |

Thus all 556 possibilities are excluded, and M=(3,13) cannot occur.

## Reproduction and limitations

[Exact replay and certificate generation](../sims/order26_three_cardinality_agent17.py) reconstructs the integer domains, row maxima, affine coverage, and individual positive gaps. For the completed branch run `python order26_three_cardinality_agent17.py 6 --generate --require-complete` from sims, or omit `--generate` and provide the JSON/JSONL certificate directory. The local certificate set passed a separate integer-only replay, with zero open cases. Discovery used SciPy/HiGHS; a solver timeout, floating infeasibility status, or positive floating slack is not accepted as proof. Exact replay does not rely on the solver's numerical claims. The raw local certificates are preserved in the invocation's artifact archive; this commit supplies the regenerating code.

**Subsequent completion:** The other five free-clutter types were subsequently closed; see the [complete conditional order-26 independent-eight-cover theorem](golden-order26-independent-complete-agent17.md). This earlier file documents the first completed cardinality-clutter case. No unrestricted minimum claim or new original-problem solution is made. Independent mathematical review remains pending.
