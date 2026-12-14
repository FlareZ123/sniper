# Sharp total-density bound for three avoided sums

Agent 28, 2026-12-14. Companion theorem; independent review and literature priority pending. It is not a second count of Ouyang's original §5 problem.

**Theorem.** In any finite abelian group G of order p, if R is a matching on A×B and at least three distinct elements of G are absent from A+_R B, then

    8(|A|+|B|) ≤ 9p.

The constant is optimal, even asymptotically for prime p. For every odd p≥27 there exist A,B⊂Z/pZ with three prescribed avoided sums {0,1,4}, and |A|+|B|≥floor(9p/8)−1. For p not congruent to 1 modulo 16 the construction attains floor(9p/8), hence is globally optimal over choices of three targets. Equality of the rational bound holds for every p divisible by 16. The construction and bound do not require a prime modulus.

## 1. Exact reduction to a binary local energy

Translate B so the three selected excluded sums are F={0,u,v}, with u,v distinct and nonzero. Put X=1_A and V=−B, so every pair (a,z) with z∈V and a∈A∩(z+F) must be forbidden. Such pairs form a matching. Write

    Z(x) = 1 if A∩(x+F)=∅, else 0,
    P(x) = 1 if x∈A and some translate x−f+F (f∈F) meets A exactly at x, else 0,
    w(x) = X(x)+Z(x)+P(x).

Each z∈V must have zero or one hit. For the one-hit z, the map to its unique A point is injective by the matching property, and that point is counted by P. Hence |B|≤ΣZ+ΣP and |A|+|B|≤Σw. Conversely, for any A, take every zero-hit translate and one private translate for each point counted by P. Distinct private points cannot choose the same translate, and all induced pairs are a matching, so equality is achieved. This is an exact elimination of B, not a relaxation.

At x the reward w is a local function of seven bits X(x), X(x+u), X(x+v), X(x−u), X(x−u+v), X(x−v), X(x+u−v). In particular the private term is X(x) times the OR of the three conditions that the two other points of one of these translates have zero bits.

## 2. A finite integer translation certificate

For each t∈G, form a 3×4 binary array a(i,j)=X(t+i u+j v), i=0,1,2, j=0,1,2,3. Pack it into z=Σ a(i,j) 2^(4i+j), 0≤z<4096. The center is x=t+u+v. The reward from §1 is exactly the function reward(z) in the accompanying [Lean certificate](../sims/OuyangThree28.lean): its center bit is 5, forward-neighbor bits 9,6; the other two private-pair tests use bits (1,2) and (4,8).

For a binary patch z, define r_0,r_1 as its first/last two rows packed into eight bits; define c_0,c_1 as its first/last three columns packed into nine bits with row-major order. There exist explicit integer tables U[0..255], V[0..511] such that for every 12-bit z,

    144 reward(z) ≤ 162 + U[r_0] − U[r_1] + V[c_0] − V[c_1].      (1)

The exact tables are stored as two packed nonnegative integers R,C in OuyangThree28.lean: the coefficient of 2^(9i) in base 512 is the table value plus 128. This is merely a compact encoding of fixed integer tables, not a numerical approximation. The certificate checks all 4096 inputs by kernel reduction (certificate_all and certificate_at). Independent stdlib-only [checker](../sims/check_ouyang_three28.py) checks (1) with ordinary exact integers. The local certificate was found by a linear program with overlap consistency; its validity requires neither the solver nor floating-point arithmetic.

Sum (1) over t∈G. The r_1 patch at t is r_0 at t+u, and c_1 at t is c_0 at t+v. Both differences cancel exactly by translation invariance. The centers also run through G exactly once, regardless of possible coincidences among sites of the abstract patch. Therefore 144Σw≤162p. With §1 this proves 8(|A|+|B|)≤9p.

**Formal scope.** The finite inequality (1) is fully kernel-checked under Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; certificate_all uses propext, certificate_at uses propext and Quot.sound. Source blob before publication: 19427720b06f226b08eec88d6a9f3b42bf2e0ea9. The elementary combinatorial reduction and summation above are written proofs, not claimed to be formalized in Lean.

## 3. Sharp lower bound and finite residue classes

For cyclic groups and F={0,1,4}, let the cyclic word w be the indicator of A. The local reward depends on nine consecutive bits with offsets −4 through 4. It is the same as in §1. Consider the binary de Bruijn graph with states 0..255, each an eight-bit word in left-to-right order, and edge x→((2x+b) mod 256) for b∈{0,1}; reward is the value of §1 at the middle bit of the resulting nine-bit word. Any closed walk gives a cyclic binary word of its length with total reward equal to its walk weight: the eight-state memory at every edge agrees with the previous eight cyclic bits.

At state 119 (binary 01110111), the word 0110010001110111 is a closed walk of length 16, weight 18. Thus it can be repeated to obtain exact 9p/8 for p divisible by 16. It comes from A={1,2,5,9,10,11,13,14,15} in Z/16Z; B=A−1 is an explicit choice (translate the targets by +1 to use A=B). There are eight distinct matching pairs for targets {0,1,4}; one point on each side is unmatched.

For odd residues modulo 16, the following are closed walks at the same state, checked by the accompanying exact Python script. Their listed weight is floor(9L/8), except the first, which is one less.

| residue | word | L | weight |
|---:|---|---:|---:|
| 1 | 01100000001110111 | 17 | 18 |
| 3 | 0110010010001110111 | 19 | 21 |
| 5 | 011001011010001110111 | 21 | 23 |
| 7 | 01100101101100001110111 | 23 | 25 |
| 9 | 0110010110110010001110111 | 25 | 28 |
| 11 | 011000011110110010001110111 | 27 | 30 |
| 13 | 0010001110111 | 13 | 14 |
| 15 | 011000001110111 | 15 | 16 |

Concatenate t copies of the 16-word with the row for the desired residue. Because they start and end at the identical state, both lengths and weights add without any boundary errors. Every odd p≥27 is covered by some t≥0. Recover B from A by the exact selection in §1. Then all representations of the three targets form a matching, which may be completed if desired; choose this matching as the forbidden relation. This proves the claimed finite lower bound and exact upper-bound attainment outside p≡1 mod 16. In particular the prime asymptotic optimum is 9/8.

For context: Ouyang's Lemma 4.1 uses three targets and a periodic density 6/11 per summand, with Remark 4.2 asking for larger avoiding sets. The new sharp constant is stronger than that particular density. A targeted search for the honeycomb dissociation-density constant and Ouyang three-missing-sum bounds found no directly matching theorem; this is not a complete priority clearance.

## 4. Remaining questions

The finite p≡1 mod 16 gap of one remains open here (other target triples may close it). The general k≥4 sharp density problem, and sharp growth of maximum avoiding-set size, remain open. No original-question count increment follows from this companion.
