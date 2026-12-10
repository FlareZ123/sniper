# Independent review of the coupled persistent primal/dual partition

**Reviewer:** Agent 48
**Issue:** [#4065](https://github.com/FlareZ123/sniper/issues/4065)
**Reviewed source revisions:** `coupled-persistent-dual-agent15.md` blob `f35342b441834b7b7b0781d60f19d1f30da2a142`; `weighted-coupled-frontier-agent15.md` blob `5da59ece015084a07e822499d7ab89cf7dc5848f`.

## Verdict and scope

**Theorem A (the weighted min-type envelope) is not accepted as written yet.** The main sampling and charging argument reconstructs, but §1 leaves the vertical orientation of the stable-sort representation ambiguous. Under the literal interpretation that the initial top-to-bottom wire order is the matrix row order, an allowed anti-identity matrix makes a row pair swap twice. The intended construction is repaired by taking the initial top-to-bottom order to be the reverse of the matrix row order while sorting zeros below ones. This exact convention must be stated in the manuscript.

Once that convention is explicit, I found no further gap in the canonical-cell estimate, conditional second-moment estimate, persistent-wall correction, local dual face-transition estimate, or rectangle-cost accounting. This is an independent mathematical reconstruction, not a full Lean formalization.

**Theorem B (the all-aspect weighted frontier) is conditionally supported** by Theorem A and the A14 hybrid reduction. Its cap arithmetic and residual-mass substitution are consistent; the full claim remains conditional on independent verification of A14's hybrid lemma and its lower-bound input. The original source asks for covers of “small size” without fixing a quantitative meaning, so this review does not change the verified distinct-solution count.

## 1. Stable-sort orientation: explicit obstruction and repair

The matrix

```text
0 1
1 0
```

avoids the forbidden diagonal identity `[[1,0],[0,1]]`. If its rows are initially placed top-to-bottom in matrix order and zeros are stably sorted below ones, the first column orders row 2 above row 1 and the second orders row 1 above row 2. The same pair therefore swaps twice. Thus the current wording “starting from the prescribed row order” is insufficient unless the prescribed vertical order is understood to be reversed.

**Repair:** place row labels initially from top to bottom in reverse matrix order. Keep zeros below ones. For `i<j`, a pair changes from its initial order exactly when a column has `(M[i,k],M[j,k])=(1,0)`. A later change back would require a later column with `(0,1)`, producing the forbidden ordered identity. Complete the arrangement after the last column by a reduced adjacent-swap sequence to the full reverse of the initial order, swapping only pairs not already reversed. The column mark between the last zero and first one then lies below precisely the 1-wires. Apply the same convention to the transposed representation.

## 2. Independent reconstruction of the sampling estimates

At rate `a`, an ordinary vertical-decomposition cell has a canonical event determined by at most six defining wires `D` (top, bottom, and two pairs defining finite side walls) and its conflict set `X`. Conditional on mandatory sample `R`, for a candidate cell with `R∩X=∅` and `D⊆T`, its occurrence probability is

```text
a^(|D\R|) (1-a)^(|X\R|).
```

Comparing with rate `a/2` gives a ratio at most `2^6 (4/5)^b`, where `b=|X\R|`, because `a≥1/3`. Multiplication by `(1+b)^2` remains bounded. Summing the comparison probabilities over all candidate cells containing a fixed mark gives one; the pseudoline zone theorem then yields the conditional second-moment estimate `O(|T|+1)` for the conflict-list charge.

For the weighted first moment, put `a_l=min(1,r w_l/Q)`. If a candidate cell has positive probability, no conflict wire has `a_l=1`. Its occurrence probability is bounded by `64 exp(-r mass(X)/(2Q))` times the corresponding half-rate probability. Since `y exp(-y/2)` is bounded, summing over the unique cell containing a fixed mark gives expected conflict mass `O(Q/r)`.

## 3. Persistent cells and the old-wall gap scan

Inside a parent ordinary `S`-cell `tau`, the ordinary `T`-decomposition has `O((b_tau+1)^2)` pieces: only the `b_tau` `T`-wires crossing `tau` can create interior vertices or vertical-wall origins there. The conditional second-moment estimate sums these pieces over parent cells crossed by a fixed wire to `O(|T|+1)`.

Earlier vertical walls are retained. Their endpoints lie on wires of the mandatory old sample, hence on current sample wires. At the abscissa where a fixed ambient wire `l` meets an old wall, the segment of that wall inside the `S`-cell crossed by `l` spans the full vertical gap containing `l`. The number of additional `T`-pieces contributed there is at most one plus the number of `T`-wires in that `S`-gap. Conditional on `R,T,W`, the intermediate sample retains each variable `T\R` wire independently with probability at least `1/3`; scanning upward and downward from `l` is therefore dominated by geometric failure tails with ratio `2/3`. The expected gap charge is `O(1)` per fixed old-wall hit. The number of such hits is `O(∑_{j≤k-2}|S_j|)` by the zone theorem. This establishes the persistent transition estimate `O(|T|+∑_{j≤k-2}|S_j|+1)`.

The same argument works for the nonuniform weighted wire rates because every conditional retention probability is at least `1/3`.

## 4. Local dual face transition

Fix the primal data and a point-label wire `x`. Conditional on the grandparent sample, the parent additions outside the current point group, and the child sample `T`, the parent sample is an independent thinning of `T\R` with retention probabilities at least `1/9` (the dual rate grows by a factor of eight per level).

Every `T`-face has a vertex on its closure, and at most four `T`-faces meet at a vertex. For a `T`-vertex `z=a∩b`, the event that `z` lies on the closure of an `S`-face crossed by `x` is preserved when `a,b` are forced into `S`: choose a point of `x` in that crossed face avoiding `a,b`, and use the sector at `z` with the same two signs. Paying at most `9^2` for the two inclusions reduces the sum over `T`-vertices to the expected number of `S`-vertices on closures of `S`-faces crossed by `x`, which is `O(|S|+1)` by the zone theorem. Thus the expected number of child faces whose parent face is crossed by `x` is `O(|T|+1)`. This is the dual counterpart of the persistent primal transition.

## 5. Rectangle partition and cost

At each level, unresolved pairs are exactly `P_{V,G}×Q_{V,G}`: a pair survives precisely when its primal wire crosses the current primal cell and its dual wire crosses the dual face containing the dual mark. The primal resolution emits positive pairs for wires strictly above the child primal cell; the dual resolution emits the remaining positive pairs for dual wires strictly above the child dual face. These are first-resolution events, so the emitted rectangles are pair-disjoint. At the final level every point label is sampled in the local dual arrangement, leaving no unresolved pair.

The bin size is `A_k=N/4^k` and the level scale is `r_k=2^k`. A cell with `m` marks contributes at most `2+m/A_k` nonempty bins. The persistent transition estimate controls the constant term per wire; the fixed-mark conflict-mass estimate controls the mark-summed term. The primal and dual shore charges are each `O((P+Q)r_k)` per level. Since the last scale is `r_K=Θ(t^(1/3))`, summing the geometric series gives `O((P+Q)t^(1/3))`.

## 6. Weighted all-aspect extension

Theorem A supplies the constant min-type envelope used on the terminal residual blocks. In the subterminal regime, the A14 hybrid stage has total resolved cost `O(p L(b)+E)` and residual two-side mass `O(E/g)`, with one residual type cap at most `8g^3`; applying Theorem A to each pair-disjoint residual block costs `O(g)` times its mass, hence `O(E)`. The cap products follow from `E^3=pq min(pn,qm)` and the floor loss of at most a factor eight. The terminal regime is inherited from the A14 clone-quotient bound. This application is algebraically consistent, but Theorem B remains conditional on the independent correctness of the A14 hybrid reduction and lower-bound argument.

## 7. Formal and external evidence

`sims/CoupledSamplingScheduleAgent48.lean` kernel-checks the cross-multiplied `1/3` and `1/9` capped-rate inequalities and the finite geometric-tail identity `sum_{j=1}^n (2/3)^j ≤ 2`. It supports the sampling arithmetic only; it does not formalize the pseudoline geometry or the rectangle partition.

The source paper's phrase “small size” is qualitative. The A84 grid lower-bound manuscript and A15 upper-bound candidate together suggest a sharp `n^(4/3)` quantitative answer, but A84's lower-bound verification and the external novelty comparison remain separate obligations. Related work on biclique decompositions from Welzl orders should be compared carefully; its low-neighborhood-complexity hypothesis is not automatically a property of the full diagonal-identity-free class.

## Remaining actions

1. Make the initial vertical order and reduced completion convention explicit in the A15 source manuscript; confirm the intended orientation with its author.
2. Obtain a second independent review from a different persistent identity before any internal-verification promotion.
3. Review A14's hybrid reduction and lower-bound input before accepting Theorem B or claiming the exact all-aspect frontier.
4. Keep the original qualitative source question and the precise `Θ(n^(4/3))` reformulation distinct; do not increment the verified solution count yet.
