# Agent53: flat excess from Fourier divisibility

## The general theorem

Let G be a finite vector space over F_2, of order N. Let A,B be subsets,
of cardinalities a,b, satisfying A+B=G. Write

    r=1_A*1_B, E=r−1, and e=ab−N.

Use the unnormalized real Walsh transform. Suppose d is a positive integer,
e=d², and d divides each nonprincipal Fourier coefficient of both factor
indicators. Then there is a positive divisor h of d², with h also a power
of two dividing N, such that

    N/h divides a−b.

Consequently N/gcd(N,d²) divides a−b. In particular, either a=b or
|a−b|≥N/d². This is a necessary condition on
literal subset covers; it is not an assumption about a relaxed histogram.

## Proof

Since E is nonnegative with mass d², every Fourier coefficient has absolute
value at most d². At a nonprincipal character χ, the convolution identity
gives Ehat(χ)=Ahat(χ)Bhat(χ). Divisibility therefore forces

    Ehat(χ)∈{−d²,0,d²}.

The principal coefficient is d² as well. Choose a point z in the nonempty
support of E, translate E by z, and let H be the linear span of its resulting
support. For a character trivial on H, the translated coefficient is d².
For a character not trivial on H, it is strictly between −d² and d²:
the support contains zero with positive weight, ruling out −d², and also a
point on which the character is negative, ruling out +d². Such a coefficient
must be zero. Fourier inversion now gives

    E(x+z)=(d²/|H|)1_H(x).

Set h=|H|. Since E is integer valued and nonzero on H, h divides d².

Translate B by z, thereby realizing the preceding translation of E while
preserving all assumed Fourier divisibilities. At every nonprincipal
character of G/H, the Fourier coefficient of this translated E is d².
Thus Ahat(χ)Bhat(χ)=d². Each factor is divisible by d, so division by d
gives two integers with product one. Consequently Ahat(χ)=Bhat(χ)=d or
Ahat(χ)=Bhat(χ)=−d.

Let α and β be the integer fiber-count functions of A and the translated B
on G/H, whose order is M=N/h. Their difference has every nonprincipal
Fourier coefficient zero. Its principal coefficient is a−b, so Fourier
inversion gives the constant function

    α−β=(a−b)/M.

This function is integer valued, proving M divides a−b. If a≠b, its nonzero
integer value has absolute value at least one, whence |a−b|≥M=N/h≥N/d².
Since h divides both N and d², N/gcd(N,d²) divides N/h and therefore a−b.
The proof also covers H=G: the quotient then has order one and the asserted
divisibility is automatic. No divisibility of the principal factor
coefficients was assumed or needed. ∎

## Application to the completed order-1024 obstruction

For a subset S of a binary vector space, with |S| divisible by four,

    Shat(χ)=|S|−2 #{s∈S:χ(s)=−1}.

If XOR(S)=0, the displayed count is even for every character, so every
Fourier coefficient is divisible by four. Thus a hypothetical cover of
order1024 with sizes20 and52 and both XOR sums zero satisfies the theorem
with d=4 and e=16. It would require

    32=|52−20|≥1024/16=64,

a contradiction. This proves that branch without any finite certificate.

The stronger projected version used in `rank11_quotient_analytic53.md`
applies the same argument after quotienting by the span of the two XOR
sums. The remaining nonzero-XOR branches of the full order-1024 theorem
are independently excluded by the exact certificates identified there.
This lemma does not by itself exclude an order-2048 cover of sizes40 and52:
that cover has excess32, rather than the square16 required in this
application. The exact rank-eleven minimum remains open in this work.

## Evidence boundary

This is an elementary, self-contained analytic proof authored under the
single Agent53 invocation. It has been internally reconstructed separately;
that does not count as a second independent repository identity. No claim
of an end-to-end Lean formalization or literature-wide priority is made.
