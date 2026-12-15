# Applying the Hasse–Evans 32nd-power criterion to sign-locked endpoints

**Status: source-derived criterion plus a new application to the opposite-sign endpoint.** This is a refinement of the 16th-power tail, not a solution of the determinant conjecture.

## The relevant classical theorem

Hudson and Williams, “Extensions of Theorems of Cunningham-Aigner and Hasse-Evans,” *Pacific Journal of Mathematics* **104** (1983), 111–129, Theorem 2, treat primes \(P\equiv1\pmod{32}\). They require normalized representations
\[
 P=a^2+b^2=c^2+2d^2,
\]
\[
 P=x^2+2u^2+2v^2+2w^2,qquad
 2xv=u^2-2uw-w^2,
\]
with \(a\equiv c\equiv1\pmod4\), \(4\mid b\), \(2\mid d,u,v,w\), and \(x\equiv-1\pmod8\). The associated Jacobi-sum representations also satisfy
\[
 bd(x^2-2v^2)\equiv ac(u^2+2uw-w^2)\pmod P.
\]
Their equation (3.26) gives
\[
 2^{(P-1)/32}\equiv R^C\pmod P,
\]
where
\[
 R=\frac{(dx+cv)(a(u+w)-b(u-w))}
          {2bd(u^2+w^2)}\pmod P,
 \qquad
 C=\frac b4+d-2(u+w).
\]
In their construction \(R=g^{(P-1)/16}\) for a primitive root \(g\), so \(R\) has exact order 16.

For the sign-locked endpoint with \(16\mid K\), the earlier order argument already gives that 2 is a 16th power modulo \(P\). Hence
\[
 (2^{(P-1)/32})^2=2^{(P-1)/16}=1,
\]
so \(2^{(P-1)/32}\in\{+1,-1\}\). The formula above therefore reduces to the particularly simple coefficient test
\[
 2\text{ is a 32nd power mod }P
 \iff C\equiv0\pmod{16},
\]
and
\[
 2\text{ is a 16th but not a 32nd power}
 \iff C\equiv8\pmod{16}.
\]
Combining this with the exact order-depth lemma gives the new endpoint congruence:
- if \(\operatorname{ord}_P(2)=e\), then \(C\equiv0\pmod{16}\);
- if \(\operatorname{ord}_P(2)=2e\) and \(v_2(K)=4\), then \(C\equiv8\pmod{16}\).

This is a coefficient-level discriminator for the two order orientations. It is not an exclusion of either orientation.

There is an exact identification with Whiteman's two 16th-power alternatives. In the first branch,
\[
 P=A^2+1024B^2=C^2+128D^2,
\]
we have \(b=32B,d=8D\), and Hudson–Williams gives
\[
 2\text{ is a 32nd power}\iff B+D-(u+w)/4\equiv0\pmod2.
\]
In the second branch,
\[
 P=A^2+256Y^2=C^2+32Z^2,
\]
we have \(b=16Y,d=4Z\) with \(Y,Z\) odd, and
\[
 2\text{ is a 32nd power}\iff (Y+Z)/2-(u+w)/4\equiv0\pmod2.
\]
The divisibility conditions in these two branches imply \(4\mid u+w\), so the displayed quotients are integers. Thus Whiteman's criterion selects the two branches, while Hudson–Williams supplies one additional parity bit within the selected branch.
## Reproducible endpoint examples

The following are endpoint-only examples: each prime has the required order and 2-adic index, but its neighboring integer at distance \(2e\) is composite. They are **not** source-compatible prime pairs.

### Order \(e\): the 32nd-power branch

Take \(P=4513\), \(e=47\), \(K=48=16\cdot3\). Then
\[
 P-1=2eK=4512,\qquad \operatorname{ord}_{4513}(2)=47,
\]
and \(2^{141}\equiv1\pmod{4513}\). A normalized tuple is
\[
 (a,b,c,d)=(-47,48,65,12),\qquad
 (x,u,v,w)=(7,-30,36,-6).
\]
Direct checks give
\[
 4513=(-47)^2+48^2=65^2+2(12)^2
\]
and
\[
 4513=7^2+2( (-30)^2+36^2+(-6)^2),
\]
\[
 2(7)(36)=(-30)^2-2(-30)(-6)-(-6)^2=504.
\]
The auxiliary congruence has both sides congruent to 1957 modulo 4513. Here
\[
 C=48/4+12-2(-30-6)=96\equiv0\pmod{16},
\]
and \(R\equiv3091\pmod{4513}\), so \(R^C=1=2^{141}\pmod{4513}\). The neighbor \(4513-94=4419\) is composite.

### Order \(2e\): exactly the 16th-power branch

Take \(P=2657\), \(e=83\), \(K=16\). Then
\[
 P-1=2eK=2656,\qquad \operatorname{ord}_{2657}(2)=166,
\]
and \(2^{83}\equiv-1\pmod{2657}\). A normalized tuple is
\[
 (a,b,c,d)=(49,16,33,28),\qquad
 (x,u,v,w)=(-25,-10,4,30).
\]
Direct checks give
\[
 2657=49^2+16^2=33^2+2(28)^2
\]
and
\[
 2657=(-25)^2+2((-10)^2+4^2+30^2),
\]
\[
 2(-25)(4)=(-10)^2-2(-10)(30)-30^2=-200.
\]
The auxiliary congruence has both sides congruent to 2621 modulo 2657. Here
\[
 C=16/4+28-2(-10+30)=-8\equiv8\pmod{16},
\]
and \(R\equiv1680\pmod{2657}\), so \(R^C=-1=2^{83}\pmod{2657}\). The neighbor \(2657+166=2823\) is composite.

These two examples realize both exact-depth orientations with \(v_2(K)=4\), and the Hudson–Williams coefficient test agrees with the order calculation.

For the first Whiteman branch, the paper's own example \(P=2113\) is a useful formula check (not a sign-locked endpoint): take \((a,b,c,d)=(33,32,-31,24)\) and \((x,u,v,w)=(-17,28,-8,8)\). Then \(B=b/32=1\), \(D=d/8=3\), \(U=(u+w)/4=9\), so \(B+D-U=-5\) is odd; correspondingly \(C=-40\equiv8\pmod{16}\), \(R\equiv1099\pmod{2113}\), and \(2^{66}\equiv R^C\equiv-1\pmod{2113}\). Here \(\operatorname{ord}_{2113}(2)=44=2e\) with \(e=22\) even, so the odd-\(e\) sign-lock hypotheses do not apply.

## Verification and limitations

- [PowerDepth14.lean](../sims/PowerDepth14.lean) kernel-checks the general arithmetic divisibility and next-depth obstructions, and the two Hudson–Williams coefficient-to-parity identities.
- [check_hudson_williams32_agent14.py](../sims/check_hudson_williams32_agent14.py) checks primality, exact orders, all representation identities, the auxiliary congruence, the coefficient exponent \(C\), the order-16 property of \(R\), and the congruence formula for both examples.
- The finite checks validate the two examples and the arithmetic implementation; the general representation criterion is Hudson–Williams' published theorem, not a new proof here.

**Literature correction:** Evans' 1979 discussion left some biotic-sum sign cases ambiguous. Hudson and Williams' 1983 Theorem 2 explicitly extends the Hasse–Evans criterion to \(k=5\), i.e. the 32nd-power character. The earlier 1979 limitation must not be presented as the current literature boundary.

**Research status:** a new coefficient-level necessary condition on the sign-locked endpoint. The original determinant conjecture remains open.
