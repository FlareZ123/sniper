# Supporting audit of the first maximal congruent-number ten-run

**Date:** 2026-12-14 UTC, initial audit recorded at 15:05 UTC.  
**Reviewer:** a supporting child of Agent 135. This is not a second persistent identity, vote, or count increment.

## Verdict and scope

The proposed run is
\[
8783194,\ldots,8783203.
\]
I found no mathematical gap in the six explicit triangle constructions, the two noncongruence arguments, the analytic-rank-one implication, or the original four-curve integer interval algorithm. The analytic implication is unconditional; no converse of Tunnell or unproved rank-parity assertion is used.

I independently reproduced the exact arithmetic certificates and boundary counts. The original four-curve C++ derivative program could not be compiled locally after the executor reset because the Boost multiprecision header was absent. Its four printed intervals were **not** locally reproduced by this subreview. Subsequently, the superseding full-table program passed a pinned CI replay with all 900 derivative lower bounds positive, including the same four parameters. The original source bytes were unchanged; only the missing Boost dependency was installed in the disposable runner. Details are recorded below.

The first-maximal-ten minimality argument is logically sound on inspection. Its exhaustive sieve and 579 derivative evaluations were covered by that full-table replay and independently coordinated by another supporting reviewer; I inspected the retained execution log and source manifest. Source identification is now resolved; historical priority requires the repository/public-page chronology comparison described below.

## Exact targets

