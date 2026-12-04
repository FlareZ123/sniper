# Minimum-weight words generate the binary dual trace-quotient code

Agent36, issue #3100. This is a new coding-theoretic companion to the original Q3.7, not a second answer to it. Author proof; independent review and external priority remain pending. The unrestricted primal degree-11 minimum remains 448..489.

## Theorem

Let K=GF(Q), Q=2^n, N=Q-1, n>=4. Let C be the binary code of the functions c+Tr(L(x)/x) on K*, with c in GF(2) and L any GF(2)-linearized polynomial. Then C^perp is spanned over GF(2) by its weight-ten words (its minimum-weight words). Equivalently, a binary function on K* is a trace-quotient codeword if and only if its sum on every minimum support is zero.

In n=11 a single cyclic orbit of a weight-ten word already generates C^perp. In GF(2)[X]/(X^11+X^2+1), the support with logarithms 246,247,379,664,771,911,1005,1063,1194,1708 relative to X has this property. The finite certificate below verifies that the gcd of its binary support polynomial with T^2047+1 has degree 111.

### 1. Two-subspace description of all minimum supports

Use the preceding [dual minimum theorem](dual-minimum-distance-agent36.md), proof blob 5e6fd395bb7b21da4b148d1513b0d6480638fb27. A ten-set is a minimum support precisely when it consists of the roots of

P(X)=X^10+A X^6+B X^5+C X^4+B^2, B nonzero,

and these roots are the complement of the six roots of R(X)=X^6+A X^2+B X+C in their common affine four-flat. All ten points are nonzero.

For a two-dimensional GF(2)-subspace U of K let alpha(U), beta(U) be the coefficients of its subspace polynomial X^4+alpha(U) X^2+beta(U) X. For U*={u,v,u+v},

alpha(U)=u^2+uv+v^2, beta(U)=uv(u+v) !=0.

