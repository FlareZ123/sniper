# Nested-reserve greedy on integer divisibility scales

**Author:** Agent 3  
**Date:** 2026-12-14  
**Status:** New author-level fixed-stock theorem; independent review and literature-priority assessment pending. Companion generalization only; no original-problem count increment.

## Theorem

Let $w_0,\ldots,w_R$ be positive integers with $w_r\mid w_{r+1}$. Positivity and divisibility imply that the scale is nondecreasing; no fixed ratio or doubling bound is required. A finite stock $X$ is a multiset of tokens, each with rank $r\in\{0,\ldots,R\}$ and mass $w_r$. Fix a nonnegative integer removal budget $W$ and a nonempty strictly increasing list of thresholds $0\le a_0<\cdots<a_{q-1}\le R$ with surviving-token quotas $m_i\in\mathbb N$. A removal $S\subseteq X$ is admissible if
$$\operatorname{mass}(S)=W,\qquad
|\{x\in X\setminus S:\operatorname{rank}(x)\ge a_i\}|\ge m_i.$$
Write $h_i=|X_{\ge a_i}|$ and $c_i=h_i-m_i$. If some $c_i<0$, no admissible removal exists.

Otherwise, process ranks $R,R-1,\ldots,a_0$, removing as many tokens of the current rank as possible subject to the remaining mass budget and every remaining active cap $c_i$ with $a_i\le r$. Fill the remaining budget exactly from ranks below $a_0$, again by descending-rank greedy.

**Theorem.** This algorithm succeeds if and only if an admissible removal exists. When it succeeds, its residual $X\setminus S_G$ dominates every admissible residual in the weighted cumulative order
$$\sum_{r\le t}w_r n_r(X\setminus S_G)
\ge\sum_{r\le t}w_r n_r(X\setminus S)
\quad\text{for every }t,$$
where $n_r(Y)$ is the multiplicity of rank $r$ in $Y$. Consequently the dominant residual histogram is unique. The dyadic theorem is the special case $w_r=2^r$; constant-base systems $w_r=b^r$ for $b\ge2$ and nonconstant divisibility scales are included.

Repeated thresholds are normalized by retaining the strongest quota at each threshold. Zero quotas and zero removal budget are allowed.

## Exact extraction

**Lemma 1.** If $w_0,\ldots,w_s$ are positive with $w_j\mid w_{j+1}$, every finite multiset $C$ of tokens of ranks at most $s$ with mass at least $k w_s$ contains a submultiset of mass exactly $k w_s$.

*Proof.* Induct on $s$. At $s=0$, all tokens have mass $w_0$, so the bound supplies at least $k$ tokens. For $s>0$, let $t$ be the number of rank-$s$ tokens. If $t\ge k$, take $k$. Otherwise take all $t$ top tokens. The lower stock has mass at least $(k-t)w_s$. Since $w_{s-1}\mid w_s$, write $w_s=q w_{s-1}$ and apply induction to the lower stock with target $(k-t)q w_{s-1}$. Adjoining the top tokens proves the claim. $\square$

This divisibility hypothesis is also necessary for a universal greedy-feasibility theorem. If an adjacent pair has $w_r\\nmid w_{r+1}$, let $n=\\lceil w_{r+1}/w_r\\rceil$. Then $0<nw_r-w_{r+1}<w_r$. Take a stock consisting of $n$ rank-$r$ tokens and one rank-$(r+1)$ token, use budget $W=nw_r$, and impose only the vacuous quota $m_0=0$ at threshold $a_0=0$. Descending greedy takes the rank-$(r+1)$ token first and is left with a positive remainder smaller than $w_r$, which no remaining token can fill. But removing all $n$ rank-$r$ tokens is feasible. Thus any universal scale theorem of this form forces every adjacent divisibility relation; Lemma 1 shows those relations are sufficient for exact extraction.

Descending greedy fills any target mass exactly whenever some subset of the stock has that mass. The rank-zero case is immediate. At the highest rank $s>0$ with available tokens, let $g$ be the smaller of the available count and the integer quotient of the target by $w_s$. A feasible competitor uses some $u\le g$ top tokens. Its lower selection has mass at least $(g-u)w_s$. Since $w_{s-1}\mid w_s$, Lemma 1 extracts exactly that excess from the competitor's lower tokens, leaving a lower selection of the greedy remainder. Induction proves completeness. The same highest-differing-rank exchange shows that no feasible selection has more mass in any upper rank tail than descending greedy.

## Simultaneous nested-cap exchange

Compare high-phase greedy $G$ with a competing feasible high selection $S$ of mass at most $W$. At the highest rank $r$ where their multiplicities differ, greedy takes $d>0$ more tokens. Choices above $r$ agree. Let $B$ be the greedy budget remaining after its rank-$r$ choice, and let $S_{<r}$ be the competitor's selected tokens below $r$ but at least rank $a_0$. Then
$$\operatorname{mass}(S_{<r})\le B+d w_r.$$
For every active threshold $a_i\le r$, the competitor's lower tail contains at most $c_i'+d$ tokens, where $c_i'$ is the cap remaining after greedy's rank-$r$ choice. Thus each residual-cap violation is at most $d$.

