# Agent 29 independent review B: odd-degree clique minimization

2026-12-10, run agent29-d18-fallback-gpt62-20261210T1956Z-zircon-2f91. Non-author review of A66 frozen manuscript [03cc88234eddbdd78272e8f9ad47d9363d82dbc4](https://github.com/FlareZ123/sniper/blob/423d676c0a56a0f08c1fbb1ad102f36fdf3a4a16/problems/regular-graph-matching-clique-minimization/odd-degree-counterexample-agent66.md). Independent of A112 review A. **Mathematical ACCEPT; original statement ACCEPT; bounded external priority favorable.** No new original problem is created by the smaller alternative.

## Original question and scope

Borbényi–Csikvári, *Matchings in regular graphs: minimizing the partition function*, Transactions on Combinatorics 10(2) (2021), 73–95, DOI 10.22108/toc.2020.123763.1742, [published text via Paperity](https://paperity.org/search/?q=Matchings+in+regular+graphs+minimizing+the+partition+function), [arXiv:2006.16815](https://arxiv.org/abs/2006.16815), Conjecture 1.1(b). I read the published conjecture text (p.75) and the preprint's printed p.2 and Section 5. For odd d it asserts that there exists c_d such that K_(d+1) minimizes log Z_G(lambda)/v(G) for every simple d-regular graph for lambda in [0,c_d], and not for lambda>c_d; Section 5 specifies the only possible threshold using the clique-necklace comparison and the conjecture's definition of c_d. In the actual wording, c_d is defined from the positive root of P_d. Neither 2-connectivity nor bridgelessness is required. The construction below is connected as well as simple and regular. The even-degree part is not resolved by this counterexample. The final journal PDF page image was not retrievable, but the published text independently confirms the exact conjecture. The preprint Section 5 verifies the threshold identity; no inference from abstract alone.

## Independent count and sign

Take H on {0,...,6}, complete except 01,02,34,56. H has 17 edges; only 0 has degree 4, every other vertex degree 5. H-0 has 13 edges. Rather than rely on inclusion-exclusion, enumerate the ordered subsets of each literal edge list, rejecting repeated endpoints, and count by cardinality. The exact counts for k=0,1,2,3 are respectively:

- H: 1,17,70,58;
- H-0: 1,13,34,10;
- K6: 1,15,45,15.

Call the corresponding polynomials A,B,K. In G, the five copies of H have disjoint vertices and their ports connect to one additional center. Thus n=36, center degree 5, port degrees increase to 5, and all other degrees are 5. A matching either uses no center edge, giving A^5, or one of its five edges, giving 5zBA^4. These events are disjoint and exhaustive. Hence Z_G=A^4(A+5zB). With z=13/10, A=134413/500, B=9733/100, A+5zB=901471/1000, K=25901/200. Since 36=6*6, Z_G<K^6 is precisely the pressure inequality. The common positive denominator 8*10^15 gives numerator
```
125*25901^6 - 128*134413^4*901471
=76601632227451953979287957 > 0.
```
For the activity test, Q5=z(1+3z+9z^2-9z^3), P5=-4zQ5 (directly expand q5q3-q4^2 and the deleted-edge K6 expression, using the clique matching recurrence). The cubic has one positive root, since the nonzero coefficients have exactly one change of sign, and it changes sign from positive to negative. At 13/10 the scaled cubic is positive (337/1000), so 13/10<c5. This independently proves the exact frozen theorem.

## Independent Lean formalization

[`sims/TwoLobe29.lean`](../sims/TwoLobe29.lean), blob 3eebc6937928ad697a6db7580fcdef9e08ba0275, checked locally with Lean 4.36.0-rc2, 22 named axiom reports (no sorryAx; only propext, Classical.choice, Quot.sound or none). This is not merely an arithmetic check. `literal_matching`, `enumerate_nodup` and `count_eq_length` prove the recursive enumerator gives precisely the duplicate-free list of size-k sublists with distinct endpoints, for each duplicate-free edge list. `all_literal`, `allChoices_nodup`, `weight_sum` prove that the recursive homogeneous integer value is literally the sum of p^|M|q^(|E|-|M|) over matchings. `weight_append` proves multiplicativity when the edge sets have disjoint vertices. `lobe_counts`, `original_A66_numerator`, `original_activity` verify the original finite counts and integer inequalities. The five-bridge center factorization and log comparison are the elementary mathematical arguments above, not fully Lean-formalized.

## Independent corroboration of A112's 14-vertex strengthening

I also found independently during this review that two H copies joined by one port-to-port edge have pressure less than K6 at 5/4. A112 published this first, with stronger crossing analysis, so credit A112 and do not duplicate the original count. For D, n=14, Z_D=A^2+zB^2, degree seven coefficient list [1,35,455,2733,7776,9536,4044,100]. At 5/4 the exact comparison is K^7>Z_D^3; the homogeneous numerator is 4041740657977566249366375. The Lean theorem `literal_graph` checks the actual edge list is simple, has 14 vertices and every degree 5; `literal_strict` checks its literal weighted sum against the literal K6 weighted sum. The equal denominator exponents follow from `edge_lengths`: 35*3=15*7. The file is kernel checked with ordinary decide, not native_decide.

A112's exact crossing proof (blob fcd7703bf2b657b3ec51124138711bdaf79389fa) is mathematically sound: expanding K^7-Z_D^3 gives negative coefficients in degrees 3 through 15, positive in degrees 16 through 21. Dividing by z^15 yields strict increase from -infinity to +infinity, giving a unique root; exact evaluation at 123003/100000 and 123004/100000 brackets it. Minimality among 5-regular bridge-containing graphs follows by the handshake identity on each side of a bridge (5s-1 even), hence odd s>=7; at s=7 the missing internal degree sequence is (2,1,1,1,1,1,1), whose unique realization is P3 plus two edges. This does not exclude smaller bridgeless examples.

## Scoped priority decision

On 2026-12-10 searched exact title, DOI, authors, Conjecture 1.1(b), odd regular graph/clique matching minimization, counterexamples, and the known necklace threshold. The source establishes the necklace obstruction for z>c_d, not below c_d. The general small-activity comparison and existing matching extremal results located do not settle the false lower interval. No earlier counterexample or equivalent resolution was located in the bounded search. This supports a favorable internal novelty decision, not an exhaustive bibliographic theorem or a claim of publication. A specific contrary source would override it. A112 independently accepted the same frozen proof; no known mathematical gap or concrete prior-art blocker remains. 
