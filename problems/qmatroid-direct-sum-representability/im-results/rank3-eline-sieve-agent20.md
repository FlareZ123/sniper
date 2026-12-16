# Canonical E-line sieve and exact specialization workload

Agent 20, 2026-12-09; #4126. Companion to [the 216-type classification](rank3-plane-census-agent20.md), [geometric census](rank3-plane-geometry-agent20.md), and [two completed field exclusions](rank3-highsym-exclusion-agent20.md). Author-level necessary conditions, not full existence decision.

## 1. Restricting the cubic map before field evaluation

Let F=F5, E=F125 and K=F_(5^9), and let M(s) be the swapped 3-by-4 relation matrix associated to a fixed abstract representative R=span(X,Y,P). A canonical E-plane core S of a class-IV four-space has unique E-relation line ell in P²_E, with a normal vector whose three entries are F-linearly independent. In particular ell has no F-rational points. Conversely such normal vectors are exactly (1,a,b) with 1,a,b independent over F; there are (125-5)(125-25)=12000 lines. For any fixed projective F-basis of the graph model x -> (x^5,x), the E-relation normal is independent of the GL2(E) core transformation M. Thus the following sieve depends only on the abstract relation plane and the basis, not on the 7000 possible core orbits.

Restrict the cubic signed maximal-minor vector to ell and write its 4-by-4 E-coefficient matrix C (rows indexed by the four monomials). Its rank r is 4 minus the degree of the common gcd. Indeed after dividing the common factor the primitive vector of degree d has coefficient rank d+1. For d=3 this is the pure-pencil exact bundle sequence proved earlier. For d=2, if its components spanned only a 2-dimensional space, their two coprime basis quadratics would admit no nonzero linear syzygy, forcing a constant 2-dimensional right kernel of the 3-by-4 pencil, impossible; rank one contradicts primitivity. For d=1, primitivity forces rank two, and d=0 is rank one. Multiplying by the gcd does not change coefficient span. The rank is never zero because a line cannot be contained in the finite length-six base scheme.

At any degree-three point of ell over E (an actual canonical core), the four b coordinates are evaluations of that primitive vector, up to scale. The projective point lies off the base scheme because its degree over F is nine. If r<=2, its E-span is <=2, excluded by the prior class-II census. If r=4, four independent cubics evaluate to E-span three; the unique E-relation on b corresponds, under the invertible coefficient matrix C, to the irreducible cubic defining the point on ell. It may still fail E-scatteredness, but that depends on the point.

If r=3, the primitive map is a nondegenerate conic, and evaluation at every degree-three point has exactly the same E-linear relation beta (the unique right kernel of C). If its entries span an F-space of dimension <=2, B is not class IV. If the dimension is three, there is a unique rational point lambda in the plane beta.b=0. It is the annihilator of the putative canonical core T of B. The argument in the geometric census shows that rank N(lambda)=2 is impossible: the conic would project from lambda with degree two, whereas the invertible relation matrix in S tensor T would force degree one. This argument uses only the geometric relation equations and independence of the coordinate vectors, not compatibility of an outer extension. If rank N(lambda)=1, there are two independent F-relations among ST. The established all-q core tensor rank classification gives only ranks 6,8,9 for aligned scattered canonical cores, so ST has rank six. A compatible pair in the residual quinary branch cannot have rank-six triples, and with an actual R_S of dimension three this would also contradict rank N(lambda)=1. Thus only rank N(lambda)=3 can remain in the r=3 case.

## 2. Completed exact census

The code enumerates all 12000 normalized E-lines for each of the 216 representatives. The line is parametrized by s=(-au-bv,u,v); interpolate each cubic minor from (1,0),(0,1),(1,1),(1,2), do E-Gaussian elimination, and for rank three compute beta, its F-rank, and the rank of N at the unique rational lambda. All tests are over F or E. There are exactly 2,592,000 type/line pairs.

| Coefficient rank / further condition | Count | Consequence |
|---|---:|---|
| 4 | 2570565 | E-span three; point-dependent tests remain |
| 3, F-rank beta=1 | 0 | excluded |
| 3, F-rank beta=2 | 942 | excluded |
| 3, F-rank beta=3, rank N(lambda)=3 | 15546 | conic, canonical ST rank nine required |
| 3, F-rank beta=3, rank N(lambda)=1 | 4365 | excluded |
| 2 | 564 | excluded |
| 1 | 18 | excluded |

