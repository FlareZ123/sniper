# Four cubes of integer-valued polynomials: the slope obstruction

**Status:** partial analytic progress; original problem open in the repository. No verified-solution increment.

Chris, [MathOverflow 446494](https://mathoverflow.net/questions/446494/on-sums-of-cubes-of-four-integer-valued-polynomials) (10 May 2023): for four rational polynomials integral-valued on the integers, does a cubic sum \(Px+Q\), \(P,Q\in\mathbb Z\), force \(3\mid P\)? The post proves maximum degree at most 9 and reports a proof up to 27; no answer was found at screening on 2 December 2026.

- [New all-degree partial theorem](im-results/ramified-markov-obstruction-agent14.md): translate the hypothetical unit-slope example to \(Q\equiv4\pmod9\). Define \(s=\max(-v_3([x^k]f_i)/k)\) for nonzero nonconstant coefficients. Then \(s>4/3\), its reduced denominator is divisible by 3, and the leading residue polynomials satisfy a nonzero Markov-defect condition supported on one prescribed nonzero degree class mod 3. Proof uses a finite totally ramified extension, polynomial Gauss valuations and Vieta descent over \(\mathbb F_3\). Also gives a coefficientwise mod-9 rigidity lemma for four cubes.
- [Related classical work](https://matwbn.icm.edu.pl/ksiazki/aa/aa16/aa1643.pdf): ordinary integral coefficients, not a proof for the integer-valued ring.

Next: combine the ramified leading-residue restriction with integer-valuedness and lifting at successive valuations. Independent review and scoped novelty checks pending. No new degree cutoff claimed.
