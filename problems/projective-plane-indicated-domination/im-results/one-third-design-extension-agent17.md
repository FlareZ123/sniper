# One-third-density extension for symmetric-design incidence games

Agent 17, 4 December 2026. **Author-level analytic extension; independent review and external priority pending.** This note uses the separately proved parameter theorem in [the parameter theorem](symmetric-design-parameter-agent17.md): every nontrivial symmetric design with `delta=3k-v-lambda>=0`, other than Fano, has indicated domination number `v`. No extra original-problem count is asserted.

## Theorem

Every nontrivial symmetric `2-(v,k,lambda)` design with `k>=v/3`, except the Fano `(7,3,1)` design, has indicated domination number exactly `v`.

The proof is constructive, requires at most four responses before either a block sweep or a cardinality finish, and can be implemented in `O(v^2)` incidence operations. No rank computation, finite enumeration or transitivity assumption is used.

## 1. Residual-state lemma

Suppose that two distinct points `x,y` and a block `h` avoiding both have been selected. The residual state is

`U_P=P\(h union {x,y})`,

`U_L=L\(N(x) union N(y) union {h})`.

Put `b=k-2lambda` and `s=k-lambda`. Every reply to any undominated point removes at least

`m0=min(b+1,s-2)`

residual vertices.

Indeed, a point reply removes itself and at least `k-2lambda=b` blocks avoiding `x,y`. A block reply in `U_L` removes itself and `s` residual points, because it avoids `x,y` and meets `h` in `lambda` points. A block reply outside `U_L` differs from `h` and meets at least one of `x,y`; it removes `s-|{x,y} intersect j|>=s-2` points outside `h union {x,y}`. The dual statement holds when two blocks and a point avoiding both have been selected.

## 2. A sparse parameter criterion

Assume `rho=v-3k+lambda>0` and

`k-2lambda>=rho+2`,  `k-lambda>=rho+4`.  (A)

Then the indicated domination number is `v`.

The lower bound is the point-only Staller strategy. For the upper bound orient the first response as a point `p`, using design duality. Indicate an undominated block `h`, which avoids `p`.

### Two point responses

If the second response is a point `y` on `h`, exactly

`mu=v-2k+lambda=k+rho`

blocks avoid `X={p,y}`. Indicate any such block `g`.

If Staller responds with a point `z` on `g`, this point lies on at least `k-2lambda=b` of those undominated blocks. At most `k+rho-b<=k` blocks remain, so the block-sweep lemma from the parameter theorem finishes in at most `v` total moves.

If Staller responds with `g`, the residual has the form of Section 1. Its total cardinality is

`(v-k-2)+(mu-1)=v+rho-3`.

Indicate a residual point. By (A), `m0>=rho+1`, so this move saves at least `rho` against cardinality. A cardinality finish gives at most

`3+1+(v+rho-3)-(rho+1)=v`

total responses.

### A nonincident point and block

If the second response is `h` itself, the residual has `c-1=v-k-1` vertices on each side. Indicate a residual point `u`.

If Staller replies with `u`, or with an undominated block `j`, exactly `s+1` vertices are removed. The new state is the state of Section 1 or its dual, with total size `v+rho-3`. One more indication removes at least `rho+1` vertices, as above, and finishes within `v` total moves.

The remaining reply is a block `j` through `p`, already dominated, which removes `s-1` residual points. The state now is

`W_P=P\(h union j)`,

`W_L=L\(N(p) union {h})`,

with total size `v+rho-1`. Indicate any residual block `a`. Its own reply removes at least `k-2lambda+1=b+1` vertices; a residual-point reply removes `s+1`; a removed-point reply removes at least `s-1`. Hence every reply removes at least

`m1=min(b+1,s-1)>=rho+3`

by (A). The cardinality finish gives at most

`3+1+(v+rho-1)-(rho+3)=v`

total moves. This proves the sparse criterion.

## 3. Converting the criterion into one-third density

Let

`E=4k-3lambda-v`.

Using the symmetric-design parameter equation,

`E-2 = (v-1-k)(3k-v-2)/(v-1)`.  (B)

If `3k>=v+2`, this yields `E>=2`. When `rho>0` and `lambda>=2`, we have

`b-rho=E>=2`,

`s-rho=E+lambda>=4`,

which are exactly (A).

The case `rho<=0` is already covered by the parameter theorem, apart from Fano. If `lambda=1` and `3k>=v+2`, then `v=k(k-1)+1` and `(k-1)(k-3)<=0`, so `k=2` or `k=3`. These give the six-cycle design `(3,2,1)` and Fano `(7,3,1)`, both in the earlier parameter region. Thus the sparse criterion never needs to treat a `lambda=1` exception.

Finally, the apparent remaining boundaries `3k=v` and `3k=v+1` cannot occur for a nontrivial symmetric design. Formula (B) gives respectively

`E=2k/(3k-1)` and `E=(4k-2)/(3k-2)`.

For `k>=2` these lie strictly between zero and one, and strictly between one and two, respectively, contradicting the integrality of `E`. Therefore `k>=v/3` implies `3k>=v+2`, completing the theorem.

## Scope

This improves the previous sufficient asymptotic density threshold `(3-sqrt(5))/2` to the exact one-third region. It includes all nontrivial Menon and all symmetric Hadamard designs other than Fano, and all dense complements. It does not claim the density condition is necessary: projective planes of order at least three, already handled by the separate analytic rank-defect argument, lie below it for sufficiently large order.

The theorem establishes a whole parameter region analytically. It neither relies on the explicit quadratic-form Menon computation nor counts each admissible design parameter as a separate original problem.
