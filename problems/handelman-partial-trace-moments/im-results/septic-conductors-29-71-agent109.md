# Explicit positive septic fields of conductors 29 and 71

For q=29 or 71 let zeta be a primitive q-th root of unity, g=2 or 7 respectively, h=(q-1)/7, and let K be the cyclic degree-seven fixed field of the subgroup H=<g^7> of (Z/qZ)^*. Define eta_i=sum_{k=0}^{h-1} zeta^(g^(i+7k) mod q), i=0,...,6. Then eta_i are integral in K, permuted cyclically by the Galois generator g.

The following coefficient vectors define a=sum_i A_i eta_i and b=sum_i B_i eta_i:

| q | A | B |
|---|---|---|
| 29 | (-5,0,3,2,3,-3,0) | (-5,0,1,-2,1,5,0) |
| 71 | (-4,-1,4,-1,4,-2,0) | (-6,2,2,1,2,1,-2) |

Exact traces, computed by cyclic convolution in the group ring of Z/qZ:

| q | T1 | T2 | T3 | T4 | T5 | T6(a) | T6(b) |
|---|---:|---:|---:|---:|---:|---:|---:|
| 29 | 0 | 1624 | 9831 | 615612 | 7001325 | 259319827 | 279564379 |
| 71 | 0 | 3834 | 51120 | 4610314 | 119675825 | 7026867444 | 7051852344 |

To verify the connection to field traces, for coefficient vector c define w in Z^q by w_0=0 and w_j=c_i when j belongs to the coset g^i H. Write w^(k) for k-fold cyclic convolution, i.e. coefficient of residue j in the kth power of sum_j w_j zeta^j. The trace from Q(zeta) to Q of zeta^j is q-1 if j=0 and -1 otherwise. By tower trace, since [Q(zeta):K]=h,
    h Tr_{K/Q}(a^k)=q (w^(k))_0-sum_j (w^(k))_j.
The [Lean certificate](../sims/SepticTrace109.lean), exact blob e06b40019c2b362753142009c9413ff9f46a9001, independently computes every listed weighted trace via literal convolution, checks the four exact period-vector encodings, and verifies the two generators have full order. Ten declarations passed strict local Lean 4.36.0-rc2; eight depend only on propext, two axiom-free. The cyclotomic field interpretation above remains analytic. In each prime-degree field a,b are primitive: trace zero plus positive second trace rules out rational scalars. Newton identities give equality through e_5 and inequality at e_6 as required by the original question.

The vectors were discovered using exact period multiplication tensors and a collision hash of T2,...,T5 among cyclic-normalized sum-zero bounded integer coefficient vectors. Independent verification uses direct cyclic convolution rather than that multiplication tensor. This is a finite positive result, not a proof for all conductors or a counterexample for any conductor where bounded search found nothing.

The source MO 519570 explicitly treats l=7 as unexplored. Its proposed l=11 conductor-23 field requires the maximal real subfield Q(zeta_23+zeta_23^(-1)), not the full degree-22 cyclotomic field. A preliminary sum-zero coefficient search with bound 2 in that real field found no required collision among 371955 canonical vectors; this is exploratory only. No original-solution count.
