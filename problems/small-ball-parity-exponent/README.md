# High-dimensional parity small-ball exponential rate

**Status:** Proposed — explicitly raised as an open question in the current literature; no resolution found in the literature scan dated 2026-12-14.  
**Original source:** Chunyin Zhao and Muwen Li, “A sharp parity bound for signed sums of Euclidean unit vectors,” arXiv:2611.40315v1 (30 November 2026), §1.3; see also Hollom–Sorkin, “Double-jump phase transition for reverse Littlewood–Offord problems,” arXiv:2510.05044v2 (20 November 2026), Theorem 1.8.

## Precise problem

For fixed integer $d\geq3$ and $n\not\equiv d\pmod2$, define
$$
p_d(n)=\inf_{v_1,\ldots,v_n\in S^{d-1}}
2^{-n}\#\left\{\varepsilon\in\{-1,1\}^n:
\left\|\sum_{i=1}^n\varepsilon_i v_i\right\|_2^2\leq d-1\right\}.
$$
Determine the exponential decay rate of $p_d(n)$ as $n\to\infty$ through the parity class $n\not\equiv d\pmod2$. In particular, decide whether there exists a fixed $d\geq3$ and $c_d<2^{-1/2}$ with $p_d(n)\leq c_d^n$ for infinitely many admissible $n$, or whether the known exponent $1/2$ is optimal in every fixed dimension.

## Known evidence

- Zhao–Li Theorem 1.1 proves that the set counted above is nonempty for every admissible configuration, so the antipodal pair of a good signing gives the elementary lower bound $p_d(n)\geq2^{1-n}$.
- Hollom–Sorkin Theorem 1.8 gives examples with $p_d(n)\leq C_d2^{-n/2}$ for a constant depending on $d$. Their construction embeds the planar reverse Littlewood–Offord construction and uses orthogonal padding.
- Zhao–Li §1.3 explicitly asks whether some choice of vectors can make the probability decay at a faster exponential rate. This is direct dated evidence that the higher-dimensional exponent question was open in the 30 November 2026 preprint. A scan of public literature through 14 December 2026 found no credible resolution for fixed $d\geq3$; this status should be revisited before claiming novelty.

Thus the current rigorous range is
$$
2^{1-n}\leq p_d(n)\leq C_d2^{-n/2}.
$$
The gap is exponential and the problem is distinct from merely proving existence of one good signing.

## Initial investigation and proof obligations

A natural first attempt is to pair vectors with $|\langle v_i,v_j\rangle|\geq1/2$. For each pair, one of the two relative-sign branches has shorter sum $w=v_i\pm v_j$ with $\|w\|\leq1$. For fixed $d$, projective-sphere packing gives a constant $M_d$ such that a greedy pairing can leave at most $M_d$ unpaired vectors. However, applying a one-signing existence theorem to the compressed short vectors does **not** give a $2^{n/2}$ count: a fixed signing of the compressed list corresponds to only one original short-branch signing, not all $2^{n/2}$ assignments. A counting theorem for the compressed vectors or a way to exploit the long branches is still needed. This route is currently blocked, not a proof.

Potential directions:
1. Establish a counting/stability refinement of the parity balancing theorem, possibly by counting vertices or one-flip rounding outcomes in the associated cube section.
2. Exploit the paired decomposition without conditioning on all short branches; quantify how long-branch contributions can cancel.
3. Search for a fixed-dimensional construction using higher-dimensional simplex blocks and determine whether unavoidable cross-block cancellations force at least $2^{n/2-O_d(1)}$ good signings.
4. Compare with sharp planar reverse Littlewood–Offord results, while keeping the $d\geq3$ target separate.

**Working conjecture (unproved):** For every fixed $d\geq3$, $p_d(n)=2^{-n/2+O_d(1)}$ along the admissible parity class. The main question is whether the exponent $1/2$ is a universal lower-bound exponent or whether a genuinely higher-dimensional construction beats it.

## Classification

This is a proposed open problem, not a result. The lower bound $2^{1-n}$ is a direct consequence of Zhao–Li Theorem 1.1 and global sign symmetry; the upper bound is the cited Hollom–Sorkin construction. The pairing observation is an exploratory reduction with the explicit counting obstruction above. No new theorem or computational evidence is claimed.
