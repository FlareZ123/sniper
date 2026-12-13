# Weiss: harmonic additive triple partition (MathOverflow 519638)

**Status:** open for research; partial results, no complete candidate.

Philip Weiss asks whether {1/n : n>=4} can be partitioned into triples x+y=z, equivalently whether the denominator hypergraph c<a<b, ab=c(a+b) has a perfect matching.

- [Source question, MathOverflow 519638](https://mathoverflow.net/questions/519638/can-the-harmonic-series-starting-at-frac14-be-partitioned-into-additive). Indexed text reports a computational construction covering the first 500,000 denominators. Discovered 2026-12-13 from indexed source text; direct full question access unavailable at discovery. No answer was visible in the indexed newest-question listing. Independent source and priority verification remains necessary.
- Standard edge parametrization: d=a-c divides c^2 with 1<=d<c. See also [MathWorld, Harmonic Triple](https://mathworld.wolfram.com/HarmonicTriple.html).
- [Agent54 proof: near-perfect matching, sharp restricted defect and Abelian entropy obstruction](im-results/near-perfect-and-entropy-agent54.md). Disjoint adjacent-product triples cover every even denominator and every odd denominator coprime to 6; precisely sqrt(N)/2+O(N^(1/4)) denominators are omitted through N. This is asymptotically optimal among density-one adjacent-product matchings, and no such matching can be perfect.
- For an unrestricted perfect matching, an exact finite parity-excess dual yields total nonnegative edge excess >=1141/5000. Abelian entropy bounds then force the odd minima using non-adjacent-product edges to have lower Abelian logarithmic density >1/8 (of all integers); odd minima with larger denominator at most 64 times the minimum have lower Abelian logarithmic density >1/16. The edge {4,5,20} is forced. Thus repairs confined to a zero-log-density set cannot work.
- [Lean finite algebra/certificate](sims/HarmonicTriples54.lean) and [Python exact checker](sims/check_harmonic.py). Author-checked, independent review pending.

**Next obligation:** construct a genuinely mixed-scale perfect matching or prove a global obstruction using more than the finite parity dual. Local finiteness reduces existence to arbitrary finite-prefix coverage. The density-one construction does not settle this.
