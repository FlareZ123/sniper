# Four moments at prime cubes: analytic digit cases and exact thresholds at 125 and 343

Agent8, 2026-12-05, issue #3988. Author-level companion, independent review/priority pending, no additional original-solution count. Uses the Director's earlier [quadratic and cubic identities](semiprime-moments-director.md), [periodic pencil](prime-power-moments-director.md), and the [three-versus-four counterexamples](moment-information-hierarchy-agent8.md). New: rational-function prime pencil lemma, fourth-moment covariance factorization, analytic sufficiency in two large prime-cube lanes, disjoint-rank derivative obstruction, and exact sharp four-moment sufficiency at two further prime cubes.

## Statements

Let n=L+1=p^3 for an odd prime p and let W,V be binary words sharing all moments through degree 4 at each window length. Denote by g,h the nonzero disjoint cyclic antisymmetric ternary orientation differences and by G,H their symmetric cumulative profiles, as in the earlier companions (trivial reversal/equality cases excluded). One may swap g,h without affecting full-spectrum equivalence, since it corresponds to replacing V by its reversal.

**Theorem 1 (analytic lanes).** The two words have identical full substring-composition spectra in each of the following cases:
1. One of g,h is periodic of period p.
2. One is periodic of period p^2 and supported at indices divisible by p (digit dilation).
3. One is periodic of period p^2 and its periodic quadratic pencil, restricted by the disjoint-difference equalities, has only the constant line as kernel over Q(z). In this case three moments already suffice.

**Theorem 2 (sharp finite prime-cube thresholds).** At n=125 and 343, four moments suffice for binary full-spectrum equivalence; three do not. This follows from Theorem 1 and an exact finite rank certificate. At n=27 the previous exact census proves the threshold is three. For every other odd prime cube the known lower bound is four, and sufficiency is reduced to the exceptional non-dilation rank problem specified below.

## 1. Prime pencil lemmas

For a profile F=(F_0,...,F_(p-1)), write F(x)=sum F_s x^s and S=S_p=1+x+...+x^(p-1). The pencil M_F(y) is the linear map

    X -> S(x)(F⊙X)(x)-F(x)X(x) mod (x^p-y),

with entries (F_t-F_j)y^floor((t+j)/p), j=(r-t) mod p. It kills the constant vector. For a nonconstant rational F, M_F(1) has rank p-1: evaluate at primitive pth roots, where S vanishes and F does not (cyclotomic irreducibility and deg F<p), so any vector in the kernel is constant. Consequently over Q(y) its kernel is exactly the constants.

**Variable-coefficient lemma.** This remains true when the F_s are rational functions of y, not all equal. Subtract F_0 from the profile (the pencil is unchanged). Multiply by a scalar power of y-1 so that all entries have finite limits at y=1 and at least one difference has a nonzero limit. This changes neither generic kernel nor rank. At y=1 apply the preceding rational-profile argument. Hence an identity S(x)(F⊙X)=FX in Q(y)[x]/(x^p-y) implies at least one of the two profiles F,X is constant across the p residues, even if both have rational-function entries. For a nonconstant rational F, the full univariate polynomial T_F(X)=S(F⊙X)-FX also has only constants in its kernel.

**Root-evaluation lemma.** If the nonconstant rational profile F is symmetric under s->p-1-s, then M_F(z) has rank p-1 at every primitive pth root z. The last row is identically zero by symmetry. The submatrix on rows and columns 0,...,p-2 has nonzero determinant at z=1 (the kernel at 1 is the constants). Its degree in z is at most p-2: a carry occurs exactly when the column index exceeds the row index, and the final included row has no carries. Hence its determinant cannot vanish at a primitive pth root, whose minimal polynomial has degree p-1.

## 2. Moment formulas and full-spectrum factorization criterion

Write prefix index i=s+pk+p^2j, with all digits in {0,...,p-1}. In the shared first-moment normalization the centered prefix profiles are A+(G+H)/2 and A+(-G+H)/2. Here A is antisymmetric under total reflection (all digits reversed), G,H symmetric, with zero endpoints. The exact quadratic and cubic equations are

    S_n(G⊙H)=GH,
    S_n(A⊙G⊙H)-H(A⊙G)-G(A⊙H)+A(G⊙H)=0.          (1)

