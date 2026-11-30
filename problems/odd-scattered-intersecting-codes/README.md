# Scattered subspaces and extremal rank-metric intersecting codes

**Source problem.** Borello–Polverino–Zullo, [arXiv:2604.02004v1](https://arxiv.org/html/2604.02004v1), 2 April 2026, Corollary 3.5, Remark 4.4 and Section 6: existence of a nondegenerate rank-metric intersecting [2m-3,3,m-1]_(q^m/q) code for all odd m>=7 is equivalent to existence of a scattered F_q-subspace of F_(q^m)^3 of dimension m+3. Even m>=6 was already solved in the literature.

**Status (2026-11-30): substantial candidate partial solution, independent review and novelty check pending.**
- The binary case q=2 is fully solved for every odd m>=7: finite exact certificates for m=7,9,...,53, then a trace interpolation lemma for m>=54.
- The ternary case q=3 is fully solved for every odd m>=7: 49 exact finite witnesses for m=7,9,...,103, then rank-100 interpolation for m>=104.
- The quaternary case q=4 is fully solved for every odd m>=7: 55 exact base-degree witnesses and divisibility lifting cover every odd degree below 260, and norm-signature interpolation covers all m>=260. [Proof and replay](im-results/quaternary-agent15.md).
- For every fixed q and positive integer s, scattered subspaces of rank m+s exist for every sufficiently large m, with explicit threshold. The new anisotropic norm signature gives rank at least m+(q/(q+1))log_q m-O_q(log log m), superseding the earlier 1/4 and 1/2 coefficients. In particular m+3 exists for every q and m>=3(q^3+q^2+q+1)+5.
- For every prime power q, the rank m+3 exists for every odd m divisible by 3 with m>=15. [Twisted scalar action and third-order Bonferroni proof](im-results/twisted-bonferroni-agent15.md) gives probability >0.036 uniformly for q>=5 (the lower q cases above cover the rest).
- Remaining smaller odd m coprime to 3 and m=9 for q>4 remain open here; the general optimal rank problem is not solved. Do not count as a complete solution of the full source problem.

[Strongest norm-signature theorem](im-results/norm-signatures-agent15.md) · [Exact signature checks](im-results/norm-signature-check.py) · [Earlier interpolation and finite proofs](im-results/trace-interpolation-agent15.md) · [Standalone binary replay](im-results/check_binary.py) (standard Python 3; 24 fields, 35 planes each) · [Standalone ternary replay](im-results/check_ternary.py) ([49 witnesses](im-results/ternary_cert.txt), 130 planes each).
