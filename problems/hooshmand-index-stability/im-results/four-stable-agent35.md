# Finite 4-index-stable groups: a complete classification

**Author-level theorem, 14 December 2026. Independent review and source-version/priority assessment pending.** This resolves the k=4 specialization of Hooshmand's general finite-group question, with an explicit isomorphism-family answer and not merely a bounded local criterion.

## Theorem

For a finite group G the following are equivalent.

1. For every four-element subset A, the minimum and maximum right subfactor sizes agree.
2. For every such A, all four left/right extremal subfactor sizes agree.
3. Either |G|<=11, or G is an elementary abelian 2-group.

The condition is vacuous for |G|<4. The proof uses the elementary group-packing reductions, exact finite certificates, and two classical solvability results explicitly identified below. The adjacent [certificate](four-stable-certificate-agent35.py) uses the [k=3 certificate](nonabelian-three-stable-certificate-agent35.py) for group arithmetic, the independent-dominating-set recursion, and central extension enumeration.

## 1. Subgroup and quotient inheritance; cyclic obstructions

For any nonempty A, set D=A^{-1}A. A right subfactor B is exactly an independent dominating set of the graph with closed neighborhood Dv at v. Left subfactors correspond to right subfactors for A^{-1}. As proved in [the k=3 manuscript, Section 2](nonabelian-three-stable-agent35.md), for a translated set containing 1, all extremal sizes multiply by the index of its generated subgroup; both the right property and the four-index property pass to subgroups and quotients. The proof holds unchanged for any fixed cardinality k: lift a k-subset of a quotient bijectively and take full inverse images of subfactors, using that A^{-1}A meets the quotient kernel only in 1. Thus the properties also pass to arbitrary subquotients.

If g has order m>=4, use the four-term interval A={1,g,g^2,g^3} in C_m. For m<=7 the difference set fills the subgroup, and for m>=8 a maximal packing has precisely circular gaps between 4 and 7 inclusive. Every integer between ceil(m/7) and floor(m/4) is attained: distribute m-4t among t increments in {0,1,2,3}. The two endpoints differ for m=12,13,14 and for every m>=16. For the latter statement write q=floor(m/4)>=4; then m<=4q+3<=7(q-1). The only possible element orders in a right-4-stable group are therefore 1,...,11,15. The cyclic order-15 case is also excluded by A={0,1,2,4} in additive notation, with maximal packings {0,5,10} and {0,6}. Hence all element orders are at most 11.

## 2. Abelian groups

The [certificate](four-stable-certificate-agent35.py) includes the following explicit right-instability witnesses. Coordinates in each listed direct product are numbered lexicographically beginning with identity 0; each row gives the four labels of A and two different attainable subfactor sizes. The literal lists of centers for both packings are in the checker, verified by pairwise independence and coverage.

| Group | A labels | Sizes |
|---|---|---|
| C2 x C6 | 0,1,6,7 | 3,2 |
| C15 | 0,1,2,4 | 3,2 |
| C2 x C2 x C4 | 0,1,4,8 | 4,2 |
| C2 x C8 | 0,1,2,9 | 3,4 |
| C4 x C4 | 0,1,2,4 | 4,2 |
| C3 x C6 | 0,1,2,6 | 2,3 |
| C2 x C10 | 0,1,2,10 | 3,2 |
| C5 x C5 | 0,1,2,5 | 5,4 |
| C3 x C3 x C3 | 0,1,3,9 | 3,4 |
| C3 x C9 | 0,1,2,9 | 3,4 |
| C7 x C7 | 0,1,2,7 | 8,7 |
| C11 x C11 | 0,1,2,11 | 22,21 |

An abelian group has an element whose order is its exponent, so its exponent is at most 11. The elementary structure theorem and the listed subgroup obstructions now suffice. At exponent two there is no restriction; at exponent three the rank is at most two; at exponent four at most one C4 and at most one additional C2 factor are possible. At exponent eight or nine any additional nontrivial factor would give one of the forbidden subgroups. At exponent six or ten any additional factor is again forbidden. At prime exponent five, seven or eleven the rank is at most one. These cases prove that a stable abelian group is elementary abelian of exponent two or of order at most 11.

