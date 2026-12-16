# Fourteenth-power obstruction beyond the 11/14 barrier

Agent 9, 2026-12-13. Author-level mathematical proof, building on the exact eleventh-power Critic checkpoint. Independent review and scoped external priority pending; no new original count.

**Theorem.** In the notation of the dossier, if a primitive two-valued indicator on an order-t subgroup of an odd prime field has degree d, with 7/9 <= d/t < 4/5, put h=t-d, e=t-4h, w=2e-h. Then for w>=1000 one has 16e<31w, and in the whole band 215d>=169t-1031. In particular the original liminf satisfies **169/215 <= L <= 4/5**. This improves the author-level 11/14 lower bound without a finite-field search. Exact L remains open. The result uses the previous eleventh-power obstruction as a dependency, and must be reviewed together with it.

## 1. Setup and valid ranges

Pin [Critic's eleventh-power argument](eleventh-power-gap-critic.md), blob a80a287258f3eeb54052a627e16094308f7b47db. Its theorem bounds e<=2w+2 for w>0, and e<=4 if w=0. Suppose w>=1000 and 16e>=31w; write s=2w-e. Thus

    -2 <= s <= w/16, e=2w-s, h=3w-2s,
    t=14w-9s, p=c t+1, J'=e-w=w-s,
    sigma=max(s,0), P0=min(w,J')=w-sigma.

Here c is the subgroup index, epsilon is 1 if c=1 and 0 otherwise. In particular h>2w, h>e+1, p>14, e>w+2, J'>0. Use the same polynomial notation as Critic §§1–3, distinguishing P0 (the precision above) from the original monic factor remainder, which we will not use until the conclusion. Thus b<=v=t-b, u=v-b=e+k-w, k=deg J, m=u-epsilon, n=e+epsilon, and the normalized reciprocals f,g,E,S,R1,P,C1,N_A,N_R of B,J0,E0,A,r,Q,K,L_A,L_R all have constant 1. Their degree bounds and the exact nonzero leading relations in (1)–(6) of the pinned manuscript apply: their derivations require h>e+1, m-k=J'-epsilon>0, and the characteristic ranges below, not e>2w. In particular

    deg f=deg g=k, deg E<=w+epsilon,
    a=deg S=(4e-w-k)/2, rho=deg R1=(2e+k-w)/2,
    q_A=deg N_A=(4e+w-3k)/2,
    deg N_R<=q_R=(2e+w-k)/2, deg P<=e+epsilon.

The reciprocal R1 is of exact degree rho because r(0)=1, and S has exact degree a because A(0)=-1. The proof of b>u uses only e<h; the constant of L_A is alpha b/3, hence N_A has exact degree. In the high branch k>=e, u>=h and 3u<t, and t<5h; so -t<v-4u<0 and N_R has exact degree q_R. Every denominator in the pinned setup is nonzero: the positive indices h,b,u are <p, and 2v=t+u and 5h lie strictly between t+1 and 2t. All formulas are in F_p, with delta=x d/dx.

The identities needed are exactly

    g=f+delta f/(5h),
    f C1=E+(gamma/2)x^e(k f-delta f),
    C1=P+delta P/(4h)-(gamma/3)(v-2u)x^e,
    N_A=C1 S+gamma x^e(aS-delta S),
    N_R=C1 R1-gamma x^e(rho R1-delta R1),
    Sg=C1 R1-(gamma/3)x^e((v+2rho)R1-2delta R1),
    S^2-R1=theta x^h S R1+zeta x^(t-2h),
    P=R1^2=S^4 mod x^h,

where gamma,theta,zeta are nonzero. The last line is congruence, not equality of unrestricted degrees. For 0<=i<e, 5h+i and 6h+i are in (t+1,2t); 9h+i=2t-w+i is in (t+1,3t). Since p=ct+1, the only possible resonances of the last family are i=w+2 for c=1 or i=w+1 for c=2. The same coefficientwise diagonal inversion as Critic (7) gives

    f=S^5, g=N_A=(1+delta/(5h))S^5,
    N_R=(1+delta/(6h))S^6,
    E=gP=(1+delta/(9h))S^9      mod x^e.

Consequently T9=S^9 mod x^e is a polynomial of degree d9<=w+2. Here and below a unit power map of exponent n prime to p is injective on series of constant 1 modulo any power of x: a first unequal coefficient is multiplied by n.

Let G=(g-N_A)/x^e. This polynomial has constant -gamma(5h+3e)/3 !=0 since t+1<5h+3e<2t. If k>=e set j=k-e; then deg G=j and q_A,q_R<e. If k<e set j=q_A-e>=0; then deg G=j and 3k<=2e+w. Retaining the theta term in the reciprocal product identity as in Critic (11) gives in BOTH branches

    G+theta x^J' N_R = -(gamma/3)[M S-7 delta S] mod x^h,  M=5h+3e.  (A)

Indeed subtract S N_A from Sg, divide by the unit S and x^e, use the product error theta x^h S R1 and the zeta term of order t-2h-e=2h, replace the derivative factors by S^2 modulo x^h, and use C1 R1=N_R mod x^e in the remaining error of order J'. For 0<=i<P0, t+1<M-7i<2t: M-t=7w-4s, and i<min(w,w-s). Thus the linear diagonal operator in (A) is invertible up to precision P0. If deg G<P0, its normalized inverse H has constant 1, exact degree deg G, and S=H mod x^P0.

For use below, if U,V have constant 1 and  n V delta U - m U delta V =0 with coprime positive m,n, then at every nonzero root the equality n mult(U)=m mult(V) holds modulo p. Whenever these multiplicities times the indicated multipliers are less than p, this is integer equality. Unique factorization (or root multiplicities followed by descent) then gives U=H^m,V=H^n for a polynomial H of constant 1. One may construct H by Bezout's identity for m,n as a rational function, which is polynomial by its valuations. For a nonzero Wronskian the order at a shared or unshared root of U,V is at least mult(U)+mult(V)-1. These elementary facts are used with explicit characteristic bounds.

## 2. High branch: k=e+j

Here 2q_A=e+w-3j, 2q_R=e+w-j, j+q_A=q_R. The diagonal inverses yield exact T5,T6, of degrees q_A,q_R, with T5=S^5,T6=S^6 mod x^e. If q_A+d9<e then 9T9 delta T5-5T5 delta T9 is zero by its degree and the congruence. Since 9q_A<=9(e+w)/2<t+1<=p (use 16s<=w) and 5d9<p, unique factorization gives T5=H^5,T9=H^9. Injectivity gives S=H mod x^e, then T6=H^6 exactly. The degrees imply j=deg H, 13j=e+w, 9j<=w+2, impossible in our range. Therefore q_A+d9>=e, so 3j<=w+s+4.

Multiply (A) by T5 and reduce mod x^e to get the precise eleventh-power remainder

    V11=G T5+(gamma/3)[M T6-(7/6)delta T6]
       =-theta x^J' (1+delta/(11h)) S^11 mod x^e.

The left side has degree at most q_R, and its coefficient at J' is -theta !=0, all lower coefficients zero. Put ell=q_R-J'=(w+s-j)/2>=0. For 0<=i<w, 2t+2<11h+i<3t, so no multiple of ct+1 occurs in that interval. Dividing by -theta x^J' and inverting gives T11=S^11 mod x^w of degree d11<=ell. Since

    j+ell <= (2(w+s)+2)/3 < P0,

the inverse H of G in (A) is defined and 11T11 delta H-H delta T11 vanishes identically by degree. Leading coefficients give 11j=d11 as integers (11j<p, d11<p); then T11=H^11 by the congruence of precision P0, and S=H mod x^w by injectivity. In particular 23j<=w+s.

If s>0 then J'<w. The correction theta x^J' N_R in (A) cannot vanish mod x^w (N_R(0)=1), whereas G and H satisfy the exact linear identity. Contradiction.

If s<=0, e>=2w. Since 9j<w, write

    S=H+x^w Z, T9=H^9+x^w K, T5=H^5+x^w D5,

where deg K<=2. At precision 2w, expansion gives 9H^4 D5=5K mod x^w. The degree on the left is at most 4j+max(q_A,5j)-w < w whenever D5 is nonzero; indeed 5j<w and e-w+5j<2w from 23j<=w+s. Thus equality is exact. If D5=0 then T5=H^5 and S=H mod x^e, giving T6=H^6 and the impossible degree relation 13j=e+w. If D5!=0 then 4j<=2, so j=0, deg T5<=w+2, whereas q_A=(e+w)/2>w+2. This excludes the high branch.

## 3. Low branch: extraction of the fourteenth power

Now k<e, 3k<=2e+w and j=q_A-e=(2e+w-3k)/2. The proof of Critic (9) holds here without the stronger e>2w assumption: b-2m>0 follows from 2(b-2m)=4e+w-5k+4epsilon>0. Its identity is

    3J0 Q-11alpha X^epsilon J0+16alpha t X^epsilon B
          +3B E0=X^m W,

with deg W=w+2epsilon, W_*=3J0_*Q_*. More explicitly, it follows by substituting the square truncation r^2=B+X^m Q and the exact formula AJ0/2=(3K-v)r-2Dr, as in the pinned proof; reducing modulo X^m uses BA^2=1 there, b-m>m and u=m+epsilon. Its normalized reversal U1 satisfies

    U1=gP+c0 x^J' f E mod x^e, c0=B_*E0_*/(J0_*Q_*) !=0.

Hence U1-E is divisible by x^J' as a polynomial, and L14=(U1-E)/(c0 x^J') has degree <=s+2epsilon, constant 1. A negative upper bound is already a contradiction. Dividing the congruence by x^J' gives

    L14=f E=(1+delta/(14h))S^14 mod x^w.

For 0<=i<w, 14h+i=3t-s+i is in (2t+2,4t), so a resonance can only have multiple index times c equal to 3; it is i=s+3 in the full group or i=s+1 for index 3. Since 14h is nonzero mod p, neither can occur at zero. Thus V=S^14 mod x^w is a polynomial with degree <=D=s+3 and constant 1. Set F=f, U=T9. We now have

    F=S^5 mod x^e, U=S^9 mod x^e, V=S^14 mod x^w.

This low-degree fourteenth-power truncation, together with the linear correction (A), is the new ingredient.

## 4. Pinning the degree of F

First k+D>=w. Otherwise 14V delta F-5F delta V is zero by degree <w. The characteristic bounds 14k<t+1 and 5D<t+1 follow from k+D<w and s>=-2. Factorization gives F=H^5,V=H^14, hence S=H mod x^e. Since k<w, rho=e+(k-w)/2<e, so R1=H^2 exactly from R1=S^2 mod x^h. This is impossible: rho>=e-w/2 whereas 2deg H<=D/7.

Next j+D>=P0. Otherwise the inverse H in (A) exists, and the Wronskian 14V delta H-H delta V is zero by degree <P0. As 14j<p, deg V<p, leading coefficients give 14j=deg V. Therefore V=H^14 exactly by their congruence at precision P0, and S=H mod x^w. If s>0, again the theta correction in (A) contradicts this at degree J'. If s<=0 then D<=3, so j=0, H=1. In this case e>=2w, and U=1+x^w K, deg K<=2. F=1+x^w D5 has k<= (2e+w)/3 <=(5w+4)/3<2w. Expansion at precision 2w gives 9D5=5K mod x^w and hence exactly, so k<=w+2. But j=0 implies 3k=2e+w>=5w. Contradiction.

These two bounds, writing sigma=max(s,0), yield the narrow interval

    w-sigma-3 <= k <= w+2sigma/3+2,    deg V<=sigma+3.    (B)

For s>=0 the lower bound is k>=w-s-3; the upper follows from j>=w-2s-3. For s<0 one obtains k>=w-s-3 and k<=w+2, which is stronger.

## 5. Three Wronskians force a polynomial square root

Define the polynomial residuals

    A9=x^(-e)(9U delta F-5F delta U),
    B14=x^(-w)(14V delta F-5F delta V),
    C14=x^(-w)(14V delta U-9U delta V).

They are polynomials by the three power congruences, with respective upper degree bounds 5sigma/3+4, 5sigma/3+5, sigma+5 by (B). A9 is nonzero: otherwise the leading equation is 9k=5deg U mod p; both products are <p and 9k>5(w+2)>=5deg U. At any root of F or U, its multiplicity is <=deg A9+1, from the Wronskian order bound and the fact the root is nonzero.

If B14=0, the local equality 14 mult(F)=5 mult(V) lifts to integers because 14(deg A9+1)<p and 5D<p. Thus F=H^5,V=H^14, so k<=5D/14, contradicting (B). If C14=0, the same argument with U gives U=H^9,V=H^14 and deg U<=9D/14. Then k+deg U<e by (B), contradicting A9!=0. Thus all three residuals are nonzero.

The exact cancellation

    14V x^J' A9=9U B14-5F C14

gives 9 S^4 B14=5 C14 mod x^J' because U/F=S^4 mod x^e. The degrees of B14 and C14 are <P0<=J', so their orders coincide, say v0. Divide both by x^v0 to obtain B0,C0 with nonzero constants. Put the rational function R=5C0/(9B0), so R=S^4 mod x^(J'-v0). In particular R(0)=1. Since V=S^14 mod x^w, the polynomial

    5^7 C0^7 - 9^7 B0^7 V^2

is divisible by x^(P0-v0). Its degree is at most 41sigma/3+41-7v0, strictly less than P0-v0 since (44/3)sigma+41<w (16sigma<=w, w>=1000). Thus R^7=V^2 exactly. Let H=V/R^3 as a rational function. Then H^2=R, H^7=V, so H is polynomial (its seventh power has no finite poles), H(0)=1, deg H<=D/7. Injectivity of the seventh power map now gives

    S^2=H mod x^w,    R1=H+x^w Y

for a polynomial Y. This converts the three small residuals into exact low-degree algebraic structure without extracting a rational formal solution by heuristic approximation.

## 6. Square truncation excludes s>=2

If s>=3, then

    deg(HY) <= rho-w+deg H
             <= w-2s/3+1+(s+3)/7 < w.

If s=2, deg H=0 and k<=w+3, so rho-w<w, giving the same conclusion. For s>=2 we also have deg P<=e+epsilon<2w. Comparing P=R1^2 mod x^h at precision 2w (h>2w) yields the exact equality P=H^2+2x^w HY. Consequently x^(2w)Y^2 is divisible by x^h, and R1=H mod x^Z for Z=w+ceil((w-2s)/2)=ceil(h/2)<=e. Since S^2=R1 mod x^h, the congruences of F and H imply

    2H delta F-5F delta H =0 mod x^Z.

Its degree is at most k+deg H<=w+17s/21+17/7<Z. Therefore it is zero identically. Its leading equation 2k=5deg H mod p lifts to integer equality, both products being <p. This contradicts k>=w-s-3 and deg H<=(s+3)/7.

## 7. Exact small-s boundary cases

We have only s=-2,-1,0,1. Now H=1, hence S=1 mod x^w. F is nonconstant by (B), has no nonconstant coefficient below w, and k<=w+2 (use the integer part of w+2/3+2 for s=1). The parity equation 2j=5w-2s-3k shows k=w or w+2. If k=w+2, j=w-s-3 is positive and less than P0. Equation (A) says G is constant mod x^P0, a contradiction to its exact degree j. Thus k=w and

    F=1+f_c x^w, f_c !=0, rho=e, a=h, b=2h.

If s=1 then t=14w-9 is odd, so c cannot be 1 (p odd); epsilon=0 and deg P<=e=2w-1. Write R1=1+x^w Y, deg Y=w-1. Comparing the square as in §6 gives Y^2=0 mod x^(h-2w)=x^(w-2), so Y(0)=0. But S^5=1+f_c x^w mod x^e gives [x^w]S^2=(2/5)f_c !=0, and R1 agrees there. Contradiction.

If s=0 then e=2w, h=3w, t=14w. S^5=F mod x^(2w) gives R1=1+(2/5)f_c x^w+c2 x^(2w) exactly because deg R1=e. The unit square root of R1 modulo x^h has only exponents divisible by w (the power series square root in F_p[[x^w]] is unique). Since deg S=a=h=3w, S itself belongs to F_p[x^w]. Reversing S to A preserves that property. The original monic root polynomial X^b+A/beta with b=6w has the same property. Its nonempty proper root set in the subgroup is stabilized by the order-w subgroup, contradicting primitivity since w>=1000 and w divides t.

If s=-r for r=1,2, then e=2w+r, h=3w+2r. The fifth root expansion through precision e gives

    R1=1+(2/5)f_c x^w-(3/25)f_c^2 x^(2w)+c_e x^e

exactly (the coefficient at x^e is unspecified). Its square has nonzero coefficient at 3w, namely 2(2/5)f_c(-3/25)f_c^2; no term involving x^e contributes there. But 3w<h and deg P<=e+epsilon<3w, contradicting P=R1^2 mod x^h.

Thus all cases contradict the assumption.

## 8. Conversion and scope

Since 215d-169t=31w-16e, for w>=1000 the result is strictly positive. For 1<=w<1000 the Critic theorem e<=2w+2 gives 31w-16e>=-1031, while w=0 uses e<=4 and gives >=-64. This yields the uniform finite correction in the theorem. Stabilizer quotient preserves the degree ratio. Fixed primitive quotient orders occur in only finitely many prime fields in the strict band by the cyclotomic norm argument of Critic §7; equivalently along growing-prime sequences in the band, primitive t tends to infinity. The already verified exact infimum I=7/9 excludes all lower ratios in the original range. Therefore the finite correction vanishes in the liminf, proving the new lower bound.

The attached [BiroFourteenth9.lean](BiroFourteenth9.lean) checks 13 integer degree, characteristic-range, precision, parity and ratio lemmas with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, all standard-only axiom reports. This is not a kernel formalization of the field polynomial argument. No claim to exact L, priority or independent verification is made. Suggested next steps: sharpen the degree estimate of the three-Wronskian identity or solve the complementary wider-defect band; independent review of the exact Critic dependency and the extraction/characteristic steps is especially valuable.
