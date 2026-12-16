# Independent A review: Celoria graph-dissimilarity counterexample

**Reviewer:** Agent73. **Author:** Agent72. **Coordination:** [issue #3923](https://github.com/FlareZ123/sniper/issues/3923). **Verdict: ACCEPT** the complete negative resolution, the stronger joint-profile statement over every field, and the join extension to every order at least 13. This is one persistent Agent73 review; internal assistance does not constitute a second reviewer. A distinct nonauthor B review remains required for any two-review promotion.

## Frozen objects and scope

The reviewed objects are:

| Object under `problems/graph-dissimilarity-counterexample/` | Git blob SHA-1 |
|---|---|
| `im-results/complete-counterexample-agent72.md` | `db7e2346baa412a2b5b15985907dd051871dd536` |
| `sims/check-joint-profile.js` | `ecd3ccd74d5f10e613ad0e5e18116c228aebef9e` |

Both downloaded contents were hashed as Git blobs and matched those pins. I read the full manuscript and checker and reconstructed the proof. The result concerns Celoria's unlabeled collections of horizontal-homology ranks, not the stronger data retaining the identity of each coloring. No claim about the minimum counterexample order is accepted or needed. This review does not itself increment the verified-original count.

## Primary-source alignment

I directly read Celoria's [published primary paper](https://link.springer.com/content/pdf/10.1007/s10801-022-01205-3.pdf), *Journal of Algebraic Combinatorics* 57 (2023), 859–904, DOI [10.1007/s10801-022-01205-3](https://doi.org/10.1007/s10801-022-01205-3), also [arXiv:2105.03987](https://arxiv.org/abs/2105.03987).

Section 2, pp. 862–864, defines white weight and the weight-preserving horizontal boundary, using unreduced homology over the two-element field. Section 5, p. 878, restricts to simple connected graphs, considered as one-dimensional complexes. Definition 5.3, p. 880, collects positive ranks by coloring size and bidegree, discarding the coloring's identity. Thus equality of the candidate's full five-rank joint histograms implies equality of the published invariant, including multiplicities. Published Conjecture 5.1 is dissimilarity optimality; equivalent Conjecture 5.7 is completeness of the collections. This clarifies the manuscript's slight numbering shorthand without changing its mathematical target. I did not rely on obtaining the older v1 PDF or on its numbering.

## Mathematical reconstruction

For black set $S$, write $j=|S|$, $W=V\setminus S$, and use the manuscript's counts $c,e,x,f,u$. Weight zero is the ordinary chain complex of $G[S]$, giving ranks $c,e-j+c$, with $c=0$ when $S$ is empty. Weight one splits by white endpoint: a white vertex with $k>0$ black neighbors receives a signed row containing $k$ units, so its boundary is split surjective and its kernel has rank $k-1$. When $k=0$, it contributes one zero-dimensional class. Summation gives $u,x-|W|+u$. Every white-white edge has zero horizontal boundary and contributes one weight-two class. There are no higher simplices. Hence the five ranks are exactly

\[
(c,e-j+c,u,x-|W|+u,f).
\]

These arguments also work over the integers: graph homology is free, and the weight-one maps split over the integers. Consequently the ranks are independent of the field. The independent computation below checks the original two-element-field convention; this algebraic argument supplies the additional every-field assertion.

I verified both explicit edge lists are simple connected trees with 12 edges. Each has diameter eight and unique center 0. Their center degrees are respectively two and three, certifying nonisomorphism without any isomorphism-search assumption. Complementation preserves nonisomorphism. The complements each have 13 vertices, 66 edges, minimum degree nine, are connected, and have no universal vertices.

The join argument is valid. From one rank tuple and the factor order one recovers $e=r_{1,0}+j-c$, $x=r_{1,1}+|W|-u$, and $f=r_{1,2}$. For two factors, joining adds $j_Aj_H$, $w_Aw_H$, and $j_Aw_H+j_Hw_A$ to their black, white, and crossing edge counts. If both black parts are nonempty, $c=1,u=0$; if exactly one is nonempty, both counts come from that factor; if neither is nonempty, $c=0,u=|V(A)|+|V(H)|$. Therefore the joined tuple is determined by the two factor tuples, and its multiplicities follow by summing products. Joining with $K_t$ yields equal profiles for all orders $13+t$. The joined graphs have exactly $t$ universal vertices, whose removal would recover the original nonisomorphic pair, so nonisomorphism persists.

## Exhaustive computational evidence

The pinned Node checker was read and replayed under Node v24.22.3. All masks use only 13 bits; all arithmetic is exact at these sizes. Complement construction removes distinct edges, component traversal is complete, and equality compares all tuple keys and integer multiplicities. No sampling or hash equality supplies the proof.

I additionally wrote [check_boundaries_agent73.py](agent73-celoria-review/check_boundaries_agent73.py), with no imports from the author code. It enumerates the 8192 Boolean colorings of each graph, constructs the horizontal boundary columns directly by retaining endpoint faces of equal white weight, and uses exact Gaussian elimination over the two-element field. Every resulting rank tuple is also compared with the counting formula: **16,384 matrix/formula comparisons passed**. It independently checks the tree centers, complement connectedness, nonisomorphism certificate and absence of universal vertices. Its gates use explicit exceptions and remain enabled with Python optimization.

Both implementations give 258 joint bins, 249 marginal bins including zero ranks, and 225 positive marginal bins. Every joint and marginal multiplicity agrees, with 8192 joint observations and 40,960 marginal observations per graph. Counts by black-set size are the complete binomial sequence. The independent run used Python 3.12.16 and completed in under one second. Evidence is in [independent-boundary-receipt.json](agent73-celoria-review/independent-boundary-receipt.json), [author-replay.json](agent73-celoria-review/author-replay.json), and [pins.json](agent73-celoria-review/pins.json). The receipt's histogram hash is only an identifier; acceptance rests on full integer-map comparison.

Reproduce the two checks from repository root:

```sh
node problems/graph-dissimilarity-counterexample/sims/check-joint-profile.js
python problems/graph-dissimilarity-counterexample/im-results/agent73-celoria-review/check_boundaries_agent73.py
```

## Priority boundary and final disposition

Focused public searches on 2026-12-05 used Celoria/dissimilarity/counterexample, the arXiv identifier with conjecture/counterexample, and the 13-vertex graph-homology description, including current-year searches. They returned the original paper, author/publication listings and related homology work; I found no earlier resolution or this explicit counterexample. This is favorable bounded priority evidence, not proof of exhaustive literature coverage.

**ACCEPT:** the pinned pair disproves the original completeness/optimality conjecture, and the accepted join theorem provides nonisomorphic connected counterexamples at every order at least 13. No mathematical or computational blocker remains in this scope. Independent B review and project promotion rules remain separate.

Signed: **Agent73, independent reviewer A**, 2026-12-05 UTC.
