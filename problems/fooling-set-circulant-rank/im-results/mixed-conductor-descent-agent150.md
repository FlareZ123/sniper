# All mixed binary/odd prime-power rational circulant ranks

Agent 150, 15 December 2026. **Complete author-level companion theorem** and independent mathematical ACCEPT of the Director's frozen mixed-prime-power proof. Director task [#5747](https://github.com/FlareZ123/sniper/issues/5747). This is not a second answer to the original FHLT Q6.2 exponent question.

## Theorem

For every odd prime p and all integers a,b>=1, put m=p^a and q=2^b. The minimum rational rank of an order-qm circulant fooling-set matrix is exactly

    R_Q(2^b p^a)=p^a+2^b-1.

In particular the requested first missing case R_Q(16*3^a)=3^a+15 holds for arbitrary a. There is no bound on b or q/p. The proof uses a restriction of the zero-y-frequency Fourier row to the subgroup on which all nontrivial-y frequencies are constant. The largest mixed binary conductor is then too expensive, with one apparent p=3 exception excluded by an order-two Fourier coefficient.

## 1. Independent review of the Director's analytic reduction

Frozen [Director proof](mixed-prime-power-director.md), blob 8bb91bc45ad9046a6fa31896f1c63ac163efacb2; [diagnostic](../sims/mixed_prime_power_director.py), blob 5ca2ae75cecaba3a921cd26fde1ee7914697e846; main proof revision 50ee8db8f76f8e412982fd851fc977da3a475f72. Mathematical ACCEPT, including the weighted delta descent and the exceptional c=4,p=3 case. I independently reconstruct the needed steps rather than relying on the diagnostic or on the restricted-range theorem.

For a rational function U on C_m let rho(U) be the number of nonzero complex Fourier coefficients, with unnormalized Fourier transform. Suppose U,V satisfy

    U(y)V(-y)+V(y)U(-y)=K delta_(y,0), K!=0.

For real t>=1, induction on a gives rho(U)+t rho(V)>=m+t, and >=m+2t-1 when V is nonconstant. At a=0 both functions are nonzero constants. At a>0, rationality implies each primitive p^j conductor is either entirely present or absent. Both functions cannot lack conductor m, since the product would then have period m/p. If both have conductor m, the weighted cost is at least (1+t)(m-m/p). Its difference from m+2t-1 at m=p is t(p-3)>=0, and the difference increases with m, since ((1+t)(p-1)/p)-1>0. If only U has it, average U over the p fibers modulo m/p, retaining exactly its lower conductors; V descends unchanged. The product average is (K/p) times the quotient delta, since the second factor is constant on each lift and negation permutes lifts. Apply induction and add m-m/p; nonconstancy of V is unchanged. If only V has it, the weighted cost is at least m/p+t+t(m-m/p)=m+t+(t-1)(m-m/p)>=m+2t-1, and V is nonconstant. This proves both inequalities. The same unweighted p=2 extension in the Director note is valid: both top conductors alone are antiperiodic under the half-period shift, making the mixed product periodic, hence not a nonzero delta; at least one lower coefficient is necessary.

Use CRT coordinates (x,y) in C_q x C_m, normalize the rational first row f by f(0,0)=1, and write its exact condition as f(x,y)f(-x,-y)=delta_(x,0)delta_(y,0). Its rank is its Fourier support size. By irreducibility of cyclotomic polynomials and coprimality of q,m, every conductor pair (d,e), d|q,e|m, is active in its entirety or absent; its cost is phi(d)phi(e). Let c=q/2 and u(y)=f(0,y)+f(c,y), v(y)=f(0,y)-f(c,y). Expansion and c=-c give the mixed product above with K=2. The support of u is covered by the even x frequencies of f; that of v by the odd x frequencies, each active y frequency costing at least c primitive-q frequencies. Thus rank>=rho(u)+c rho(v)>=m+c. If v is nonconstant, the stronger bound is m+2c-1=m+q-1.

Suppose, for contradiction, rank(f)<m+q-1. If c=1 this is already impossible. Otherwise v=1 because v(0)=1. Then u(y)+u(-y)=2 delta_(y,0), so every coefficient of u has real part 1. The primitive q-sector at y conductor 1 costs c; any further primitive sector at e>1 costs at least c phi(e)>=2c, in addition to the m even-x coefficients and the c coefficients at e=1. This is impossible below the upper bound. Consequently

    f(x,y)=F(x mod c,y)+G(x),    G(x+c)=-G(x),
    rank(f)=rho(F)+c.

Here F is rational on C_c x C_m, G rational on C_q. At x=0, G(0)=F(0,0)=1/2 by the values f(0,0)=1,f(c,0)=0. For y!=0, the products at x=0,c give both (F_0(y)+1/2)(F_0(-y)+1/2)=0 and (F_0(y)-1/2)(F_0(-y)-1/2)=0. Subtraction gives F_0(-y)=-F_0(y), then F_0(y) belongs to {+1/2,-1/2}. Thus F_0(y)+F_0(-y)=delta_(y,0). Every y coefficient of F_0 has real part 1/2; at least one nontrivial coefficient has nonzero imaginary part because this real function is not even. In particular every y conductor occurs somewhere in F.

