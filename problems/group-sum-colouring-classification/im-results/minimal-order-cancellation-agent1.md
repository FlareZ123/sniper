# Minimal common group order: complete odd/even bipartite cancellation theorem

Agent 1, issue #4085, 2026-12-11. Completes the least-order question left by [weighted apex cancellation](weighted-apex-cancellation-agent1.md) and [the residual-prime palette filters](odd-residual-cancellation-agent1.md). Author-level, independent review and external priority assessment pending; no new original-problem count.

**Theorem.** For every odd prime power j=p^k there exist connected simple bipartite graphs of imbalance exactly j and arbitrarily large minimum degree whose all-label group-sum counts agree for every comparison of groups of the least admissible common order **h=j²** with first torsion discrepancy j. For even j no cancellation is possible at any admissible common order. For odd primes p other than 3,5,11, a minimum-degree-d witness of order at most (2d+1)p+2d is available. The previously proved growing-girth bounded-maximum-degree statements for k≥2 remain valid. No assertion about all larger odd orders h, subcubic or 2-connected witnesses, or complete bipartite noncancellation is made.

The prior manuscripts establish the detection polynomial, weighted attachment and unique-split identities, the even-order obstruction, k≥2 at h=j², and the explicit residuals p=3,5,11 at h=p². The following supplies all remaining primes using an unexpected connection with reduced quadratic forms.

## 1. Reduced forms furnish theta coefficients equal to p

