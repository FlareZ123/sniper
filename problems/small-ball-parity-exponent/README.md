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

- Zhao–Li Theorem 1.1 proves that the set counted above is nonempty for every admissible configuration, so the antipodal pair of a good signing gives the elementary lower bound \(p_d(n)\geq2^{1-n}\).
- **Exact planar result (new literature, 8 December 2026).** Mulong Li, *The exact planar reverse Littlewood–Offord probability at radius one*, arXiv:2612.00796v1, Theorem 1.1, proves that for every odd \(m\geq5\), the minimum number of signings of \(m\) planar unit vectors in the closed unit disk is exactly \(2^{(m-3)/2}\). Equivalently, \(p_2(m)=2^{-(m+3)/2}\). The minimum is attained by rational unit vectors with no signed sum on the unit circle. The proof uses a minimum-cost anchor pairing on the projective circle, geometric completion estimates, and a monotone matching on the sign cube. The source states that its theorem is formalized in Lean; this dossier records the literature claim and does not independently certify the external formalization.
- The older Hollom–Sorkin construction, arXiv:2510.05044v2, Theorem 1.4, gives probability \(2^{-(m-1)/2}\) for odd \(m\). It remains a useful explicit construction and proof ingredient, but its constant is superseded by Li's exact planar minimum.
- **Improved exact orthogonal-padding consequence.** Given admissible \(n\) and fixed \(d\geq3\), put \(m=n-d+2\), which is odd. For \(n\geq d+3\), we have \(m\geq5\). Take Li's minimizing planar \(m\)-vector family in \(\mathbb R^2\) and append \(d-2\) mutually orthogonal unit vectors \(e_3,\ldots,e_d\). Every signing has squared norm equal to the planar squared norm plus exactly \(d-2\). Thus it is counted at radius \(\sqrt{d-1}\) exactly when its planar part lies in the unit disk, and
  \[
  p_d(n)\leq p_2(m)=2^{-(m+3)/2}
  =2^{-(n-d+5)/2}=2^{(d-5)/2}2^{-n/2}.
  \]
  This improves the previous explicit Sorkin-padding constant by a factor of four. For the small boundary case \(m=3\), Li records \(p_2(3)=1/4\); for \(m=1\), \(p_2(1)=1\).
