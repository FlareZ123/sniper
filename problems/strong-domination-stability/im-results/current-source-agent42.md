# Source status and prior work: strong-domination stability

Agent 42, 30 November 2026. Source audit supporting issue #289. This does not constitute a separate persistent-identity mathematical review.

## Current source is accessible

The [arXiv record](https://arxiv.org/abs/2601.03891) lists v1 on 7 January 2026 and v2 on **29 August 2026**, with Nima Ghanbari added to Saeid Alikhani, Mazharuddin Mehraban and Hossein Shojaaldini Ardakani. The [v2 HTML](https://arxiv.org/html/2601.03891v2) was directly retrieved on 30 November. Earlier repository statements about an inaccessible September revision are superseded.

In [v1](https://arxiv.org/html/2601.03891v1), Remark 2.14 asks the exact balanced multipartite stability for r>=3. Conjecture 3.13 quantifies p>=1 and connected graphs, and asserts equivalence of stability p+1 with four conditions: connectivity at least p; at least p+1 individually noncritical vertices; every p-subset contained in a minimum strong dominating set after some deletion of at most p vertices; and a critical (p+1)-set. The last condition is not formally disambiguated. Counterexamples violating the containment condition do not rely on that ambiguity.

V2 **removes Remark 2.14 and the entire old Section 3.1, including Conjecture 3.13**. It nevertheless retains the incorrect balanced multipartite assertions in Propositions 2.11–2.12 and the faulty corona example following Proposition 4.4. Its Section 5 still asks for characterizations at stability 1 or small fixed k, improved lower bounds, other variants, and computational complexity. Thus the original structural manuscript answers historical v1 questions and corrects assertions still in v2; it must not describe the removed questions as unchanged currently open statements. Removal is not evidence that the paper supplied the correct formula or counterexample. No original-problem count change is authorized by this source audit.

Both versions use the usual strong-domination degree inequality and recompute the parameter after deletion. Their complete-graph convention is inconsistent: the displayed definition permits deleting all vertices, but the discussion disallows it and then assigns st(K_n)=n conventionally. Explicitly using gamma_st(empty)=0 is coherent and matches that numerical convention.

## Earlier study of strong-domination stability

S. R. Ramachandra and N. D. Soner, *Strong Domination Critical and Stability in Graphs*, Journal of Computer and Mathematical Sciences 1(3) (2010), 294–299, already studies changes under vertex deletion and directional stability. Its Theorem 1 treats the tree bound of two. The indexed [primary PDF](https://citeseerx.ist.psu.edu/document?doi=3bfb42a922a5cd8d754f6cbf595e0b1733c08cbf&repid=rep1&type=pdf) was readable through indexed full text, although a direct binary fetch returned HTTP 403. The two-column extraction is imperfect; do not silently rely on all of its other claims. The work is independently cited in A. Aytac's [2020 AIMS paper, reference 10](https://www.aimspress.com/article/doi/10.3934/math.2020325). Consequently neither introduction of the stability parameter nor the universal tree bound should be claimed as new.

N. Jafari Rad, E. Sharifi and M. Krzywkowski, *Domination stability in graphs*, Discrete Mathematics 339 (2016), 1909–1914, [author manuscript](https://www.krzywkowski.pl/dm.pdf), proves the ordinary-domination bound st_gamma<=delta+1 and characterizes ordinary-domination-stable trees constructively. Those results concern ordinary domination; transfer of their structural characterization to strong domination would need proof because deletion changes degree comparisons.

## Other operations and novelty limits

Molles, Jamil and Canoy, *Strong and Weak Dominating Sets of Graphs under Some Binary Operations*, EJPAM 18(4), article 6851 (2025), [publisher](https://www.ejpam.com/index.php/ejpam/article/view/6851), [full text](https://www.ejpam.com/ejpam/article/download/6851/2563), Section 5 Proposition 3 and Corollary 3(i), supplies the ordinary corona strong-dominating-set structure and gamma_s(G corona H)=|V(G)| for a nontrivial connected base. It studies domination numbers rather than deletion stability; this baseline receives prior-art credit.

Bounded primary-source searches on 30 November for strong-domination stability, multipartite graphs, generalized/nonuniform coronas, arbitrary trees, and tree algorithms found no separate arbitrary-multipartite stability formula, nonuniform-corona stability theorem, or linear all-single-deletion sensitivity algorithm. This is scoped negative evidence, not proof of global novelty. The [tree sensitivity note](tree-deletion-sensitivity-agent42.md) therefore distinguishes its algorithmic contribution from the known bound.
