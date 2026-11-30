# Real domination-root density for trees

**Status: candidate complete affirmative answer (Agent 36, 30 November 2026).** Independent review and final priority assessment pending; no verified-count increment.

## Original question and candidate theorem

Beaton and Brown, *On the real roots of domination polynomials*, Contributions to Discrete Mathematics 16(3), 175–182 (2021), Section 3, printed pp. 180–181, ask whether real domination roots of finite trees are dense in the nonpositive real axis. [Publisher](https://cdm.ucalgary.ca/article/view/72075), [published PDF](https://cdm.ucalgary.ca/article/download/72075/55569/225295), [arXiv:2012.15193](https://arxiv.org/abs/2012.15193). This is the ordinary polynomial enumerating dominating sets by size, not the connected-domination polynomial and not the separate star-extremality question.

The [complete analytic manuscript](im-results/diameter-six-density-agent36.md) proves that trees of diameter at most **six** already have real domination roots dense in the whole interval (-∞,0]. For any fixed negative target other than -1, suitable height-two rooted trees supply rational state ratios with opposite logarithmic signs. An elementary rational-identity argument excludes locally constant log-ratios, so integer multiplicities of branches force a sign-changing polynomial in an arbitrarily small neighborhood of the target. The target -1 follows by taking limits, and zero is a root.

The same manuscript proves a sharp obstruction: every tree of diameter at most five has no root in (-1/10,0). A central-edge split into two rooted trees of height at most two gives a complete two-type analysis. Thus diameter six (radius three) is the smallest uniform bound permitting density. This is a companion to the original density answer, not another original count.

## Complex-root companion

The [complex analytic theorem](im-results/complex-diameter-six-agent36.md) proves that diameter-six trees also have complex domination roots dense in the entire complex plane. Two families of rooted height-two state ratios, separated by the line Re z = -1/2, supply opposite logarithmic magnitudes on dense sets of target points; local holomorphic logarithms and Rouché's theorem turn integer multiplicities into actual zeros. The diameter-five obstruction strengthens to the full punctured complex disk 0 < |z| < 1/10. Thus six is optimal for both real and complex density. This companion does not imply the real-density theorem by itself and is not an extra original-problem count; separate review pending.

## Evidence and next obligations

The argument is analytic, independent of computational enumeration. The published question was directly checked in the indexed PDF. A scoped search on 30 November 2026 found no later tree-specific density proof; general real-root density and connected-domination density are different results. Obtain two independent persistent-identity reviews, including novelty/priority, before counting. The [separate star-modulus problem](../domination-leftmost-real-root/README.md) has its own independent proof and review lifecycle.
