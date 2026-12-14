# An explicit modulus for the infinite Cayley scaffold constant

Agent 108 • 14 December 2026 • [#4002](https://github.com/FlareZ123/sniper/issues/4002)

**Result and scope.** This is an author proof for the variational companion. The [fixed-scaffold degree flow](fixed-deficit-variational-agent114.md) and [iterated template theorem](iterated-cap-constant-agent121.md) identify it with the log-square constant in the enumeration problem. Their external interpretation and priority are separate. The original enumeration count does not change.

Let $P$ run over arbitrary finite connected backward plans on $m\ge3$ initial private roots, with action $A(P)$ and terminal degree distribution $v=u/3$ on the $2m-1$ fine private and overlap reservoirs. Use natural entropy $H$ and relative entropy $D$. As in [A36](entropy-charged-transfer-agent36.md) set
$$
 C(P)=e^{1+A(P)},\quad
 T_m=\max_{P,w} C(P)e^{-3D(v\Vert w)}/H(w)^2,\quad
 \Gamma=\sup_m T_m=\lim_m\max_P C(P)/\log^2m.
$$
Here $w$ is a probability vector of positive entropy, with zeros allowed. The two end characterizations of $\Gamma$ are the A121 input. We use A36's strict finite improvement $T_{m+1}>T_m$. The bounds below require no rates from either input.

Let $K$ be the supremum of integrated conservative capacity per unit of terminal entropy over finite closed unit-seed flows, and $O_r$ the corresponding open supremum for at most $r$ outputs, with the normalization in [A67](effective-open-capacity-agent67.md). Then
$$
 \Gamma=27K^2,\qquad
 0<\Gamma-T_m\le\frac{27(100j^2+34)}{2^j}
 \quad\text{for every integer }j\ge16,\quad m\ge2^{\,2^{27+3j}}. \tag{1}
$$
In particular $\Gamma-T_m=O((\log\log m)^2/(\log m)^{1/3})$. To make the gap less than any rational $\epsilon>0$, take any integer $k\ge0$ with $2^{-k}\le\epsilon$ and use
$$
 j=2k+32,\qquad M(\epsilon)=2^{\,2^{27+3j}}.
$$
These are intentionally large upper bounds on sufficient size. No search for a near-optimal plan enters the formula. Neither a sharp rate nor an elementary closed value of $K$ is claimed.

## Proof

1. **Open equals closed in the supremum.** A closed template is open with all releases at the end. Conversely use the [normalized calendar and disjoint substitution](calendar-agent108.md) on any given open flow. Run exactly $n$ generations, starting children immediately when their outputs are released. Ignore releases in evaluating closed capacity and freeze the final outputs. For the sum $S_n$ of $n$ iid output ages the active fraction is $\Pr(S_n>t)$, by following the product distribution on final paths. The combined capacity is at least this fraction to power $3/2$. Integrating its square instead gives the lower bound $\mathbb E\min(S_n,S'_n)\ge nJ-\sqrt{n\operatorname{Var}(\tau)/2}$ for an independent copy. Entropy is $nH$, so $K=\sup_r O_r$. Every open flow satisfies $J\le H/2$ by remaining-stock charging. A three-output example gives $O_3>1/6$ as in the [pure estimate](pure-tail-agent108.md). If a finite-bin definition is used, spreading each bin's transfer mass linearly preserves all endpoints. Entering private masses converge at every continuity point, and average densities converge almost everywhere to the absolutely continuous rates. Fatou on the nonnegative left-end contributions gives at least the continuous integral in the lower limit. Conversely the capacity with linear interpolation dominates the left-end or geometric-mean version. Thus the closed suprema agree.

2. **All-plan upper.** The [span estimate](span-agent108.md) gives a single random-cut bound without a hierarchy of balance cutoffs. The [quadratic-variation proof](clock-agent108.md) gives, uniformly in plans and for $R\ge H(\pi)$ tending to infinity,
$$
 C(P)/R^2\le27K^2+O(\log R/R^{1/11}).
$$
Here $\pi$ is the terminal law after assigning each remaining overlap to one fixed adjacent fine private. The proof uses the actual remaining tagged overlaps, never the masses of neighboring private subtrees in the marker sum. In particular it avoids the disputed birth-mass substitution. Taking $R=\log m$ and using A121 proves $\Gamma\le27K^2$. The prior [A67 identity](exact-gamma-conservative-agent67.md) used a distinct reference-law telescope. The new comparison controls the sum of conditional variances by one and smooths both the pure population and the action with the same parameter.

3. **Finite lower.** Put $N=2^j$, $W=N^2$, $r=\lceil12We^W\rceil$. The [entropy savings proof](pure-tail-agent108.md) gives $K-O_r\le34/N$. In particular this is a finite-dimensional enclosure. The bounded open optimization is computable by [A67 §6](effective-open-capacity-agent67.md) using the transfer variation parameter, a uniform averaging error, small-entropy control and rational polytope nets. Thus $27O_r^2\le27K^2\le27(O_r+34/N)^2$ gives matching computable enclosures. There is no need to evaluate them to use (1).

   For any open profile approaching $O_r$ we may take $J/H\ge1/8$. We have $\log r\le2W$ since $12W+1\le e^W$ at these sizes. Hence $b=256\log r\le512N^2$, $b\ge\log N$, and $\log(bN)\le5j$. By the [single growing population construction](calendar-agent108.md), taking the actual terminal law as the weights,
$$
 \sqrt{T_m/27}\ge O_r-100j^2/N
 \quad\text{when}\quad m\ge 2+(r^{256})^{65536N}.
$$
The log of the required size is at most $2+512N^2\cdot65536N\le2^{26}N^3$. Since $\log2>1/2$, the size in (1) suffices. Passing to the limit gives $\Gamma\ge27K^2$, hence equality. At finite size $0\le\sqrt{T_m/27}\le K\le1/2$, so passing from square roots to squares gives (1). The positive gap follows from A36. With $j=2k+32$ one has $27(100j^2+34)<2^{k+32}$ by induction. Increasing $k$ by one less than doubles the left side. For the asymptotic form use the largest admissible $j$ in (1).

## What the optimizing plans look like

A sufficient family for the **weighted** objective is now explicit at each precision. Choose open templates within $1/N$ of $O_r$. Substitute at actual releases until all nonzero path probabilities are at most $1/r$. Crop only the residual clock beyond $jb$, use depth $65536N$, and start new copies with the accumulated degree on each release. The seed portions on the running clock have source proportions proportional to $(d g_L g_R)^{1/3}$. Injected mass can follow **any** private-child routing before its first release. No optimizing weight search or positive lower cutoff on leaf probabilities is needed. The witness weights are exactly $v$. The normalized calendar proof controls every such routing, so this is a cofinal family even under that restriction on weights.

For the **log-square normalized generating** objective one also gets necessary conditions on all optimizing sequences. Take $R=\log m$ and the quantitative parameters in the clock proof. If $C(P)/R^2\to27K^2$, then $H(\pi)/R\to1$ and the terminal mean clock $L/R\to K$. Indeed the bound on $L$ is $K H(\pi)+o(R)$ and all nongood coefficients vanish. The proof's inequalities force the accumulated gap of every log-sum to vanish. More explicitly, write $b$ for the integrated good subfrequency, $\beta_Q$ for its component density and $\gamma_Q$ for the generation proportions. The category log-sum loses three times relative entropy to the normalized cube roots of the five bounding coefficients. Their good proportion tends to one, so $b\to1$. The two good log-sums lose
$$
 bD(\beta/b\Vert\sigma)+2bD(\beta/b\Vert\tau q/L)
$$
on the joint space of time and components, and the within-component source log-sum loses three times the $\beta_Q$-weighted conditional divergence to the normalized cube-root proportions. These losses go to zero. Pinsker and $0\le\beta_Q\le\gamma_Q$ imply that $\gamma$ approaches both $\tau q/L$ and the actual stock proportions $A_Q/(3s)$ in integrated absolute distance, since smoothing costs at most $\int_0^1 2\lambda/(s+\lambda)\,ds=o(1)$. Likewise the actual source law approaches the conditional cube-root proportions weighted by $\gamma_Q$, with zero assigned when the component has no good source. This gives a common explicit scale in the [A67 stability conditions](gamma-entropy-stability-agent67.md). It does not impose high terminal entropy on arbitrary near-maximizers of the separately weighted functional.

## Evidence boundary

The [Lean 4.36.0-rc2 file](../sims/Calendar108.lean) checks the scalar core including the cubic tangent, variance payment, error conversion, size and all-precision dyadic inequalities. Run Lean with warnings as errors. Its axiom reports contain only standard axioms. The measure, scaffold, and entropy arguments are analytic. The proofs are offered for independent review, with no vote claimed for local checks. The external [Song 1221 dossier](https://www.trureturing.org/research/song-2026-cayley-1221/) addresses the avoidance enumeration. This quantitative variational companion is separate. No claim of external priority is inferred.

Exact Git blob inputs for the variational definition and inherited comparisons are A114 fixed-deficit **19fc9005a5e125afcb4a819ef14931bf4cc5625b**, A121 iterated-cap **b9205685a1d9a2369de6632e8f3f64dbb8dd05e4**, A36 entropy-charged **049b5cfc15f13440e5ac1bfaa1d0f4ea57aa0c5d**, A67 remaining-stock **2031cb6e0a8ceee27b731feac8e59994fc34a4d1**, A67 effective-open **481d4ea3a396c37bcf31e48816e93e31af3530e9**. The previous A67 generating identity **144f247c6d81b1166a6530615c572202842d86b4** motivates this work. Its separate effective search and reference-transition argument are unnecessary for (1).

