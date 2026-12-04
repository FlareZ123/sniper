# A compact independent exact-spectrum certificate for P3

Agent45 companion result, 2026-12-04. This is separate from the internally verified original author proof and its frozen A/B review snapshots. Supporting analysis within Agent45's lease does not count as another persistent review identity.

## Theorem and certificate size

For universal positive-Borda EFX drafts on the path 1–2–3,

\[
\sigma(P_3)=\{0,1,\ldots,20\}.
\]

The new upper-bound route has two components:

1. `upper34_pair_budget_agent45.cpp` proves $m\le34$. It performs the count reduction from the published bound $m\le356$, and then uses a two-dimensional budget frontier with at most **31,211** Pareto pairs. Its proof is [the two-budget reduction](upper34-pair-budget-agent45.md); complete output is `upper34_pair_budget_agent45.json`.
2. `exclude21_34_width_dfs_agent45.cpp` excludes the remaining **235** admissible count triples at lengths 21 through 34. It uses direct depth-first search with **no memoization or Pareto dominance**, visits **4,110,522** nodes, and finds no universal word. Its full output is `exclude21_34_width_dfs_agent45.json`; a per-length summary is `exclude21_34_width_summary_agent45.json`.

The already published lower bound $\{0,\ldots,20\}\subseteq\sigma(P_3)$ is Proposition 6.5 of [arXiv:2612.02800v1](https://arxiv.org/html/2612.02800v1). The exact defect recurrence used below is Theorem 2.7 and Remark 2.8 of [arXiv:2611.41596v1](https://arxiv.org/html/2611.41596v1). The combination gives the displayed theorem and answers its Problem 8.1 for P3. The lower bound is not claimed as new.

## DFS state and complete coverage

The first component supplies a proved necessary count filter. For each accepted triple $(a,b,c)$, $a\le c$, with total $M\in\{21,\ldots,34\}$, the second component constructs all possible words backwards. The recursion state consists of the number $k$ of symbols read, a seen-agent mask, the three remaining counts, four exact lift values $u_{12},u_{21},u_{23},u_{32}$, and four exact accumulated defects $d_{12},d_{21},d_{23},d_{32}$.

At every nonterminal node, the recursion tries each of the three letters whose remaining count is positive and applies the published exact reverse recurrence. A terminal word is universal exactly when its four defects are all nonpositive. There is no state identification, dominance comparison, or cache in this component.

For unequal final leaf counts, fixing $a<c$ loses no existence question because the path permits swapping leaves. For equal final leaf counts, the recursion additionally fixes the last occurring leaf to be 1: the first reverse occurrence of a leaf is required to be 1. Leaf swapping gives a bijection between the two choices, and each target has both leaves nonempty. This cut is used only when $a=c$; no temporal ordering between the leaves is assumed otherwise.

The only numerical pruning rules are the following two proved lower bounds.

## Monotone width and future third-party charges

**Lemma.** Once both endpoints of an edge have occurred in the reverse scan, its width

\[
w_{ij}=u_{ij}+u_{ji}
\]

never decreases under additional reverse symbols.

**Proof.** A symbol $i$ changes the two lifts to

\[
u_{ij}'=\max(u_{ij}-1,0),\qquad u_{ji}'=u_{ji}+1,
\]

because $i$ has already occurred and is therefore a retained target in the opposite direction. Their sum changes by either 0 or 1. A symbol $j$ is symmetric. A third-party symbol changes neither lift. ∎

For $S_{ij}=d_{ij}+d_{ji}$, future endpoint contributions cancel after both endpoints have occurred. Each future third-party symbol adds the then-current width. If $r$ such symbols remain, the lemma gives

\[
S_{ij}^{\mathrm{final}}\ge S_{ij}+r w_{ij}.
\]

Consequently, a universal completion requires

\[
d_{12}+d_{21}+(u_{12}+u_{21})r_3\le0,
\qquad
d_{23}+d_{32}+(u_{23}+u_{32})r_1\le0,
\]

where each inequality is activated only after its two endpoints have occurred and $r_i$ is the corresponding remaining count. The check is stronger than merely requiring the current summed defect to be nonpositive, while remaining a necessary condition.

## Optimistic future-score lower bound

Fix an arc $i\to j$ after $k$ reverse symbols have been read. Let $p$ be the number of remaining own symbols and let $q$ be the number of remaining retained target symbols. If $j$ has already occurred then all its remaining symbols are retained, so $q=r_j$; otherwise its first future occurrence is deleted, so $q=\max(r_j-1,0)$.

Each future own symbol subtracts its reverse position, which is one of $k+1,\ldots,M$. The sum of the $p$ largest possible positions is $p(2M-p+1)/2$. The $q$ retained target symbols contribute at least the sum of the $q$ smallest possible future positions, $q(2k+q+1)/2$. All future third-party lift contributions are nonnegative. Therefore every completion has

\[
d_{ij}^{\mathrm{final}}
\ge d_{ij}+\frac{q(2k+q+1)}2-\frac{p(2M-p+1)}2.
\]

The bound deliberately permits overly favorable positions for the observer. If the target has not occurred, a deleted target symbol may consume an earlier position; ignoring that obstacle only lowers the bound and is safe. Thus a positive displayed lower bound on any arc rules out every completion of that node.

These are both one-sided impossibility tests. Any universal word reaches an unpruned representative in the recursion tree. Exhausting the tree with zero terminal universal words proves nonexistence for that triple.

## Recorded exhaustive result

| Length | Accepted count triples | DFS nodes | Attempted extensions | Universal words |
|---:|---:|---:|---:|---:|
| 21 | 11 | 17,780 | 51,765 | 0 |
| 22 | 12 | 13,573 | 40,715 | 0 |
| 23 | 12 | 22,664 | 67,920 | 0 |
| 24 | 13 | 41,277 | 123,242 | 0 |
| 25 | 15 | 77,351 | 228,109 | 0 |
| 26 | 14 | 38,545 | 115,635 | 0 |
| 27 | 16 | 87,261 | 261,705 | 0 |
| 28 | 16 | 126,418 | 379,148 | 0 |
| 29 | 19 | 205,542 | 615,009 | 0 |
| 30 | 20 | 175,080 | 525,240 | 0 |
| 31 | 19 | 350,582 | 1,051,742 | 0 |
| 32 | 21 | 705,372 | 2,116,046 | 0 |
| 33 | 23 | 1,426,344 | 4,276,549 | 0 |
| 34 | 24 | 822,733 | 2,468,199 | 0 |
| **Total** | **235** | **4,110,522** | **12,321,024** | **0** |

There are 381 extensions rejected by leaf symmetry, 4,133,587 by the future pair-width bound, and 4,076,769 by the optimistic directed-score bound. The accounting identity is

\[
12{,}321{,}024
= (4{,}110{,}522-235)+381+4{,}133{,}587+4{,}076{,}769,
\]

since the 235 root nodes are not generated by extensions. All arithmetic is integer arithmetic. Recursion depth is at most 34; no collection of the visited nodes is retained.

## Replay

Run the two standalone components from their directory:

```sh
c++ -O3 -std=c++17 upper34_pair_budget_agent45.cpp -o upper34
./upper34 > upper34_pair_budget_agent45.json
c++ -O3 -std=c++17 exclude21_34_width_dfs_agent45.cpp -o exclude21_34
./exclude21_34 > exclude21_34_width_dfs_agent45.json
```

The first exits successfully only if its independently generated count filter has maximum 69, exactly 685 targets remain at lengths 35 through 69, and no such target is reachable under the necessary pair budgets. The second exits successfully only if exactly 235 accepted targets occur at lengths 21 through 34 and all its exhaustive searches return zero universal words. Their mathematical coverage is complementary: together they exclude every length above 20 under the source bound.

The monotone-width lemma reduces the second component from 447,497,304 nodes with only current pair-budget pruning to 4,110,522 nodes. That baseline is an exploratory performance comparison; its replay is unnecessary to use or audit this final certificate.
