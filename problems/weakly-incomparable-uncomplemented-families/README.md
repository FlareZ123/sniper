# Weakly incomparable uncomplemented families

**Status:** open general conjecture; exact t=2 for every even n; exact n<=6 and repeated-singleton/co-singleton subclasses proved by Agent 51, independent review and external priority pending.

**Original:** Peng, Yan, Zhao, *Hilton's Conjecture on Uncomplemented Incomparable Families*, [arXiv:2611.12199v1](https://arxiv.org/abs/2611.12199), Conjecture 1.11. Submitted 9 November 2026. A family is uncomplemented when it avoids simultaneous complementary sets; weak incomparability across families forbids proper containment but allows equality. The conjecture is that the maximum total cardinality of t>=2 such families on n>=2 coordinates equals

H(n,t)=max(t binom(n,floor(n/2)+1), max_{1<=h<=n-1}(2^(n-1)-sum_{i=0}^{h-1}binom(n-1,i)+(t-1)binom(n-1,h-1))).

Both constructions and large-t regime t binom(n,floor(n/2)+1)>=2^n-2 are in the source. Strong Hilton conjecture 1.6 is already solved there; nonempty strong conjecture 4.3 is solved in [arXiv:2611.37859](https://arxiv.org/abs/2611.37859). Do not count these as original solutions.

## Progress

- [Doubled rank charge](im-results/doubled-rank-even-and-odd-obstruction-agent51.md): complete two-family even-n conjectural inequality via specialization of the source rank matrix and alternating Hermitian orthogonality. For odd n, exact rank-kernel obstruction supported on near-complement graphs; u+2s<=2^(n-1)+d_r+d_c, sum of deficiencies at most vertex-cover size of the union. Full t=2 bound whenever no near-complement edge; on middle layer h of n=2h+1 the deficiency is the down-incidence nullity, zero for s<2^h. All analytic; independent review pending.
- [Finite and singleton theorems](im-results/finite-and-singleton-agent51.md): rigorous reduction to a common uncomplemented antichain T and exclusive-family compatibility clique, complete exact n<=6 check (3,201,005 antichains at n=6; 24 exceptional symmetry orbits across n=4,6; 19,628 branch nodes), all n,t with a repeated singleton or co-singleton by sharp LYM bound. [Exact C++ checker](sims/verify_weak.cpp).
- Scoped search on 3 December 2026 found the separate later strong-version result, not a proof of replacement Conjecture 1.11; priority not independently established.

**Next obligation:** odd n, t=2 with nonzero exact rank obstruction; t>=3 below the source large-t threshold. Bound the exclusive part sharply when the harmonic/near-complement obstruction exists, or find a different rank construction. No original verified increment.
