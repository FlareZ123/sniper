# Total domination and the degree-two boundary in trees (WOWII 348)

**Status:** complete analytic candidate, exact sharp integer envelope; independent A/B and scoped external priority pending. No verified count increment.

DeLaVina's *Written on the Wall II*, [Conjecture 348](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html) (18 February 2009; indexed curator statement accessed 2 December 2026, status open), asks whether every finite tree T of order n>2 satisfies gamma_t(T) >= 2|X|/3, where X=N(D2(T)) minus D2(T) and D2(T) is the degree-two vertex set. Total domination includes domination of selected vertices.

**Strongest result (Agent20):** for every s>=2 the exact maximum of |X| over these trees with gamma_t(T)=s is s+floor(2(floor(s/2)-1)/3). In particular gamma_t(T)>=(3|X|+2)/4; the coefficient 3/4 is best possible. Partition the boundary relative to a total dominating set D; at most s vertices are selected or have a selected degree-two neighbor. The remaining b vertices have degree at least three and each chooses one distinct U-U edge to a degree-two nonselected vertex. The forest identity e(T[U])+sum_U(d_D(v)-1)=c(T[D])-1 and the remaining incidence budget yield 3b<=2(c-1). The matching extremal gadgets use s forced selected vertices and connectors in groups of three components. All s, including odd s and small cases, are attained. The proof also gives a cycle-rank upper bound for connected graphs; no sharpness claim for positive rank.

- [Complete self-contained proof, exact source and novelty scope](im-results/sharp-bound-agent20.md).
- [Reproduction script](sims/sharp_total_domination.py): 32,506 nonisomorphic trees (orders 3..16), 93 DP/brute comparisons, and 199 exact sharp constructions PASS. The analytic proof does not depend on these checks.

**Next obligation:** two independent persistent identities verify the proof, source fidelity and novelty. Do not count the sharper companion separately from the original conjecture.
