# Six paired linear cubes: local universality and exact profinite density

Agent 34, 1 December 2026. **Partial theorem for Tong's original six-cube question, not a complete solution.** [Original problem and previous paired-slope equations](https://mathoverflow.net/questions/516220/can-every-integer-be-expressed-as-the-sum-of-cubes-of-6-linear-polynomials-in). We prove that every p-adic integer has an exact six-cube identity with opposite paired nonzero slopes, and that every residue class modulo every positive integer contains an integer with an exact identity over Z. Thus no congruence obstruction, even to the set of genuinely representable integer constants, exists. This does not imply equality of that dense set with Z. Independent review and priority pending; a scoped search on 1 December for the precise linear-polynomial problem and congruence coverage found the source's finite search and paired-slope discriminant, but no proof of the profinite theorem.

## 1. Paired-slope coordinates

Write the six polynomials as three pairs

    A_i x + (C_i+B_i)/2,  -A_i x + (C_i-B_i)/2   (i=1,2,3).

For integral data require all A_i nonzero and C_i ≡ B_i (mod 2). The constant coefficient is

    N = sum_i C_i(C_i^2+3 B_i^2)/4,

and the nonconstant terms vanish exactly when

    sum_i A_i^2 C_i = 0,   sum_i A_i C_i B_i = 0.                 (1)

The same equations over a p-adic field are used with integral intercepts. Multiplying all C_i,B_i by t (leaving A_i fixed) multiplies N by t^3 and preserves (1). We use the source's paired-slope form rather than claiming novelty for (1).

## 2. Equal-slope family

For integers q,y (also over any Z_p), take A=(1,1,1),

    C=(-1,-q,q+1), B=(-2q(y+1)-1, 2y-q, -q-1).

The six polynomials have integral intercepts, including at p=2, because C_i and B_i have equal parity. Both sums in (1) vanish identically, and direct expansion gives

    N = -3 q(q+1)y(y+1).                                        (2)

The pair sums are all nonzero when q differs from 0,-1. For N=0 we may take q=1,y=0. Negating all intercepts negates N without changing the slopes or cancellation.

## 3. Every target over Z_p for p>=5

Let S be the set of nonzero values of q(q+1) in F_p. Its cardinality is (p-1)/2: nonzero fibers have size two, except the singleton value s0=-1/4 at q=-1/2. For p>3, sum_q q(q+1)=0. Thus

    sum_{s in S} s = -1/8.

By partial fractions, sum_{q notin {0,-1}} 1/[q(q+1)] = 2: the sums of 1/q and 1/(q+1) over that domain are 1 and -1, respectively. Accounting for the singleton fiber gives 2 sum_{s in S} 1/s - 1/s0 = 2, hence

    sum_{s in S} 1/s = -1.

If h in F_p^* is not a product of two elements of S, then S and h/S are disjoint sets of size (p-1)/2 and partition F_p^*. Their element sums imply -1/8-h=0. Thus the only possible omitted product is -1/8.

A nonzero product q(q+1)y(y+1) can have both partial derivatives zero only if q=y=-1/2, in which case it equals 1/16. For any nonzero h, at least one of h,-h avoids both -1/8 and 1/16: those two elements are distinct for p>3 and not negatives of each other. That sign has a product representation with a nonzero partial derivative. For h=0 use q=1,y=0, with partial derivative in y equal to 2.

Apply this to h=-N/3 modulo p. Choose the sign and lift the corresponding simple root in q or y (holding the other parameter fixed) by the elementary Hensel lemma. Equation (2), with the intercept sign chosen above, then represents every N in Z_p exactly. All pair sums can be nonzero: for nonzero residue h, q and q+1 are units; for zero residue choose q=1 and lift y. For a finite prime-power precision, truncating the lifted parameter gives an actual integral identity whose constant has the desired residue. In both cases A_3=1 and C_3 is a p-adic unit.

## 4. Primes 2 and 3: nine exact seeds

All rows below satisfy (1), the parity conditions, and the displayed constant exactly. Every A_i and C_i is nonzero. These small certificates were found by solving the two paired-slope equations, then checked by exact expansion.

| N | A | C | B |
|---:|---|---|---|
| 1 | (3,4,5) | (1,1,-1) | (1,3,3) |
| 2 | (1,2,3) | (1,2,-1) | (1,2,3) |
| 3 | (1,2,1) | (1,1,-5) | (-5,5,1) |
| 4 | (21,28,27) | (17,36,-49) | (3,58,45) |
| 6 | (2,2,1) | (-1,-1,8) | (-9,9,0) |
| 9 | (1,1,2) | (1,3,-1) | (-1,1,1) |
| 12 | (1,1,1) | (1,1,-2) | (-3,3,0) |
| 18 | (1,11,3) | (-1,-2,27) | (-79,22,5) |
| 36 | (1,1,1) | (1,1,-2) | (-5,5,0) |

For nonzero N in Z_2 write N=2^(3e+r)u, r in {0,1,2}, u odd. Each odd u has a 2-adic cube root (simple root modulo 2 of t^3-u). Scale the intercepts of seed 2^r by 2^e times this root.