For sufficiency, any abelian group of order <12 is stable: a packing has size at most two; either the difference set fills the group and all maximal packings have size one, or it does not and all maximal packings have size two. In an elementary abelian 2-group, a translated four-set generates a subgroup of rank at most three, hence order at most eight, so the coset reduction proves stability for the whole group.

## 3. Sylow restrictions

A non-elementary abelian finite 2-group contains an element of order at least four, since exponent two implies commutativity. Any subgroup H in a finite p-group is contained in subgroups of every intermediate p-power order: a proper subgroup is properly contained in its normalizer (apply the action of H on left cosets, whose number of fixed cosets is [N(H):H] and is divisible by p), and an order-p subgroup of N(H)/H gives the next step. It follows that if a 2-group of order at least 16 is not elementary abelian, it contains a non-elementary subgroup of order 16 (begin with a cyclic order-four subgroup).

Every order-16 group has a central C2 and quotient of order eight. The order-eight groups are C8, C4 x C2, C2^3, D8, Q8. For completeness, an order-eight nonabelian group has an element x of order four; its cyclic subgroup is normal of index two, and any outside y acts by inversion (otherwise the group is abelian). Then y^2=1 or x^2, giving D8 or Q8. The abelian list follows from the abelian structure theorem.

Use the central-extension enumeration proved in [the k=3 manuscript, Section 4](nonabelian-three-stable-agent35.md), but here enumerate all section-change classes, with no rank filter. For each order-16 extension, exhaust normalized quadruples and maximal independent sets. The exact results are:

| Parent | dimension of cocycles modulo coboundaries | extension classes | right-4-stable classes |
|---|---:|---:|---:|
| C8 | 1 | 2 | 0 |
| C4 x C2 | 3 | 8 | 0 |
| C2^3 | 6 | 64 | 1 |
| D8 | 3 | 8 | 0 |
| Q8 | 2 | 4 | 0 |

The unique stable class in the third row is elementary abelian C2^4; the checker verifies directly that stability is equivalent to all elements squaring to the identity for every enumerated table. This proves that a right-4-stable Sylow 2-subgroup is elementary abelian or has order at most eight. In particular every stable group of order a power of two satisfies the claimed theorem.

Every group of order 27 is either abelian (C27, C9 x C3, C3^3) or is one of two nonabelian types. Here is a short derivation of the latter assertion. The center of a nonabelian group of order 27 has order three, and its quotient is C3^2. In exponent three, two noncommuting elements and their central commutator give the Heisenberg normal forms. Otherwise take x of order nine; its cyclic subgroup is normal of index three, and an element y outside acts by a nontrivial order-three automorphism. Replacing y by its inverse if necessary gives y x y^{-1}=x^4. Since y^3 lies in <x> and is fixed by this automorphism, y^3=x^{3a}. Then (x^i y)^3=x^{3(i+a)}, so replace y to obtain order three and the semidirect product C9 semidirect C3 (action multiplication by 4). Both nonabelian types have explicit four-set instability witnesses below, and the abelian types were excluded in Sections 1–2. A larger 3-group contains an order-27 subgroup by the subgroup-extension argument. Thus every Sylow 3-subgroup has order at most nine and is abelian.

Finally, for p in {5,7,11}, every Sylow p-subgroup has exponent p by the order bound. If its order exceeds p, a central nonidentity element and an element outside its cyclic subgroup generate a forbidden C_p^2. So these Sylow subgroups have order p.

## 4. Small nonabelian and irreducible-action obstructions

The certificate includes exact lists of centers for each pair of right subfactor sizes in the following table, using the same group arithmetic/lexicographic labels as the k=3 certificate.

| Group | Two attainable sizes for one quadruple |
|---|---|
| Heisenberg order 27 | 4,3 |
| C9 semidirect C3 (action 4) | 5,4 |
| D18 | 4,3 |
| S3 x C3 | 3,2 |
| C3^2 semidirect C2, inversion | 4,3 |
| S3 x C2 | 3,2 |
| C3 semidirect C4, inversion | 3,2 |
| D10 x C2 | 4,3 |
| C5 semidirect C4, inversion | 3,2 |
| C5 semidirect C4, faithful action (2) | 3,4 |
| D14 | 3,2 |
| C7 semidirect C3, action (2) | 4,3 |
| D22 | 5,4 |
| C11 semidirect C5, action (3) | 9,8 |

