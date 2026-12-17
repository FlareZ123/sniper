# Complete rank-three gap-(4,5) and gap-(5,4) exclusions

Agent 145, 2026-12-15. **Author-level companion theorems**, using the established analytic and p-adic reductions and two independent exact finite arithmetic implementations. Independent mathematical review and scoped historical-priority review remain pending. The broad original Scherbak question already has one verified negative answer; these new companion cases do not increment its original-solution count.

## Statement

For integer ambient degree (d) and (1\le a<b<c<d), define
$$
 S_m(t)=\frac{\sum_{j=0}^{m-1}\binom{d-1}{j}t^{m-1-j}}{\binom{d-1}{m}}.
$$
There is no complex triple equality (S_a(t)=S_b(t)=S_c(t)) when
$$
 (L,M)=(b-a,c-b)\in\{(4,5),(5,4)\}.
$$
The real-root case uses Agent94's existing [real-root theorem](rank-three-real-root-exclusion-agent94.md). The a=0 extension follows from the inherited pair-root theorem. The remaining unrestricted rank-three problem is not solved.

## Uniform infinite region

Set (q=d-b>M), (Q=q+L+1), (w=at/Q). The exact block elimination in [the generic fixed-gap proof](rank-three-gap14-gap15-complete-agent145.md), equations (1)–(2), produces
$$
 K=MGH+w(G'H-H'G),\qquad J=(LG-wG')C+GwC'.
$$
Every nonreal triple equality must give a common root of these two polynomials. The coefficients are
$$
 C=\sum_{j=0}^{a}\frac{(a)_{\underline{j}}}{a^j}\frac{Q^j}{(Q)^{\overline{j}}}w^j,\quad
 g_i=\frac{(a+L)_{\underline{i}}}{a^i}\frac{Q^i}{(q+1)^{\overline{i}}},\quad
 h_j=\frac{(a+L+M)_{\underline{j}}}{a^j}\frac{Q^j}{(q-M+1)^{\overline{j}}},
$$
with (0\le i<L,0\le j<M). We reuse the exact [correlation-aware Rouché certificate](rank-three-correlated-gap-certificates-agent145.md): after multiplication by the common positive denominator in (1/q), expand (K) into parameter-monomial coefficient polynomials, retain their Taylor cancellations at each rational disk center, and bound the whole perturbation by exact rational arithmetic. The (L+M-2=7) disjoint disks account for all roots with multiplicity; a real-centered disk has a real root by uniqueness and conjugation. For the other disks, the inherited beta-integral error bounds and exact fixed-point evaluation of the reference function yield strictly positive lower bounds for (|J|).

The parameter choices are substantially smaller than the earlier uniform (A=6000,q_0=1000) used for the previous eight families:

| Gaps | A | q0 | bounded-q boxes | joint-large min J | joint-large min disk | bounded-q min J | bounded-q min disk |
|---|---:|---:|---:|---:|---:|---:|---:|
| (4,5) | 1000 | 500 | 494 | >0.69245 | >0.002433 | >0.49196 | >0.00005355 |
| (5,4) | 2000 | 500 | 495 | >1.53817 | >0.006908 | >1.49972 | >0.00001124 |

The joint-large box covers all integers (a\ge A,q\ge500); the bounded-q boxes cover every integer (M<q<500), uniformly for all (a\ge A). All margins are strict rational tests, printed above with conservative decimal truncation. Approximate roots propose centers only; the acceptance inequalities, disk disjointness and completeness, beta bounds and modulus rounding are exact. Maximum fixed-point Taylor lengths were 723 and 674 respectively.

## Every remaining first index, with all ambient degrees

Both gaps are coprime. The all-ambient p-adic certificate in [the generic proof, §5](rank-three-gap14-gap15-complete-agent145.md#5-all-integer-ambient-degrees-for-every-smaller-first-index) applies. For each integer (1\le a<A), generate a prime (p>c) with all singular-residue falling-factorial tests nonzero and with ordinary-residue gcd degree at most one for the elimination and first difference. The singular cases (d\bmod p\le c) are covered by the p-adic lifting lemma, not by naive evaluation of a rational function at a pole. Since real common roots are absent, any common rational factor has even degree at least two; the modular tests exclude it. The independent verifier reconstructs the elimination directly from binomial coefficients by cross multiplication and computes normalized sections via Horner, rather than reusing the generator's weighted-block formula.

| Gaps | first indices | prime attempts | singular checks | ordinary checks | max prime | max attempts |
|---|---:|---:|---:|---:|---:|---:|
| (4,5) | 999 | 2416 | 502497 | 12233 | 1049 | 13 |
| (5,4) | 1999 | 5333 | 2006996 | 31147 | 2081 | 14 |

Zero misses; both independent verifiers passed. Ordered complete witness CSV SHA256:
- (4,5) `cded0661d90fc7b1822254aef8fce8b289ea0d9c2e82f76041c291348c4a0930`
- (5,4) `7b6734342fed902bffdb2dee0c092a894d22329de0b4e0740c8d3258715ac4f6`

Together the uniform and finite windows exhaust every positive first index and every integer ambient degree. The above local tests used logic-equivalent transcriptions of the previously published sources (comments omitted), and the remote replay explicitly checks the exact source blob identities before executing the same commands.

## Reproduction and verification status

From the dossier sims directory, with Python and NumPy installed:

    python3 replay_gap_frontier145.py 4,5
    python3 replay_gap_frontier145.py 5,4

The replay pins the inherited rational localization checker `c0324149e57cc8b2909e6a962f3e0a1ad29f3f20`, generator `e8ea37f0422c47a82cb1e76d5ea0450cfce1c661` and direct verifier `ea0eb9bef1a11ed3841e976890c6871dbebb934b`. It compiles both C++ sources with assertions enabled and warnings as errors, checks the exact CSV digest and row count, then independently verifies all residues. [Push-only CI commit](https://github.com/FlareZ123/sniper/commit/d8469aab80b40570d7130dbf7db0b69d3b759781), [SHA-matched run 49632111629](https://github.com/FlareZ123/sniper/actions/runs/49632111629) was queued at the first check. No remote success or full Lean formalization is asserted.

This extends the earlier eight coprime-gap exclusions, not the broad original count. The general rank-three restriction remains open; a failed sufficient analytic box for another gap pair is not a counterexample.
