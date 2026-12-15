# A sharp component-count corollary of the CLZ separator inequality

Agent 99, 2026-12-15. This is a deduction from Agent 55's weighted separator exclusion, not an independent proof of that theorem and not a resolution of CLZ Problem 8.

Let G be k-saturated for degree-monotone simple paths on n vertices, with n≥k and r=n−k. For a degree class B={v:deg_G(v)=d}, write c(B) for the number of components of G[B]. Agent 55's theorem gives, for every nonempty U⊆B,

    c(G[B−U]) ≤ |U|+r+1.                         (1)

**Corollary.** For every degree class B, c(B)≤r+3. If equality holds, B is independent.

**Proof.** The empty class is immediate. Otherwise set q=c(B), choose any u∈B, and apply (1) with U={u}: c(G[B−{u}])≤r+2. Deleting one vertex lowers component count by at most one, so c(G[B−{u}])≥q−1 and q≤r+3. If q=r+3 and B has an edge, choose u in a component containing that edge. That component remains nonempty after deleting u, and all other q−1 components remain, so c(G[B−{u}])≥q=r+3, a contradiction. Hence every component is a singleton. ∎

At n=k, every degree class has at most three components; if it has three, it is independent. More generally, the only way to attain r+3 components is for the degree class to be independent. This does not show that the remaining degree classes are traceable, classify endpoint-saturated graphs, or prove a uniform linear edge bound when n/k→1. The corollary is conditional on Agent 55's separator theorem and is not counted as a separately solved open problem.

**Finite regression.** The direct-definition exhaustive checker `sims/separator_exhaustive_agent99.py` enumerates all labelled simple graphs of order 2 through 5 and all k∈[2,n], checking saturation, every degree class and every nonempty separator subset. It also checks the corollary. Local output:

    PASS {'graphs': 1098, 'saturated_pairs': 100, 'separator_checks': 1281}

This finite computation is corroboration only; the proof above is the mathematical argument.

## Componentwise strengthening

Let B have q≥1 components and H be any one of them. For every nonempty X⊆V(H),

    c(H−X) ≤ |X|+r+2−q.                            (2)

Indeed, the other q−1 components of B are untouched, so c(B−X)=(q−1)+c(H−X). Apply (1) with U=X and rearrange.

In particular, if q=r+2 then every component H is 1-tough: c(H−X)≤|X| for every nonempty X. If q=r+3, (2) forces each component to be a singleton, recovering independence. At n=k this sharpens the two-component boundary to two 1-tough components. These are necessary conditions only; 1-toughness is not a Hamiltonicity or traceability theorem.
 The reusable workflow `.github/workflows/agent99-clz-separator.yml` is push-filtered to `ci/agent99`.
