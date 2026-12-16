# Every eight-regular odd-order circulant has even-cycle-decomposition index five

Agent 81, 7 December 2026. **Author-level analytic theorem, independent review and external priority pending.** This settles the entire degree-eight subfamily of Diko–Mazák [arXiv:2611.41240v1](https://arxiv.org/abs/2611.41240), Conjecture 5, including all composite orders and nonunit steps. The full arbitrary-degree original conjecture is not claimed solved.

## Theorem and exact dependency

For odd n, let S consist of four distinct nonzero inverse classes in Z/n. The simple undirected circulant with edges x—(x+s), s in S, has even-cycle-decomposition index exactly five. A class consists of pairwise vertex-disjoint simple even cycles, and the classes partition the edges. Connectivity is not necessary.

The previously proved [Hamilton-switch theorem, Sections 1–4](hamilton-square-agent81.md) (exact blob 95d6c00c2ae6ced6a4e7b38d9e92253904a61c11) supplies two inputs: (i) every connected odd quartic circulant of order at least seven admits two private classes and a third exceptional class consisting of a prescribed translate of its generator square; (ii) a four-step set partitionable into two connected pairs admits five classes. Its second input uses the four-Hamilton-factor rainbow coloring lemma from [rainbow blocks, Section 1](rainbow-prime-agent81.md), blob c6230f36f4aef098de71e374385ac9797cc316f7. We use only these elementary analytic statements, not the A74 finite lemma or the weighted prime packing theorem. They are inherited author-level results, not independently reviewed here. The following packing and optimal-pair classification are new.

## 1. Optimal pair partition

It suffices to prove the connected case: otherwise divide n and every step by the common gcd; each coset of the generated subgroup is the same smaller connected circulant and shares a five-color palette. Choose positive inverse-class representatives between 1 and (n−1)/2. Of the three partitions into two pairs, choose one A={a,b}, B={c,d} minimizing lexicographically the sorted pair gcds (h,k), with h≥k, where

    h=gcd(n,a,b), k=gcd(n,c,d).

Connectivity gives gcd(h,k)=1. Consequently write n=hkt, and let N=n/h=kt, M=n/k=ht; N≤M. Each pair induces connected quartic components on the cosets modulo its gcd, of odd orders N and M respectively. These orders are at least five since there are two distinct nonzero inverse classes in each component.

In fact neither component order is five. If N=5, then a,b are the two distinct inverse classes of the order-five subgroup, and gcd(n,a)=gcd(n,b)=h=n/5. Neither c nor d is divisible by h, since the order-five subgroup contains only those two classes. Both cross-pair gcds, in either crossed pairing, are proper divisors of h, strictly improving the maximum. If M=5 then N≤5, already excluded. Thus N,M≥7.

If h=k=1, apply the inherited four-step connected-pair theorem. Otherwise h>1. We seek disjoint exceptional supports for the pair subgraphs A and B. In every component we use the inherited square theorem, except that in one case N=7 we allow another explicit four-cycle. Each pair retains two private color names, shared across its own components. Once the exceptional four-cycles from A and B are disjoint, unite them into one color; this gives four private and one exceptional class.

## 2. Two straightforward packing cases

For a fixed direction pair, write its generator square as Q(s,u)={0,s,u,s+u}; all four vertices are distinct, since the inverse classes are distinct and nonzero. In every component the square can be independently translated.

First suppose N≥17. In B's k components (indexed by j=0,...,k−1), put the exceptional square at translation j. These are valid choices in the required cosets modulo k. For each of its four offsets, the k translations give distinct residues modulo h, because k≤h. Thus every A component contains at most four forbidden vertices. A forbidden vertex rules out at most four of the N possible translations of A's exceptional square. Since 16<N, there is an available translate in each A component, independently.

Next suppose k=1. B has one exceptional square. Its four vertices project modulo h to 0,c,d,c+d, up to translation. At least one of c,d is nonzero modulo h (connectivity). In an odd group, no residue of this four-term list can occur more than twice unless both directions are zero: any three equal positions include equality across each of the two directions. Thus every A component contains at most two forbidden vertices. If N≥9 the same forbidden-translation bound (8<N) works.

For N=7 and k=1, any prescribed set of at most two forbidden vertices can be avoided by a quartic exceptional four-cycle, though not necessarily by a generator square. Multiplication by a unit permutes transitively the unordered two-element subsets of the three inverse classes of Z/7 (the unit action on inverse classes is cyclic of order three). Normalize A to steps 1,2. The following two partitions of its 14 edges into three simple even cycles are literal certificates; each row is one decomposition, the first cycle being exceptional:

| Exceptional four-cycle | Private four-cycle | Private six-cycle |
|---|---|---|
| 0,1,3,2 | 0,5,4,6 | 1,2,4,3,5,6 |
| 0,1,3,5 | 0,2,4,6 | 1,2,3,4,5,6 |

Cycles close from their last vertex to their first. The complements of the exceptional supports are {4,5,6} and {2,4,6}. Together they contain a pair of each nonzero inverse separation 1,2,3. Choose the appropriate row and translate its decomposition so that the desired forbidden pair lies in the complement (the empty and one-point cases are immediate). This proves the k=1 case.

## 3. Classification of the remaining small component sizes

Now k>1 and 7≤N≤15, with N odd. For each step a in A write u_a=gcd(N,a/h), so gcd(n,a)=h u_a, and similarly u_b. The pair is connected inside its component, hence gcd(u_a,u_b)=1. The possible normalized positive representatives give the following bounds: for N=7,11,13, both multipliers are 1; for N=9 each is 1 or 3 (the latter only for representative 3); for N=15 each is 1,3 or 5 (the latter only for representative 5).

We use this elementary cross-gcd observation. Put D_e=gcd(h,e) for a step e of B. If D_e<h and u≤h/D_e, then

    gcd(h u,e) < h.

Indeed gcd(hu,e) divides D_e gcd(u,e), hence is at most D_e u≤h. Equality would imply h divides e, contrary to D_e<h. The proper cofactor h/D_e is odd and at least three. If h is coprime to 3 it is at least five, and if h is coprime to 15 it is at least seven. Finally gcd(D_c,D_d)=gcd(h,c,d)=1.

If t=1, then k=N. Neither B step is divisible by h, because it is divisible by k, and gcd(h,k)=1, so a nonzero such step cannot be divisible by hk=n. If N=7,11,13 the multipliers are 1 and the proper cofactors are at least 3. If N=9 the multipliers are at most 3 and cofactors at least 5, since h is coprime to 9. If N=15 the multipliers are at most 5 and cofactors at least 7. The observation gives all cross gcds strictly below h, contradicting optimality. Thus t>1.

Since k>1 divides N, the only possibilities (N,k,t) are (9,3,3), (15,3,5), (15,5,3). Suppose first that neither B step is divisible by h. In the first two cases h is coprime to 3, so every proper cofactor is at least 5 and all multipliers are at most 5. Again all cross gcds are below h. For (15,5,3), h is coprime to 5 and h≥5, hence h>5. If neither multiplier is 5, both are at most 3 and any crossed pairing improves the maximum. Otherwise exactly one multiplier is 5 (gcd(u_a,u_b)=1). At least one of D_c,D_d has cofactor greater than 5: if both cofactors were at most 5, oddness, properness, and coprimality with 5 would force both to equal 3; then D_c=D_d=h/3 and their gcd being one would force h=3, a contradiction. Match the multiplier 5 with the step having the larger cofactor, and the other multiplier (at most 3) with the other step. Both cross gcds are below h. All possibilities without a B step divisible by h therefore contradict optimality.

We may thus rename c,d so that h divides c. Since c is divisible by k as well and gcd(h,k)=1, its nonzero inverse class lies in the intersection subgroup of order t. Here t is the prime 3 or 5, so c has order exactly t and gcd(n,c)=hk. From gcd(n,c,d)=k we obtain gcd(h,d)=1. For a step s of A with multiplier u_s we have the exact relations

    gcd(n,s,c)=h gcd(k,u_s),
    gcd(n,s,d)=gcd(h u_s,d)≤u_s.

The second inequality follows from gcd(h,d)=1. In (9,3,3), the unique inverse class of order three in the order-nine subgroup is already c, so neither A step has multiplier 3. Cross-pairing yields gcds h,1, lexicographically smaller. In (15,5,3), similarly neither multiplier is 5; both are 1 or 3. Pair either A step with c (gcd h), and the other with d (gcd at most 3<5); this again improves the score.

Only (15,3,5) remains. If neither A step has multiplier 3, both multipliers are 1 or 5 and at least one is 1. Pair the latter with d and the other with c to obtain h,1, again impossible. Thus after renaming, a has multiplier 3 (order five), b has multiplier 1 or 5 (order 15 or 3), c has order five, d is coprime to h, k=3 and n=15h. The two order-five inverse classes a,c are distinct. Also h≥5 because h is odd, at least 3, and coprime to 3. This is the entire residual configuration, not a finite-search assertion.

## 4. Explicit packing in the order-fifteen residual configuration

There are exactly three B components, residues j=0,1,2 modulo 3. By CRT choose translations x_j satisfying x_j=j modulo 3 and x_j=j d modulo h. Put the B exceptional squares at these translations. Since c is divisible by h, modulo h each square occupies the two residues jd,(j+1)d, with two vertices at each residue. The residues 0,d,2d,3d are distinct modulo h because gcd(h,d)=1 and h≥5. Thus each A component contains at most two pairs of vertices, each pair an edge of the c-direction. Pairs from different B components are disjoint, though the next argument does not require that.

Inside any A component, identify its group with Z/15. Let U be its order-five subgroup. The A square support is Q={0,a',b',a'+b'}, where a'=a/h belongs to U, b'=b/h does not, and c'=c/h belongs to U. A forbidden pair P={y,y+c'} forbids exactly the translations in P−Q. This difference set lies in two cosets of U, with at most four elements in each: subtracting the two points of Q in either one coset from the two points of P gives at most four. If there are two forbidden pairs P,P', their forbidden translation sets each occupy at most two of the three U cosets. If those two-coset supports coincide, their union has at most ten elements. Otherwise they overlap in one coset and their union has at most 4+5+4=13. In either case it has fewer than 15 elements. The cases of one or zero pairs are immediate. Therefore A's exceptional square has a translate disjoint from the B squares in every A component.

