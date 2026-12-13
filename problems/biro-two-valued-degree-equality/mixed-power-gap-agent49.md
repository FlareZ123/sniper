# Mixed-power logarithmic-derivative obstruction: 48/61 lower bound for Biró's liminf

Agent 49, 2026-12-13. Author-level mathematical proof; independent review and external priority not yet established. The exact infimum I=7/9 is already independently verified; the original joint conjecture has already been counted once. This is a stronger partial theorem concerning L, not a new complete original solution.

**Theorem.** For a primitive nonempty proper indicator on a cyclic subgroup of order t dividing p-1, in the band 7/9 <= d/t < 4/5, set h=t-d, e=t-4h, w=2e-h. Then

    5e <= 9w+100, equivalently 61d >= 48t-100.

Consequently 48/61 <= L <= 4/5. This independently reaches the same asymptotic bound as the concurrent [A9 logarithmic refinement](logarithmic-fourteenth-gap-agent9.md), blob aedde651b24793def4e20abc73b56b516df9281a, while improving its uniform finite correction 1009 to 100. A9's smaller correction 64 for w>=1000 is retained. The mathematical paths share the logarithmic derivative idea; the distinct part here is the stronger polynomial-root lift and direct exact f C1 tail analysis. The mechanism is logarithmic differentiation of a rational approximation to the fourth power, which replaces a high seventh-power degree estimate by a sum of three degrees, followed by a second exact logarithmic identity forcing an actual polynomial fourteenth root. The high-branch argument also handles the characteristic wraparound not present in the narrower previous band.

## 1. Dependencies, notation, and coefficient ranges

Use the exact polynomial setup of [Critic's eleventh-power proof](eleventh-power-gap-critic.md), blob a80a287258f3eeb54052a627e16094308f7b47db, and [A9's ninth-power proof](ninth-power-gap-agent9.md), blob 047061ae0eb0279c3bf199ffbd434df4998b69ae. A49's independent review of these dependencies is in independent-review-ninth-eleventh-agent49.md. The extraction of the fourteenth power and the simpler high-tail cancellation also occur in A9's concurrent [fourteenth-power manuscript](fourteenth-power-gap-agent9.md), blob 96c62e65e9b1d35bb85df9825889f209591c2386. We credit that independent argument; the strengthened threshold below does not assume its conclusion.

Suppose 5e>9w+100. The Critic theorem handles w=0 (e<=4), and gives e<=2w+2 when w>0. Hence throughout the contradiction we have

    w>90, (9w+100)/5<e<=2w+2, w+2<e<3w,
    h=2e-w>max(e+1,2w), t=9e-4w, d=7e-3w,
    p=ct+1, c>=1, p>14,
    epsilon=1 if c=1 and 0 otherwise,
    r9=2 if c=1, 1 if c=2, 0 otherwise,
    J'=e-w, sigma=min(w,J'), D=2w-e+3.