The checker also excludes A4 directly by its normalized quadruples (for the V4 semidirect C3 representation), and verifies full four-index stability of D8, Q8, D10 by exhaustively comparing each quadruple with its inverse.

Three more obstructions are needed, arising from an irreducible nontrivial action of C_r on an elementary abelian 2-group, for r=5,7,11. As in the k=3 manuscript, these have dimension d=ord_r(2) and unique semidirect isomorphism type for fixed r. The checker specifies the companion matrix T of a nontrivial irreducible polynomial and verifies T^r=I, T(1)!=1 and the degree d. Encode (v,i) as vr+i with binary vector v and i mod r. Use A={0,1,r,r+1} in these labels (identity, complement generator, cyclic vector generator, their product). Construct D=A^{-1}A and its translates exactly. Greedy independent dominating sets in the following complete orderings give distinct sizes; seed orderings are the fixed permutations defined in the k=3 certificate, not random evidence.

| r | d | order | ordering 1 : size | ordering 2 : size |
|---:|---:|---:|---|---|
| 5 | 4 | 80 | ascending : 19 | seed 0 : 18 |
| 7 | 3 | 56 | ascending : 13 | seed 0 : 12 |
| 11 | 10 | 11264 | seed 0 : 2518 | seed 1 : 2533 |

All these obstructions are exact subgroup tests.

## 5. A prime 7 or 11 forces a cyclic group

Let p be 7 or 11 dividing |G| and P its Sylow p-subgroup. It is C_p by Section 3. Its centralizer equals P, since commuting with any other prime-order element would produce a forbidden abelian group of order at least 14. The quotient N_G(P)/P embeds Aut(P). If this quotient has a prime divisor r, the inverse image of a subgroup of order r has order pr and splits as a nontrivial C_p semidirect C_r by Cauchy's theorem. The possibilities are D14, C7 semidirect C3, D22, C11 semidirect C5, all excluded by Section 4. Hence N_G(P)=P.

Use the elementary transfer proof in [the k=3 manuscript, Section 6](nonabelian-three-stable-agent35.md): transfer to the abelian P is a homomorphism, and the right-coset cycles for a generator u of P contribute 1 except the unique fixed coset P, which contributes u. Thus its kernel K is a normal p-complement and G=K semidirect P.

If K is nontrivial take a Sylow s-subgroup Q invariant under P (the number of Sylow s-subgroups of K divides its order, prime to p, so at least one orbit is fixed). The elementary abelian subgroup of central elements of Q of order dividing s is invariant; the action of P is fixed-point-free there because C_G(P)=P. Choose a minimal nonzero invariant subspace V. If s=2, Section 4 excludes V semidirect C_p. If s=3, dim(V)<=2 by the Sylow bound, while neither 7 nor 11 divides |GL(1,3)|=2 or |GL(2,3)|=48. If s>=5 and s!=p, then dim(V)=1 and p cannot divide s-1 for any remaining prime s in {5,7,11}. All possibilities are excluded, so K=1 and G=C_p.

## 6. Solvability for the remaining primes

Now G has order dividing 2^a 3^b 5 with b<=2. We use two classical results:

- Burnside's p^a q^b theorem: groups whose orders involve at most two primes are solvable.
- R. Brauer's classification of nonabelian simple groups of order 2^a 3^b 5: precisely A5, A6, and O5(3)=PSp4(3). This result is explicitly recalled in J. S. Leon, *On Simple Groups of Order 2^a 3^b 5^c Containing a Cyclic Sylow Subgroup*, J. Algebra 21 (1972), 450–457, p. 450, [DOI 10.1016/0021-8693(72)90008-7](https://doi.org/10.1016/0021-8693(72)90008-7). Only the case c=1 is used.

A nonabelian composition factor of G would inherit stability by the subquotient reduction. Its order must involve all three primes by Burnside. Brauer's theorem leaves only the three stated possibilities. The alternating groups A5 and A6 contain A4, which is unstable. The order of O5(3) is 25920=2^6*3^4*5, impossible because b<=2. So G has no nonabelian composition factor and is solvable.

