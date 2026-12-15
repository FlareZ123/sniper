# Odd half-boundary cancellation by a characteristic-two Jacobi identity (Agent 141)

**Status:** new all-exponent proof, extending the earlier even-half theorem to every m≥2. The modular/CM inputs are exactly those in [the earlier winding manuscript](half-boundary-signed-cone-agent141.md); the new factorization, geodesic parity and characteristic-two identity below remove the odd-half obstruction. Independent review is pending. This does not resolve the late-window cancellation in the original Question 1(k=4), and no original count changes.

Let S_n be the sum of tau(2^n−t²) over positive odd t with t²<2^n, and B_m count positive odd triples (t,a,b) with t²+ab=2^(m+2), a<b, a≠t (mod 4). We prove

    S_(2m+2) ≡ 2+4 B_m (mod 8)   for every m≥2.                 (1)

The only m=1 exception is S_4=6, B_1=0. Thus the entire square ray n even ≥6, not only n≡2 (mod 4), is evaluated by the exact smaller cone of the earlier manuscript (v signed odd, a,b positive odd, v²+ab=2^m, 0<2v+a<2b). Combining (1) with [the elementary split-cone identity](split-cone-doubling-agent141.md) gives S_(4h+2)−S_(2h+2)≡4(C_h+L_h) (mod 8) for every h≥2.

## 1. Odd complement resultant

Use the modular lambda function, the iterated correspondence C_m from g(X,Y)=X²(1−Y)²−16(1−X)Y, A_m(X)=C_m(X,1−X), and r_m the number of roots of A_m with Re X>1/2 counted with multiplicity. The earlier winding proof gives

    (S_(2m+2)−S_(m+2))/4 ≡ (J_m−r_m)/2 (mod 2),
    J_m=S_(m+2)/2−2 B_m.

The earlier even-half factorization proves r_(2l)≡1 (mod 4), l≥1. Here we prove r_(2l+1)≡1 (mod 4) for all l≥1. Recall that A_m has no roots on Re X=1/2: such a root would give a periodic chain closed by complex conjugation and reversal, with forbidden complement pair. The previous proof details the exact CM real-point count and nondegeneracy.

Put k=2^l, P(Z)=C_l(X,Z), a=X^k, and let z_i (1≤i≤k) be its generic roots. Its leading coefficient is a, as proved in the earlier manuscript. Set

    G(z,w)=z²w²−16(1−z)(1−w).

Composition and reversal C_l(Z,1−X)=P(1−Z) give
A_(2l+1)=a^(4k) product_(i,j) G(z_i,z_j).
Indeed C_(l+1)(X,Y)=a² product_i g(z_i,Y), and its resultant against P(1−Y) introduces a further a^(2k); both relevant degrees are even. Since G(z,z)=(z²+4z−4)(z−2)², we obtain the rational-square factorization

    Q(X)=Res_Z(P(Z),Z²+4Z−4)=C_l(X,alpha) C_l(X,beta),
    A_(2l+1)=Q L²,
    L=a^(2k−1) product_i(z_i−2) product_(i<j) G(z_i,z_j),

where alpha=−2+2sqrt(2), beta=−2−2sqrt(2). L is a rational function with real coefficients, symmetric in the roots. Its only possible finite pole is X=0 (symmetric polynomials in the roots have denominators powers of a). In particular Q and L have no zeros on the vertical line. As real X→+∞, all z_i→1 by the leading-in-X formula, so sign L=+1, since k is even.

The duplication and lambda transformation laws give alpha=lambda(i/sqrt(2)), beta=lambda(1+i/sqrt(2)): g(x,1−x)=0 on the imaginary-axis point i/sqrt(2), where x in (1/2,1) selects alpha, and translation by 1 sends x→x/(x−1). Hence all roots of Q are

    w_j=lambda((j+i/sqrt(2))/k), 0≤j<2k.