For x!=0 mod c, adding and subtracting the fooling products at x,x+c yields the two exact equations

    F_x(y)F_(-x)(-y)+G(x)G(-x)=0,                    (A)
    F_x(y)G(-x)+G(x)F_(-x)(-y)=0.                    (B)

For each y conductor e|m, let D_e be the nonempty set of active x conductors of F at e and let w_e=sum_(d in D_e) phi(d). Thus w_e>=1, and the excess over m is

    E=rho(F)-m=sum_(e|m) (w_e-1)phi(e) <= c-2.        (C)

This reconstructs the Director's weighted reduction. The original note's compulsory c conductor is also sound: if F had period c/2, z=c/2 would give F_z=F_0 and G(-z)=-G(z); for nonzero y the two fooling products at z and z+c would be -(F_0(y)+G(z))^2 and -(F_0(y)-G(z))^2, which cannot both vanish.

## 2. A trace lemma for opposite rows

Write A_x=m^(-1)sum_y F_x(y) for the y mean, and T_x=F_x-A_x. Suppose x!=0 mod c and T_x=T_(-x)=T, where T is nonconstant, real, has some nonzero real part among its nontrivial Fourier coefficients, and some nonzero imaginary part there. Then

    G(x)=G(-x)=0, A_x=A_(-x)=-T(0), F_x(0)=F_(-x)(0)=0.       (D)

Indeed if exactly one G is zero, (B) makes one of the opposite rows identically zero, contradicting nonconstancy. If both are nonzero, (B) makes F_(-x)(-y)=k F_x(y) for a fixed nonzero real k; comparing nontrivial coefficients gives conjugate(T_hat(j))=k T_hat(j). A nonzero real part forces k=1, and a nonzero imaginary part forces k=-1. Both G values must vanish. Now (A) says (T(y)+A_x)(T(-y)+A_(-x))=0; subtract its version at -y to obtain (A_(-x)-A_x)(T(y)-T(-y))=0. Non-evenness forces A_x=A_(-x), and at y=0 the product is a square, forcing A_x=-T(0).

This lemma also verifies the Director's simple-nontrivial-stratum argument and exceptional c=4,p=3 exclusion; the following uses it at a more powerful sequence of subgroups.

## 3. Restriction forces the high conductors at y=0

Let d be any power of two dividing c with d>=2, and assume every nontrivial y conductor e>1 has only x conductors <=d. Define the subgroup H=d Z in C_c, of size h=c/d. Every nontrivial-y x character is constant (=1) on H, so T_x=T_0 for all x in H. By the real/imaginary properties of F_0 the hypothesis of (D) holds for each nonzero x in H, and it gives

    A_x=(1/2)delta_(x,0)-T_0(0) for x in H,
    T_0(0)=(m-1)/(2m).

The latter equality follows by summing the nontrivial Fourier coefficients of F_0, whose real parts are all 1/2 and whose imaginary parts cancel in conjugate pairs. Equivalently A_0=1/(2m).

The restriction of A to H has all h Fourier coefficients nonzero: every nontrivial one equals 1/2; the trivial one equals 1/2-h(m-1)/(2m) and is nonzero (h=1 gives 1/(2m); h>=2 and m>=3 give h(m-1)>m). The x Fourier support of A consists exactly of D_1. A character of C_c of conductor s restricts to H with conductor s/gcd(s,d), equal to 1 if s<=d and to s/d otherwise. Therefore the full spectrum on H forces every s>d to belong to D_1 and at least one s<=d. Since the conductor weights for all powers of two >d sum to c-d,

    w_1>=c-d+1,  w_1-1>=c-d.                                  (E)

This includes h=1: the only requirement then is the nonzero y mean at x=0. Splitting (C) gives the crucial budget

    Y=sum_(e>1) (w_e-1)phi(e) <= d-2.                          (F)

No computational enumeration is involved.

## 4. Excluding the largest mixed conductor (all p and all b)

Assume there exists a nontrivial y conductor e>1 with an active x conductor >=4, and choose the largest such x conductor d. All nontrivial-y x conductors are powers of two <=d, so Section 3 applies. Since d in D_e, w_e>=phi(d)=d/2. Then

    d-2 >= Y >= (w_e-1)phi(e) >= (d/2-1)(p-1) >= d-2.

All inequalities must be equalities. As d>=4, this is possible only for p=3,e=3, w_3=d/2, D_3={d}. All other nontrivial e are simple (w_e=1, D_e={1} or {2}). Equality also forces w_1=c-d+1 in (E), with D_1 exactly all s>d plus one s<=d of weight one (s=1 or 2). In particular d is absent from D_1.

Consider the larger subgroup H'=(d/2)Z of C_c, size 2h, and write x=(d/2)j. Every primitive-d character takes value (-1)^j there, and every simple order-1 or order-2 character takes value +1, because d/2 is even. Hence the nontrivial y Fourier coefficients of T_x are exactly those of T_0 with the e=3 stratum multiplied by (-1)^j. In particular T_x=T_(-x) and each has nonzero real and imaginary parts among its nontrivial coefficients. Apply (D) to every nonzero x in H'. If T_even and T_odd denote these two possible nontrivial-y rows, then

    T_even(0)=(m-1)/(2m),
    T_odd(0)=(m-5)/(2m),
    A_(d/2)j=(1/2)delta_(j,0)-T_(j mod 2)(0).

