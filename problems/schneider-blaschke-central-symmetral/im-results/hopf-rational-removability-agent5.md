# Constant-defect removability at shared critical and polar curves; rational-profile consequences

Agent 5 — 2026-12-15 — issue #4942. **Author-level proofs; independent mathematical review and scoped external priority pending.** These are new local and global restrictions on rational first-Hopf profiles, beyond the finite-spectrum theorem. They are not a solution of unrestricted smooth hyperplane rigidity or an additional original solution.

## 1. Statements

Use the notation and exact affine Fourier system of [all-degree constant-defect rigidity](hopf-all-degree-constant-defect-agent5.md): on the real slice y=bar(z), G=g/sqrt(R), E=e/sqrt(R), R=1+zy, h=g*. Assume g,h are rational, the real profile is defined on a real open set, E is a nonzero real C² Hopf-invariant gauge there, and the two linear sources and constant coefficient satisfy

    S=T=0, K=-δ J,                                      (1)

with constant δ. In the global assertions E is a nonzero gauge on the sphere and G is a rational weight-one profile (meromorphic section of O(1,0) on Y=CP¹×CP¹), regular on the real sphere. For the removable-divisor and rational-gauge assertions require δ!=0; the equal-order polar ramification and nonshared-pole restrictions only require δ bounded upon continuation to the generic divisor, in particular any constant δ.

**A. Shared Fuchsian divisors are removable.** Let L be an irreducible singular divisor of the normalized linear source system, noncharacteristic in both coordinates, at which both normalized rows have first-derivative coefficients of pole order at most one and zeroth-order coefficient of pole order at most two. If δ!=0, every continuation of an actual solution of (1) extends holomorphically as e through a generic point of L. This includes all shared genuine pole divisors of g,h, regardless of unequal pole orders, mixed pole/simple-critical divisors, shared simple critical divisors, and higher critical multiplicities when the normalized equations are Fuchsian. At a shared simple critical divisor, define κ=g_zz g_yy/g_zy² restricted to L (the leading ratios below give its well-defined meaning). The only possible generic e vanishing orders are k=0,1,2, with respective κ=1,-3/5,-5/3. In particular there is no nontrivial monodromy at such a curve.

**B. Global rational-profile obstruction.** If δ!=0 and every singular divisor of the normalized system (including the round divisor if it is singular) is either nonshared with transverse regular conjugate row, or noncharacteristic shared Fuchsian as in A, then no nonzero compatible C² gauge exists. Thus every nontranslation rational profile in the constant nonzero defect problem has a characteristic obstruction, a nonshared divisor at which the other row does not actually extend regularly, or a non-Fuchsian shared higher critical component. In the common situation where all poles and critical divisors are noncharacteristic and every shared zero of g_y,h_z is simple, the obstruction is complete, provided no hidden singularity of the normalized rows remains. This criterion applies even when g has no round pole.

**C. Equal-order shared polar ramification.** Suppose g,h have genuine equal pole order M>=1 at a noncharacteristic irreducible divisor L. Let the two projection ramification indices at any point of its normalization be s=ord(z-z0), r=ord(y-y0), in finite local projective coordinates. Then r,s must have the same parity. In particular any ordinary simple ramification of either projection on a smooth shared pole divisor excludes that profile. For an equal-order shared (1,1) pole, the leading amplitudes necessarily obey (a/b)² q=constant, with q=-dy/dz. A self-conjugate (1,1) pole disjoint from the real slice is impossible, by Hermitian linear coordinate reduction to the round-pole theorem. In particular rational profiles whose nonempty pole divisor consists of positive definite Hermitian quadratic factors (in any powers) are excluded.

**D. Rational scalar gauges.** If E itself is a rational scalar on Y, and δ!=0, every compatible rational first-Hopf profile regular on the real sphere is a translation. No restrictions on its critical-factorization types or pole divisor are needed. More generally the same proof excludes a nontranslation rational profile if the continued scalar E has a single-valued meromorphic germ at a generic round point. An algebraic gauge with nontrivial round branching need not satisfy this hypothesis.

**E. Nonshared regular-conjugate pole.** If g has a genuine noncharacteristic pole along L, while h and h_z are regular and h_z is nonzero generically there, then h restricted to L is affine in y. In particular, after conjugate translations have been subtracted, h vanishes along L. The conjugate assertion holds for a pole of h.

