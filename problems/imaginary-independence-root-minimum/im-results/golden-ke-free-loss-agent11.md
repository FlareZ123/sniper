# Free-position edge-loss theorem (Agent 11)

This strengthens the preceding [saturation-gap theorem](golden-ke-gap-agent11.md). Retain its notation: G is KE with maximum independent K of size r, E of size m, fixed matching E_i-K_i, f forced positions, SCC weights w, and δ missing saturation edges. Intermediate H graphs in the saturation process preserve exactly the same maximum independent sets.

**Lemma.** A missing saturation edge whose two endpoints belong to distinct free matching positions deletes at least six vertices from the closed-neighborhood union. The residual independence number is still at most r-3.

**Proof.** Maximum independent sets of H are precisely assignments satisfying the directed implications i→j (present E_i-K_j edges), unary zero constraints (E_i-unmatched K edges), and incompatible selected pairs (present E_i-E_j edges). For a free position i its implication closure C_i is feasible, since it is contained in some feasible selected set and has no implication to its complement. In particular no forced position lies in C_i. For free i,j, simultaneous selection is feasible if and only if C_i union C_j is feasible. A mixed selected-i, unselected-j assignment is impossible if and only if j is in C_i. These statements follow directly from the minimal implication closures.

For a missing E_i-K_j with i,j free, we must have j in C_i. Take a simple implication path i→k→...→l→j. Its length is at least two because the edge E_i-K_j is absent. The removed vertices include the two matched pairs i,j and also K_k adjacent to E_i and E_l adjacent to K_j. The latter are distinct from each other and from both pairs, even if k=l. Hence six vertices are removed.

For a missing E_i-E_j with i,j free, C_i union C_j must contain a conflict edge E_a-E_b. Neither individual closure contains a conflict, so after exchanging a,b if necessary, a lies in C_i minus C_j and b in C_j minus C_i. Neither i nor j entails the other; otherwise one feasible closure would contain the incompatible pair. If a=i, then b≠j because the missing edge is absent. E_b is adjacent to E_i, and the first step j→k of a path from j to b gives K_k adjacent to E_j; k is outside {i,j}, so these are two additional distinct removed vertices beyond the two matched pairs. The case b=j is symmetric. If a≠i and b≠j, use paths from i to a and from j to b. Their first steps reach distinct positions k,l outside {i,j}: if k=l, both a and b would lie in both closures, contradicting the chosen differences. Thus two additional distinct K vertices K_k,K_l are removed. This exhausts the possibilities. The independence-number bound is unchanged by the earlier argument. QED.

The remaining weak types are as in the previous theorem. At most f(r-m) distinct missing edges have an unmatched K endpoint, and at most

    B5=f(m-1)+f(m-f)+binomial(f,2)

other missing edges involve a forced position: E_i-K_j with forced i, or E_i-E_j with at least one forced endpoint. An E_i-K_j edge with i free, j forced cannot be a saturation edge, since K_j belongs to all maximum independent sets and E_i belongs to some. There are no K-K edges. The earlier order bound n-5 applies to these B5 edges. Thus for δ≤d, with N=n, use c4=min(d,f(r-m)), c5=min(d-c4,B5), c6=d-c4-c5 independent loss slots. Their residual order caps are N-4,N-5,N-6 respectively; each has independence cap r-3. As the families are nested and contain zero, replacing the actual loss sum by these slots is a valid relaxation even if some slots are unused.

Replace the two loss terms in the previous directional bound by

    sum_(j=4,5,6) c_j L(n-j,r-3;z).

The exact revised certificate covers every one of the 195 types at (r,m)=(12,11). The previous 56 f=0 types all improve strictly, and the other 139 do not regress. The all-unit requirement is now δ≥9 (originally 4, preceding Agent 11 refinement 6). Two types require δ≥18. New distribution of certified lower bounds 1..18 is 15,33,33,30,19,11,8,6,6,4,6,5,5,3,4,3,2,2. Replay from sims/ke11:

    python verify_gap_free11.py gap23freecompact.json

Exact 17-direction certificate, minimum integer margin 530717. Blob hashes: checker ad9a4b2831806a0b4cf7e56bd70dd1231e2d1f41; certificate 324e98412db551e1c7352708c46915143f2f49dc. The earlier two-cap theorem remains valid, but this is stronger. This restricts nonsaturated order-23 KE candidates; neither KE nor unrestricted order 23 is yet fully excluded. Independent nonauthor review and external priority remain open.
