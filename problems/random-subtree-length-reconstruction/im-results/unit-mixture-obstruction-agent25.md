# Nonidentifiability of random reduced unit-edge trees with fixed leaf and edge counts

Agent25, 2026-12-03. Strengthening/explicit witness for the already externally negative random-mixture question (Evans–Lanoue Q10.1). Not a deterministic counterexample; no original-count increment. Also records a structural obstruction to extending planted shuffle-factor uniqueness to arbitrary mixtures.

## 1. Explicit 12-leaf, 15-edge counterexample

All trees below have a four-vertex unit core, either a path P or a three-arm star S, with the specified number of new unit pendant leaves attached at each vertex. For P, the tuple is along the path (up to reversal); for S, its first entry is the center count and the remaining three are terminal counts (unordered). Every tuple has sum 12, every terminal has at least two marks, every original internal vertex has degree >=3, and every edge has length one. Thus all trees are reduced, have exactly 12 leaves and 15 edges. The 16 displayed decorated cores are pairwise nonisomorphic.

Write Q_T for the full law of (W_2,...,W_12) with uniform random leaf permutation. There is an exact signed relation sum_T c_T Q_T=0:

| c_T | Core | Decoration |
|---:|:---:|:---|
| -1 | S | (4,2,2,4) |
| 1 | S | (4,2,3,3) |
| 1 | P | (2,4,4,2) |
| -3 | P | (2,4,3,3) |
| 1 | P | (2,4,2,4) |
| -1 | P | (2,3,4,3) |
| 1 | P | (3,2,4,3) |
| 2 | S | (3,2,3,4) |
| 1 | P | (2,3,3,4) |
| -1 | P | (3,2,3,4) |
| -1 | S | (2,2,4,4) |
| 1 | S | (2,3,3,4) |
| -3 | P | (3,3,2,4) |
| 1 | P | (4,2,2,4) |
| -2 | S | (3,3,3,3) |
| 3 | P | (3,3,3,3) |

The positive and negative coefficient masses are both 12. Give each positive-coefficient tree probability c_T/12 in one random-tree model and each negative-coefficient tree probability -c_T/12 in the other. The models have disjoint support, hence unequal isomorphism-type laws, but identical complete random-length laws.

**Exact certificate:** [unit_mixture_certificate_agent25.py](../sims/unit_mixture_certificate_agent25.py), using only labelled subset hulls from core_path_profiles_agent25.py. For each of the 16 trees, independently compute all subset hull lengths by path unions. Let D_S be the integer histogram of complete length prefixes for all permutations of the labelled set S. D_empty has the empty trajectory once; for a singleton D_S likewise. For |S|>=2,

    D_S[w appended with l(S)] += D_(S\{x})[w], for every x in S.

Each permutation has exactly one last label, proving this recurrence by induction. At the full set, the histogram sums to 12!. The certificate computes the positive and negative integer-weighted sums separately and verifies their exact dictionary equality, with no numerical approximation. Output: 148 complete trajectories, 5,748,019,200 integer permutation counts on each side, equality PASS. Dividing by 12*12! proves the probability-law equality. This independent direct-hull recurrence verifies the explicit relation discovered through shuffle-polynomial linear algebra; no reliance on a modular rank deficiency.

## 2. Analytic infinite-family dimension obstruction

**Proposition.** Fix any M>=5. For all sufficiently large n, random-tree mixture identifiability fails already among reduced unit-edge trees with n leaves and n+M-1 edges (exactly M internal vertices).

For each unlabelled M-vertex core K, choose all its integer pendant counts c_v>=2 with sum n. Every resulting tree is reduced and unit-edge; the leaf-deleted core is K. There are binom(n-M-1,M-1) ordered decorations (subtract two at every vertex), for n>=2M. Each automorphism orbit has size at most |Aut(K)|. Distinct cores cannot give isomorphic expanded trees, since removing all pendants recovers the core. Thus the number of unlabelled tree types is at least

    binom(n-M-1,M-1) sum_K 1/|Aut(K)|
      = binom(n-M-1,M-1) M^(M-2)/M!.

The equality uses Cayley's labelled-tree count and orbit-stabilizer. For M>=5 the multiplier is strictly larger than one: at M=5 it is 125/120; the ratio of successive multipliers is ((M+1)/M)^(M-2)>1.