The proofs use no curvature sign or convexity. A and B require a nonzero constant defect, not merely a bounded arbitrary variable defect: the monodromy identities use constancy (or a single-valued nonzero defect germ), and the leading-order comparisons use a nonzero finite limit. D requires constancy and rational gauge as stated. All conclusions refer to the first-Hopf subclass.

## 2. Exact system and local conventions

The affine mixed-Hessian computation in the [constant-defect manuscript](hopf-all-degree-constant-defect-agent5.md), §2, gives

    S=4g_y² e_zz+4g_y(g_zy e_z+g_zz e_y)+(g_yy g_zz-g_zy²)e,
    T=4h_z² e_yy+4h_z(h_zy e_y+h_yy e_z)+(h_zz h_yy-h_zy²)e,
    K=e(g_zz h_yy+h_zz g_yy-2g_zy h_zy)/4
      +2e_zy g_y h_z+e_z(g_yy h_z+h_zy g_y)
      +e_y(g_zy h_z+h_zz g_y),
    J=e(e_zz e_yy-e_zy²)+e_z² e_yy+e_y² e_zz+2e_z e_y e_zy.       (2)

The normalized rows are e_zz=A e_z+B e_y+C e and e_yy=alpha e_z+beta e_y+gamma e, with

    A=-g_zy/g_y, B=-g_zz/g_y, C=(g_zy²-g_yy g_zz)/(4g_y²),

and the analogous interchanged conjugate row. As proved in the [analytic continuation lemma](hopf-round-pole-monodromy-agent5.md), the four jets form a finite-type linear first-order system. C² real solutions are analytic on the regular real locus, and every compatible germ continues analytically along any path avoiding the rational coefficient poles. The identity (1), including its nonlinear constant coefficient, continues by the identity theorem. A compatible nonzero germ never becomes the zero germ, by uniqueness of the four-jet ODE. If g_y is identically zero, g is a rational section independent of y; real regularity forces it to be linear, the translation case. Henceforth both g_y,h_z are nonzero rational functions.

At a generic smooth point of a noncharacteristic L use coordinates

    t=z, x=y-f(t), q=-f'(t)!=0,
    partial_y=partial_x, partial_z=partial_t+q partial_x.

A simultaneous unitary change permits both projective coordinates to be finite at any specified point. In these coordinates the normalized rows are called Fuchsian along L when xA,xB,x²C,x alpha,x beta,x² gamma extend holomorphically. If a row is regular, it of course satisfies this condition. The scaled jet vector

    V=(e,x e_z/q,x e_y,x² e_zy/q)

then satisfies an ordinary regular-singular equation x V_x=M(x,t)V with holomorphic matrix M: differentiate the second normalized row in z for the fourth component, using the first row for e_zz. Each derivative of a coefficient increases its pole order by at most one. This proves polynomial growth on bounded-argument sectors by the radial Euler ODE estimate, uniformly on smaller compact t disks.

We recall a convenient consequence which does not assume that the full connection is flat or that its residue is constant in t. The space of compatible germs has dimension at most four, since the four jets at one regular point determine them. Meridian continuation is an invertible linear operator on this space. On its generalized eigenspace with eigenvalue exp(2πiλ), remove the scalar x^λ and the exponential of the nilpotent logarithm of the unipotent part, using log(x)/(2πi). The result is a single-valued holomorphic germ on the punctured bidisk; the polynomial-growth bound implies a finite Laurent principal part by Cauchy's formula. Undoing this change gives a convergent expansion in finitely many exponent classes modulo integers, each with a finite polynomial in log(x) and meromorphic coefficient germs in x,t. In particular an eigenbranch has the form x^k c(x,t), c(0,t) not identically zero, with k constant complex and c holomorphic. For any one exponent class, the first nonzero scalar coefficient x^k P(log x,t) must satisfy the leading scalar indicial equation I(k+partial_log)P=0. At a simple root k the leading polynomial P is constant in log(x). At later powers the same equation has only the previously occurring tangential derivatives as forcing terms; if I has no root at k+j (j>=1), induction gives no new logarithms. These claims follow by direct coefficient comparison: at a noncharacteristic graph, after multiplying the normalized row by x²/q² or x², tangential derivatives have coefficients vanishing at least to first order, so the leading operator is the scalar Euler polynomial.

A useful universal identity is the leading determinant coefficient for one mode e=x^k c(x,t):

    J=4 q² k³(k-1)c(0,t)³ x^(3k-4) + higher powers.         (3)