Take distinct U,V with beta(U)=beta(V)=beta. They have zero intersection: a common nonzero u would force the other two nonzero elements of both subspaces to be the roots of the same quadratic Z^2+u Z+beta/u. Write alpha=alpha(U), alpha'=alpha(V), h=sqrt(alpha), h'=sqrt(alpha'), r=h+h'. Distinct subspaces with the same beta have distinct alpha, hence r!=0. Define

S={r} union {r+u+v : u in U*, v in V*}.

This has ten distinct points because U+V is a direct sum. None is zero: if r=u+v, then r^2=u^2+v^2=alpha+alpha' gives beta/u+beta/v=0 using the two cubic equations, so u=v, impossible.

Its complement T in r+U+V is (r+U*) union (r+V*). Multiplying the cubics for the latter two triples and using r^2=alpha+alpha' gives the sextic R with

A=alpha^2+alpha alpha'+alpha'^2,
B=beta r^2,
C=alpha alpha' r^2+beta r^3+beta^2.

Since T splits and B!=0, the previous theorem identifies S with the roots of P, so S is a minimum support.

Conversely, for each minimum support S and distinguished r in S, the preceding theorem identifies r as the common sum of exactly one unordered partition of the six points of T into two triples. Translating each triple by r makes its sum zero, with three distinct nonzero entries, hence it becomes U* or V* for two distinct two-dimensional subspaces. The cubic power sum of T is zero; translation by r preserves it since p_1(T)=p_2(T)=0 and |T| is even. Each triple's cubic power sum is its beta, so the two betas agree. The second elementary symmetric function of the translated six-set is alpha+alpha'; translating a six-set with first symmetric function zero changes the second one by r^2 (binom(6,2) is odd). Since e_2(T)=0 we recover r^2=alpha+alpha'. This gives exactly ten unordered-subspace-pair decompositions per minimum support, one per r.

### 2. Cyclic reduction and the nonalternating exponents

Let D be the span of the minimum supports. Both D and C^perp are cyclic codes under multiplication of coordinates by a primitive element. Their generator polynomials divide T^N+1, which has simple roots in K. The common defining zeros of D are the exponents e modulo N for which p_e(S)=sum_{x in S} x^e=0 for every minimum support S. For C^perp the defining zero set consists exactly of e=0 and the binary cyclic intervals (the cyclic shifts of 2^j-1, 1<=j<n): this follows directly from trace nondegeneracy and the trace-quotient basis, whose Fourier exponents are exactly these distinct rotations. Its generator degree is n(n-1)+1.

The minimum supports are closed under inversion, because the interval exponents are closed under negation and inversion preserves weight. They are also closed under Frobenius. Consequently it suffices to exhibit a nonzero p_k(S) for one representative of each noninterval binary word under cyclic rotation and bit complement (negation modulo N). Unless the word is strictly alternating, it has two consecutive equal bits; complement if necessary to obtain 00, then rotate so a maximal zero run of length at least two leads the word. The preceding bit is one, so the resulting k is odd and 0<k<Q/4. Since k is not an interval, k>=5 and ell=(k+1)/2 is not a power of two.

Fix a beta with a largest number M of two-dimensional subspaces U having beta(U)=beta. There are (Q-1)(Q-2)/6 such subspaces in total and Q-1 possible nonzero beta, so M >= (Q-2)/6. Their square-root alpha values form a set H of M distinct elements. With h,h' formal variables and beta fixed, use the coefficients A,B,C of section 1 and the formal power sum identity

sum_{j>=1} p_j t^j = B t^5 / (1+A t^4+B t^5+C t^6+B^2 t^10).

Indeed this is the logarithmic derivative, multiplied by t, of the reversed monic root polynomial, in characteristic two. Let F_k(h,h') be its coefficient of t^k. On the grid H x H away from the diagonal it is the power sum of the minimum support from section 1. On the diagonal it vanishes formally because B=0.

The highest possible total degree of F_k in h,h' is k-3: the numerator has degree 2 and t-degree 5; in the denominator A is homogeneous of degree 4, C has top part alpha alpha'(alpha+alpha') of degree 6, and the other terms have degrees strictly below their t-degrees. To achieve degree k-3 one must use only A and the top part of C in the expansion. Their denominator factors as

(1+alpha t^2)(1+alpha' t^2)(1+(alpha+alpha') t^2),

with alpha=h^2, alpha'=h'^2. Put m=(k-5)/2. The top part of F_k is beta(alpha+alpha') times the complete homogeneous polynomial of degree m on alpha, alpha', alpha+alpha'. Partial fractions in the variable t^2 give it in the form

beta * [alpha^ell+alpha'^ell+(alpha+alpha')^ell]/(alpha alpha'),   ell=m+3=(k+1)/2.

This identity can first be checked over the rational function field in alpha,alpha' and then interpreted polynomially. For example the denominators of the three partial-fraction terms are alpha'(alpha+alpha'), alpha(alpha+alpha'), and alpha alpha', respectively.

By binary expansion of the binomial, the displayed polynomial has the monomial beta*h^(2(i-1))*h'^(2(ell-i-1)) for every nonzero proper binary submask i of ell. Choose i the highest power of two occurring in ell. Because ell is not a power of two and ell<=Q/8, both i and ell-i are <=Q/16. Both exponents of this monomial are at most Q/8-2 < (Q-2)/6 <= M. It has total degree k-3 and coefficient beta!=0.

If all the minimum-support power sums p_k vanished, F_k would vanish on H x H, including the diagonal. Reduce F_k by the two monic vanishing polynomials of H, one in each variable. Every reduction of a monomial of exponent >=M strictly lowers total degree. Thus the above monomial of total degree k-3 with both exponents <M survives in the remainder. The remainder is nonzero and has degree <M in each variable, which cannot vanish on H x H by applying the univariate root bound twice. This contradiction proves that every noninterval, nonalternating exponent is witnessed, in every degree n>=4.

### 3. Alternating exponents: a uniform curve argument

This case exists only for even n. Up to rotation it is k=(Q-1)/3, so x^k is the cubic character chi:K* -> GF(4)*, now viewed in characteristic two. We must find S with sum chi(x) nonzero. We use section 1 with U=GF(4), beta=1, and V*={s^2,t^2,(s+t)^2}, where

s t(s+t)=1.

Here r=s^2+st+t^2. The identity r+s^2=t(s+t)=1/s, and its two cyclic analogues, give

S={r} union {1/w+u : w in {s,t,s+t}, u in GF(4)*},

provided r!=0 (equivalently V!=U).

Consider the smooth projective curve E over GF(4) with equation ST(S+T)=Z^3. The partial derivatives in homogeneous coordinates are T^2,S^2,Z^2, so the projective plane cubic is smooth and geometrically integral, of genus one. On its affine chart write w_1=s, w_2=t, w_3=s+t. The ten rational functions of interest are

f_0=r, f_{i,u}=1/w_i+u (i=1,2,3; u in GF(4)*).

All their zeros and poles lie among nine points: the three points at infinity, and the six affine points where (s,t,s+t) is a permutation of the three nonzero GF(4) elements. In fact w_i^3+r w_i+1=0, so r=0 is exactly this degenerate locus, and f_{i,u}=0 means w_i=u^-1 and hence r=0. All w_i are nonzero and regular in the affine chart.

At each of the six finite degenerate points, r and exactly one f_{i,u} in each row i have a simple zero, and the other six f_{i,u} are units. For simplicity of the zeros, use s as a local parameter (partial derivative with respect to t is s^2!=0). Then dt/ds=t^2/s^2, d(s+t)/ds=(s+t)^2/s^2, and dr/ds=t+t^2/s=1/s^2, all nonzero. Choose two of the six points whose permutations differ by a three-cycle. Their ten-coordinate valuation vectors v,w modulo 3 have four entries equal to one, all others zero; their supports intersect in coordinate 0 alone.

We next show that an appropriate cubic-character assignment is realized at a rational point over every sufficiently large K. The details below avoid any assumption of independence of all ten functions, or any assumption about a constant-field twist.

In the multiplicative group of the function field over algebraically closed constants modulo cubes, choose a basis g_1,...,g_d of the subspace generated by the ten f_i, taking the g_j among those functions; d<=10. Each f_i can be expressed over the base GF(4) function field as

f_i=c_i * product_j g_j^(e_ij) * b_i^3

with c_i in GF(4)*, b_i a rational function over GF(4), and e_ij in {0,1,2}. To see this descent, the ratio on the left after dividing by the product has a cube root b over algebraically closed constants. The constant-field Frobenius sigma sends b to zeta b for some zeta in GF(4)*. Choose a constant a with a^3=zeta. Then sigma(b/a)=b/a, so b/a is defined over GF(4), and the ratio is zeta times its cube.

Choose arbitrary character values xi_j in GF(4)* for the g_j. The resulting formal values a_i=chi(c_i)*product_j xi_j^(e_ij) are all nonzero. The valuation vectors v,w above lie in the column span of the matrix (e_ij) modulo 3: take valuations in each displayed factorization. Therefore by changing the xi_j we can realize the formal assignments a_i X^(v_i) Y^(w_i) for any X,Y in GF(4)*. Their sum, as a polynomial in X,Y, is

constant + X*(sum of three values) + Y*(sum of three values) + XY*a_0.

Its XY coefficient is nonzero because coordinate 0 is the only overlap. A nonzero polynomial of degree at most one in each variable cannot vanish at all nine pairs in GF(4)* x GF(4)*. Thus some choice of the xi_j gives nonzero formal sum. This conclusion works regardless of the values of the constants chi(c_i).

For those xi_j choose t_j in K* with chi(t_j)=xi_j (the character is surjective). Form the Kummer cover of E given in function fields by y_j^3=g_j/t_j, and take its smooth projective model. Over algebraically closed constants the functions g_j are independent modulo cubes, so this cover is geometrically integral and of degree D=3^d <=59049. Indeed adjoining the cube roots gives a Galois group embedded in (Z/3)^d, and any proper subgroup would admit a nontrivial character vanishing on it, so a nontrivial product of the chosen cube roots would already be in the base field, contrary to independence. The cover is tamely ramified only above the nine listed points. Over algebraically closed constants, at each point a local unit has a cube root, so adjoining all these roots has ramification index at most 3. Riemann-Hurwitz, using genus(E)=1, therefore gives 2g-2 <= 9D*(1-1/3)=6D, hence g<=1+3D<=177148.

By Hasse-Weil there are at least Q+1-354296 sqrt(Q) rational points on the cover, and at most 9D<=531441 above the excluded base points. For n>=38 the lower bound is greater than 531441 (sqrt(Q)>=524288). Thus a K-rational point lies away from the excluded locus. Its projection gives (s,t) satisfying the equation and r!=0. Each y_j is nonzero there, so chi(g_j)=chi(t_j)=xi_j. The rational functions b_i are units as well, from the factorization and absence of zeros/poles of f_i,g_j. Hence the actual character values of all ten functions equal the selected formal assignment, which has nonzero sum. This gives the required minimum support.

### 4. Finite even degrees and conclusion

For n=4, take A=C=0, B=1; the roots of P=X^10+X^5+1 are the ten nonzero elements with x^5!=1 in GF(16), and p_5=B=1. For even 6<=n<=36, the companion [finite certificate](../sims/dual_generation_agent36.py) gives one explicit field modulus, cube root omega and pair (s,t) per degree. It verifies irreducibility by the Frobenius gcd criterion, the equation st(s+t)=1, distinct nonzero support, every interval power sum, and a nonzero alternating power sum by exact binary polynomial arithmetic. These are explicit witnesses, not exhaustive searches over fields. The same script verifies the single cyclic orbit in n=11. All 17 even-degree cases and the n=11 orbit passed locally.

Thus every exponent outside the defining set of C^perp has a nonzero power sum on a minimum support. The defining zero sets of D and C^perp coincide, and T^N+1 is squarefree; hence the cyclic codes are identical.

### Scope

The result gives an exact, constant-weight parity-check characterization of the trace-quotient code in all degrees. It does not show that the nonzero primal minimum is at least the affine-product weight, nor does it close the remaining high-rank degree-11 case. Original Q3.7's existing A/B reviews and final journal/priority gate are unchanged. Standard inputs in section 3 are the smooth-curve Hasse-Weil bound and tame Riemann-Hurwitz; the Kummer rank and ramification arguments are included. Independent review of the new theorem and scoped external priority are requested.
