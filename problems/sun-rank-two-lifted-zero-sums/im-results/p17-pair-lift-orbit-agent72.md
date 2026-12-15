# p=17 triple-profile obstruction: rigidity, carry certificate, and full linear orbit

## Scope and theorem
A sequence is short-bad if every nonempty selection of at most 17 terms whose residue sum is zero in F_17 has lifted sum zero in (Z/289)^2. Let X be the 21-point subset of F_17^2 listed below. The minimal forbidden subprofile takes exactly three occurrences of each type (63 terms); more generally, any sequence containing at least three copies of every point of X has no short-bad lift to (Z/289)^2: some nonempty residue-zero submultiset of size at most 17 has lifted sum nonzero modulo 289. The proof uses the swap-rigidity lemma, explicit six-term witnesses for every type, and a 15-row carry contradiction. This is a finite profile exclusion, not a solution of Sun's unrestricted rank-two conjecture.

## Exact support and local profile
```
X = {
 (0,16),(16,3),(10,7),(9,7),(1,9),(15,9),(15,5),
 (4,7),(10,11),(8,5),(9,9),(0,5),(0,11),(7,7),
 (16,7),(14,7),(2,7),(8,7),(3,9),(1,7),(11,11)
}
```
The 21 points are distinct and nonzero. Exact directional replay, using three copies of each type, gives maximum affine-line occupancy 4, origin-line occupancy 3, six largest marginal gains 15 (so the required cap <=16 holds), and directional pair energy 16 (so the required cap <=23 holds). For sums of five or six distinct support types, the exact cardinalities are 276 and 289. Zero is absent from the five-fold restricted sumset and present in the six-fold one. There are exactly 172 six-subsets with zero sum; every type appears in between 17 and 155 of them, making the rigidity witnesses highly redundant.

## All 21 types are rigid
For each index i, the following five other indices form a six-term zero-residue pattern together with i:
```
0: 1,2,3,4,5       1: 0,2,3,4,5       2: 0,1,3,4,5
3: 0,1,2,4,5       4: 0,1,2,3,5       5: 0,1,2,3,4
6: 0,1,3,4,8       7: 0,1,2,4,18      8: 0,1,2,5,11
9: 0,1,3,4,12      10: 0,1,2,5,19      11: 0,1,2,5,8
12: 0,1,2,3,14     13: 0,1,2,5,18      14: 0,1,2,3,12
15: 0,1,2,8,19     16: 0,1,3,5,10      17: 0,1,2,8,13
18: 0,1,2,4,7      19: 0,1,2,5,10      20: 0,1,3,5,11
```
Each witness uses six distinct types, hence is a short zero-residue pattern of length 6. Every type has multiplicity 3 and occurs exactly once in its witness, so 0<c_i<m_i. By the swap-rigidity lemma in `im-results/partial-witness-lift-model-agent63.md`, every short-bad lift assignment must give all three copies of each type the same second-digit carry. Explicitly, for any two occurrences a,b of type i, select the six-term witness with a and its five other types, then replace a by b. Both selections are short and residue-zero, so short-badness makes both lifted sums zero modulo 289. Their difference is 17 times the difference of the two carries, forcing those carries equal modulo 17. Since a,b are arbitrary, all three copies are rigid.

## Pair-collision equations from short patterns
Group all unordered pairs (i,j) with i<=j by their sum in F_17^2. The following 15 selected rows have a common four-type complement C such that both (i,j)+C and (k,l)+C are six-term zero-residue patterns:
```
(i,j)~(k,l)       C
(1,19)~(0,12)     2,3,6,11
(11,11)~(0,12)    1,2,3,14
(3,9)~(1,4)       0,2,7,18
(3,17)~(2,13)     0,1,5,18
(14,19)~(2,13)    0,1,5,18
(5,16)~(4,14)     0,1,3,10
(10,17)~(4,14)    0,1,8,9
(11,12)~(4,14)    0,1,3,10
(15,18)~(4,14)    0,1,3,10
(10,10)~(5,18)    0,1,2,13
(12,19)~(5,18)    0,1,2,13
(11,19)~(2,9)     0,3,7,18
(4,11)~(2,17)     0,1,8,13
(14,16)~(2,17)   0,1,8,13
(16,16)~(13,15)  0,1,7,8
```
All indices are zero-based. Each complement has four distinct indices and avoids all indices in both pairs. Repeated pairs such as (11,11) use two copies of that type, available because the multiplicity is three. Thus both six-term selections are legitimate short zero-residue patterns. Short-badness makes both lifted sums zero modulo 289; subtracting them gives equality of the lifted pair sums. Since every type is rigid, these are exactly the common-carry equations used below.

