# Simultaneous E-inclusive anchored adjacent-pair MAK domain (Agent55)

Issue #4169. Complete restricted classification, subject to independent review. This does not resolve Q32/Q33 or increase the original-problem count.

**Theorem.** On permutations of every length n>=4, let F=M+H, where M is MAK and H belongs to the narrow correction span P,S,T,E,LB,RB,EP (the A104 notation; both LA and RA omitted). Exactly 38 distinct long Mahonian functions occur. Every one has a positive integral pattern expression of length <=4. These include the 13 laws of the E-free rank-23 domain and belong to the previously proved explicit family of 158. Thus the novelty is the exhaustive classification across the entire macro norm range, not a new individual law. The correction span has dimension 26; the result permits arbitrary signed real input coefficients.

| q=1440 lim E H_n^2/n^2 | 0 | 48 | 72 | 120 | 264 | 288 | 360 | 480 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| laws | 1 | 8 | 8 | 4 | 8 | 4 | 3 | 2 |

## Primitive restriction

Use the A7 exact mean-zero coordinates x in Z^32, six variance equations x^T Q_i x+2b_i^T x=0, and A14 macro quotient y in Z^15. Integrality follows from the existing unimodular evaluation theorem, not an integer-input hypothesis. Restrict the raw columns to indices 0..23,30..35,42..49. Rational rank reduction on S4/S5 gives rank 26, with two independent mean conditions leaving rank 24. Projection to the macro quotient has rank 7 with pivot rows 0,1,2,4,7,8,9. The restricted lattice is primitive, exactly
```
y=(z0,z1,z2,z2,z3,0,0,z4,z5,z6,0,0,0,0,-z0-z1-3*z2-z3-z4-z5-z6).
G7=
48 -12 0 0 -12 8 -4
-12 48 0 0 -12 -4 32
0 0 48 36 60 36 36
0 0 36 32 60 32 32
-12 -12 60 60 168 68 56
8 -4 36 32 68 40 28
-4 32 36 32 56 28 64
```
The entire 17-dimensional mean-zero macro kernel K is contained in the domain, verified by joint rank 24. The all-order literal span follows from existing narrow evaluation injectivity. With Z=[E_pv Y|K], use A7 coefficients lambda=(7950,-7240,38710,-25420,26855,90393), D=100000. Exact rational LDL of P=Z^T(sum lambda_i Q_i-DG)Z has positive diagonal; c=Z^T sum lambda_i b_i gives c^T P^-1 c/D<1848 (about 1840.0799). Completing the square gives q<=1824 since q is a nonnegative multiple of 24.

## Exact projected variance gate

For any positive-definite rational weighted variance matrix A=Z^T(sum lambda_i Q_i)Z/D and c as above divided by D, a Mahonian function must satisfy (z,k)^T A (z,k)+2c^T(z,k)=0. Partition A into blocks B,J,J^T,K0 of sizes d,17, and c=(a,b). Minimizing over real k gives the necessary ellipsoid
```
z^T S z+l^T z+k0 <= 0,
S=B-J K0^-1 J^T,
l=2(a-J K0^-1 b),
k0=-b^T K0^-1 b.
```
This relaxation is valid even though the residual coefficients must eventually be integral. For rank 26 the exact norm ellipsoid gives coordinate caps (9,13,18,31,9,23,15) via floor(sqrt(qmax*(G7^-1)_ii)). Replace each rational coefficient by its floor after scaling by 10^6. The error in the polynomial is bounded by (sum caps)^2+sum caps+1=14043. Reject only if the resulting integer polynomial exceeds 14043 (signed 128-bit accumulation). Thus no floating-point tolerance can exclude a true solution.

## Exhaustive census and analytic sufficiency

Enumerate the complete q<=1824 integral Gram ellipsoid using integer-scaled LDL rows and exact integer square roots, rejecting q not divisible by 24. Apply projected gate, A7 leading cubic congruence, rearrangement support and homogeneous extreme slopes, then the unchanged exact A7 S4/S5/S6 shift join. Local exact counts:

| Stage | Count |
|---|---:|
| norm-lattice directions, q multiple24 | 16203189 |
| projected gate | 698068 |
| cubic and rearrangement support | 222786 |
| nonempty exact extreme/cubic directions | 140006 |
| exact extreme/cubic pairs | 321460 |
| S4 group-A entries inspected | 125549911 |
| exact S4 joins | 258208100 |
| nonempty S5 shift groups | 90871135 |
| S5 exact plus mean and leading variance | 419 |
| S6 exact | 38 |

Maximum q sent to the exact join is 1752. All survivors were matched by exact literal S4/S5 score signatures to the 38 labels in [PairEDomain55.txt](../sims/PairEDomain55.txt). The labels name already established analytic laws, not extrapolated histograms: shellN is the Nth non-comment row (1-based) of shell_positive14.txt, proved by A14/A86/A32; one:N is the zero-based row of BoundaryOneSided32.txt, proved by A32; rot:source direction q is the corresponding row of BoundaryRotation32_small.txt, proved via A32's boundary rotations. MAK and endpointmixed are explicit seed laws, the latter proved in A86's mixed-MAK work. Existing narrow literal injectivity lifts equality of signatures to all n>=4. All corresponding positive length<=4 certificates are already proved. Thus the finite necessary gate and exact known-law identification yield complete all-order sufficiency. Arbitrary Mahonian assignments at n<=3 may be restored by existing positive length-four padding. LA or RA terms outside this span and unrestricted narrow Q32/Q33 remain open.

Reproduction: generate A7 exact moment/cubic/support/slope data with mak_extreme_shell_agent7.prep, compute the restricted lattice and projected inequality as above, and run the restricted filter followed by mak_extreme_census_agent7.cpp on its emitted directions. The integer output format is unchanged from A7. The generic reproduction implementation is being preserved separately; the exact counts above are from the locally completed computation. Independent review and external priority pending.
