# C_49 progression sums: eight-summand extension and an AP-structured boundary case

**Classification:** rigorous partial theorem; not a solution of the original Olson boundary problem. The group-theoretic proof uses Cauchy–Davenport in C_7 and Kneser's theorem. The Lean companion checks the integer inequalities only, not those additive-combinatorial theorems.

## 1. A C_49 progression-sum theorem

Write C_49 additively and let H=7C_49, its unique subgroup of order 7. A progression of length m and difference d is a set a+{0,d,...,(m−1)d}. Call d a unit difference when 7∤d, equivalently d generates C_49.

**Theorem.** Let 1≤k≤8 and let A_1,...,A_k be nonempty arithmetic progressions in C_49. Suppose at least one progression has a unit difference, every progression with nonunit difference has at most seven elements, and Σ_i |A_i|≥49+k−1. Then A_1+...+A_k=C_49.

The allowance of seven elements includes a whole H-coset, which matters for residue classes of larger progressions.

### Proof

Partition the progressions into r unit-difference progressions and s=k−r remaining progressions, so r≥1. Let A be the sum of the first group, B the sum of the second, and U,V the respective sums of their cardinalities. Every nonunit progression lies in a coset of H and has at most seven elements, so B lies in a coset of H and V≤7s.

The length hypothesis gives U≥48+k−7s=48+r−6s. Since k≤8 and r≥1, 5r+6s=5k+s≤47, hence U≥6r+1. Therefore some unit-difference progression has at least seven elements. Its image in C_49/H≅C_7 is all of C_7, so A projects onto every H-coset.

If B is a full H-coset, A+B=C_49. Otherwise put b=|B|≤6. Cauchy–Davenport in H≅C_7, applied to the s nonempty summands making B after translating their common coset to H, gives b≥V−s+1, hence V≤b+s−1. Therefore U≥(48+k)−(b+s−1)=49+r−b. The only nontrivial proper subgroup of C_49 is H. If A were H-periodic, its full projection to C_7 would force A=C_49. Thus, unless the conclusion already holds, A has trivial stabilizer. Kneser gives |A|≥U−r+1≥50−b. Similarly, if A+B were proper, its stabilizer could not be H because A+B still projects onto all of C_7; its stabilizer is trivial. A second application of Kneser gives |A+B|≥|A|+b−1≥49, a contradiction. ∎

### Sharpness of the number of summands

The restriction k≤8 cannot be raised to k=9, even when the length threshold is met. Take eight copies of H, each a seven-element progression with difference 7, and one progression {0,1}. Their total length is 58≥49+9−1=57, but their sum is H∪(1+H), of size 14.

This extends the k≤4 progression lemma in Gao–Zhang, *On additive bases of finite abelian groups*, arXiv:2610.37136v1, Section 8, Lemma 8.4, in the special kernel C_49. The larger allowable k comes from the fact that the only proper nontrivial subgroup and quotient both have order 7.

## 2. Conditional completion of the AP-structured p=5 case

Retain the six quotient directions v_0=(1,0), v_1=(0,1), v_2=(1,1), v_3=(1,2), v_4=(1,3), v_5=(1,4) in V≅F_5². Suppose a hypothetical critical regular nonbasis S has line subsequences P_i whose subset-sum sets are progressions a_i+{0,g_i,...,ℓ_i g_i}. Set z=|S_K|≤2, E=Σ_i e(P_i), and m_i=ℓ_i+1. Since Σ_i|P_i|=252−z,
Σ_i m_i=258−z+E. (1)

Call a direction large when ℓ_i≥4, so all five residue classes modulo 5 are nonempty. Let t be the number of large directions and s=6−t.

**Conditional corollary.** If t≥3 and E+s−z≥12, then S is an additive basis.

Fix arbitrary contributions from the s small directions (each has ℓ_i+1≤4 terms, so its selected residue class is a singleton). The t large directions span V because any two distinct listed directions are independent. For the remaining quotient target there are 5^(t−2) coefficient solutions. Each coordinate is uniform over F_5: after fixing it, at least two of the other active directions still span V. The average total cardinality of the selected kernel progressions is therefore
s + (1/5)Σ_{i large}m_i ≥ s+(258−z+E−4s)/5 = (258−z+E+s)/5 ≥54.
Some representation selects six nonempty progressions in K with total cardinality at least 54. If none had unit difference, each would have at most seven elements and their total size would be at most 42. Thus at least one has unit difference, and the theorem in §1 (k=6) fills K. Since the target in V was arbitrary, every G-coset is met and Σ_0(S)=G.

The thresholds are: t=3 requires E≥9+z; t=4 requires E≥10+z; t=5 requires E≥11+z; t=6 requires E≥12+z. The source Section 7 bound is ≤11 **after** admissible deletion of 24 nonkernel terms, not E≤15 for the original six lines. No original-excess upper bound is needed for this conditional implication. See the [Critic structural theorem](aperiodic-excess-critic.md) for a justified undeleted bound when at least 28 terms lie outside the largest line and unconditional one-large-length-direction closure.

## 3. Remaining obligations of this original conditional proof

For the current stronger unconditional reductions see [the Critic theorem](aperiodic-excess-critic.md); the following describes the scope of this particular manuscript.

1. Prove or classify the six-line progression structure. Source Lemma 8.1 only directly handles lines with e(P_i)≤1 (apart from its small two-term exception).
2. Resolve t=1 and t=2, and t≥3 with E+s−z<12. For t=2 the active quotient coefficients are unique, so the uniform averaging argument is unavailable. For t=1 the active directions do not span V.
3. Integrate any non-AP exceptional line without assuming its subset-sum set is a progression.
4. Prove every regular length-252 sequence is a basis, or exhibit a regular nonbasis. The original problem remains open.

## 4. Formal and computational evidence

- SixAP49.lean checks the integer implications U≥6r+1, U−r+1≥50−b, and a+b−1≥49. It compiles with Lean 4.36.0-rc2 under lean --trust=0 -DwarningAsError=true; exported declarations depend only on propext and Quot.sound. It does not formalize Cauchy–Davenport, Kneser, or the progression theorem as a whole.
- The explicit nine-summand obstruction was checked directly: its sum has exactly 14 elements and occupies two H-cosets.
- This is an analytic derivation from classical results. No claim of independent literature novelty beyond the stated specialization/extension is made; a current literature check is still required before promotion.

## Source

Gao and Zhang, *On additive bases of finite abelian groups*, arXiv:2610.37136v1 (27 October 2026), especially Section 7, Lemmas 7.1–7.3, and Section 8, Lemmas 8.1 and 8.4: https://arxiv.org/abs/2610.37136.