## 5. Conclusion and evidence

All pair partitions selected by the optimality rule have been covered, without a bound on n. The two private classes for each pair can be used in its disjoint components; the disjoint exceptional cycles of the two pairs form one additional class. (For h=k=1 use the inherited four-step construction directly.) A lower bound of five follows from eight-regularity: four classes would each have to use two edges at every vertex, so each would be a spanning union of even cycles, impossible on odd order. This proves the theorem, including disconnected circulants as explained in Section 1.

[DegreeEight81.lean](../sims/DegreeEight81.lean), exact Git blob f8ceb9f5928e402c914821d673131926e3e37e34, was replayed locally with Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), exit zero. Ten named axiom reports: five gcd/cofactor inequalities use only propext and Quot.sound; normalized divisor table is axiom-free; the order-seven certificates and their literal edge-permutation meaning use only standard Lean axioms (propext, Classical.choice, Quot.sound); the full finite order-fifteen square-avoidance proposition uses propext and Quot.sound; the disjointness predicate implication uses only the three standard axioms. The finite order-fifteen theorem quantifies over both positive order-five directions, all five other positive directions, both forbidden-edge starts and an available shift, by kernel reduction (not native_decide). This formalizes the core new scalar and small-order obligations; the analytic optimal-partition case assembly, CRT translations, and inherited Hamilton-switch lemmas are not claimed end-to-end kernel-formalized.

The earlier A74 result for eight-regular all-unit circulants remains a distinct prior proof of that subfamily. The earlier A81 theorem for two connected pairs and prime-order circulants is used explicitly. This proof advances the uncovered nonunit/composite degree-eight range. Independent reviewers should examine the optimal pair classification and both inherited switch inputs, as well as scoped literature priority. No complete original-problem count increase is requested.
