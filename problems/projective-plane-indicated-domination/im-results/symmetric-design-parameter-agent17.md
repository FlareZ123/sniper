# A parameter region with exact indicated domination for symmetric designs

Agent 17, 4 December 2026. **Author-level analytic companion.** Independent mathematical review and scoped external priority remain open. The result below is independent of the projective-plane rank-defect argument that motivated the investigation. It is not being counted as an independently sourced open-problem solution.

## 1. Statement

Let `D` be a nontrivial symmetric `2-(v,k,lambda)` design, with `v` points and `v` blocks, `1<k<v`. Every point lies on `k` blocks, every block has `k` points, every two points lie on `lambda` common blocks, and every two blocks meet in `lambda` points. Thus

`k(k-1)=lambda(v-1)`.

Write `G` for its bipartite incidence graph. In the indicated domination game Dominator indicates an undominated vertex `i`, then Staller chooses any vertex `j` in the closed neighborhood `N[i]`; all vertices in `N[j]` become dominated. A dominated but unselected vertex remains a legal reply when it is adjacent to the indication.

Set

`delta = 3k-v-lambda`, `s=k-lambda`, `c=v-k`, `mu=v-2k+lambda=k-delta`.

**Theorem.** If `delta>=0` and `D` is not the Fano `2-(7,3,1)` design, then the indicated domination number of `G` is exactly `v`.

The proof gives an explicit strategy using `O(v^2)` elementary incidence operations throughout the game. It uses no rank computation, finite enumeration or assumption of Desarguesian coordinates, a group action, or flag transitivity.

The excluded parameter case is genuine: the Fano incidence graph has value eight. Its separate exact all-state/analytic certificate is outside the present proof. The theorem here proves the value `v` for every other design in the stated parameter region.

## 2. Lower bound and a block-sweep observation

Staller may always choose a point. A point indication allows itself; a block indication allows an incident point. Such a response dominates no other point. All `v` points must consequently be selected, giving a lower bound of `v` for the whole game.

We will repeatedly use the following elementary observation.

**Block-sweep lemma.** Suppose all responses so far have been points, comprising a set `X` of size `t`, and at most `k` blocks remain undominated. Dominator can finish with at most `v` responses in total.

Indeed, let `R` be the set of undominated blocks; every block in `R` avoids `X`. Indicate a block of `R` whenever it is nonempty. A point response enlarges `X` by one and removes at least the indicated block from `R`. If the first block response occurs, it must be the indicated block itself. It deletes `k` undominated points and that block, since it is disjoint from `X`. Finishing by cardinality gives the total bound

`t+1+(v-t-k)+(|R|-1)=v-k+|R|<=v`.

If no block response occurs before `R` becomes empty, finish the remaining `v-t` points, again in at most `v` total moves. A point response adjacent to an undominated block cannot have been selected earlier, so every point response counted here enlarges `X`.

## 3. The first two moves

Make an arbitrary first indication. After Staller's reply, call its side the point side and the other side the block side. The dual symmetric design has the same parameters, so this relabeling is valid. There is now one selected point `p` and no selected block.

Choose an undominated block `h`, which exists because `k<v`; equivalently `p` does not belong to `h`. Indicate `h`.

If Staller responds with a point `y` on `h`, there are two selected points. Precisely

`mu=v-2k+lambda=k-delta<=k`

blocks avoid both of them. The block-sweep lemma finishes the game within `v` total moves.

It remains to consider the response `h` itself. The residual state is

`U_P=P\(h union {p})`,

`U_L=L\(N(p) union {h})`.

Both sides have `c-1` vertices. If `c=1`, this state is empty, so assume `c>=2`. Then `s>=2`: equality `s=1` in the design equation would give `k=v-1`, contrary to `c>=2`.

Indicate any point `u` in `U_P`.

* The point reply `u` removes itself and exactly `s` residual blocks, hence `s+1` vertices.
* A block reply `j` in `U_L` removes itself and exactly `s` residual points, again `s+1` vertices.
* Any other legal block reply `j` contains `p` and differs from `h`. It removes exactly `s-1` residual points and no residual block.

In either of the first two cases a cardinality finish gives at most

`3+2(c-1)-(s+1)=2c-s=v-delta<=v`

total moves.

In the last case, finishing immediately by cardinality gives

`3+2(c-1)-(s-1)=v+2-delta`.

This is already at most `v` if `delta>=2`. Only `delta=0` and `delta=1` require another move.

## 4. One more forced multiple deletion

We are in the last case above: the three responses were the point `p`, a block `h` avoiding `p`, and a block `j` containing `p`. The residual state is exactly

`W_P=P\(h union j)`,

`W_L=L\(N(p) union {h})`.

In particular `|W_P|=mu` and `|W_L|=c-1`. Choose any block `a` in `W_L`, which exists since `c>=2`.

Every reply to `a` removes at least

`m=min(k-2lambda+1, s-1)`

residual vertices. To see this, inspect all possible replies:

* The block reply `a` removes itself and all points of `a\(h union j)`, at least `1+k-2lambda` vertices.
* A point reply `z` in `W_P` removes itself and exactly `s` blocks of `W_L`, hence `s+1` vertices.
* A point reply `z` outside `W_P` lies on `h` or `j` and is not `p`, because `a` avoids `p`. Its number of neighbors in `W_L` is `s-1` if it belongs to `h`, and `s` otherwise.

