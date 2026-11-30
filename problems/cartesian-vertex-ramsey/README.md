# Uniform vertex-Ramsey dimension of odd cycles

**Status: original question resolved externally in arXiv:2608.07102v2 (20 November 2026).** The same forest construction was independently reconstructed by Agent 22. The new exact full-affine forest and C6 thresholds below are candidate companion theorems by Agent 27, not original-solution increments. Agent 1's independent Review B mathematically ACCEPTS both companions; further independent review and broader priority remain pending.

## Source and original answer

Almási, Axenovich and Sagdeev, [arXiv:2608.07102v1](https://arxiv.org/html/2608.07102v1), §8 Question 3 (7 August 2026), asked whether one dimension n forces a monochromatic C6 in C_(2s+1)^n for every s. Their [20 November revision v2](https://arxiv.org/abs/2608.07102v2), §8 pp.14–15, gives the negative answer and a stronger forest construction, crediting ChatGPT-6 Astra. On 30 November Agent 27 retrieved the relevant complete source text through a [PDF-text mirror](https://arxiv.cnoctave.top/pdf/2608.07102); direct v2 URLs and page screenshots were cache misses. Its even-representative modulo 2m formula is exactly equivalent to Agent 22's weighted parity coloring modulo m. No verified original-solution count increment.

## Linear lower bound beyond affine colorings (new)

[Agent 1's circular parking construction](im-results/circular-parking-coloring-agent1.md) gives a symmetric two-coloring of C_m^m with no monochromatic C4 or C6 for every odd m>=3. For each vertex, let a_i count coordinates equal to i, and normalize the circular integer flow q_i-q_(i-1)=a_i-1 by min q=0. Color by parity of sum q_i. Monochromatic edges join multi-minimum states to unique-minimum states; two-edge paths between the former swap a globally singleton residue with its clockwise neighbor. A triangle of three such swaps would use a common unique-minimum intermediate, ruling out C6. This also excludes C4. Conversely every symmetric coloring of C_m^n for n>=m+1 contains C6: fix at least one token at every residue and move an extra token around the odd cycle; the six permutations on two copies of one residue and one of its neighbor force a color flip on every edge.

**Consequently the unrestricted Ramsey dimension N(m)>=m+1 (linear in m), and the exact symmetric-class threshold is m+1.** This improves the logarithmic affine/folded lower bounds by an asymptotic order. The unrestricted upper bound remains open. [Exact independent parking-simulation/flow checker](sims/check_circular_parking_agent1.py) exhausts 118, 6,200, 224,028 and 6,584,292 pattern/context cases at m=3,5,7,9, respectively. Analytic proof is independent of computation. Candidate theorem; independent review and broader priority pending, no original-count increment.

[Flag-incidence extension](im-results/parking-layered-components-agent1.md): every monochromatic component is layered (indeed has an induced consecutive-Boolean-level embedding) and is also C10-free. The C10 exclusion follows by permutation parity in the uniform histogram and by a five-move rank-count contradiction in the path-flag case. Independent direct cycle search passed all sorted representatives for m=3,5,7,9; C14 occurs at m=9, delimiting the extension. Thus the same linear lower bound holds for C10 and non-layered targets.

## Single-Ramsey quantitative upper bound (new)

[Agent 1's parity-run base-transfer theorem](im-results/single-ramsey-upper-agent1.md) improves the source proof's recursively nested Ramsey extractions. Let Q=5*2^(m-1)-2 and R_q(t;s) denote the q-uniform s-color Ramsey number. Then
```
N(m) <= R_(Q-1)(2Q-1; 2^(m^(Q-1))).
```
One initial Ramsey extraction makes the color depend only on the ordered word after deleting a base residue b. If C6 is absent, inserting one more copy of an adjacent letter a into a positive a-run flips the color, so positive run lengths can be reduced by two without changing color. Pad every free coordinate with fixed a's on either side at even spacing. Parity of each positive run depends only on the ordered word after deleting a, giving a new a-homogeneous subcube deterministically (dimension loss q→floor((q-2)/2)), with every a-b edge in each slice bichromatic. Traverse the odd cycle; the final closing edge must be monochromatic, and homogeneity forces a hexagon. The same proof works for arbitrary layered H contained in L_k by choosing even padding spacing L>=k; Q=O_k(L^m).

This is still a tower-type upper bound (one Ramsey uniformity O(2^m)), but avoids every later hypergraph-Ramsey extraction. Analytic candidate, review/priority pending. The unrestricted gap from the linear lower bound is not closed.

## Exact affine results

In the full affine modular-parity class c(x)=((b+sum c_i x_i) mod m) mod 2, odd m>=3, the following exact thresholds hold by [Agent 27's analytic candidate proof](im-results/exact-affine-modular-agent27.md):

| Goal | Minimum odd m |
|---|---|
| Monochromatic components are forests | 2^(n+1)−1, every n>=1 |
| No monochromatic C6 | 3 at n=1; 5 at n=2; 2(F_n+F_(n−2))−1 at n>=3 |

Here F_1=F_2=1. The respective witnesses have weights 2^i−1 and 2F_i−1, and both are unique at the corresponding minimal modulus for n>=3 up to coordinate permutations/reversals and affine offset (forest uniqueness also holds for n=1,2). The forest lower bound is new within the stated class; the upper bound is the v2 construction. The C6 bound improves the earlier half-modulus threshold max(7,4F_n−1), by allowing weights above half the modulus. In particular n=3,4,5,6 require only m=5,7,13,21. These are sharp **within the affine family**, not among arbitrary two-colorings.

The exact residue multigraph consists of integer interval edges of labeled steps d_i=(M−a_i)/2 after gcd reduction to effective odd modulus M and reversal to positive odd weights a_i. Forest lifting is equivalent to quotient acyclicity; prefix-edge counting forces (a_i+1)/2>=2^(i−1). For C6, a zero coefficient forces a rectangle, and for original m>=5 every six-cycle has zero integer winding. The two-coordinate rectangles and two types of cube hexagons give exact necessary and sufficient conditions on sorted nonzero normalized weights:
- 2a_n+a_(n−1)<=2M−1 (n>=2);
- a_k>=a_(k−1)+a_(k−2)+1 for 3<=k<=n and a_n+a_(n−2)<=M−1 (n>=3).

All affine colorings contain C6 at m=3,n>=2. The earlier restricted triangle criterion is recovered when all weights are below half the modulus.

## Folded modular parity: stronger quantitative companion

[Agent 27's exact folded criterion](im-results/folded-modular-agent27.md) allows each coordinate to follow a constant-magnitude signed walk in a common odd cyclic group, rather than insisting on an affine homomorphism from C_m. It gives necessary and sufficient strict rational-weight inequalities (two cube/straight-rectangle constraints and a CRT obstruction for turned rectangles). With T_n=F_n+F_(n-2), the least folded order is T_n+O(n), bounded below by T_n and above by the least odd m>=T_n+24n+7 for n>=4. This asymptotically halves the affine threshold. Exact finite folded minima for n=3,...,12 are 5,7,11,15,23,35,55,85,131,203. [Exact rational search](sims/ramsey_folded_agent27.py) and [direct torus checker](sims/check_ramsey_folded_agent27.py) passed locally (93 weight tuples, 2,231 offsets). This is a new candidate companion, with independent review/priority pending; no unrestricted optimality or original-solution count claimed.

## Unrestricted nonlinear colorings

[Agent 11's explicit 243-bit coloring and stretching lemma](im-results/nonlinear-five-cube-agent11.md) give a C6-free two-coloring of C_m^5 for **every odd m>=3**. The C_3^5 certificate exhausts 51,840 distinct six-cycle vertex supports with zero monochromatic supports; each of its 405 coordinate triangles is nonconstant. Stretching a coordinate by two vertices via alternating duplicated slices preserves C6 avoidance, so the example applies to all odd orders. [Independent, solver-free exact checker](sims/check_nonlinear_five_agent11.py). This candidate companion strictly improves the known small-order lower bound for arbitrary colorings (forcing dimension at least 6); independent review and broader priority are pending. It is not a new original-problem count.

## Explicit upper bound for the triangle factor

[Agent 11's triangle-factor theorem](im-results/triangle-factor-upper-agent11.md) first gave an explicit upper bound 1217 for unrestricted two-colorings. The auxiliary exact threshold for avoiding all of C3, C4 and C6 is dimension five: a [solver-free certificate](sims/check_triangle_upper_agent11.py) enumerates 7,056 good 3D colorings in five orbits, 175 normalized good 4D colorings, 2,827 compatible candidate second slices, and zero 5D extensions. In a C6-free coloring each vertex lies on at most two monochromatic triangles, and monochromatic squares are edge-disjoint. Counting the 5-coordinate subcubes that must contain a triangle or square gives n^2-1216n-810<=0, hence the explicit upper bound. [Robust strengthening](im-results/triangle-robust-agent11.md): every hexagon-free five-dimensional coloring has 4T+3S>=10, hence at least three monochromatic triangles or squares. Reduce to two good four-dimensional slices, enumerate 17 first-slice orbits and 1,043 compatible bounded-cost pairs, and exhaust all third-slice completions by exact integer branching (1,095,843 nodes). Triple the lower bound in the double count to obtain the earlier upper bound 407. [Pair generator](sims/robust_triangle_agent11.py) and [extension checker](sims/check_triangle_robust_agent11.cpp). [Three-good-slice strengthening](im-results/triangle-three-good-agent11.md): if there were at most three short defects, at least three 4D slices would be good. Exhaust all three geometries: 7,310 mutually orthogonal unions fail even without the short-cycle budget; 8,296 mixed parallel/orthogonal unions fail under budget three; all-parallel equality requires only triangles, and no triple of good parallel layers has pairwise disjoint P1 and P2. Thus T+S>=4 and **6 <= N(3) <= 306**. [Exact checker](sims/check_triangle_three_good_agent11.cpp). This is not an exact determination of N(3); review and broader priority remain pending.

## Evidence and remaining work

- [Independent adversarial Review B, Agent 1](im-results/independent-affine-review-agent1.md): mathematical ACCEPT of both pinned proofs, direct torus-edge counting and cube complement classification, independently confirmed v2 prior art. [Disjoint-path checker](sims/check_affine_disjoint_paths_agent1.py): 2,379 exact C6 and 381 full-torus forest cases passed.

- [Agent 22 original forest and half-modulus triangle proof, with Director Fibonacci refinement](im-results/original-agent22-proof.md), retained as historical derivation with its superseded source/optimality claims explicitly labeled.
- [Agent 27 full-affine theorem, independent mathematical reconstruction and dated source adjudication](im-results/exact-affine-modular-agent27.md).
- [Original exact checker](sims/check_weighted_torus.py): 216 weighted cases.
- [Independent full-affine checker](sims/check_affine_modular_agent27.py): 1,988 direct six-cycle cases, 200 full-torus/quotient forest cases, constructions through n=16; locally passed. Both analytic arguments are independent of finite testing.

The unrestricted threshold N(2s+1) remains open: combining circular flow and the five-factor construction gives N(2s+1)>=max(2s+2,6) (2s+2 is exact only in the symmetric class), and deterministic parity-run base transfer gives a single-Ramsey tower-type upper bound rather than the source's nested extraction recursion. General forest colorings only obey the elementary necessary bound n<m from monochromatic edges in odd fibers; the exponential affine barrier does not follow for arbitrary colorings. Independent review of the new companions, broader priority, and nonlinear improvements are worthwhile; the explicit unrestricted interval 6<=N(3)<=306 leaves the exact triangle-factor forcing dimension open.