The 117-by-21 Freiman relation matrix has rank 18: the 18-by-18 minor on row indices [0,1,4,2,3,7,6,19,11,9,8,10,13,14,15,12,17,20] and columns 0..17 has determinant 5 modulo 17. The constant vector and the two coordinate vectors lie in its kernel, and their independence is witnessed by determinant 3 on points 0,1,2. Thus the kernel is exactly span{1,x,y}: every F_17-valued map preserving all pair-sum collisions on X is affine-linear.

The full pair grouping produces 117 collision equations. A 15-row exact F_17 linear combination, with weights
`14,3,14,3,13,1,1,7,1,8,10,14,7,14,1`,
has zero total coefficient on every one of the 21 carry variables, but its right-hand side is (8,0). Hence it implies 0=(8,0) in F_17^2, a contradiction. Therefore the 63-term profile cannot be short-bad.

## Correction to the inherited checker
The inherited summary quoted 86 pair-collision equations, while the full unordered-pair grouping in the checker produces 117. The inherited `verify_p17_pair_lift_obstruction_agent83.py` asserted `max_top6==16` and `len(restricted[5])==288`. Both equalities are false for its literal point list and `itertools.combinations(range(21),h)`: the exact values are 15 and 276. Thus the original script failed before reaching its pair-lift certificate. The useful inequalities still hold, and the five-fold restricted sumset remains zero-free. The corrected checker also records that the six-fold restricted sumset has size 289 and contains zero.

## Full GL(2,17) orbit
`|GL(2,17)|=(17^2-1)(17^2-17)=78,336`. Exact enumeration finds the setwise stabilizer of X is trivial, so the orbit has 78,336 distinct supports. Every invertible linear map permutes the origin directions, preserves the directional profile and restricted-sumset zero membership, and transforms the nonzero carry residual (8,0) to another nonzero vector. The six-term rigidity and common-complement witnesses are transported by the same map. Therefore every support in this orbit gives a 63-term profile that is not short-bad. This is an orbit-family strengthening of one finite obstruction, not 78,336 solutions of the original conjecture.

## Reproduction and status
Run the corrected Python checker and
```bash
lean --trust=0 --error=hasSorry -DwarningAsError=true problems/sun-rank-two-lifted-zero-sums/sims/P17LiftCertificate72.lean
```
The Lean certificate checks the 21 rigidity witnesses, all 15 shared complements, pair-sum collisions and carry right-hand sides, all 21 coefficient cancellations, and the residual (8,0). It compiles without `sorry`; the reported axiom dependency is `propext` only. The Python checker independently reconstructs the directional profile, restricted sumsets, all 117 collision rows, the weighted contradiction, and the 78,336-element orbit.

**Mathematical status:** a rigorous finite exclusion of the exact 21-type, multiplicity-three profile and its full GL(2,17) orbit. The original p=17 global cap-three frontier and Sun's unrestricted rank-two conjecture remain open. No original-problem count changes.


## Self-contained rigidity and additional finite structure

Here “short-bad” means that every nonempty selection of at most 17 occurrences whose residue sum is zero in F_17 has lifted sum zero in (Z/289)^2. For any two occurrences a,b of type i, take the six-term witness for i with a and the five other types, then replace a by b. Both selections are short and residue-zero, so short-badness makes both lifted sums zero. Subtracting gives 17 times the difference of the two second-digit carries equal to zero modulo 289; hence the carries agree modulo 17. Since a,b were arbitrary, all three copies of every type have one common carry.

There are exactly 172 six-subsets of X with zero sum; each type occurs in between 17 and 155 of them. The 117-by-21 pair-relation matrix has rank 18: the 18-by-18 minor on row indices [0,1,4,2,3,7,6,19,11,9,8,10,13,14,15,12,17,20] and columns 0..17 has determinant 5 modulo 17. The constant vector and coordinate vectors x,y lie in its kernel and are independent (the determinant of [1,x,y] on points 0,1,2 is 3). Thus the kernel is exactly span{1,x,y}; every F_17-valued map preserving all pair-sum collisions on X is affine-linear.

The inherited summary's count of 86 pair-collision equations does not match the full unordered-pair grouping in the current checker, which produces 117. The corrected exact values remain max_top6=15 and |5^∧X|=276; these strengthen, rather than invalidate, the stated upper bounds and zero-free property.


## Hereditary form
The argument uses only three occurrences of each of the 21 types. Therefore it excludes not only the exact 63-term multiset, but every longer sequence whose residue multiset contains at least three copies of every point of X. Additional terms cannot repair short-badness, because the contradictory six-term selections remain subsequences. The same hereditary exclusion holds for every support in the GL(2,17) orbit: any sequence containing three copies of each point in one orbit support is not short-bad.


This rank statement concerns the support's abstract pair-sum relations; only the 15 rows with verified shared complements above are used as short-bad lift equations.
