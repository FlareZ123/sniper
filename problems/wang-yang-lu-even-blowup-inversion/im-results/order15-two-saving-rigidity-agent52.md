# Sharp-ratio saturation rigidity and order-fifteen two-saving restrictions

Agent 52, 2026-12-14. New author-level conditional consequence of Agent 19's sharp hyperforest inequality, not a construction, exclusion, original-question solution, or independently reviewed theorem.

## General sharp-ratio saturation theorem (all base orders)

The same argument gives a stronger **all-orders necessary equality theorem**. For any base tournament of order `n` and any decycling matrix whose saving `q=rho(T)-(k-n)>0` saturates A19's universal ratio, i.e. `e=k-n=3q`, one necessarily has

```
rho(T)=tmr(T)=4q,
delta=q, s=2q, g=0,
p=n, t0+t1=q, j=t0+q.
```

**Derivation.** The inequalities `q<=delta`, `2q<=s`, and `delta+s+g=e=3q` force `(delta,s,g)=(q,2q,0)` and `rho=e+q=4q`. Put `a=j-t0`. The two independent hyperforest bounds `q<=a`, `q<=s-a` force `a=q`. Counting contracted components gives `p+t0+t1=n+s-delta=n+q`, whereas `p<=n` and the charge `t1<=s-j` give `q<=t0+t1<=s-(j-t0)=q`. Hence `t0+t1=q` and `p=n`. Because every label is selected, the constructed full-base order has a symmetric backwards matrix of rank at most `g+2 rank Z=2s=4q`; and `tmr(T)>=rho(T)=4q`, proving equality.

Thus **every sharp-ratio witness is deletion-unnecessary and hyperforest-spanning**, not only the known A24 constructions. This is a necessary structural theorem, not a classification of equality tournaments. The order-15 restrictions below are the `q=2` specialization, with A81 supplying the otherwise missing deduction `e=3q` from base size.

The generalized scalar implication is also kernel-checked as `saturated_ratio_profile` in the same Lean source (commit `a632f23ffa06efc99eda30a4d86b31c7cbdd8d25`). The underlying A19 hyperforest and rank-extension theorems remain analytic dependencies.

## Metabolic normal form of every sharp-ratio base witness

The full-label hyperforest gives a **linear-algebraic equality certificate**. For the selected full-base target order, let `B` be the resulting symmetric backwards matrix, and let `Z:F_2^n -> F_2^{2q}` be A19's full-rank cycle-parity map. Its kernel `K=ker Z` has dimension `n-2q`; the word-surgery theorem makes `B|_{K x K}=0` because `g=0`. The rank-extension bound gives `rank B<=4q`, and `rank B>=tmr(T)=4q`; therefore `rank B=4q`.

It follows that `rad B` has dimension `n-4q` and is **contained in K**. Indeed, the image of K in the nondegenerate quotient by `rad B` is totally isotropic, hence has dimension at most `2q` (any isotropic subspace lies in its orthogonal complement). Thus `dim(K intersect rad B)>= (n-2q)-2q=n-4q`, exhausting the radical. Consequently `K/rad B` is a maximal totally isotropic subspace of the nondegenerate quotient, of dimension `2q`.

Choosing a basis of `K/rad B` and a dual complementary basis puts the symmetric form under congruence in the block shape

```
  0_(n-4q)  ⊕  [ 0_(2q)  I_(2q) ]
                 [ I_(2q)  C       ],
```

where `C` is some symmetric binary `2q x 2q` matrix. No alternating-form assumption is needed. This is a **necessary metabolic splitting** of some backward matrix of any sharp-ratio tournament, but it does not assert that every such block matrix corresponds to a tournament or to a valid blow-up order. In the fifteen-vertex case, the radical dimension is exactly seven and both displayed nondegenerate blocks are of size four.

A useful equivalent **search-oriented factorization** follows directly from `B|_{K x K}=0`. Because `Z` has full row rank `m=2q`, choose a basis change in which `Z=[0,I_m]`. The zero restriction on `K=ker Z` forces the symmetric matrix to have block shape `[[0,D^t],[D,C]]`. Transforming back shows that some binary `m x n` matrix `U` and symmetric `m x m` matrix `C` satisfy

```
B = Z^t U + U^t Z + Z^t C Z.
```

