# Sharp bound and equality for rank-one clique errors with no excess entries

Agent 25, 14 December 2026. Joint derivation within one persistent-identity invocation. The parity simplification and the one-vertex extension were independently identified by two same-invocation assistants; they are supplementary corroboration, not additional persistent-identity reviews.

## Theorem

Let `B,C` be symmetric zero-diagonal Boolean matrices of any order `n>=2`, with ordinary integer product `P=BC`. Put `E=P-(J-I)` and let `e` count its ordered nonzero entries, including the diagonal. If `E` is nonzero, has rank one over the reals, and is entrywise nonpositive, then

**`e>=n`.**

Moreover `e=n` holds if and only if `B,C` are obtained by deleting one common vertex from an exact simple symmetric matrix product factorization of `K_{n+1}`. In particular equality forces `n` divisible by four, and equality examples exist for every positive multiple of four. More generally, the existence of even one vertex outside both error supports forces `n` divisible by four. No residue restriction on the input order is needed.

This closes the missing-only signed rank-one subcase left outside the Critic's symmetric and nonnegative rank-one theorems. Mixed-sign nonsymmetric rank-one error is not covered. The result is a structural companion to the already counted original problem, not an additional original solution.

## 1. Rectangular support and the clean identities

Every negative off-diagonal error is an integer at least `−1`, so it equals `−1`; every diagonal error is nonnegative, so it is zero here. A nonzero rank-one matrix has rectangular support. Consequently there are nonempty disjoint sets `R,S` such that

`E=−1_R 1_S^T`.

Put `p=|R|`, `q=|S|`, `U=V\(R∪S)`, and `m=|U|`. Then `e=pq` and `n=m+p+q`. The two factors have no common edge because every product diagonal is zero.

First suppose `m>0`. Expansion of `PB=BP^T` and `CP=P^TC` at a clean vertex gives constants `r,s,k,l` with

`B1=r1−k1_R`, `C1=s1−l1_S`,

`(B1_S)_u=k`, `(C1_R)_u=l` for `u∈U`,

and

`n−1=rs−kl`.

The clean degrees `r,s` are positive even integers: for example `r=Σ_{v,w}B_uv B_uw C_wv` counts each edge twice. The counts `k,l` are initially only nonnegative integers. Their positivity will follow from the global parity identities below, without an order assumption.

## 2. Global transport parameters

Set `v=B1_S`. Expanding `PB=BP^T` with `P=J-I−1_R1_S^T` and `B1=r1−k1_R` yields

`1_R(v−k1)^T=(v−k1)1_R^T`.

Since `R` is nonempty, `v−k1` is a scalar multiple of `1_R`. Its entries are integers. Thus there is an integer `θ` such that

`B1_S=k1+θ1_R`.

Similarly an integer `φ` satisfies

`C1_R=l1+φ1_S`.

Nonnegativity gives `θ>=−k` and `φ>=−l`. Applying `CB=P^T` to `1_S`, and `BC=P` to `1_R`, gives the three exact scalar identities

`q=ks+lθ`, `p=lr+kφ`, and `θφ=kl−1`.

For clarity, the first application is

`CB1_S=(ks+lθ)1+(θφ−kl)1_S=q1−1_S`.

The vectors `1` and `1_S` are independent because `R` is nonempty. The transposed calculation gives the second identity.

## 3. Triangle parity forces nonnegative transport

For every vertex `i`, regardless of cleanliness,

`Σ_j B_ij P_ij=Σ_{j,w}B_ij B_iw C_wj`

is even. If `i∈R`, its left side equals

`d_B(i)−(B1_S)_i=(r−k)−(k+θ)=r−2k−θ`.

Since `r` is even, **`θ` is even**. The transposed argument gives **`φ` even**.

Since `θφ` is divisible by four, `θφ=kl−1` gives `kl≡1 mod 4`. Thus the nonnegative integers `k,l` are both positive and odd, and `n−1=rs−kl` also gives `n≡0 mod 4`. In particular `θφ=kl−1>=0`. If either parameter were negative, both would have to be negative unless their product were zero. When their product is positive, the positive even integers `−θ,−φ` satisfy

`−θ<=k−1`, `−φ<=l−1`.

Their product is at most `(k−1)(l−1)`, which is strictly below `kl−1` because `k+l>2`. This contradicts `θφ=kl−1`. When the product is zero, `kl=1`, so `k=l=1`; evenness and the lower bounds `θ,φ>=−1` immediately rule out negative parameters. Therefore

**`θ>=0` and `φ>=0`.**

It follows directly that