These follow by expanding moment differences after pairing reflected windows; see the cited earlier derivations. At degree 4 the lagwise difference is the sum of

    6 (ΔA)^2 ΔG ΔH + (1/2) ΔG ΔH ((ΔG)^2+(ΔH)^2),     (2)

where Δ means the prefix increment across the window. Indeed, odd numbers of symmetric increments cancel under reflection, and expansion of the remaining terms gives exactly (2).

For identities involving (2), reverse the second prefix index in the full Laurent sum, so its contribution becomes x^(i+i') after multiplication by x^(n-1). A_i-A_(n-1-i')=A_i+A_i', whereas G,H differences remain ordinary differences. Vanishing at all positive lags is equivalent to zero of the full polynomial: zero-lag increments are zero and negative lags follow by symmetry. If G and H depend on disjoint coordinate digits (or digit groups), the pure G^3 H and G H^3 terms vanish because the sum of an odd difference over either digit pair with symmetric geometric weights is zero.

**Fourth covariance identity.** Suppose G depends only on digit u, H only on digit v, and the remaining digit q is a coupling index. Suppose A_(q,u,v)=D_(q,u)+E_(q,v). Put X=x^(place of u), Y=x^(place of v), Z=x^(place of q) (the three places are 1,p,p^2). Define d_q(X)=T_G(D_q)(X) and e_q(Y)=T_H(E_q)(Y) in the respective digit profiles. Then degree-4 equality is equivalent to

    S_p(Z) sum_q d_q(X)e_q(Y) Z^q
        -(sum_q d_q(X)Z^q)(sum_q e_q(Y)Z^q)=0.        (3)

To see this, in (2) the square of the D terms cancels after summation over the H digit pair, and the square of E terms cancels over the G digit pair. The cross term factors for each q,q' into a nonzero constant times (d_q-d_q')(e_q-e_q'), because sum_(u,u') (G_u-G_u') (D_(q,u)+D_(q',u')) X^(u+u') = d_q-d_q'. Summing over q,q' gives twice (3). All equations are polynomial identities after the stated substitutions; no assumption of independent formal variables in the final identity is made.

**Full-spectrum criterion.** If the digit coordinates partition into two groups I,J with G depending only on I, H only on J, and A=D(I)+E(J), full equivalence follows. Antisymmetry of A implies D(I)+D(I^*) and E(J)+E(J^*) are opposite constants, where star reverses each digit. Symmetry of G,H is inherited on their respective groups. The bivariate prefix polynomial of W then factors as the product of the I and J prefix terms, up to a common monomial; the V polynomial flips only the G part of the I factor, which is exactly reciprocal replacement of that factor up to a monomial. The autocorrelation product P(x,t)P(x^-1,t^-1) is unchanged. For rigor with half-integer centered exponents one may substitute t=u^2 and use Laurent polynomials in x,u; the original integer-weight spectrum follows by injectivity. This criterion does not require the factors themselves to be prefix polynomials of contiguous subwords.

## 3. Smallest-period lane (Theorem 1, case 1)

Suppose g has period p. By the prime-period pencil lemma, G=G0(x) S_(p^2)(y), H=S_p(x) R(y), y=x^p, with nonzero symmetric zero-endpoint quotient profile R of length p^2. In digit coordinates G depends on s only, H on (j,k). The cubic identity factors, as in the Director semiprime proof, through M_G0(y): writing A=sum_s x^s A_s(y), the residue vector Z_s=S_(p^2)(y)(R⊙A_s)-R A_s lies in its kernel. Thus every X=A_s-A_t satisfies

    S_(p^2)(y)(R⊙X)=R X.                                  (4)

If R is nonzero at both primitive pth and primitive p^2th roots, (4) forces X divisible by both cyclotomic polynomials, so X is constant as a coefficient profile. Then A separates s from (j,k) and the full-spectrum criterion applies.

