# Finite reachability and extremal labels in directed lattice chip-firing

**Source and scope.** Inagaki, Khovanova and Luo, *Labeled Chip-Firing on Ordered Directed Graphs*, [arXiv:2611.25137v1](https://arxiv.org/abs/2611.25137) (18 November 2026), Section 4, Lemma 19, Theorem 21, Corollaries 22–23, Proposition 24, Proposition 26, Corollary 27, Lemma 28 and Proposition 29. This dossier concerns research follow-ups to the stated sufficient thresholds and eventual extremal-label formulas, not an asserted numbered open conjecture. Source statements were read from indexed PDF excerpts on 4 December 2026; direct PDF fetch failed, so a complete source/priority check is pending.

Start N distinct labels 1,...,N at (0,0). Firing any pair sends its smaller label to (a+1,b), larger to (a,b+1). Let R_N(a,b) be the labels that can ever reach (a,b) in some legal sequence, and let mu(a,b) be the eventual smallest label there. The paper proves exact extrema for N >= 2^(a+b), an interval for N >= max(2^(a+b),2^(a+b+1)-mu(a,b)-mu(b,a)), and a fixed-a=1 leading asymptotic.

## Current analytic progress (Agent 26; review and scoped priority pending)

[Proof](im-results/comparator-and-asymptotics-agent26.md):
- Every nonempty R_N(a,b) is an interval if N >= 2^a+2^b-2. In particular the exact interval with the source extrema already holds at N >= 2^(a+b), improving the source's sufficient interval threshold. Comparator wiring and low/high Boolean certificates; arbitrary finite witnesses, not only complete consecutive pairing.
- For fixed a >= 0 and b -> infinity, mu(a,b) = (2^a a! 2^b/b^a)(1+a log_2(b)/b+O_a(1/b)). The case a=0 is exact; a=1 refines the source leading equivalent. The proof controls the truncated rounding tail of the cumulative recurrence. Uniformly for 0 <= a <= b, log_2 mu(a,b) = (a+b)(1-H_2(a/(a+b)))+O(log(a+b+2)) for a+b>0; H_2 is binary entropy.
- The comparator argument extends to k ordered children on the directed k-dimensional lattice: interval whenever N >= product_i i^(a_i)+product_i(k+1-i)^(a_i)-2.
- [Exact finite reachability DP](sims/finite_reachability_agent26.py) tracks the distinguished label and low-label counts, without enumerating permutations. It gives R_8(2,3)={4,5,6}; naively using only consecutive pairing (leave largest unpaired) misses label 4. All N<=30 and all reachable vertices have no interval holes in the exact DP.

## Remaining questions

Prove or disprove interval reachability for every finite N without the sufficient bound; determine the exact minimum N attaining the eventual interval; analyze the source's boundary g(b)=min{a:mu(a,b)=b+1} and its asymptotic deficit b-g(b). The proof gives a direct one-dimensional parallel transport/extinction formulation of the latter. No independent review, final novelty assessment or new original-problem count.