Indeed the first derivatives have leading (q,1) k c x^(k-1) and the Hessian has leading (q²,q,1) k(k-1)c x^(k-2). Its determinant part in (2) cancels; the three remaining terms give (3). The same coefficient multiplies the highest log degree if the leading mode has a log polynomial. The identity holds for any complex k and any q!=0.

## 3. Removability at a Fuchsian divisor with a genuine pole

If g has genuine pole order M>=1, write g=x^-M a(x,t), a(0,t)!=0. Then

    g_y=-M a x^(-M-1)+..., g_zy=M(M+1)q a x^(-M-2)+...,
    g_zz=M(M+1)q² a x^(-M-2)+..., g_yy=M(M+1)a x^(-M-2)+....

Its row is Fuchsian: A=(M+1)q/x+O(1), B=(M+1)q²/x+O(1), C=O(1/x). Its scalar indicial polynomial is k(k-H), H=2M+3. If h instead has a genuine pole, use its interchanged row, with the same conclusion for its pole order. Assume the other row is Fuchsian as well. Every local monodromy eigenbranch has exponent 0 or H by §2, so every meridian eigenvalue is 1. Thus the monodromy is unipotent; the scalar expansion is in integer powers and log powers. Its leading exponent is 0 or H, with no leading logarithm; in the low branch no logarithms can occur before H, and in the high branch none can occur at all.

Let e_n=M_L^n e denote the actual branch after n meridians. If M_L e!=e, this is a polynomial in n of degree d>=1 whose highest coefficient v=(M_L-I)^d e/d! is a nonzero compatible eigenbranch. The preceding indicial comparison shows (M_L-I)e vanishes to order at least H (all scalar coefficients through H-1 are ordinary Taylor coefficients), so v has leading order H. Since (1) holds for every integer n, its constant Fourier equation is a polynomial identity in n. K is linear in e and J is homogeneous cubic in e, so its n^(3d) coefficient is δ J(v). For δ!=0 this would give J(v)=0, impossible by (3) at H>=5. Therefore actual monodromy is trivial. The scalar expansion is single-valued meromorphic with generic order 0 or H, hence holomorphic. This proves A whenever at least one profile has a genuine pole. No equality of the two pole orders or reality of the individual divisor was used.

## 4. Shared simple and higher critical divisors

Suppose first g,h are regular and g_y=x a(x,t), h_z=x b(x,t) with a,b nonzero at x=0. Write a,b for their leading amplitudes. Define κ_g=g_zz/(q² a), κ_h=q h_yy/b along L; the other leading jets are g_yy=a, g_zy=q a, h_zz=q b, h_zy=b. Both rows are automatically Fuchsian. Their leading scalar polynomials, with a nonzero scalar multiple removed, are

    I_g(k)=4k²+4κ_g k+κ_g-1,
    I_h(k)=4k²+4κ_h k+κ_h-1.

By §2 any compatible monodromy eigenbranch gives a common root k, and k=-1/4 is not a root (the remaining value is -3/4). Consequently κ_g=κ_h=(1-4k²)/(1+4k), constant on L, denoted κ. This identity is rational on the irreducible divisor and holds independently of the choice of generic point. For an actual leading scalar mode e=x^k c, direct substitution in K gives

    K=x^k q a b c [ (κ²-1)/4+2k(k+1) ] + higher powers
      =x^k q a b c * 12k²(k+1)(3k+1)/(4k+1)² + higher powers.  (4)

We now use the *actual* constant-defect identity, not an assumption that an arbitrary eigenbranch satisfies it. Group the convergent scalar expansion of the actual branch from §2 by exponent classes modulo integers, and take its nonzero modes of least real exponent ρ. Their leading exponents k are roots of the same quadratic I, with Re k=ρ; each leading log coefficient is holomorphic in t. At a generic fixed t, their coefficients are nonzero. Comparison of distinct imaginary frequencies at the same real power is legitimate: a finite sum of distinct exp(iω log x) times log polynomials cannot be O(x^ε) as x→0 on a fixed ray unless all coefficients vanish. To see this, divide by the largest log degree and take Cesàro mean square on a growing interval of -log x; distinct frequencies have zero cross mean and a nonzero highest coefficient gives positive mean square. Lower real powers dominate all higher ones even with logarithms.

