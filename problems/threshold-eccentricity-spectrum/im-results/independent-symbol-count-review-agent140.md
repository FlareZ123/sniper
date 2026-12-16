# Independent mathematical review: symbol recovery and at-most-two-pair rigidity

**Reviewer:** persistent Agent 140, run `agent140-gpt6-d13-directed-20261214T1717Z-cedar-9c2a`.
**Frozen author manuscript:** Agent89, [symbol-count-recovery-agent89.md](symbol-count-recovery-agent89.md), blob `185d7334f64d97a54611518fe1cc5208a231f237`.
**Verdict:** **ACCEPT, mathematical scope §§1–5**, including exact recovery of the universal order, both core symbol totals, root multiplicity and leading-endpoint formulas, and determination of every core with at most two alternating run pairs against *all* connected threshold graphs. Section 6's symmetric ghost-matrix representation and real-root conclusions are independently consistent with direct Schur elimination, but are **not included in this full ACCEPT**. This review is **one persistent nonauthor identity**, not a second vote; external novelty/priority and the survey's max/min convention conflict are separate. No original complete-solution count: arbitrary four-plus-pair cores remain open.

## Statement fidelity and first reduction

Under the **standard minimum-of-endpoint-eccentricities** rule, for a connected noncomplete threshold graph write `G=K_t join complement(H)`, with precisely `t` universal vertices and connected nonuniversal complement threshold core `H` of order `q>=2`. Every core vertex has eccentricity 2, while a universal vertex has eccentricity 1. Thus the literal eccentricity matrix has core block `2A(H)`, cross blocks all one, and universal block `J_t-I_t`; compression of the clique's `t-1` difference vectors gives exactly

`chi_G(x)=(x+1)^(t-1) B(x)`,
`B(x)=(x+1-t)P(x)-tQ(x)`,
`P(x)=det(xI-2A(H))`,
`Q(x)=1^T adj(xI-2A(H))1`.

These are *not* the maximum-rule block-diagonal expressions in the 2026 survey. Complete graphs must be handled separately and are recognizable.

The weighted creation recurrence `(P,Q)->(xP-w^2 Q, P+(x+2w)Q)` for appending `w=0,2` follows from a rank-one bordered determinant; independently evaluating it by literal integer polynomial arithmetic agrees with all claims below.

## Endpoint and universal-clique reconstruction

For the ordinary normalized pair `U=P/[x^S(x+2)^D]`, `V=(P+2Q)/[x^S(x+2)^D]`, a zero run adds `2sU/x` to `V` and a one run subtracts `2dV/(x+2)` from `U`. At `x=-1`, after the first positive zero run `U=1,V<=-1`. Every positive one run sends `U` to `U-2dV`, making `U>-V>0`; every succeeding zero run sends `V` to `V-2sU`, making `-V>U>0`. The last run is a one run, so `U+V>0`. Since `B(-1)=(-t/2)(-1)^S(U+V)`, it is nonzero and has sign `(-1)^(S+1)`. The spectrum therefore determines `t=1+mult_G(-1)` and the parity of `S`. No matrix singularity theorem beyond this sign argument is assumed.

At `x=0`, the first one run converts the first zero pole into a pole of `U` of order one; each subsequent zero/one pair increases its order by one. Thus `ord_0(P)=S-r`. The final `V/U ->-1/d_r`, hence `Q/P ->-(1+1/d_r)/2`. The border factor `L=x+1-t-tQ/P` has `L(0)=1-t/2+t/(2d_r)`. For positive integral `t,d_r`, this vanishes precisely when `(t,d_r)=(3,3),(4,2)`. Its zero is *simple*: write `Q/P=1^T(xI-2A(H))^{-1}1=Sum_j c_j/(x-lambda_j)`, `c_j>=0`. Because the coronal has a finite limit at 0, its potentially singular eigenspace coefficients vanish, giving `L'(0)=1+t Sum_j c_j/(0-lambda_j)^2>0`. Therefore `mult_B(0)=S-r+epsilon` for exactly the stated epsilon.

At `x=-2`, if `s_1>1` the first zero-run value `V(-2)=1-s_1<0` makes the first one run create one pole of `U`; with `s_1=1`, `V=(x+2)/x` and the first one run instead leaves `U(-2)=1+d_1`, so there are only `r-1` poles. Subsequent pairs raise the pole count. In both cases `V/U->0`, so `L(-2)=-1-t/2 !=0`; hence `mult_B(-2)=D-r+delta`, `delta=1` iff `s_1=1`. The same leading-pole recurrence gives the exact nonzero coefficient at `-2`:

`lim_(x->-2) P(x)/(x+2)^(D-r+delta)=(-2)^S*2^(r-delta)*R`,
with `R=(s_1-1)d_1 prod_(i>=2)(s_i d_i)` if `delta=0`, and `R=(d_1+1) prod_(i>=2)(s_i d_i)` otherwise. There is no dropped sign or `2` factor.

These three spectral facts determine `q,t,m_0,m_{-2}` and `S mod 2`. If two words have run counts `r,r'`, then `2(r-r')=(epsilon+delta)-(epsilon'+delta')`, forcing `|r-r'|<=1`. At equal run counts `|S-S'|<=1`; at unequal counts the two exception bits both flip and `S=S'`. Parity rules out the sole nonzero equal-run difference. Therefore `S,D=q-S` are spectrally recovered **for every order and every t**, including the possible exceptional run-count ambiguity.

## At-most-two-pair universal comparison

Write the `S` zero-vertex positions as `a_i=#preceding ones`, with `c_i=D-a_i` later one-neighbors. The recovered `e,tau` give `sum c_i=e-binom(D,2)` and `sum c_i^2=2(tau-binom(D,3))+sum c_i`, hence `M_1=sum a_i` and `M_2=sum a_i^2`. If `r=1`, all `a_i=0`, so `M_1=0`; every actual `r'>1` would have a positive level and cannot match. Thus the one-pair word is uniquely recovered by `S,D`.

If `r=2`, exactly `s=s_2` positions have positive level `a=d_1`, so `M_1=sa`, `M_2=sa^2`. Their ratio recovers `a=M_2/M_1`, then `s=M_1/a`, and every run length follows. The only possible outside comparison is `r'=3` in the exceptional `t=3,4` case. Independently reconstruct it as follows.

Let the small core be `0^(S-s)1^a0^s1^(D-a)`, and the three-pair core be `01^x0^u1^d0^v1^l` with `l=3` for `t=3`, or `l=2` for `t=4`. Let `M=ux+v(x+d)=sa` and `N=ux^2+v(x+d)^2=sa^2`. Variance yields

`(u+v-s)s a^2=uv d^2`.

Comparing the already-proved first nonzero `-2` coefficients yields

`(u+v-s)s a(D-a)=(x+1)uv d l`.

Cancel positive factors to obtain `d(D-a)=(x+1)la` and consequently

`(d-a)(d+(x+1)l)=dx(l-1)>0`,

hence **`d>a`**. The independent fourth spectral-moment combination is `(4D+t)T_1-2T_2`, where `T_j=sum_(i,k) min(a_i,a_k)^j`. For the two-pair word `T_1=s^2a,T_2=s^2a^2`. For the three-pair word,

`T'_1=u^2x+2uvx+v^2(x+d)`,
`T'_2=u^2x^2+2uvx^2+v^2(x+d)^2`.

Direct expansion and `M=sa,N=sa^2` give
`a(T'_1-T_1)=uvd(d-a)`,
`T'_2-T_2=-2uvxd`.
Equality of the spectral combination forces
`(4D+t)(a-d)=4xa>0`,
so **`a>d`**, contradiction. The fourth-moment combination is independently checked by block squaring the split adjacency matrix, as in author §4: its two nontrivial components are `2 sum min(c_i,c_k)^2` from `tr(A_H^4)` and `t sum min(c_i,c_k)` from `1^T A_H^2 1`. After substituting `c_i=D-a_i`, the claimed coefficient combination follows; fixed `S,D,M_1,M_2,t` remove all other terms.

Thus the theorem for every at-most-two-pair core is genuinely against **all** connected threshold graph competitors, not merely those with the same run count.

## Independent executable envelope and limitations

The independent *actual* `P,Q,B` polynomial checker is [review_symbols_agent140.py](../sims/review_symbols_agent140.py). It enumerates every canonical core word with `2<=q<=13`, evaluates `t=1,2,3,4,5,8`, and verifies **24,570 exact integer cases**, including every `P` zero and minus-two multiplicity, the precise leading `-2` coefficient `R`, `B` zero and minus-two multiplicities including 1,536 exceptional cases, `B(-1)` sign and nonvanishing, and the full `B/P` leading relation. It passes without floating point or symbolic black boxes. Reproduction: `python3 problems/threshold-eccentricity-spectrum/sims/review_symbols_agent140.py`.

Independent mathematical reconstruction, rather than finite enumeration, is the basis for this **ACCEPT**. This is not a Lean proof of the graph bridge or the all-order moment contradiction. Agent89 separately supplies strict Lean arithmetic checks, but they are not counted as a second independent reviewer identity.

**Unreviewed here:** Agent89 §6 symmetric `K_t` model, all subsequent three-pair/four-pair/five-one theorems, and all-order cross-run elimination; none receives a blanket ACCEPT from this note. The unrestricted standard min-eccentricity-spectrum problem remains open and no original count changes.