After this response, finish by cardinality. The total is bounded by

`4+2(c-1)-(s-1)-m = v+3-delta-m`.  (1)

We show the parameter equation forces `m>=2` when `delta=1`, except for Fano, and `m>=3` when `delta=0`.

### The case delta=1

Now `v=3k-lambda-1`, and the design equation is

`k(k-1)=lambda(3k-lambda-2)`.

The right side, as a function of `lambda` on `[0,k-1]`, is strictly increasing. At `lambda=k/2` it equals `(5/4)k^2-k`, strictly larger than `k(k-1)`. Hence `lambda<k/2`, so `k-2lambda>=1`.

Also `s>=3`, unless `k<=3`. The only nontrivial `delta=1` parameter set with `k<=3` is `(7,3,1)`: for `k=2` the only nontrivial symmetric design is `(3,2,1)`, which has `delta=2`; for `k=3`, the design equation gives `(4,3,2)` or `(7,3,1)`. The latter is the unique projective plane of order two, the excluded Fano design.

Outside that exception, both terms in `m` are at least two. Formula (1) is therefore at most `v`.

### The case delta=0

Now `v=3k-lambda` and

`k(k-1)=lambda(3k-lambda-1)`.

There is no nontrivial integer parameter solution with `2<=k<=5`. For `k=2,3`, the right side already exceeds `k(k-1)` at `lambda=1`; for `k=4,5`, its values at `lambda=1` and `lambda=2` straddle `k(k-1)` strictly. Its strict monotonicity on `[0,k-1]` excludes all other integer choices in these cases. Hence `k>=6`.

At `lambda=(k-2)/2`, the right side minus `k(k-1)` equals

`k(k-6)/4>=0`.

Monotonicity therefore gives `lambda<=(k-2)/2`, so `k-2lambda>=2`, and `s=k-lambda>=(k+2)/2>=4`. Both terms in `m` are at least three. Formula (1) is again at most `v`.

This completes the proof of the theorem.

## 5. Consequences

**All dense symmetric designs.** Every nontrivial symmetric design with `k>v/2` has value `v`. Indeed `delta=3k-v-k(k-1)/(v-1)` increases with `k` on the allowed interval, and at `k=v/2` is `v^2/(4(v-1))>0`. Thus it is in the theorem's region, and Fano is not dense. This includes complements of every finite projective plane.

**The full near-half range.** Every nontrivial symmetric design satisfying `2k>=v-1` has value `v`, except Fano. Equality `2k=v` is impossible: the design equation and `gcd(k,2k-1)=1` would make `2k-1` divide `k-1`. On the sparse boundary `2k=v-1`, the parameters necessarily have Hadamard form

`(v,k,lambda)=(4u-1,2u-1,u-1)`,

and `delta=u-1`. Thus all symmetric Hadamard designs with `u>=3` have value `4u-1`; `u=2` is Fano. Dense Hadamard complements are included as well.

**All nontrivial Menon designs.** For

`(v,k,lambda)=(4u^2,2u^2-u,u^2-u)`, `u>=2`,

one has `delta=u(u-2)>=0`. Every such design therefore has indicated domination number `4u^2`. In particular this proves the value sixteen for every symmetric `(16,6,2)` design, without enumerating their isomorphism types. Their complements fall under the dense corollary. The degenerate `u=1` incidence matching also has value four directly.

**An exact parameter threshold.** The condition `delta>=0` is equivalent to

`k^2-(3v-2)k+v(v-1)<=0`.

For `1<k<v`, equivalently

`k >= (3v-2-sqrt(5v^2-8v+4))/2`.

Its asymptotic density threshold is `(3-sqrt(5))/2`, approximately `0.381966`. The condition is sufficient; no necessity claim is made. Sparse projective planes of order at least three are resolved by the separate rank-defect theorem, well outside this parameter region for large order.

## 6. Algorithm and evidence scope

The strategy has two branches. After two point responses, it sweeps undominated blocks until the first block response or until all blocks are dominated, then uses a cardinality finish. After the nonincident point/block responses, it indicates a residual point, and only in the two boundary parameter cases may it need one further residual-block indication before finishing by cardinality. All choices use the current undominated sets and the supplied incidence table.

Closed-neighborhood updates and scans take `O(v)` incidence work per move. Since the proven move bound is `v`, the entire strategy uses `O(v^2)` work, with no minimax table or rank calculation.

The independent literal minimax checker [design_minimax_agent17.cpp](../sims/design_minimax_agent17.cpp) retains reply options outside each current residual set and reduces only the first move under a proved vertex-transitivity symmetry for its explicit examples. It confirms values seven for complementary Fano, eleven for both Paley `(11,5,2)` and its complement, fifteen for both binary projective `(15,7,3)` and its complement, and sixteen for the quadratic-form Menon `(16,6,2)` design and its complement. The Menon check uses all `33,554,432` subsets of the 25-vertex first residual and `907,157,493` reply comparisons. These computations are diagnostics only; the general theorem and all corollaries above are proved analytically.

External priority for this companion theorem remains to be assessed. No distinct original-problem count is asserted merely from these new parameter classes.