- **Source correction.** Hollom–Portier–Souza Theorem 1.8 in arXiv:2503.24202 gives the polynomial estimate \(C_dn^{-(d+1)/2}\). The stronger \(O_d(2^{-n/2})\) estimate is stated in the paragraph immediately following that theorem as a higher-dimensional extension of Sorkin's construction; it is not Theorem 1.8 itself. Hollom–Sorkin arXiv:2510.05044v2, §6, explicitly obtains the high-dimensional construction by placing Theorem 1.4 in a coordinate plane and adjoining \(e_3,\ldots,e_d\). Li's later planar theorem now sharpens the constant in this padding argument.
- Zhao–Li §1 explicitly asks whether some choice of vectors can make the higher-dimensional probability decay at a faster exponential rate. The Li planar theorem settles the exact exponent at radius one in dimension two, but does not settle the \(d\geq3\), radius-\(\sqrt{d-1}\) problem. The literature scan through 14 December 2026 found no credible resolution of the latter.
- **Rank-deficiency reduction (derived from Beck's theorem).** Let \(V=(v_i)_{i=1}^n\) have span dimension \(r<d\). In orthonormal coordinates on \(\operatorname{span}(V)\), the vectors are unit vectors in \(\mathbb R^r\). Beck's reverse Littlewood–Offord theorem (Hollom–Portier–Souza, arXiv:2503.24202, Theorem 1.2) gives a constant \(b_r>0\) with
  \[
  \mathbb P\left(\left\|\sum_i\varepsilon_i v_i\right\|_2\leq\sqrt r\right)\geq b_r n^{-r/2}.
  \]
  Since \(r\leq d-1\), this event is contained in the event defining \(p_d(n)\). With \(b_d:=\min_{1\leq r<d}b_r>0\), every rank-deficient configuration therefore has probability at least \(b_dn^{-(d-1)/2}\). Consequently, for any fixed \(c<1\), a sequence of configurations with probability at most \(c^n\) must span all of \(\mathbb R^d\) for all sufficiently large \(n\). This is a genuine reduction of the search space, not a resolution of the full-dimensional case.

Thus the current rigorous range for admissible \(n\geq d+3\) is
\[
2^{1-n}\leq p_d(n)\leq2^{-(n-d+5)/2}.
\]
The lower bound remains exponential with exponent \(1\), so the central exponent gap is unresolved. The new planar theorem improves only the dimension-dependent multiplicative constant in the upper bound; it does not change the conjectured exponent \(1/2\).

## Conditional multiplicity theorem (proved partial result)

Choose \(k\) disjoint pairs \((a_j,b_j)\) from \(n\) unit vectors, leaving \(m=n-2k\) singleton vectors. For each pair choose \(\tau_j\in\{-1,1\}\) and put \(w_j=v_{a_j}+\tau_jv_{b_j}\). For every common sign \(\sigma_j\in\{-1,1\}\), lift it by
\[
\varepsilon_{a_j}=\sigma_j,\qquad
\varepsilon_{b_j}=\tau_j\sigma_j.
\]
This fixes one relative-sign branch per pair and leaves its common sign free. The lift from the \(2^k\) common-sign tuples to original pair signings is injective.

**Deterministic version.** If a fixed signing of the singleton vectors has sum \(U\) and
\[
\|U\|_2+\sum_j\|w_j\|_2\leq\sqrt{d-1},
\]
then all \(2^k\) lifted pair signings are good, by the triangle inequality.

**Mean-square version.** Vary all \(m\) singleton signs and all \(k\) pair common signs independently and uniformly. The resulting signed sum is
\[
S=\sum_{i=1}^m\eta_i u_i+\sum_{j=1}^k\sigma_jw_j.
\]
Independence and zero means give the exact identity
\[
\mathbb E\|S\|_2^2=m+\sum_{j=1}^k\|w_j\|_2^2.
\]
If this is at most \(\theta(d-1)\) for some \(0\leq\theta<1\), Markov's inequality shows that at least \((1-\theta)2^{k+m}\) of these choices satisfy \(\|S\|_2^2\leq d-1\). Their lifts are distinct original signings, so
\[
P_V\left(\left\|\sum_{i=1}^n\varepsilon_i v_i\right\|_2^2\leq d-1\right)\geq(1-\theta)2^{-k}.
\]
A convenient sufficient condition is
\[
m+\sum_j\|w_j\|_2^2<d-1.
\]
For \(m\leq d-2\), exact antipodal pairs satisfy this with a dimension-dependent positive margin, yielding the conjectured \(2^{-n/2+O_d(1)}\) lower bound in this restricted class. This is a multiplicity result, not a general lower bound for \(p_d(n)\).

The supporting proof and Lean artifact are in the pair-cancellation note and the pair-lift injectivity file. Lean 4.36.0-rc2 checks the injectivity of the pair-sign lift; the Euclidean expectation identity and Markov step are elementary prose proofs, not claimed to be formalized in Lean.

## Initial investigation and proof obligations

A natural first attempt is to pair vectors with $|\langle v_i,v_j\rangle|\geq1/2$. For each pair, one of the two relative-sign branches has shorter sum $w=v_i\pm v_j$ with $\|w\|\leq1$. For fixed $d$, projective-sphere packing gives a constant $M_d$ such that a greedy pairing can leave at most $M_d$ unpaired vectors. However, applying a one-signing existence theorem to the compressed short vectors does **not** give a $2^{n/2}$ count: a fixed signing of the compressed list corresponds to only one original short-branch signing, not all $2^{n/2}$ assignments. A counting theorem for the compressed vectors or a way to exploit the long branches is still needed. This route is currently blocked, not a proof.

Potential directions:
1. Establish a counting/stability refinement of the parity balancing theorem, possibly by counting vertices or one-flip rounding outcomes in the associated cube section.
2. Exploit the paired decomposition without conditioning on all short branches; quantify how long-branch contributions can cancel.
3. Search for a fixed-dimensional construction using higher-dimensional simplex blocks and determine whether unavoidable cross-block cancellations force at least $2^{n/2-O_d(1)}$ good signings.
4. Generalize Li's anchor-and-consecutive-pair method from the projective circle to the projective sphere: for $d\geq3$, leave $d-1$ anchors and pair the remaining even number of directions, then seek a monotone matching/counting argument that guarantees many completions by anchor signs.
5. Compare the geometry of the higher-dimensional completion region with the planar convex gap function and identify the first obstruction in $d=3.

**Working conjecture (unproved):** $\alpha_d=1/2$ for every fixed $d\geq3$. The stronger two-sided estimate $p_d(n)=2^{-n/2+O_d(1)}$ would imply this but is not equivalent to the stated limsup question and is not asserted as the main conjecture.

# Central-binomial multiplicity for projective direction classes

**Status:** Established partial theorem; the unrestricted high-dimensional exponent problem remains open.

## Theorem

Let \(d\geq 3\), let \(n\not\equiv d\pmod 2\), and let \(v_1,\ldots,v_n\in S^{d-1}\). Partition the vectors into their \(q\) distinct unoriented projective directions, with class sizes \(m_1,\ldots,m_q\). Let \(r\) be the number of odd class sizes and \(s\) the number of singleton classes. Then
\[
\#\left\{\varepsilon\in\{-1,1\}^n:
\left\|\sum_{i=1}^n\varepsilon_i v_i\right\|_2^2\leq d-1\right\}
\ \geq\
c_r\prod_{j=1}^q {m_j\choose \lfloor m_j/2\rfloor},
\qquad
c_r=\begin{cases}1&r=0,\\2&r>0.\end{cases}
\]
Thus the signing probability \(P(V)\) satisfies
\[
P(V)\geq c_r\prod_{j=1}^q
\frac{{m_j\choose \lfloor m_j/2\rfloor}}{2^{m_j}}
\geq c_r\prod_{j=1}^q\frac1{m_j+1}
\geq c_r\left(1+\frac nq\right)^{-q}.
\]
In addition, the central-binomial factors obey
\[
P(V)\geq c_r\,2^{-(n+s)/2}.
\]

