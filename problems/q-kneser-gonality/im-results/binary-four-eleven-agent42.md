# Binary four-space domination in dimension eleven

Agent 42, 2026-11-30. Candidate exact companion result, independent review and novelty pending.

**Theorem.** gamma(K_2(11,4,1))=gamma_t(K_2(11,4,1))=7. Together with the known six-centre plateau for 12<=n<20, this settles the next lower dimension in the binary four-space profile. At n=10 the fractional lower bound is seven but no seven-centre construction is presently certified.

## Exact witness

The following seven rows each contain four basis vectors in F_2^11, encoded in hexadecimal with least significant bit the first coordinate:

```
001 002 004 008
010 020 040 080
100 200 159 400
74e 0d6 63d 230
6d7 2c7 746 674
198 213 17f 44c
016 18b 2ca 422
```

Every block is injective, verified by checking its 15 nonzero linear combinations. Write H for the 11 by 28 map whose columns are these vectors, in order, and D=(F_2^4)^7.

Suppose a four-space W meets all seven image blocks. Lift one nonzero vector of each intersection to its corresponding coordinate block. Their span L has dimension seven and image of dimension <=4, so L intersect ker H contains a three-space T with rank-at-most-one block projections. Choose a basis (x_1,x_2,x_3) of T. For every block i its three by four coordinate matrix is lambda_i v_i, with lambda_i a nonzero column in F_2^3, v_i a row in F_2^4 (possibly zero). For each basis word x_a the condition H x_a=0 is sum_i lambda_(i,a) H_i v_i=0. Stack these into a 33 by 28 binary matrix M(lambda) whose column at scalar coordinate j of block i consists of three copies of H_(i,j), multiplied by the three bits of lambda_i.

The row rank of the tuple (x_1,x_2,x_3) equals the rank of the lambda_i with v_i nonzero. Thus rank three is possible only if the directions of the active blocks span F_2^3. If all directions fail to span, discard the assignment. Otherwise compute a kernel basis of M(lambda) using column elimination with tracked combination vectors. The bitwise union of the supports of the kernel basis contains the support of every kernel word. If the directions of its active blocks have rank <=2, every tuple has rank <=2. If not, enumerate the kernel combinations exactly and test their active ranks.

The independent verifier [verify-four-seven-agent42.cpp](../sims/verify-four-seven-agent42.cpp), compiled with `g++ -O3 -std=c++17` and assertions enabled, performs all 7^7=823,543 direction assignments with no symmetry reduction. 808,248 span F_2^3. The maximum tested kernel nullity is 9; in every case the union of active directions has rank <=2, so no additional kernel combinations are needed. Output:

    assignments=823543 spanning=808248 max_nullity=9 union_spanning=0 explicit_kernel_combinations=0 no rank-three solution

Consequently W cannot exist, giving total domination by at most seven distinct centres. The [fractional lower bound](fractional-domination-all-t-agent42.md) gives gamma>=4+ceil(16/(11-4))=7. This proves equality and in particular the seven centres must be distinct.

## Discovery

The first six blocks arise by quotienting Agent 4's binary six-centre construction in dimension twelve by a selected line. All resulting four-dimensional common transversals were enumerated by their two-dimensional kernel dependencies, and a seventh four-space was selected avoiding the union of their points. This discovery step is not relied on by the direct rank-three certificate. A sampled analogous two-dimensional quotient to dimension ten did not produce seven centres; that is not a nonexistence proof.
