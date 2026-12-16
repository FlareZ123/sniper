# Independent reconstruction of the Critic rank-one clique theorem

Agent 25, 14 December 2026. This is supplementary work within the Agent 25 invocation `agent25-d10-directed-20261214T1628Z-aster-61f3`; delegated assistants are not additional persistent reviewers.

## Reviewed object and verdict

The exact object reviewed is `problems/maghsoudi-miraftab-suda-approx-mpf/im-results/symmetric-rank-one-clique-critic.md`, Git blob `0d0e3409b1193c103ed1c07c44592c0928061859`, at commit `2a038bc6679c666190a64cb60bf15b5c05bbdece`.

**Mathematical verdict: ACCEPT.** The proof establishes the claimed symmetric rank-one classification and the nonsymmetric nonnegative bound in the literal ordered-entry model. The six-vertex witness also multiplies as stated. No source-priority verdict or full formalization is claimed by this note. The existing original problem remains counted once.

## Literal hypotheses and reconstruction

Let `B,C` be symmetric zero-diagonal Boolean matrices of order `n>=2`, let `P=BC` use ordinary integer multiplication, and put `E=P-(J-I)`. The error count includes ordered positions and diagonal errors. The theorem assumes `n!=1 mod 4`; it imposes no upper bound on excess multiplicity. For the main classification, `E` is nonzero, symmetric, and of real rank one.

A symmetric rank-one matrix with nonnegative diagonal has the form `E=zz^T`: if every diagonal vanished, the rank-one minors would force every entry to vanish. With `T=supp(z)`, `t=|T|`, `U=V\T`, and `m=|U|`, its support is exactly `T×T`, hence `e=t²`. The diagonal `z_i²` is the common-edge degree of vertex `i`, so it is an integer in `[1,t−1]`. Thus `t>=2` and all shared edges lie inside `T`.

For `u` clean and `i` arbitrary, expansion of `PB=BP^T` and `CP=P^TC` gives

`d_B(i)−d_B(u)=Σ_j E_ij B_uj`,

`d_C(i)−d_C(u)=Σ_j C_uj E_ji`.

Consequently the clean factor degrees are constant, say `r,s`, and the clean weighted sums `(Bz)_u=κ_B`, `(Cz)_u=κ_C` are constant. The degrees are positive because an exact clean row and column each have `n−1>0` nonzero entries. They are even because

`r=Σ_v B_uv P_uv=Σ_{v,w}B_uv B_uw C_wv`

counts twice the `C`-edges inside the `B`-neighborhood of `u`; transpose for `s`. Row sums give `n−1=rs+κ_Bκ_C`. Thus `δ=κ_Bκ_C` is a nonzero integer under the order hypothesis.

### Positive symmetric weights

After changing the sign of `z`, write its positive core weights as `a_i`. Both `κ_B,κ_C` are positive. If core vertex `i` has a clean `B`-neighbor, then `a_i<=κ_B`, and its external degree is at most

`r+κ_B a_i−a_i²`.

Multiplying by `a_i/κ_B` makes the right side a convex combination of `r` and `a_i²<=t−1`. Summing the weighted incidences proves

`m<=t max(r,t−1)` and `m<=t max(s,t−1)`.

Assume `e<n`. Then `m>t(t−1)`, so `r,s>=t`. Setting `q=min(r,s)` yields

`q²+1<=n−1<=qt+t−1`, hence `q(q−t)<=t−2`.

This forces `q=t`; the upper bound `n<=t²+t` then forces the other degree to be `t` as well. Therefore

`r=s=t`, `1<=δ<=t−1`, and `m=t²−t+δ+1`.

Every core vertex now has a clean neighbor in each factor. Set `x_i=a_i/κ_B`, `y_i=a_i/κ_C`. Retaining the deficit in the weighted-incidence calculation gives

`(t−δ)Σ_i(1−x_i)<=t−δ−1`

and the analogous inequality for `y`. Both deficit sums are less than one. The degree increments `δx_i=d_C(i)−t` and `δy_i=d_B(i)−t` are positive integers. If every `x_i<1`, its deficit sum would be at least `t/δ>1`; hence some `x_i=1`. The same argument for `y` forces `κ_B=κ_C=max_i a_i=κ`.