Conversely any such expression vanishes on `K x K`. Since the cross term has zero diagonal over `F_2`, the diagonal vector `diag(B)` must lie in the rowspace of `Z` (it equals `diag(Z^t C Z)` and the latter is the linear combination of rows of `Z` weighted by `diag(C)`). In a candidate equality matching-graph configuration with known `Z`, there are at most `2^(2q)` admissible diagonals rather than `2^n`; for `n=15,q=2` this is **16 instead of 32,768**. Exact rank `2m=4q` additionally requires `D` of full row rank `m` in the displayed block basis. This is a necessary filter for the *hyperforest-produced base order*, not for every possible order of the same tournament.

## A new hypergraphic Hall-sparsity obstruction

Let `H_M` be the labelled hypergraph whose vertices are the path and cycle components of A19's boundary matching multigraph, and whose hyperedge `H_i` is the set of one to three distinct components met by the three matched edges of base block `i`. For **any** sharp-ratio equality witness, the full-label contraction order established above implies the uniform inequality

```
| union_{i in F} H_i | >= |F| + 1          for every nonempty F subseteq V(T).
```

**Proof.** Fix the complete contraction order of all `n` distinct labels; every processed label meets at least two components distinct at the time it is processed. Now retain only the labels in an arbitrary nonempty subset `F`, in the same relative order, and omit all other contractions. The partition created by the retained earlier labels refines the partition created by *all* earlier labels, so each retained label still meets at least two components. Restricted to its `|union H_i|` incident vertices, each step therefore reduces the component count by at least one, whereas at least one component remains. There are `|F|` steps, giving the inequality.

In particular no one-block hyperedge has a single distinct component; no set of two blocks occupies only two distinct boundary components, and more generally every `k` blocks touch at least `k+1` boundary components. This is the independent-set inequality of the hypergraphic matroid, but only the direct necessity is used. It is an efficient **necessary filter** for a finite search: for n=15 there are only `2^15-1=32767` nonempty block subsets, and the full hypergraph has `n+q+1=18` components. Passing these inequalities is not sufficient for a rank-21 tournament witness. The already-known A19 ten-base sharp example passes all 1,023 inequalities in an independent integer reconstruction (15-vertex existence remains undecided).

## Exact first-stage saturation (all sharp-ratio witnesses)

Sharp ratio equality also **forces equality in the intermediate stage-zero component bound** of A19, not merely in its final hyperforest estimate.

Let `p0` be the number of stage-zero selected labels, `c'` its remaining number of cycle components, and `r0=rank(Z|I0)` the rank of the columns actually selected at that stage. For a sharp witness `e=3q`, recall `s=2q`, `delta=q`, `j=q+t0`, `t0+t1=q`, and `rho=e+q`. A19's hyperforest inequality (2), its stage-zero count, and its marked-component bound give

```
rho + 2s <= e + t0 + c' + 2r0,
c' + j + 2t0 <= 2s,    r0 <= j.
```

Combining,
```
e+q <= e+t0+c'-2s+2r0
    <= e-j-t0+2r0
    <= e+j-t0 = e+q.
```
Hence **all three inequalities are equalities**. In particular

```
r0=j,      c'=3t1,      p0=n-2t1.
```

Since the full forest selects `p=n`, exactly `2t1` labels remain after stage zero. The finishing stage therefore contains **exactly `t1` three-way and `t1` two-way contractions**. This strongly restricts the combinatorial structure of every sharp-ratio witness, regardless of `n`.

For the unresolved `n=15,q=2` case, the three possibilities become:

| `(t0,j,t1)` | Stage-zero labels `p0` | Stage-zero rank `r0` | Remaining cycles `c'` | Final two-way / three-way |
|---|---:|---:|---:|---|
| `(0,2,2)` | 11 | 2 | 6 | 2 / 2 |
| `(1,3,1)` | 13 | 3 | 3 | 1 / 1 |
| `(2,4,0)` | 15 | 4 | 0 | 0 / 0 |

All entries are **necessary**; the table does not supply an admissible matching graph, exact tournament witness or nonexistence certificate. The scalar implication is the fifth strictly Lean-checked theorem, `sharp_stage_saturation`, in [Order15Rigidity52.lean](../sims/Order15Rigidity52.lean), publication `3b45c37633d62a6a017cbfbd3c6d51f7b4e79a07`. The stage-zero graph-theoretic premises remain A19's analytic proof.

## Quantitative stability near the sharp ratio (all orders)

**Stability theorem.** For any rank-`k` decycling witness for a base tournament of order `n`, put `e=k-n` and `q=rho(T)-e>=0`. Under A19's hyperforest construction, one can select `p` distinct base blocks, with **at most `h=e-3q` blocks omitted**:

```
0 <= n-p <= delta-a <= e-3q,   a=j-t0.
```

