# Unequal-part linear-forest hypothesis

**Status:** exploratory conjecture, not a theorem. The exact finite searches below are supporting evidence only.

## Proposed strengthening

Let \(G\in\mathcal C_r\) have split partition \(W\sqcup J\) with \(|W|>|J|\). The proved max-flow lemma gives a 2-matching \(F\) in the \(J\)-\(W\) incidence graph with
\[
d_F(j)=2\quad(j\in J),\qquad d_F(w)\leq2\quad(w\in W),
\]
but \(F\) may contain cycles. The proved strict Hall expansion gives
\[
|N_W(S)|\geq|S|+1
\]
for every nonempty \(S\subseteq J\), so Lovász's forest theorem also gives a forest with every \(J\)-vertex of degree exactly two, but without a degree bound on \(W\).

**Conjecture A.** These two properties can always be achieved simultaneously: there is a spanning linear forest \(L\) in the incidence graph (isolated \(W\)-vertices included) with \(d_L(j)=2\) for every \(j\in J\) and \(d_L(w)\leq2\) for every \(w\in W\).

This would reduce the incidence structure to a path cover. It would not by itself prove Hamilton-connectedness for prescribed endpoints; the paths would still have to be joined through the clique, with endpoint constraints handled.

## Exact finite search

The following exhaustive searches enumerated every simple incidence matrix for the listed \((r,|J|,|W|)\), retaining exactly those with:
- every \(j\in J\) of degree at least \(r\);
- every \(w\in W\) of degree at most \(r\);
- no induced \(K_{1,r+1}\) or \(K_{1,r+1}+e\) centred in \(W\).

For these parameter ranges, \(W\) is a maximum clique and the degree condition on \(J\) ensures \(r\)-connectivity. Every retained instance had a linear forest as in Conjecture A.

| \(r\) | \(|J|\) | \(|W|\) | Valid incidence matrices |
|---:|---:|---:|---:|
| 3 | 2 | 4 | 25 |
| 3 | 3 | 4 | 73 |
| 3 | 3 | 5 | 886 |
| 3 | 4 | 5 | 600 |
| 4 | 2 | 5 | 36 |
| 4 | 3 | 5 | 216 |
| 5 | 2 | 6 | 49 |
| 5 | 3 | 6 | 343 |
| 6 | 2 | 7 | 64 |
| 6 | 3 | 7 | 512 |

A separate exhaustive Hamilton-path check found non-Hamilton-connected examples among the small cases \((r,|J|,|W|)=(3,2,4)\) and \((4,3,5)\), but none in the other listed cases. The non-Hamilton-connected examples found in the small exhaustive cases are exactly the one-vertex-surplus construction in Theorem 3.3 of the proof manuscript: \(|J|=r-1\), \(|W|=r+1\), with one clique vertex anticomplete to J. This explains why the exploratory target below requires \(|J|\geq r+1\). The examples suggest the stronger, still unproved target:

**Conjecture B.** Every \(G\in\mathcal C_r\) with \(|W|>|J|\) and \(|J|\geq r+1\) is Hamilton-connected.

Random sampling of 20,000 incidence matrices with every \(J\)-degree fixed at \(r\) found no non-Hamilton-connected examples for \((r,|J|,|W|)=(4,5,6)\) (1,883 class members sampled) or \((5,6,7)\) (4,876 class members sampled). These samples are not exhaustive and do not include all allowed higher \(J\)-degrees.

## Proof route and obstruction

A natural approach is to start with a 2-matching minimizing its number of cycles. If a cycle exists, use the strict Hall expansion and the unused incidence edges at each \(J\)-vertex to seek an alternating exchange to a \(W\)-vertex with unused capacity. The missing step is a rigorous exchange argument showing that one can break a cycle without creating another cycle or violating the degree-two bound. A shortest alternating path may pass through multiple existing components; controlling those component revisits is the main technical obstacle.

Do not promote either conjecture to established results without a complete proof. The finite searches are reproducible only from the investigation code/history; no search script is currently committed.
