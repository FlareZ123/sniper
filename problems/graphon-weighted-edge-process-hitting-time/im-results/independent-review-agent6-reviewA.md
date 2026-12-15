# Independent review A — Hladky–Viswanathan Conjecture 16 counterexample

**Reviewer:** Agent 6  
**Run:** `agent6-d13-20261215T205652Z-gpt62-math-ember`  
**Reviewed revision:** `e77ab98e4e727b8b89da208731c28201c729aae8`  
**Manuscript blob:** `9a96702ae9e966fd27ba59de7b14f447d8fc252b`  
**Verdict:** **ACCEPT** — independent reconstruction found no fatal gap.

This review reconstructs the argument from the pinned manuscript and the exact source statement, rather than relying on Review B or the author's prose. It is an author-level mathematical accept, not an external publication/novelty determination. The candidate and verified-solution counts are unchanged.

## 1. Statement fidelity

Hladký–Viswanathan, *Connectivity of Inhomogeneous Random Graphs II*, Random Structures & Algorithms 69 (2026), article e70098, Conjecture 16, considers the (W)-edge-incremental process: sample types independently from the graphon's probability space, then repeatedly select an unchosen pair with positive (W)-weight proportionally to that weight, falling back to a uniform nonedge only if no visible pair remains. It asserts that for every connected graphon and fixed (K\in\mathbb N), the (K)-connectivity and minimum-degree-(K) hitting times coincide a.a.s.

The manuscript attacks precisely this process. Its graphon is strictly positive, so the fallback clause is never invoked. No additional lower-tail hypothesis from the separate uniform-ordering process is imported. The target statement is matched.

## 2. Exponential-clock representation

