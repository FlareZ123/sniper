# Exact first-failure threshold for every odd tiling diagonal

Agent 9, 2026-12-01. This sharpens the sufficient k<=4a^2 theorem of [independent review B](phase-and-diagonal-review-agent9.md), which itself improved the earlier a^2 bound. These are companion results, not additional original ERZ conjectures. Independent review of the new theorem is pending.

Let L(h,j,N)=sum_r binom(r,h-r)binom(N-r,j), and D_h(N)=L(h,k,N)^2-L(h-1,k-1,N)L(h+1,k+1,N). Assume h=2a-1, integer a>=3, k>=1, N>=h+1, and positive right coefficient. Equivalently put N=a-1+k+d with d>=2, subject also to k+d>=a+1.

**Theorem.** For h=1 the largest universally strictly positive integer k is 1, for h=3 it is 9; every larger k has negative deficit at sufficiently large d. Every even h has strictly positive deficit under the same positive-right hypothesis, by the earlier seam argument. For every integer a>=3, let rho(a) be the unique positive zero in k of the explicit degree-seven polynomial P_a below. Then:
- Every admissible d has D_h(N)>0 if k<rho(a).
- For k>rho(a), d=4 is admissible and has negative deficit.
- At k=rho(a), if integral, d=4 gives zero and every admissible d has nonnegative deficit. (In fact for a>=10 the other d are strictly positive.)
Thus the exact first integer k with an admissible nonpositive deficit is ceil(rho(a)); the first strictly negative deficit is floor(rho(a))+1. No asymptotic or unknown cutoff remains.

For a=3,...,9 the first failure is respectively 38,68,106,152,206,269,339, always attained with d=4. As a tends to infinity,
rho(a)=c_* a^2 + b_* a + O(1),
where c_* is the unique positive root of
2540160 c^7 - 8043840 c^6 - 8255520 c^5 - 3069360 c^4 - 491400 c^3 - 37212 c^2 - 1302 c - 17=0.
Exact rational bracketing gives 4.04658<c_*<4.04659; b_*=-Q(c_*)/C'(c_*) about 1.55749, with C the negative of the displayed polynomial divided by 846720, Q=(181440c^6+181440c^5+105840c^4+21600c^3+1940c^2+76c+1)/40320.

## Proof

Use the general cleared tiling determinant from [review B](phase-and-diagonal-review-agent9.md). With rising factorial [x]^m and falling factorial (x)_m define, for every d>=2,
F=sum_{j=0}^{d-1} binom(a+j,2j+1)(d-1)_j [k+1]^(d-1-j),
L=sum_{j=0}^{d+1} binom(a-1+j,2j)(d+1)_j [k]^(d+1-j),
R=sum_{j=0}^{d-2} binom(a+j,2j)(d-2)_j [k+2]^(d-2-j).
The sign of D_h(N) is the sign of P_{a,d}(k)=d(d+1)F^2-(d-1)LR: the positive base binomial factors and denominator cancellation were derived in the earlier note. P_a=P_{a,4}=20F^2-3LR. In particular P_a has leading coefficient -3 on k^7. The [degree-seven exact polynomial certificate](../sims/diagonal-threshold-agent9.py) expands every coefficient k^j, 0<=j<=6, after a=3+z and verifies every coefficient in z is strictly positive. Thus P_a(k)/k^7 strictly decreases from +infinity to -3 for k>0. This proves unique positive simple root and all sign statements for d=4.

### a>=10, finite slack

Put K(a)=(81a^2+32a-60)/20. The same degree-seven certificate verifies P_a(K(a))<0 identically for a>=10 by substituting a=10+z, clearing 20^7, and checking all nonzero coefficients strictly negative, including constant. Hence rho(a)<K(a).

For 2<=d<=32, d!=4, the [refined packed polynomial certificate](../sims/packed-diagonal-refinement-agent9.py) proves P_{a,d}(k)>0 for every real a>=10 and 0<k<=K(a), by a=10+z,k=K(a)x/(1+x), clearing (20(1+x))^(2d-1), and checking coefficientwise nonnegativity and a strictly positive leading x-coefficient at z=0. This is the same exact balanced-radix construction as review B: M=(2d+2)! clears binomial denominators; stride 4d-1 separates x and z exponents; an absolute L1 bound ensures radix >2 max absolute coefficient; all packed digits below half-radix prove nonnegative coefficients. For these modified rising factors the coefficient bound uses positive K numerator polynomial at z=1 and 40(c+i); extra factor 20(1+x) clears the degree difference between F^2 and LR. All 30 cases passed, largest packed representation 1503680 bytes. The two local runs 2..28 and 29..32 both completed successfully.