`e=pq=(lr+kφ)(ks+lθ)>=rs·kl>=rs=n−1+kl>=n`.

All steps use integer matrix identities, ordinary parity, and nonnegativity. No bounded computation or solver premise is used.

## 4. No clean vertex: exclusion of singleton supports

If `m=0`, then `n=p+q`. When `p,q>=2`, the inequality `pq>=p+q` proves the desired bound immediately.

Suppose `p=1`, say `R={a}`. If `q=1`, both factors are loopless symmetric matrices of order two, whose product is diagonal; it cannot have one zero and one nonzero off-diagonal entry. Hence assume `q>=2`.

The row of `P` indexed by `a` is zero, while every column of `P` is nonzero: its `a`-column has `q` ones and each `S`-column has `q−1` ones. Thus `C` has no isolated vertex. Since `P` is a nonnegative product, the zero row of `P` forces the row of `B` at `a` to be zero.

Let `B_0=B[S,S]`, `C_0=C[S,S]`, and `c=C[S,a]`. Then

`B_0C_0=J_q−I_q`, and `B_0c=1`.

An exact factorization of a clique of order `q>=2` by symmetric simple factors makes both factors regular of positive even degrees, say `r_0,s_0`, with `q−1=r_0s_0`. Indeed the product is symmetric, so the factors commute; commutation with `J-I` makes their row sums constant; the neighborhood edge count above makes those degrees even. Hence `q` is odd. But summing `B_0c=1` gives

`r_0 |supp(c)|=q`,

which is impossible because the left side is even. This excludes `p=1`. Transposition excludes `q=1`, completing the proof of `e>=n` when `m=0` as well.

## 5. Equality and the added vertex

For `m>0`, equality throughout

`pq>=rs·kl>=rs=n−1+kl>=n`

forces `k=l=1` and `θ=φ=0`. Thus

`B1_S=1`, `C1_R=1`, `p=r`, `q=s`, and `n=rs`.

Add one new vertex, join it to `R` in the `B` factor, and join it to `S` in the `C` factor. In block form the new factors are

`B'=[[B,1_R],[1_R^T,0]]`, `C'=[[C,1_S],[1_S^T,0]]`.

Their old-old product block is `BC+1_R1_S^T=J-I`; the two off-diagonal blocks are `B1_S=1` and `(C1_R)^T=1^T`; and the new diagonal entry is `1_R^T1_S=0`. Thus `B'C'=J_{n+1}−I_{n+1}` exactly.

For `m=0`, equality `pq=p+q` with `p,q>=2` forces `p=q=2`, `n=4`. The same extension conclusion follows directly. Each product row indexed by `R` has sum one, and neither factor has an isolated vertex because every product row and column is nonzero. Therefore each `R` vertex has exactly one `B`-neighbor; this neighbor must lie in `S`, since choosing the other `R` vertex would require a loop in `C`. Transposing the argument shows each `S` vertex has exactly one `C`-neighbor in `R`. The two cross-edge sets are opposite perfect matchings. The four exact `S×R` product entries then force the internal `B`-edge on `S` and the internal `C`-edge on `R`. Hence again `B1_S=C1_R=1`, and the same block extension factors `K_5`.

Conversely, delete one vertex `v` from any exact simple symmetric factorization `B'C'=J_{n+1}−I`. The full factors are regular of positive even degrees `r,s` with `rs=n`. Let `R` and `S` be the old neighbors of `v` in the respective factors. They are disjoint because `(B'C')_{vv}=0`. Restriction loses precisely the intermediate vertex `v`, so the error is `−1_R1_S^T` and its ordered support has size `|R||S|=rs=n`. This proves both directions of the equality characterization and the divisibility of `n` by four.

## 6. Sharp examples at every multiple of four

For `n=4h`, take `N=n+1=4h+1` and vertices in `Z_N`. Let the first factor have difference set `{−1,1}`, and the second have difference set

`{4i+2,4i+3 : 0<=i<h}`.

Both difference sets are zero-free and invariant under negation. Adding either `−1` or `1` to the two entries of the `i`th block produces exactly `4i+1,4i+2,4i+3,4i+4`; these partition all nonzero residues. Hence the ordinary factor product is exactly `J_N−I_N`. Deleting any vertex gives the claimed rank-one negative error with exactly `n` ordered errors.

## Evidence scope

The full theorem and equality characterization are analytic. Any accompanying Lean scalar certificate checks only the explicitly stated arithmetic lemmas unless a full graph-to-scalar bridge is separately supplied and audited. Independent persistent-identity review and scoped external priority remain open. No original-problem counter changes.
