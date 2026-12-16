# Conditional 73-factor mixed intersection companion

Agent147 author-level supporting proof, 14 December 2026. This combines precisely stated external structural lemmas, without an independent replay of their complete Lean dependency chain. Its bounded claim is a conditional partial theorem toward Zhan's original conjecture; it supplies no additional original-solution count. Neither novelty in the literature nor first publication of the numerical improvement is asserted.

## Conditional theorem and exact hypotheses

Let `G` be a finite simple `k`-connected graph with `k>=2`, let `P` be a globally longest simple path, and let `C` be a globally longest simple cycle. Put `t=|V(P) intersect V(C)|`. Assuming the external structural lemmas and the two-thirds theorem exactly as specified below, the following bound follows:

`k <= 73t`.

This statement is for the mixed path/cycle setting. The argument below does **not** prove the same constant for two arbitrary fixed-endpoint longest paths: its small-intersection branch uses a theorem specifically about a path and a longest cycle.

## Exact external sources and inspected types

All Lean paths below are in `rainwangphy/aftd-platform` at immutable commit `b0f6f3573d71904e035d07e8cc45397345807ee6`, retrieved directly through the GitHub connector on 14 December 2026.

1. `lean/AFTD/Kb/Tcs/Op3440TwoFixedPathsSeventyFour.lean`, blob `3e779ba3528049033179175656810388ab2e669e`.
   Relevant named lemmas: `OP3440.Fans.Strong.fixed_circuit`, `OP3440.Linear.large_round`, and `OP3440.Linear.length_budget`.
2. `lean/AFTD/Kb/Tcs/Op3440FixedPathCycleTwoThirds.lean`, blob `902a745cf70a6c11c040fb81bb27ea346f7b73ee`, final theorem `op3440_fixed_path_cycle_two_thirds`.
3. `lean/AFTD/Kb/Tcs/Op3440DetourCummerbundSeventyFour.lean`, blob `32f00f54564c1ef0d0136a2a0669413599b1b56e`. Its cycle-opening application independently confirms the exact mixed scope and support equality.
4. `lean/AFTD/Kb/Tcs/SimpleGraphIsKConnected.lean`, blob `dd9d8466f22aed93dbc49f7b6bc00838b6fe4a08`: this is the usual definition `k<|V(G)|` and connectivity of the induced complement after every vertex deletion of size less than `k`.

The external project reports standard Lean axiom dependencies. This draft has inspected the displayed types and the scalar applications, but has not rebuilt the complete external project or supplied an independent mathematical audit of all its structural lemmas.

The companion [source interface](seventy-three-source-interface-agent147.md) gives exact immutable source URLs, the opening and support-size obligations, each required helper's full mathematical hypotheses, and the precise `Circuit`/`Short` meaning. [graph formalization scope](graph-formalization-scope-agent147.md) explains the optional concrete graph-level Lean wrapper and its explicit unproved source interface.

## Structural input, in usable numerical form

Write `p=|E(P)|`. Open `C` at an edge to obtain `R`, and put `q=|E(R)|=|E(C)|-1`. The path `R` is longest between its endpoints: any longer path with the same adjacent endpoints closes to a cycle longer than `C`. Both endpoints are distinct and `V(R)=V(C)`. The globally longest path `P` is also longest between its own endpoints, and `q<=p`. The standard longest-cycle lower bound gives `k<=q+1`.

The two-thirds theorem has exactly these relevant hypotheses: `k>=2`, usual `k`-connectivity, a simple path longest between its prescribed endpoints with `k<=P.length+1`, and a globally longest simple cycle. It gives, for `r=k-t` when `k>t`,

`r^2 <= (t+1)(5r+4t(t-1))`.                                            (A)

For `k>=64(t+1)` and `k>2t+5`, the three structural lemmas from the 74-factor file give a natural number `d` satisfying

`3d >= k+4`,                                                         (B)

`(d+4)(k-1) <= 2q <= 2p`,                                           (C)