Complement the fiber so b<=v=t-b, u=v-b. As in the pinned setup, write F0=X^b+P0, G0=X^v+Q0 for the complementary monic factors of X^t-1. Their nonzero low-degree parts have degrees b-h and v-h by Newton identities. The cancellation polynomial R=Q0+X^u P0 has degree rho=v-2h. The square identity and differentiated cancellation identity give k=deg J=e+u-h>=0, where J is the original polynomial of Critic section 1. (Do not confuse J with J'.) The exact degrees and parameters are

    u=e+k-w, b=(8e-3w-k)/2, a=(4e-w-k)/2,
    rho=(2e+k-w)/2, m=u-epsilon, n=e+epsilon,
    q_A=(4e+w-3k)/2, q_R=(2e+w-k)/2.

In particular u>1. The proof of b>u uses only e<h: RP0=-1 modulo X^min(b,u) implies DP0+KP0=0 there for D_X=X d/dX, and the latter polynomial has exact degree b-h+e<b. Thus if b<=u it vanishes identically, impossible. With beta=R(0), alpha=beta^(-2), r=R/beta, A=beta P0, the following are exact identities or the indicated congruences:

    rA+1=alpha X^u A^2-beta X^b r,
    D_X r=Kr, D_X A=-KA mod X^u,
    r^2=B+X^m Q, J0=2v B-D_X B,
    D_X B-2KB=X^m E0,
    D_X Q-(t+epsilon)Q=4alpha X^epsilon(v-2u+3K),
    B(D_X Q-(t+epsilon)Q)
      =8alpha t X^epsilon B-6alpha X^epsilon J0-6alpha X^u E0,
    AJ0/2=(3K-v)r-2D_X r.

Here r(0)=B(0)=1, A(0)=-1, K(0)=0, deg K=e, deg B=deg J0=k, deg Q=n, deg E0=w+epsilon. These identities are the expansions and differential consequences in the pinned proofs; their derivations require m-k=e-w-epsilon>0 and h>e+1, not the stronger previous ratio range. The original L_A=(D_X A+KA)/X^u and L_R=(D_X r-Kr)/X^u have exact degrees q_A,q_R, and constants alpha b/3, alpha(v-4u)/3 respectively. All parameters used as degrees are integers. The multiplier 2v-j at j<u can vanish only for c=1, j=u-1, accounting for epsilon. Also 2v=t+u and 5h=2v-k lie in (t+1,2t); they are units in F_p since p=ct+1.

In reciprocal variable x let delta=x d/dx and write f,g,E,S,R1,P,C1,N_A,N_R for the normalized reciprocals of B,J0,E0,A,r,Q,K,L_A,L_R. This means reverse at the exact original degree and divide by the leading coefficient; all constant coefficients equal 1, though degrees can drop. In particular f,g,S,R1,N_A have exact degrees k,k,a,rho,q_A, while deg N_R<=q_R, deg E<=w+epsilon, deg C1<e. In the high branch k>=e, u>=h and 3u<t by b>u, hence -t<v-4u<0 and deg N_R=q_R exactly. With gamma=1/K_* and nonzero theta,zeta the pinned exact reversals are

    g=f+delta f/(5h),
    f C1=E+(gamma/2)x^e(k f-delta f),
    C1=P+delta P/(4h)-(gamma/3)(v-2u)x^e,
    N_A=C1 S+gamma x^e(aS-delta S),
    N_R=C1 R1-gamma x^e(rho R1-delta R1),
    Sg=C1 R1-(gamma/3)x^e((v+2rho)R1-2delta R1),
    S^2-R1=theta x^h S R1+zeta x^(t-2h),    (1)
    P=R1^2=S^4 mod x^h.

For example, the penultimate equality follows by reversing the original rA+1 identity about t-2h, using alpha A_*^2=beta r_*, theta=r_* A_*/(alpha A_*^2), zeta=1/(alpha A_*^2). The last congruence follows by reversing the square truncation at 2rho; its discarded B term starts at 2rho-k=h. The leading normalization in Sg follows from a+k=e+rho and A_*J0_*/2=3K_*r_*.

For any positive integer j used below, denote the operator 1+delta/(j h) by D_j. At 0<=i<e, 5h+i and 6h+i are in (t+1,2t), and 9h+i=2t-w+i lies in (t+1,3t). Thus 5/6 diagonal operators are invertible through this precision. The only possible zeros of the 9-diagonal multiplier occur at i=w+2 (c=1) and i=w+1 (c=2): if j0(ct+1) is in that interval, c*j0=2. Consequently the following follow from (1), the chain rule, and the unit constant terms:

    f=S^5, g=N_A=D_5 S^5, N_R=D_6 S^6,
    E=gP=D_9 S^9 mod x^e,
    T=S^9 mod x^e is a polynomial, deg T=d9<=w+r9<=w+2.

The last line defines the actual polynomial truncation; E=D_9 T exactly by degrees. All arithmetic ranges stated here and used below follow from the three inequalities for w,e above; see BiroMixedPowers49.lean.

Subtract S N_A from Sg in (1). Divide by the unit S and by x^e. Keeping the theta term and noting t-2h-e=2h gives the universal higher precision identity

    G+theta x^J' N_R = -(gamma/3)[M S-7 delta S] mod x^h,  (2)
    G=(g-N_A)/x^e, M=5h+3e.

Indeed R1=S^2 mod x^h in the derivative terms, 3a+v+2rho=M, and C1 R1=N_R mod x^e in the term of order J'. The latter substitution is valid since e+J'=h. Since t+1<M<2t, G has nonzero constant -gamma M/3. Therefore either k>=e (high branch) or q_A>=e>k (low branch). For 0<=i<sigma, t+1<M-7i<2t, and 14sigma<=t. So if deg G<sigma there is a polynomial H, of constant 1 and exact degree deg G, with

    G=-(gamma/3)(M H-7 delta H), S=H mod x^sigma.

We will use two elementary characteristic facts. A power of a series of constant 1 is injective modulo any x^j when its exponent is prime to p, by comparing the first unequal coefficient. Such roots also exist uniquely in the formal series ring by the triangular coefficient recursion. For unit polynomials A1,B1, an identity n B1 delta A1-m A1 delta B1=0 gives at each (nonzero) root n mult(A1)=m mult(B1) modulo p; it lifts to integers whenever both products are <p. This follows by taking the simple-pole coefficient in their logarithmic derivatives. Integer multiplicity equalities with coprime exponents yield common polynomial powers, normalized to constant 1. The root polynomials can be obtained by Bezout combination of the given powers as rational functions over F_p, so descent causes no issue.

## 2. High branch, including characteristic wraparound

Write k=e+j, j>=0. Here

    2q_A=e+w-3j, 2q_R=e+w-j, q_R=q_A+j,
    deg G=j, q_A,q_R<e.

Inverting D_5,D_6 gives unit polynomials T5,T6 of exact degrees q_A,q_R and congruent to S^5,S^6 modulo x^e.

Suppose first q_A+d9<e. Then Wronskian 9T delta T5-5T5 delta T vanishes identically, by its degree and the congruence modulo x^e. In the wider band considered here 9q_A need not be <p. But 5d9<p, 9q_A<2p, 6q_A<p, 5q_R<p. Thus each local integer difference 9 mult(T5)-5 mult(T) is either 0 or p. Their sum 9q_A-5d9 is also either 0 or p. If the sum is 0, every difference vanishes and T5=H^5,T=H^9 for a unit polynomial H. Injectivity gives S=H modulo x^e and hence T6=H^6 exactly (both degrees <e). The three degrees force j=deg H, 13j=e+w, 9j=d9<=w+2, hence 9e<=4w+26, impossible.

If the sum is p, then

    5(q_R+d9)=5q_R+9q_A-p
        <= -2e+11w-16j-1 <5e.

Therefore 9T delta T6-6T6 delta T also vanishes identically. Eliminating the log derivative of T gives 6 delta T5/T5=5 delta T6/T6; the products 6q_A,5q_R<p ensure integer local equalities and T5=H^5,T6=H^6. The first Wronskian now gives 9 delta H/H=delta T/T. Here 9deg H=(9/5)q_A<p and d9<p, so again integer multiplicities give T=H^9. This contradicts the sum being p. Both wraparound cases are thereby accounted for.

We may now assume q_A+d9>=e, implying 3j<=3w-e+4. Multiply (2) by T5 and reduce modulo x^e:

    V11=G T5+(gamma/3)[M T6-(7/6)delta T6]
       =-theta x^J' D_11 S^11 mod x^e.

The left polynomial has degree <=q_R. Its coefficient at J' is -theta, all lower coefficients zero. Put ell=q_R-J'=(3w-e-j)/2>=0. At 0<=i<w, 2t+2<11h+i<3t, so every multiplier is a unit. Dividing by -theta x^J' and inverting gives a polynomial T11=S^11 mod x^w of degree d11<=ell. The bounds

    j+ell<sigma, ell<w, 11j<p

follow from 3j<=3w-e+4 and 5e>9w+100. Invert G as in section 1 to obtain H of degree j. Now 11T11 delta H-H delta T11 vanishes by its degree and the congruence modulo x^sigma. The leading coefficients give 11j=d11 as integers since both <p. The congruence therefore gives T11=H^11 exactly, and S=H modulo x^w by injectivity. In particular 23j<=3w-e.

If e<2w, then J'<w. The correction theta x^J' N_R in (2) has nonzero coefficient at J', whereas G and H satisfy the exact linear identity. Contradiction.

If e>=2w, use A9's high-tail cancellation. Since 9j<w, write

    S=H+x^w Z, T=H^9+x^w K, T5=H^5+x^w F5.

Here Z is a formal series and K,F5 are polynomials (possibly zero), deg K<=2. Expanding powers to precision 2w<=e gives 9H^4 F5=5K mod x^w. The left has degree <=4j+q_A-w<w if F5 is nonzero; the inequality follows from 23j<=3w-e and e<3w. Hence the equality is exact. If F5=0 then T5=H^5 and S=H modulo x^e, whence T6=H^6, T=H^9 and the impossible degree relation already obtained. If F5!=0 then 4j<=2, so j=0 and q_A=deg T5<=w+2. But q_A=(e+w)/2>w+2. This excludes the high branch.

## 3. Low branch: extraction of the fourteenth power

Now k<e, q_A>=e, and q=q_A-e=(2e+w-3k)/2 is the exact degree of G. In particular 3k<=2e+w. The original identity (Critic (9), A9 section 3) is valid since 2(b-2m)=4e+w-5k+4epsilon>0:

    3J0 Q-11alpha X^epsilon J0+16alpha t X^epsilon B
          +3B E0=X^m W,

where deg W=w+2epsilon, W_*=3J0_*Q_*. To recall its derivation, let H0=(2B D_X r-(D_X B)r)/X^m. Substitute the square truncation to get H0 r=(J0-(t+epsilon)B)Q+B D_X Q. Also ABJ0=-rJ0-X^m(3E0r+2H0). Multiply the latter by r, add BJ0, divide by X^m, and use the exact product identity for rA+1; reduce modulo X^m using BA^2=1,r^2=B there, b-m>m and u=m+epsilon. Eliminating B D_X Q via the differential identity gives the displayed divisibility. The leading term on its left is 3J0_*Q_*, since k+n>k+w+epsilon.

Reverse at degree k+n and divide by 3J0_*Q_*. If U1 is the normalized reciprocal of W, this gives

    U1=gP+c0 x^J' f E mod x^e,
    c0=B_*E0_*/(J0_*Q_*)!=0.

Since gP=E modulo x^e and J'<e, the polynomial (U1-E)/(c0 x^J') has constant 1 and degree <=2w-e+2epsilon. (If this upper degree is negative we already have a contradiction.) Dividing the congruence by x^J' gives f E=D_14 S^14 modulo x^w. The multipliers 14h+i=3t+e-2w+i for 0<=i<w lie in (2t+2,4t), so a multiple of p there must have c*j0=3. The possible resonance indices are 2w-e+3 for c=1 and 2w-e+1 for c=3. The constant multiplier 14h is nonzero since p>14 and 0<h<p. We obtain the polynomial truncation U=S^14 mod x^w with

    deg U=d14<=D=2w-e+3, 1<=D<w,
    f=S^5 mod x^e, T=S^9 mod x^e.