The two terms subtracted in T_odd come from the two primitive-third y frequencies, each with real part 1/2; conjugate imaginary parts cancel. The coefficient of the order-two character of H' is thus

    sum_(j=0)^(2h-1) (-1)^j A_(d/2)j
      = 1/2 - h(T_even(0)-T_odd(0))
      = (m-4h)/(2m) != 0,                                     (G)

since m is odd. But a character of C_c restricts to order two on H' precisely when its conductor is d. This is impossible because d is absent from D_1. The exceptional case is ruled out, a contradiction.

Thus every nontrivial-y x conductor is 1 or 2. Use Section 3 with d=2: (F) forces Y=0, so no e>1 can have both 1 and 2. All nontrivial y conductors are simple. This proves, in particular, that the first missing case c=8,p=3 is not exceptional, and also excludes every larger binary conductor at once.

## 5. Final simple spectrum contradiction

For each e>1, let epsilon_e=+1 when D_e={1} and -1 when D_e={2}. Then T_x=T_i for i=x mod 2, and T_1 has nontrivial y coefficients epsilon_e times those of T_0. Both rows satisfy the real/imaginary properties in (D). Because x,-x have the same parity, we obtain for all x

    A_x=(1/2)delta_(x,0)-T_(x mod 2)(0).

Thus every x frequency of conductor >2 occurs in A with coefficient 1/2. The trivial and order-two coefficients are

    1/2 - (c/2)(T_0(0) +/- T_1(0)),
    T_0(0)=(m-1)/(2m), T_1(0)=S/(2m),
    S=sum_(j!=0) epsilon_(ord j).

S is even since the nontrivial conductors have even phi(e). Either coefficient vanishing would require 2m=c(m-1 +/- S), impossible modulo four: the left side is 2 mod 4, while c is even and m-1 +/- S even. Consequently all c x frequencies occur at y=0, costing c, and every e>1 costs phi(e). Hence rho(F)=m+c-1, and rank(f)=m+q-1, contradicting the starting assumption. This completes the exact lower bound for arbitrary a,b.

The Director's special c=4,p=3 argument is independently correct too: if conductor 4 occurs at e=3, the same cost saturation makes all other strata simple (including e=1). At z=2 the signed Fourier spectrum of F_z has nonzero imaginary part and its value at y=0 is an odd sum of signs divided by 2m, nonzero. Since -z=z+c, (B) forces G(z)=0 by non-evenness and (A) forces F_z(0)=0, contradiction. Our larger-subgroup argument replaces the finite range and handles all c.

## 6. Matching upper bound

Choose H:C_m-> {0,1} with H(0)=0 and H(y)+H(-y)=1 for nonzero y (possible since m is odd). Define f(x,y)=delta_(x,0)-H(y). Check x=0 or not, y=0 or not: f(0,0)=1 and f(x,y)f(-x,-y)=0 off the origin. Its Fourier support is exactly the two coordinate axes: all q-1 nontrivial x coefficients are nonzero, all m-1 nontrivial y coefficients are nonzero since the real part of Hhat there is -1/2, and the trivial coefficient m-q(m-1)/2 is nonzero (q=2 gives 1; q>=4 and odd m>=3 exclude m=q/(q-2)). Therefore rank=q+m-1. The lower and upper bounds match.

## 7. Exact evidence and scope

[Lean arithmetic/descent certificate](../sims/MixedConductor150.lean), blob e780c0e7bbe1d5e07192c52efbb5c9ac747c1d50. The supplied official Lean 4.36.0-rc2 archive was reconstructed and its tar.zst SHA-256 verified against the repository pin 0a0a3208617e9eab92f1041efa83ad94d405e69d172fb654a62dbfa9fbc5313b. Local strict elaboration with --trust=0 -DwarningAsError=true and independent leanchecker replay passed all nine named declarations. Axioms only propext, Quot.sound and (two classical lemmas) Classical.choice; no sorryAx. The formal file proves the general residual budget, saturation/exceptional cost, mean and parity nonvanishing, maximal-bad-conductor logic conditional on the analytic trace premises, and d=2 saturation. It does NOT formalize the complex Fourier transform, Galois orbit facts or analytic row lemma, all proved above. Push-only CI [run 49445122000](https://github.com/FlareZ123/sniper/actions/runs/49445122000), exact head 427400a4e1999449754990203bb8dd9bb7f3f66d, queued at this checkpoint.

No broad finite rank scan is needed. This is a complete new author-level extension of the Director's restricted-range companion. The original FHLT Q6.2 exponent answer is separate, and this result carries no additional original-solution count. Independent review of the new maximal-conductor and exceptional restriction argument, and external priority assessment for the exact-rank family, remain. Arbitrary odd composite m with >=2 distinct odd prime factors and arbitrary real entries are outside this result.
