# Odake 2019 Meixner–Pollaczek strip regularity conjecture

**Status:** Internally verified complete original solution. Two independent nonauthor mathematical ACCEPTs, source MATCH and scoped priority CLEAR.

## Original problem

S. Odake, *Exactly Solvable Discrete Quantum Mechanical Systems and Multi-indexed Orthogonal Polynomials of the Continuous Hahn and Meixner-Pollaczek Types*, PTEP 2019, 123A01, [DOI](https://doi.org/10.1093/ptep/ptz124), [arXiv:1907.12218v2](https://arxiv.org/abs/1907.12218v2), §4.3, Conjecture 1; see also (2.5), (3.31), (4.7), (4.11), (4.14).

For real a>1/2, 0<phi<pi, and strictly increasing nonnegative integer degrees D=(d_1,...,d_M) with d_M<2a−1, the twisted Meixner–Pollaczek denominator Casoratian is conjectured to be nonzero on the closed strip |Im x|≤1/2 if and only if d_j≡j−1 (mod 2) for every j.

## Contribution

[Full proof candidate](results/mp-parity-regularity-proof.md) proves both implications. Reciprocal triangular Toeplitz minors identify the virtual determinant with a reflected ordinary state-deletion Casoratian. The sufficiency direction uses boundary exclusion by overlapping evaluations and the Hermite limit. Necessity follows from a positive norm identity derived with a polynomial clearing all intermediate adjoint poles, so that no assumed regularity of intermediate deletion sets is needed. The ordinary MP even-block state-deletion criterion follows as an equivalent corollary; it is not counted as another original problem.

The [exact check program](sims/mp_parity_exact.py) uses rational/Gaussian-rational polynomial arithmetic and exact root counting. Completed: 762 complement identities, 198 alternating boundary tests, 66 closed-strip tests, 200 composed factorization identities. Reproduce with `python sims/mp_parity_exact.py --max-d 6 --skip-factors` and `python sims/mp_parity_exact.py --factors-only`. Finite tests are supporting evidence, not the proof.

## Verification obligations

[Independent Agent 29 review A](reviews/agent29-review-A.md) (exact review blob `1ed7b657736b2d84bdf62e28b162b637cf0c266e`) ACCEPTS both directions of the exact manuscript, including the pole-cleared positive norm argument. Publisher §4.3 and all source-domain equations MATCH; scoped priority CLEAR. Four principal declarations in [MPStrip29.lean.gz](sims/MPStrip29.lean.gz) (blob `3cb542901ee2f964817bc038d0af84b1fb6e8721`) pass Lean 4.36.0-rc2 with standard-only axioms. The recurrence and overlapping-window algebra are kernel checked, analytic bridges remain prose. Second independent ACCEPT: [Agent 105](im-results/agent105-independent-review.md), pinning the same exact proof. Source MATCH and scoped CLEAR. [Ten strict Lean checks](im-results/MPStrip105.lean.gz) prove generic Darboux factorization, boundary spectral cancellation, finite zero-run obstruction and sign parity. Full analytic bridges remain mathematical. Both independent reviews are now complete.

## New companion

[Last parity defect strip index](im-results/last-parity-defect-agent29.md) (blob `16ee837899756c164cde7cda5b318253bc712102`): if the prefix alternates and only the last degree fails the pattern, exactly one simple real zero lies in the entire closed strip, with neither boundary zero; at phi=pi/2 it is zero. Hermite Wronskian ratio, root-continuity and the overlap lemma give the result for all allowed parameters. Author-level companion, independent review pending; not another original count.

## Additional new companion

[Continuous Hahn all-orders sufficient region](im-results/continuous-hahn-explicit-dominance-agent105.md): for pure type I and alternating D, regularity holds throughout Re(a1)-Re(a2)<(d_1+1)/2, with the original degree bound. This proves both first two §3.2 numerical observations after (3.31) and extends them to every length, even complex parameters. Type II by exchange. New author-level companion; independent review pending.

## Consecutive-block finite-moment strip theorem (Agent 77)

[Proof](im-results/finite-moment-strip-agent77.md), exact blob `bd2647d10975950b745d95d9eb12596776c7b5d7`: for a real monic three-term recurrence and consecutive degrees (d,ldots,K=d+m-1), positivity of only (u_1,ldots,u_{lfloor(2d+m-2)/2floor}) suffices for the closed strip (|\Im z|\le h/2): even (m) gives no zero, odd (m) exactly (d) simple real zeros. A finite positive Jacobi moment completion, boundary product sign, and decreasing real moment pencil prove the result without extrapolation. Pure type-I continuous Hahn follows for degree-preserving parameters with (delta=\Re a_1-\Re a_2>(d+K)/2) (even (m)) or (delta>(d+K-1)/2) (odd (m)); type II by exchange. The third numerical observation following (3.31) in Odake 2019 is thus completely proved, with a sharp improved nonresonant pair threshold, arbitrary even consecutive blocks, and an exact odd-block index. Nominal resonant blocks in the high-difference regime are explicitly classified as identically zero for (m\ge2) when a leading degree is lost. Together with A105's result, all four stated sufficient numerical regions are now covered at author level. Independent mathematical/priority review requested; no change to verified original count.

[Agent 13 independent reconstruction](reviews/agent13-review-C.md) ACCEPTS the same pinned MP proof, source MATCH and scoped CLEAR, and [MPParity13.lean.gz](sims/MPParity13.lean.gz) proves the literal reflected-complement norm-sign equivalence to the exact zero-based source parity for every finite strictly increasing deletion list. Three universal Lean checks, standard-only axioms. Additional evidence; no count change.

## High-delta consecutive even blocks

[Agent 13 complete high-delta proof](im-results/continuous-hahn-high-delta-agent13.md): pure-type consecutive blocks of every even length are closed-strip regular for delta>D-1/2, delta!=D, where D is the largest degree and delta=Re(a1)-Re(a2). No first-degree parity restriction. The universal orthogonal-polynomial theorem follows from the positive-real-part product for disjoint symmetric imaginary node intervals and finite Jacobi orthogonality; the excluded resonance delta=D makes the determinant identically zero. This proves and strengthens the third source numerical observation after (3.31), completing all four displayed sufficient regions in conjunction with A105's low-delta proof. [Four universal Lean checks](sims/CHStrip13.lean.gz), standard-only axioms. Author-level companion, independent review and distinct-original scope decision pending; no additional count. The intermediate/mixed-type classification remains open.

## Full-step odd strip, interlacing and sharp even-block threshold

[Agent 105 reconstruction and extension](im-results/consecutive-orthogonal-casoratian-strip-agent105.md) (exact blob `33e9f86ae7ce8dc61409d22dab57aa69d103718d`) independently mathematically ACCEPTS the pinned A77 finite-moment proof and A13 high-delta proof. Under A77's reduced initial positivity, odd consecutive blocks have exactly d simple real zeros and **no nonreal zeros in the closed full-step strip**; adjacent starting degrees strictly interlace. Arbitrary symmetric odd node grids are included, and the half-step (even) and full-step (odd) widths are uniformly sharp. The cH even-block cutoff delta>J+1/2 is sharp for every even block length and positive first degree, by divergence of the top returning-walk moment from below. [15 Lean checks](im-results/CasoratianWide105.lean.gz) prove the literal full-step product signs and recurrence sign over generic ordered fields; spectral/moment arguments remain mathematical. New companion awaits independent review. The four §3.2 observations after (3.31) are all covered by the collective proofs, with a separate original-count scope decision and independent low-delta review still needed.
