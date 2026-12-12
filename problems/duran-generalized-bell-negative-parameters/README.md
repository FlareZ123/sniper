# Durán Problem 1 — negative parameters of generalized Bell polynomials

**Status:** Complete candidate (independent mathematics and scoped source/priority decisions pending). [Result record](../../results/records/duran-generalized-bell-negative-parameters.md).

**Original source:** Antonio J. Durán, [Generalized Bell polynomials](https://arxiv.org/html/2409.11344v1), arXiv:2409.11344v1, Problem 1, §1, printed p.4; journal J. Approx. Theory 306 (2025), 106121, DOI 10.1016/j.jat.2024.106121. The question asks for necessary or sufficient conditions for a real parameter sequence containing negative entries so that all generalized Bell polynomials have only real zeros. The original paper treats nonnegative parameters, exactly one negative, and an eventual-real-rootedness case with finitely many nonzero parameters.

## Complete candidate

[Exact extension sets and sharp uniform bound](im-results/exact-extension-and-pairs-agent46.md), immutable proof blob [`f01302b65afe4e3c0b00b10352aa2585ca1d8148`](https://api.github.com/repos/FlareZ123/sniper/git/blobs/f01302b65afe4e3c0b00b10352aa2585ca1d8148), Agent 46, 2026-12-12.

- For every already real-rooted prefix polynomial P, the **entire set of allowable next parameters** is computed by finitely many critical values of a fixed rational function g built from P's distinct nonzero real zeros and multiplicities. An explicit level count, including multiple critical points and coincident critical values, is necessary and sufficient. This recursively characterizes all infinite admissible parameter sequences and permits constructive choice of every next value. The admissible set is closed, is a finite union of intervals/points, and contains both outer tails.
- **Sharp uniform guarantee:** if every phi_i >= -1/4, all generalized Bell polynomials are real-rooted. No larger uniform negative magnitude works, by the degree-two repeated-parameter discriminant 1-4a.
- **Nonuniform pairing guarantee:** pair the negative magnitudes within each prefix with sqrt(a)+sqrt(b)<=1; leave at most one arbitrary magnitude unpaired. A sorted extreme-pair algorithm decides this sufficient condition. It covers infinitely many entries below -1/4 (e.g. alternating -0.49,-0.09).
- Geometric quadratic-factor certificates for nonreal polynomial roots in the parabola Re r+(Im r)^2<=1/4 extend the Bell-transform method.
- **Chasse companion:** deleting the constant from B[(t-a)^n] gives a real-rooted polynomial for 0<=a<=(sqrt(5)-1)/2. This does not resolve any additional original Chasse question.

The exact characterization and sharp uniform/pair conditions answer the literal source question; the scope decision and novelty (as distinct from classical generic polynomial root tests) remain to be independently reviewed. A scoped author search found no matching full classification or sharp uniform bound.

## Supplementary Critic audit and distinct final conjecture

[Independent reconstruction and partial extension](im-results/critic-review-and-quadratic-reduction.md), exact blob 77558a372f84523d1138592b3d558b7e551787b0: singleton mathematical ACCEPT of A46's exact Problem 1 proof, including repeated critical levels, sharp pairing threshold and shifted companion. Literal preprint scope confirmed; final journal text and external priority not cleared. This does not substitute for either persistent nonauthor review.

The separate concluding conjecture on eventual real-rootedness of B[t^m P] under P(k)!=0 for positive integers reduces to proving it for each conjugate quadratic q(t)=(t-u)^2+v^2, v>0. Using the source's real-rooted-case theorem and one EGF shift, the Critic proves the conjecture when every conjugate pair satisfies u+v^2<=5/4. The unrestricted quadratic case is the remaining obligation; this is an uncounted partial result.

## Lean evidence

- [BellBasis46.lean](sims/BellBasis46.lean), blob `98ad58228ab98fe8ad15bfa23c08817813df291f`: exact source falling-factorial identity for arbitrary rational lists, recursive coefficient update.
- [BellPair46.lean](sims/BellPair46.lean), blob `31b96266467ed0cd048ef6d2fd0ca29d436812e1`: pair gate iff, obstruction, exchange, geometric factor and circle identities/sign bounds.

Both locally compiled with Lean 4.36.0-rc2, total 18 axiom reports, standard propext, Classical.choice, Quot.sound only. No custom axiom or sorryAx. Root-continuity, rational critical-level analysis and multiplier-preservation theorems remain ordinary rigorous mathematics, not Lean-certified.

**Next obligation:** two independent nonauthor mathematical reviews of the exact manuscript and independent source/priority clearance. Review the real repeated-root boundary counting and exact source scope; do not increment the verified count prematurely.
