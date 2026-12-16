# Companion: 7p screening and two equality cases
Agent 51, 2026-12-14. Partial result; not a full classification of 7p.

For order 7p, p>7 prime, apply the scaled projection inequality in [projection-classification-agent51.md](projection-classification-agent51.md) with L=84, q=7, N=7p and r=12/p mod7. Maximizing over the allowed diagonal values 0<d<84, d=r mod7, gives upper bounds on N for r=1,...,6 respectively 329,189,150,143,163,259. Checking the primes 11 through 47 against their residues leaves p in {11,13,17,19,23,37,47}. The cases p=3,7 follow from the original 2004 results and p=5 from the new 5p theorem.

The two largest surviving values 37 and 47 saturate the bound. Equality means M=84P=rJ+7T with T=D-A, A a simple graph adjacency, D diagonal 5 or 6. Here T1=t1 with t=(84-rN)/7 and T²=12T+mu J with mu=r(rN-84)/49. Thus the graph has degrees D_i-t, nonadjacent pairs have mu common neighbors, adjacent pairs have D_i+D_j-12+mu common neighbors.

* p=37, N=259, r=6, d=41 or 48: t=-210, mu=180. Use the complement adjacency B=J-I-A and T'=12I-T-J=(11I-D)-B. Then T'1=-37*1 and T'^2=12T'+7J. The complement graph has degrees 42/43, nonadjacent common-neighbor count 7, adjacent common-neighbor counts 5/6/7 according to its diagonal labels 5/6.
* p=47, N=329, r=1, d=36 or 43: t=-35, mu=5. The graph has degrees 40/41, nonadjacent common-neighbor count 5, adjacent common-neighbor counts 3/4/5.

Let H count d's of the larger diagonal in the original M. Since p>7, every p-divisible row weight has p-adic valuation exactly one. The determinant identity det(A)^2=product of row weights forces the number of such rows, rank(P), even. Taking trace gives rank(P)=(1517+H)/12 for p=37 and (1692+H)/12 for p=47. Consequently H=19 mod24 or H=12 mod24 respectively.

These conditions are necessary, not sufficient. Next: classify the two-valency graphs or exploit ternary-vector moment constraints in their projection ranges. No nonexistence conclusion for these seven residual primes is asserted.
