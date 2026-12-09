# Logarithmic-derivative strengthening of the Biró gap (Agent 9)

**Author-level companion theorem; independent review requested.** This does not alter the already internally verified A88 disproof of I=L=3/4 or add another original-problem count. It substantially strengthens [the first A9 two-gap theorem](independent-gap-review-agent9.md).

For a primitive cyclic quotient U of order t dividing p−1, write the normalized two-valued indicator polynomial's degree as t−h. If t>4h, put e=t−4h. Then
```
9h <= 2t + epsilon,  epsilon = 1 if t=p−1, and 0 otherwise.
```
Thus every proper quotient has degree ratio d>=7/9, and L>=7/9. Any d strictly between 3/4 and 7/9 can occur only in a full quotient
```
h=2e+1,  t=9e+4,  p=9e+5,  e positive even.
```
The exact checks below exclude the first three primes (23,41,59); 77 and 95 are composite. Consequently
```
87/112 <= I <= 7/9,     7/9 <= L <= 4/5.
```
The lower bound I>=17/22 is fully analytic; the stronger 87/112 uses the finite checks. No claim of exact I or L. The only possible remaining violation of d>=7/9 has p=18s+5 prime >=113 and d=7/9−1/(9(p−1)).

## Proof of the improved gap

Use the notation and exact degree data in [A9's independent reconstruction](independent-gap-review-agent9.md), which are proved there from the primitive fiber and Newton identities. After complementing, b=|C|<=v=t−b, u=v−b. Let F=X^b+P, G=X^v+Q be the monic complementary root polynomials. Write
```
R=Q+X^u P,  W=2X^u P−R,  S=R^2+4X^u,
a=deg P=b−h=h+r−u,  r=deg R=v−2h=(e+u)/2,
deg W=h+r,  deg S=2r.
```
Here F G=X^t−1, R F=X^uP^2−1 and W^2=S+4X^v R. All constants P(0), Q(0) are nonzero. Let D denote Euler differentiation X*d/dX (a derivation preserving every ideal (X^m)). The differential quotient of the square identity is the actual polynomial
```
J = 2 R D W−(vR+D R) W,
W J = R D S−(vR+D R) S.
```
The RHS has degree 3r with leading multiplier r−v=−2h nonzero in F_p. Thus k=deg J=2r−h=e+u−h>=0.

If h<=2e the claimed inequality already holds. Otherwise h>2e (equivalently 9h>2t), so h>=2 and u>=h−e>e. The strict primitive fiber bound bv>ht gives u^2<t(t−4h)=te<t^2/9; hence 3u<t and b>u. In particular R(0)=Q(0)!=0, and the factor identity gives
```
RP+1=X^uP^2−X^b R,   RP≡−1 mod X^u.
```
Expanding J using W=2X^uP−R gives the exact identity
```
J = vR^2−R D R+2 X^u T,
T = (2u−v)RP+2R D P−P D R.
```
The polynomial vR^2−R D R has exact degree 2r and nonzero leading multiplier v−r=2h. Since deg J=k<2r, the equality implies T!=0 and deg T=2r−u=e. Its constant term is v−2u. Define
```
K=(T−(v−2u))/3.
```
This is a nonzero polynomial of exact degree e>0 and K(0)=0 (p>t>8). In the quotient ring F_p[X]/(X^u), R and P are units, RP=−1 and R D P+P D R=0. Substitution into T gives
```
T ≡ v−2u+3(D R)/R,  D R ≡ K R mod X^u.
```
Similarly D P≡−K P mod X^u. Because K has exact positive degree, D R−K R and D P+K P are nonzero of degrees r+e and a+e. Thus
```
u<=r+e,  u<=a+e,  i.e. u<=3e and 3u<=2h+3e.
```
These additional constraints hold throughout h>2e.

To finish, suppose h>2e+epsilon and write m=u−epsilon. Then k<m and e+k=u+2e−h<m. Reduction of J modulo X^u gives J≡vR²−R D R. The j-th coefficient of this RHS is (v−j/2)*[X^j]R². For 0<=j<u, 2v−j=t+u−j is strictly between t and 2t. Since p=gt+1 with positive integer g, this multiplier can vanish only for g=1 and j=u−1. Therefore all coefficients of R² at k<j<m vanish, i.e.
```
R² ≡ B mod X^m,    deg B=ell<=k,    B(0)=R(0)^2!=0.
```
The Euler derivation applied to R² and D R≡K R gives D B−2 K B≡0 mod X^m. But this polynomial is nonzero of exact degree e+ell (the term 2 K B has degree strictly larger than D B), and e+ell<=e+k<m. Contradiction. Thus h<=2e+epsilon, equivalently 9h<=2t+epsilon. This argument uses the one-characteristic exception exactly; it does not assert an uncorrected 7/9 gap for full quotients.

For d<7/9, 9h>2t and so epsilon=1, h=2e+1, t=9e+4. As t=p−1 is even and e>0, e is positive even. The ratio is (7e+3)/(9e+4)=7/9−1/(9t), increasing with e; smallest e=2 gives 17/22. Along primes tending to infinity, full quotients have t=p−1 tending to infinity, and all proper quotients satisfy d>=7/9, proving L>=7/9. The F19 witness at 7/9 and fifth-power subgroup examples at 4/5 from the earlier work give the upper bounds.

## Exact elimination of p=23,41,59

For h=t−degree, the fiber moments S_j=sum_{x in C} x^j in F_p satisfy S_1=...=S_{h−1}=0, S_h!=0 (proved in the linked reconstruction by geometric summation of the indicator). Thus it is enough to exhaust subsets satisfying those moments; no size/stabilizer assumption is required for this finite check.

[Exact C++ checker](sims/biro_necklace9.cpp) blob `1b6b18a6446cfe59a1dafc35fa0228f76a576d8e`. Compile on x86-64:
```sh
g++ -O3 -march=native -std=c++17 biro_necklace9.cpp -o check
./check 23 5 10
./check 41 9 18
./check 59 13 26
```

Completeness of the symmetry reduction: choose generator g of F_p^*. Encode C by a binary word of length n=p−1 indexed by g^i. Multiplying C by g^s rotates this word and multiplies S_j by nonzero g^{sj}; all zero/nonzero tests are invariant. Select a lexicographically minimal cyclic rotation. Generate its first half using this recursion: if an already generated prefix has period q, the next bit must be at least its q-back bit. Otherwise the rotation by q would coincide with the original through the comparison prefix and be lexicographically smaller. Equality retains the period; strict increase sets the period to the entire new prefix length, which is always a period. Starting from the empty prefix and sentinel 0, the code tries exactly these two allowed branches. Induction therefore includes every necessary first-half prefix, whether or not a generated prefix actually extends to a minimal full rotation. This is sufficient for exhaustive exclusion. The second half is enumerated without restriction in Gray-code order (i xor (i>>1), a bijection on bit masks). Each left entry stores the literal first h−1 residues and the h-th residue. Each right mask computes their additive inverses. A witness requires equal first h−1 coordinates and unequal last coordinates. The hash table uses exact comparison of all packed residue bytes and the final residue; hashing is only an index, not a probabilistic filter. Duplicates with identical key and final residue may be merged; different final residues are retained. For the given p<=59 the SIMD sum of two residues lies below 128, so signed byte comparison and subtraction perform exact modular addition without overflow. Generator is checked by explicit powers.

Observed exact results (all NO WITNESS):
| p | h | generator | first-half prefixes | distinct key/final-residue pairs | right masks | matching pairs |
|---:|---:|---:|---:|---:|---:|---:|
| 23 | 5 | 5 | 412 | 412 | 2,048 | 3 |
| 41 | 9 | 6 | 111,013 | 111,013 | 1,048,576 | 6 |
| 59 | 13 | 2 | 38,458,184 | 38,458,184 | 536,870,912 | 3 |

Independent ordinary (no orbit reduction) Python meet-in-middle checks for p=23,41 found respectively 4 and 16 full-word zero-moment matches and zero nonzero final moments. The normalized counts differ because rotations are identified; the existence conclusions agree. The p=59 search used ~1 GiB hash storage and completed in about 2 minutes locally. The two next possible p are 77=7*11 and 95=5*19, so any remaining exception has e>=12, t>=112. Hence d>=87/112.

## Additional boundary structure

If a proper quotient satisfies h=2e, u=e (the k=0 case at d=7/9), then t=9e, b=4e, v=5e, r=e, a=2e. The same coefficient comparison (now all multipliers nonzero for j<u) gives R² constant modulo X^e. Since R(0)!=0 and p odd, R=R0+R1 X^e. Write P=P0+X^e U with deg U<=e, using RP≡−1 mod X^e. The exact equality
```
RP+1=X^e(P²−X^(3e)R)
```
after division by X^e and reduction modulo X^e shows R0 U+R1 P0≡P0²; so U is constant modulo X^e. Thus F=X^(4e)+P contains only powers of X^e, and its root set is stabilized by the order-e subgroup of U. Primitivity forces e=1. This classifies the balanced residual-degree-zero proper-quotient boundary, not the general h=2e case.

## Formal verification scope

[BiroLog9.lean](BiroLog9.lean), blob `3eafe223b07f3015ec3d9bfa27b40721a770260f`, locally kernel-checked on Lean 4.36.0-rc2: fourteen reports, standard axioms only. It formalizes the exact quotient expansion, the unit-ring logarithmic derivative and its inverse, the square derivative congruence, characteristic-safe leading coefficient, all ratio/exception arithmetic, and the period-prefix condition establishing the symmetry reduction. [BiroGap9.lean](BiroGap9.lean) supplies the characteristic exceptional-coefficient theorem and exact geometry. The finite-field subgroup and polynomial degree/divisibility bridges are written mathematical arguments, not a full end-to-end Lean theorem. The finite computations are reproducible exact programs, not kernel-certified complete enumerations; a direct large kernel reduction for a separate checker was resource intensive and was stopped rather than misreported as a pass. No sorry or native_decide in the published Lean evidence.

Remaining hard task: rule out the characteristic exception at all p=18s+5>=113 (or find an explicit witness), and determine L. The exact low ODE and residual-degree constraints provide a much smaller algebraic search space than arbitrary subset enumeration.