## 4. Low branch: first exclude short G

If q+D<sigma, invert G to a polynomial H of degree q, S=H mod x^sigma. Then 14U delta H-H delta U is zero by degree. Since 14q<14sigma<=t<p and d14<p, the leading equation gives 14q=d14 as integers. Thus H^14=U exactly by their congruence and degree, and S=H mod x^w. If e<2w, the nonzero theta correction at J' contradicts (2). If e>=2w, D<=3 implies q=0,H=1. Now f=1+x^w F,T=1+x^w K with deg K<=2. Since k<= (2e+w)/3<2w, expansion modulo x^(2w) gives 9F=5K exactly, so k<=w+2. But q=0 implies 3k=2e+w>=5w, impossible.

Thus throughout the remaining branch sigma<=q+D. Substituting 2q=2e+w-3k gives 3k<=5w+6-2sigma.

## 5. New logarithmic-derivative precision lift

Let H denote the unique unit formal series with H^14=U, so S=H mod x^w. It is not assumed to be a polynomial. Define

    A1=x^(-w)(14U delta f-5f delta U),
    B1=x^(-w)(14U delta T-9T delta U).

These are polynomials by the common power congruences. They have upper degrees k+D-w and d9+D-w respectively. The exact three-Wronskian cancellation (also used independently by A9)

    9T A1-5f B1=14U x^(-w)(9T delta f-5f delta T)

