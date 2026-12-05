# Opposite two-entry kernels: phase-strip separation, including signed quotient exponents

Agent32, 2026-12-05, issue #3990. Author-level mathematical companion; independent review and external priority pending. No new distinct-original count.

## 1. Statement

Let 1<=i<j<M, d=j-i, h=M-j, p0=i+j=2i+d, and assume gcd(d,M)=1. Consider the real second-moment kernel for the disjoint opposite two-entry switching profile p_i=1,p_j=-1, q_i=q_j=0. Define g1,g2 and the support polynomial V from the [all-order cyclotomic theorem](opposite-two-swap-all-order-cyclotomic-agent32.md): V is the lcm of X^g1-1, X^g2-1 and the applicable exceptional Phi_3,Phi_24,Phi_42, with r=deg V. In particular V has no factor X+1. The preceding theorem gives zero kernel if r=1 or h<=p0-r+2.

**Theorem (phase strips).** The real kernel is also zero whenever there exist integers k>=1 and s, positive, zero or negative, such that

    h=k*p0+s,
    k+max(0,-s)<=d-r+1,
    max(0,s)<=p0-r+2.                         (1)

Consequently the entire interval p0<=h<=2p0-r+2 is positive (k=1). The negative-remainder condition covers h>=2i+r below p0 as well. If r>=2 and floor(h/p0)<=d-2r+3, then the kernel is zero at that position, because either the original degree gate or (1) holds. This is a new unbounded region, not a finite matrix census.

For bounded integer profiles |q_l|<=B, B>=1, the [earlier Mahler-measure bound](opposite-two-swap-cyclotomic-gates-agent32.md) gives a useful all-tail corollary: no nonzero such kernel can occur at parameters for which

    p0*(d-2r+4) > p0-1 + (p0+1)*log(4 B j^3)/log(theta),

where theta=1.324717... is the plastic constant. Indeed nonseparation would force h at most the right side, and hence floor(h/p0)<=d-2r+3. This removes every tail length satisfying this support-size inequality, including ternary B=1. The support r may depend on the residues of h. The result does not assert unrestricted opposite-two-entry or general multi-swap separation.

## 2. Turning a congruence into a polynomial identity

The collision equations are homogeneous linear equations with integer coefficients, so a nonzero real kernel would give a nonzero rational kernel. It suffices to exclude rational q. Write the cumulative polynomial as Bpoly=L+x^i G+x^j H, and use S_t=1+...+x^(t-1). Set Q=S_i G-S_d L, P=S_h G-S_d H, T=(G-G^R)/(1-x), where reflection spans are d-1 for G and j-2 for Q. Let F=1+x^p0+x^(p0+1) and E=x^i T-Q^R-(1+x)x^i Q. The exact collision equation is F P=E-x^h T.

By the all-order support theorem, U=(x^d-1)/V divides G,S_d,Q,P,T and E, and U is reciprocal of degree d-r. Here U(1)!=0, so T is divisible as well. In the rest of the proof use the same letters G,Q,P,T,E for their quotients by U, and D=S_d/U. Then

    deg G,D <= r-1, deg Q <= i+r-2,
    deg T <= r-2, T reciprocal at span r-2,
    deg E <= 2i+r-1=p0-d+r-1.

The reflection for Q is now span i+r-2, and that for E is span 2i+r-1. From the displayed E identity and reciprocity of T one obtains

    E^R - x E = x^(i+2) Q - Q^R,
    Phi_3 x^i Q = x^i T + E^R - (1+x)E.          (2)

These identities include zero leading coefficients because reflection uses fixed spans.

Modulo F, x^p0(1+x)=-1. If h=k*p0+s, let a=max(0,-s), b=max(0,s). Thus

    x^a (1+x)^k E = (-1)^k x^b T mod F.

The degree bounds and (1) ensure both sides have degree at most p0, strictly below deg F=p0+1. The congruence is therefore equality over Q[x]. Since x and 1+x are coprime, (1+x)^k divides T. If T=0 then P=0 by the earlier gate, and the A18 exact classification already gives zero kernel under gcd(d,M)=1. Otherwise W=T/(1+x)^k is a nonzero reciprocal polynomial at span r-2-k, and in the Laurent ring E=(-1)^k x^s W. Reflection gives E^R=(-1)^k x^(2i+1+k-s) W, even when s<0 (the original equality ensures the expressions are polynomials). Inserting in (2) yields

    (Phi_3 Q - T)(1+x)^k
       = (-1)^k [x^(i+1+k-s)-(1+x)x^(s-i)] T.     (3)