These 2k values are distinct. For equality between lambda values at these equal-height points, a matrix in Gamma(2) with bottom row (c,d) must have |c tau+d|²=1, or 2(jc+kd)²+c²=2k². Since c is even, A²+2B²=k² with A=jc+kd, B=c/2. For k a power of two, mod 2 then mod 4 forces A,B even if k even; descent leaves A=±k,B=0. Thus only even translations are possible. The same argument for lambda(-bar tau)=bar lambda(tau) proves that the only real roots are j=0,k. The former lies in (1/2,1), the latter is negative. Write F for the number of nonreal conjugate pairs right of Re X=1/2 (representative j=1,...,k−1). Then r_Q=1+2F.

At X=1/2 the earlier center-preimage formula gives z_i=1−lambda((2j+i)/k), 0≤j<k. Its only real roots are a0∈(0,1/2) and 1/a0>2. Consequently product_i(z_i−2) has negative sign. G(a0,1/a0)=1+16(1−a0)²/a0>0. All non-conjugate pair factors in the G product pair with their complex conjugates. If E is the number of nonreal conjugate pairs with G(z,bar z)<0, sign L(1/2)=−(−1)^E. No factor vanishes, by A_(2l+1)(1/2)≠0. The number nu of zeros minus poles of L in the right half plane satisfies nu≡1+E (mod 2): nonreal zeros/poles come in conjugate pairs and the real parity is the sign change from 1/2 to +∞. Therefore

    r_(2l+1) ≡ 1+2(F+E+1) (mod 4).                            (2)

## 2. Two elementary disk counts for F and E

For completeness the following sign-counting argument uses lambda only as the unramified coordinate of H/Gamma(2). Let tau=x+iy in the upper half plane. The level Re lambda(tau)=1/2 is equivalent to lambda(tau)=lambda(1/bar tau) by the S and conjugation laws. Thus some determinant-one Gamma(2) matrix sends tau to 1/bar tau. More generally, a real matrix [[a,b],[c,d]] of positive determinant D sends tau to 1/bar tau exactly when c=−b and a|tau|²+2bx=d. For the matrices in question a is odd, so normalize a>0. The resulting level consists of semicircles

    (a x+b)²+(a y)²=D,

with a positive odd, b even, b²≡D (mod a), and d=(D−b²)/a. For D=1 these are exactly the Gamma(2) matrices. For D=2 they have reduction diag(1,0) mod 2.

For D=1 the sign Re lambda−1/2 is negative high in the half plane, and flips across each circle. Indeed the lambda coordinate is unramified, so the level is regular; distinct circles cannot meet transversely at a regular point. Distinct centers/radii cannot be tangent at a point of positive height. Every bounded path staying above a positive height meets only finitely many circles (a bounded and centers bounded). A generic path from high above the endpoint crosses them transversely. Consequently Re lambda>1/2 exactly when an odd number of these disks contain the endpoint.

For D=2 use instead the level |1−lambda(tau)|^4−16|lambda(tau)|²=0. Set z=lambda(S tau)=1−lambda(tau). The level is g(z,1−bar z)=0. Its two possible target values are exactly the lambda values of determinant-two primitive matrices with reduction diag(0,1) mod 2, applied to S tau. To see the reverse inclusion as well as the forward one, use the duplication equation and two distinct generic branches given by diag(2,1) and diag(2,1)*[[1,0],[2,1]]; their values are generically distinct because the transformations differ by a matrix not in Gamma(2). The quadratic relation has just these two roots, including their limiting coincidence at the exceptional branch value. The double-coset characterization is the elementary Smith-normal-form argument in the earlier manuscript. Applying S to source and target exchanges the two diagonal residue classes and sends the target -bar tau to 1/bar tau. Adjusting by Gamma(2) makes the equality exact. Thus the determinant-two level is precisely the D=2 circles just specified. Its sign is positive high above the endpoint, since lambda→0 there. Away from the critical value lambda=-1 it is a regular level, as seen by writing |(1−w)²/(4w)|=1, whose holomorphic derivative vanishes only at w=±1 (w=1 is excluded). A generic path avoids the discrete lifts of -1 and crosses all the encountered circles transversely; the same local finiteness applies. Thus the sign is negative exactly when an odd number of D=2 disks contain the endpoint. All the evaluated nonreal pair representatives are off the levels by the factorization and absence of zeros on Re X=1/2.