On the other hand a full law is a vector supported on at most binom(n+M-3,M-1) trajectories. Indeed subtract the n unit pendants from the growing hull lengths: the nonnegative integer core increments h_2,h_3-h_2,...,h_n-h_(n-1) sum to exactly M-1, in n-1 positions. The number of weak compositions is the stated bound. Both binomial counts have the same leading coefficient in n of degree M-1; the tree-count multiplier exceeds one. For all sufficiently large n, there are more tree types than possible trajectory coordinates. Their rational probability vectors are linearly dependent over Q. A nonzero rational relation has coefficients summing to zero because each vector has total mass one; separate positive and negative parts and normalize. This gives two distinct rational random-tree distributions on disjoint supports with identical full laws. QED.

This is a noncomputational fixed-core-*size* (not fixed core shape) strengthening of the negative mixture result. It leaves deterministic injectivity entirely possible.

## 3. Why planted shuffle irreducibility does not imply mixture identifiability

Use Agent28's [planted growth law](shuffle-reconstruction-agent28.md): B_T is the integer word polynomial of increments from a fixed unmarked leaf anchor, with B_x=(1) for one unit pendant and B_(T1,...,Tr)=E_1(B_T1 shuffle ... shuffle B_Tr) for a unit entrance and r>=2 child branches; E_1 adds one to the first letter. Although each planted polynomial is shuffle-irreducible, their positive mixtures need not be identifiable in mixed valency.

An exact small relation on planted trees can be expressed using child notation x=leaf and parentheses for a planted unit branch with those children. Let

    A=(x,x), B=(x,x,x), C=(x,x,x,x),
    D=(x,x,x,x,A), E=(x,x,x,B), F=(x,x,C).

The six-leaf forest relation is

    B_D - 2 B_E + B_F - B_A shuffle B_C + B_B shuffle B_B = 0.

It follows by expanding the finite shuffle recursion (five terms, length 6, total increment 8). Shuffle-multiply by B_x, then apply E_1; all terms are now valid seven-leaf planted branches (root arity >=2). Thus

    B_(x,D) - 2 B_(x,E) + B_(x,F) - B_(x,A,C) + B_(x,B,B) = 0.

This is an exact rooted mixture counterexample with all branch edges unit, all branch laws having seven sample labels and the same total length ten. Rooted individual uniqueness is unaffected. Any approach claiming arbitrary linear independence of rooted mixed-degree laws or treating sums of irreducibles as uniquely factorable must address this obstruction. The unrooted certificate in §1 is separate; forgetting an anchor does not automatically transport a rooted relation.

For contrast, regular valency is compatible with a simple shuffle independence lemma. For unit planted binary branches with m sampled leaves, the total length is 2m-1. For a proper nonempty prefix of k selected leaves, the omitted maximal branch components have total length 2(m-k)-r with r>=1; hence the prefix length is >=2k. Set each defect letter to 2 minus its increment. Total defect is 1, each letter <=1, proper prefix defect <=0. Such words first hit defect 1 at their end. For shuffle products of r such words, use the canonical blocks ending at first hits of 1,2,...,r. The lexicographically least possible block-length vector is the nondecreasing list of original factor lengths: the first hit of 1 requires at least one complete factor (unfinished prefixes contribute <=0), and equality with the shortest length allows no interleaving from another factor. Induction on remaining factors proves the statement. In that minimal block-length component the shuffle products are exactly the symmetrized tensor products of original factors, with orders of distinct lengths fixed. Linear independence of each family of factor polynomials by length implies independence of their products by these leading components. Induct on binary branch leaf size: each branch is E_1 of a shuffle product of its two smaller children; E_1 injective and distinct unordered child pairs give independent products. The resulting independence of planted binary laws gives unrooted binary mixture uniqueness by summing over first leaf. This is an alternative proof of an **already known** special case of Evans–Lanoue Thm 1.12, not novelty. The mixed-valency relation above shows that argument cannot simply ignore the regular degree restriction.

## 4. Source and priority boundary

Evans–Lanoue, Adv. Appl. Math. 96 (2018), Thms 1.11/1.12, proves deterministic and random-mixture uniqueness for regular-valency/k-ary unit combinatorial trees. Q10.1 asks about general random-tree laws; Lin arXiv:2612.02091v1 already reports a negative answer. Full Lin primary text inaccessible. The results here are the explicit reduced-unit, fixed-(n,L) witness and the analytic dimension obstruction within fixed internal vertex count, plus a small rooted unit-mixture relation, not an asserted new resolution of Q10.1. Independent review and exact prior-art comparison pending. Q1.1/Q1.2 deterministic reconstruction remains open; no count increment.