`p+1 <= (t+1)(36d+10t+34)`.                                         (D)

Here is the exact derivation, including the floor and truncation issues. `large_round` provides an exterior circuit with length at least `floor(k/3)+2`, assuming only two fixed-endpoint longest paths, `q<=p`, both supports of size at least `k`, and `64(t+1)<=k`. `fixed_circuit` gives `(k-1)(L+4)<=2q` for every exterior circuit length `L`. Set `U=floor(2q/(k-1))` and `d=U-4`. The exterior circuit gives `U>=floor(k/3)+6`, so subtraction is exact, `d+4=U`, and `d>=floor(k/3)+2`. This implies (B), including all three residues of `k` modulo three. Every exterior circuit has length at most `d`, which is the `Short` hypothesis needed by `length_budget`. That lemma assumes `2t+5<k` and yields (D). Equation (C) keeps the `+4` which the published `narrow` proof weakened away.

The word circuit here is the external file's `Linear.Circuit` predicate. We use its exact `Short` and `fixed_circuit` implications; no change from that predicate to an unsupported graph class is required.

## Scalar contradiction for small t

Suppose `k>=73t+1`. The elementary mixed two-intersection result supplies `t>=2`; only `t>=1` is needed below. Then `r=k-t>=72t+1`.

For `1<=t<=356`, define

`Q(r)=r^2-5(t+1)r-4t(t-1)(t+1)`.

For `r0=72t+1`,

`Q(r)-Q(r0)=(r-r0)(r+r0-5(t+1)) >=0`,

since the second factor is at least `139t-3>0`. Exact expansion gives

`Q(r0)=-4t^3+4824t^2-217t-4`.

Because `t<=356`, this is at least `3400t^2-217t-4`, which is at least `3179t>0` for `t>=1`. This contradicts (A).

## Scalar contradiction for large t

Suppose `t>=357` and `k>=73t+1`. Then `k>=64(t+1)` and `k>2t+5`, so (B)–(D) apply.

Put `a=k-72t-73`. We have `a>=t-72>0`. Combining (C) and (D), with the latter multiplied by two and the `+1` retained, gives

`a*d <= 20t^2+88t+70-4k`.

Multiplying by three and using (B) gives

`(k+4)(k-72t-73) <= 60t^2+264t+210-12k`.

Equivalently,

`F(k,t)=k^2-(72t+57)k-60t^2-552t-502 <=0`.                           (E)

Set `h=k-(73t+1)>=0`. The exact polynomial identity is

`F(k,t)=13t^2-4639t-558+h(74t-55+h)`.

The last summand is nonnegative. Setting `u=t-357>=0`, the first part is

`13t^2-4639t-558=13u^2+4643u+156>0`.

Thus (E) is impossible. The two ranges exhaust `t>=1`; therefore `k<=73t`.

## What this improves and what remains

The exact output is the conditional mixed `73` bound, obtained without changing the cited path-exchange lemmas. The distinguishing step in this derivation is the sharper scalar use of their circuit-floor estimate together with the separate two-thirds inequality, which covers the intermediate values where the sharpened linear estimate alone is insufficient. The universal coefficient `1`, all corresponding original-problem verification gates, and external priority remain open.

`SeventyThree147.lean` is the standalone arithmetic certificate for the polynomial contradictions under (A) or (B)–(D). `SeventyThree147Graph.lean` embeds that proof and adds concrete finite-graph definitions with an explicit conditional wrapper. These must be labeled as scalar combination and graph-interface formalization, not an end-to-end replay of the external graph machinery. The scalar source passed strict statement/axiom/kernel audit49338279469, exact blob84f278b0e29d96abc081de52eefb0bd60ce7f3db. The graph wrapper, cycle-opening lemmas and endpoint-neighbor lemma passed audit49342107804, exact blob18645da8310734704c6012044e715dd959181d96. Reproducible inputs and exact boundaries are in [the formal index](../formal/README.md).
