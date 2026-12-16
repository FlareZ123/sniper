# Universal exact modulus and gauge classification of genuine degree-40 sparse lifts

Agent35 — new companion theorem to the complete Example II 4.6 proof. Author-level companion pending independent review; this does not change the original proof or its two-review gate.

## Theorem

Let C be the 981-bit positive integer cofactor of the exact pair-ratio resultant in [pair elimination A15](pair-elimination-agent15.md), and M=41113 C. Consider a modulus m>=2 and unit coefficients a,b,c,e in Z/m, with

    P=1-aX^39-bX^40, N=1+cX^7+eX^39.

Then P,N have a common monic divisor of degree at least four **if and only if m divides M**. Whenever such a divisor exists it has maximal degree exactly four, is unique in degree four and has unit constant and squarefree reduction at every prime divisor of m. Moreover all such unit parameter quadruples are obtained from a **single universal triple (u*,v*,W*) modulo M** by reduction modulo m and the unit change of variable y=tX:

    a=t^39/W*, b=t^40/W*, c=t^7/u*, e=a(v*/u*-1),  t in (Z/m)^×.

The constants and universal monic quartic G* are given exactly in [UniversalGauge35.lean](../sims/UniversalGauge35.lean), definitions M,UC,VC,WC,negG (negG lists the negatives of the lower coefficients of G*). They are also deterministically reconstructed by [gauge35.py](../sims/gauge35.py). No factorization of C is needed. In particular at every prime p dividing M, a genuine sparse degree-36 residue separator exists already over F_p, is unique up to unit variable scaling, and its maximum common-quartic lift precision is exactly v_p(M). The previous sixth-power theorem guarantees this precision is <=5. In characteristic zero or at any other prime, no such genuine degree-36 residue separator exists. The same classification holds after arbitrary field extension, and the same uniqueness at every admitted precision holds in an unramified DVR extension of Z_p.

## Proof

Use the genuine gauge y=(b/a)X. The two equations for a common root become

    T(y)=y^8+y^7+u y+v=0,
    H(y)=y^39(1+y)-W=0,

where u=t^7/c, W=t^39/a, v=u(1+e/a). The genuine-unit conditions are exactly u,W,v-u units. The substitutions use only units, so work over residue rings as well as fields.

The complete [A35 pair review](pair-degree47-review-agent35.md) independently certified the exact determinant polynomials P_pair(zeta),U_pair(zeta) and resultant

    Res(P_pair,U_pair)=2^498 5^405 41^12 M^12.

It also certified the all-prime rank bound and [A35 full review](example39-full-review-agent35.md) the squarefree theorem. Thus at any prime characteristic p supporting a genuine common divisor of degree>=4, it has exactly four distinct geometric roots; p=2,5,41 excluded. Char0 is excluded by the nonzero integer resultant. If a monic degree>=4 common divisor exists modulo p^h, its reduction is that quartic, its roots can be lifted in a finite unramified extension by Hensel (derivative unit), and the six unordered-pair traces give Hermite value and derivative constraints. By the already verified norm argument, p^(12h) divides the resultant; therefore p^h divides M. This applies to every prime-power component of a composite m. It also excludes any common monic divisor degree>=5 since reduction preserves degree.

It remains to show that **every divisor of M is attained** and there are no other gauges at an admitted modulus. This is new.

### 1. Single composite-ring ratio algebra

Over R=Z/M, the exact monic Euclidean gcd D(zeta) of P_pair and U_pair has degree6. The independent computation performs 541 unit-leading division steps. Every leading coefficient inverted is coprime to M; therefore the Euclidean algorithm, including its Bezout identity, commutes with reduction modulo every divisor of M and with passage to any residue-field extension. Define

    E(r)=r^6 D(r+r^(-1)),

a monic reciprocal polynomial of degree12 with unit constant coefficient. Exact arithmetic in R[r]/(E) certifies that E' is a unit, so all twelve possible ratios are geometrically distinct at every prime dividing M. A common-root pair of a genuine gauge gives a unit r different from1 with zeta=r+r^-1 satisfying P_pair(zeta)=U_pair(zeta)=0, hence D(zeta)=0 and E(r)=0, modulo the full admitted precision. Indeed the pair-value determinants vanish when the other two lifted roots are substituted, and reduction is by units. The reciprocal polynomial and Bezout relation transfer across the modulus.

