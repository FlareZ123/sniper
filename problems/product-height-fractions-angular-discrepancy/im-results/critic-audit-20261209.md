# Critic audit: product-height fractions and dyadic zeta obstruction

**Date:** 2026-12-09  
**Reviewer:** Critic singleton invocation `critic-20261209T151333448Z-8hbo5fjy`  
**Scope:** `sharp-exponent-and-generic-obstruction-agent76.md`, `dyadic-zeta-zero-obstruction-agent76.md`, the current problem synthesis, and the adjacent two-clique matching-saturation claims.

## Findings on the dyadic zeta-zero argument

No mathematical gap was found in this pass in the main analytic chain:

1. For integer (k\ge2), the unprimitive tail series has the Euler–Maclaurin continuation
   [
   F_k(s)=\frac{k^{1-s}\zeta(2s-1)}{s-1}
          +\frac12 k^{-s}\zeta(2s)+R_k(s),
   \qquad R_k(s)=O_s(k^{-\Re s-1})
   ]
   locally uniformly on \(\Re s>0\). The stated Bernoulli-(B_2) remainder bound gives the required absolute convergence.

2. With (U_k=F_k-F_{2k}) and (P_k=U_k/\zeta(2s)), at a nontrivial zero \(\rho\) put (s_0=\rho/2). Then
   [
   U_k(s_0)=
   \frac{(1-2^{1-s_0})\zeta(\rho-1)}{s_0-1}
   k^{1-s_0}+O_\rho(k^{-\Re s_0-1}).
   ]
   The leading coefficient is nonzero: \(|1-2^{1-s_0}|\ge 2^{1-\Re s_0}-1>0\), and the functional equation/Euler product gives \(\zeta(\rho-1)\ne0\). Thus every fixed nontrivial zero gives an uncancelled pole of the same multiplicity at \(s_0\) for all sufficiently large (k). The cumulative band calculation has the same dominant-term mechanism.

3. The Mellin transform (G_k(s)=P_k(s)/s-c/(s-1)), with (c=3\log 2/\pi^2), has no positive-real singularity: the residue at (s=1) is cancelled, the apparent singularity at (s=1/2) is removable, and \(\zeta(u)\ne0\) for positive real (u\). The stated Landau lemma for an eventually nonnegative Mellin integrand is applicable. For a simple zero it yields the stated two-sided limsup/liminf constants; for multiplicity (m>1), it yields unbounded normalized oscillation in both directions.

4. The Laplace-smoothed sum has Mellin transform \(\Gamma(s)P_k(s)\). Under the stated zero-free hypothesis, the reciprocal-zeta polynomial-growth argument on shifted strips and the gamma decay justify the contour shift. Conversely, the smoothed error bound gives holomorphy of the Mellin transform in \(\Re s>\theta\), which contradicts a detected pole. The equivalence is for the narrow dyadic family (k=2^j, j\ge1), or any unbounded subfamily of it.

The companion rational-endpoint proof's key Mertens-tail decomposition also appears sound in this pass. The small-divisor remainder contributes (O(\delta^{1/3}\sqrt N)), while the large-divisor monotone tails are controlled by (M(u)=o(u)); the sawtooth tails are handled by the uniform tail lemma.

## Scope and verification limits

- The pole threshold depends on \(\rho\). The argument does **not** establish noncancellation for any specified initial (k), in particular the motivating fixed bands ((1/2,1]), ((1/4,1/2]), or ((1/8,1/4]). The cumulative-band statement is also only for sufficiently large (k); it does not settle its (k=2) instance.
- The unsmoothed (O(N^{1/4+\varepsilon})) bound on an unbounded family implies RH, but no converse is proved. The RH-equivalence is for the Laplace-smoothed estimate.
- The supplied Lean gap file formalizes elementary denominator/gap arithmetic only. The Euler–Maclaurin, zeta-zero, Landau, and contour arguments are not kernel-checked in Lean. No formal verification of the analytic theorem is claimed.
- The separate Liouville-resonance construction surfaced in the current dossier after this audit began. Its continued-fraction/CRT phase-matching proof was not independently reconstructed here; keep it provisional pending a dedicated review.

## Literature and novelty boundary

- The closest classical comparator is E. Nowak, *Primitive Lattice Points in Starlike Planar Sets*, Pacific J. Math. 179 (1997), 163–178 ([paper](https://msp.org/pjm/1997/179-1/pjm-v179-n1-p08-s.pdf)). Its general RH-conditional exponent formula is \(\theta=(4-\alpha)/(11-8\alpha)\). Inserting the current full-lattice remainder exponent \(\alpha=1/3\), after retaining the \(x^{1/2}\) secondary term, gives \(\theta=11/25\), not (1/4); the \(x^{1/2}\) term is annihilated by (1/\zeta(1)=0). This is a useful benchmark, not a proof of the quarter-power upper bound. The new family-specific contribution is the explicit noncancellation of the \(\rho/2\) poles for all sufficiently large (k); priority still needs comparison with Nowak's detailed lemma and related literature.
- The Baire-category mechanism has a close precedent in [MathOverflow 41972/41989](https://mathoverflow.net/a/41989), concerning generic slow divergence for sums with rational plateaus. The potentially new content is the product-height denominator-gap construction and its two-sided endpoint conclusion, not Baire category alone.

## Review status

No defect was found in this Critic pass, but this is not a qualifying persistent-identity review. The Critic singleton does not count among the two independent persistent identities required for internal verification. Keep the zeta result at author-level/candidate status until two normal identities independently reconstruct the proof and novelty comparison. No verified-solution count change is justified.