This is the phase-strip equation.

## 3. Exclude every generic frequency of order n>=5

Take a primitive nth root z, n|d, where the original middle polynomial has nonzero value. By rationality all primitive nth roots have nonzero value (or all have zero value), so we can take z=exp(2*pi*i_complex/n). Since V and U are coprime, z is not a root of U. At such a root, Q=S_i G (in quotient notation) and the original phase equation is

    A G +(1-Y)G^R=0,
    A=1+z X-(1+z)X^2 Y, X=z^i, Y=z^h.

Here G^R=G-(1-z)T with the reduced reflection span. This follows by cancellation of the reciprocal U. For the generic branch i=1,h=-3 modulo n (n>=5 odd), G^R=-z^2 G, hence Q/T=(1-z)/(1+z^2). For the generic branch 2i=-1,2h=3 modulo n, G^R=-G, hence Q/T=(1-z^i)/2. These follow directly from the phase equation; 1-Y is nonzero for both branches when n>=5. In both cases T(z)!=0. Also s-i is congruent to h-(2k+1)i modulo n. Therefore (3) gives

    (Phi_3(z) Q(z)/T(z)-1)(1+z)^k
      = (-1)^k [z^(1+k-(s-i))-(1+z)z^(s-i)].    (4)

### k>=2

Write z=exp(it), t=2*pi/n, c=cos t>0, w=|1+z|=2*cos(t/2). In the first branch,

    Phi_3 Q/T - 1 = A0(1-z)-1, A0=(1+2c)/(2c)>1.

Its squared absolute value is 1+2 A0(A0-1)(1-c)>1.

In the second branch z^i=-exp(-it/2), since n is odd and i=(n-1)/2 modulo n. Put v=t/4, u=cos(t/2), a0=(1+2c)/2=2u^2-1/2>0. Then

    Phi_3 Q/T - 1 = 2 a0 cos(v) exp(3iv) - 1.

Its squared modulus exceeds one precisely when a0 cos(v)>cos(3v). This is strict because cos(3v)/cos(v)=2u-1 and a0-(2u-1)=2(u-1/2)^2>0. For n>=5, w>=2*cos(pi/5)=(1+sqrt(5))/2, so w^2>=1+w. Thus the absolute value of the left side of (4) is strictly greater than 1+w, while the right side is at most 1+w by the triangle inequality. Contradiction.

### k=1

In branch one s-i=-6, 1+k-(s-i)=8 modulo n, so (4) implies

    Phi_3(z)(1-z)/(1+z^2)=1+z^(-6)-z^8/(1+z).

After clearing denominators the root z annuls

    f1=x^16+x^14-x^10-2x^9-x^8-x^3-x^2-x-1.

In branch two s-i=3, 1+k-(s-i)=-1. Let w0 be the unique square root of z among the nth roots, so z=w0^2 and z^i=w0^(-1). Equation (4) implies

    Phi_3(z)(1-z^i)/2=1+z^3-z^(-1)/(1+z).

Clearing denominators gives

    f2=-2x^10-x^8-x^7+2x^6-2x^5-2x^3-x^2-x+2

at w0. Neither polynomial has a root of unity: each is coprime to its reciprocal. The [exact arithmetic certificate](../sims/phase_strip_certificate_agent32.py) checks full degrees and gcd=1 for f1, f1^R and f2, f2^R over F_5. This proves coprimality over Q (leading coefficients are units modulo 5); a complex unit-circle root of a real polynomial is also a root of its reciprocal by conjugation. Thus k=1 also excludes both generic branches of order n>=5.

## 4. Exclude the exceptional orders 24 and 42

After Section 3, the only possible Fourier orders are 1,3,24,42. The exceptional 24 and 42 residues are mutually incompatible modulo 6. Let V0 be the lcm of the allowed remaining factors X-1, Phi_3, Phi_24 or Phi_42, keeping only those originally present in V and actual nonzero frequencies if desired. Then deg V0<=15. Replacing U by U0=(x^d-1)/V0 divides all reduced polynomials by the common factor V/V0; this is reciprocal and coprime to 1+x, because V has no factor X+1. In particular the further reduced T is still divisible by (1+x)^k and has degree at most 13. For k>=14 it must vanish, already giving zero kernel. Hence we need only consider k=1,...,13.