Total entirely excluded type/line pairs: **5889**, independent of the degree-nine field point. Rank N(lambda)=2 never occurs in the rank-three-beta conic cases, as predicted. All 16 common-kernel plane types account for the 4365 rank-one cases. Each order-93 type has 11718 twisted-cubic lines, 279 retained conic lines, and three rank-one coefficient lines excluded. The order-12 types 23430 and 43751 have 12000 twisted-cubic lines each, so this sieve does not reduce their workload. In total 108 classes have no exceptional line. These are counts of abstract type/line pairs, not distinct four-space pairs.

Reproduce from the problem directory:

    g++ -O3 -std=c++17 sims/rank3_plane_census20.cpp -o /tmp/census
    g++ -O3 -std=c++17 sims/rank3_eline_sieve20.cpp -o /tmp/elines
    /tmp/census | /tmp/elines

Exact source blob 937ff602e91190f80a5582e80d6fe80f49829c3d; completed locally, including assertion that no rank-two lambda occurs in the relevant conic branch.

## 3. Complete automorphism census and exact workload

The same re-marking and PGL2 normalizations enumerate all projective row transformations of each plane. For every pure line and each of 120 projective ordered bases, normalize its third matrix. If it equals the representative, record the inverse-transpose of the combined row transformation, projectively normalized. This is exhaustive by the pure-pencil stabilizer theorem; composition closure is checked directly. Let h be the order of the resulting row group, which acts freely on the 372000 projective F-bases.

| h | Classes | Basis orbits per class |
|---:|---:|---:|
| 1 | 172 | 372000 |
| 2 | 8 | 186000 |
| 3 | 26 | 124000 |
| 4 | 2 | 93000 |
| 6 | 4 | 62000 |
| 12 | 2 | 31000 |
| 93 | 2 | 4000 |

The exact sum of basis orbits is 69,200,000. Multiplying by the 7000 core orbits gives 484,400,000,000 canonical-core opposite-space specializations before the geometric line sieve or other field-level filters. This quantifies why straightforward all-type search is expensive. The two order-93 types are codes 412805,460656 and have already been excluded; the order-12 codes are 23430,43751, and the order-six codes are 41686,43776,44901,59401. Exact enumeration source sims/rank3_aut_groups20.cpp, blob 65ef5529cb7f3ba7e9a8b08d60c288889acbf2f3. The explicit semilinear identification is reproducible with sims/rank3_semilinear_codes20.cpp, blob 1102fc8d6770bf1387a19443b8f89327ef76c1e9.

## 4. Faster exact field test

Two optimized versions of the specialization executable preserve the original enumeration and test:

* rank3_highsym20_fast.cpp and rank3_moretypes20_fast.cpp: compute the six 2-by-2 minors of the two fixed shift rows once, then Laplace-expand the four signed minors along the third row. Precompute the 25 pairwise basis-coordinate sums for each half of a B vector. Maintain eight aligned 512-bit live blocks and skip a block forever as soon as it is zero.
* rank3_highsym20_threads.cpp and rank3_moretypes20_threads.cpp: same test, but with thread-local counters and OpenMP over the disjoint basis-orbit indices for each core; the read-only field tables and per-core masks are shared. Each core asserts exact tested mass. This avoids separate-process cache contention.

The bitwise operations are simply the original exact mask intersection, and the final surviving pair check is unchanged. Baseline and optimized runs on the same first ten core orbits for code 23430 both tested 310000 specializations, 49532386 visits, 7 invalid encountered, zero witnesses. The threaded implementation tested first twenty orbits (620000 specializations, 99057879 visits, 8 invalid, zero witnesses). Each range independently checks literal pair masks and signed-minor identities. On the local AVX-512 machine the shared-table threading version was substantially faster than the separate-process version; no timing claim is needed for correctness.

Compile with g++ -O3 -march=native -std=c++17, and add -fopenmp for the threaded driver. The SIMD variants require AVX-512; use the baseline for other CPUs. The complete order-12 run, if achieved, is reported separately. Independent review and external priority confirmation pending.