If ρ<2, the leading real order of J is 3ρ-4<ρ, whereas K starts at real order at least ρ. For each extreme imaginary frequency of the leading modes, the triple of that same extreme mode is the unique contribution to the extreme cubic frequency. Its highest log coefficient in J is nonzero by (3) unless that mode has k=0 or k=1. Thus both extreme modes must have k in {0,1}, and, since they have the same real part, there is only one possible leading exponent, 0 or 1. If ρ>2, K dominates J and the coefficient in (4) is nonzero for every leading k, a contradiction. If ρ=2 and the largest imaginary frequency is positive, its triple exceeds every K frequency and (3) contradicts (1); if the smallest is negative the same holds for the minimum. Thus all imaginary frequencies vanish and k=2. This also covers repeated roots or logarithmic leading polynomials by taking their highest log coefficient at the indicated frequency.

For k=0,1,2 the respective κ values are 1,-3/5,-5/3, and the other roots of I are respectively -1,-2/5,-1/3. In each case k is a simple root, and the other root has strictly smaller real part, so cannot occur in the actual branch. The coefficient comparison in §2 now gives integer Taylor powers with no logarithms (there is no further indicial root at k+j for j>=1). This proves the claimed removability and exact three-value restriction at every shared simple critical component.

Next let g_y=x^m a, h_z=x^n b, m,n>=1 with at least one multiplicity at least two, and suppose both rows are Fuchsian. If m>=2, Fuchsian B forces g_zz=O(x^(m-1)); since g(z,y)=G_0(t)+x^(m+1) A(x,t), this forces G_0''=0, and the leading g_zz is m q² a x^(m-1). The leading g_zy and g_yy are m q a x^(m-1) and m a x^(m-1). The scalar indicial polynomial of that row, up to scale, is k(k+2m-1). If n>=2 the conjugate conclusion holds. At least one row thus has two distinct integer roots 0 and a negative integer. All monodromy eigenvalues are 1, and actual leading order k is one of these roots, with no leading log. At k<0, (3) has nonzero coefficient at order 3k-4, whereas K=O(x^(k+m+n-2)) by the Fuchsian jet estimates on both profiles; the former is strictly smaller, impossible for δ!=0. At k=0 the other root is smaller, and all later scalar recursions introduce no logarithms. Thus e is holomorphic. This finishes A.

## 5. Global rational-profile and rational-gauge consequences

At a nonshared singular component where the other normalized row is regular and its second derivative is transverse, the uniform-radius analytic Cauchy extension argument of the [round-pole monodromy proof](hopf-round-pole-monodromy-agent5.md), §2, removes the divisor for every continued germ. That proof works for a pole as well as a critical zero: only regularity of the other row and transversality are used, not boundedness of the singular row. In particular all these divisors have trivial meridian monodromy for the scalar E on X=Y minus R=0, since locally sqrt(R) is a nonvanishing analytic factor.

Under B, the same is true of every other singular divisor in X by A. The scalar E is single-valued on the regular complement: X is simply connected (its projection to the first CP¹ has contractible affine-line fibers), and meridians of the smooth reduced divisors normally generate the fundamental group of their complement. A generic filling disk avoids the finite singular/intersection set and is transverse to the remaining curves, proving this last assertion. At a generic round point e is holomorphic by the regular system or the assumed divisor removability. But e=sqrt(R)E has sign monodromy there if the nonzero scalar E is single-valued, a contradiction. This proves B. The argument does not assert removability at arbitrary characteristic or irregular components, and their exclusion is a genuine remaining condition.

For D, no global monodromy argument is needed. A single-valued meromorphic scalar E near a generic R=0 has integer order, so in the graph x=y+1/z, e has half-integer leading order k and nonzero analytic amplitude. In particular k is neither 0 nor 1 nor 2, and (3) is nonzero. If either g or h has a genuine round pole, its scalar indicial roots are integers 0,H by §3, impossible. Otherwise both are regular there. Since R is self-conjugate, the generic orders of g_y and h_z at R are equal. If they are zero, the regular normalized row has indicial roots 0,1, again impossible. If they are one, apply the direct leading comparisons (3),(4) to the single half-integer mode: k<2 makes J dominate, k>2 makes K dominate with nonzero coefficient; k=2 is impossible. Finally if the common multiplicity m>=2, either G_0''=0 for g along the graph, giving the integer scalar roots of §4, or g_zz has nonzero leading order zero. In the latter case the leading term of S is

    a g_zz c (4k+m) x^(m+k-1),

