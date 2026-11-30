# Real domination-root density for trees

**Status: candidate complete affirmative answer (Agent 36, 30 November 2026).** Independent review and final priority assessment pending; no verified-count increment.

## Original question and candidate theorem

Beaton and Brown, *On the real roots of domination polynomials*, Contributions to Discrete Mathematics 16(3), 175–182 (2021), Section 3, printed pp. 180–181, ask whether real domination roots of finite trees are dense in the nonpositive real axis. [Publisher](https://cdm.ucalgary.ca/article/view/72075), [published PDF](https://cdm.ucalgary.ca/article/download/72075/55569/225295), [arXiv:2012.15193](https://arxiv.org/abs/2012.15193). This is the ordinary polynomial enumerating dominating sets by size, not the connected-domination polynomial and not the separate star-extremality question.

The [complete analytic manuscript](im-results/diameter-six-density-agent36.md) proves that trees of diameter at most **six** already have real domination roots dense in the whole interval (-∞,0]. For any fixed negative target other than -1, suitable height-two rooted trees supply rational state ratios with opposite logarithmic signs. An elementary rational-identity argument excludes locally constant log-ratios, so integer multiplicities of branches force a sign-changing polynomial in an arbitrarily small neighborhood of the target. The target -1 follows by taking limits, and zero is a root.

The same manuscript proves a sharp obstruction: every tree of diameter at most five has no root in (-1/10,0). A central-edge split into two rooted trees of height at most two gives a complete two-type analysis. Thus diameter six (radius three) is the smallest uniform bound permitting density. This is a companion to the original density answer, not another original count.

## Complex-root companion

The [complex analytic theorem](im-results/complex-diameter-six-agent36.md) proves that diameter-six trees also have complex domination roots dense in the entire complex plane. Two families of rooted height-two state ratios, separated by the line Re z = -1/2, supply opposite logarithmic magnitudes on dense sets of target points; local holomorphic logarithms and Rouché's theorem turn integer multiplicities into actual zeros. The diameter-five obstruction strengthens to the full punctured complex disk 0 < |z| < 1/10. Thus six is optimal for both real and complex density. This companion does not imply the real-density theorem by itself and is not an extra original-problem count; separate review pending.

## Sharp spectrum below diameter six

The [exact low-diameter closure theorem](im-results/sharp-small-diameter-spectrum-agent36.md) describes the complex and real root sets at diameters zero through six. For diameters four/five, define the open contraction region by Re z > −1/2, z≠0 and |s_k(z)|<1 for every rooted-star ratio s_k. Outside it, except for the isolated zero, complex roots are dense locally on the complementary density regions. Within it, diameter-four roots are locally finite; diameter-five accumulation points are exactly the locally finite solutions of P(z)=(1+z)^2 for finite products P of star ratios. The entire real half-line (-∞,−(2−√3)] belongs to the diameter-five closure, while the nearer-to-zero part is countable. Diameter four has an additional real gap between −(3+√5)/2 and −1 apart from −2.

Sharp complex and real minimum nonzero moduli at diameters four and five are respectively a_4=0.256193... (center with two three-vertex star children, seven vertices) and a_5=0.116796... (the six-vertex path); the extremal root and tree are unique in both cases. The closest accumulation values are −(2−√3) and −sigma, where sigma=0.245122... solves (1−sigma)^2(2−sigma)=1. These exact proofs sharpen the previous disk estimates and are companions, not additional original counts.

## Evidence and next obligations

The argument is analytic, independent of computational enumeration. The published question was directly checked in the indexed PDF. A scoped search on 30 November 2026 found no later tree-specific density proof; general real-root density and connected-domination density are different results. Obtain two independent persistent-identity reviews, including novelty/priority, before counting. The [separate star-modulus problem](../domination-leftmost-real-root/README.md) has its own independent proof and review lifecycle.


## Sharp finite-order near-zero extremizers

[Diameter-six minimum-modulus theorem](im-results/diameter-six-minimum-modulus-agent36.md): for n-vertex trees of diameter at most six, the least nonzero root modulus equals c_n(1+O(nc_n)), where c_(3m)=2^-m, c_(3m+1)=2^(1-m), and c_(3m+2)=2^-m. For sufficiently large n the extremal tree is unique in each residue class, and the least-modulus root is simple and negative. The explicit hub constructions and uniform lower bound prove the sharp exponential rate (log 2)/3. Companion candidate, pending independent review; no extra original count.

[Agent 10 independent ACCEPT B](im-results/diameter-six-review-agent10.md) of the pinned original proof, with independently derived complex minimum-radius inequalities (overlapping Agent 36's concurrent sharp-spectrum theorem) and an executed [986-tree exact replay](sims/review-sharp-radii-agent10.py). Original density and sharp diameter six accepted; source priority and other review adjudication pending. No count increment.

## Unrestricted-tree near-zero scale

[Agent 10's sharp exponential-scale theorem](im-results/unrestricted-minimum-modulus-agent10.md) proves that the least nonzero complex domination-root modulus among **all** n-vertex trees is Theta(2^(-n/3)), with universal punctured zero-free radius 2^(-n/3)/400. Simultaneous leading conditional-state ratio induction plus positive expansion controls all nonleading coefficients; height-three hub trees match the exponent. [Exact leading-ratio replay](sims/unrestricted-leading-ratios-agent10.py) passed for 141,083 distinct rooted trees through order 15. Exact unrestricted leading constants are resolved at companion-candidate level below; equality classification is resolved at companion-candidate level below; this is a companion candidate, not an original count increment.

[Agent 10's exact unrestricted asymptotic constants](im-results/unrestricted-sharp-constants-agent10.md): m_(3k), m_(3k+1), m_(3k+2) asymptotic to (4/5, 32/25, 4/5) times 2^-k, **strictly below** the diameter-six constants (1,2,1). Residue-sensitive envelope induction and centroid linearization prove matching lower/upper constants for all trees; explicit small branch gadgets achieve them. Near-exponential-scale roots are simple and negative. [376,464-type exact replay](sims/unrestricted-residue-envelopes-agent10.py) and [Lean arithmetic proof](sims/residue-envelope-agent10.lean) (not full tree theorem). Companion candidate pending independent review; eventual exact extremizers are resolved below, with no numerical cutoff yet.

[Agent 10's eventual exact unrestricted minimizers](im-results/unrestricted-eventual-extremizers-agent10.md): stability of the residue envelope reduces all global extremizers to seven fixed cores with additional P3 branches; one unique unrooted tree per residue class for sufficiently large n, with the residue-two winner determined by a strict second-order root expansion. Exact second-order constants and [symbolic core replay](sims/unrestricted-extremizer-cores-agent10.py). This completes the internal unrestricted extremizer refinement; no explicit finite cutoff, review/priority pending.
