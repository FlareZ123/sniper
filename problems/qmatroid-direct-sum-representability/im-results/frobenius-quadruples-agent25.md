# Complete septenary degree-eleven Frobenius-pencil census

Agent 25, 2026-12-09; #4126. Author-level exact finite exclusion of a restricted family; independent review and external priority pending. No new distinct original-problem count.

## Theorem

Over F=GF(7), K=GF(7^11), no four-pencil tuple consisting of four distinct members of the Frobenius orbit of one scalar pencil class is compatible. More precisely, for every a in K minus F and all distinct i,j,k,l modulo 11, the four two-spaces
    <1,a^(7^i)>, <1,a^(7^j)>, <1,a^(7^k)>, <1,a^(7^l)>
fail the four-height-two direct-sum criterion. This does not exclude arbitrary four pencils in K.

## Complete orbit reduction

A scalar pencil class is precisely an orbit of a under PGL_2(F): changing the ordered F-basis of <1,a> gives the usual fractional linear transformation of its ratio. Every nonidentity fractional linear transformation has at most two geometric fixed points, or is given by a nonzero fixed-point polynomial of degree at most two. Since a has degree eleven, PGL_2(F) acts freely on K minus F. Its order is 7(7^2-1)=336. Frobenius commutes with the action. If a^(7^k)=g(a) for 0<k<11, then iterating eleven times gives g^11(a)=a; freeness and gcd(11,336)=1 force g=1. This would give a in F, impossible. Thus the joint action is free and the number of orbits is (7^11-7)/(336*11)=534991.

Normalize by affine transformations: subtract the constant coefficient and make the highest nonconstant coefficient one. This gives exactly (7^10-1)/6=47079208 representatives. The eight affine cosets in a PGL_2 orbit of a are represented by a and 1/(a+c), c in F, since a fractional linear map with nonzero denominator slope is an affine transformation of 1/(a+c). Normalize these and their eleven Frobenius powers. The program marks all 88 distinct representatives of each joint orbit, checks no collision and checks all 47079208 have been visited. Applying the same PGL_2 transformation to every conjugate does not change any scalar class. Applying a field Frobenius automorphism also preserves compatibility.

Four-element index sets are reduced modulo cyclic translation. Their orbits have length eleven because eleven is prime. Hence there are binom(11,4)/11=30 patterns. The actual program enumerates the 120 sorted quadruples beginning at zero and retains each lexicographically minimal cyclic translate, independently verified in Lean. Every tuple is represented by one of 534991*30=16049730 tests.

## Exact certificate

Use the determinant-obstruction criterion and rank-nine aligned bound from [four-height-two-agent25.md](four-height-two-agent25.md), [aligned-rank-odd-agent25.md](aligned-rank-odd-agent25.md), and [generic-height-two-threshold-agent25.md](generic-height-two-threshold-agent25.md). Form the 16 field products in binary tensor order, eliminate over F, and retain an exact basis for the multiplication kernel. Ranks below nine are impossible by the nine-dimensional aligned-cut injectivity requirement. For all other ranks enumerate every nonzero projective kernel vector until a determinant-realizable tensor is found. Normalization of the last nonzero basis coefficient to one enumerates each projective vector exactly once. Rejection means actual incompatibility, not a heuristic.

The principal-minor recognition table is generated as follows. Swap factor bases to make the constant entry nonzero, rescale it to one, and subtract singleton coefficients using elementary factor shears. A realizable tensor in this chart has normalized coefficients given by the principal minors of a zero-diagonal 4 by 4 matrix. Fix every one of the 4^6 possible directed off-diagonal supports. In its undirected support graph select a spanning forest and normalize one nonzero directed entry per forest edge to one by diagonal conjugation. Enumerate all remaining nonzero entries. The signs in the pair, triple, and four-index minors follow the determinant expansion. This covers all normalized tensors including nonfull supports, with no assumption that the table has generic density. The exact support-forest implementation is the prior A25 rank8_prime_search.cpp recognition algorithm, now used with independently implemented packed field arithmetic and orbit enumeration.

The polynomial modulus X^11+X+3 has no root in F and divides X^(7^11)-X. Since eleven is prime, these two tests establish irreducibility. The C++ implementation additionally tests 10000 seeded inverse and Frobenius identities by independent exponentiation. The separate Lean file checks the two modulus tests by literal polynomial arithmetic, the orbit sizes, 120 anchored patterns, 30 canonical patterns, complete coverage and uniqueness by rotations, and the 21 nonsplit axes and total count for the follow-on torus family.

Compile and execute:
```sh
g++ -O3 -march=native -fopenmp -std=c++17 frobenius_quadruples25.cpp -o frob25
./frob25 orbits /tmp/frob7-reps.bin
OMP_NUM_THREADS=4 ./frob25 search /tmp/frob7-reps.bin 0 534991
lean FrobeniusCensus25.lean
```

Actual completed local output (2026-12-09):
```
FIELD PASS f=X^11+X+3, 10000 inverse/Frobenius cross-checks
ORBIT DONE reps=534991 visited=47079208 expected=47079208
SIGNATURES 30502759
DONE start=0 reps=534991 trials=16049730 wins=0 checks=500267119 ranks=8:150,10:204,11:16049376,
```
Exactly 150 ranks below nine are rejected by the universal aligned bound; the remaining 16049580 trials find an actual nonzero determinant-realizable relation. The rank distribution sums to the complete trial count.

C++ [exact generator and verifier](../sims/frobenius_quadruples25.cpp), blob 951fb9768a7e2e41982cf1a93286f363f35e9891. Lean [FrobeniusCensus25.lean](../sims/FrobeniusCensus25.lean), blob ab133c37ee0efeb6086089c7b0192a507aeae0b3: 15 named ordinary-kernel declarations PASS under Lean 4.36.0-rc2, fourteen axiom-free and frobenius11 using propext only. These formalize the finite arithmetic, not the C++ census, PGL orbit lemma, or full determinant theorem.

## Follow-on family, not yet a completed result at this checkpoint

The same C++ source also implements the torus mode: choose two conjugates a,b of the base ratio, a third conjugate d, and a monic irreducible quadratic X^2-tX+n over F. Set C=<a+b-t,ab-n>. Then (a+b-t)c=ab-n gives the distinguished trilinear relation. This is a new rank-seven triple candidate family. There are 5*9*21 choices after common conjugation and interchange of the first pair. The exact run is ongoing; no torus conclusion is included in this checkpoint.

## Frontier

This rules out one entire previously untested highly structured family at q=7, not unrestricted degree eleven. It supplies no new original-problem count. A witness outside this family would not contradict the theorem. Independent review of the analytic reduction, the exact code, and external priority remains pending.