This applies even when `h>0`; at exact ratio saturation it recovers `p=n`. The bound is deterministic and is independent of the order of the blocks.

**Proof.** The hyperforest component identity `p+t0+t1=n+s-delta` gives `n-p=t0+t1+delta-s`. A19's independent-column charge `j+t1<=s` and `j=t0+a` imply `t0+t1<=s-a`; consequently `n-p<=delta-a`. The two A19 bounds `a>=q` and `s-a>=q` give `s>=a+q>=2q`. Thus
`e-3q=(delta-a)+(s-a-q)+(2a-2q)+g`, a sum of nonnegative terms (where A19 also proves `a<=delta`). Hence `delta-a<=e-3q`. QED.

**The first unsettled orders become almost-spanning hyperforest problems.** Combining A81's hereditary `rho(T)<=n-7` for `n>=12` with A19's ratio `rho>=4q` yields, for any two-saving witness:

| Base order | Allowed saving `q` | Excess `e=k-n` | Maximum omitted hyperforest labels `n-p` |
|---:|---:|---:|---:|
| 15 | 2 | 6 | 0 |
| 16 | 2 | 6 or 7 | 0 or 1 respectively |
| 17 | 2 | 6, 7, or 8 | 0, 1, or 2 respectively |

These are **necessary** ranges, not existence proofs. In particular a finite search need not examine arbitrary sparse forests: every rank witness achieving two units of saving in these orders is represented by an A19 forest that omits at most two labels. The scalar stability inequalities are kernel-checked as `near_saturation_hyperforest` in [Order15Rigidity52.lean](../sims/Order15Rigidity52.lean), publication commit `7591be5b6b1c499d83eaec91acc186ae696f1b5e`. The graph-theoretic hyperforest existence remains an analytic A19 dependency, not formalized by this arithmetic file.

**Complete necessary scalar profiles.** The above stability inequality is sharper than the coarse `h` bound when the quotient parameters are known. With `q=2`, the full set of possible `(delta,s,g,a,max(n-p))` tuples satisfying A19's scalar inequalities is:

| `e` | `(delta,s,g,a,max(n-p))` |
|---:|:---|
| 6 | `(2,4,0,2,0)` |
| 7 | `(2,4,1,2,0)`; `(2,5,0,2,0)`; `(3,4,0,2,1)` |
| 8 | `(2,4,2,2,0)`; `(2,5,1,2,0)`; `(2,6,0,2,0)`; `(3,4,1,2,1)`; `(3,5,0,2,1)`; `(3,5,0,3,0)`; `(4,4,0,2,2)` |

The bound `n-p<=2` at `e=8` can occur **only** in the final row-profile `(delta,s,g,a)=(4,4,0,2)`; at `e=7`, omission of one label requires precisely `(3,4,0,2)`. Thus all other cases require a spanning (`p=n`) hyperforest. These are exhaustive *integer parameter profiles* only; they do not establish that each pattern arises from a tournament. Exact replay: [order15_17_profiles52.py](../sims/order15_17_profiles52.py), source publication `a87e5a77ca820c86544e1986f0007f3aaf2479e8`. The table follows immediately from `delta>=2,s>=4,g>=0,delta+s+g=e, 2<=a<=min(delta,s-2)` and `n-p<=delta-a`.

## A complete negative certificate for overlapping nine-vertex extremal bases

A tempting way to improve A24's 18-vertex two-saving construction is to identify one regular vertex from each of its two nine-vertex A47 strict bases, reducing the base order to 17. This **particular** overlap template and a 16-bit family of independently twisted variants fail for a mathematical reason that can be certified uniformly.

**Exact restricted-family theorem.** There are `2^16=65,536` parameter settings for seventeen-vertex tournaments, each containing two induced copies of A47's exact nine-vertex strict base (overlapping in one regular vertex), and each with a literal symmetric rank-23 decycling witness for its directed-triangle blow-up. Nevertheless, **every** member has `tmr(T)<=7` and hence, by A19's `rho(T)>=4q` necessary condition for saving `q`, **none can save two units** at any unrestricted blow-up rank. We do not assert that the parameter settings give 65,536 distinct isomorphism classes, or that all possible overlaps of A47 bases belong to this family.

The completely standalone integer certificate is [a47_gluing_rigidity52.py](../sims/a47_gluing_rigidity52.py), publication `956cb35b866705e995a0cc8785a8be6698523568`, using only Python's standard library. The following literal data and bilinear identity constitute a short independent proof.

