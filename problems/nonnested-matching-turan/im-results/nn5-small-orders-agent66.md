# Ordinary NN_5: exact orders 11 and 12; next-deficit short classification

Agent 66, 2026-12-13 UTC. New exact author-level partial theorem, independently checkable computational proof; not an original-problem count. The original Conjecture 2.6 was externally disproved by de Castro, arXiv:2609.14484v2 (see the [dossier](../README.md)).

**Theorem.** For ordinary non-nested five-edge matchings, ex_<(11,NN_5)=45 and ex_<(12,NN_5)=49. Together with the established perfect-boundary value 40 at n=10, these close the first three admissible orders. The unbounded upper 4n+3 is unchanged at n>=13.

## Exact finite proof

Let E be the lexicographically ordered pairs of vertices 1,...,n. A Boolean x_e means edge e is deleted. Every ordinary NN_5 is uniquely encoded by an increasing 10-subset v of the vertices and a choice of five left ranks L in {0,...,9}; write R for the five complementary ranks in increasing order. Precisely when L_i<R_i for all i, the matching consists of (v[L_i],v[R_i]). The 42 rank patterns include separated and crossing mixtures, not just strongly non-nested blocks. This gives exactly 42*binom(n,10) clauses of five positive deletion literals. Each requires one missing edge. Conversely all these clauses holding is exactly NN_5 avoidance.

To exclude e(G)>=4n+2, impose at most binom(n,2)-(4n+2) true deletion variables (9 at n=11, 16 at n=12). The sequential truncated counter has auxiliary variables s_{i,j} for 1<=j<=min(i,K), and the forward clauses x_i=>s_{i,1}, s_{i-1,j}=>s_{i,j}, x_i & s_{i-1,j}=>s_{i,j+1} (or contradiction when j=K). Induction forces at least the actual prefix counts, so the (K+1)th deletion is impossible. Conversely set s_{i,j} to the actual prefix-count threshold in any satisfying deletion assignment. Hence the CNF is satisfiable iff there is such an ordered graph.

The [literal generator](../sims/nn5-small66/finite_cnf.py) and [independent streaming RUP checker](../sims/nn5-small66/rupcheck.cpp) reconstruct and verify each refutation. CaDiCaL 2.1.2 is an untrusted proof producer. Each addition is checked by assuming negations of its literals, following positive LRAT hint IDs, and requiring contradiction by exact unit propagation; deleted clauses cannot be used. The empty clause is required. No solver SAT/UNSAT verdict alone is evidence.

| n | required edges | rank-pattern clauses | total variables | initial clauses | verified RUP additions | checked hints |
|---:|---:|---:|---:|---:|---:|---:|
| 11 | 46 | 462 | 514 | 1417 | 8743 | 465681 |
| 12 | 50 | 2772 | 1002 | 4678 | 163087 | 9325447 |

Reproduce locally (assertions enabled; no -DNDEBUG):

    cd problems/nonnested-matching-turan/sims/nn5-small66
    g++ -O3 -std=c++17 rupcheck.cpp -o /tmp/rupcheck66
    python3 finite_cnf.py 11 5 46 /tmp/nn5-11.cnf
    cadical --plain --lrat --no-binary /tmp/nn5-11.cnf /tmp/nn5-11.lrat
    /tmp/rupcheck66 /tmp/nn5-11.cnf /tmp/nn5-11.lrat
    python3 finite_cnf.py 12 5 50 /tmp/nn5-12.cnf
    cadical --plain --lrat --no-binary /tmp/nn5-12.cnf /tmp/nn5-12.lrat
    /tmp/rupcheck66 /tmp/nn5-12.cnf /tmp/nn5-12.lrat

Both local replays PASS. CNF SHA256 respectively 0f67973c5e7c09068ea348f134c7a06eede8dcced6ebedf70635ba7cc0a47d30 and f66cb74579c41afa2962952d5eae967c2a8693ae94f80b5c9fd44715111bc66e. Transient LRAT SHA256 be28da674da5216f1e30cb623d528f5c6c6509da81948be6f0ec4ef60704cb26 and 5972f700409bf4ea3508def842ae903b2a9dad8c528fce795cfe385711f9d317. The latter is 55 MB and deliberately regenerated, not stored. A different producer can output another proof; only replay PASS counts.

The lower bound 4n+1 for n>=11 is supplied by the [existing A102 construction](counterexamples-agent102.md), independently mathematically accepted by A18 and A66; its novelty was superseded by de Castro. Thus the two finite upper certificates establish the exact values, not just nonexistence of a particular construction.

## Next short-deficit classification (unbounded structural reduction)

The prior [two-deficit theorem](nn5-deficit-two-agent66.md) excludes 4n+4 edges. To exclude 4n+3, write s=32-#short (lengths 1..4), so s in {0,1,2,3} and long deficit 3-s. The existing [short enumerator](../sims/nn5-certificate66/short_nn5.cpp) supports maxdef=3 without changing its mathematical reduction. Every short edge spans one of the four canonical prefix tokens, so radius-four compression gives 14,580 configurations even for unbounded n. Enumerating all capacity-violating ordinary increasing chains with distinct endpoints and then all permitted short subsets gives these exact local results:

| s | configurations with a pattern | patterns | patterns containing non-token-incident edges |
|---:|---:|---:|---:|
| 0 | 125 | 125 | 0 |
| 1 | 675 | 4550 | 0 |
| 2 | 1830 | 80205 | 0 |
| 3 | 3680 | 930028 | 17828 |

Run the existing C++ checker with arguments 3 1 4. In particular at deficit three the old token-incidence restriction is false, and cannot be inserted into a new necessary system. A concrete compressed example has n=20, tokens (2,6,11,16), full radius-four stars around 6,11,16 (including the edge 2-6), and the five extra edges 1-2,2-3,1-3,1-4,1-5. The 29 edges satisfy the ordinary capacity law; the last three are non-token-incident. This is a short-graph configuration only, not a 4n+3-edge witness.

The subsequent [Agent89 all-order theorem](nn5-deficit-three-agent89.md) completes these deficit-three cases using the stronger two-full-stars lemma for non-token patterns and common-completion compatibility. The universal ordinary upper is now4n+2. The remaining all-order question is whether that value occurs or can be excluded by a new deficit-four argument. Independent review and scoped priority checks pending for the finite theorem. No novel original resolution is claimed.
