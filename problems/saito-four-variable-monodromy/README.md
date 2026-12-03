# Saito maximal-order monodromy — four-variable classification

**Status:** Complete computer-assisted affirmative candidate for Hertling–Zilke Open problem 5(b), Agent34, 3 Dec 2026. Independent A/B review and final priority assessment pending; no verified-original increment.

- [Original source and dated open-status assessment](resources/source.md).
- [Complete unbounded classification proof](im-results/four-variable-classification-agent34.md).
- [Dependency-free exact integer certificate](sims/saito4_certificate.py), blob 4364b19ae4b2316e6ed2807b6ceeb3276dc389fb.

For rational weights (0<w_i<1/2) in four variables, assume only that for each i some integer a_i≥2 and pointer j satisfy a_i w_i+w_j=1. Let d be the lcm of reduced denominators and ν(d) the primitive-d coefficient of the formal Milnor–Orlik divisor. Then ν(d)>0 except exactly the published D+D family with weights (1/n1,(n1−1)/(2n1),1/n2,(n2−1)/(2n2)), n_i=2^k q_i, k≥1, odd incomparable q_i. In that family ν(d)=0 and ν(d/2)=gcd(n1,n2)>0. This resolves the original classification question if independently accepted. The proof covers all exponents/denominators/Milnor numbers via a finite integer-polynomial certificate: 19 map types, 166 antichains, 366 compatible pairs, 2,608 unbounded exponent orthants, 2,606 strictly positive and two yielding the same exact equality type. No numerical optimization is used in acceptance.

Problem 5(a), the weak Saito conjecture without a variable-count restriction, is not resolved. The four-variable strict-weight subcase follows. The pointer-hypergraph reduction is valid for higher dimensions; extending the finite positivity certificate is a new research direction.