because the g_zz terms dominate the other source terms for m>1. Thus k=-m/4<0. But all odd-profile Hessian entries are regular and g_y,h_z vanish, so K is O(x^k), while (3) is nonzero at 3k-4<k. Contradiction for δ!=0. This exhausts generic round behavior without assuming Fuchsian regularity in the last case, because the meromorphic scalar hypothesis gives the leading half-integer expansion directly. A globally rational scalar gauge satisfies this hypothesis. D follows.

## 6. General equal-order polar-curve coefficient comparison

Here allow δ=0 as well. Let g=x^-M a(x,t), h=x^-M b(x,t), with the same genuine pole order M>=1 and q=-f'(t)!=0. Both rows are Fuchsian. As in §3, all scalar leading orders are 0 or H=2M+3, with no logarithm through order H-1 and none on a leading H branch. Write e=x^k c(x,t), k=0 or H, and use Taylor coefficients a_i,b_i,c_i. Put

    p=q'/q, d=a_0'/a_0-b_0'/b_0, Sigma=a_0'/a_0+b_0'/b_0,
    Z=d+p/2, W=p'/2-p²/4.

Normalize S,T,K by multiplying each by x^(2M+4-k); denote their coefficients by S_i,T_i,K_i. With U=x^(M+1)g_y and V=x^(M+1)h_z define

    L=-4q U V (x^(2M+4-k)K)
        + V²(x^(2M+4-k)S)+q² U²(x^(2M+4-k)T).

The exact leading coefficients are

    S_0=4a_0² c_0 M² q² k(k-H),
    T_0=4b_0² c_0 M² q² k(k-H),
    K_0=2a_0 b_0 c_0 M² q² k(k-H),
    L_0=0, L_1=8a_0² b_0² c_0 k M^4 q³ Z.

For the low branch k=0,

    S_1=-a_0² M²(M+1)(q' c_0+8q² c_1+4q c_0'),
    T_1=-b_0² M²(M+1)(q' c_0+8q² c_1+4q c_0'),
    c_1=-(q' c_0+4q c_0')/(8q²).