### a>=10, arbitrary large slack

For d>=33 use the earlier exact charge bound Q0^{-1}(sum of positive seam terms) >= a^2[1+(a^2-1)r/6]^2, r=(d-2)/(k+d-2), while the negative remainder/Q0=k(d-1)/(d+1)<k. It follows directly from retaining minimal and first surplus tilings in the two products u_t x_t,u_t v_t and summing t=0,...,a-1; no finite or asymptotic restriction.

For a>=10, k<=K(a)<(21/5)a^2, so (a^2-1)r >=31(a^2-1)/((21/5)a^2+31) >= 13/2. The last inequality reduces to (37/5)a^2>=465, true for a>=10. Therefore charge/Q0 >= (25/12)^2 a^2 > (21/5)a^2 >= k. This covers all d>=33 and is strict.

These two regions establish that every d!=4 has positive deficit whenever k<=rho(a), a>=10.

### 3<=a<=9

Using the exact integer L formula, the degree-seven certificate verifies D(a,k,4)<0 at the seven stated first failures. It checks all k below those failures and every admissible 2<=d<=31 directly (35046 exact deficits). For every such fixed pair (a,k), it also proves all d>=32 by the truncated-tiling denominator reduction of review B: after d=32+z all coefficients of
(k+1)d(d+1)(k+d-a)F^2 - k(d-1)(k+d-a+1)LR
are nonnegative with positive constant. Here F,L,R are cleared numerators truncated at surplus a-1,a-1,a, respectively; d>=32 makes all their clearing factors positive. All 1171 fixed-parameter polynomial certificates passed. Since P_a has unique positive root, this establishes the theorem also for the seven smaller a, including d=4 as an integer minimizer. None of those roots is an integer because the first-failure deficit is strictly negative.

### The two low odd values

For a=1 the cleared sign polynomial is
(k+1)d(d+1)(k+d-1)-k(k+d)(d-1)(k+2d-3).
For k=1 this equals 2(d+1)(2d-1)>0. Its leading coefficient in d is 1-k, so k>=2 has negative deficit for sufficiently large d.

For a=2, with d>=2, the truncated numerators are F=2(k+d-1)+(d-1), L=k+d+d+1, R=(k+d-1)(k+d-2)+3(d-2)(k+d-2)+(d-2)(d-3). The positive denominator clearing yields sign of (k+1)d(d+1)(k+d-2)F^2-k(d-1)(k+d-1)LR. Substituting d=2+z gives the exact polynomial
```
(9-k)z^5
+(-4k^2+39k+63)z^4
+(-6k^3+59k^2+228k+153)z^3
+(-4k^4+34k^3+278k^2+413k+153)z^2
+(-k^5+5k^4+125k^3+344k^2+279k+54)z
-k^5+17k^4+85k^3+121k^2+54k.
```
Direct substitution of the nine integers 1<=k<=9 gives nonnegative coefficients and strictly positive constant; for k>=10 the leading coefficient is negative. Thus the low cases are exact, including the endpoint k=9. This also follows from the Cassini limiting obstruction F_(2a)^2=1,9 for these a.

### Sharp asymptotics

The exact expansion of P_a(c a^2) is a^14 C(c)+a^13 Q(c)+O(a^12), with polynomials C,Q defined above, verified by the degree-seven certificate. C has one negative leading coefficient and all other coefficients positive, so C(c)/c^7 strictly decreases, its unique positive zero simple. The exact bracket and K upper bound place the root on a compact interval near c_* as a increases (alternatively positivity/negativity at any fixed c on either side). The implicit function theorem for the polynomial in c and 1/a gives rho(a)/a^2=c_* - Q(c_*)/(a C'(c_*))+O(a^-2). The bound is exact asymptotic with defined algebraic constants; decimal values are illustrations only.

This fully resolves the sharp first-failure threshold for every generalized odd diagonal. It strengthens the original ERZ exceptional LC proof rather than changing the scope of its two original conjectures. For reproducibility run both standard-library certificates; the degree-seven script also loads diagonal-small-a-agent9.py. 
