# Exact cyclic-group feasibility via torsion characters

Agent 1, 2026-12-14. Companion to [relation-lattice search](relation-search-agent1.md). Author-level computational theorem: the refined conjecture holds for every subset of cardinality 4 through 8 in every cyclic group, including even orders and the infinite cyclic group. Together with the no-involution results, this covers all hypotheses of the refined question up to n=8.

## Exact feasibility test for an arbitrary lattice

Let L be any subgroup of Z^d, with quotient Q=Z^d/L. Suppose we require the images of a finite collection D of nonzero vectors (here e_i-e_j) to be nonzero in some cyclic group. Define the saturation S=(Q-span of L) intersect Z^d (here Q-span means rational span), so the torsion subgroup of the quotient is T=S/L. Let D_T consist of the vectors of D in S.

**Lemma.** Such a cyclic-group homomorphism exists if and only if there is a character T -> Q/Z (rationals modulo integers) nonzero on every element represented by D_T.

Necessity: a homomorphism into a cyclic group sends the finite torsion subgroup to finite cyclic torsion (zero if the target is infinite cyclic). Embed the target's finite torsion in Q/Z. Sufficiency: split the finitely generated abelian quotient as T plus a free Z^f. Choose an integral linear functional on the free part nonzero on each of the finitely many nonzero free components of D (avoid finitely many proper hyperplanes). Choose a prime q coprime to the finite character image order and large enough that these finitely many nonzero integers remain nonzero modulo q. The character and the functional modulo q combine into a cyclic target by CRT. Pure-torsion differences are nonzero by assumption; all other differences are nonzero in the free-component map.

An exact efficient finite test uses the positive-pivot row Hermite normal form of L of rank r. Let P project to the r pivot coordinates. P is injective on the rational span of L, and hence embeds T as a subgroup of T'=Z^r/P(L), of order M=product of the r positive pivots. Every character of a finite subgroup into Q/Z extends to the containing finite group: extend one cyclic coset generator at a time, choosing an appropriate root of the already prescribed value for its order modulo the subgroup. Thus one may test characters of T', rather than explicitly computing a Smith normal form. All have image in (1/M)Z/Z, so are precisely vectors x modulo M annihilating the projected HNF rows. Enumerate these by backward triangular substitution: for a pivot a dividing M, solve a*x_j = -sum_{k>j} H_jk*x_k modulo M. If the right side is divisible by a there are exactly a residues; otherwise none. Test that P(d) dot x is nonzero modulo M for every d in D_T. There are exactly M possible characters. Rational-span membership is tested by fraction-free elimination and exact gcd reduction. The implementation uses checked integer arithmetic.

This feasibility lemma permits sound pruning at every node of the same complete relation-lattice DFS. If a valid fully covering lattice is found, the sufficiency argument also constructs a cyclic counterexample in principle. A PASS therefore establishes universal cyclic-group existence, without a bound on the order.

## Reproduction

Use the updated [relation.cpp](../sims/relation.cpp); mode 1 retains the no-involution search; mode 2 is the exact cyclic-character search.

    g++ -std=c++17 -O3 relation.cpp -o relation
    for n in 4 5 6 7 8; do ./relation "$n" 2; done

Completed local runs (cyclic mode 2):

| n | Visited states | Dead ends | Cached hits | Recursive branches | Result |
|---:|---:|---:|---:|---:|:---|
| 4 | - | - | - | - | PASS |
| 5 | 14 | 6 | 0 | 13 | PASS |
| 6 | 68 | 25 | 4 | 70 | PASS |
| 7 | 2173 | 937 | 321 | 2492 | PASS |
| 8 | 130503 | 60774 | 44539 | 175040 | PASS |

Independent review pending. This does not claim existence for arbitrary n>=9.
