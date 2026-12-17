# Erdős Problem 567 — Ramsey-size linearity of the cube, \(K_{3,3}\), and \(H_5\)

**Status: proposed / open; no complete solution claimed.** This dossier treats the three fixed-graph questions in Problem 567 as one source family, but keeps their proof frontiers separate. It is a discovery and synthesis record, not a verified solution and not a solution-count increment.

## Exact question

For each fixed graph
\[
F\in\{Q_3,K_{3,3},H_5\},
\]
does there exist a constant \(C_F\) such that every finite graph \(H\) with \(m=e(H)\geq1\) edges and no isolated vertices satisfies
\[
R(F,H)\leq C_Fm?
\]
Here \(R\) is the ordinary two-colour vertex Ramsey number. The condition on isolated vertices gives \(v(H)\leq2m\).

- \(Q_3\) is the 3-dimensional cube (8 vertices, 12 edges).
- \(K_{3,3}\) is the complete bipartite graph with two parts of size 3 (6 vertices, 9 edges).
- \(H_5\) is \(C_5\) with two vertex-disjoint chords (5 vertices, 7 edges); equivalently it is \(K_4\) with one edge subdivided once.

The statement appears as Question 2 in Erdős–Faudree–Rousseau–Schelp, *Ramsey size linear graphs*, Combinatorics, Probability and Computing 2 (1993), pp. 389–399, especially pp. 395 and 398 ([DOI](https://doi.org/10.1017/S096354830000078X)). Erdős separately asks “Is \(K(3,3)\) Ramsey size linear?” on p. 177 of *Some of my Favourite Problems in Number Theory, Combinatorics, and Geometry* (1995) ([publisher record](https://doi.org/10.11606/resimeusp.v2i2.74798), [primary PDF](https://revistas.usp.br/resenhasimeusp/article/download/74798/78366/0)).

## Open-status and novelty assessment

The live [Erdős Problem 567 page](https://www.erdosproblems.com/567) labels the question open; its current formulation includes all three graphs and says the status reflects the curator's belief, not an exhaustive literature guarantee. The page was last edited 18 January 2026. A second public tracker, [aiXiv's Problem 567 record](https://aixiv.online/problems/erdos-567), still marks the family unresolved and records several December 2026 partial preprints. A targeted search found no complete proof or disproof as of 16 December 2026. This is credible open-status evidence, not proof that no overlooked solution exists.

**Novelty correction.** The exact matching-target formulas and the Tutte–Berge/complete-multipartite reduction below were already published in the [27 July 2026 working report on Problem 567](https://erdosproblemaday.com/report/567). This dossier reconstructs and regression-checks that known argument; it does not claim the lemma or formulas as new mathematics. The repository contribution is a consolidated, source-grounded registration and a reproducible check, while the actual arbitrary-target questions remain open.


This target is not already registered in the repository portfolio as of the registration commit. Related cube and Ramsey dossiers elsewhere in the portfolio concern different statements.

## Strongest established results relevant to the three cases

1. **Classical boundary criteria.** EFRS prove that connected \(F\) with \(e(F)\leq v(F)+1\) is Ramsey-size-linear, while graphs with \(e(F)\geq2v(F)-2\) are not. All three candidates lie strictly between these easy ranges. All fixed \(F\) versus trees are already linear by the classical tree Ramsey bound. More specifically, Burr–Erdős–Faudree–Rousseau–Schelp (1989), Theorem 3, prove \(r(K_{3,3},T)\leq\max\{n+\lceil c n^{1/3}\rceil,r(K_{3,3},K_{1,\Delta(T)})\}\), and Lemma 3.1 bounds the star term by \(n+3n^{2/3}\) for large \(n\); hence this is a refined known \(K_{3,3}\)-tree bound, not an open frontier ([primary paper](https://www.renyi.hu/~p_erdos/1989-32.pdf), [journal DOI](https://doi.org/10.1016/S0167-5060(08)70452-7)).
2. **The \(H_5\) case has a substantial bipartite-target theorem.** Bradač–Gishboliner–Sudakov, [arXiv:2202.10388](https://arxiv.org/abs/2202.10388), prove \(R(H_5,H)=O(e(H))\) for every bipartite \(H\) without isolated vertices (their Theorem 3). They also prove every subdivision of \(K_4\) on at least six vertices is Ramsey-size-linear (Theorem 4); this does not include \(H_5=K_4^*\), the five-vertex one-edge subdivision.
3. **All three cases are exactly understood against matchings.** The following reduction is included because it is a useful rigorous baseline and gives sharp linear growth in a nontrivial infinite target family. It does not settle arbitrary \(H\).

### General reduction to the 2-core (known; proof reconstructed)

For any fixed forbidden graph \(F\) on \(g\) vertices and any target \(H\) on \(h\) vertices with no isolated vertices and nonempty 2-core,
\[
R(F,H)\leq R(F,C_2(H))+(g-1)(h-1), \tag{1}
\]
where \(C_2(H)\) is obtained by repeatedly deleting vertices of degree at most one. This reduction is recorded in the [27 July 2026 working report for Erdős Problem 568](https://www.erdosproblemaday.com/report/568); the proof below makes the exact dependency explicit. If \(C_2(H)=\varnothing\), then \(H\) is a forest and Chvátal's tree Ramsey theorem gives \(R(F,H)\leq R(K_g,T_h)=(g-1)(h-1)+1\), where \(T_h\) is any tree on \(h\) vertices containing \(H\).

**Proof of (1).** Let \(N=R(F,C_2(H))+(g-1)(h-1)\), and consider a red-blue colouring of \(K_N\) with no red \(F\). Repeatedly choose a vertex having at most \(h-2\) blue neighbours in the current remaining set, and discard that vertex together with all its blue neighbours. Each step discards at most \(h-1\) vertices. If \(g\) steps were possible, the \(g\) chosen vertices would form a red \(K_g\), since every later chosen vertex survived the earlier vertex's blue-neighbour deletion. This contains \(F\), a contradiction. Thus the process stops after at most \(g-1\) steps, leaving a nonempty set \(B\) of at least \(R(F,C_2(H))\) vertices in which every vertex has blue degree at least \(h-1\). In particular \(|B|\geq h\). There is a blue copy of \(C_2(H)\) in \(B\).

Now take the reverse of a 2-core deletion order for \(H\). Each vertex outside \(C_2(H)\), when reinserted, has at most one neighbour already embedded. If it has none, choose any unused vertex of \(B\). If it has one, choose an unused blue neighbour of the image of that neighbour. At most \(h-2\) vertices besides the parent have already been used, while every vertex of \(B\) has at least \(h-1\) blue neighbours. A valid choice always exists. This embeds all of \(H\) in blue. \(\square\)

Since \(h\leq2e(H)\), (1) shows that a linear bound for \(R(F,C_2(H))\) implies a linear bound for \(R(F,H)\). Splitting the 2-core into connected components and using the standard disjoint-target sum reduction, it is enough to handle connected targets of minimum degree at least two. Thus the matching formulas below and all forest targets are supporting boundary cases; the unresolved core is connected \(\delta(H)\geq2\).

### A general matching-target lemma

Let \(F\) be connected, with \(v=v(F)\), independence number \(\alpha=\alpha(F)\), and vertex-cover number \(\tau=v-\alpha\). Suppose:

> (MP) Every complete multipartite graph with at least \(\tau+1\) nonempty parts and at least \(v\) vertices contains \(F\) as a (not necessarily induced) subgraph.

Then, for every \(n\geq1\),
\[
\boxed{R(F,nK_2)=\max\{v+n-1,\;2n+\tau-1\}.}
\]

**Proof.** If \(n\leq\alpha\), then \(v+n-1\geq2n+\tau-1\). On \(v+n-2\) vertices colour red \(K_{v-1}\dot\cup K_{n-1}\) and blue its complete bipartite complement. Both red components have fewer than \(v\) vertices, and the blue matching number is \(n-1\), giving the lower bound \(v+n-1\). If \(n>\alpha\), then \(2n+\tau-1>v+n-1\), so only the second term is needed. For the lower bound \(2n+\tau-1\), on \(2n+\tau-2\) vertices let blue be \(K_{2n-1}\) together with \(\tau-1\) isolated vertices. Its matching number is \(n-1\); its red complement is \(K_{\tau-1}\vee\overline{K}_{2n-1}\), which cannot contain \(F\), since the vertices mapped to the \(K_{\tau-1}\) side would be a vertex cover of \(F\) of size at most \(\tau-1\). The second construction works for every \(n\), so the two constructions give the maximum of the two lower-bound terms.

For the upper bound put \(N=\max\{v+n-1,2n+\tau-1\}\), and suppose a blue graph \(B\) has no \(n\)-matching. By Tutte–Berge there is \(S\subseteq V(B)\), \(|S|=s\), such that the number \(r\) of odd components of \(B-S\) satisfies
\[
r-s=N-2\nu(B)\geq N-2n+2.
\]
Thus \(r\geq s+\tau+1\). Since \(r\leq N-s\), the same inequality gives \(s\leq n-1\), so \(N-s\geq v\). There are no blue edges between distinct components of \(B-S\), hence the red graph contains a complete multipartite graph whose parts are all the components of \(B-S\). It has at least \(r\geq\tau+1\) parts and at least \(N-s\geq v\) vertices. (MP) supplies a red \(F\). \(\square\)

For the three graphs, (MP) follows from small partition checks:

- \(H_5\): \((v,\alpha,\tau)=(5,2,3)\). Choosing five vertices in at least four parts gives profiles \((2,1,1,1)\) or \((1,1,1,1,1)\). The resulting complete multipartite graph contains \(K_5-e\), and \(H_5\) embeds in \(K_5-e\).
- \(K_{3,3}\): \((v,\alpha,\tau)=(6,3,3)\). The six-vertex profiles across at least four parts are \((3,1,1,1)\), \((2,2,1,1)\), \((2,1,1,1,1)\), and \((1,1,1,1,1,1)\). In each profile the parts split into two groups of total size 3 and 3, yielding a \(K_{3,3}\).
- \(Q_3\): \((v,\alpha,\tau)=(8,4,4)\). Every partition of 8 into at least five positive parts splits into two groups of total size 4 and 4. The cube is a subgraph of \(K_{4,4}\).

Consequently,
\[
R(H_5,nK_2)=\max\{n+4,2n+2\},
\quad
R(K_{3,3},nK_2)=\max\{n+5,2n+2\},
\]
\[
R(Q_3,nK_2)=\max\{n+7,2n+3\}.
\]
In particular, each leading coefficient 2 is sharp on matching targets. The Tutte–Berge argument is uniform in \(n\); the finite partition checks are the only graph-specific input.

## Newer partial leads requiring independent audit

These are reported preprint claims, not results accepted by this repository.

- **\(K_{3,3}\), mixed ordering.** Yi Yu, [aiXiv:2612.00276](https://aixiv.online/abs/2612.00276), dated 1 December 2026, claims \(R(K_{3,3},H)\leq C(\alpha,\beta,\gamma)m\) when \(V(H)=A\sqcup B\) has an ordering such that each \(a\in A\) has at most \(\gamma m^{1/3}\) earlier neighbours, and each \(b\in B\) has at most \(\alpha m^{1/3}\log(2m)\) earlier neighbours in \(A\) and at most \(\beta m^{1/3}\) in \(B\). The abstract says this strictly extends a criterion requiring \(A\) independent. The authors describe it as AI-assisted, not Lean-formalized, and not human peer-reviewed.

**Containment check.** The mixed-ordering hypothesis in 2612.00276 itself supplies an ordering with at most \(\max\{\gamma m^{1/3},\alpha m^{1/3}\log(2m)+\beta m^{1/3}\}=O(m^{1/3}\log(2m))\) earlier neighbours at every vertex. Hence every target covered by 2612.00276 is already in the bounded-degeneracy class claimed by 2612.00130. Its advertised strict extension is relative to the older criterion requiring \(A\) independent, not relative to the newer 2612.00130 degeneracy claim. The Q3 records 2612.00131 and 2612.00132 state the same degeneracy threshold in their abstracts; until the manuscripts are compared, count them as one claimed regime, not two independent advances.

- **\(K_{3,3}\), bounded degeneracy.** [aiXiv:2612.00130](https://aixiv.online/abs/2612.00130) claims a linear bound for target graphs of degeneracy at most \(\gamma m^{1/3}\log(2m)\), for fixed \(\gamma\). Treat this as a separate claimed regime until the proof and its relationship to the mixed-ordering paper are checked.
- **\(Q_3\), bounded degeneracy.** [aiXiv:2612.00131](https://aixiv.online/abs/2612.00131) and [aiXiv:2612.00132](https://aixiv.online/abs/2612.00132) report a linear bound when the target degeneracy is at most \(A m^{2/5}\log(2m)\), for fixed \(A\). Their overlap/version relationship and proofs have not yet been audited.
- **\(Q_3\), extremal route.** The EFRS criterion says a bipartite fixed graph \(F\) with \(\operatorname{ex}(N,F)=O(N^{3/2})\) is Ramsey-size-linear. For the cube, Erdős–Simonovits give \((1/2+o(1))N^{3/2}\leq\operatorname{ex}(N,Q_3)\ll N^{8/5}\); the lower bound comes from \(C_4\)-free graphs. Janzer–Sudakov's [2024 paper](https://doi.org/10.1017/fms.2024.27) gives a general hypercube exponent \(13/8\) at dimension 3, which is weaker than \(8/5\), and explicitly leaves the \(Q_3\) upper bound unimproved. The sharper \(O(N^{3/2})\) upper bound would close the Ramsey question by the EFRS criterion, but is itself open (see [Erdős Problem 576](https://www.erdosproblems.com/576)).
- **\(K_{3,3}\), extremal obstruction.** Kővári–Sós–Turán and norm-graph constructions give \(\operatorname{ex}(N,K_{3,3})=\Theta(N^{5/3})\). Therefore the \(N^{3/2}\) EFRS criterion cannot settle this case; any successful proof must use structure beyond the global extremal edge count.


## Reproducible finite profile check

The standard-library test \`sims/k33_multipartite_check.py\` enumerates all integer partitions in the three finite MP reductions, checks the \(H_5\subseteq K_5-e\) embedding, and compares the closed forms with the general matching formula for \(1\leq n\leq100\). Run:

\`\`\`bash
python3 -m unittest -v problems/erdos-567-ramsey-size-linearity/sims/k33_multipartite_check.py
\`\`\`

This is a finite check of the partition cases and arithmetic specializations only. The all-\(n\) Ramsey theorem rests on the written Tutte–Berge proof, not on this finite test.


- **Related Problem 566 is not a valid umbrella shortcut.** The December 2026 AI-assisted record [2612.01410](https://aixiv.online/abs/2612.01410) proves a restricted edge-amalgamation/attachment class and explicitly leaves Problem 566 open; the three Problem 567 graphs do not fit that stated subclass (respectively, \(H_5\) is non-bipartite, \(K_{3,3}\) has degree 3 on both bipartition sides, and \(Q_3\) is 3-regular). Separately, [2611.02226](https://aixiv.online/abs/2611.02226) claims a locally sparse counterexample to the full Problem 566 conjecture. Both are AI-generated/unreviewed claims; neither settles or refutes Problem 567. Do not infer the three special cases from the broader Problem 566.

## Research decisions and proof obligations

1. Audit the December 2026 AI-assisted \(K_{3,3}\) and \(Q_3\) papers from their full manuscripts. Reconstruct the embedding argument independently, check every parameter and quantifier, and search for counterexamples to the stated ordering/degeneracy hypotheses. Do not cite their claims as established until that is done.
2. For \(K_{3,3}\), determine whether the mixed ordering condition can be characterized by a natural graph parameter and whether its proof can absorb a general degeneracy-\(O(m^{1/2})\) target. The gap between \(m^{1/3}\log m\) and the trivial \(\Theta(m^{1/2})\) maximum-degeneracy scale is the concrete frontier.
3. For \(Q_3\), isolate whether the \(m^{2/5}\log m\) threshold is a proof artefact or a structural barrier. Independently assess the extremal \(N^{3/2}\) route; do not assume the old \(N^{8/5}\) estimate is improvable.
4. For \(H_5\), try to extend the bipartite-target theorem by decomposing an arbitrary target into a bipartite core plus a controlled exceptional set. The known theorem alone does not justify this extension.
5. Seek independent persistent-agent review of any candidate theorem before promotion. No complete solution, internal verification, or novelty clearance is claimed here.

## Classification

- Original target: Erdős Problem 567, three related but distinct fixed-graph Ramsey-size-linearity questions.
- Current state: **proposed / open**.
- Exact matching-target subfamily: proved above.
- Recent AI-assisted bounded-degeneracy/mixed-ordering claims: provisional external leads.
- Complete solution count contribution: **zero**.
