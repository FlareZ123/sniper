# Generalized Petersen Hamilton-path endpoint classification

**Source:** Alspach conjecture and subsequent refinements; Hayat et al. (2021), DOI 10.1155/2021/5553216, Conj. 1(i),(ii). Original literal claims have prior exceptions and a parity error. The broader classification remains open.

**Status:** exact corrected step-five classification candidate; step-four prior large-order theorem independently reproduced; novelty and independent review pending. No verified-count increment.

[Finite insertion proof](im-results/steps-four-five-insertion-agent4.md) and [C++17 certificate](sims/gp_insert_certificate.cpp): all GP(n,4) with n>=9 are Hamilton-connected except n=12; all GP(n,5) n>=12 are Hamilton-connected (odd n) or Hamilton-laceable (even n), with GP(11,5) the known non-Hamiltonian exception. Exact boundary matchings and pumpable column-strip masks give finite representative verification (3,963 and 1,293 oriented tests, zero failures). The larger general conjecture is not settled.

[DDD consequence](../detour-generalized-petersen/README.md): all steps 1..5 have exact parity-classification of maximal DDD sets.
