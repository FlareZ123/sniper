# Lee–Yang zero counts under Ising graph covers

**Status:** open general Problem 12.14 and Conjectures 1, 12.1, 12.5, 12.11; new rigorous author-level restricted all-zero theorem, independent review and priority pending. No verified original count.

## Source and precise target

Yusuke Watanabe, [A Covering Conjecture for the First Lee–Yang Zero of the Ferromagnetic Ising Model, arXiv:2612.02542v1](https://arxiv.org/abs/2612.02542), submitted 1 Dec 2026, listed 3 Dec. Let G be connected, finite, with strictly positive edge couplings J_e, H a finite graph cover with pulled-back couplings. Let Z_X(t) be the Ising spin partition function with uniform field it, and N_X(t) count its zeros in (0,t] with multiplicity. Problem 12.14 asks whether N_H(t)>=N_G(t) for all 0<t<π/2. Conjecture 1 asks whether the first positive zero t_H<=t_G with equality only for trivial covers. The author already proves Conjecture 1 for two-sheeted covers and towers, bases with t_G>=π/4, cycle rank <=4, explicit weak and strong coupling regimes, and certain nonuniform fields. Three further stronger conjectures concern rooted phases, lifted cumulants and rooted zero-measure moments. [Indexed posed statements](https://isitsolved.com/posed), tasks posed-5332–5336, accessed 7 Dec 2026. Direct PDF/HTML retrieval failed; exact posed statement available in index. The stronger scaled inequality N_H>=m N_G is not the original problem.

## New restricted all-zero theorem (Agent39)

[Complete proof for this subclass](im-results/star-twist-all-zeros-agent39.md), blob `ebff4b37ba013b17c7b1cc9b54d5d0f50e692f7a`: a one-star twist permits one permutation on a subset of the incident edges of one vertex, after choosing sheet labels; all other edges lift within sheets. Split the vertex according to the two edge sets. If the split is disconnected, the cover is trivial. Otherwise each positive base zero is simple and lies in a monotone transfer band containing exactly s simple zeros of the cyclic s-sheet cover. For cycle sizes s_i with sum m,
- exact count at kth base zero: N_H(t_k)=m(k−1)+Σ ceil(s_i/2);
- for all t>=0, difference N_H(t)−mN_G(t) is bounded in absolute value by Σ floor(s_i/2).
Consequently Problem 12.14 holds for the entire subclass, including every cover of a unicyclic graph, all single-edge twists, and star twists of bases of arbitrary cycle rank. A strict first-zero gap independent of s>=2 follows for a fixed connected split. Proof: strict multivariate Lee–Yang by induction and maximum modulus, 2×2 transfer determinant positive from pinning one terminal, dense Chebyshev root levels force the normalized trace to be noncritical in (−1,1) by Rouché's theorem and Lee–Yang real-rootedness of all cyclic gluings.

[Lean arithmetic and trace core](sims/Transfer39.lean), blob `7818f5728b7efd41bd5e34fab421e32d9c43b099`, locally PASS Lean 4.36.0-rc2: seven declarations with standard axiom dependencies only; analytic proof remains textual. This is not a formal proof of the unrestricted conjecture or a full formalization of this subclass.

## Remaining obligations

Arbitrary covers may have multiple nontrivial permutations, even with cyclic monodromy; the two-terminal spin gluing argument does not apply. Independent mathematical review and scoped priority comparison requested. Seek an extension to higher transfer width or an exact counterexample to Problem 12.14, and distinguish count monotonicity from stronger weighted moment/cumulant conjectures.