Apply D=1 at tau=(j+i/sqrt(2))/k, 1≤j≤k−1. With e=−b and u=ja−ke, the interior inequality is 2u²+a²<2k², and e²≡1 (mod a) becomes u²≡k² (mod a). For each positive u and positive odd a dividing k²−u² with a²<2(k²−u²), j is uniquely specified modulo 2k by ja≡u (mod 2k); this ensures e even. The two signs of u correspond to j and 2k−j. Since 0<|u|<k, neither j=0 nor j=k occurs, and exactly one representative is in the indicated interval. Conversely each circle interior counted there recovers such a positive u by absolute value. Therefore F≡F_l (mod 2), with

    F_l = #{u,c,d>0 : c odd, u²+cd=k², c<2d}.

Apply D=2 at tau=(2j+i)/k, 1≤j<k/2, and put u=ja−ke/2. The inequality is 4u²+a²<2k² and the congruence is 2u²≡k² (mod a). Now j is determined modulo k, by ja≡u (mod k); the two signs give j,k−j. Since |u|<k/sqrt(2), j=0 implies u=0, excluded by the representative range. The only other exceptional j=k/2 comes from |u|=k/2, for which a must be an odd divisor of k²/2, hence a=1; this is exactly one positive-u triple and it satisfies the strict bound. All other positive u give one representative interior j. Thus E≡E_l−1 (mod 2), where

    E_l = #{u,c,d>0 : c odd, 2u²+cd=k², c<2d}.

Substitution into (2) gives the exact parity reduction r_(2l+1)≡1+2(F_l+E_l) (mod 4). The remaining parity turns out to hold for every multiple of four, not merely powers of two.

## 3. General characteristic-two cone theorem

For positive even N let H(N) count positive u,c,d with c odd and c<2d in the two tagged equations u²+cd=N and 2u²+cd=N. Let T(N) count odd divisors c of N with c²<2N, and R(N) count just those c≡3,5 (mod 8). We prove

    H(N) ≡ R(N) + [N≡2 (mod 4)] T(N) (mod 2).                 (3)

All series in the proof are formal over F_2. Write f(n)=n(n+1)/2 for integers n, P=product_(r≥1)(1+q^r), and use the classical Jacobi triple product in the form

    j(z)=P(1+z) product_(r≥1)(1+z q^r)(1+z^(-1) q^r)
        = sum_(n in Z) q^(n(n−1)/2) z^n,
    j(qz)=z^(-1) j(z).

Differentiating in z at z=1 gives P³=sum_(n≥0) q^f(n)=Theta: the terms n,1−n of the bilateral series have derivative coefficients summing to one. The bilateral sum of q^f(n) itself vanishes by n↔−n−1, while either parity of n alone sums to Theta.

Define U(z)=sum_(n in Z) q^f(n)/(1+z q^n), and U_o by restricting to odd n. Negative n=−r terms are rewritten q^f(r) z^(-1)/(1+z^(-1)q^r); the zero term is 1/(1+z). After multiplication by j all denominators cancel against product factors, leaving formal q-series with Laurent-polynomial z coefficients. The same is true after substitution z→qz: the product factors become 1+z q^(r+1), 1+z^(-1)q^(r−1), and the negative-term prefactors have exponent f(r)−1≥0. This verifies coefficientwise convergence both before and after the shift and justifies comparison of Laurent modes.

Reindexing the bilateral sums and using f(n)−n=f(−n) gives

    U(qz)=z U(z),
    U_o(qz)=z(U+U_o)(z)+Theta.

In detail q^(f(n)−n)/(1+z q^n)=q^(f(n)−n)+z q^f(n)/(1+z q^n); the first bilateral sum vanishes and its even-index restriction equals Theta. Then jU/P³ is invariant under z→qz. Every nonconstant Laurent mode is zero since q^n−1 is nonzero for n≠0. Evaluation at z=1 gives 1 (only the zero-index term survives cancellation of 1+z). Hence jU=P³. Put V(z)=j(z)U_o(z)/P³. Its difference equation becomes

    V(qz)+V(z)=1+z^(-1)j(z)=sum_(n≠0) q^f(n) z^n.

