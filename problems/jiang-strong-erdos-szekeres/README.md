# Jiang–Lamaison–Ouyang — strong Erdős–Szekeres minimum

Source: *Property O and Erdős–Szekeres properties in linear hypergraphs*, [arXiv:2509.08692v2](https://arxiv.org/abs/2509.08692v2), Section 5, Q5.4. Later v3 and Discrete Mathematics 350 (2027), 115431, [DOI](https://doi.org/10.1016/j.disc.2026.115431).

For a simple k-uniform hypergraph, strong ES means that every pair of linear orders has an edge whose induced orders coincide or are reversed. Write f_sES(k) for the least edge count.

## Original question

Q5.4 asks whether f_sES(k) equals the complete-graph edge count binom((k-1)^2+1,k).

**Complete mathematical candidate:** no, for all sufficiently large k, and explicitly for k=88. [Proof](im-results/long-monotone-sampling-agent54.md), exact blob `b79428b1675c109d29ecad6f2b9ffb99bf851ec4`. [Result record](../../results/records/jiang-lamaison-ouyang-strong-es-q54.md). A longer monotone subsequence of length floor(5k/4), guaranteed in every pair of orders on (floor(5k/4)-1)^2+1 vertices, supplies many good k-subsets; independent sampling and a union bound give an exponential improvement over the proposed minimum. Exact k=88 ratio <0.9. [Python checker](sims/check_strong_es.py), [Lean exact certificate](sims/StrongES54.lean), five axiom-free declarations. This is the unrestricted question, not the linear-hypergraph minimum.

## Review and source gates

Two nonauthor mathematical reviews are pending. Exact Q5.4 and definitions read in arXiv v2. Later v3 and final journal full conclusions were inaccessible; **source version and external priority HOLD**. Do not claim that v3 still poses the question, that the answer is novel, or that the result is internally verified until the gates clear. No original duplicate found in portfolio search. The exact unrestricted minimum and the linear variants are not determined.