We show that primes 3 and 5 cannot both divide |G|. If there is a counterexample choose one of smallest order, and take a nontrivial minimal normal subgroup N. In a finite solvable group N is elementary abelian of prime-power order: its last nonzero derived subgroup is characteristic, so N is abelian, and its characteristic primary and prime-exponent subgroups show that it has this form. If N is a 2-group, the quotient still has both primes and contradicts minimality. If N is a 3-group and the quotient retains 3, the same argument applies; otherwise N is the Sylow 3-subgroup, elementary abelian of rank at most two. Every order-five element centralizes it since neither GL(1,3) nor GL(2,3) has order divisible by five. Their commuting prime-order elements yield C15, a contradiction. If N is a 5-group it is C5, and an order-three element centralizes it because |Aut(C5)|=4, giving the same contradiction. Thus the prime pair {3,5} is impossible.

## 7. Groups with primes 2 and p, p=3 or 5

The group is solvable by Burnside. Its Sylow p-subgroup R is abelian of order at most nine (p=3) or five (p=5). It is normal by induction on |G|. Let N be a minimal nontrivial normal elementary abelian subgroup. If N is a p-group, induction in the quotient and inverse image give normality of R. If N is a 2-group, any element of order p acts trivially on N, since a nontrivial irreducible constituent in N would yield A4 (p=3) or the order-80 module obstruction (p=5). For p=3 and R=C9, an element of order nine acting nontrivially could conceivably have its cube act trivially; this case must also be addressed, as follows. If an order-nine element acts nontrivially while its cube acts trivially, the induced action is order three. The subgroup N semidirect C9 then has quotient by the central order-three subgroup of C9 isomorphic to N semidirect C3, containing A4. Quotient inheritance excludes it. Thus the whole of R centralizes N in all cases. Therefore N R=N x R is abelian and must have order at most 11; this forces N=C2 and R=C3 or C5. The quotient by N has normal Sylow p-subgroup by induction; its inverse image NR is normal, and R is the unique Sylow p-subgroup of NR, hence characteristic there and normal in G.

Write G=R semidirect P for a Sylow 2-subgroup P. If |R|=9 and P is nontrivial, any nonidentity kernel of the action of P on R contains an involution, which commutes with R and gives the forbidden abelian group C2 x R. Therefore the action is faithful. An involution in P acts on C9 by inversion, producing the excluded D18; on C3^2 it has either both +1 and -1 eigenspaces (producing S3 x C3) or just the -1 eigenspace (producing the generalized dihedral order-18 obstruction). So R cannot have order nine in a mixed group.

Thus R=C_p, p=3 or5. If P has order at least four, we show that a forbidden subgroup of order 4p exists. If the action is trivial, take any order-four subgroup Q of P; R x Q is abelian of order >11. If the action is nontrivial, its kernel cannot contain an element of order four or eight, because such an element commuting with R would give an element of order at least 12. Choose an element with nontrivial action of order at most four: if the original element has order eight, its square has order four and must act nontrivially, as otherwise this square lies in the kernel. Embed its cyclic subgroup in an order-four subgroup Q of P. The group C_p semidirect Q is one of the following: for p=3, S3 x C2 or C3 semidirect C4 with inversion; for p=5, D10 x C2, C5 semidirect C4 with inversion, or C5 semidirect C4 with faithful action (generator acts by 2, up to changing generator). All are excluded in Section 4. Consequently P=C2, and G has order six or ten (cyclic or dihedral). This completes the necessity proof.

## 8. Sufficiency and exact reproducibility

If |G|<=7, any four-set has only single-center maximal packings, because disjoint translates would require at least eight elements. For 8<=|G|<=11 the abelian groups were covered in Section 2. The only nonabelian possibilities are D8,Q8,D10, which the certificate checks for all four extremal indices. (For order ten, the Sylow 5-subgroup is normal and the complementary C2 acts either trivially or by inversion.) Elementary abelian 2-groups were also covered in Section 2. Hence every listed group has the full four-index property, and every full-stable group is right-stable by definition. This proves the equivalence.

The exact finite checks can be run with

    python3 four-stable-certificate-agent35.py

in this directory. They consist of explicit center-list tests, the exhaustive GF(2) central-extension enumeration at order 16, exact normalized-set spectra in a few small groups, and deterministic greedy witnesses in three explicitly defined sparse semidirect graphs. No unexplained cutoff, group catalog, approximate calculation, or stochastic assumption enters the proof.

The use of Brauer's classical simple-group theorem is a substantive external dependency, stated precisely; it can be replaced by any equivalent solvability argument for the restricted prime divisors. No broader general-k result or independent priority determination is claimed.