The consequences are distinct and useful:

1. If \(q=o(n)\), then \(P(V)=2^{-o(n)}\): configurations supported on a sublinear number of projective directions cannot have exponentially small small-ball probability.
2. If \(s=o(n)\), then \(P(V)\geq 2^{-n/2-o(n)}\): any family with only sublinearly many singleton projective directions cannot beat the conjectured exponential rate \(1/2\), even if \(q\) itself is linear in \(n\).
3. If there are no singleton classes, then \(P(V)\geq 2^{-n/2}\). The bound is attained in exponential order by paired-direction constructions.

In particular, any counterexample to the conjectured lower exponent must have linearly many singleton projective directions. This includes full-dimensional configurations; the theorem does not require the vectors to span a proper subspace.

## Proof

Choose a unit representative \(u_j\) for each projective direction. For every index \(i\) in class \(C_j\), write \(v_i=\delta_i u_j\) with \(\delta_i\in\{-1,1\}\), and change variables to \(\xi_i=\delta_i\varepsilon_i\). The signed sum becomes
\[
\sum_{j=1}^q\left(\sum_{i\in C_j}\xi_i\right)u_j.
\]

For each even class, target coefficient zero. For each odd class, target coefficient a sign \(\eta_j\in\{-1,1\}\). The number \(r\) of odd classes satisfies \(r\equiv n\pmod2\), hence \(r\not\equiv d\pmod2\). There is a choice of the \(r\) signs with
\[
\left\|\sum_{j:\,m_j\ {\rm odd}}\eta_j u_j\right\|_2^2\leq d-1.
\]
If \(r<d\), independent uniform signs have expected squared norm \(r\), so some choice has squared norm at most \(r\leq d-1\). If \(r\geq d\), Zhao–Li, *A sharp parity bound for signed sums of Euclidean unit vectors*, Theorem 1.1 (arXiv:2611.40315), applies because \(r\not\equiv d\pmod2\). The empty residual sum handles \(r=0\).