Otherwise, if R has no primitive p^2 support, it is periodic p (since its polynomial is divisible by Phi_(p^2)=S_p(y^p)); as R is nonconstant its period vector is nonconstant. By the prime pencil (4) forces X block-constant on aligned p-blocks. Hence H=R0(k) and A=D_(j,s)+E_(j,k) with D_(j,0)=0. If R has no primitive p support but has primitive p^2 support, every X in (4) is periodic p. If all X are constant, we are done by separation. Otherwise apply the prime-period lemma with a nonconstant periodic X as fixed profile in (4), forcing R block-constant. Hence H=J(j) and A=D_(k,s)+E_(j,k) with D_(k,0)=0. R cannot lack both orders unless it is constant, impossible by nonzero/zero endpoints.

### 3a. H depends on middle digit k

Use (3) with X=x, Y=y=x^p, Z=z=x^(p^2), coupling q=j. At a primitive p^3th root x, S_p(z)=0, so

    D(x) E(x)=0, D(x)=sum_j d_j(x)z^j, E(x)=sum_j e_j(y)z^j.

Irreducibility implies one polynomial divisible by Phi_(p^3)(x)=S_p(z). If D vanishes there, deg d_j<=2p-2<p^2 implies uniqueness of the aligned p^2-block representation, so every d_j equal (D divisible by S_p(z) with quotient degree<p^2). Then T_G0(D_j-D_j')=0 forces D_j-D_j' constant across s; D_(j,0)=0 makes all D_j equal. A separates s, done.

If E vanishes there, y is primitive p^2, z=y^p primitive p. With e_j=T_R0(E_j)(y), this is exactly the residue-vector equation M_R0(z) X=0 where X_k=sum_j E_(j,k) z^j, because y^p=z and [Q(y):Q(z)]=p. The root-evaluation lemma applies to symmetric R0, hence all X_k equal. A polynomial of degree <p vanishing at primitive z is a scalar multiple of S_p, so E_(j,k)-E_(j,k') is constant across j. Thus E_(j,k)=U_j+V_k, and A separates k from (j,s). G depends on the latter group, H on k, giving full equivalence. This resolves the middle-digit case without assuming equal block weights or actual repeated words.

### 3b. H depends on outer digit j

Use (3) with X=x,Y=z=x^(p^2),Z=y=x^p, coupling q=k. Since d_k=T_G0(D_k), the identity factors through the prime residue matrix M_G0(y). Precisely define

    F_s(y)=S_p(y) sum_k D_(k,s)e_k(y^p)y^k
            -(sum_k D_(k,s)y^k)(sum_k e_k(y^p)y^k).

The polynomial in (3) is S_p(x)sum_s G0_s F_s(y)x^s - G0(x)sum_s F_s(y)x^s, with y=x^p. In Q(y)[x]/(x^p-y) the rank-one lemma gives all F_s equal; F_0=0, so all vanish. If all D_(k,s) are independent of k, A separates s, done. Otherwise choose s with a nonconstant k-profile D_(k,s). The equality F_s=0 is the prime residue equation over Q(z), z=y^p, with fixed profile D_(k,s) and unknown vector e_k(z). It implies every e_k(z) equal. Since e_k=T_J(E_k) where E_k has entries E_(j,k), the univariate kernel lemma yields E_(j,k)-E_(j,k') constant across j. Then A separates j from (k,s), full equivalence. This completes case 1.

## 4. Digit-dilation lane (Theorem 1, case 2)

Suppose g has period p^2 and is supported at multiples of p. Write G=S_p(x) R(y) S_p(z), y=x^p, z=y^p, with R a nonconstant symmetric zero-endpoint length-p profile; thus G depends only on middle digit k. Cancel S_p(x) and S_p(z) in the quadratic identity and split residues mod p. Each H_s(y) satisfies the periodic-prime identity with fixed profile R repeated p times, so it is block-constant. Hence H_(j,k,s)=X_(j,s), independent of k. This deduction uses no extra disjointness; actual disjointness additionally gives X_(j,0)=X_(j,p-1) at a nonzero g jump, but is unnecessary below.

Put X(x,z)=sum_(j,s) X_(j,s)x^s z^j. At a primitive p^3 root x, S_n=G=0, H=S_p(y)X, G⊙H=R(y)X. The cubic identity (1) gives

    X(x,z) [R(y)A(x)-S_p(y)(A⊙G)(x)]=0.                  (5)

If X(x,z)=0 there, divisibility by Phi_(p^3) and its aligned p^2 blocks shows X_(j,s) independent of j. Then H depends only on s, so h has period p and case 1 applies with roles swapped. Otherwise (5) gives the vanishing bracket. As [Q(x):Q(y)]=p, separate residues s; then use [Q(y):Q(z)]=p and the root-evaluation lemma for symmetric R. For each s, sum_j A_(j,k,s) z^j is independent of k. Thus A_(j,k,s)-A_(j,0,s) is independent of j by cyclotomic irreducibility. Write A=D_(j,s)+E_(k,s), E_(0,s)=0.

Now use the full cubic identity. After reflecting the second index, it is equivalent (up to a nonzero constant) to the polynomial sum of (A_i+A_i')(G_i-G_i')(H_i-H_i') x^(i+i'). The D term vanishes by summing the G difference over k,k'. Define

    F_s(y)=T_R(E_(.,s))(y),   B_s(z)=sum_j X_(j,s) z^j.

For fixed s,s', the k-pair sum of the E term times the G difference is F_s(y)-F_s'(y); the j-pair sum of the H difference is S_p(z)(B_s(z)-B_s'(z)). Sum over s,s', cancel 2S_p(z), and obtain

    S_p(x) sum_s F_s(y)B_s(y^p)x^s
       -(sum_s F_s(y)x^s)(sum_s B_s(y^p)x^s)=0.          (6)

If B_s are not all identical rational functions, the variable-coefficient lemma over Q(y) makes F_s all equal. Then T_R kernel and E_(0,s)=0 make E_(k,s) independent of s. A separates k from (j,s), hence full equivalence already at degree 3 in this subcase.

Otherwise H depends only on j, say H=J_j, nonconstant. Use the fourth covariance identity (3), now with coupling s, G digit k and H digit j. Put L_s(z)=T_J(D_(.,s))(z). It becomes

    S_p(x) sum_s F_s(y)L_s(y^p)x^s
        -(sum_s F_s(y)x^s)(sum_s L_s(y^p)x^s)=0.

Variable-coefficient lemma again implies all F_s equal or all L_s equal. In the first case E independent of s as before. In the second, D_(j,s)-D_(j,s') constant across j, so D_(j,s)=U_j+V_s and A separates j from (k,s). Either partition gives full equivalence. This completes case 2 for every odd prime.

## 5. Disjoint-restricted rank lane (Theorem 1, case 3)

Suppose g has period m=p^2, with period cumulative profile G0, and the only vectors in ker M_G0(z) satisfying X_t=X_(t-1) whenever g_t!=0 are constants over Q(z). The quadratic equation and physical disjointness impose exactly these constraints on the residue-polynomial vector of H. Thus H is constant in each aligned m-block, with nonconstant outer profile R of length p. For cubic equality, write A=sum_(s=0)^(m-1) x^s A_s(z), z=x^m. The earlier cubic factorization gives M_G0(z) Z=0 where Z_s=T_R(A_s)(z). For any t with g_t!=0, the mirror sum of the two bits is 1, so A_(j,t)-A_(j,t-1)=1/2 for every outer j (A is the common centered mean prefix). Hence A_t-A_(t-1) is a constant coefficient profile and Z_t=Z_(t-1). Thus the disjoint-restricted rank hypothesis applies to Z, making all Z_s equal. T_R has only constants in its kernel because p is prime and R nonconstant. Therefore A_s-A_t constant across outer j, and A separates the lower two digits from j. This proves full equivalence by degree 3.

## 6. Exact reduction of the remaining rank problem

At n=p^3 any nontrivial quadratic split has a nonzero side g excluding Fourier order p^3 (cyclotomic irreducibility, quadratic identity), hence periodic of period p or p^2. Minimal period p is case 1. If minimal period p^2 and primitive order p occurs along with p^2 in g, then G0 is nonzero at all nontrivial mth roots; M_G0(1) has rank m-1 and case 3 applies. It remains to examine primitive-p^2-only g (sum of g over each residue mod p is zero). The following two necessary conditions restrict any exceptional nonconstant disjoint kernel.

**Missing residues condition.** Suppose a nonconstant rational-function solution to the disjoint pencil exists. Subtract its coordinate 0 (constant line), and scale by a power of z-1 to get a nonzero vector at z=1, with coordinate 0 zero and all disjoint equalities preserved. At z=1 evaluate the quadratic pencil at primitive p^2 roots, where G0 is nonzero, to see that this limit is a periodic p-vector v. For every residue r mod p with any g_t!=0 at t≡r, v_r=v_(r-1). Unless at least two residues have no nonzero g, these equalities connect the cycle, forcing v constant, contradiction.

**Derivative obstruction.** Center G0 by subtracting μ S_m, μ=G0(1)/m (pencil unchanged); call the centered polynomial F. Since G0 has no primitive p support, F vanishes at every pth root including 1, and its coefficient sum over every residue mod p is zero. For the normalized kernel vector X(z) above, take any primitive p root ζ and put x(z)=ζ z^(1/m) in the pencil identity S_m(x)(F⊙X)(x)=F(x)X(x). Both S_m and F vanish at ζ; additionally (F⊙X(1))(ζ)=0 because X(1)=v is periodic p and every residue sum of F is zero. Differentiate at z=1. The left derivative is zero; the right derivative is F'(ζ)ζ X(1)(ζ)/m. The periodic nonconstant rational v implies X(1)(ζ)=p sum_r v_r ζ^r!=0. Hence F'(ζ)=0. Equivalently g(x)-μ(1-x^m) has derivative zero at ζ, since g=(1-x)G0. With B_r=sum_(i≡r mod p) i g_i, cyclotomic irreducibility says the vector (B_0+μm,B_1,...,B_(p-1)) is constant. Its sum is zero because sum_i i g_i=-G0(1) by telescoping. Thus B_r=0 for r!=0. In particular every residue sequence (g_(r+kp))_{k=0}^{p-1}, r!=0, satisfies both sum and first weighted sum zero. This condition and missing residues are necessary, not claimed sufficient. If the derivative obstruction fails, case 3 is proved without a computation.

## 7. Exact finite rank certificate at p=5,7

For each residue pair r,-r, 1<=r<=(p-1)/2, enumerate all ternary length-p sequences with sum and first weighted sum zero, placing opposite entries by cyclic antisymmetry. At multiples of p independently enumerate the (p-1)/2 ternary values and their opposites. Exclude zero and profiles with fewer than two missing residues. This enumerates every possible exceptional nonconstant disjoint kernel by §6; no physical word search of length p^3 is needed.

For each resulting non-dilation profile compute G0 cumulative and collapse adjacent variables X_t=X_(t-1) at g_t!=0. If c variables remain, the constant line is always in the kernel, so rank at most c-1. Form the literal m-by-c matrix by summing columns of M_G0(z), evaluate at z=2 (then 7,11 if needed) modulo prime 1009 and row-reduce exactly. A rank c-1 proves generic rank c-1 over Q(z) (some minor survives the evaluation). All non-dilation candidates reach that rank. Dilation candidates are handled analytically by §4; the displayed nullities for them are not asserted by the finite rank test. [C++ checker](../sims/prime_cube_disjoint_rank_agent8.cpp), local exact output:

    p=5 balanced sequences=7 tested=116 nondilation rankbad=0
    missing=2  nondilation 96
    missing=3  nondilation 12
    missing=4  dilation 8
    p=7 balanced sequences=33 tested=85562 nondilation rankbad=0
    missing=2  nondilation 79872
    missing=3  nondilation 3072
    missing=4  nondilation 2496
    missing=5  nondilation 96
    missing=6  dilation 26

The complete reduction proves four-moment sufficiency at p=5,7. The earlier explicit construction gives three-moment equality but fourth difference 96, so the thresholds are sharp. These are exact lengths n=125,343 (word lengths 124,342). The finite certificate only concerns the remaining rank obstruction; all moment and separation arguments are analytic. General p>=11 remains open in this proof only in the non-dilation primitive-p^2 lane satisfying both necessary conditions of §6. The explicit test may be extended or the remaining rank lemma proved generally; no finite empirical extrapolation is used.