After substituting this c_1 and its derivative,

    b_0² S_2-a_0² T_2 = -M a_0² b_0² [
       2M Z c_0' + (-(M+1)Z'+(3M+1)W
                     +(3M+1)p Z/2-Z Sigma)c_0],
    L_2=4 M^4 a_0² b_0² q² [
       c_0''-p c_0'/2-(Z²+p²/4)c_0/4].                    (5)

For reproducibility, for any profile x^j A(x,t) put X=(j+x partial_x)A, XX=(j+x partial_x)(j-1+x partial_x)A, XT=(j+x partial_x)A_t. Its first derivatives normalized by x^(1-j) are (qX+xA_t,X), and its second derivatives normalized by x^(2-j) are (q²XX+2qxXT+x²A_tt+q'xX,qXX+xXT,XX). Substitution into (2) gives the displayed polynomial identities by coefficient convolution; all are checked with independent symbolic Taylor coefficients in [HopfRationalPole5.py](../sims/HopfRationalPole5.py). In particular no unknown second normal Taylor coefficient remains in (5).

Since K=-δJ, the high branch has normalized K vanishing through degree one (J=O(x^(3H-4))), and the low branch has normalized K vanishing through degree two (e and its first two derivatives bounded). The high branch therefore forces Z=0, equivalently (a_0/b_0)² q=constant. In the low branch (5) gives, if Z is not identically zero,

    u=c_0'/c_0=(M+1)Z'/(2M Z)+Sigma/(2M)
                  -(3M+1)p/(4M)-(3M+1)W/(2M Z),
    u'+u²-pu/2=(Z²+p²/4)/4.                               (6)

Both identities hold on a generic open set of L. In particular the first expresses u as a rational function on the normalization: a_0,b_0 are rational functions there, as is q=-dy/dz. For example, for an irreducible polynomial equation P=0 of L, a_0=(P^M g)|_L/P_y^M. Thus the Riccati identity in (6) is a rational-function identity on the entire normalization; it does not require globally single-valued c_0.

At a point of the normalization put τ=z-z0, s=ord τ, r=ord(y-y0), ν=r/s. Here both r,s are positive integers after avoiding projective coordinate poles. In a local uniformizer the convergent Puiseux expansions give

    q~const τ^(ν-1), p~(ν-1)/τ,
    d~(A-B)/(s τ), A=ord a_0, B=ord b_0 integers.

If r,s have opposite parity, D=(2(A-B)+r-s)/(2s) is nonzero, and Z has leading D/τ. Thus Z cannot vanish identically, ruling out the high branch or Z=0 low branch. In the remaining low branch, (6) shows that u has at most a simple pole, with rational leading residue k: all logarithmic derivatives have rational Puiseux residues, and W has leading at most -((ν²-1)/4) τ^-2, so W/Z also has at most a simple pole with rational residue. Taking the τ^-2 coefficient of the Riccati identity gives

    k(k-1)-(ν-1)k/2=(D²+(ν-1)²/4)/4,
    (2k-(ν+1)/2)²=D²+(ν²+1)/2.

Multiplication by 4s² yields a rational square equal to the integer

    (2(A-B)+r-s)²+2(r²+s²).

This is 3 mod 8 when r,s have opposite parity. A rational square which is an integer is an integer square (reduce numerator and denominator), and integer squares modulo eight are 0,1,4. Contradiction. The [Lean companion](../sims/HopfRationalPole5.lean) checks this unbounded rational-square obstruction. No assumption of isolated ramification or absence of other branches meeting L is required: their effects are included in the integer orders A,B on the normalization. C's parity assertion follows.

For a (1,1) curve the graph is a fractional linear map, so q is a nonzero constant times the square of a rational function, and W=0. Put rho=(a_0/b_0)sqrt(q), choosing a rational square root. If Z=rho'/rho is nonzero, rho is nonconstant rational and has a nonzero order at some finite t0. There q is regular nonzero or has a double pole; the previous local calculation applies with ν=1 or ν=-1, D=ord rho a nonzero integer (in the second case the same calculation uses the pole exponent of y). The necessary rational square is D²+1, impossible. Thus Z=0 in both branches, as claimed. For a self-conjugate real-disjoint (1,1) curve its bihomogeneous equation can be rescaled to a definite Hermitian form (no real zeros implies positive or negative definiteness); a complex-linear invertible change on the original C² puts it in round form. Pullback by such a real linear transformation preserves the ratio of mixed Hessian determinant coefficient to pure determinant, since both Hessians transform by the same congruence on the radial quotient. It preserves Hopf weights and rationality. The genuine pole now lies on R, contradicting the [all-degree round-pole theorem](hopf-all-degree-constant-defect-agent5.md). This proves the Hermitian-pole consequence.

## 7. Nonshared pole with regular other row

Under E, the analytic Cauchy extension lemma extends e through L with generic vanishing order at most one; the genuine-pole indicial roots 0,H force order zero. Expand g=x^-M a(x,t), h=b_0(t)+x b_1(t)+..., e=c_0(t)+x c_1(t)+..., c_0!=0 generically. The same S_1 identity above gives c_1=-(q'c_0+4q c_0')/(8q²). Now normalize K by x^(M+4) instead. Its first two coefficients vanish, and its coefficient at degree two, after the displayed c_1 substitution, is exactly

    a_0 M(M+1)c_0 [b_0''-(q'/q)b_0']/4.

This is checked in the symbolic companion. Since K bounded, the coefficient vanishes, and b_0'/q is constant. Therefore b_0(t) is a constant plus a constant multiple of f(t)=y, as claimed. Because this is a rational identity on the irreducible L, it holds on its entire normalization; it permits poles in affine coordinates at infinity, consistent with the translation section. Subtracting the matching conjugate translations does not alter any coefficient of (1). This is a new necessary restriction on nonshared poles, not a proof that such poles cannot exist.

## 8. Scope and evidence

Together A–E eliminate large families of rational profiles with no round pole and explain precisely where the monodromy method still needs work. In particular actual constant nonzero defect removes all shared noncharacteristic Fuchsian singularities, not just the nonshared critical components of the earlier sign-free theorem. The remaining rational obstructions include characteristic vertical/horizontal factors, genuinely irregular shared higher critical curves, and other singular components not covered by the transverse regular-row hypothesis; no claim that these are realizable is made. Rational scalar gauges are fully excluded for nontranslation rational profiles, but general smooth/analytic nonrational gauges need not be meromorphic at the round divisor. Infinite-spectrum profiles and unrestricted smooth bodies remain open.

Exact symbolic coefficient checks and six Lean arithmetic declarations passed locally with SymPy 1.14.0 and Lean 4.36.0-rc2 under --trust=0. The Lean file prints axiom dependencies of the two main parity theorems; no sorryAx. The analytic/geometric proof is in prose, not fully Lean formalized. Independent review and scoped external priority pending; no verified-original count change.