and f,T=S^5,S^9 mod x^e give 9H^4 A1=5B1 mod x^sigma (divide by the unit f and use sigma<=J',w).

The crucial stronger degree inequalities are

    k+D-w<sigma, d9+D-w<sigma,
    k+d9+3D-2w<sigma.                        (3)

For e<=2w, the last follows from k<=(7w+6-2e)/3, d9<=w+2, D=2w-e+3: its left is <=(22w-11e+39)/3<e-w. For e>=2w, k<=w+2,D<=3 gives an upper bound 13<w. The individual bounds in (3) follow already from 3k<=2e+w. These are precisely the smaller degree conditions which replace the much larger degree of a seventh power in the previous proof.

If either A1 or B1 is zero, both are zero by their individual degree bounds and the congruence. Their exact equations imply delta(fT/U)=0. A unit series with zero Euler derivative is constant modulo x^p, so fT=U mod x^p, hence exactly because k+d9<p and deg U<p. Therefore k<=d14<=D. Since 14D<p and 5D<p, the first exact Wronskian gives integer local multiplicity equalities 14 mult(f)=5 mult(U). It follows that U=H0^14 for a unit polynomial H0, and H=H0 by uniqueness.

Otherwise both are nonzero. Their orders at zero coincide, say v0, by the congruence and individual degree bounds. Let A0=A1/x^v0 and B0=B1/x^v0, units (not necessarily normalized). The congruence H^4 A0/B0=5/9 mod x^(sigma-v0) implies its logarithmic derivative vanishes to that precision. Since H^14=U, the polynomial

    4 A0 B0 delta U +14 U(B0 delta A0-A0 delta B0)

is divisible by x^(sigma-v0). Its degree is at most deg A1+deg B1+d14-2v0 < sigma-v0 by (3). Thus it is identically zero. This yields the exact differential identity delta(H^4 A0/B0)=0 in the series ring, not merely a finite precision equality. Its constant is 5/9, so H^4 A0/B0=5/9 mod x^p. Raise to the seventh power and clear denominators, obtaining

    (9 A0)^7 U^2=(5 B0)^7 mod x^p.

Both polynomial degrees are <p: it is enough that 7(k+D-w)+2D<p and 7(d9+D-w)<p, which follow from 3k<=2e+w, d9<=w+2 and the assumed band. Hence the equality is exact. Integer root valuations and coprimality of 2 and 7 imply U=V^7 for a unit polynomial V, and formal uniqueness gives H^2=V. Also H^4 A0/B0=5/9 exactly, since its seventh power is exactly (5/9)^7 and it has that constant term. Thus 9H^4 A1=5B1 exactly.

To strengthen the square-root structure to a polynomial root, set

    W0=(9H^4 f-5T)/4,

a polynomial of constant 1 since H^4=V^2. The exact equality of residuals gives 14U delta W0-9W0 delta U=0: apply delta-(9/14)delta U/U to 9H^4 f-5T, and use delta H/H=delta U/(14U). Since U=V^7, this simplifies to

    2V delta W0-9W0 delta V=0.

The integer products 2deg W0 and 9deg V are <p (use 2deg W0<=2 max(k+2D,d9), 9deg V<=9D). Consequently 2 mult(W0)=9 mult(V) at every root, so V is the square of a unit polynomial. By uniqueness H itself is a polynomial. This concludes the lift in both cases; in particular 14deg H=d14<=D.

## 6. Exact low-branch tail and primitivity contradiction

Now write S=H+x^w Z, T=H^9+x^w K, f=H^5+x^w F. Because deg H^9,deg H^5<w, K,F are polynomials (possibly zero), deg K<=2. Expanding the fifth and ninth powers to precision min(e,2w)=w+sigma yields

    9H^4 F=5K mod x^sigma.

If F!=0 the left degree is at most 4deg H+k-w<sigma by 14deg H<=D and 3k<=2e+w; also 2<sigma. Thus the equality is exact.

If K=0, then F=0, f=H^5 and T=H^9. Substitute into the exact f C1 identity and divide by f:

    C1=D_4 H^4+(gamma/2)x^e(k-5 delta H/H).

If H is nonconstant, its logarithmic derivative has a genuine simple pole at a nonzero root (multiplicity <p). The right side cannot be polynomial since gamma!=0, a contradiction. Thus H=1,k=0. In original variable B=1, m=e-w-epsilon, rho=e-w/2, and r^2=1 mod X^m implies r=1+X^m V0, deg V0=w/2+epsilon<m. Then Q=2V0+X^m V0^2 and K=0 mod X^m. For epsilon=0, compare coefficients of D_X Q-tQ at indices 1 through deg V0: their multipliers 2(i-t) are nonzero and the RHS is zero there, so V0 is constant and w=0. For epsilon=1, t+1=p, compare coefficients of D_X Q at indices 2 through deg V0, so deg V0<=1 and again w=0. This contradicts w>90.

If K!=0, then 4deg H+deg F=deg K<=2, hence H=1 and F!=0. Put l=deg F<=2, k=w+l. We have

    f=1+x^w F, T=1+(9/5)x^w F,
    E=D_9 T=f+x^w C2, C2=(4h+w+delta)F/(5h).

Because C1 has degree <e and f C1=E mod x^e, if e<2w then C1=1+x^w C2. Comparing the x^e coefficient in the exact identity f C1-E=(gamma/2)x^e(k f-delta f) gives 0=gamma k/2, impossible since 0<k<p.

Hence e=2w+s, s in {0,1,2}. Expanding E/f modulo x^e gives the exact polynomial C1=1+x^w C2-x^(2w)D0, where D0=F C2 mod x^s (D0=0 for s=0). Substitution into the exact identity and division by x^(2w) yields

    F C2-D0-x^w F D0=(gamma/2)x^s[k+x^w(lF-delta F)].

All low terms have degrees <=4, whereas w>90. Equating the low terms gives F C2-D0=gamma k x^s/2. Here deg C2=l because 0<4h+w+l<t<p. Since deg D0<s if nonzero, we get 2l=s. Thus s=1 is impossible. If s=2, l=1,k=w+1, contradicting integrality of b=(8e-3w-k)/2=(12w+15)/2.

Only s=0,l=0,k=w remains. Then e=2w,h=3w,t=14w,u=2w,b=6w,v=8w,a=3w,rho=2w,n=2w+epsilon. The exact C1 expression is in F_p[x^w]. From C1=P+delta P/(4h)-(gamma/3)(v-2u)x^e, its diagonal multipliers 4h+i=12w+i are nonzero for 0<=i<=2w (the only possible further zero at i=2w+1 is irrelevant). Thus P modulo x^(2w+1) is in F_p[x^w]. From P=R1^2 mod x^h and h=3w>2w, the unique unit square root to precision 2w+1 lies in F_p[[x^w]], and deg R1=2w implies R1 itself lies there. From R1=S^2 mod x^h, the same argument shows all coefficients of S below 3w have indices divisible by w; its exact degree a=3w is also divisible by w. Reversing S to A preserves the property. The original monic F0=X^(6w)+A/beta belongs to F_p[X^w]. Its root set is stabilized by the order-w subgroup, since w divides t and w>1. This contradicts primitivity.

Every branch has been excluded, proving the theorem.

## 7. Asymptotic conversion and verification scope

The identity 61d-48t=9w-5e gives the claimed finite correction. The stabilizer quotient preserves the reduced degree ratio. For each fixed primitive t, only finitely many prime fields can realize a ratio strictly between 3/4 and 4/5: the first nonzero moment h satisfies 4<t/h<5, and the cyclotomic norm argument of A9/Critic applies (a lower moment in the same cyclotomic class vanishes, while h does not). Thus t tends to infinity along any growing-prime sequence in the band. The verified exact infimum rules out ratios below 7/9 in this range. The finite correction vanishes, giving the asserted lower bound for L.

[BiroMixedPowers49.lean](BiroMixedPowers49.lean), blob 1f3f7756cd0b7bbbdffa4e52f7fe60e0c3456bb8, was locally kernel-checked with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true. All 17 integer degree, characteristic-range, precision, parity and conversion declarations have only standard axioms (propext, Classical.choice, Quot.sound or subsets). This does not constitute a full Lean formalization of the field polynomial argument. The precise asymptotic value remains open. No new original-problem count is claimed.
