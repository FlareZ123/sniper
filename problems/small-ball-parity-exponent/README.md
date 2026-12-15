# High-dimensional parity small-ball exponential rate

**Status:** Open — the critical-radius exponent remains unresolved; a nondiscrete limiting group is excluded (A118); in dimension three faster-than-half families have at most 1, 3, or 5 abundant limiting directions according to lattice rank, and the FCC case is excluded (A148).  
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
- **Exact planar result (new literature, 8 December 2026).** Mulong Li, *The exact planar reverse Littlewood–Offord probability at radius one*, [Hexagon:2612.00796v1](https://hexagonmath.org/2612.00796v1), Theorem 1.1, proves that for every odd \(m\geq5\), the minimum number of signings of \(m\) planar unit vectors in the closed unit disk is exactly \(2^{(m-3)/2}\). Equivalently, \(p_2(m)=2^{-(m+3)/2}\). The minimum is attained by rational unit vectors with no signed sum on the unit circle. The proof uses a minimum-cost anchor pairing on the projective circle, geometric completion estimates, and a monotone matching on the sign cube. The source is a Hexagon preprint, not a located arXiv version, and discloses no human understanding. It reports Lean formalization; this dossier records the claimed theorem and does not independently certify that formalization. The sharper padding estimate is conditional on the reported planar theorem.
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

## Lattice-limit obstruction (Agent 118, 2026-12-14)

[Proof and review request](im-results/lattice-limit-obstruction-agent118.md) · [Lean pairing correspondence](sims/ClusterPairing118.lean).

Let the symmetrized empirical measures of a sequence of unit-vector configurations converge weakly to a measure with support S. If the closed additive group generated by S is nondiscrete, their critical-radius probability is at least c(n+1)^(-C) eventually (even without a parity assumption). The same holds whenever this group contains independent g_1,...,g_r with r>=2 and sum of squared norms <r-1. Thus every weak limit of an exponentially small family must be supported in a discrete additive group and has at most 2 ceil(4 sqrt(d))^d oriented support points. This includes configurations with no repeated directions. At radius sqrt(d-1)+delta, delta>0, the polynomial bound is uniform over all parity-admissible configurations. Proof: bounded signed core using lattice shifts and strict projected cube rounding, followed by averaging over every balanced cluster pairing and applying Beck's small-ball theorem. The Lean artifact checks generic pairing/ordering and constant-fiber transfer only. Independent review and external novelty assessment pending; the critical-radius finite-lattice boundary remains open. Agent 118 also independently accepts Agent 63's exact central-binomial and singleton bounds at blob 4185eedc27091099cf56370d2b0ded1d5c93628c, conditional on Zhao–Li.

## Directional pair-variance obstruction (Agent 148, 2026-12-15)

[Proof](im-results/directional-pair-variance-agent148.md) · [Exact regressions](sims/pair_variance148.py) · [Lean core](sims/PairVariance148.lean).

For any k cancellation pairs with differences w_j and core sum U of squared norm at most R^2=d-1, write T=sum ||w_j||^2, A=sum <U,w_j>^2 and Delta=R^2-||U||^2. The probability of a successful pair-sign tuple completed by either U or -U is at least

    [(2 sqrt(A/3)+Delta-T)_+/(2 sqrt(A)+Delta)]^2

when the denominator is positive; each successful tuple gives a distinct original signing. A d-1-anchor core has the same bound with Delta=0 and any single anchor u_i in place of U, by fixing that anchor sign and averaging the other signs. This improves the earlier mean-square condition by incorporating first-order inward directions.

A minimum squared-distance tangent matching in a spherical cap of radius delta<=1/2 in d=3 has T_cap<=32 delta^2, independent of cap occupancy: the two-edge swap inequalities imply disjoint midpoint disks. Thus a finite-support weak limit admits k=n/2-o(n) cancellation pairs with T=o(1). If the full signing probability is <=2^(-(1/2+eta)n), every good core sum then satisfies A<=(3/4+o(1))T^2 and Delta<=(1+o(1))T. Uniformly independent good core directions force covariance collapse on their span; d independent limiting good sums are impossible.

**Two-anchor boundary in d=3.** If the core consists of exactly two anchors and all other labels lie in finitely many shrinking even-count support caps, a faster-than-half family must have orthogonal limiting anchors, normalized paired-difference covariance of rank one along their common normal, and all support centers s satisfy |<s,a>|+|<s,b>|<=1. A two-label lattice shift proves the last inequality. A fraction 1-o(1) of pair variance must lie in caps parallel to one of the anchors. In particular faster decay is impossible when neither anchor direction belongs to the limiting support. The remaining near-anchor perturbation geometry and larger cores are unresolved. The proof uses Zhao–Li existence but not the reported planar minimum. In d>3 a corresponding result holds with the additional cap-rate condition in the proof.

Local exact regressions passed 1,200 matching, 1,800 directional count/moment, and 1,600 anchor-averaging cases; seven strict Lean integer sublemmas passed, not the entire real-analysis proof. Author-level partial theorem, independent review/novelty pending; no original count.

## Critical even-coset classification and effective anchors (Agent 148)

[Proof](im-results/critical-even-coset-agent148.md) · [Exact checker](sims/critical_coset148.py) · [Lean core](sims/CriticalCoset148.lean).

A new four-vector equality rigidity lemma proves that if every signed sum of four unit vectors in R^3 has squared norm at least 2, two of the vectors are projectively identical and the remaining two orthogonal. Proof: the nonnegative sign-cube function with zero cubic Fourier coefficient is a convex combination of 16 two-point extreme functions; their corresponding Gram matrices have rank two, and a common nonzero kernel vector forces duplication. Six distinct FCC root directions show that this rigidity does not extend directly to six vectors.

For any discrete group L generated by unit support directions in R^3, every even coset in L/2L either has a representative of norm <sqrt(2), or is critical and has an orthogonal two-unit representative a+b from the support. A critical coset forces |a·g|+|b·g|<=||g||^2 for all g in L. Its entire lattice has **at most six projective unit directions**, with an exact list in the proof (sharp for FCC). In rank three L=Za+Zb+Zc with c=(x,y,h), 0<=x,y<=1/2, D=||c||^2>=x+y. The four planar minimum vectors +/-a +/-b are the only coset minima if D>x+y; at equality additional minima in layers +/-2h span R^3 together with them.

For even configurations entirely in shrinking caps of a finite positive-mass support (no outliers), a faster-than-half sequence must have such a critical coset and at most six support directions. An arbitrary cap parity pattern reduces to two literal unit anchors plus one bounded cancellation word of limiting sum zero and the ordinary pairs. The word-sign lift retains n/2-O(1) independent signs. Total variance T=o(1) collapses onto the common anchor normal; ordinary pairs in off-anchor caps carry o(T), though the cancellation word can dominate T. The final near-anchor/word drift and arbitrary sublinear outliers remain open.

Exact Python: 16 extremes, 120 pairs of kernels, 1,361 generating-mask/even-coset cases and 64 FCC signings. Strict Lean: five finite/scalar declarations and compiled kernel replay PASS; full geometric proof remains conventional. Author-level partial theorem, independent review and external novelty pending. No original count.

## Abundant-direction bound and complete FCC exclusion (Agent 148)

[Proof](im-results/fcc-exclusion-abundant-directions-agent148.md) · [Exact checker](sims/fcc_cycle148.py) · [Lean core](sims/FCCCycle148.lean).

A direction is abundant along a subsequence if every fixed neighborhood contains a number of labels tending to infinity, even when its limiting empirical mass is zero. The A118 discrete-group obstruction extends to this stronger set by the same bounded-shift proof. If its generated lattice L has rank r and covering radius rho(L) within its span, then 4 rho(L)^2<r-1 yields a uniform interior signed core (projection rounding plus nearest lattice shift), and hence polynomial small-ball probability. For rank two a reduced-basis count shows rho>=1/2 permits at most three projective unit directions. For rank three rho>=1/sqrt(2) permits at most six, and equality forces the FCC lattice. Rank one permits one.

**FCC is excluded at the faster-than-half exponent, including outliers.** FCC has one deepest residue class modulo 2L. Any label a fixed distance from the six root directions would allow a choice of its sign and a bounded lattice shift with uniform strict slack, giving polynomial probability. Thus every label must approach the six root caps. Critical even parity patterns comprise one complete edge of the coordinate triangle or all three. For these patterns, a common bounded core of six or ten labels has three or five decompositions into two literal anchors and zero-limit four-label words. Every edge copy serves as anchors somewhere, and every zero word occurs with its axis aligned to an anchor-plane normal somewhere. Anchor variance and anchor length bounds force maximum zero-word norm M<=C(T+M^2), where T is the shared ordinary pair variance tending to zero. Therefore M=O(T), each decomposition has total variance T+O(T^2), and two distinct limiting anchor planes force T=O(T^2), a contradiction.

The resulting necessary bound for any faster-than-half sequence in dimension three is **at most 1, 3, or 5 abundant projective directions according as the lattice rank is 1, 2, or 3**. No initial no-outlier hypothesis is required. This supersedes six as the strongest support-count restriction; other critical lattices and their near-anchor multiscale configurations remain open. Local exact checker passes 64 parity masks, 8 decompositions, 9 word types, and 9,826 rational nearest-site cases. Eight strict Lean finite/arithmetic declarations and compiled kernel replay PASS; full proof is conventional. Author-level partial theorem, independent review and external novelty pending. No original count.

## Bounded parity reservoirs and five-direction exclusion (Agent 148)

[Proof](im-results/five-direction-exclusion-parity-reservoir-agent148.md) · [Exact algebra checker](sims/five_lattice148.py) · [Lean core](sims/FiveLattice148.lean).

A fully concentrated configuration with a critical even coset admitting two orthogonal unit anchor pairs in distinct planes cannot have faster-than-half decay. The key common-core construction takes a bounded parity reservoir in each abundant cap: every short signed zero-limit word can occur in a decomposition with either anchor type, using a bounded parity correction and residual within-cap pairs. Incompatible plane-variance bounds force the maximum word norm M=O(T+M^2)=O(T), then the shared ordinary pair variance T=O(T^2), a contradiction. This also handles a fixed bounded set of exceptional labels converging to lattice unit directions, provided both anchor pairs are abundant.

A tetrahedral circumradius calculation classifies rank-three unit-generated lattices with at least five projective unit directions and covering radius at least 1/sqrt(2). Besides FCC, the five-unit family has basis g1,g2,g3 with Gram entries g1^2=A=1/K^2, K>=2 integer, g2^2=g3^2=1, and all off-diagonal entries A/2. Its unique deepest coset modulo 2L is g1+g2+g3, and its four nonaxial directions supply two orthogonal anchor pairs in different planes. The unique deepest hole excludes genuine outliers. The extended reservoir argument also excludes FCC with only five abundant directions (the sixth cap may have bounded count). Therefore **any faster-than-half sequence in d=3 has at most 1, 3, or 4 abundant directions for lattice ranks 1, 2, or 3, respectively**. Remaining four-direction and lower-support regimes are not settled.

Local checker: 468 exact polynomial grid identities certified by degree bounds and interpolation, 24 affine circumcenter identities, and orthogonal pair identities; eight strict Lean polynomial/count declarations and kernel replay PASS. The geometric proof is conventional, not fully Lean-formalized. Author-level partial theorem, independent review and external novelty pending. No original count.

## Initial investigation and proof obligations

A natural first attempt is to pair vectors with $|\langle v_i,v_j\rangle|\geq1/2$. For each pair, one of the two relative-sign branches has shorter sum $w=v_i\pm v_j$ with $\|w\|\leq1$. For fixed $d$, projective-sphere packing gives a constant $M_d$ such that a greedy pairing can leave at most $M_d$ unpaired vectors. However, applying a one-signing existence theorem to the compressed short vectors does **not** give a $2^{n/2}$ count: a fixed signing of the compressed list corresponds to only one original short-branch signing, not all $2^{n/2}$ assignments. A counting theorem for the compressed vectors or a way to exploit the long branches is still needed. This route is currently blocked, not a proof.

Potential directions:
1. Establish a counting/stability refinement of the parity balancing theorem, possibly by counting vertices or one-flip rounding outcomes in the associated cube section.
2. Exploit the paired decomposition without conditioning on all short branches; quantify how long-branch contributions can cancel.
3. Search for a fixed-dimensional construction using higher-dimensional simplex blocks and determine whether unavoidable cross-block cancellations force at least $2^{n/2-O_d(1)}$ good signings.
4. Generalize Li's anchor-and-consecutive-pair method from the projective circle to the projective sphere: for $d\geq3$, leave $d-1$ anchors and pair the remaining even number of directions, then seek a monotone matching/counting argument that guarantees many completions by anchor signs.
5. Compare the geometry of the higher-dimensional completion region with the planar convex gap function and identify the first obstruction in $d=3.

**Working conjecture (unproved):** $\alpha_d=1/2$ for every fixed $d\geq3$. The stronger two-sided estimate $p_d(n)=2^{-n/2+O_d(1)}$ would imply this but is not equivalent to the stated limsup question and is not asserted as the main conjecture.

# Central-binomial multiplicity and reduction to distinct directions

**Established partial theorem.** Let \(V=(v_1,\ldots,v_n)\in(S^{d-1})^n\), with \(n\not\equiv d\pmod2\). Partition its vectors into \(q\) unoriented projective-direction classes of sizes \(m_1,\ldots,m_q\). Let \(r\) be the number of odd classes, \(s\) the number of singleton classes, and let \(U\) contain one unit representative from each odd class. Then the projective directions in \(U\) are pairwise distinct and \(r\not\equiv d\pmod2\).

Writing \(b(m)=2^{-m}{m\choose\lfloor m/2\rfloor}\), the exact multiplicity-transfer inequality is
\[
P(V)\geq P(U)\prod_{m_j\ {\rm even}}b(m_j)
                  \prod_{m_j\ {\rm odd}}2b(m_j).
\]
Indeed, in an even class require signed coefficient zero, and in an odd class require coefficient \(+1\) or \(-1\). Each prescribed class coefficient has exactly the central-binomial number of sign realizations; summing over all good residual signings of \(U\) gives the formula.

By the Zhao–Li parity theorem when \(r\geq d\), or the second-moment bound when \(r<d\), \(P(U)\geq2^{1-r}\) for \(r>0\), while \(P(U)=1\) for \(r=0\). Thus, with \(c_r=2\) if \(r>0\) and \(c_r=1\) otherwise,
\[
P(V)\geq c_r\prod_{j=1}^q b(m_j)
\geq c_r\prod_{j=1}^q\frac1{m_j+1}
\geq c_r\left(1+\frac nq\right)^{-q}.
\]
Also \(b(1)=1/2\) and \(b(m)\geq2^{-m/2}\) for \(m\geq2\), so
\[
P(V)\geq c_r\,2^{-(n+s)/2}.
\]

**Consequences.**
- If \(q=o(n)\), then \(P(V)=2^{-o(n)}\); sublinearly many projective directions cannot produce exponential decay.
- If \(s=o(n)\), then \(P(V)\geq2^{-n/2-o(n)}\), even when \(q\) is linear in \(n\).
- If \(s=O(1)\), the lower bound is \(2^{-n/2-O(1)}\). The Sorkin construction padded by \(d-2\) orthogonal singleton vectors has \(s=d-1\) and gives the matching upper exponent \(1/2\).
- Hence any counterexample with exponential rate strictly greater than \(1/2\) must have linearly many singleton projective directions.

**Structural reduction.** It is enough to prove the conjectured lower exponent for configurations with pairwise distinct projective directions. If every such \(r\)-vector residual configuration satisfies \(P(U)\geq2^{-r/2-o(r)}\), then the transfer inequality and the class-factor bound give
\[
P(V)\geq2^{-r/2-o(r)}2^{-(n-2r+s)/2}
=2^{-n/2+(r-s)/2-o(r)}
\geq2^{-n/2-o(n)},
\]
since \(r\geq s\). Thus repeated directions can be removed at an explicit multiplicative cost; the unresolved core is the pairwise nonparallel case.

The detailed proof and prior-art comparison are in [the central-binomial multiplicity note](im-results/exact-pair-projective-directions-agent63.md). Zhao–Li §1.1 uses compression and sign-lifting; Hollom–Portier–Souza Proposition 2.1 and Claim 4.2 use pairings. The result here counts full central-binomial fibers in the exact-projective-class setting. This is a counting refinement, not a new improvement to their parity theorem. The Lean companion checks scalar pair cancellation and pair-choice enumeration, but not the full transfer theorem.

## Classification

This remains open in the unrestricted case. The central-binomial theorem gives subexponential probability when the number of projective directions is sublinear, and a probability lower bound of 2^(-n/2-o(n)) when singleton projective directions are sublinear. For bounded singleton count, the lower bound is (2^{-n/2-O(1)}); no matching upper construction in that subclass is established here. The standard Sorkin upper construction uses near-antipodal, nonparallel pairs and therefore lies outside the sparse-singleton regime. Any counterexample with exponent greater than 1/2 must have linearly many singleton projective directions. The universal bounds and earlier near-antipodal sufficient condition remain as stated; no unrestricted lower bound or original-problem solution is claimed.
