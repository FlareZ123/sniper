# Symmetric shifted quotients reduce to regular weight systems

**Status:** exact reduction, not a resolution of the symmetric positivity conjecture. Related to Gatzweiler–Krattenthaler Conjecture 3 and the longstanding regular weight-system positivity question discussed in Hertling–Mase, J. Algebraic Combin. 56 (2022), 929–954, [DOI 10.1007/s10801-022-01138-x](https://doi.org/10.1007/s10801-022-01138-x), Remark 6.9. The reduction and semigroup observation are elementary; novelty has not been independently reviewed.

Let \(a_i=a_{n+1-i}\) for \(1\le i\le n\), extend \(a\) by zero, and let \(C=m+n+1\). Suppose
\[
F=\prod_{i=1}^{n}\left(\frac{1-q^{m+i}}{1-q^i}\right)^{a_i}
=\prod_{j=1}^{C-1}(1-q^j)^{e_j}
\]
is polynomial, where \(e_j=a_{j-m}-a_j\). Symmetry gives \(e_{C-j}=-e_j\). Indeed \(a_{C-j-m}=a_{n+1-j}=a_j\), and \(a_{C-j}=a_{j-m}\); the equalities also hold for zero-extended indices.

For any integer \(j>C/2\), the cyclotomic factor \(\Phi_j\) occurs with exponent \(e_j\) in the product because no multiple of \(j\) other than \(j\) lies in \([1,C-1]\). Polynomiality implies \(e_j\ge0\), hence \(e_d\le0\) for \(d<C/2\); a central \(e_{C/2}\) vanishes if present. Put \(b_d=-e_d\). We have proved
\[
F=\prod_{1\le d<C/2}
\left(\frac{1-q^{C-d}}{1-q^d}\right)^{b_d},
\qquad b_d\ge0.
\]
Conversely, every such complementary quotient arises as a symmetric shifted quotient with \(m=1,n=C-2\). For each \(d<C/2\), put an interval of multiplicity \(b_d\) on indices \(d,\ldots,C-d-1\). Each interval is invariant under \(i\mapsto C-1-i\); its product telescopes to \(((1-q^{C-d})/(1-q^d))^{b_d}\). Summing the interval indicators gives the desired symmetric exponent sequence.

Thus, in the unrestricted symmetric conjecture (with \(m\ge1\)), it suffices to study shift 1 and symmetric unimodal exponent sequences; the intervals in the construction are nested. The complementary quotients coincide, after multiplication by a monomial, with the weight-system polynomial
\[
\rho_{(v_1,\ldots,v_s;C)}(q)=
q^{\sum v_i}\prod_{i=1}^{s}
\frac{1-q^{C-v_i}}{1-q^{v_i}},
\]
where the list \(v_i<C/2\) repeats each weight \(d\) exactly \(b_d\) times. Polynomiality is the regularity/divisibility condition. The corresponding positivity question is discussed in the cited Hertling–Mase remark. Weight systems with weights at or above \(C/2\) are not claimed covered by the converse without further reduction.

### Every complementary polynomial has no full-support numerator gaps

For any support weight \(d\), polynomiality forces the numerator to include some degree \(C-d'\) divisible by \(d\), since the cyclotomic factor \(\Phi_d\) must cancel at least once. This is also true for \(d=1\), where numerator factors exist whenever the support is nonempty. Write \(C-d'=h d\), with \(h\ge1\). Then
\[
C-d=(h-1)d+d'\in\langle \operatorname{supp} b\rangle.
\]
So the full-support numerator-gap criterion cannot itself disprove the complementary positivity problem. In particular the nonsymmetric counterexample in [the adjacent note](gap-free-counterexample-agent7.md) does not transfer directly to Conjecture 3.

### Search observations, not proof

For exploratory work I enumerated complementary weight multisets of cardinality 2–4 with each weight at least 2 and \(C\le180\); among over 103 million tested multisets, over 182,000 were polynomial, none negative. A separate randomized weight-system search (seed 17, at most 10 weights, \(C\le5000\)) tested over 47,000 polynomial instances without finding a negative coefficient. These observations motivate further theory rather than an exhaustive claim for arbitrary \(C\) or support size. The exact reduction, not this incomplete negative search, is the useful result.

### Next direction

Study the gap between the full subset-semigroup matching criterion for a regular sequence and cyclotomic divisibility. A disproof of the symmetric conjecture requires cancellation beyond the simple missing-degree obstruction. Complementary-degree restrictions may be substantially stronger than general shifted-quotient polynomiality. In particular, work on minimal nonrealizable regular weight systems where the subset criterion fails but the polynomial is still positive.
