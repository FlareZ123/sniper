# Central radius 39: exact C7 and C14 marginals and primary-lift exclusion

**Status:** author-level exact partial result; independent review and external priority not yet established. No complete exclusion of r=39, and no new original-solution count. Related to Bajnok–Berson–Just, Involve 15 (2022), Question 12, arXiv:2211.13675. This addresses the central case m=2r=78, not the noncentral radius-39 lane.

## Result

Suppose an indexed set of 78 elements has all 39-subset sums bijective onto a finite abelian group G. Then the two primary factors at 2 and 7 must be C16 and C49, respectively. Up to affine permutation of the seven residues, the multiplicities in the C7 quotient are one of exactly two profiles, in the order 0,...,6:

- exceptional: n=(15,10,10,11,10,11,11);
- ordinary: n=(12,11,11,11,11,11,11).

In either profile the maximum is unique, so it is centered at residue zero. Let b_x be the number of elements of residue x with odd C16 coordinate. After global parity flip, the total B=sum b_x is 15 or 31. Up to multipliers preserving n, exactly 222 profiles of b satisfy the indexed uniform C14 39-sum condition with this parity restriction: two exceptional and 220 ordinary.

Necessary first-incidence constraints for lifts to C16 and C49 eliminate 51 of the 220 ordinary profiles. Exactly 171 (two exceptional and 169 ordinary) remain compatible with these **linear necessary conditions**. Compatibility is not existence of a primary lift, much less a perfect basis.

## Group orders and initial constraints

N=binom(78,39)=27217014869199032015600 has v_2(N)=4 and v_7(N)=2. The augmentation obstruction [Agent25](augmentation-ideal-obstruction-agent25.md) gives J_7=min{j:7 does not divide binom(78-j,39-j)}=30, so an elementary C7^2 factor of augmentation length 12 is impossible. The 7-primary factor is C49. The central binary-shape theorem in the same source forces cyclic C16 and the number of indices odd modulo 2 to be congruent to -1 modulo 16. The possible totals are 15,31,47,63; translation flipping parity changes B to 78-B and allows restriction to 15,31. These uses of the augmentation and binary-shape theorems are dependencies, not independent reviews of them.

## Exhaustive scalar C7 census

For multiplicities n_x, write F(z,g)=product_x(1+z g^x)^{n_x} in Z[C7][z], where g^7=1. Uniformity requires [z^39]F=(N/7) sum_{y=0}^6 g^y. Let n_x=a_x+7c_x, with 0<=a_x<7 and sum c_x=B=(78-sum a_x)/7. In Z/49[C7][z],
  
    (1+z g^x)^7 = 1+z^7+7 Q_x(z),
    Q_x(z) = sum_{j=1}^6 (binom(7,j)/7) z^j g^{xj}.

Consequently, modulo 49,

    F = F_a (1+z^7)^B
        + 7 F_a (1+z^7)^{B-1} sum_x c_x Q_x.

The latter expression is linear in c modulo 7. The coefficient vector of the first term at degree 39 must agree with the target modulo 7. Subtract it, divide by 7, and use the exact coefficients of F_a(1+z^7)^{B-1} modulo 7. Solve the resulting seven equations over F7, with sum c_x=B mod 7. A residue solution d in {0,...,6}^7 is viable only when sum d<=B. Then a+7d is a lift modulo 49. Since the total length is 78, every nonnegative exact lift is either already of sum 78 or of sum 29 with one coordinate increased by 49. There is no higher digit case.

Enumerate all a with sum a=78 mod7; this consists of 7^6 vectors. Taking one representative per affine orbit leaves 2,877; the linear mod49 step gives 26,495 distinct affine representatives, then 27,017 candidate exact vectors (allowing redundant affine representatives). Affine normalization preserves uniformity: x maps to u x+v, so every 39-sum maps to u y+39v, a permutation of the quotient. The linear lift commutes with the same coordinate permutation, so no orbit is lost.

For each candidate, evaluate F at an element w of order 7 in the prime fields of orders 29,43,1000000009. Uniformity implies the degree-39 coefficient vanishes, since sum w^y=0. Modular polynomial multiplication, truncated at degree 39, gives the survivor counts 938,95,2. The two exact vectors are affine equivalent to the displayed profiles. The final checker uses direct integer group-ring DP to establish uniformity of each (not a probabilistic test). Alternatively the ordinary profile has primitive-root polynomial (1+z^7)^11(1+z), and the exceptional has (1+z^7)^10(1+z)^5 product_{x=3,5,6}(1+w^x z). Its residual degree-4 coefficient is 10+10 sum_{x=1}^6 w^x=0, since 3+5+6=0 mod7 and the three pairwise sums give the remaining three nonzero residues. Hence every nontrivial Fourier coefficient vanishes in both cases.

