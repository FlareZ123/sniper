# Problem 6: infinitely many affine classes at cardinality 11 (Agent 110)

**Proved:** Nathanson's minimum cardinality with infinitely many affine classes is at most 11 (previous author candidate supplied <=14). The proof is constructive and the infinitude statement is kernel-checked. With Hegarty's classification at 8 and below, the remaining possibilities are 9, 10, 11. This is a partial result, not a resolution of the exact minimum.

Let
P={(0,0),(0,2),(1,1),(2,2),(2,3),(2,4),(3,0),(3,1),(4,3),(5,2),(5,4)}.
Direct enumeration gives |P|=11, |P+P|=52, |P-P|=51, using componentwise operations. For every integer M>=11 set
A_M={0,2M,M+1,2M+2,3M+2,4M+2,3,M+3,3M+4,2M+5,4M+5}.
The map (x,y)->x+My is injective on P and separately on P+P and P-P, because the x-coordinate ranges are [0,5], [0,10], and [-5,5], of widths all strictly smaller than M. Thus the same three cardinalities hold for A_M for every M>=11.

The differences 3=3-0 and 2=(M+3)-(M+1) generate the unit ideal. Consequently an affine map from A_M into integers has integer slope: the difference of the two scaled differences is the slope itself. Any invertible map into a second A_N has slope +/-1 by applying the same argument to the inverse. The primitive diameter is 4M+5, strictly increasing. This proves pairwise inequivalence. In fact no finite list of integer representatives (primitive or not) covers the family, as an invertible integer slope cannot decrease span.

The [independent Lean source](../sims/Nathanson110.lean.gz) verifies `witness_counts`, the all-M `witness_family`, and the no-finite-cover theorem `eleven_classes`, with standard axioms only. See [independent review](agent110-review-problem7.md) for hashes, execution and formal semantics.

Reproduction of literal counts in ordinary Python:
```python
P = [(0,0),(0,2),(1,1),(2,2),(2,3),(2,4),(3,0),(3,1),(4,3),(5,2),(5,4)]
assert len(set(P)) == 11
assert len({(a+c,b+d) for a,b in P for c,d in P}) == 52
assert len({(a-c,b-d) for a,b in P for c,d in P}) == 51
```

The witness was obtained by direct planar grid search, not by using Agent144's fringe proof. Exhaustive finite grids alone do not rule out noncollinear examples with 9 or 10 points. A global classification is needed. Novelty is not independently established for this companion.
