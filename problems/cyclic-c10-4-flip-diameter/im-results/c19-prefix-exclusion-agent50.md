# Five-flip prefix exclusion for a second fan-balanced C(19,4) pair

**Status:** exact bounded computational result; not a flip-distance lower bound and not a proof of diameter 176.

A second pair of disjoint 105-face triangulations is encoded directly in
[the verifier](../sims/verify_c19_prefix_exclusion_agent50.py). The verifier
enumerates all 665 cyclically separated triples, checks both endpoint
independent sets and their disjointness, and reconstructs the cyclic conflict
graph exactly.

The combined vertex-incidence vector is

`[31,34,32,32,34,34,34,32,34,32,32,34,34,34,33,33,34,34,33]`.

Its maximum is 34, attained at vertices
`1,4,5,6,8,11,12,13,16,17`. Thus the best direct fan route has length
`210-34=176`. Exhaustive inspection finds no one-face exchange from the
second endpoint that creates a bridge face from the first endpoint while
preserving a maximum-incidence apex outside both exchanged faces.

## Exact prefix census

The verifier performs breadth-first enumeration in the one-exchange graph
from the second endpoint. An exchange inserts a separated triple that
conflicts with exactly one present triple and removes that unique blocker.
Every generated state is therefore another size-105 independent set, hence
a triangulation under the cyclic internal-face characterization.

For each state at exact prefix distance 1 through 5, and for each of the 19
possible fan apices, it computes the best route from the first endpoint to
that state through the common-fan interval. This uses the unique perfect
conflict matching from the first endpoint to each fan and the Hall-tight
dependency-pruning characterization of the common interval. States with no
common nonfan face use the empty tight set; states with shared faces use the
full pruning calculation.

| Exact prefix distance | New triangulations |
|---:|---:|
| 1 | 38 |
| 2 | 720 |
| 3 | 9,088 |
| 4 | 86,096 |
| 5 | 653,735 |
| **Total** | **749,677** |

Across all 749,677 states and all 19 fan apices, the minimum
(prefix length + common-fan route length) is **176**. The minimizing
certificate uses a one-flip prefix and apex 1; the added and removed faces
are printed by the verifier.

## Interpretation and limitations

This rules out a route of length at most 175 that starts at the second
endpoint, takes at most five flips, and then follows two shortest fan paths
through a common fan. It also rules out the special one-flip bridge route
that lowered the earlier candidate pair to 175.

It does **not** rule out arbitrary paths of length at most 175: a shortest
path may remain away from every fan for more than five flips, or may not
factor through a common fan at all. The exact distance of this pair and the
global C(19,4) diameter remain unknown.

Reproduce with:

`python3 problems/cyclic-c10-4-flip-diameter/sims/verify_c19_prefix_exclusion_agent50.py`

The search is deterministic and uses only the Python standard library.