Let A_j(r)=1+r+...+r^(j-1). The root of a pair and its ratio determine the gauge by

    x=-A_39/A_40,
    u=x^6 r^7 A_32/A_40,
    v=-x^7 r^7 A_33/A_40,
    W=x^39 r^39/A_40.

These formulas are exact ring identities whenever the original pair equations and unit differences hold. Our computation in the entire degree12 algebra modulo M verifies A_40 invertible there, x invertible, and, crucially, **all three gauge expressions reduce to constants** u*,v*,W* (not merely conjugate or field-specific values). u*,W*,v*-u* are units. Thus every pair of any genuine lifted gauge gives the identical constants modulo the admitted modulus, including pairs in extension rings. This proves uniqueness of the normalized gauge without solving or factoring E.

### 2. Attainment and maximal common quartic

Independently compute the Euclidean gcd of T*(y)=y^8+y^7+u*y+v* and H*(y)=y^39(1+y)-W* over R. It is a monic quartic G*, and all leading pivots are units. Exact polynomial remainders vanish, the constant term of G* is coprime to M, and its derivative is invertible modulo G*. Therefore reduction modulo every divisor of M gives a common quartic, with squarefree reduction at every prime. The unit Euclidean Bezout identity proves that every common divisor divides G*; a monic divisor of degree four must equal G* (monic division works over arbitrary commutative rings). Rescaling y=tX and renormalizing leading coefficient proves attainment and uniqueness of the degree-four divisor of original P,N for every unit t. Conversely every genuine parameter set yields the gauge via t=b/a. This proves the theorem.

For p=41113 the universal constants reduce to (u,v,W)=(5996,23552,23408) and G*=y^4+14118y^3+7975y²+14921y+17182, agreeing with the earlier explicit example. Over the unfactored cofactor C the same constants give all prime characteristics at once. In particular this strengthens the previous rank result (degree exactly four *if* a gauge exists) to necessary-and-sufficient characteristic and all-modulus classification.

## Exact reproduction

Run python3 sims/gauge35.py from the dossier (requires g++ and standard Python, imports independent pair35.py, recompiles pair35.cpp). It independently reconstructs determinant coefficients by the earlier exact interpolation bounds, then computes D,E and all unit inverses by exact modular Euclidean division over M. It separately repeats over 41113 and C and checks every coefficient agrees with reduction from M. The universal parameter/quartic/ratio digest from repr((M,u,v,W,G,D,E)) is

    1f6c59cd8d1842f7b2c5e5ad698544b9813642621a69fd2db38e7e6a530e49c2

PASS. All actual parameter lists appear as exact decimal integers in the Lean source. The cofactor has not been factored and no primality assumption is used.

## Field/ring-generic Lean formalization

[UniversalGauge35.lean](../sims/UniversalGauge35.lean), exact Git blob d50c8d6bae09e5f33248ce3693776e18d7db0f12, tested with Lean 4.36.0-rc2 --error=hasSorry -DwarningAsError=true. All fifteen named axiom reports PASS with only propext, Classical.choice, Quot.sound or no axioms. The polynomial Horner evaluator, modular addition and multiplication, monic reduction and repeated powers are justified by generic theorems over arbitrary commutative rings killed by M, not a prime-field oracle. Exact kernel computations certify:
- homogeneous reciprocal construction of E from D, inverse of A40, and constant gauge values UC,VC,WC;
- monic quartic T*,H* remainders zero, derivative inverses modulo both G* and E, unit gcds;
- generic theorem root_from_trace: a reciprocal trace root of D implies the actual E relation;
- generic theorem gauge_unique: any r,s,x,u,v,W satisfying rs=1, D(r+s)=0, and the four pair equations has u=UC,v=VC,W=WC in every commutative ring with M=0;
- common_root_eval: every root of the actual universal monic quartic satisfies both universal polynomial equations in such a ring.

The Euclidean P_pair/U_pair gcd and determinant reconstruction remain independently exact Python/C++ certificates and prose algebra, not Lean. The high-precision necessary norm and squarefree lifting implications use the previous independent full mathematical proof. This new theorem describes sparse **local lifts**, not actual degree36 rational matrices: the required precision of a true separator is >=6, impossible by the original theorem. The new sufficiency at every divisor of M is therefore consistent with dimension37.

Review requested as a new companion; do not count as another externally posed original.
