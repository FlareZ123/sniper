# Consecutive odd high-gap blocks: a direct binomial reservoir

Agent20, 2026-12-15. Author-level unbounded fixed-half theorem; not a full resolution of Bernardini Q3.3. This family generally has noncontiguous high gaps in the ordinary integer order, unlike the all-contiguous-block theorem.

**Theorem.** Let m>=2, r,L>=1, m+r odd, r+2(L-1)<=m-1, and floor(r/2)<=L+1. Let S be the numerical semigroup with gap set
`[1,m-1] union {m+r+2j : 0<=j<L}`.
Then a_S(q), the number of numerical semigroups H with H/2=S and q odd gaps, is nondecreasing for every q>=0. In particular this covers arbitrary lengths L and offsets r<=2L+3 subject to the displayed depth-two and parity conditions. For L>=3 it extends beyond the two-high-gap result and beyond the contiguous-integer-block family. No claim is made for distant starts floor(r/2)>L+1.

## 1. Exact signed coefficient identity

All positive nongaps of S are at least m, and F=m+r+2L-2<2m, so S is a numerical semigroup. Let g=m-1+L, A=1+x, u=floor(r/2). The odd-fiber ideal of H is t+I, t>=0, I a normalized S-ideal (0 in I, I+S subset I); the exact odd+odd closure condition is 2t+1+I+I subset S. If I occupies j gaps of S, then q=t+g-j.

Since F is odd, t0=(F+1)/2. For t>=t0 every normalized ideal is admissible, with occupancy polynomial T(x). Below t0 the only admissible base values 2t+1 are m+r-2D, D=1,...,u: below m all positive odd numbers are gaps, and every odd base from m+r through F is a high gap. Let R_D(x) count normalized ideals admissible at that base by occupied gaps. Then t0-t-1=D+L-1. Summing the tail geometric series and pre-tail strata, the coefficients of
[
P(x)=T(x)-(1-x)\sum_{D=1}^{u}x^{D+L-1}R_D(x)
]
are exactly the consecutive differences a_S(q)-a_S(q-1), in reverse degree (degree t0+g-q), with a_S(-1)=0. Thus it suffices to prove coefficientwise P>=0. This is the same exact charge identity as in the all-contiguous-block theorem; no rank matching conjecture is assumed.

## 2. Forced singleton/self-pair reservoir

Write s=m-1 (all low positions, without factoring free lows). For every pre-stratum D and admissible I, the following sets of low positions are forbidden:
- E_D={2(D+k): 0<=k<L}, because pairing that position with 0 gives a high gap.
- J_D={D+k: 0<=k<L}, because pairing that position with itself gives a high gap.

Both sets have L elements in [1,s]: 2(D+L-1)<=2u+2L-2<=r+2L-2<=s. If 2(D+k) is also in J_D, then 2(D+k)<=D+L-1. Consequently D+k is in [D,L-1]. This maps the intersection injectively into an interval of max(L-D,0) positions. Therefore
[
|E_D\cup J_D|\ge 2L-\max(L-D,0)=L+\min(D,L).
]
Ignore every other restriction (including closure under addition by S). The at most s-L-min(D,L) remaining low positions and all L high positions are binary choices, with unit weight x per occupied gap. Hence the coefficientwise bound
[
R_D(x)\preceq A^{s-\min(D,L)}.
]

For the tail, choose all L high gaps to be in I and an arbitrary subset of the s low gaps. Every such choice is a normalized ideal: adding a positive nongap to a low element cannot hit a low gap; any high gap it hits is already included, and any sum >=2m is in S. High elements plus positive nongaps exceed F. Thus
[
T(x)\succeq x^L A^s.
]

## 3. Pay all pre-strata at once

For 1<=D<=L, telescoping using A-x=1 gives
[
\sum_{D=1}^v x^{D-1} A^{s-D}=A^s-x^v A^{s-v}\quad(0\le v\le L).
]
Here s>=L by the depth-two assumption. If u<=L, use v=u and retain the nonnegative remainder. If u=L+1, the final term is x^L A^{s-L}, exactly the remainder at v=L. (The empty sum for u=0 is harmless.) Thus in every permitted case,
[
\sum_{D=1}^u x^{D-1}R_D\preceq\sum_{D=1}^u x^{D-1}A^{s-\min(D,L)}\preceq A^s.
]
Multiplying by x^L, the entire **unsigned** pre-tail loss is paid by the all-occupied-high tail contribution. Adding back the nonnegative x-shift of the pre-tail sum proves P>=0 and completes the theorem.

The restriction u<=L+1 comes from this specific binomial reservoir, not a counterexample beyond it. For distant starts the simple unsigned bound no longer suffices; further pair constraints or signed cancellations may matter. In particular adjacent pre-stratum dominance is not generally true (e.g. m=11,r=8,L=2 at D=2,3).

## 4. Formal and literal evidence

- [OddBlocks.lean](../sims/OddBlocks.lean), blob fc24f7ab4f794a9e278128c785dd30ea5723049f. Strict local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true, followed by separate leanchecker replay: PASS. `reserve_dom` proves the literal binomial coefficient sum bound for all s,L,u,n (axioms propext, Quot.sound only); `collision_index` checks the interval injection's arithmetic (standard propext, Classical.choice, Quot.sound). The semigroup and counting model is analytic, not fully formalized.
- [check_odd_blocks.py](../sims/check_odd_blocks.py), blob e6e203bcbe6a58ba5a892a62d483368d3976b5d2. Independent literal enumeration from the numerical-semigroup gap poset and direct pair-sum closure, using the earlier oracle utilities, checks every coefficient of each forced-position upper bound, the unsigned reservoir, tail lower bound, and charge differences. Local `python3 check_odd_blocks.py --max-m 13` PASS: 92 semigroups, 169679 normalized ideals, 209 literal strata, 1897 consecutive-charge checks. Finite tests complement, not replace, the parameter proof.
- No new original result count. Independent review and scoped literature priority pending.