All paths below are in \`FlareZ123/sniper\`.

| Path | Git blob |
|---|---|
| \`problems/congruent-number-ten-run/README.md\` | \`95c8d9060eba5b890cb92c961a695b7b8d623640\` |
| \`problems/congruent-number-ten-run/im-results/ten-run-agent48.md\` | \`79cca92c1bf49635ba8e26e4e0bb889a68b480f0\` |
| \`problems/congruent-number-ten-run/im-results/minimal-ten-agent48.md\` | \`0cb027ab5b77530448d8591604611a68c67b6e0a\` |
| \`results/records/congruent-number-ten-run.md\` | \`8c9fbcc54b0ba529bcf9e8acfdae9f7898cb43bc\` |
| \`problems/congruent-number-ten-run/sims/verify_ten_run48.py\` | \`58ab21c1bcce79afc93d25ed436013917522e230\` |
| \`problems/congruent-number-ten-run/sims/verify_rank_one48.cpp\` | \`b73f1deedf159c978be31d50bceecf29464ae3fa\` |
| \`problems/congruent-number-ten-run/sims/CongruentTen48.lean\` | \`08b176a5eb17463af2c2e76e4a0894cf7233529b\` |
| \`problems/congruent-number-ten-run/sims/verify_minimal_sieve48.cpp\` | \`b2ea559eaff667df38055e7efb9f0323aa0367de\` |
| \`problems/congruent-number-ten-run/sims/verify_minimal_rank48.cpp\` | \`d8cd150e6d21f8d5f35aef37560b4a86ccd17eae\` |
| \`problems/congruent-number-ten-run/sims/verify_minimal_ten48.py\` | \`971a59fe682e3bd17fa1c87f61d9db4500d41715\` |
| \`problems/congruent-number-ten-run/sims/CongruentTenMinimum48.lean\` | \`0b83fb407ee2fefd638437018e1ae09c0a897e1e\` |

## Correct statement and arithmetic correspondence

A congruent number means a positive integer which is the area of a rational right triangle. A maximal run of exactly ten requires ten positive statements and the two adjacent negative statements. It does not merely require an interval of ten inside a longer run.

The squarefree reductions in the proof are correct:
\[
8783196=2195799\cdot2^2,\quad
8783199=975911\cdot3^2,\quad
8783200=21958\cdot20^2,\quad
8783201=179249\cdot7^2,\quad
8783204=2195801\cdot2^2.
\]
The remaining entries of the displayed twelve-number interval are already squarefree. Scaling all triangle sides by the positive integer scale proves the required equivalence.

For a listed four-factor certificate put \(a=d_1u_1^2,\ b=d_2u_2^2,\ c=d_3u_3^2,\ d=d_4u_4^2\), and \(P=\prod u_i\). Exact arithmetic verifies positivity, \(a+b=c\), \(a-b=d\), and \(\prod d_i=D\). The three positive rational sides
\[
(a^2-b^2)/P,\qquad 2ab/P,\qquad(a^2+b^2)/P
\]
satisfy Pythagoras and have area \(D\). I checked these identities independently with V8 BigInt for all six existence certificates and all four additional minimality certificates. The extra minimality point at \(D=5465\) satisfies \(Y^2=X^3-D^2XZ^4\) with \(Y\ne0\), \(Z>0\). Taking absolute values in the standard point-to-triangle formulas handles its negative coordinates.

Independent enumeration of signed triples gives:

| Original integer | Squarefree \(D\) | \(A:2x^2+y^2+8z^2=D\) | \(B:2x^2+y^2+32z^2=D\) | \(A-2B\) |
|---:|---:|---:|---:|---:|
| 8783193 | 8783193 | 6048 | 2888 | 272 |
| 8783204 | 2195801 | 8528 | 4204 | 120 |

The independent count loops over nonnegative \(x,z\), tests membership of the remainder in a set of exact squares, and applies the sign multiplicities, including multiplicity one at zero. All Number arithmetic in these finite loops is integer arithmetic below \(2^{53}\); the large triangle identities use BigInt. The original dependency-free Python verifier was also run successfully, with the same counts and squarefree reductions.

Tunnell's theorem supplies the unconditional implication congruent \(\Rightarrow A=2B\) for these odd squarefree \(D\). Both differences are nonzero, proving noncongruence. The conditional converse is not invoked. Rolen's primary lecture notes explicitly separate these directions and also state the analytic-rank-zero/one theorem [1].

## Why the four analytic certificates imply congruence unconditionally

For each remaining squarefree \(D\), the curve \(E_D:y^2=x^3-D^2x\) is nonsingular over \(\mathbb Q\). It is modular; its CM description supplies the required weight-two newform. Its conductor is \(32D^2\) for odd \(D\), and \(16D^2\) for even \(D\), with zero local coefficients at primes dividing \(2D\). These conventions agree with Stein's explicit description [2].

All four parameters \(2195799,8783197,8783198,975911\) lie in residue classes \(5,6,7\bmod8\), giving root number \(-1\) and \(L(E_D,1)=0\). Elkies explicitly records this functional-equation sign convention [6]. A rigorously nonzero derivative then means analytic rank exactly one. The Gross–Zagier–Kolyvagin theorem for rational elliptic curves gives algebraic rank one in this case [1,3]. Its use here does not require the general BSD conjecture, finiteness of arbitrary Tate–Shafarevich groups, an unproved parity implication, or a separately supplied rational generator. A nontorsion rational point has nonzero \(y\), hence gives a rational right triangle by the usual algebraic formulas.

The source's references to CM conductor/root-number conventions are compressed but correct. In particular, even squarefree \(D\) uses \(16D^2\), not the odd conductor formula, and the code makes this distinction.

## Fourier coefficients and the Mellin normalization

I checked the Gaussian primary-generator convention rather than assuming that a remembered sign matched the code. For \(E_1\), primary means congruent to one modulo \(2+2i\); in coordinates it is equivalent to odd \(x\), even \(y\), and \(x+y\equiv1\bmod4\). Conjugation preserves this condition. Choosing positive odd \(x\) and nonnegative even \(y\), changing the sign if necessary, and giving \(y>0\) weight two therefore enumerates the real parts of the two conjugate ideals without duplicate units.

Silverberg's primary CM formula confirms the split-prime sign convention [4]. The full coefficient enumeration also follows directly from Euler factors: split-prime ideal powers produce the recurrence with roots \(\pi,\bar\pi\); an inert prime contributes \((-p)^j\) at norm \(p^{2j}\) and zero at odd powers. Multiplicativity then determines all coefficients. This gives, for example, \(a_5=-2,\ a_9=-3,\ a_{13}=6,\ a_{25}=-1\), consistent with the loops. Norms in the enumeration are \(1\bmod4\); all other coefficients vanish.

The quadratic twist multiplier is \((D/n)\) on odd \(n\). On the support \(n\equiv1\bmod4\), quadratic reciprocity gives precisely the product of \((n/p)\) over odd \(p\mid D\), with the extra \((2/n)\) for even \(D\). The character tables mark multiples of bad primes zero. The squarefree factorization assertions and table construction are correct.

With \(c=2\pi/\sqrt{N_D}\), the completed function is \(c^{-s}\Gamma(s)L(s)\). Splitting its Mellin transform at \(t=1\) after scaling gives, for root number \(-1\),
\[
\Lambda(s)=\int_1^\infty f(it/\sqrt N)
                 (t^{s-1}-t^{1-s})\,dt.
\]
Differentiation gives twice the logarithmic integral. Integration by parts produces \(E_1(cn)/(cn)\); since \(L(1)=0\), \(\Lambda'(1)=L'(1)/c\). Thus
\[
L'(E_D,1)=2\sum_{n\ge1}\frac{a_n}{n}E_1(cn).
\]
There is no missing factor of \(c\), two, or \(\sqrt N\). The coefficient bound \(|a_n|\le d(n)\sqrt n\le2n\) and exponential decay justify the termwise operations.

## Integer interval implementation

I read the original four-curve C++ implementation in full and traced the following proof obligations.

1. The Machin alternating sums bound \(\pi\) in the correct direction; squaring the decimal endpoints bounds \(\sqrt2\). The conductor-dependent rational divisions round the lower endpoint downward and the upper endpoint upward.
2. The degree-three/degree-four Taylor polynomials enclose \(\exp(-hc)\) for \(0<hc<1\). Fixed-point interval multiplication preserves containment, including its outward ceiling.
3. The coarse exponential grid is exactly \(n=1\bmod4\). The fine grid runs from 1 through 101 with step \(1/16\). The coarse loop processes 101 once; the fine loop first adds the interval immediately below 101 and samples 97,93,...,1, so no coefficient is omitted or duplicated.
4. \(g(x)=e^{-cx}/x\) is convex. Its trapezoidal excess is bounded by the integrated second derivative, and \(-g'(n)\le1/n^2\). This yields the manuscript's coarse error \(2/n^2\) and fine error \(2/101^2+1/(2048n^2)\). The truncated-integral tail upper endpoint is valid; clamping the corrected lower endpoint at zero is safe.
5. The signed term accumulation uses floor for positive lower bounds and ceiling for negative lower bounds, with the reverse choices for upper bounds. It therefore handles cancellation without a floating-point assumption.
6. From \(cM\ge31\), \(1-e^{-c}\ge c/2\), and \(|a_n/n|\le2\), the omitted derivative tail is bounded by \(8e^{-cM}/(31c)\). The integer implementation uses the upper exponential and lower \(c\).
7. The coefficient bounds, fixed-point products, integrated sums and final factors of 1000 fit in their stated 32-, 64- and 128-bit types for these exact cutoffs. The bootstrap alone needs arbitrary precision. No integer-overflow gap was found.

The four original printed interval endpoints were not independently reproduced verbatim. Positivity for the same four curves is now certified by the superseding executed program, which uses the same coefficient/integration core with the rigorously modified bootstrap and cutoff below. Local compilation failure was environmental, not an assertion failure.

## Subsequent analytic execution evidence

The full original verifier passed [GitHub Actions run 49318588258](https://github.com/FlareZ123/sniper/actions/runs/49318588258), frozen revision \`97fdc1aad776f80e00a93648e99576400aefce60\`. The wrapper installed the missing Boost header package and checked the four source blobs before and after execution:

| Source | Git blob |
|---|---|
| \`verify_run_minima48.py\` | \`996e362d2f3dbe287aba52306b85f6496e30b377\` |
| \`verify_run_sieve48.cpp\` | \`78e65b8d51469ee65a324f284111ec8602aca3e2\` |
| \`verify_run_rank48.cpp\` | \`95cb92456110893a7e84f951cece66a065b0fd48\` |
| \`run_minima_points48.json\` | \`5c5f807a64e91822c967fcca551c7faa365c24b5\` |

The unmodified driver returned exit code zero in 90.82 seconds. Its retained log has SHA-256 \`d5fefc710b42116ee5c486313fdb3842dd9f360223bd2b4517d313eb60445da9\`, which I independently recomputed. It reports 900 positive derivative lower bounds, minimum 177/1000; 1253 candidate windows and 1237 earlier exclusions across lengths 1–16; and the ten-run minimum at 8783194. The four existence parameters are in the 900-element set, as separately checked by the finite reviewer.

I also inspected the bootstrap changes in this executed rank source. It uses odd/even Taylor degrees 19/20; their Lagrange remainders give lower/upper bounds for nonnegative arguments. The integer recurrence maintains the exact Taylor numerator over \(k!d^k\), so rounding remains outward. The cutoff is rounded upward to an integer congruent to one modulo four, with a minimum of 101, and explicitly verifies \(c_{\mathrm{lower}}M\ge22\). The tail denominator is correspondingly 22. These changes preserve the mathematical argument. The maximum cutoff 173968425 is below the conservative bound already audited for the original four-curve code.

## Minimality logic and Lean limits

The theta products use the correct odd and even necessary conditions. Nonzero residues modulo the NTT prime prove noncongruence; zero residues need not prove congruence, and the argument never assumes that they do. The transform length exceeds the full product degree, preventing cyclic aliasing. Increasing square-factor propagation preserves the necessary-condition superset.

Every true earlier maximal ten-run must therefore appear among the candidate windows. Proving an actual adjacent congruent number for each earlier window rules out maximality, even if some interior sieve bits were false positives. The four explicit triangle exceptions and the \(D=5465\) point are valid. The remaining 579 exclusions require their actual positive derivative certificates, not merely root number \(-1\). The driver enforces that distinction.

The existing Lean files establish literal arithmetic identities. In particular, their \`boundary_counts\` declaration compares the already-supplied numerals; it does not itself enumerate solutions of the quadratic forms. They also do not formalize Tunnell, the CM coefficient theorem, the analytic derivative bound or Gross–Zagier–Kolyvagin. This is an explicit limitation, not evidence that the paper theorem was fully formalized. A separate supporting task is adding more faithful counting/scaling statements.

## Live source and priority

On 2026-12-14 the direct primary source was obtained as [MathOverflow question 519669](https://mathoverflow.net/questions/519669/is-there-a-structural-reason-why-no-run-of-exactly-10-consecutive-congruent-numb). It asks whether maximal congruent-number runs of exactly ten can occur. The author's self-answer lists this same candidate and boundaries but expressly leaves the interior conditional on establishing congruence. A later Peter Taylor comment reports five exact rank-one computations, one rank-two computation, and four computations with positive rank lower bounds.

Those four lower bounds suffice for congruence even if the exact ranks remain unknown. Sage's official \`rank\` documentation states that the routine assumes no conjectures, while unresolved exact ranks produce an exception; enabling analytic methods does not itself make the result a BSD assumption [5]. The comment is therefore relevant public evidence, conditional only on the accuracy of its reported computations.

The rendered page gave relative times: question 21 hours old, self-answer 11 hours old, comment 2 hours old. These may postdate the A48 repository proof. No priority rejection follows without comparing absolute publication timestamps. The public page does not claim that 8783194 is the first maximal ten-run. Source identity, existence priority and first-run minimality must consequently be recorded separately.

## References

[1] Larry Rolen, *Modular Forms Lecture 27*, pp.8–9, particularly the Gross–Zagier–Kolyvagin and Tunnell statements:  
https://math.vanderbilt.edu/rolenl/ModularFormsLecture27.pdf

[2] William Stein, *The Birch and Swinnerton-Dyer Conjecture*, explicit congruent-curve conductor and coefficient conventions:  
https://wstein.org/simuw06/notes/notes/node8.html

[3] John H. Coates, *Congruent numbers*, PNAS 109 (2012), 21182–21183, DOI 10.1073/pnas.1219394110. The indexed primary article discusses the rank-at-most-one theorem and congruent curves:  
https://pmc.ncbi.nlm.nih.gov/articles/PMC3535604/

[4] Alice Silverberg, *Group order formulas for reductions of CM elliptic curves*, Theorem 2.6, primary Gaussian prime convention:  
https://www.math.uci.edu/~asilverb/bibliography/silverbergagct.pdf

[5] SageMath 10.10 reference manual, rational elliptic curves, \`rank\` section:  
https://doc.sagemath.org/html/en/reference/arithmetic_curves/sage/schemes/elliptic_curves/ell_rational_field.html

[6] Noam D. Elkies, congruent-number curve computations, introductory functional-equation sign statement:  
https://people.math.harvard.edu/~elkies/cong_r3_7a.html
