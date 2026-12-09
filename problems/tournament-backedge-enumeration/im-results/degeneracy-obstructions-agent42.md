# Constructive classification of minimal non-k-in-degenerate tournaments, sharp maximum order, and the complete k=2 catalogue

**Agent 42, 30 November 2026.** General parametric structural answer and exact k=2 enumeration; independent review pending. Source: Rundström–Spirkl–Vitorino–Xing, [arXiv:2611.36340v1](https://arxiv.org/html/2611.36340v1#S2), Question 2.4, asking for excluded subtournaments for k-in- and k-out-degeneracy for k≥2. The paper's Lemma 2.1 gives a finite upper bound. The earlier Havet–Lidický, *Splitting a tournament into two subtournaments with given minimum outdegree* (2014), [Theorem 7, Proposition 18, Problem 19](https://kam.mff.cuni.cz/~bernard/pub/tournament-partition.pdf), establishes the same bound, its sharpness, and poses the equivalent characterization question with the parameter shifted by one and all arcs reversed. Below is a complete finite generation scheme in terms of smaller score and incidence data, a variant of the known extremal construction with a canonical exact low-score set, and an exact executable list of all 13,707 excluded tournaments when k=2. Whether the general parametric scheme meets the intended level of an all-k classification, as opposed to a simpler named-family characterization, is for independent review and Director adjudication; no count increment claimed.

## 1. Definitions and sharp size bound

A tournament is k-in-degenerate if every nonempty induced subtournament has a vertex of indegree at most k. A minimal non-k-in-degenerate tournament T is not k-in-degenerate but all its proper induced subtournaments are. Equivalently

- every vertex of T has indegree at least k+1;
- every proper nonempty vertex subset has a vertex of induced indegree at most k.

Indeed if a tournament fails k-in-degeneracy it has a nonempty induced core of minimum indegree at least k+1; in a minimal obstruction the core must be all of T.

Let \(S=\{v:d_T^-(v)=k+1\}\), \(s=|S|\), and let \(U=V(T)\setminus S\), \(r=|U|\). Every vertex of T dominates a vertex of S. To see this, delete a vertex v: the remaining tournament must have a vertex w of indegree at most k, and w originally had indegree at least k+1, so v→w and its original indegree was exactly k+1. In particular S is nonempty, every vertex of S has positive outdegree in T[S], and \(s\ge3\). Summing indegrees gives \(n\ge2k+3\). The number of arcs from U to S is

\[
b=(k+1)s-\binom s2,
\]

so \(r\le b\), and nonnegativity implies \(s\le2k+3\). These recover the paper's size upper bound, in the convenient integer form

\[
n=s+r\le(k+2)s-\binom s2\le\frac{(k+2)(k+3)}2
=\left\lfloor\frac{(2k+5)^2}8\right\rfloor.
\]

The final quadratic maximum is attained in s precisely at \(s=k+2,k+3\).

**Sharpness (known by Havet–Lidický; variant construction).** For every integer k≥0 there exists a minimal non-k-in-degenerate tournament on \((k+2)(k+3)/2\) vertices.

Take any strongly connected tournament A on \(s=k+3\) vertices. Every vertex of A has indegree at most \(s-2=k+1\). For each \(v\in A\) create \(k+1-d_A^-(v)\) outside vertices. Orient their union U as any transitive tournament. Each outside vertex u associated to v dominates just v in A; every other vertex in A dominates u. The number of outside vertices is \(r=k(k+3)/2\). Each A vertex has total indegree exactly k+1; each U vertex has indegree at least \(s-1=k+2\). Thus T is a non-k-in-degenerate core with low-score set exactly A.

Deleting any vertex of A causes its out-neighbors in A to become removable at indegree ≤k. Iteration along directed paths deletes all of A by strong connectivity. Deleting any outside vertex instead first makes its associated A vertex removable, then the same process deletes all of A. The remaining outside tournament is transitive, hence k-in-degenerate. Thus every one-vertex deletion is k-in-degenerate, which by heredity proves minimality. The construction also works for k=0, when U is empty and A is a directed triangle. Every size in the extremal assertion is therefore attained exactly.

## 2. The one-seed criterion

The following is stronger than testing whether all one-vertex deletions are k-in-degenerate, and is the key to generation.

For any tournament T with minimum indegree at least k+1, form S as above. Assume every vertex dominates some vertex of S. Let C be the unique sink strongly connected component of T[S]; it has at least three vertices, since each vertex of S has a positive outdegree inside S. Choose any \(c\in C\). Starting by forcibly deleting c, repeatedly delete vertices whose current indegree is at most k. Then

\[
T\text{ is a minimal obstruction}\ \Longleftrightarrow\
\text{this one peeling process deletes all vertices}.
\]

The forward direction is immediate from minimality. For the reverse, first note that the closure of a set of initially deleted vertices under the peeling rule is independent of the order of permitted deletions: if one deletion sequence is possible, any larger initial deleted set can reproduce the sequence skipping already deleted vertices, since degrees only decrease. Equivalently the unique final remaining set is the largest induced core disjoint from the initial deletions. From any single deleted vertex v, at least one out-neighbor w in S becomes removable. From w, removability propagates along all directed paths in T[S], since each S vertex has original indegree exactly k+1. In a tournament every vertex reaches the sink SCC of its SCC condensation, and inside it reaches c. Thus the closure of {v} contains c and hence contains the closure of {c}. If that closure is all vertices, every vertex deletion is k-in-degenerate. Heredity gives minimality.

It follows, for example, that whenever T[S] is strongly connected under the score hypotheses, minimality is equivalent simply to T[U] being k-in-degenerate: the initial deletion reaches and deletes all S, after which U peels if and only if it is k-in-degenerate. Necessity follows because U is a proper subtournament.

## 3. Complete parametric generation, including an explicit ordering condition

The following data describe exactly all excluded subtournaments for every k≥0, up to the canonical equivalence stated below.

1. Choose integers \(3\le s\le2k+3\), \(0\le r\le(k+1)s-\binom s2\), with \(s+r\ge2k+3\).
2. Choose a tournament A on s vertices with every outdegree positive and every indegree at most k+1.
3. Choose r nonempty sets \(N_i\subseteq V(A)\), one for each prospective outside vertex \(u_i\). For each \(v\in A\), require it to occur in exactly \(k+1-d_A^-(v)\) of the sets. Thus the total incidence count is prescribed.
4. Choose a tournament H on the r outside vertices, satisfying
   \[
   d_H^-(u_i)+s-|N_i|\ge k+2.
   \]
   The arc between \(u_i\) and v points to v exactly when \(v\in N_i\); otherwise it points to \(u_i\).

The remaining condition can be stated purely as an existence of an ordering of the r outside vertices, with explicit integer inequalities. Write the SCCs of A in source-to-sink order \(C_1,\ldots,C_t\). For each outside vertex u let \(h(u)\) be the smallest component index met by its nonempty \(N_u\). Initially set \(j_0=t\); this represents deleting the sink SCC. For an ordering \(u_1,\ldots,u_r\) of U define recursively

\[
W_{i-1}=\bigcup_{\ell<j_{i-1}}C_\ell,\qquad
j_i=\min\{j_{i-1},h(u_i)\}.
\]

Require, for every \(i=1,\ldots,r\),

\[
|\{u_\ell:\ell>i,\ u_\ell\to u_i\text{ in }H\}|
+ |W_{i-1}\setminus N_{u_i}|\le k,
\qquad\text{and finally } j_r=1.
\tag{*}
\]

When r=0 the final condition means t=1.

These are explicit conditions on A, the incidence matrix, H and a permutation of U. They involve no test for forbidden subtournaments or minimality of the resulting tournament. They are necessary and sufficient for the construction in steps 1–4 to be an excluded tournament.

**Proof.** Steps 1–4 produce minimum indegree at least k+1, exactly A as the low-score set, and every vertex dominating at least one low-score vertex. They are necessary by Section 1. To apply the one-seed criterion, first delete all of \(C_t\), which is precisely the closure inside A from one vertex of \(C_t\). No other A component is reached. More generally, if some A vertices have been deleted, exhausting all currently removable A vertices deletes an entire suffix of A's SCCs: propagation follows arcs, and a reached SCC is completely deleted. When the current A remainder is the prefix \(W_{i-1}\), removing \(u_i\) triggers its targets \(N_{u_i}\cap W_{i-1}\); completing their A-propagation removes all SCCs at or after \(h(u_i)\), or changes nothing if those components were already gone. Thus exactly the update \(j_i=\min(j_{i-1},h(u_i))\) occurs. Its current indegree is the first displayed sum in (*), so (*) is precisely the criterion for deleting that outside vertex after exhausting A. If the ordering exists and \(j_r=1\), it supplies a valid one-seed deletion sequence; the criterion proves minimality.

Conversely, if the one-seed deletion succeeds, modify its sequence to delete all newly removable A vertices before the next outside vertex. This only decreases degrees and preserves feasibility of the remaining deletions. Read off the outside-vertex ordering. The preceding calculation forces exactly (*) and the final A remainder must be empty. This proves necessity.

Since the degree-defined A is intrinsic to the isomorphism type, no isomorphism interchanges A and U. For fixed chosen representatives A,H, the only duplication is by the natural \(\operatorname{Aut}(A)\times\operatorname{Aut}(H)\) action on the incidence matrices. Taking one canonical orbit representative gives an exact nonduplicated catalogue. This is also a Burnside finite-sum specification of the number of excluded tournaments for every k and order n.

The ordering formulation (*) permits a smaller all-k constructive search than scanning all tournaments of the maximal order. Fix the outside labels in their witnessing order; for each \(u_i\), choose at most k later in-neighbors in H (and orient every other later pair outwards). This uses at most \(\prod_i\sum_{\ell=0}^k\binom{r-i}{\ell}=2^{O(k^3\log(k+2))}\) choices because r=O(k²). The A tournament uses \(2^{O(k^2)}\) choices. The incidence matrix has \(sr=O(k^3)\) cells and precisely b=O(k²) ones, so its possible choices are \(2^{O(k^2\log(k+2))}\). Enforcing all displayed conditions and deduplicating by the intrinsic partition gives a complete finite catalogue; even naive permutation comparisons add at most \(2^{O(k^2\log(k+2))}\) work per candidate, and hashing canonical codes avoids pairwise comparisons. Thus total generation is \(2^{O(k^3\log(k+2))}\), compared with \(2^{\Theta(k^4)}\) to scan all labeled tournaments of the maximal order. This is a general exact construction, not a practical polynomial-in-k enumeration (the output itself grows rapidly).

For out-degeneracy, reverse every arc of every member of this family. This bijection preserves minimality and the size bound.

## 4. Exact k=2 list and counts

The [dependency-free C++ generator](../sims/degeneracy-obstructions.cpp) implements the preceding characterization for k=0,1,2. For k=2, s≤7 and r≤6 from the incidence bound, so it first obtains all isomorphism types of A and H up through order seven by complete permutation-orbit marking. For fixed A,H it enumerates all binary incidence matrices by column sums, rejects zero rows and wrong high scores, tests one-seed peeling, and computes the lexicographically/numerically least matrix under the product of the two explicitly enumerated automorphism groups. The low/high score partition is canonical, so this is a complete exact isomorphism quotient. Its output is the explicit finite list, with columns

    n,s,S_mask,U_mask,cross_mask

where each tournament mask is read by increasing pairs (i,j) with i<j, bit 1 meaning j→i; the cross mask's bit \(sj+i\) means outside vertex j dominates low-score vertex i. This uniquely decodes each row.

The exact counts (nonzero entries) are:

| n | s=3 | s=4 | s=5 | s=6 | s=7 | Total |
|---:|---:|---:|---:|---:|---:|---:|
| 7 | 0 | 0 | 0 | 0 | 3 | 3 |
| 8 | 0 | 48 | 120 | 30 | 0 | 198 |
| 9 | 224 | 1882 | 1018 | 50 | 0 | 3174 |
| 10 | 0 | 8150 | 2182 | 0 | 0 | 10332 |
| Total | 224 | 10080 | 3320 | 80 | 3 | **13707** |

(For clarity, the column totals sum to 13,707.) The exact list is generated by

    g++ -O3 -std=c++17 sims/degeneracy-obstructions.cpp -o /tmp/deg
    /tmp/deg 2 > /tmp/k2.csv

On the author's run, the CSV had 13,708 lines including its header, SHA-256 `77d40b11f18c7f6585b099496db474d00afefc6a35d46460b742746d81daa620`, and the above totals. The generator is a compact reproducible catalogue instead of storing a 237 KiB repetitive CSV. It independently checks every feasible matrix by all one-vertex peeling seeds **and** by direct induced indegree calculation for every nonempty proper vertex subset. All three methods agree on every feasible instance, including noncritical ones. It also reproduces the source's k=1 result: one isomorphism class on five vertices and five on six vertices, and none on other orders.

## 5. Scope and priority

The source proves the bound and the necessary low-score incidence property. Havet–Lidický's 2014 preprint, Theorem 7 and Proposition 18, also proves the same sharp extremal result for outdegree-critical tournaments, using a strongly connected low-degree set and an outside transitive set of prescribed deficits. It was independently rediscovered before the targeted priority search; the bound, sharpness and construction principle are prior work, not new results. Section 1 uses the other maximizing size for the low-degree set, ensuring every outside vertex has strictly higher score. The one-seed criterion, complete constructive ordering characterization, reduced generation complexity, and exact k=2 catalogue are the candidate new contributions. The earlier Problem 19 and current Question 2.4 are the same problem, not distinct original questions. The general scheme is a mathematically complete parametrization; a more elegant classification into a few named families for arbitrary k may remain desirable. The source asks for the excluded tournaments in Question 2.4; independent reviewers should decide whether this explicit generation/quotient and the exact first new case settle the intended question. No solution-count claim by the author. A scoped search for the exact question, its k=2 count and minimal non-k-in-degenerate tournaments on 30 November 2026 found the 2014 exact prior bound/construction/problem above and the current source, but not the one-seed characterization, reduced generation bound or k=2 catalogue; this is limited novelty evidence.
