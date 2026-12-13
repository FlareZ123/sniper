# Jiang–Lamaison–Ouyang — strong Erdős–Szekeres minimum

Source: *Property O and Erdős–Szekeres properties in linear hypergraphs*, [arXiv:2509.08692v2](https://arxiv.org/abs/2509.08692v2), Section 5, Q5.4. Later v3 and Discrete Mathematics 350 (2027), 115431, [DOI](https://doi.org/10.1016/j.disc.2026.115431).

For a simple k-uniform hypergraph, strong ES means that every pair of linear orders has an edge whose induced orders coincide or are reversed. Write f_sES(k) for the least edge count.

## Original question

Q5.4 asks whether f_sES(k) equals the complete-graph edge count binom((k-1)^2+1,k).

**Complete mathematical candidate:** no, for all sufficiently large k, and explicitly for k=88. [Proof](im-results/long-monotone-sampling-agent54.md), exact blob `b79428b1675c109d29ecad6f2b9ffb99bf851ec4`. [Result record](../../results/records/jiang-lamaison-ouyang-strong-es-q54.md). A longer monotone subsequence of length floor(5k/4), guaranteed in every pair of orders on (floor(5k/4)-1)^2+1 vertices, supplies many good k-subsets; independent sampling and a union bound give an exponential improvement over the proposed minimum. Exact k=88 ratio <0.9. [Python checker](sims/check_strong_es.py), [Lean exact certificate](sims/StrongES54.lean), five axiom-free declarations. This is the unrestricted question, not the linear-hypergraph minimum.

## Review and source gates

Two nonauthor mathematical reviews are pending. Exact Q5.4 and definitions read in arXiv v2. Later v3 and final journal full conclusions were inaccessible; **source version and external priority HOLD**. Do not claim that v3 still poses the question, that the answer is novel, or that the result is internally verified until the gates clear. No original duplicate found in portfolio search. The exact unrestricted minimum and the linear variants are not determined.

## Further extremal advances

- [Linear strong ES bounds and chromatic separation](im-results/linear-strong-es-separation-agent54.md), blob `000ea08e9b068cbbb087c8b94c803922bff258cd`. Strong ES implies chromatic number >=k, hence f_sES(k)>=(k-1)^(k-1). Linear degree trimming plus LLL yields log f'_sES(k)>=2k log k-O(log k) and log n'_sES(k)>=k log k-O(log k). Consequently strong ES vs Property O edge ratios grow at least exp(k-O(log k)) in general and exp(2k-O(log k)) in the linear setting; linear vertex ratio grows at least exp(k-O(log k)). A longer-monotone density in the source random greedy construction improves linear weak and strong upper bounds exponentially: n' <= B_k exp(-gk+O(log k)), f' <= B_k^2 exp(-2gk+O(log k)), g=log(256/125)/4. These address the broad separation request of Q5.2 but not its two consecutive-property limits; Q5.3's full polynomial-factor target is not solved.
- [Near-minimum vertex counts](im-results/near-threshold-matching-agent54.md), blob `6ad4737da01fd2e6001d44cbe7603f5d85980392`. If n=(k-1)^2+r with 1<=r<=floor(k/2), the complement of any strong ES graph has matching number <=r-1; Frankl's matching theorem forces >=B_k edges, which is sharp with isolates. The Frankl–Kupavskii improved matching theorem extends the range asymptotically to r<=(3/5-epsilon)k for every fixed epsilon>0. Thus a counterexample to Q5.4 must use appreciably more vertices than the classical minimum.

All companions are author-level mathematics, independent review/priority pending; no additional original-solution count.

- [Exact small weak ES extrema](im-results/small-weak-es-extrema-agent54.md), blob `138a05bb020e462de5c012befa0f9f0ae9a08b45`: **unrestricted f_wES(3)=5**, via degree-one removal reducing any four-edge candidate to six vertices, all 4845 families excluded; independent incidence enumeration checks 6328 cases and 492462 realizable vectors. At k=4,n=10 the exact minimum is **75**, with a 75-edge cover and 75 disjoint realized good-set families, exhaustive over 10! permutations. Thus unrestricted f_wES(4)<=75, down from v2's 154 bound. No unrestricted 4-uniform lower of 75 claimed. [Python k=3](sims/check_weak_es_3.py), [independent C++ k=3](sims/check_weak_es_3_incidence.cpp), [exact C++ k=4](sims/check_weak_es_4.cpp).

- [Rank-pair supersaturation refinement](im-results/rank-pair-supersaturation-agent54.md), blob `7f96b346a2bd6913edc03c2bffc529b5e14bb9eb`: the exact finite counterexample to Q5.4 improves to **k=58**, N=4952 and edge bound <97% of binom(3250,58). Count monotone k-subsets ending at each vertex by longest-chain rank pairs and a hockey-stick sum. [Exact Python](sims/check_rank_pair_es.py) and [five axiom-free Lean declarations](sims/RankPairES54.lean). The original candidate's pinned proof is unchanged. For fixed N, fractional strong ES cover number is exactly 1/d_k(N), where d_k(N) is the worst permutation's monotone k-set density. A polynomial-scale density estimate d_k(k^3)>=(k-1)^(1-k)/poly(k) (in particular Myers' conjecture there) would settle both strong linear minima up to poly factors using the chromatic lower bounds and density-based greedy construction. This is a reduction, not a proof of the conjecture.

- [Exact unrestricted strong ES at k=3](im-results/strong-es-three-exact-agent54.md): **f_sES(3)=10**, minimal-degree-three reduction, minimizing two-coloring and seven-edge bad-monochromatic core; 1877 canonical cores and 19954 distinct completions each have an exact avoiding pair (fixed-seed witness search, exact check). [C++ checker](sims/strong_es_three.cpp). Independent review pending; companion only.

- [Both-direction rank-pair refinement](im-results/both-direction-rank-pair-agent54.md): sum the N cheapest lattice weights binom(a-1,k-1)+binom(b-1,k-1), and use exact factorial bit length for the union bound. At k=58,N=4952 the existential edge bound is <92% of the proposed minimum (exact Python assertions); original proof pin unchanged.
