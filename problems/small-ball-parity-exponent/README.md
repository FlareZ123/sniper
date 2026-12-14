# High-dimensional parity small-ball exponential rate

**Status:** Proposed — explicitly raised as an open question in the current literature; no resolution found in the literature scan dated 2026-12-14.  
**Original source:** Lawrence Hollom and Gregory B. Sorkin, “Parity in vector balancing and reverse Littlewood–Offord problems,” arXiv:2510.05044v2 (20 November 2026), §6, which explicitly asks whether faster exponential decay is possible in dimension $d$. Chunyin Zhao and Muwen Li, “A sharp parity bound for signed sums of Euclidean unit vectors,” arXiv:2611.40315v1 (30 November 2026), §1 repeats the question after proving the sharp parity existence theorem and defines the corresponding $p_d(n)$ problem.

## Precise problem

For fixed integer $d\geq3$ and $n\not\equiv d\pmod2$, define
$$
p_d(n)=\inf_{v_1,\ldots,v_n\in S^{d-1}}
2^{-n}\#\left\{\varepsilon\in\{-1,1\}^n:
\left\|\sum_{i=1}^n\varepsilon_i v_i\right\|_2^2\leq d-1\right\}.
$$
Determine the exponential decay rate of $p_d(n)$ as $n\to\infty$ through the parity class $n\not\equiv d\pmod2$. In particular, decide whether there exists a fixed $d\geq3$ and $c_d<2^{-1/2}$ with $p_d(n)\leq c_d^n$ for infinitely many admissible $n$, or whether the exponent $1/2$ is optimal in every fixed dimension.

## Exact exponential-rate formulation

For each fixed \(d\), define the upper exponential rate
\[
\alpha_d:=\limsup_{\substack{n\to\infty\\ n\not\equiv d\ (\mathrm{mod}\ 2)}}
-\frac1n\log_2 p_d(n).
\]
The proved bounds imply \(1/2\leq\alpha_d\leq1\). The first alternative in the question is exactly \(\alpha_d>1/2\) for some fixed \(d\): if \(p_d(n)\leq c^n\) for infinitely many admissible \(n\) and \(c<2^{-1/2}\), then \(\alpha_d\geq-\log_2 c>1/2\), and the converse follows by choosing \(c\) strictly between \(2^{-\alpha_d}\) and \(2^{-1/2}\). Thus the exponent-optimal alternative is \(\alpha_d=1/2\) for every fixed \(d\). This limsup formulation does not assert that the full sequence has a limit.

## Known evidence

- Zhao–Li Theorem 1.1 proves that the set counted above is nonempty for every admissible configuration, so the antipodal pair of a good signing gives the elementary lower bound $p_d(n)\geq2^{1-n}$.
- The planar Sorkin construction gives, for odd $m$, a planar unit-vector family with exactly $2^{-(m-1)/2}$ of its signings in the closed unit disk (Hollom–Sorkin, arXiv:2510.05044; the construction is also discussed in Hollom–Portier–Souza, arXiv:2503.24202, §1).
- **Exact orthogonal-padding consequence.** Given admissible $n$ and fixed $d\geq3$, put $m=n-d+2$. Then $m$ is odd. For $n\geq d-1$, take the planar $m$-vector Sorkin family in $\mathbb R^2$ and append $d-2$ mutually orthogonal unit vectors $e_3,\ldots,e_d$. For every signing, the squared norm is the planar squared norm plus exactly $d-2$. Therefore the resulting signing is counted at radius $\sqrt{d-1}$ exactly when its planar part has norm at most $1$, and
  $$
  p_d(n)\leq 2^{-(m-1)/2}=2^{-(n-d+1)/2}
  =2^{(d-1)/2}2^{-n/2}.
  $$
  This supplies an explicit admissible-length upper bound, not merely an unspecified $C_d$.