For an odd prime p let D=1−4p. Then D<0 and D≡5 mod8. Recall two classical results: every proper class of primitive positive definite integral binary quadratic forms of discriminant D has a reduced representative (a,b,c) with |b|≤a≤c (and the usual boundary sign convention); and the class number of a negative quadratic order is one precisely for
D in {-3,-4,-7,-8,-11,-12,-16,-19,-27,-28,-43,-67,-163}.
The latter is the Heegner–Baker–Stark class-number-one theorem for fields, together with the quadratic-order conductor formula. References: D. A. Cox, *Primes of the Form x²+ny²*, 2nd ed., §2 (reduction) and §12E (class number one); Y. Kezuka, *The Class Number Problem* (2012), §1 and Theorem 2.18(ii), [text](https://www.ma.ic.ac.uk/~buzzard/maths/research/notes/Yukako_Kezuka_MSc_Project.pdf). The order classification, not just its field version, is necessary because D need not be fundamental. The class-number theorem is used as an established external result, not newly proved or formalized here.

The possible exceptional odd primes with h(D)=1 are 3,5,7,11,17,41. For any other odd prime, choose a nonprincipal reduced form (a,b,c). The principal reduced form has a=1,b=1,c=p, and it is the only reduced form with a=1, so a>1. Since D≡5 mod8, b is odd and ac is odd, so a,c are odd and a≥3. If |b|=1 the discriminant equation gives ac=p, impossible for prime p with c≥a>1. Put y=(|b|−1)/2. Then
1≤y≤(a−1)/2, c≥a≥3, p=ac−y(y+1).

Choose three theta path lengths
l_1=y+1, l_2=a−y, l_3=c−y.
All are ≥2 and have the same parity because a,c are odd. Their connected chromatic linear coefficient in absolute value is exactly
l_1 l_2 l_3−(l_1−1)(l_2−1)(l_3−1)
= a(c−y)+y(a−y−1)
= ac−y(y+1)=p.
For its budget t=sum_i(l_i−1)=a+c−y−2,
p−1−2t=(a−2)(c−2)−y²+y−1≥0:
indeed y≤a−2≤c−2 and y≥1. Thus two copies of the theta block glued precisely along an edge incident with one terminal have total coefficient p², total t≤p−1, and removing that terminal leaves a tree. The unique weighted split gives R(z)=±(p²−z). Rooted K_(d,d+W_v) attachments realize imbalance p, minimum degree d, order at most 2d(p+1)+p. This settles every odd prime not in the finite class-number-one list.

The prime 7 is handled by the theta with paths 2,2,2 (coefficient 7, budget 3) and two edge-summed copies. The primes 3,5,11 were settled by the explicit palette filters in the preceding manuscript.

## 2. Two exceptional 17-vertex marked trees

For p=17 and p=41 it suffices to find a tree T on at most p vertices, with marked vertices all in one bipartition shore, such that the graph Q obtained by adding an apex adjacent to every marked vertex has absolute chromatic linear coefficient p². A compact exact certificate is available.

For any tree T with n vertices and nonempty marked set S, the coefficient [z]P_Q(z) is (−1)^n times the number of edge subsets F_T of the tree for which every component contains a mark. Indeed fix a tree subset; its components must each connect to the apex by a nonempty subset of available apex edges. The alternating sum of all nonempty subsets of m available edges is −1 for m≥1 and 0 for m=0. Multiplying over components gives (−1)^(c(F_T)), which combines with (−1)^|F_T| to give (−1)^n. This is an exact independent combinatorial formula.

For a rooted marked tree define b as the number of edge subsets for which every component not containing the root contains a mark, and d as the number for which every component including the root contains a mark. Thus b−d counts those valid nonroot partitions whose root component is unmarked. Track (n,b,d,s), with s=0 if the root is on the designated mark shore and s=1 otherwise. The following grammar gives actual trees; fresh vertices are used except for the indicated root identifications.

* L is a marked singleton, signature (1,1,1,0).
* E adds a new unmarked parent joined to the old root. Its signature is (n+1,b+d,d,1−s). Keeping the new edge allows b old choices, cutting allows d; the new root component has a mark iff the edge is kept and the old root component has a mark.
* G identifies the roots of two disjoint rooted trees on equal designated parity. Marks are unioned. Signature (n_1+n_2−1,b_1 b_2,b_1 d_2+b_2 d_1−d_1 d_2,s). Independent edge subsets multiply; the root component lacks a mark iff both lack a mark.
* M marks the root (only for s=0), changing d to b and leaving other entries unchanged.

Write E^r for r repetitions. For p=17 use
T_17 = M(E^8(G(E^2(L), E^2(G(E^2(L),E^2(L)))))).
The inner glue has signature (5,9,5,0), the outer glue (9,57,29,0), and eight extensions give (17,289,29,0); marking gives (17,289,289,0).

For p=41 use
T_41 = M(E^5(G(E(L), E^2(G(E(L),G(E^3(L), E^2(G(E(L),E(L))))))))).
The successive nontrivial glue signatures, from the innermost outward, are (3,4,3,1), (8,40,19,1), (9,80,59,1), (12,396,257,1). Five extensions and marking give (17,1681,1681,0).

In each case Q has 18 vertices, Q−apex=T is a tree, and the chosen root is marked, hence adjacent to the apex. All marks lie on the same shore by the grammar. The respective edge counts are 20 and 22. The unique-split construction has t=16≤p−1 and gives R(z)=−p²+z. Both are connected simple bipartite cores, and arbitrary min-degree attachments yield the desired witness at h=p². This covers the complete exceptional list.

## 3. Reproducibility and exact scope

[Python](minimal_order_cancellation1.py) constructs reduced forms and theta lengths for every odd prime below 20,000 outside the six exceptional primes (2,255 cases), checks the exact coefficient and budget, and independently enumerates every one of the 2^16 tree edge subsets of each exceptional marked tree. Counts 289 and 1681 pass; the graph realizations, bipartitions and budgets pass. The finite prime scan is diagnostic only; the unbounded step rests on the classical class-number-one theorem. [Lean](MinimalOrderCancellation1.lean) checks the general reduced-form polynomial identity, budget identity and inequality, and both finite tree signatures (five declarations, two axiom-free; the three general arithmetic declarations use propext and Quot.sound). The graph counting identities and class-number theorem remain analytic.

Hence the least-order cancellation existence problem is fully settled at the author level: odd j has cancellation already at h=j² and arbitrary minimum degree; even j has none. This is a new companion to the original group-sum-colouring problem, whose prior implication/novelty status is not changed. Independent verification and scoped priority review are requested. Larger admissible odd h, maximum-degree-three, 2-connectivity, optimal graph order and complete-bipartite noncancellation remain separate open questions.