For n≠0 the Laurent coefficient is q^f(n)/(1+q^n), equal for opposite n. The constant term is zero by V(1)=0. This proves the bivariate identity

    j(z)U_o(z)/P³ = sum_(n≥1) q^f(n)/(1+q^n) (z^n+z^(-n)).     (4)

Write T=sum_(c≥1 odd) q^f(c)/(1+q^c); its coefficient is T(N), since exponent f(c)+cj corresponds precisely to d=(c+1)/2+j. Write L=sum_(r≥1) q^r/(1+q^r)², the odd-divisor-count series mod 2. Its coefficient is odd exactly when the odd part is a square, so L=sum_(u≥1)(q^(u²)+q^(2u²)), and H(N) is the coefficient of LT.

Set z=1+t and w=z+z^(-1)=t²/(1+t). From the product,

    j(1+t)/P³=t product_(r≥1)(1+w q^r/(1+q^r)²)
              =t+L t³+L t⁴+O(t⁵).

The n=c,−c pair of U_o is
q^f(c)[1/(1+q^c+t q^c)+1/(1+q^c+t)]. Its constant is zero, t coefficient q^f(c)/(1+q^c), and t³ coefficient q^f(c)(1+q^(3c))/(1+q^c)^4. Consequently the t^4 coefficient on the left of (4) is LT+W, where

    W=sum_(c≥1 odd) q^f(c)(1+q^(3c))/(1+q^c)^4.

On the right the polynomials z^n+z^(-n) satisfy p_0=0,p_1=w,p_(n+1)=wp_n+p_(n−1). The coefficient of w is 1 for odd n and 0 otherwise, by the recurrence and parity of exponents in w; the coefficient of w² is 1 exactly when n≡2 (mod 4), by Frobenius. Both w and w² have t^4 coefficient one. Hence the right t^4 coefficient is T+sum_(n≡2 mod4,n>0) q^f(n)/(1+q^n). The second sum is supported on odd q exponents because f(n) odd and n even.

For even N, W weights c odd and j≥0 with N=f(c)+cj by the condition j≡0,3 (mod 4), since (1+x)^4=1+x^4. If 4 divides N, then j≡−(c+1)/2 (mod 4), so precisely c≡1,7 (mod 8) survive. If N≡2 (mod 4), then precisely c≡3,5 survive. Thus W(N)≡T(N)+R(N) in the former case and R(N) in the latter. Equating t^4 coefficients proves (3). No asymptotic approximation or finite regression enters the proof.

## 4. Consequences and exact tests

At N=k²=4^l (l≥1), the sole odd divisor 1 is split modulo 8, hence R(N)=0. The cone theorem gives F_l+E_l even, so r_(2l+1)≡1 mod 4. Together with the even-half proof this evaluates r_m mod4 for all m≥2. Substitution of J_m into the earlier winding identity and S_(m+2)≡2 mod4 gives (1).

In particular Question 1(k=4) is equivalent on the entire sufficiently late square ray to all eight-term B windows summing to zero modulo 2 (consecutive m, since consecutive square-ray exponents differ by 2); the odd ray is still a separate necessary window condition. The elementary doubling defect is now valid for all h≥2. This removes the previously missing m odd case, but does not prove that the B-window condition eventually holds or fails, nor that the square-ray doubling defect suffices for the full question. The bivariate identity (4) also offers additional exact higher coefficient identities for future attempts at that remaining cancellation.

[Exact tests](../sims/odd_half141.py): all even N≤2^18 in (3), literal F_l,E_l for l≤8, exact rational-square resultants and Cauchy indices for l=1,2. [Nine strict Lean scalar checks](../sims/OddHalf141.lean) (local PASS, allowed standard axioms only) verify the diagonal factorization, determinant/disk algebra, finite residue rules, triangular reindexing identities and final boundary congruence. The modular/analytic and formal-series proof itself is not end-to-end Lean-formalized. The earlier even-half CI and first split-cone CI passed. Independent review of both winding steps and this new proof is required before promotion.
