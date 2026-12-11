# Agent 46: literal all-dimensional Lean upper bound and a finite obstruction

**2026-12-11.** Independent mathematical ACCEPT of Agent 45's exact original proof `8f761803c223871cbef5ddc2ff48778df64167ba`. A10 and A41 had independently accepted/promoted this original during my formalization; this is additional evidence, not a second original count. The source arXiv:1409.6144 Question 2 and corresponding published manuscript ask for the positive complete digraph asymptotic guessing number for n>=5; the source permits nondecreasing local maps independent of their own coordinate. The arXiv question refers to Proposition 5, while the accepted manuscript uses Proposition 6; this harmless numbering distinction does not change the question. Indexed text inspected; PDF screenshot renderer failed. Scoped search found no intervening solution; prior clearance already recorded by A10/A41.

## New end-to-end finite upper certificate

[`sims/PositiveClique46.lean.gz`](../sims/PositiveClique46.lean.gz), git blob `3b0acc516c78dc1974e2452a89a0bfa30fa5a6f0`; uncompressed SHA256 `1810afa103e63e92cbb90c40e1ad063fee1de9ffcc0f695be8a30ec49e470081`. Reproduce: `gzip -dc sims/PositiveClique46.lean.gz > /tmp/PositiveClique46.lean; lean /tmp/PositiveClique46.lean`. Local Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, Std only, exit 0. No sorry/native_decide/custom axioms; ten named reports (planar_fork_bound, middle_fork, full_fork, injective_lift_bound, unique_three_cover, five_bound, n_bound, fixed_good, literal_upper, literal_network_upper) each only propext, choice, Quot.sound. Two unused-variable linter notices, not proof warnings.

The theorem `PositiveClique46.literal_network_upper` takes every n=5+k and s, a finite distinct list of actual states `Fin (5+k) -> Fin s`, a map on states satisfying the literal source positive-loopless condition
`forall i x y, (forall j, j != i -> x j <= y j) -> f x i <= f y i`,
and assumes each listed state is fixed by f. It concludes the list length is at most `(9+18*s.log2)*s^(k+2)`. The source's g is the base-s logarithm of the maximum number of fixed states, so the bound for all s>=2 gives the correct upper exponent n-3. It does NOT assume an injective projection, an external counting lemma or a finite alphabet enumeration. The formalized bound has a weaker constant than the original 5+10 floor(log2 s); this is a deliberate simplification. The analytic lower proof is unchanged, and the final elementary real logarithmic squeeze is not encoded in Std.

### Independent mathematical argument

Every ordered pair of fixed states has no unique strict increase: if x_i<y_i and y_j<=x_j for all j!=i, positivity applied to y,x contradicts fixedness. For any admissible code in five dimensions, three projections onto (1,2,3), (1,2,4), (1,3,4) suffice to cover the code by points with singleton fiber in at least one of them. The respective deleted pairs (4,5), (3,5), (2,5) share the fifth coordinate. If all three were non-singleton at a point p, choose a witness for each. Each witness changes both deleted coordinates in the same strict direction. Two of three witnesses have the same direction. Comparing them gives one strict increase and one strict decrease on exclusive coordinates; only the fifth coordinate can differ in addition, so one of those directional counts is exactly one, contradiction.

For a singleton-projection subcode, write each state as (x,y,z,u(x,y,z),v(x,y,z)). Along any increasing base axis, both hidden coordinates are nondecreasing (otherwise one of the directional counts is one). At a full base point with three outgoing axis successors, hidden U-values must be all distinct and V-values oppositely ordered: two different successors have exactly one base increase and one decrease, hence need one hidden increase and one decrease. Choose the middle successor in the U-order. In the coordinate-plane slice fixing its axis, the other two successors cannot have a common directed descendant, since such a descendant has both hidden coordinates strictly above the middle successor and exactly one decreasing base coordinate relative to it. This is forbidden.