- **Source correction:** Hollom–Portier–Souza Theorem 1.8 in arXiv:2503.24202 gives the polynomial estimate $C_dn^{-(d+1)/2}$. The stronger $O_d(2^{-n/2})$ estimate is stated in the paragraph immediately following that theorem as the higher-dimensional extension of Sorkin's construction; it is not Theorem 1.8 itself. Hollom–Sorkin arXiv:2510.05044v2, §6, explicitly obtains the high-dimensional construction by placing Theorem 1.4 in a coordinate plane and adjoining $e_3,\ldots,e_d$; Zhao–Li §1, immediately after posing the faster-exponential question, records the same $2^{-n/2+O_d(1)}$ bound. The previous citation to “Hollom–Sorkin, arXiv:2510.05044v2, Theorem 1.8” conflated these sources and is withdrawn.
- Zhao–Li §1.3 explicitly asks whether some choice of vectors can make the probability decay at a faster exponential rate. This is direct dated evidence that the higher-dimensional exponent question was open in the 30 November 2026 preprint. A scan of public literature through 14 December 2026 found no credible resolution for fixed $d\geq3$; this status should be revisited before claiming novelty.

- **Rank-deficiency reduction (derived from Beck's theorem).** Let $V=(v_i)_{i=1}^n$ have span dimension $r<d$. In orthonormal coordinates on $\operatorname{span}(V)$, the vectors are unit vectors in $\mathbb R^r$. Beck's reverse Littlewood–Offord theorem (Hollom–Portier–Souza, arXiv:2503.24202, Theorem 1.2) gives a constant $b_r>0$ with
  $
  \mathbb P\left(\left\|\sum_i\varepsilon_i v_i\right\|_2\leq\sqrt r\right)\geq b_r n^{-r/2}.
  $
  Since $r\leq d-1$, this event is contained in the event defining $p_d(n)$. With $b_d:=\min_{1\leq r<d}b_r>0$, every rank-deficient configuration therefore has probability at least $b_dn^{-(d-1)/2}$. Consequently, for any fixed $c<1$, a sequence of configurations with probability at most $c^n$ must span all of $\mathbb R^d$ for all sufficiently large $n$. This is a genuine reduction of the search space, not a resolution of the full-dimensional case.

Thus the current rigorous range is
$$
2^{1-n}\leq p_d(n)\leq2^{-(n-d+1)/2}
$$
for admissible $n\geq d-1$. The gap is exponential and the problem is distinct from merely proving existence of one good signing.

## Conditional multiplicity lemma (new, rigorous)

The following gives the conjectured exponential lower bound for a concrete near-antipodal regime. It does not cover arbitrary full-dimensional configurations.

**Lemma.** Let (v_1,ldots,v_n) be unit vectors in (mathbb R^d). Suppose (k) disjoint pairs of indices ((a_j,b_j)) are selected, leaving (m=n-2k) unpaired vectors (u_1,ldots,u_m). For each pair choose (	au_jin{-1,1}) and put
[
w_j=v_{a_j}+	au_jv_{b_j},qquad delta_j=|w_j|_2.
]
If
[
sqrt m+sum_{j=1}^kdelta_jleqsqrt{d-1},
]
then at least (2^k) distinct signings of the original (n) vectors have squared sum norm at most (d-1). Consequently the signing probability is at least (2^{-k-m}).

**Proof.** For the unpaired unit vectors, independent uniform signs (eta_i) satisfy
[
mathbb Eleft|sum_{i=1}^meta_i u_iight|_2^2
=sum_i|u_i|_2^2+
sum_{i
e ell}mathbb E(eta_ieta_ell)langle u_i,u_ellangle
=m.
]
Thus some choice of the unpaired signs has sum (U) with (|U|_2leqsqrt m) (the empty sum is zero when (m=0)). Fix this choice. For every independent ((sigma_1,ldots,sigma_k)in{-1,1}^k), assign
[
arepsilon_{a_j}=sigma_j,qquad
arepsilon_{b_j}=	au_jsigma_j.
]
The full signed sum is (U+sum_jsigma_jw_j), so the triangle inequality gives
[
left|U+sum_jsigma_jw_jight|_2
leqsqrt m+sum_jdelta_jleqsqrt{d-1}.
]
Different (sigma)-tuples give different original signings because the (a_j)-coordinates recover them. There are (2^k) such tuples. Dividing by (2^n=2^{2k+m}) proves the probability bound. (square)

This isolates a sufficient matching criterion: a configuration with a bounded number (m) of leftovers and total chosen pair-sum length at most (sqrt{d-1}-sqrt m) already has probability (geq 2^{-n/2-m/2}). In particular, exact antipodal pairs with (mleq d-1) give the expected exponent (1/2). The unresolved difficulty is to obtain a comparable multiplicity bound when no such low-total-cost matching exists; the projective-sphere greedy matching in the initial attempt only bounds each (delta_j), not their sum.

**Mean-square strengthening (new, rigorous).** Fix a signing of the (m) unpaired vectors with sum (U), and write (w_j=v_{a_j}+\tau_jv_{b_j}). If (|U|_2^2+sum_j|w_j|_2^2leq\theta(d-1)) for some (0\leq\theta<1), then at least ((1-\theta)2^k) of the pair-sign choices are good. For independent fair signs (sigma_j), cross terms vanish:
[
\mathbb E\left\|U+\sum_j\sigma_jw_j\right\|_2^2
=\|U\|_2^2+\sum_j\|w_j\|_2^2.
]
Markov's inequality gives failure probability at most (	heta); injectivity of the pair lift yields original signing probability at least ((1-\theta)2^{-k-m}). In particular, if (m\leq d-2), the singleton second-moment argument gives (|U|_2^2\leq m\leq d-2), and exact antipodal pairs yield a positive dimension-dependent fraction of (2^{-n/2-O_d(1)}). More generally, squared pair costs can be tolerated up to the remaining quadratic slack, even when the sum of pair norms is large.

## Initial investigation and proof obligations

A natural first attempt is to pair vectors with $|\langle v_i,v_j\rangle|\geq1/2$. For each pair, one of the two relative-sign branches has shorter sum $w=v_i\pm v_j$ with $\|w\|\leq1$. For fixed $d$, projective-sphere packing gives a constant $M_d$ such that a greedy pairing can leave at most $M_d$ unpaired vectors. However, applying a one-signing existence theorem to the compressed short vectors does **not** give a $2^{n/2}$ count: a fixed signing of the compressed list corresponds to only one original short-branch signing, not all $2^{n/2}$ assignments. A counting theorem for the compressed vectors or a way to exploit the long branches is still needed. This route is currently blocked, not a proof.

Potential directions:
1. Establish a counting/stability refinement of the parity balancing theorem, possibly by counting vertices or one-flip rounding outcomes in the associated cube section.
2. Exploit the paired decomposition without conditioning on all short branches; quantify how long-branch contributions can cancel.
3. Search for a fixed-dimensional construction using higher-dimensional simplex blocks and determine whether unavoidable cross-block cancellations force at least $2^{n/2-O_d(1)}$ good signings.
4. Compare with sharp planar reverse Littlewood–Offord results, while keeping the $d\geq3$ target separate.

**Working conjecture (unproved):** $\alpha_d=1/2$ for every fixed $d\geq3$. The stronger two-sided estimate $p_d(n)=2^{-n/2+O_d(1)}$ would imply this but is not equivalent to the stated limsup question and is not asserted as the main conjecture.

## Classification

This is a proposed open problem, not a result. The lower bound $2^{1-n}$ is a direct consequence of Zhao–Li Theorem 1.1 and global sign symmetry; the upper bound follows from the planar Sorkin construction and the explicit orthogonal-padding argument above. The pairing observation is an exploratory reduction with the explicit counting obstruction above. No new theorem or computational evidence is claimed.