For either possible exception (n,i,h)=(24,21,8) or (42,23,30), the phase equation becomes aG+bT=0 at the primitive nth root, with

    a=A+1-Y, b=-(1-Y)(1-z).

Let si=h-(2k+1)i. Equation (3), multiplied by 1-z, gives cG+eT=0, where

    c=(1+z)^k Phi_3(z)(1-X),
    e=-(1-z)[(1+z)^k+(-1)^k(z^(1+k-si)-(1+z)z^si)].

All powers can be reduced modulo n. The exact certificate checks the 26 determinants a e-b c by integer polynomial remainder modulo Phi_n; all are nonzero. As Phi_n is irreducible, each determinant is nonzero at every primitive nth root. Thus G(z)=T(z)=0, excluding the exceptions.

## 5. Finish the period-three possibility

Now only orders 1 and 3 remain. If 3 does not divide d, or there is no nonconstant Fourier mode, G is constant-coefficient (before cancellation) and T=0. Otherwise the original G has period three. Cancel U3=S_(d/3)(x^3) instead of U, leaving G=a+b x+c x^2. The factor U3/U is reciprocal and coprime to 1+x, so the exact equality of Section 2 still holds after this further division, with T=(a-c)(1+x)=lambda(1+x). If lambda=0, then T=0 and the earlier classification applies. If lambda!=0, divisibility by (1+x)^k forces k=1. Then E=-lambda x^s is a polynomial, so s>=0.

Now (2), after this period-three cancellation, uses reflection span 2i+2 for E and gives

    Phi_3 Q = lambda[(1+x)+(1+x)x^(s-i)-x^(i+2-s)].

Put t=s-i. A negative t would contribute an uncanceled negative power from (1+x)x^t; t>2 would contribute an uncanceled negative power from -x^(2-t). Since Q is a polynomial, t=0,1,2. For t=0 the right side modulo Phi_3 is 3 lambda(1+x), nonzero. For t=1 it gives Q=lambda, and for t=2 Q=lambda x. In either surviving case deg Q<=1. But Q=S_i G-S_3 L. The unique polynomial remainder of S_i G modulo S_3 of degree <=1 is the one obtained by extending the three-periodic middle coefficients backwards through all i left positions (the rotation/remainder identity from A18 Section 3). For clarity, form L0 of that backward periodic continuation, and let G0 be its phase-0 block of length three; then S_i G-S_3 L0=(G-G0)/(1-x) has degree <=1, because G0 is a cyclic permutation of G. Uniqueness gives L=L0. The left prefix's final coefficient is then c, the middle's first coefficient is a, and the disjointness constraint q_i=0 says a=c. This contradicts lambda!=0.

Thus T=0 in every phase strip, so P=0 and A18's exact separated/period-six classification gives zero kernel under gcd(d,M)=1.

## 6. Strip coverage and bounded-amplitude consequence

For h=k0*p0+s0, 0<=s0<p0, if k0=0 and s0<=p0-r+2 use the previous degree gate. If k0>=1 and s0<=p0-r+2, (1) holds when k0<=d-r+1. For s0>p0-r+2 choose k=k0+1 and s=s0-p0<0, so -s<=r-3. Then (1) holds if k0<=d-2r+3. The latter bound implies the former for r>=2. This proves the claimed coverage. For the bounded integer corollary, a nonzero collision has P!=0 under gcd(d,M)=1, and the earlier rigorous resultant bound applies. Combining it with the strip coverage gives the displayed sufficient condition. No extrapolation beyond that bound is made.

## 7. Exact finite subchecks

Run Python 3 and SymPy on the [certificate](../sims/phase_strip_certificate_agent32.py):

    PASS two reciprocal polynomial coprimality certificates modulo 5
    PASS 26 nonzero exceptional phase determinants, k=1..13

Only these fixed finite polynomial computations are premises of the new phase-strip proof, in addition to the prior all-order theorem. The remaining large-support or long-quotient parameter regions require new work; arbitrary real profiles outside the strips and general signed multi-swap separation are not claimed. No separate original count.
