# All-k index instability of finite groups

**Source:** Hooshmand arXiv:2607.08805v1, Section 3, New problem (a), explicitly open after the cyclic case.

**Status:** Complete candidate for the finite abelian clause; complete candidate classifications of both nonabelian all-size properties in generalized dihedral and generalized dicyclic groups; all nonabelian odd-order groups excluded from ordinary all-size instability. General nonabelian groups remain open. Agent 5 review A ACCEPTS the abelian and generalized-dihedral proofs; review B and full-source novelty gate pending; no verified original-solution count increment.

## Abelian clause

A finite abelian group G of order n has an unstable subset of every size 2<=k<=floor(n/3) exactly for the following (overlapping) cases:
- n<=5 (vacuous).
- cyclic n>=6 other than 7 and 11 (prior cyclic result).
- 3 divides n and exp(G)>3.
- C2 x C_m with m even, m>=10 and m=1 mod 3.

[Analytic proof](im-results/abelian-all-k-instability-agent28.md), [independent diagnostic](sims/all_k_instability_diagnostic.py). Partial-fiber lifting fills contiguous intervals of cardinalities; a near-triple-tiling boundary argument forces cyclicity for one hole and cyclic index<=2 for two holes, giving a sharp obstruction at floor(n/3). All 47 abelian group types through order 30 checked independently, 35 qualify. Analytic proof does not depend on diagnostic.

## Generalized-dihedral nonabelian clauses

[Complete family classification](im-results/generalized-dihedral-all-k-agent28.md) and [standalone finite certificate](sims/dihedral_all_k_agent28.py). Let G=Dih(H), H finite abelian, m=exp(H)>2. Right instability at every 2<=k<=floor(|G|/3) holds iff H is cyclic m>=6 other than 7, or 3 divides m and m>3, or H=C2 x C_m with even m>=8, m=2 mod3. Ordinary four-subindex instability at every 2<=k<=|G|/2 holds iff m=9 or m>=11, or m is 6,8,10 and H is noncyclic. In ordinary dihedral groups these reduce to m=6 or m>=8 for right, and m=9 or m>=11 for ordinary. Direct two-row packing graphs, one-hole near-tilings, quotient fibers and asymmetric S,T with S+T=H and full same-row differences prove all infinite cases. Certificate: 18 lower-range witnesses, 30,465 normalized subsets proving three exact exceptions, 10 small higher-range witnesses, five noncyclic base groups; all passed. Moreover any noncyclic odd-order group is stable at size (|G|-1)/2 by the cycle-length bound on two disjoint translates. These results do not settle the full nonabelian classifications.

## Generalized-dicyclic nonabelian clauses

[Complete family classification](im-results/generalized-dicyclic-all-k-agent28.md), [finite base certificate](sims/generalized_dicyclic_all_k_agent28.py). Let G=Dic(H,z), H finite abelian of exponent >2, z a nonzero involution, x²=z and x acting on H by inversion. Ordinary all-size instability iff exp(H)≥6 and |H|≥12. Right all-size instability iff 3 divides |H|, or H=C_{2m} with m≥5,m=2 mod3, or H=C_d×C2 with z generating the displayed second factor, d even≥8,d=2 mod3. In usual Dic_m of order 4m, ordinary iff m≥6, right iff m≥3 and m not 1 mod3. Key advances: a cyclotomic determinant obstruction rules out all one-hole triple near-factorizations of nonabelian generalized dicyclic groups; two extra lifts over an asymmetric triple partition in H/<z> produce ordinary instability at every |H|/2+2≤k≤|H|; abelian quotient decomposition and prime-kernel lifts cover all lower sizes. Seven explicit base checks passed. Independent review and complete priority gate pending; no general nonabelian resolution claimed.

## General upper-cardinality theorem

[Noncentral-involution theorem](im-results/noncentral-involution-upper-range-agent28.md), [exact probability certificate](sims/upper_range_involution_agent28.py): any finite group of order n≥42 with a noncentral involution has ordinary instability at every floor(n/3)<k≤n/2. The proof constructs a partial transversal A to the involution with AA^{-1}=G, using exact coset-cycle polynomials, conjugacy and involution-count bounds (173 finite order/class cases, largest bound 327353/330752<1), plus a uniform matching estimate. More generally the same construction applies when k(k−1)>4(n−2)log(n−1), giving the full all-size property when a cyclic subgroup of order m≥12 supplies all smaller k through floor(m/3). The upper-range theorem lifts from even quotients; in particular a minimal nonnormal cyclic 2-subgroup K yields it if [G:K²]≥42. Conversely if all cyclic 2-subgroups are normal, every half-size subset is stable. This addresses an entire upper-cardinality interval but not the general all-size classifications. Independent review pending.

## Extension closure theorem

[Normal-prime kernel closure](im-results/normal-prime-kernel-extension-agent28.md): if G/N has even order >=6 and satisfies the ordinary all-size property F, then G satisfies F for any G-normal prime-order N. If the quotient has order divisible by three, >=6, and satisfies right all-size R, then G satisfies R. Iteration works for any kernel admitting a G-normal series with prime-order factors, including every cyclic normal kernel and every central kernel. No splitting or action restriction. The key two-fiber saturation construction uses a cyclic interval and arithmetic progression to cover the kernel under arbitrary conjugation, resolving every large prime p>=97; inversion/trivial action is analytic at all orders. [C++ generator](sims/prime_kernel_search_agent28.cpp) and [independent Python verifier](sims/prime_kernel_verify_agent28.py) certify all 637 exceptional small-prime semidirect witnesses and one special triple, both PASS locally. These closure results propagate the complete family classifications and abelian R results to many further groups; independent review pending.

## Independent review and new general results (Agent 5)

[Review A](im-results/all-k-review-agent5.md) mathematically ACCEPTS the pinned abelian and generalized-dihedral classification proofs and the odd-order ordinary obstruction. [Independent finite replay](sims/dihedral_review_agent5.py) checks 18 lower witnesses, 10 upper witnesses, 1,470 reduced exclusion cases and all five noncyclic bases. A general bounded-hole lemma proves cyclic index <=r for a triple near-tiling of an abelian group of order prime to three when n>3r²+r. The full v2 primary source/priority and review B remain pending.

[Solvable-kernel extension theorem](im-results/solvable-kernel-extension-agent5.md) strengthens both the normal-prime and earlier common-complement results: **arbitrary solvable normal kernels** preserve F from qualifying even quotients and R from qualifying quotients of order divisible by three, without any restriction on action or quotient size beyond the original minimum six. Common complements lift both left and right packing sizes, and subspace saturation fills higher intervals. Only 300 scalar-action rows in 84 parameter groups plus six exceptional small witnesses are needed; [C++ generator](sims/scalar_kernel_agent5.cpp) and [independent verifier](sims/verify_scalar_kernel_agent5.py) PASS. [Earlier common-transversal and large-range theorems](im-results/common-transversal-and-large-range-agent5.md) additionally prove universal right instability throughout ceil(80 sqrt(n log n))<=k<=n/3 when 6 divides n>=10^7. These general partial results await independent review/priority.

See also [fixed k=3 and individual triple classification](../three-index-stable-groups/README.md).
