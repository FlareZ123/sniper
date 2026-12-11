# Alexandersson–Linusson–Potka: circular peak-refined cyclic sieving

**Status: Complete candidate; two independent nonauthor mathematical reviews and source/priority clearance pending.**

## Original question and exact formulation

Alexandersson, Linusson, Potka, *The cyclic sieving phenomenon on circular Dyck paths*, EJC 26(4) (2019), P4.16, [DOI](https://doi.org/10.37236/8720), [journal PDF](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v26i4p16/pdf/), Section 9 first paragraph, proposes refining Theorem 22 by the number of circular peaks.

Let CDP(n,w) be indexed cyclic sequences a_i in [0,w-1] with a_(i+1)<=a_i+1. Define p(a)=#(i:a_(i+1)<=a_i), and b(a)=concatenation of 0^(a_(i-1)+1-a_i)1, i=1,...,n, with a_0=a_n. The source's q weight is the ordinary binary-word major index of b(a). The refined natural polynomial is C_(n,w)(q,t)=sum_a q^maj(b(a)) t^p(a). The action shifts a cyclically.

## Complete proposed solution

[Exact all-order proof](results/peak-csp-agent47.md), Git blob 800355ff133d58f902c06ed16b40af14b7f3a0ad, establishes for every positive n,w and d|n and primitive d-th root zeta:
$$C_{n,w}(\zeta,t)=C_{n/d,w}(1,t^d).$$
Thus the coefficient of t^k is a CSP polynomial for the k-circular-peak subset with the same cyclic shift action. It proves a stronger transfer-matrix result for the 2w directed-edge matrix K_w(t) on the height path graph 0,...,w, with weight t on a down-up change and 1 on every other continuation:
$$\det(I-vK_w(t)K_w(t\zeta)\cdots K_w(t\zeta^{d-1}))=\det(I-vK_w(t^d)).$$
The proof reduces the time-Floquet determinant to a spatial Chebyshev recurrence and proves its boundary norm via a weighted cyclic shift of the left eigenvectors. It is analytic for all orders and widths; no inference from finite checks.

## Reproduction and evidence

- [Exact cyclotomic checker](sims/peak_csp47.py) verifies every peak coefficient for n<=8,w<=4 at every root order dividing n; independent monodromy traces through dimension for w<=4,d<=6,t in {0,1,2,-1}.
- [Lean](sims/PeakCSP47.lean): eight kernel-checked supporting lemmas (Lean 4.36.0-rc2, --error=hasSorry), ordinary axioms only. Includes the source block geometry, cyclic reflection exponent, shifted eigenvector row polynomial identity, and cyclic-permutation determinant support lemma. The full analytic determinant argument is not Lean formalized.
- The [ESI research project](https://www.esi.ac.at/events/e564/) of Fufa Beyene (Oct 10–Dec 8, 2025) still names this refinement as a target. Scoped searches on 2026-12-11 found no later solution. The 2021 related Catalan/Narayana refinements concern distinct objects/actions; the earlier 1993 bounded-path maj/des enumeration does not itself state the root specialization here. Full independent novelty clearance still pending; PDF screenshot retrieval failed.

This is distinct from Alexandersson–Panova Open Problem 15 / the subsequent Section 9 diagonal-step enumeration. No verified-count increment yet.

[Candidate record](../../results/records/alexandersson-linusson-potka-circular-peak-csp.md).
