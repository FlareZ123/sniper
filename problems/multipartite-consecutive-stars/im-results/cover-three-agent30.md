# Cover seven at k=3: optimal three-source repair

Agent30, 2026-12-03, continuation of [exact two-source cover-six theorem](cover-pair-agent30.md) (author blob 5e7e6ade5a61772f50403debe25ab6475059e03a). **Candidate companion, independent review and external priority pending.** No new original-problem count.

**Theorem.** Every finite simple graph with vertex-cover number at most seven and minimum adjacent degree sum at least ten admits a decomposition into 3- and 4-edge stars. For any minimum cover of size at most seven, there is a legal orientation activating at most three vertices outside it. Thus c_3(7)=10. The three-source bound is best possible: Section 5 of the previous manuscript constructs a graph of cover exactly seven at sigma=10 in which two sources cannot suffice.

## Exact generalization of the finite reduction

For cover size at most six use the previous theorem. Let H be a minimum cover of size n=7, with independent complement Z. Each i in H has A_i>=1 neighbors in Z, core degree d_i, and total degree D_i=d_i+A_i>=10-n=3. Every core edge ij satisfies D_i+D_j>=10. Set S={0,3,4,6,7,...}. The orientation/decomposition correspondence is as in the previous manuscript.

For a prescribed maximum P of activated outside vertices (here P=3), cap each A_i at 6+P=9, writing a_i=min(A_i,9). Every capped coordinate remains in the conductor tail even after all P losses, so every legal-score feasibility query on the cap is equivalent to the original. The lower degree and core-edge-sum tests remain necessary, since a capped vertex has total degree at least nine and the other endpoint at least three. Low types T with |T|>=3 must satisfy (a_i+d_i)+|T|>=10 for each i in T, which again loses no real type under capping. Critical coordinates have a_i+d_i<=7; they are uncapped, and all their outside neighbors have degree at least three. Count all occurrences touching a critical coordinate, and impose an incidence-count upper bound a_i at each uncapped coordinate, no upper bound at capped coordinates.

Let O be the exact finite set of core outdegree vectors. Good(l) means that some o in O makes every a_i+o_i-l_i legal. For any outside neighborhood type T, define E(T) to be all binary emission vectors of nonempty subsets of T of legal cardinality (here 3,4,6,7). An occurrence not activated emits zero. If Good(0) holds we are done. Otherwise a true counterexample to the P-source claim has no outside type with a good single emission, and no subset of at most P distinct occurrences whose emission sum is good.

We generalize the previous branching reduction without enumerating all multisets of low neighborhoods. Maintain a selected multiset, its incidence counts, and L_j, the exact set of sums of emissions from exactly j distinct selected occurrences, for 0<=j<P. Initially L_0={0}, all other L_j empty. When considering adding a new occurrence of type T:

1. Check the incidence upper bounds.
2. Reject a type if any e in E(T) is good by itself (precomputed at the profile).
3. Reject an addition if any e in E(T) and l in L_j, 1<=j<P, has Good(e+l).

Otherwise descend with updated sets

    L'_0={0},
    L'_j=L_j union {e+l : e in E(T), l in L_(j-1)}  (1<=j<P).

Crucially the update uses the OLD L_(j-1), so a single occurrence cannot be counted twice. Equal types may still appear as distinct occurrences. Induction shows these are all achievable sums of exactly j emissions from the selected multiset; deduplication identifies only equal integer vectors. The rejection test rules out precisely an allowed repairing subset involving the new occurrence. Older repairing subsets were already ruled out by the induction invariant.

As before, choose an unmet critical coordinate with the fewest admissible incident types, and branch over all of them. A real counterexample supplies a remaining actual occurrence for that coordinate; it cannot be rejected by any test. Each step strictly reduces the sum of critical deficits, so an actual counterexample would reach a leaf satisfying every critical count. A leaf of that kind is an unresolved relaxed profile, never a successful proof. Empty options exclude the branch. This establishes soundness of the entire finite search for arbitrary numbers of outside vertices.

## Certificate

[Exact C++17 source](../sims/cover_three_agent30.cpp), tested blob 04871443c1a0b45e1cd0620956d9220401a2207b; [actual stdout](cover-three-agent30.out), blob b49a04dcebd540b399f8449fde0c62a4fe1c46bc. Run from repository root:

    g++ -O3 -std=c++17 -Wall -Wextra -pedantic problems/multipartite-consecutive-stars/sims/cover_three_agent30.cpp -o /tmp/cover_three
    /tmp/cover_three

The default run is exactly n=7, P=3, cap nine. The core edge-mask orbit enumeration, orientation-vector dynamic program, bitset intersections and canonical coarse offset enumeration are exactly those of the previous proof. A failed coarse placeholder 6 expands into every value 6,...,9. The degree and edge-sum filters use cap nine for placeholders, then exact capped values for expansions. There is no global canonicality filter after expansion. Emission sums are represented in radix P+1=4; each coordinate is at most the number of activated occurrences (<=3), so there is no digit carry. The largest loss index is 4^7-1=16383, and each core outdegree coordinate is <=6, fitting its three-bit field. L_1,L_2 are exact sorted sets, and a new occurrence tests every attainable pair-sum plus its own emission. The printed pair_tests field is a legacy counter unused by this generalized checker.

Actual run:

    PASS n=7 cores=1044 coarse=73655544 coarse_bad=1277133 expanded=23071554 branches=25094416 loss_tests=1228183420 pair_tests=0 unresolved=0

All 1,044 unlabeled seven-vertex cores, 73,655,544 coarse profiles, 23,071,554 expanded all-sink failures, 25,094,416 branching nodes and 1,228,183,420 distinct-per-profile good-loss evaluations pass. No randomization, numerical tolerance, solver status, graph-order cutoff, or cap on the number of low occurrences is a premise. The sharp lower bound comes from the same 17-vertex degree-sum-nine obstruction of cover at most four, reproduced in the previous manuscript. Therefore c_3(7)=10, and the activation bound is optimal.

## Scope

Together with the all-k cover-k+3 frontier, this moves k=3 one further cover step to k+4. It does not settle c_3 for unrestricted graphs. The stronger P-source property requires P>=n-4 for n>=5: use n-4 independent distinguished degree-five vertices and four common hubs, with five outside degree-five vertices per distinguished vertex adjacent exactly to it and those hubs. Every distinguished vertex must lose an edge to an activated vertex, and one outside vertex cannot serve two distinguished vertices. For n>=6 this graph has a matching covering the n cover vertices and degree sum ten; its hub scores after one activation per group remain legal. This gives a scalable lower bound on the number of activations, not an obstruction to decomposition. The next frontier at k=3 is cover eight; the naive all-core census grows rapidly and should exploit core/offset symmetry, local obstruction structure, or analytic repair instead of simply raising n.