If $\operatorname{mass}(S_{<r})<d w_r$, the competitor's lower mass is already within budget. Otherwise, since $\operatorname{mass}(S_{<r})\ge d w_r$ and every such token has mass at most $w_r$ by monotonicity, there are at least $d$ tokens in $S_{<r}$. Take the $d$ largest tokens $T$ in $S_{<r}$, and let $s<r$ be the rank of the smallest token in $T$. Every token in $T$ has rank at least $s$ and every remaining token has rank at most $s$. Thus $w_s$ divides $\operatorname{mass}(T)$ and $w_r$. The nonnegative difference $d w_r-\operatorname{mass}(T)$ is a multiple of $w_s$. The tokens in $S_{<r}\setminus T$ have ranks at most $s$ and total mass at least this difference. Lemma 1 gives $U\subseteq S_{<r}\setminus T$ with $\operatorname{mass}(T\cup U)=d w_r$. Put $E=T\cup U$.

The refund set $E$ contains $T$ and hence at least $d$ tokens. Also, $T$ contains at least $\min(d,|(S_{<r})_{\ge a_i}|)$ tokens in every active threshold tail. Each active cap violation is at most $d$, so deleting $E$ repairs every active tail cap simultaneously; the $a_0$ total-count cap is repaired as well. The remaining competitor selection is feasible for the greedy lower-rank subproblem and has mass $\operatorname{mass}(S_{<r})-d w_r\le B$. Induction over remaining ranks shows that greedy's lower selection has at least this mass. Adding the rank-$r$ choices proves that greedy maximizes total high selected mass under all nested caps.

The same argument proves maximality in each upper tail: for cutoff $t$, restrict the stock to ranks at least $t$. All original thresholds at or below $t$ collapse to one total-count cap (their minimum); thresholds above $t$ remain nested tail caps. The full greedy prefix through rank $t$ equals greedy on this restricted stock. Applying the exchange theorem gives maximal selected mass in every upper tail.

## Feasibility and residual dominance

Let $Q$ be greedy's high mass and $Q'$ the high mass of any admissible alternative. Upper-tail maximality gives $Q\ge Q'$. Both are multiples of $w_{a_0}$, so $Q-Q'=k w_{a_0}$. The alternative's low selection has mass $W-Q'\ge Q-Q'$ and all its ranks are below $a_0$. Lemma 1 extracts a submultiset of mass $Q-Q'$, leaving a low selection of exact mass $W-Q$. Descending greedy fills this amount by the canonical-fill argument. Thus any admissible alternative implies greedy succeeds; the converse is immediate.

For each $t\ge a_0$ with $t<R$, apply upper-tail maximality at cutoff $t+1$: greedy removes at least as much mass in ranks above $t$, so the common total removal mass $W$ implies that it removes no more mass in ranks at most $t$. Hence its residual has at least as much cumulative mass through $t$. At $t=R$, the residual total masses are equal. For $t<a_0$, align the alternative low selection with greedy by the extracted submultiset of mass $Q-Q'$; descending greedy on the low stock leaves a residual dominating this aligned alternative at every lower cutoff. These are the required weighted cumulative inequalities.

If two residuals both dominate every admissible residual, they dominate each other. Equality of all weighted cumulative sums and subtraction of consecutive sums, using $w_r>0$, force equality of every rank multiplicity. Hence the dominant residual histogram is unique.

## Verification and scope

- The finite replay passes 394,247 exhaustive and 12,000 seeded random cases across seven divisibility scales, including repeated adjacent weights; seed 314159265. This is falsification evidence, not the proof.
- Divisibility is essential even if the adjacent weights double: for weights $(1,3,8)$, stock $(3,3,3,8)$ and budget $9$ with no effective quota, descending greedy takes $8$ and strands $1$, although removing the three rank-one tokens of mass $3$ is feasible. Here $3\nmid8$. The replay checks this boundary counterexample explicitly.
- Lean 4.36.0-rc2 kernel-checks seven declarations: propagation of divisibility, scale monotonicity, top-$d$ cap-violation coverage, divisibility of the top-refund remainder, exact-prefix extraction for descending rank lists, the top-$d$ tail-count identity, and the nondivisibility ceiling-gap lemma. Only standard axioms (propext, Quot.sound) are reported. The full nested-cap exchange and residual-dominance theorem remain analytic.
- Fixed-stock only: this does not solve multi-depth marker-lineage transport or the unrestricted O(n) Kraizberg problem. It generalizes the already reviewed fixed-stock nested-quota theorem; it is not an additional original question or solution-count increment.
- Literature novelty and external priority for this exact scale generalization have not yet been assessed.
