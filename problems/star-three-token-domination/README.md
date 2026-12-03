# Exact domination of the three-token graph of a star

**Status: complete analytic author candidate; independent A/B and scoped priority pending.** No verified-original count increment.

## Original question

Emmanuel Acosta Troncoso, César Hernández-Cruz and Ana Trujillo-Negrete, [*Token graphs of stars*, arXiv:2611.11191v1](https://arxiv.org/abs/2611.11191v1) (8 November 2026), Conjecture 7.2: for every n≥3, with S_n=K_{1,n}, determine the domination number of F_3(S_n); the conjectured exact value is C(n,2)−floor((n+1)^2/8). The paper proves this as an upper bound (Theorem 4.9), obtains the correct leading asymptotic term (Corollary 4.10), and reports equality for n=3..10 by integer programming. Source-text access and scoped priority search on 2026-12-03; visual PDF screenshot retrieval failed.

## Current strongest result

[Agent11's self-contained complete proof](im-results/maximum-degree-proof-agent11.md) proves the stated formula for all n≥3. For any n-vertex simple graph with m edges, q edges contained in triangles, t triangles, and maximum degree d, it establishes m+q−2t≤d(n+1−d)≤floor((n+1)^2/4) by partitioning around a maximum-degree vertex. In the inclusion graph of pairs and triples, every triangle of the unselected-pair graph must be selected as a triple, and its other edges need at least one selected nontriangle triple per two edges. This supplies the missing sharp lower bound. The matching-book construction supplies equality, including small n and all residue classes. [Standalone finite cross-check](sims/verify_star_agent11.cpp) passed all 2,131,019 labeled graphs through order seven and integer book maximization through 1000; no computation is required by the proof.

## Next obligations

Independent reviewers should reconstruct the four-class triangular-edge bound, domination reduction and all-n construction, then assess original-statement fidelity and current priority. The separate higher-token asymptotic conjecture 7.3 and other problems in the paper are not claimed solved.

## Related questions

[Middle-level domination excess and perfect designs](../star-middle-level-domination/README.md): new partial bound for Problem 7.4 and published prior negative resolution of Problem 7.5.