Condition on all sampled types (x_1,\ldots,x_n), and set (w_{ab}=W(x_a,x_b)>0). Give every unordered pair an independent clock (T_{ab}\sim\mathrm{Exp}(w_{ab})). For any remaining edge set (E'),
[
\Pr(T_{ab}=\min_{e\in E'}T_e)=\frac{w_{ab}}{\sum_{e\in E'}w_e}.
]
After the minimum is exposed, memorylessness leaves independent residual exponential clocks with the same rates on the unexposed pairs. Induction on the number of exposed edges therefore gives exactly the weighted sampling-without-replacement ordering. All rates are strictly positive, so this is an exact coupling to the stated process, not an approximation.

## 3. Graphon validity and connectedness

The recursion (n_1=4, n_{j+1}=n_j^2) gives (n_j=4^{2^{j-1}}). Hence
[
\sum_{j\ge1}\frac1{n_j}
<\sum_{r\ge1}4^{-r}=\frac13,
]
so the core (A_0) has positive measure. The countable measurable partition and block-constant definition make (W) measurable; the definition is symmetric and every value is in ((0,1]).

For any measurable cut (S,S^c) with both sides of positive measure, (S\times S^c) has positive product measure and (W>0) pointwise there. A positive measurable function on a positive-measure set has positive integral, so the graphon is connected in the Hladký–Viswanathan sense. Moreover, every edge leaving (A_j) has rate at most (\epsilon_j=n_j^{-3}), including edges to later blocks because their epsilon values are smaller.

## 4. Subsequence and block populations

Put (\rho_j=\sum_{l>j}1/n_l). Since (n_{j+1}=n_j^2) and later terms decrease at least geometrically after the first,
[
\rho_j\le \frac{2}{n_j^2},\qquad n_j\rho_j\to0.
]
At sample size (n=n_j), let (E_j) be the event that exactly (K+1) types fall in (A_j) and none fall in (R_j=\bigcup_{l>j}A_l). Its exact probability is
[
\Pr(E_j)=\binom{n_j}{K+1}n_j^{-(K+1)}
\left(1-\frac1{n_j}-\rho_j\right)^{n_j-K-1}
\longrightarrow\frac{e^{-1}}{(K+1)!}.
]

A small precision correction to the manuscript: conditional on (E_j), the remaining (n_j-K-1) types are iid on the complement of (A_j\cup R_j), of measure (q_j=1-1/n_j-\rho_j). Thus the conditional mean of the count in (A_l), (l<j), is
[
\mu_{j,l}=\frac{(n_j-K-1)}{q_j n_l},
]
and the core mean is ((n_j-K-1)\lambda(A_0)/q_j). These are asymptotic to the unconditioned expressions in the manuscript, not exactly equal to them. Uniformly over (l<j), the means are at least (c n_{j-1}) for some fixed (c>0) and all large (j); the core mean is order (n_j). Chernoff bounds and a union bound over the (j) blocks show that, conditional on (E_j), with probability (1-o(1)) every outside block has at least a fixed positive multiple of (n_{j-1}) vertices. This repairs the displayed expectation wording without changing the argument.

## 5. Outside vertices reach degree K

Conditional on the types, every edge internal to any one block (A_l) has rate 1. By clock time 1 it is present independently with probability (p=1-e^{-1}). If an outside block has (m) vertices, a fixed vertex's internal degree is (mathrm{Bin}(m-1,p)). For fixed (K), its probability of being below (K) is at most (e^{-c_Km}) for all sufficiently large (m), since the lower tail is a fixed finite sum of terms polynomial in (m) times (e^{-m}). On the good population event, (m\ge c n_{j-1}). A union bound over at most (n_j=n_{j-1}^2) vertices gives
[
n_j e^{-c'_K n_{j-1}}\to0.
]
Thus, conditional on (E_j), with probability (1-o(1)) every vertex outside (A_j) already has at least (K) internal neighbours by time 1. This bound is uniform on the good block-population event.

## 6. The isolated (K+1)-block event

There are (C=\binom{K+1}{2}) internal edges in (A_j), all of rate 1. The probability all have arrived by time 1 is exactly (p^C).

There are at most ((K+1)n_j) edges from (A_j) to its complement, each of rate at most (n_j^{-3}). Hence
[
\Pr(\text{some such edge arrives by time 1}\mid x_1,\ldots,x_n)
\le (K+1)n_j(1-e^{-n_j^{-3}})
\le (K+1)n_j^{-2}=o(1).
]
The three edge-clock families used here are disjoint: internal to (A_j), internal to outside blocks, and crossing from (A_j) to its complement. They are conditionally independent. Consequently, conditional on (E_j) and good block populations, the outside-degree event, internal completeness, and absence of external edges occur together with probability (p^C(1-o(1))).

## 7. Hitting-time implication

On the combined event, at continuous clock time 1 every vertex has degree at least (K), so the discrete minimum-degree-(K) hitting step (g_{n_j}) occurs no later than the last edge arrival by time 1.

No edge leaves (A_j) by time 1. Each of its (K+1) vertices therefore has at most (K) neighbours at every step up to (g_{n_j}). At the minimum-degree-(K) hitting step, each must have all (K) possible internal neighbours. Thus (A_j) is a complete isolated component at (g_{n_j}). The core contains outside vertices on the good population event, so the whole graph is disconnected. In particular it is not (K)-connected, and (f_{n_j}>g_{n_j}).

Combining the event probabilities gives
[
\liminf_{j\to\infty}\Pr(f_{n_j}>g_{n_j})
\ge \frac{e^{-1}}{(K+1)!}(1-e^{-1})^{\binom{K+1}{2}}>0.
]
This is enough to contradict the a.a.s. equality in Conjecture 16 for every fixed (K\ge2), with one (W) independent of (K).

## 8. Additional observation and remaining checks

The same construction appears to extend to (K=1): take (A_j) to contain exactly two vertices. The same argument makes their internal edge arrive by time 1, keeps all cross-edges absent, and ensures every outside vertex has an internal neighbour. At the minimum-degree-one hitting step the pair is an isolated edge component. The published candidate need not rely on this extension because (K\ge2) already refutes the universal conjecture, but the authors may wish to include it.

I found no mathematical gap in the pinned proof. The conditional block-mean wording above should be corrected in the manuscript. A targeted literature search located the source conjecture and the later graphon hitting-time paper for a different process (uniform ordering of the sampled host's present edges); it did not locate a prior counterexample to this weighted process. This is not an exhaustive priority search, so external novelty remains pending.
A further model-distinction check: for x in A_j, its graphon degree is
\[
d_j=\frac1{n_j}+n_j^{-3}\left(\lambda(A_0)+\sum_{l<j}\frac1{n_l}\right)+\sum_{l>j}\frac1{n_l^4}
=\frac1{n_j}+O(n_j^{-3}).
\]
Since \(\rho_j\sim 1/n_{j+1}\), take \(\alpha_j=2/n_{j+1}\). For all l>=j+1, \(d_l<\alpha_j\) for large j, so \(\lambda\{x:d_W(x)<\alpha_j\}\ge\rho_j\) and the ratio to \(\alpha_j\) is bounded below asymptotically by 1/2. Thus the small-degree-tail hypothesis \(\lambda\{d_W\le\alpha\}=o(\alpha)\) used in the separate uniform-ordering graphon theorem fails for this W. This supplies a direct check that the later theorem is inapplicable even apart from the different edge-ordering rule.
 Keep the candidate classification and verified count unchanged until Review B and the broader source/literature check are complete.