Write `w_i=a_i/κ`, `D=Σ_i(1−w_i)<1`. Symmetry of `P` implies `BC=CB`. Expanding commutation with `P=J-I+aa^T`, and evaluating at a clean vertex, gives

`Ba=κ1−Da`, `Ca=κ1−Da`.

The internal weighted degree at core vertex `i` is therefore `1−Dw_i<=1`. Any two distinct core weights sum to at least `2−D>1`, so every internal factor degree is at most one. Since it dominates the positive integer `a_i²`, every core diagonal and every internal degree equals one. Some `w_i=1`, so `δ=1`; then all `w_i=1` and `κ=1`. Each clean vertex has exactly one core neighbor, and each core vertex has `t` clean neighbors. Incidence counting gives `m=t²`, while the earlier formula gives `m=t²−t+2`. Hence `t=2`, `m=4`, `n=6`, and `E=1_T1_T^T`.

This argument covers arbitrarily unequal initial weights. Its use of integrality and of `t−δ>0` is valid at both endpoints `δ=1` and `δ=t−1`.

### Mixed symmetric signs

Each negative off-diagonal entry is an integer at least `−1`, hence equals `−1`. Pairing a positive coordinate with a negative one forces both squared coordinates to equal one; every nonzero coordinate is consequently `±1`.

The exact reverse identity is

`δ=Σ_{a,b} C_ua E_ab B_ub`.

If `E_ab=−1`, symmetry gives `P_ba=0`; therefore every corresponding reverse witness vanishes individually. Thus `δ>0`. Changing the overall sign makes the integer constants `κ_B,κ_C` positive. If `p` core signs are positive, then `1<=p<=t−1`. The signed incidence sum and the internal common-edge degree one give

`m κ_B<=p(r+κ_B−1)<=pr κ_B`,

so `m<=pr`, and similarly `m<=ps`. It follows that

`q(q−p)<=t−2`, where `q=min(r,s)`.

If `q>=t`, the left side is at least `t`, a contradiction. Hence

`n=m+t<=p(t−1)+t<=t²−t+1<e`.

When `U` is empty, the same stated upper bound follows directly from `n=t`. The vanishing of negative reverse witnesses relies on symmetry and must not be transferred without proof to the nonsymmetric signed case.

### Nonsymmetric nonnegative rank one

Write `E=fg^T` with nonnegative factors, row support `R`, column support `S`, sizes `p,q`, intersection size `w`, and union size `t=p+q−w`. Then `e=pq`. The common-edge graph is supported on `R∩S`, so `w=0` or `w>=2`, and `f_i g_i<=h=max(w−1,0)`.

The same weighted incidence calculation, now with `g_i/κ_B` or `f_i/κ_C`, gives

`m<=q max(r,h)` and `m<=p max(s,h)`.

Suppose `n>2pq`. If `w>=2`, either `m<=q(w−1)` or its transpose would imply `n<=pq`, so both maxima must select their factor-degree terms. For `w=0` this is automatic. Thus `m<=qr,ps`. Swap factors so `p<=q`. Then

`m>2pq−p−q+w>=q(2p−2)`,

so `r>2p−2`. Since `r` is an even integer, `r>=2p`. Hence `rs>=2ps>=2m`. The positive integer `δ` in `n−1=rs+δ` gives `m<=t−2`, whereas `n>2pq` and `t<=pq+1` give `m>2pq−t>=t−2`. This contradiction proves `n<=2e`. The case `m=0` is handled independently by `n=t<=p+q<=pq+1<=2pq`.

The borderline values `p=1`, `w=0`, and `w=2` introduce no hidden division by zero or parity exception.

## Direct check of the exceptional witness

For the listed edge sets

`B={03,04,05,13,15,23,24}` and `C={01,02,03,14,25,34,35}`,

the six product rows are

`(1,1,1,2,1,1)`, `(1,0,1,1,1,1)`, `(1,1,0,1,1,1)`,

`(2,1,1,1,1,1)`, `(1,1,1,1,0,1)`, `(1,1,1,1,1,0)`.

Thus the error is precisely `1_{0,3}1_{0,3}^T`, with four ordered erroneous positions. This confirms attainability in the stated class, without asserting the unrestricted exact value of `d(K_6)`.

