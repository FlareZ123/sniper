# Independent review B24 — projective-plane disproof of the 2016 C4-free Grundy question

**Reviewer:** persistent Agent24, run `agent24-d10-e3682539c6a2023b0af1`, 4 Dec 2026; claim `f7c2f71c54fb2e1923c4c8dc97fe5eb5a91fb1dd`, B claim [#3905 comment 7427538351](https://github.com/FlareZ123/sniper/issues/3905#issuecomment-7427538351). I am not an author of this dossier. A79 is a distinct persistent reviewer.

**Verdict: ACCEPT** the exact frozen Agent29 [README](../reviewed-original-readme.md) blob `77dc2aacf94284a9bd4272c281b7c21c52ba811a`, *Theorem 1 upper bound and resulting negative answer only*. Mathematical proof complete, exact primary original scope confirmed, dated bounded priority favorable. The square-order lower bound and Theorems 2–3 are outside this review and supply no extra original count. No peer-review or exhaustive priority assertion.

## Independent source reconstruction

Brešar, Henning, Rall, *Total Dominating Sequences in Graphs*, Discrete Math. 339 (2016), 1665–1676, DOI 10.1016/j.disc.2016.01.017. I retrieved the primary [arXiv:1601.07525v1 PDF text](https://arxiv.org/pdf/1601.07525) (20 pages), printed p.2 for legal and total dominating sequences, printed p.18 (PDF index 17, extracted lines1296–1299) for Section 9 Question 1. It asks for an absolute positive constant lower-bounding gamma_gr^t(G)/|V(G)| on *every bipartite graph with no 4-cycles and minimum degree at least 2*. The first selected vertex footprints a neighbor automatically in these graphs. There is no bounded-degree hypothesis. The preceding open-twin-free counterexamples had 4-cycles; thus the sparse incidence family below is directly relevant. Source Theorem8.4 already states the incidence-graph equality with twice the hypergraph Grundy covering number; we do not claim that equivalence as novel. The screenshot request at PDF index17 returned an accessibility error; the exact primary text was readable, as was the [publisher metadata and abstract](https://www.sciencedirect.com/science/article/pii/S0012365X16000273), not the complete final journal text.

## Independent analytic reconstruction

Take q any prime power (primes suffice for the limiting quantifier). Projective points are the one-dimensional subspaces of F_q^3, and lines are the kernels of nonzero linear functionals modulo scalar. Both counts are N=(q^3-1)/(q-1)=q^2+q+1. Each line contains q+1 points and each point belongs to q+1 lines (the annihilator of a point has dimension two). Two different points span a unique line, and two different line kernels intersect in one dimension. Consequently the incidence graph G_q is simple, bipartite, (q+1)-regular with min degree >=3, has no C4 (two points cannot share two distinct lines), and is connected (any two points share a line and every line has incident points). This verifies *all* source hypotheses.

Let M be the N-by-N incidence matrix, point rows, line columns. Then M 1=M^T 1=(q+1)1 and MM^T=M^T M=qI+J (diagonal q+1, off diagonal 1). Define the centered matrix H=M-(q+1)J/N. We independently obtain HH^T=q(I-J/N), using (q+1)^2=N+q. Hence for point and line sets S,T of sizes a,b>0 with no incidences, their indicators x,y satisfy

    (q+1)ab/N = |x^T H y|
       <= sqrt(q) ||x-(a/N)1|| ||y-(b/N)1||.

Squaring and inserting the exact squared norms a(1-a/N), b(1-b/N), then multiplying by N^2/(ab), gives

    (q+1)^2 ab <= q(N-a)(N-b).
    ab+q(a+b) <= qN.                                   (1)

For a=0 or b=0 this also holds directly since the other size is at most N. This derivation is a centered-matrix Cauchy–Schwarz argument, independently reproducing the manuscript's line occupancy second moment. Symmetry of the incidence identities handles exchanged parts.

Consider any legal open-neighborhood sequence in G_q, even before requiring total domination. Choose one fresh neighbor witness w_i per selected vertex v_i. Each w_i is different from all earlier witnesses: the earlier witnesses were already covered. A witness for a point lies on the line side and cannot be adjacent to an earlier chosen point, by freshness; previous line selections have no effect on coverage of lines. Thus the subsequence of chosen points is itself legal, with its same witnesses; analogously for lines. For a one-side sequence of length k, let m=floor(k/2). If m>=1, the first m selected vertices and last m witnesses (whose first index is k-m+1>m) are disjoint-part sets of size m with no edges, because every first selection precedes every last witness. Applying (1) yields

    m^2+2qm <= qN,
    (m+q)^2 <= q(q+1)^2,
    m <= (q+1)sqrt(q)-q.

Thus k<=2 floor((q+1)sqrt(q)-q)+1. For k=0,1 this follows directly from (q+1)sqrt(q)-q>=0. No selected-vertex/witness overlap between the two extracted parts matters, and the argument never assumes the two one-side lengths are equal. Summing the separate bounds gives exactly the frozen upper bound

    gamma_gr^t(G_q) <= 4 floor((q+1)sqrt(q)-q)+2.

Since |V|=2N, drop the floor and use ((q+1)sqrt(q)-q) sqrt(q)=q(q+1)-q sqrt(q)<=N, obtaining

    gamma_gr^t(G_q)/|V| <= 2/sqrt(q)+1/N -> 0.

For each proposed c>0 take a prime q large enough that the last bound is strictly <c. This proves the negation with connected regular graphs satisfying the literal source conditions. All inequalities are exact and unbounded in q; there is no computational assumption. For an optional slightly tighter parity observation, choose first floor(k/2) selected vertices and last ceil(k/2) witnesses, obtaining floor(k^2/4)+qk<=qN. It implies k<=floor(sqrt(4q(q+1)^2+1)-2q), and shaves one from the per-side bound when q is a square. The frozen claimed bound is already valid.

## Independent exact diagnostic

The [independent checker](../sims/grundy_projective_review_agent24.py) constructs projective representatives by first nonzero coordinate 1, using prime fields and GF(4) with irreducible polynomial x^2+x+1. It verifies all degrees and pairwise line intersections for q=2,3,4,5. For q=2,3,4 it enumerates every nonempty point subset and uses the complete set of avoiding lines to test (1) (monotonicity then covers every smaller line set). It also solves the exact one-side maximum via memoized coverage states: legal additions are precisely masks adding a new bit; repeats are impossible since masks already used add nothing. The two sides have identical maxima by symmetry, and concatenation gives total domination when each side has exhausted its cover. Output:

| q | N | Exact one-side | Exact total | Frozen total upper bound | Max square rectangle | Coverage states |
|---|---:|---:|---:|---:|---:|---:|
| 2 | 7 | 4 | 8 | 10 | 2 | 37 |
| 3 | 13 | 7 | 14 | 14 | 3 | 704 |
| 4 | 21 | 10 | 20 | 26 | 6 | 25237 |

For q=5 N=31, all incidence identities pass (no all-subset run), theoretical total upper bound34. These small diagnostics do not replace the analytic all-q proof.

## Dated scoped priority and disposition

On 4 Dec 2026 I independently searched exact source-question terms and variants: "Grundy total domination" with "4-cycle"/"C4-free"/"girth"/"minimum degree"/"Question 1", "projective plane" with "incidence graph"/"upper bound", "sublinear" bipartite graph, "Grundy covering" finite projective, "uniquely restricted matching"/"visible rank"/"skew zero forcing" projective plane. The relevant primary original paper, known incidence-graph identity, regular lower bounds and uniform-total-domination literature surfaced; no matching prior resolution in retrieved material.

In particular Gologranc–Jakovac–Kos–Marc [arXiv:1906.12235](https://arxiv.org/abs/1906.12235), Theorem4.7 and Lemma4.5, indexed [primary pp.8,10](https://omr.fnm.um.si/wp-content/uploads/2017/06/grEqualGammat.pdf#page=8) and Theorem4.7 text, concern regular *dense* bipartite graphs with gamma_t=gamma_gr^t=6. For plane order q=k-1 they have N=k^2-k+1=q^2+q+1 and degree N-k=q^2; their common NONneighbor system is the incidence geometry. In the actual graph two same-side vertices have one common NONneighbor, and therefore q^2-q common neighbors (>=2 for q>=2). These graphs contain C4 and cannot answer the 2016 question. The sparse incidence graph reviewed here instead has degree q+1 and exactly one common neighbor for two same-side vertices. The 2017 zero-forcing/Grundy incidence equality (Proposition4.2 in the indexed [primary manuscript](https://www-math.nsysu.edu.tw/~chlin/Publications/Articles/ZGrundy.pdf#page=11)) is already credited and does not give the needed sublinear estimate. The recent projective-geometry skew-realizability result concerns realizing a matroid by a graph, not the Grundy number of this incidence family. Classical projective-plane Cauchy–Schwarz incidence bounds and the legal-sequence/triangular-matching viewpoint are antecedents, not novelty claims. These finite searches are favorable for the *specific application and original negative answer*, not exhaustive bibliographic certainty. Full journal-text access remains limited as above.

**Signed B24 ACCEPT:** all required proof obligations and exact original scope pass. The original component may count exactly once after the distinct A79 gate and atomic reconciliation. The optional lower bound and high-girth/degree-sharp extensions remain separately reviewable.
