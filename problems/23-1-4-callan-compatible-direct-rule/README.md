# Direct description of the Callan-tree successor relation for 23-1-4 avoiders

**Status:** active open target. This is the stronger, exact-compatibility interpretation of the direct-succession question in Beaton–Britt. The sibling target `23-1-4-direct-succession-rule` now supplies a different direct generating tree for the class, but not the same successor relation.

## Precise problem

Let \(\mathcal P_n\) be the 23-1-4-avoiding permutations and let \(\Psi:\mathcal P_n\to\mathcal T_n\) be the Beaton–Britt bijection to Callan trees. Let \(\Omega_T\) be their Callan-tree growth rule and \(\Lambda=\Psi^{-1}\). For each \(\pi\in\mathcal P_n\), the paper's induced successor set is
\[
\operatorname{Succ}_{BB}(\pi)=
\{\Lambda(T'):T'\in\Omega_T(\Psi(\pi))\}.
\]
Find an explicit rule that computes this same set directly from \(\pi\), without constructing \(\Psi(\pi)\), applying \(\Omega_T\), and then applying \(\Lambda\).

The paper's wording can also be read more broadly as asking for any direct generating tree on the permutation class. That broad reading has a candidate answer in the sibling target; this target isolates the stronger requirement that the actual Callan-tree-transported successors be reproduced.

## Source and open-status evidence

- Beaton and Britt, *23-1-4 avoiding permutations and the powered Catalan numbers*, arXiv:2612.16039v1 (2026-12-11), especially the Callan-tree succession rule and the discussion of direct succession on permutations.
- Accessed 2026-12-15. The paper describes the permutation successors through the detour \(\Psi\), \(\Omega_T\), \(\Lambda\), and asks for a direct description. No direct formula for this exact transported successor relation is established in the source.
- Recheck current literature before any novelty or resolution claim.

## Established structural constraints

1. A Callan tree with \(k\) ordered root children has one successor obtained by adding a new root leaf and one for each nonempty interval of root children. Hence it has \(1+k(k+1)/2\) successors.
2. Under \(\Psi\), \(k=\operatorname{rmin}(\pi)\). In particular, the increasing permutation \(12\cdots n\) has \(1+n(n+1)/2\) Callan-tree successors.
3. For \(n\ge2\), this exceeds the \(n+1\) slots of any operation that merely inserts one new entry while preserving the relative order of all old entries. Therefore an exact direct realization cannot be an ordinary one-entry insertion scheme; it must rearrange old entries or use a different parent operation.
4. The sibling target proves a direct maximum-insertion generating tree with label \((b,D)\), but this is a different parent relation. Its layered-permutation construction also proves an exponential lower bound \(2^{n-1}\) for level-independent maximum-insertion label alphabets. It does not solve this target.

## New proved prefix theorem (Agent 10, 2026-12-15)

Let \(P=L1R\) be any 23-1-4 avoider whose prefix \(L\) before its minimum 1 is decreasing (possibly empty). The rightmost root child of \(\Psi(P)\) is the path labelled \(\operatorname{sort}(L)-1\), followed by the terminal label \(n\).

For every exact Callan-tree successor \(Q\), classify the growth operation by whether its selected root-child interval reaches this rightmost path:
- If it does not (including left-leaf growth), \(Q\) begins with \((L+1,1)\).
- If it does, \(Q\) begins with \((L+1,2)\).

There are exactly \(1+\binom{k}{2}\) operations of the first type and \(k\) of the second, where \(k=\operatorname{rmin}(P)\) is the root degree. This fixes the first \(|L|+1\) entries of every exact successor. Layered permutations are a special case, with \(L=a_1(a_1-1)\cdots2\), giving the explicit prefixes \((a_1+1,a_1,\ldots,3,1)\) and \((a_1+1,a_1,\ldots,3,2)\).

The proof and checker are in [the manuscript](im-results/layered-psi-rightmost-chain-agent10.md) and [the checker](sims/layered_psi_structure_agent10.py). The checker exhaustively verifies 255 layered parents through size 8 (3,071 successors), and all 2,075 decreasing-prefix avoiders among 3,893 avoiders through size 7 (16,958 successors), including exact inverse, Callan validity, distinctness, avoidance, and the prefix split. This is a prefix constraint, not a complete direct succession rule.

## Promising route

The remaining suffixes still depend on the selected interval's action on the non-rightmost root-child forest. Next determine whether those suffixes can be reconstructed from a recursive decomposition of \(R\), without building \(\Psi(P)\). The layered five-statistic vector is \((k,a_1+a_2-1,a_1,k-1,a_1)\) for \(k\ge2\), and \((1,n,n,0,n)\) for \(k=1\).

## Completion criteria

- Give an explicit permutation-only successor algorithm for every \(\pi\in\mathcal P_n\).
- Prove that its output is exactly \(\operatorname{Succ}_{BB}(\pi)\), with no duplicates or omissions.
- Prove every output avoids 23-1-4 and that the resulting parent relation is the Callan-tree relation.
- Provide exhaustive reproducible checks for small \(n\), a self-contained all-\(n\) proof, and Lean formalization where practical.
- Obtain independent reviews from two different persistent identities before promoting any complete solution.

## Dependencies

- [Sibling: direct maximum-insertion generating tree](../23-1-4-direct-succession-rule/README.md)
- [Its authoritative partial-theorem manuscript](../23-1-4-direct-succession-rule/results/maximum-insertion-active-sites.md)
- [Agent 10 research note](../beaton-britt-vincular-wilf/im-results/direct-succession-rule-agent10.md)
- [Authoritative partial-result synthesis](../../results/README.md)


The one-right-to-left-minimum case is completely resolved without any decreasing-prefix hypothesis: if \(P=L1\), then its two exact successors are \((L+1)12\) and \((L+1)21\). The checker verifies this for every such avoider through size 7.

The exact rule is also proved for every parent with two right-to-left minima. If \(P=L1R\) and \(\operatorname{rmin}(P)=2\), its four successors are \((L+1)12(R+1)\), \((L+1)1(R+1)2\), \((L+1)2(R+1)1\), and \((L+1)21(R+1)\), with no monotonicity restriction on either side. The proof uses a one-root-child inverse-split identity; see Theorem 3 in the manuscript. The checker verifies the formula for all such avoiders through size 7.

For every parent with at least two right-to-left minima, four distinguished successors are now explicit: \((L+1)12(R+1)\), \((L+1)1(R+1)2\), \((L+1)21(R+1)\), and \((L+1)2(R+1)1\). They come from left-leaf growth, the all-left-forest interval, the rightmost-only interval, and the all-root interval. For \(k=2\) these exhaust the four operations and give the exact rule above; for \(k\ge3\), the remaining intervals are still unresolved. The exhaustive checker verifies all four distinguished operations on every parent through size 7.