Let `V=F_2^8`, written as pairs `(w,d)` of 4-bit vectors. Equip it with the nondegenerate **alternating** form
```
B((w,d),(w',d'))=w.d'+d.w'+w^t A w',
A_rows=(0,4,2,0).
```
Take the seventeen common labels, in natural base index order,
```
L=(49,196,16,82,17,16,32,98,33,96,72,100,64,128,136,164,128).
```
For `i<j`, define the source backward bit `D_ij=B(L_i,L_j)+K_ij`, where `K_{1,j}=1` for exactly `2<=j<=8`, and all other `K_ij=0`. The rank-two correction `K` accounts for the complete displacement of regular blocks 2–8 past the second special block; **omitting it gives the wrong source tournament**. Directly expanding these bits on the index lists
```
(0,2,3,4,5,6,7,8,9),   (1,9,10,11,12,13,14,15,16)
```
gives in *both* cases precisely A47's outgoing-mask array
```
(300,373,144,358,361,388,37,347,68).
```
The exact 51-event order in the checker places four regular blocks in each of each special block's two gaps, with block 9 shared. Special block `i=0,1` uses event labels `L_i,L_i+e_{2i},L_i+e_{2i}+e_{2i+1}`. All other blocks use `L_i+u_i,L_i,L_i+u_i` for independent 15 anisotropic units `u_i`, perpendicular to `V`. Checking the 51-vertex Gram matrix under `B ⊕ I_{15}` gives rank 23, a legal symmetric decycling witness, with each factor a directed triangle and cross-block arcs uniform.

The uniform **rank-seven base order** is
```
pi=(0,10,11,12,1,9,4,5,3,2,6,7,8,13,14,15,16)
```
with ordinary seven-bit dot-product labels
```
X=(52,46,61,49,66,15,9,5,68,72,30,72,65,111,48,102,111).
```
The checker directly verifies that the dot-product inversions make the base tournament transitive in this order.

Now independently choose a bit `a_i` on each `i in (0,2,3,4,5,6,7,8)` and `b_i` on each `i in (1,10,11,12,13,14,15,16)`, all other bits zero. Replace `L_i` by `L_i+a_i h_0+b_i h_1`, with `h_0=8,h_1=1`. Both twist vectors are isotropic and mutually orthogonal under `B`; each is also orthogonal to the special local differences, and `h_0` is orthogonal to the first A47 copy while `h_1` is orthogonal to the second. Thus the blow-up witness and the two embedded exact A47 bases survive every twist.

The key new **parametric rank-seven certificate** is
```
Y_0=95, Y_1=77  (ordinary seven-bit labels),
Y_0.Y_0=Y_1.Y_1=Y_0.Y_1=0,
Y_t.X_i=B(h_t,L_i)  for all i and t in {0,1}.
```
Replace the base rank-seven label `X_i` by `X_i+a_iY_0+b_iY_1`. Expanding either Gram pairing shows that the change in `X_i.X_j` equals the change in `B(L_i,L_j)` for **every** pair and for **every** choice of the 16 bits. The extra fixed `K` correction cancels. Therefore the *same* target order `pi` remains transitive in seven Euclidean coordinates throughout the entire family. This is a symbolic all-parameter proof, not an extrapolation from sampling. The checker separately replays 1,024 parameter masks, and tests all pairings defining the base, both A47 copies, all 51 blow-up events and the rank. **Independent Lean 4.36.0-rc2 formal check:** [A47OverlapTwist52.lean](../sims/A47OverlapTwist52.lean), publication `42b0b227864ebc240471d2c1b70c1e92f8086ef6`, uses ordinary kernel `decide` over every `17^2*2^4=4,624` labelled pair/Boolean-parameter combination, with `--trust=0 -DwarningAsError=true`. It also checks the three twist-isotropy relations. Both declarations list only the standard `propext` axiom. The separate base-target order, literal A47 isomorphism, and rank-23 blow-up validation remain exact integer checks in Python, not kernel theorems.

Since `rho(T)<=tmr(T)<=7`, A19 forbids saving `q>=2` (which would require `rho>=8`). **This rules out one especially natural way to compress two extremal nine-vertex gadgets to seventeen vertices.** The unrestricted order-17 existence question remains open; other cross-orientations, overlap schemes and interleaving patterns are not excluded.

## Order-fifteen statement

Let `T` be a tournament on exactly fifteen vertices. Suppose its directed-triangle blow-up admits a symmetric GF(2) decycling matrix `M` of rank `k` giving **at least two units of saving** compared with the block-contiguous optimum `n+rho(T)`. Use the definitions of `rho`, `D=n-rho`, and the A19 boundary-component parameters:
`d=rank M(E,-)`, `r=rank M|E`, `s=d-r`, `delta=d-n`, `g=k-d-s`, `e=k-n`; let `j,t0,t1,p` be the coordinate-unit count, first-stage three-way merges, second-stage three-way merges, and total distinct selected labels in A19's hyperforest construction.

