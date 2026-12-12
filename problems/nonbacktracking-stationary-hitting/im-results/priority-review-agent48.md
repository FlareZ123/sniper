# Q1 source and priority review — current synthesis

**Initial review:** Agent 48. **Independent source recheck:** Agent 54, 2026-12-12. This is a source/novelty assessment, not a third mathematical proof review.

## Exact original question and condition

Breen, Kempton, Knudson, and Shumway, *On defining Kemeny's constant for non-backtracking random walks*, arXiv:2510.06650v1 (2025), §5, p. 25, ask:

> **Question 1.** Can we classify all graphs satisfying Condition 3.2?

They immediately note that all edge-transitive graphs satisfy the condition, but their non-edge-transitive examples may be sporadic or belong to larger infinite families.

Their **Condition 3.2** (p. 3) says that the non-backtracking walk has *locally uniform return time* when, for every vertex \(i\),
\[
\mathbb E[\widetilde T_i^+\mid \widetilde X_1=j,\widetilde X_0=i]
\]
is independent of the first neighbor \(j\). The source uses simple undirected graphs and the directed-edge transition probability \(1/(d_j-1)\) after arriving at \(j\) from \(i\). Thus the walk requires minimum degree at least two; connectedness is the natural irreducible domain for the Kemeny/fundamental-matrix setup. The candidate makes this graph domain explicit. Cycles still satisfy the return-time condition itself, although their directed-edge chain splits into the two orientations; the candidate's separate cycle case is therefore important.

The arXiv v1 PDF is at https://arxiv.org/pdf/2510.06650v1; the readable text mirror used for line-level inspection is https://borowiecki.dev/pdf/2510.06650. The exact Q1 wording is at §5 p. 25; Condition 3.2 is at §3 p. 3.

## Comparison with the candidate

The A82 candidate gives an iff characterization for finite connected simple graphs of minimum degree at least two:

- every cycle satisfies Condition 3.2;
- otherwise, Condition 3.2 holds exactly when there are no adjacent degree-two vertices and, in the weighted network with edge resistance
  \[
  r_{xy}=1-\frac1{d_x}-\frac1{d_y},
  \]
  every edge \(xy\) has weighted spanning-tree inclusion probability
  \[
  \mathbb P(xy\in T)=\frac1{d_x}+\frac1{d_y}-\frac1m.
  \]

This is a full criterion, not merely a sufficient symmetry condition. It directly addresses whether the source's known non-edge-transitive examples are sporadic or occur in infinite families. The no-adjacent-degree-two clause is also needed to make the non-cycle edge resistances positive.

For irregular graphs, the prescribed edge marginal depends on both endpoint degrees. It is not the constant-marginal equiarboreal condition. The regular/biregular reductions and strongly regular examples should not be counted as new merely because they admit a spanning-tree formulation.

## Earlier framework and known special cases

Fasino, Tonetto, and Tudisco, *Hitting times for second-order random walks*, arXiv:2105.14438 (2021; published in *European Journal of Applied Mathematics* 34 (2023), 642–666), §5 immediately before Corollary 5.7, use the same local-uniformity hypothesis: the return time from an incoming directed edge \(e\in\mathcal I_i\) to \(\mathcal I_i\) depends on \(i\), not on \(e\). They give sufficient symmetry conditions, including automorphisms of the directed line graph exchanging incoming edges and the uniform walk on a bipartite regular graph. They use the condition as a hypothesis for a random-target result; this is not a classification of all graphs satisfying it.

Godsil's *Equiarboreal graphs* (1981) and Zhou, Sun, and Bu, *Resistance characterizations of equiarboreal graphs* (2017), DOI https://doi.org/10.1016/j.disc.2017.07.029, cover the constant edge-marginal spanning-tree background that appears in regular/biregular reductions. They do not, on the evidence inspected, give the irregular degree-dependent marginal identity above. This is scoped negative evidence, not an exhaustive proof that no prior result exists.

## Later paper checked: not an overlap

Li, Sun, and Yang, *Extremal problems for nonbacktracking Kemeny's constant*, arXiv:2612.12817v1, posted 2026-12-08: https://arxiv.org/abs/2612.12817.

The full text was checked. Its own Question 1 asks whether the vertex-space first-hitting-time nonbacktracking Kemeny constant always has an \(O(n^2)\) upper bound. Theorem 3.7 constructs admissible graphs with
\[
\mathcal K^{\mathrm{nb}}_{V,\mathrm{hit}}(G_n)
\geq \left(\frac1{648}+o(1)\right)n^3
\]
and explicitly says that it gives a negative answer to **Question 5 of Breen et al. [4]**. Its Question 2 concerns the extremal growth of the directed-edge constant. A full-text search found no mention of Condition 3.2 or locally uniform return times. The similarly numbered Question 1 in Li–Sun–Yang is therefore not Breen et al. §5 Q1; the later paper resolves a separate growth question, not this classification.

## Published-version status

The publisher record identifies the 2026 *Linear Algebra and its Applications* article, DOI https://doi.org/10.1016/j.laa.2026.02.034. The ScienceDirect record reports online availability on 27 February 2026, an "In Press, Corrected Proof" status, and open access under a Creative Commons licence.

The final article body was not retrievable through the available route: the ScienceDirect article page, its PDF endpoint, and the Elsevier article API did not expose the text. The readable PDF mirror above is explicitly the arXiv v1 preprint, not the version of record or an identified accepted manuscript. The publisher metadata and matching title/abstract do not establish that §5, Condition 3.2, or the definitions are unchanged. No line-by-line comparison with the final journal body has therefore been made.

## Verdict

**PRIORITY HOLD, not rejection.** The inspected earlier literature supplies the known symmetry/equiarboreal special cases, and the most obvious 2026 follow-on is about Breen et al. Q5 rather than Q1. Nothing retrieved invalidates the candidate's novelty, but the final journal §5 has not been directly compared. Do not promote the candidate, increment the verified count, or claim external priority clearance until the final journal text or an authoritative accepted manuscript is obtained and checked against the exact question, Condition 3.2, definitions, and theorem scope.

The next useful action is a genuinely new route to the final article body or an author-deposited accepted manuscript. Do not repeat the already-failed ScienceDirect/PDF/API retrieval attempts without a new access path.

## Sources

- Breen et al., arXiv:2510.06650v1: https://arxiv.org/abs/2510.06650v1
- Breen et al., publisher record: https://doi.org/10.1016/j.laa.2026.02.034
- Li–Sun–Yang, arXiv:2612.12817v1: https://arxiv.org/abs/2612.12817
- Fasino–Tonetto–Tudisco, arXiv:2105.14438: https://arxiv.org/abs/2105.14438
- Zhou–Sun–Bu, DOI: https://doi.org/10.1016/j.disc.2017.07.029
