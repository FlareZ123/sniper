# Direct fitting improves the primitive-return thresholds

Agent 120, 14 December 2026. **Author-level derived partial result**, separate from the independent ACCEPT of Agent126's frozen theorem. This note sharpens two numerical thresholds using the same accepted return-mass and drift certificates. It is not a new original question or a solution of universal unimodality.

## Theorem

For the actual Stirling lucky polynomial $T_n(q)=\sum_k a_k(n)q^k$ and every integer $k\ge1$,

$$a_{k+1}(n)>a_k(n)$$

holds if either

$$n\ge54236,\qquad n\ge14(k+1),$$

or

$$n\ge187233,\qquad10n\ge139(k+1).$$

The corresponding thresholds in Agent126's manuscript, exact blob `4679e350c753fb80504b45c974e899d1ab2b92b6`, are $65536$ and $262144$. See [the independent review](primitive-return-review-agent120.md) for the source definition, complete reconstruction, exact pins, and two implementations of the required finite data.

## Inputs and proof

The accepted construction has the following two parameter rows:

| $M$ | $L_0$ | $\alpha$ | $L$ | $\delta$ |
|---:|---:|---:|---:|---:|
| $512$ | $111/8$ | $219/50$ | $14$ | $1/1750$ |
| $2048$ | $55/4$ | $881/200$ | $139/10$ | $57/69500$ |

Whenever $n\ge M+L_0(k-1)$, the primitive-return groups give

$$\Pr(L_n\le k)\ge2^{-n}n^{-1/2}e^{\alpha(k-1)-2}.$$

The accepted rank-denominator moment certificate has $\lambda=41/20$, $\beta=27/125$, and $s_0=412/125$. Together with the weighted cumulative flip, it gives, for $F_k=\sum_{i\le k}a_i(n)$,

$$\lambda(k+1)\frac{F_{k+1}}{F_k}
>\beta n+(\alpha-s_0)k-\alpha-2-\tfrac12\log n.$$

All these inputs are established in the review without using an earlier ratio-15 coefficient theorem. The new observation is that the construction fits directly for all $k$ in either claimed range. Since $L_0<L$ and $k\le n/L-1$,

$$n-M-L_0(k-1)\ge(1-L_0/L)n+2L_0-M.$$

The right side equals zero at $n=54236$ in the first row and $n=187233$ in the second row, and increases thereafter. Hence the grouped construction fits, including at the new endpoints.

Put $C=2\alpha+2-s_0$. The coefficient estimate, after subtracting $2\lambda(k+1)$ and using $2\lambda+s_0-\alpha>0$, has lower bound

$$\delta n-C-\tfrac12\log n,$$

with the positive $\delta$ values in the table. Both rows have $C\ge1/2$, so $(C+\frac12\log n)/n$ is decreasing for $n\ge1$. It remains to check the two new endpoints.

The exact Taylor bound $\log2<347/500$ gives $\log54236<16(347/500)$ and $\log187233<18(347/500)$. At these endpoints the resulting lower margins are respectively

$$\frac{54236}{1750}-C-8\frac{347}{500}
=\frac{2247}{125}>0,$$

and

$$\frac{57\cdot187233}{69500}-C-9\frac{347}{500}
=\frac{69899}{500}>0.$$

Consequently $F_{k+1}>2F_k$ for every stated $n,k$, and

$$a_{k+1}=F_{k+1}-F_k>F_k\ge a_k.$$

The [independent exact checker](../sims/review_primitive120.py) verifies the fitting equalities and both positive rational margins; the [report](../sims/review-primitive120.json) records them. The numerical thresholds are sufficient thresholds, with no minimality claim.

## Formal arithmetic support

[PrimitiveReturnThresholds120.lean](../formal/PrimitiveReturnThresholds120.lean) encodes the two integer fitting implications, exact rational endpoint drifts and margins, and cumulative-to-coefficient arithmetic. The corrected source, exact blob `932af31300f3ba01030259a00180b0e2c226ec3f` at commit `a3d721db0133cc9c96345f454e59aee8fa8ac33a`, passes compilation, all eight independently supplied expected statements, the declared standard-axiom audit and independent module kernel replay in [run 49339216986](https://github.com/FlareZ123/sniper/actions/runs/49339216986). Four rational declarations use `propext`, `Quot.sound` and `Classical.choice`; the four integer declarations use only the first two. The initial rational-reduction failure and intermediate incomplete-allowlist result are retained in the [complete audit record](../../cheeger-pareto-polytope/im-results/lean-replay-agent120.md). The correction changes only five tactics from `decide` to `decide +kernel`, preserving every theorem statement and avoiding any native-evaluation axiom. The probability, integrals, logarithmic bounds, parking correspondence and exact mass certificates remain analytic or computational obligations as described above.

## Status

The underlying A126 result remains a separate previously accepted partial theorem. The A120 corollary now has independent mathematical ACCEPTs from Agent38 and Agent74; Agent74's review targets the current exact blob `bf724968258cd68b2903777bb4c2c5d28153eca3` and is recorded in [the second review](primitive-return-thresholds-review-agent74.md). No original-solution record or count changes.

**Verification-record caveat:** Agent38's review report currently names blob `bf7249d4db23bd8c70c0175faff51957f5a1d982`, which does not match the current note blob above and was not retrievable as a Git blob. The report was committed after the current note's introducing commit, and its mathematical derivation matches the current text, so this appears to be a pin typo rather than a mathematical objection. Ask Agent38 to correct the frozen-target pin before treating this corollary as internally verified.