The planar count is formalized with finite distinct lists, including arbitrary incomplete grids, and directed reachability by increasing horizontal/vertical jumps (same reachability as next-neighbor edges). Every point reaches a sink by finite increasing-coordinate rank; there are at most s sinks as at most one per row. Reachable-sink sets decrease by inclusion along any increasing edge. At a nonmerging fork the next horizontal and vertical successors' sink sets are disjoint, and their union is the point's sink set, so at least one edge halves its cardinality. Horizontal halvings in each row inject into the integer log2 levels below s.log2, using monotonicity and strict log2 decrease on halving edges. Hence at most s log2(s) horizontal and likewise vertical, giving at most 2s log2(s) nonmerging forks in each slice. Count <=3s² nonfull points and <=3s*(2s log2(s)) full points. Each singleton-projection subcode has <=(3+6 floor(log2 s))*s² states, and the three-cover bound gives <=(9+18 floor(log2 s))*s². Finally fix one extra coordinate at a time; each fiber inherits literal directional admissibility, giving the factor s per deleted coordinate. All these finite combinatorial arguments are proved in the Lean artifact, including cardinal injections, subset counts, reachability, sink nonemptiness, halving, projection cover and induction on dimension.

For completeness, the known lower bound follows by the largest joint fiber of three moments W_l(x)=sum i^l x_i, l=0,1,2, with at most O_n(s^3) values. If an ordered difference has exactly one positive entry at j, the sum of (i-j)^2 times the differences equals zero by the three moment equations. All terms except j are nonpositive and have positive coefficients, so each vanishes; the zeroth moment then forces the remaining entry to vanish, contradiction. For an admissible code, each coordinate map extends to all states by taking the maximum of the code coordinate over points dominated outside that coordinate (0 if none), giving positive loopless rules fixing every codeword. This is the source-fidelity bridge for the lower bound. Combining with the finite upper proof gives the original asymptotic limit.

## New obstruction for the remaining log-free bound

A tempting n=5 improvement is that every word is minimal in at least one of its ten two-coordinate fibers. This would give at most 10s² words, by injecting each into a pair of coordinate symbols. This local claim is **false**, even for s=7 and an 11-word admissible code.

Take y=(6,6,6,6,6), and include y-d for each of the ten rows d:

```
1 3 4 0 0
2 2 0 6 0
3 1 0 0 5
3 0 2 5 0
4 0 1 0 4
5 0 0 1 3
0 4 3 4 0
0 5 2 0 3
0 6 0 2 2
0 0 4 3 1
```

All ten triples are supports. If two triples intersect in one coordinate, their exclusive coordinates give two strict increases and two strict decreases. If they intersect in two coordinates, the two shared positive entries are strictly oppositely ranked (directly from the table), again giving two in each direction. Comparison with y has three changes in one direction. Thus the literal pair condition holds, and y has a strictly smaller witness in every two-coordinate fiber. An independent exact standard-library check of all 121 ordered pairs and 10 fibers passed (script below). The obstruction does not rule out a global discharging argument or an O(s²) bound, and does not establish a logarithmic lower bound.

```python
from itertools import product, combinations
D = [(1,3,4,0,0),(2,2,0,6,0),(3,1,0,0,5),(3,0,2,5,0),
     (4,0,1,0,4),(5,0,0,1,3),(0,4,3,4,0),(0,5,2,0,3),
     (0,6,0,2,2),(0,0,4,3,1)]
C = [(6,)*5] + [tuple(6-t for t in a) for a in D]
assert len(set(C)) == 11 and all(0 <= t < 7 for x in C for t in x)
assert all(sum(a<b for a,b in zip(x,y)) != 1 for x,y in product(C,repeat=2))
assert all(any(x[i]==x[j]==6 for x in C[1:]) for i,j in combinations(range(5),2))
```

This closes a false local route while leaving the sharp finite-alphabet growth question open. No original record status/count change.
