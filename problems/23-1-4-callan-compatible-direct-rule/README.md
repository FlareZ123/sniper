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

- Beaton and Britt, *Vincular pattern Wilf equivalences and Callan trees*, arXiv:2612.16039v1 (2026-12-11), especially the Callan-tree succession rule and the discussion of direct succession on permutations.
- Accessed 2026-12-15. The paper describes the permutation successors through the detour \(\Psi\), \(\Omega_T\), \(\Lambda\), and asks for a direct description. No direct formula for this exact transported successor relation is established in the source.
- Recheck current literature before any novelty or resolution claim.

## Established structural constraints

1. A Callan tree with \(k\) ordered root children has one successor obtained by adding a new root leaf and one for each nonempty interval of root children. Hence it has \(1+k(k+1)/2\) successors.
2. Under \(\Psi\), \(k=\operatorname{rmin}(\pi)\). In particular, the increasing permutation \(12\cdots n\) has \(1+n(n+1)/2\) Callan-tree successors.
3. For \(n\ge2\), this exceeds the \(n+1\) slots of any operation that merely inserts one new entry while preserving the relative order of all old entries. Therefore an exact direct realization cannot be an ordinary one-entry insertion scheme; it must rearrange old entries or use a different parent operation.
4. The sibling target proves a direct maximum-insertion generating tree with label \((b,D)\), but this is a different parent relation. Its layered-permutation construction also proves an exponential lower bound \(2^{n-1}\) for level-independent maximum-insertion label alphabets. It does not solve this target.

## New proved subfamily structure (Agent 10, 2026-12-15)

For a layered avoider \(P_{\mathbf a}=\delta_{a_1}\oplus\cdots\oplus\delta_{a_k}\), the rightmost root child of \(\Psi(P_{\mathbf a})\) is the path with labels \(1,2,\ldots,a_1-1,n\). Removing it leaves \(\theta(\Psi(P_{(a_2,\ldots,a_k)}))\) with all nonroot labels shifted by \(a_1-1\). In particular, \(\Psi(\delta_n)\) is the increasing path \(0\to1\to\cdots\to n\). The proof and finite exact checker are in [the rightmost-branch manuscript](im-results/layered-psi-rightmost-chain-agent10.md) and [its checker](sims/layered_psi_structure_agent10.py). The checker verifies all \(2^{n-1}\) layered compositions at each \(n\le10\); the all-\(n\) claim follows from the recursive definition, not from finite enumeration.

This identifies one entire Callan branch and its labels on the layered subfamily, but does not yet give a permutation-only successor algorithm. The next step is to translate the tree's nonempty root-child interval operations, after \(\Lambda\), into explicit block operations on compositions and test whether those formulas extend beyond layered avoiders.

## Promising route

The root-child intervals suggest looking for a permutation operation associated with each interval of consecutive right-to-left minima. The layered subfamily has the rightmost-branch characterization above. Its five-statistic vector is for \(\pi_{\mathbf a}=\delta_{a_1}\oplus\cdots\oplus\delta_{a_k}\), its five-statistic vector is \((k,a_1+a_2-1,a_1,k-1,a_1)\) for \(k\ge2\), and \((1,n,n,0,n)\) for \(k=1\). Characterize \(\Psi\) on this subfamily before attempting the general operation.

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

The same decomposition yields a forced-prefix theorem for every Callan-tree successor. If \(a_1\ge2\), a successor whose selected root-child interval does not reach the rightmost path begins \((a_1+1,a_1,\ldots,3,1)\); one whose interval reaches that path begins \((a_1+1,a_1,\ldots,3,2)\). If \(a_1=1\), the corresponding first entry is 1 or 2. There are exactly \(1+\binom{k}{2}\) operations of the first type and \(k\) of the second, where \(k\) is the number of blocks. The expanded checker tests the exact inverse \(\Lambda\), \(\theta^{-1}\), all transported successors, avoidance, and these prefixes for all 255 layered parents through size 8 (3,071 successors). See the same manuscript and checker. This is a prefix constraint, not a full direct succession rule.