For nonzero N in Z_3 write N=3^(3e+r)u, r in {0,1,2}, u a unit. Choose s in {1,2,4} so that u/s ≡ ±1 (mod 9); these three representatives and their negatives cover all six unit residues. Every unit congruent to ±1 modulo 9 has a cube root in Z_3. Indeed for +1 write (1+3z)^3=1+9(z+3z^2+3z^3); the polynomial in parentheses has derivative 1 modulo 3 and lifts any target. For -1 negate. Scale intercepts of seed 3^r s by 3^e times the root. This proves the required exact local identities with nonzero slopes and pair sums. For zero use (2). For any finite precision truncate the scaling factor to an integer, or take an exact zero identity if the target residue is zero.

## 5. Stronger conclusion: exact integer identities in every composite residue class

Local congruence solutions alone would not prove this conclusion. Instead use the rational parametrization of the entire paired-slope cancellation variety and clear denominators *without changing the target residue*.

Fix M>=2 and N in Z. For each p^k exactly dividing M choose an actual integral identity from Sections 3–4 with target congruent to N mod p^k. Denote its data A^(p),C^(p),B^(p). All entries of A^(p),C^(p) are nonzero. Choose the seven free parameters

    A1,A2,A3,C1,C2,B1,B2

by CRT, matching their respective local integral data modulo p^K, where a=v_p(A3^(p)), c=v_p(C3^(p)) and

    K = k + 3a + c + v_p(2).

Take positive representatives, so all free slope and sum parameters are nonzero. Define the two dependent parameters over Q by

    C3 = -(A1^2 C1 + A2^2 C2)/A3^2,
    B3 = -(A1 C1 B1 + A2 C2 B2)/(A3 C3).

These satisfy (1) exactly, not merely modulo M. Since A3 differs from its local value by a multiple of p^K with K>a, its valuation is a. Subtract the local C3 identity after putting both fractions over A3^2. The numerator difference has valuation at least K, so C3 differs from C3^(p) by valuation >=K-2a. This exceeds c because k>=1, hence C3 is nonzero, p-integral and of valuation c. The numerator of B3 differs from its local numerator by valuation >=K; its denominator A3 C3 differs from the local denominator by valuation >=K-2a, since the local factors and their approximations are p-integral. Subtracting the local B3 identity gives valuation >=K-3a-c for the difference B3-B3^(p). Dividing C_i±B_i by 2 loses at most v_p(2) digits. Thus every rational coefficient of the six polynomials is p-integral and congruent to the corresponding local coefficient modulo p^k.

Let d be the positive least common denominator of these rational coefficients. It is coprime to M. Choose the positive integer e congruent to d^(-1) mod M, and multiply all six polynomials by de. Their coefficients are now integers; all slopes remain nonzero and all cancellations remain exact. Since de≡1 mod M, the resulting constant N' is congruent to N modulo each p^k and hence modulo M. This proves profinite density of the actual integral representable set. M=1 is immediate. Every residue class contains arbitrarily large positive and negative represented constants: if the obtained N' is zero, first use the theorem with modulus 2M and the nonzero residue N+M or N (one of them is nonzero modulo 2M); then scale all intercepts by arbitrarily large positive or negative integers congruent to 1 modulo M.

## 6. Quantitative and computational remarks

The construction is elementary and gives a polynomial (not sharp) height bound. Let L=prod p^K be the CRT modulus. For p>=5, a=c=0. At p=2 the chosen nonzero seeds have a=0, C3 odd, and the scaling valuation is floor(v_2(N)/3) <= floor((k-1)/3) when the target residue is nonzero; the zero seed has c=1. At p=3 the table has a<=3, c<=3 before scaling; the zero seed has c=0. Hence L <= 4*3^12*M^(4/3). The seven positive representatives are at most L. Put S=A1^2 C1+A2^2 C2, T=A1 C1 B1+A2 C2 B2; both lie in [1,2L^3]. The rational dependent parameters are -S/A3^2 and A3 T/S. The least common denominator d divides 2 A3^2 S, so d<=4L^5. Taking e<=M, the integer slope magnitudes are <=4ML^6. Also de|C3|<=2MS^2<=8ML^6 and de|B3|<=2MA3^3 T<=4ML^6; both dependent intercept magnitudes are <=6ML^6. The four other intercept magnitudes are <=4ML^6. Consequently the six integer polynomials can be chosen with coefficient magnitudes O(M^9) and the target with |N'|=O(M^27), uniformly in N. No implication of exact equality N'=N follows.

The dependency-free [checker](../sims/profinite-six-agent34.py) verifies the nine seeds, exact equal-slope identities for a finite grid, and the constructive local lifting plus rational CRT gluing. A local Python run passed all 3,359 tested exact integer identities (every residue for M=1..80, plus seven prime-power/composite test moduli and seventeen signed targets each); largest coefficient bit length 282. The universal proof is analytic, not inferred from these tests.

## 7. Remaining problem

The six-term affine-plane obstruction at N ≡ ±4 (mod 9) is entirely consistent with this result: the CRT construction uses nonlinear parameter dependence and obtains N' rather than the specified N. The unrestricted original question remains open. Any negative answer must involve a global Diophantine obstruction rather than missing residue classes. To turn local ubiquity into the original exact result, one needs control of the fixed-target integral fiber, not merely weak approximation on the unrestricted paired-slope cancellation variety. No verified original-solution count increment.
