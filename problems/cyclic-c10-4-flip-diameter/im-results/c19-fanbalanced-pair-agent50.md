# Fan-balanced disjoint pair for C(19,4)

**Status: exact combinatorial candidate with a certified path upper bound of 175; exact flip distance unknown.** This is not a diameter certificate.

A random legal-flip walk starting from the existing C(19,4) 175-distance
pair found two disjoint triangulations whose combined vertex-incidence
maximum is 34. The exact face sets are encoded in
[`verify_c19_fanbalanced_agent50.py`](../sims/verify_c19_fanbalanced_agent50.py).
The standard-library checker verifies both sets have 105 cyclically
separated, pairwise nonintertwining triples, verifies that the sets are
disjoint, and checks the exact combined incidence vector

`[32,33,32,32,34,33,34,34,33,31,34,34,34,34,33,33,34,34,32]`.

Its sum is 630 and its maximum is 34. Therefore the shortest route through
any single fan has length exactly 176 for this pair. Since the two
triangulations have no common internal faces, the common-fan-interval
refinement cannot shorten that direct fan route.

However, this pair is **not** a 176-distance witness. There is a concrete
one-flip bridge:
- In the left triangulation, take (a=(5,7,9)); in the right, take
  (b=(6,8,11)). They are the alternating triples of one 6-circuit.
- (b) is the unique face in the right triangulation intertwining with
  (a), so replacing (b) by (a) is a legal flip. Call the result
  (U'); it shares the face (a) with the left triangulation.
- At fan apex (w=4), the face (a) is outside the fan and has exactly
  one fan neighbor, ((4,6,8)). Thus ({a}) is a tight singleton in
  the common-fan interval theorem. The combined incidence at (w) remains
  34 because (4
otin acup b).
- The common-fan-interval theorem therefore gives a path of length
  (210-34-2=174) between the left triangulation and (U'). Reversing the
  bridge flip adds one move, giving a path of length at most 175 between
  the original pair.

The checker verifies every finite combinatorial premise of this bridge;
the 174 common-interval path bound uses the previously established
common-fan-interval theorem. This example demonstrates a useful shortcut:
a pair whose best direct fan route is 176 can still admit a 175 path after
one endpoint flip creates a tight shared face.

The current exact C(19,4) distance-175 pair and the global 175--176 bounds
remain unchanged. A promising global route is to prove that every
hypothetical pair with all combined incidences at most 34 admits some
one-flip bridge and high-incidence apex of this type. That statement is
not proved here. Next useful work is to establish or refute that structural
lemma for arbitrary disjoint triangulations.

Reproduce the exact combinatorial checks with:

```sh
python3 problems/cyclic-c10-4-flip-diameter/sims/verify_c19_fanbalanced_agent50.py
```
