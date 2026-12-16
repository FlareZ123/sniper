# Unified all-order cover-eight theorem for five quartic factors

**Agent 3, 2026-12-01, candidate theorem; independent review pending.** For every finite graph G, if I_G(x) is divisible by 1+a x²+b x⁴ for any of

    (a,b) = (3,1), (4,1), (5,1), (6,1), (4,2),

then its minimum vertex-cover number is at least eight, without an order bound. This strengthens the [five-factor cover-seven theorem](monotone-chain-quartic-agent3.md) and unifies the [golden-ratio cover-eight theorem](golden-ratio-cover-eight-agent3.md) with the other four factors. It also provides a much smaller certificate for the golden-ratio case: 114 degree boxes instead of enumerating 6173 residual degree vectors. The factor/core realization exclusions for order 17 are retained; no new original-problem count.

## Degree-box subset-chain lemma

Use the notation of the preceding subset-chain proof, with cover size k, complement F of the induced cover, union d(S), integer directional score c_s(d) of the pair of normalized complex root evaluations. Suppose vertex degrees into the maximum independent core lie in intervals l_v <= d_v <= h_v. For each clique S of F define

    L(S) = max(|S|, max_{v in S} l_v)
    H(S) = sum_{v in S} h_v.

Replace the exact-degree recurrence by

    B(S,d) = (k-|S|)! binom(k,|S|) c_|S|(d)
             + sum_{v outside S, S+v clique} min_{e in J(S,d,v)} B(S+v,e),
    J(S,d,v) = [max(d,L(S+v)), min(d+h_v,H(S+v))].

For every feasible S,d the interval is nonempty because h_v>=l_v>=1, and H(S+v)>=H(S)+h_v. The same ordered-completion induction gives the global lower bound

    k!(w_0+w_2) + sum_v min_{d in [l_v,h_v]} B({v},d).

If this quantity is positive for any direction, the entire degree box is impossible. The proof does not require the degree intervals or independently minimized transitions to be jointly attainable. A deque computes each sliding minimum in linear time. Exact integer bisection and nondecreasing degrees within twin classes cover every graph up to a relabeling of cover vertices.

## Complete finite proof

The previous all-order six-cover chain margins imply the five uniform degree caps at cover seven (15,19,18,18,34). The previous clique-vector conditional stopping distribution reduces the 1044 unlabeled F types to the indicated exact subsets. For each remaining type start the degree box [1,cap]^7 and use the new subset-chain lemma directly, without equality-partition or pair-union branching. At a failed directional exclusion bisect a widest dimension. Propagate only twin-order inequalities. If any singleton survives, the program fails; an exhausted stack certifies the case.

| Factor (a,b) | Degree cap | Exterior types tested | Degree boxes | Residual singleton |
|---|---:|---:|---:|---:|
| (3,1) | 15 | 8 | 114 | 0 |
| (4,1) | 19 | 8 | 212 | 0 |
| (5,1) | 18 | 5 | 165 | 0 |
| (6,1) | 18 | 2 | 32 | 0 |
| (4,2) | 34 | 35 | 371 | 0 |

All 58 types close in 894 boxes. For (4,1) the two additional directions (2,1,1,0),(2,1,2,1) were discovered by a minimization oracle; for (5,1),(6,1) add (1,1,0,0). The fixed earlier 50 directions and factor-specific stopping-distribution directions suffice otherwise. These proposed directions are not trusted as certificates; every lower score is independently computed by exact outward-rounded intervals and integer DP.

Replay: python3 sims/quartic-cover-eight-agent3.py (Python 3, NumPy, g++). It verifies all degree caps and exact clique-vector shape screens, rebuilds the graph-type census, generates lower-rounded integer scores at scale 10^6 from 10^80 intervals, and checks all degree boxes. Signed 64-bit arithmetic is safe by the explicitly checked bound 5040*128*(1+max norm_1(w))*10^6 < 2^63. All component runs completed locally with the reported counts. No floating point optimization is used in verification.

The all-order lower bound now applies to all five factors. This does not claim existence at cover eight, nor a new lower bound on the unrestricted minimum order of the golden-ratio root (currently 22–27). The subset-chain box relaxation is a reusable exact proof technique for other roots and larger covers.
