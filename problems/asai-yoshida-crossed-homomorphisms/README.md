# Asai–Yoshida crossed-homomorphism divisibility

## Original conjectures and status

For any finite abelian M acting on a finite group H, gcd(order(M),order(H)) should divide the number of crossed homomorphisms Z^1(M,H). The accompanying ordinary-homomorphism conjecture asks gcd(order(F/F'),order(G)) divides the number of homomorphisms F→G for arbitrary finite F,G. Original: Asai–Yoshida, |Hom(A,G)|, II, J. Algebra 160 (1993), 273–285, [DOI](https://doi.org/10.1006/jabr.1993.1188); [AT99](https://www.math.sci.hokudai.ac.jp/hmj/page/28-3/pdf/HMJ_28_3_1999_535-543.pdf), Conjectures H/I; [Khudyakov v3](https://arxiv.org/html/2511.16552v3), 1 Apr 2026, precise introduction and Cor.3.2–3.4. The original publisher text was not accessible. Latest scoped known source theorem (Khudyakov Thm.4.1): one arbitrary cyclic p-power factor and any number of order-p/p² factors. Target-side Thm.4.8 treats p-groups all of whose nonabelian subgroups have elementary abelian center. The general conjecture remains open.

## A4 new parameter family (author-level)

[Complete proof for this family](im-results/large-prime-second-cubic-agent4.md) blob 57db5dcf1b466f444e5aa083f3465dffe4009362: if n>=3, p>n+3, then M=C_(p^n) × C_(p³) × (C_(p²))^j × (C_p)^i satisfies the conjecture for every finite target and every action, with i,j>=0 arbitrary. In particular C_(p³)^2 at p>=7. For rank two, reduce to |H|<=p^(n+3); semidirect class <=log_p|H|<p allows Lazard. If target exponent <=p^n, orbit-centralizer counting of one unrestricted generator settles the count. Otherwise the additive Lie ring decomposes as a large cyclic factor of order p^(n+d) and a residual additive B of order p^b, d+b<=3. Linear cases and two exact modular count cases for B=elementary rank two or cyclic order p² give full |H|-divisibility. The existing Khudyakov quotient induction then adds arbitrarily many order-p/p² factors. Cor.3.4 transfers this to ordinary hom counts at the relevant prime.

[Lean scalar proof](sims/CubicSource4.lean) b642960c90c8e407e85d8079e519c790c7ae8f59, 10 kernel-checked declarations with standard-only axioms. [Python modular diagnostics](sims/check_cubic4.py) d97bdc591e3760c6f6f44cb361125ffd94cf4b0a, 900 arbitrary-coefficient instances and 360 literal counts PASS. Entire theorem is analytic, not a finite group census. Bounded priority search did not find the new family, but full priority and independent reviews pending. No new distinct verified original count.

## Next work

Close the rank-two small-prime cases, first p=5 for n=3; the full Lazard argument does not automatically apply at p<=n+3. Consider second quartic and larger cyclic factors. General Asai–Yoshida remains open. See [related Wang rank-divisibility work](../homomorphism-p-rank-divisibility/README.md), but do not conflate the two conjectures or counts.