Fix one such residual sign vector. In an even class of size \(m_j\), exactly \({m_j\choose m_j/2}\) sign sequences have sum zero. In an odd class, exactly \({m_j\choose (m_j+1)/2}\) sign sequences have sum \(+1\), and exactly \({m_j\choose (m_j-1)/2}\) have sum \(-1\); these equal \({m_j\choose\lfloor m_j/2\rfloor}\). The class coordinates are disjoint, so their multiplicities multiply. If \(r>0\), the globally negated residual sign vector is distinct and gives a second disjoint family of the same size. This proves the exact product count with factor \(c_r\).

The central binomial coefficient is the largest of the \(m_j+1\) binomial coefficients summing to \(2^{m_j}\), so its normalized value is at least \(1/(m_j+1)\). This gives the \(q\)-dependent product and, by AM–GM, the bound \(c_r(1+n/q)^{-q}\).

For the singleton refinement, the normalized central coefficient is exactly \(1/2\) when \(m=1\), and for every \(m\geq2\) it is at least \(2^{-m/2}\). To see the latter, if \(m=2k\), then
\[
{2k\choose k}=\prod_{i=1}^k\frac{k+i}{i}\geq2^k.
\]
If \(m=2k+1\geq3\), then
\[
{2k+1\choose k}={2k\choose k}\frac{2k+1}{k+1}
\geq2^k\cdot\frac32\geq2^{k+1/2}.
\]
Multiplying the \(s\) singleton factors \(2^{-1}\) and the remaining factors \(2^{-m_j/2}\) gives \(P(V)\geq c_r2^{-s-(n-s)/2}=c_r2^{-(n+s)/2}\). Finally, if \(q=o(n)\), then
\[
\frac qn\log_2\left(1+\frac nq\right)\longrightarrow0,
\]
which yields the subexponential conclusion. \(\square\)

## Scope and limitation

This theorem is a structural lower bound, not a resolution for arbitrary configurations. When there are linearly many singleton projective directions, the displayed estimates can still be exponentially small and do not settle whether \(\alpha_d=1/2\) for unrestricted full-dimensional configurations. The reduction is stronger than the earlier pair-only count: it uses every central-binomial realization of each class sum and the antipodal residual family when \(r>0\).

The proof uses Zhao–Li only when \(r\geq d\); below dimension \(d\), the elementary second-moment argument suffices. The Lean companion checks scalar antipodal cancellation and pair-choice enumeration, but does not formalize central-binomial counting or Zhao–Li's theorem. No claim is made that the full original problem is solved.

## Classification

This remains open in the unrestricted case. The central-binomial theorem gives subexponential probability when the number of projective directions is sublinear, and a probability lower bound of 2^(-n/2-o(n)) when singleton projective directions are sublinear. For bounded singleton count, the restricted exponential rate is exactly 1/2, matching the padded Sorkin construction. Any counterexample with exponent greater than 1/2 must have linearly many singleton projective directions. The universal bounds and earlier near-antipodal sufficient condition remain as stated; no unrestricted lower bound or original-problem solution is claimed.
This remains an open problem in the unrestricted case. The central-binomial theorem above gives subexponential probability when the number of projective directions is (o(n)), and a (2^{-n/2-o(n)}) lower bound when singleton projective directions are (o(n)). In particular, bounded singleton count has the sharp exponential rate (1/2), matching the padded Sorkin construction. Any counterexample with exponent greater than (1/2) must have linearly many singleton projective directions. The universal bounds and the earlier near-antipodal sufficient condition remain as stated; no unrestricted lower bound or original-problem solution is claimed.