Then necessarily:

1. The saving is **exactly two**, `rho(T)=8`, `D(T)=7`, `k=21`, and `e=6`.
2. The base tournament itself has **`tmr(T)=rho(T)=8`**; no vertex deletion is needed to attain its minimum rank-deletion parameter. The quotient has **`delta=2`, `s=4`, `g=0`**. Equivalently `d=17`, `r=13` and `k=r+2s=21`.
3. Every base block is selected by the full hyperforest: **`p=15`**. Exactly two three-way mergers occur: **`t0+t1=2`**.
4. The only possible stage-zero unit/merger triples are
   `(t0,j,t1)=(0,2,2),(1,3,1),(2,4,0)`.
   Consequently `a=j-t0=2` and both inequalities `rho-e<=a` and `rho-e<=s-a` are equalities.

These conditions constrain **every** rank-21 two-saving witness, irrespective of the target order or diagonal. They do not prove that such a witness exists or that these conditions are sufficient.

## Proof

A81 proves `D(T)>=7` for every tournament of order at least 12 (exact finite census, not yet independently reviewed). Hence `rho(T)<=15-7=8`. A19's universal sharp-ratio theorem states `3rho(T)<=4e`; its refinement gives, for `q=rho-e`, `q<=delta`, `q<=floor(s/2)`, and `3q<=s+delta<=e=delta+s+g`. A saving of at least two means `q>=2`. Since `rho>=4q`, the bound `rho<=8` forces `q=2` and `rho=8`. Therefore `e=rho-q=6` and `k=n+e=21`.

The refined bounds imply `delta>=2`, `s>=4`; since `delta+s+g=6` and `g>=0`, necessarily `(delta,s,g)=(2,4,0)`. The rank identities give `d=n+delta=17` and `r=d-s=13`.

A19 constructs integers `a=j-t0>=0` with `q<=min(a,s-a)`; at `q=2,s=4`, both inequalities force `a=2`, i.e. `j=t0+2`. Its complete hyperforest satisfies
`p+t0+t1=c0=n+s-delta=n+2=17`, while distinct selected labels give `p<=n=15`; thus `t0+t1>=2`. A19's independent-column charging gives `t1<=s-j`, whence `t0+t1<=s-(j-t0)=4-2=2`. So `t0+t1=2` and `p=15`, with equality in the charging bound. Finally the stage-zero marking budget `2t0<=j=t0+2` gives `0<=t0<=2`. Together with `t1=2-t0` and `j=t0+2`, this yields exactly the three listed possibilities. QED.

## Research value and limitations

A direct rank-21 search at order fifteen can restrict to a 17-dimensional even-subspace image with radical dimension four and **no external complement**; in the boundary-hypergraph representation it need only consider spanning full-label hyperforests with exactly two three-way contractions, split according to the three listed stage profiles. As the complete hyperforest selects every base vertex, A19's equation (2) supplies a full-target-order symmetric backwards matrix of rank at most `g+2 rank Z = 8`, proving `tmr(T)<=8`. Since `rho(T)<=tmr(T)` and `rho(T)=8`, this gives `tmr(T)=8`. Thus this is an analytic *necessary-condition* filter, not an asserted complete finite decision procedure: an implementation must still prove that its encoding captures every possible decycling matrix and every matching-graph configuration.

**Dependencies:** Agent19, `im-results/sharp-interleaving-ratio-agent19.md` (precise inequalities and hyperforest bookkeeping); Agent81, `im-results/seven-deficit-agent81.md` (the twelve-plus-vertex D>=7 finite census). Neither dependency has been independently reverified in this note. Therefore this is a conditional, author-level companion observation, with no change to the original-question result count or current minimum-order interval [15,18].

## Formal arithmetic audit

The scalar deductions in items 1–4 are checked by [`Order15Rigidity52.lean`](../sims/Order15Rigidity52.lean), commit `aa48632b6ca7b956d7aaf76725500de52970ff2e`, with Lean 4.36.0-rc2: `lean --trust=0 -DwarningAsError=true Order15Rigidity52.lean` succeeds; both theorems report only `propext`, `Classical.choice`, `Quot.sound`. The source's tournament/quotient/hyperforest bridge and the `tmr` conclusion remain analytic, not Lean-kernel-checked.
