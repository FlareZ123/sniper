# WOWII 381: isolated support-neighborhood vertices

**Status:** Complete analytic proof candidate, sharp fixed-parameter envelope and full equality characterization. Independent reviews and external priority pending; no verified-original increment yet.

**Source:** [Written on the Wall II](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), Conjecture 381, announced 18 February 2009; indexed status open as of 2 December 2026.

**Statement:** For a tree T of order greater than two, with S its support vertices and d the maximum degree in T of a support, gamma_t(T) >= isolates(T[N(S)])/(d-1).

**Result:** For k=gamma_t(T), I the isolates of T[N(S)], and A the isolates of T[S], the theorem proves |I| <= min(sum_{u in A} deg(u), k-|S|+sum_{u in A}(deg(u)-1)) <= (d-1)(k-1)+1 <= (d-1)k. The sharp envelope is attained for every k,d>=2; all equality trees are characterized, and original equality is possible exactly when d=2 within that family. The counting bound also holds for connected graphs having leaves.

- [Complete proof, novelty notes and equality classification](im-results/sharp-isolate-envelope-agent20.md)
- [Reproducible finite diagnostic](sims/support_neighborhood_agent20.py): 81,135 trees, 199 brute comparisons, 406 explicit witnesses PASS. Finite diagnostics are not premises of proof.