## Mixed C14 census

Represent a C14 label by its CRT pair (x,s), x modulo 7, s modulo 2. At the mixed character (w,-1) the polynomial is

    product_x (1+w^x z)^{n_x-b_x}(1-w^x z)^{b_x}.

Enumerate every integer 0<=b_x<=n_x with B=15 or31, and keep the lexicographically least under multipliers preserving n. The unique maximum in n eliminates further translations after centering. The C++ checker computes the coefficient modulo 29 by meet-in-the-middle: split the seven residues into 3 and 4, enumerate both subproducts, bucket by partial B and take the coefficient via dot product. Subsequent modular filters use 43 and 1000000009.

| scalar profile | raw signed vectors | normalized | mod29 | mod43 | mod1000000009 |
|---|---:|---:|---:|---:|---:|
| exceptional | 1,149,984 | 383,372 | 13,253 | 282 | 2 |
| ordinary | 1,212,604 | 202,230 | 7,251 | 391 | 220 |

Every last survivor has exact uniform 39-subset sums in C14, checked with integer DP. Thus the enumeration is exhaustive in the stated normalized class. The exceptional b vectors are (4,5,5,4,5,4,4) and (6,1,1,2,1,2,2). There are 220 ordinary b vectors rather than a unique ordinary class.

## Necessary primary lift equations

For any of these mixed marginals write n_i for the multiplicity at label i modulo 14, and D_{yi} for the number of 39-subsets of the indexed multiset containing a **particular** index of label i and having quotient sum y. Columns with n_i=0 are omitted. These are exact integers: compute F_k(y), the counts of k-subsets, with direct subset DP. Removing one index of label i yields E_0=delta_0, E_k(y)=F_k(y)-E_{k-1}(y-i). Then D_{yi}=E_38(y-i).

Let p^e be 16 or 49 and let S_i be the sum of all p-primary coordinates of elements of label i, in Z/p^e. A fixed primary coordinate of a group element in quotient fibre y ranges uniformly over y mod p plus p times the integers from 0 to p^{e-1}-1, each repeated N/(14 p^{e-1}) times. Summing these coordinates over all group elements in the fibre, and using perfection of the original set, gives

    sum_i D_{yi} S_i = (N/14) ((y mod p) + (p^{e-1}-1)p/2) mod p^e.

Since every element of label i has its primary coordinate congruent to i mod p, write S_i=(i mod p)n_i+p X_i. Substitute, check divisibility of the right-hand side by p after subtracting the base, and divide by p. This gives a linear congruence system in X modulo p^{e-1}. Any actual basis must solve it.

The exact solver over Z/p^k uses row and column swaps, unit scaling, and invertible row and column additions. Pick a remaining nonzero entry of minimum p-valuation v, normalize to p^v, and clear the remaining entries in its row and column by divisibility. Induct. The diagonal entries p^v must divide the corresponding transformed right-hand-side values, and zero rows must have zero right-hand side. This criterion is necessary and sufficient for the congruence system itself. No modular division by nonunits is used except after checking ordinary integer divisibility.

The 222 mixed survivors split as follows:

| scalar | C16 feasible | C49 feasible | number |
|---|---|---|---:|
| exceptional | yes | yes | 2 |
| ordinary | yes | yes | 169 |
| ordinary | no | yes | 51 |

The 51 impossible cases are therefore genuine exclusions under the input theorems. None of the 171 remaining cases has been certified to occur.

## Reproduction

Run from the dossier (Python 3, C++17 g++):

    python sims/central39_c7_c14_agent52.py

The driver regenerates the scalar modular candidate list, compiles the two C++ filters in a temporary directory, validates the final scalar and signed profiles by exact integer DP, and runs both primary lift systems. It uses the pre-existing pure-integer functions poly, central, affine_solutions and canonical in sims/prime_quotient_digit_lift_agent52.py (no external numerical solver). All modular products fit signed 64-bit arithmetic; the dot product before reduction is performed only at modulus 29. The Python arithmetic is arbitrary precision. The modular sieve uses only necessary equalities; every claimed exact uniformity is separately checked.

Next: exploit the order-112 and order-98 mixed marginals, quadratic/third moments, and common refinement with the independent C22 lane. First incidence by itself has not closed the 171 profiles. No novelty or verified-count claim.
