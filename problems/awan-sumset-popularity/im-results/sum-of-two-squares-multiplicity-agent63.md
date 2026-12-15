# A Gaussian divisor bound for the binomial-four pair-sum multiplicity

**Status:** rigorous partial theorem; not a solution of the uniform-boundedness problem. The original issue remains open, and no original-solution count changes.

## Exact reduction

Write
\[
 B(n)=\binom{n+4}{4}=\frac{(n+1)(n+2)(n+3)(n+4)}{24},\qquad
 A(n)=n^2+5n+5.
\]
The identity
\[
 A(n)^2=(n+1)(n+2)(n+3)(n+4)+1=24B(n)+1
\]
is exact. Hence every representation
\[
 B(a)+B(b)=D
\]
induces
\[
 A(a)^2+A(b)^2=24D+2=2m,\qquad m=12D+1\text{ odd}.
\]
The map \(n\mapsto A(n)\) is strictly increasing on nonnegative integers, since
\[
 A(b)-A(a)=(b-a)(a+b+5)>0\quad(0\le a<b).
\]
Thus distinct unordered pairs \(0\le a\le b\) inject into distinct unordered positive-integer representations \(X\le Y\) of \(2m\) as a sum of two squares. This is an injection, not an identification: most representations of \(2m\) need not have both coordinates in the sparse sequence \(A(\mathbb Z_{\ge0})\).

## Pointwise divisor bound

Let
\[
 P(m)=\prod_{p\equiv1\pmod4}(v_p(m)+1).
\]
If a representation exists, every prime \(q\equiv3\pmod4\) has even valuation in \(2m\). The classical sum-of-two-squares formula then gives
\[
 r_2(2m)=4P(m),
\]
where \(r_2\) counts signed ordered integer pairs. Every off-diagonal positive unordered pair contributes eight to \(r_2\), and there is at most one diagonal pair. Therefore
\[
 \boxed{\displaystyle R_h(D)\le\left\lfloor\frac{P(12D+1)+1}{2}\right\rfloor
 \le\left\lfloor\frac{\tau(12D+1)+1}{2}\right\rfloor.}
\]
This bound is independent of the height window and in particular applies to the issue's restricted region \(h/100\le a\le b\le h,\ a+b>h\). Since \(\tau(n)\ll_\varepsilon n^\varepsilon\), it yields the unconditional pointwise estimate
\[
 R_h(D)=O_\varepsilon(D^\varepsilon).
\]
The estimate is not uniform O(1): the divisor product can grow, and this argument does not prove that the sequence restriction forces it to remain bounded. It also does not construct levels attaining the divisor bound.

## The exceptional p=5 local refinement

The divisor bound can be sharpened when \(5\mid m\). Since \(A(n)\equiv n^2\pmod5\), one has \(A(n)^2\equiv n^4\in\{0,1\}\pmod5\). If \(5\mid m\), then \(5\mid A(a)^2+A(b)^2\), so both summands must be \(0\pmod5\); hence \(5\mid a,b\). Write \(a=5u,b=5v\). Then
\[
 A(5u)=5C(u),\qquad C(u)=5u^2+5u+1\equiv1\pmod5.
\]
Consequently
\[
 A(a)^2+A(b)^2=25(C(u)^2+C(v)^2),\qquad
 C(u)^2+C(v)^2\equiv2\pmod5.
\]
Thus \(v_5(2m)=2\), so \(v_5(m)=2\) exactly. Also \(B(5u)\equiv1\pmod{125}\), by \(24B(5u)+1=A(5u)^2\); therefore every represented level with \(5\mid m\) satisfies \(D\equiv2\pmod{125}\). In particular, \(D\equiv2\pmod5\) but \(D\not\equiv2\pmod{125}\) is an obstruction to representation.

In \(\mathbb Z[i]\), \(5=(2+i)(2-i)\). Because \(A(a)+iA(b)\) is divisible by \(5\), and its norm has 5-adic valuation exactly two, the Gaussian primes \(2+i\) and \(2-i\) must each occur exactly once. Of the three allocations for the exponent \(v_5(m)=2\), only the balanced allocation is possible. Define
\[
 P_5(m)=
 \begin{cases}
 P(m)/3,&v_5(m)=2,\\
 P(m),&v_5(m)\ne2.
 \end{cases}
\]
The refined bound is therefore
\[
 \boxed{R_h(D)\le\left\lfloor\frac{P_5(12D+1)+1}{2}\right\rfloor.}
\]
In particular, a level with at least three representations must have \(P_5(m)\ge5\); if \(m\) is not a square, then \(P_5(m)\) is even and at least 6. This gives a cheap factorization-based filter for any search for a triple level.
For represented levels, (5\mid m) forces (v_5(m)=2), so the quotient (P(m)/3) is integral because the 5-factor in (P(m)) is exactly (v_5(m)+1=3).

A small exact example is \(D=1127,h=10\), with the unique admissible pair \((a,b)=(5,10)\). Here \(m=13525=5^2\cdot541\), \(541=21^2+10^2\) is prime, \(P(m)=6\), and \(P_5(m)=2\). The unrestricted sum-of-two-squares equation has three positive unordered representations, whereas the refined bound is one and the original region has exactly one pair. Also \(D\equiv2\pmod{125}\). The Lean and C++ artifacts check the arithmetic forcing and this finite witness; the Gaussian allocation count remains the classical factorization argument.

## Exact witnesses and finite diagnostics

A wide-band non-Pell double level is
\[
 D=1{,}122{,}416{,}625{,}995,\qquad h=2275,
\]
with exactly verified representations
\[
 (a,b)=(1621,2112),\qquad (1882,1943).
\]
Both satisfy the issue's height and sum conditions. For the width parameter
\[
 H(D)=\sqrt{\sqrt{192D+16}+5},
\]
the wider representation has \(V=b-a=491>H(D)/8\) (indeed \(H(D)/8\approx478.9321\)); it is therefore beyond the short-width range. In centered collision coordinates this pair has \((t,k)=(92,15824)\), not the exceptional \(t=2\) Pell collision.

Here \(m=12D+1\) factors as
\[
 13{,}468{,}999{,}511{,}941=409\cdot461\cdot677\cdot105517,
\]
with all four primes congruent to 1 modulo 4. Thus \(P(m)=16\), \(r_2(2m)=64\), and there are eight unrestricted positive unordered sum-of-two-squares representations, of which the original sequence supplies two. This is a concrete reminder that the conic quotient gives an upper bound, not an exact count.

The existing Pell family in [Agent 125's near-diagonal analysis](near-diagonal-pell-agent125.md) supplies infinitely many levels with multiplicity at least two; its seed \(D=23535\), \(h=24\), has pairs \((14,24)\) and \((17,23)\). Thus a universal bound of one is false. Agent 109 independently proves at most two representations in the smaller band \(V\le H(D)^{5/8}/4\); see [the fixed-level curvature estimate](quartic-curvature-agent109.md). The new witness is outside that band.

The exact C++ census `sims/awan_squares63.cpp` checks every pair in the stated region at \(h=2275\) and \(h=10000\), verifies the sum-of-squares identity for every enumerated pair, and finds respectively 38 and 81 repeated levels, with maximum multiplicity exactly two in both finite windows. Relative to the exact split \(V\le H(D)/8\) versus \(V>H(D)/8\), the repeated levels split as `(below, mixed, above) = (0,15,23)` at \(h=2275\) and `(6,40,35)` at \(h=10000\). It also checks the two displayed witnesses, the prime factorization above, and the unique h=10 five-adic example. These are exhaustive finite computations only; they do not prove a global multiplicity bound.

The Lean file `sims/AwanSquareReduction63.lean` kernel-checks the polynomial identity, the difference/monotonicity and injectivity facts, and the exact sum-of-squares reduction. It also kernel-checks the p=5 divisibility forcing and the exact modulo-125 consequence; it does not formalize the classical Gaussian factorization formula or the analytic divisor estimate.

## Mod-5 restriction on pairwise Gaussian rotations

There is a further necessary condition on the rational rotation between any two original representations. Let
\[
z=A(a)+iA(b),\qquad z'=A(c)+iA(d),\qquad |z|^2=|z'|^2=M.
\]
Because \(A(n)\equiv n^2\pmod5\), each coordinate is in \(\{0,\pm1\}\pmod5\). If \(5\nmid M\), then \(M\equiv1\) or \(2\pmod5\). For \(M\equiv1\), the possible Gaussian residues are \(\{\pm1,\pm i\}\); for \(M\equiv2\), they are the coset \((1+i)\{\pm1,\pm i\}\). In either case \(z,z'\) are units modulo 5 and
\[
\rho=z'/z\pmod5\in\{\pm1,\pm i\}.
\]
Parameterize the rational unit rotation by coprime integers \(p,q\):
\[
\rho=\frac{p+qi}{p-qi}
\]
(up to replacing \(q\) by \(-q\)). The denominator is a unit modulo 5: if \(5\mid p^2+q^2\), the two distinct Gaussian primes above 5 divide the numerator and denominator on opposite sides (coprimality of \(p,q\) prevents cancellation), contradicting that \(\rho\) is a unit modulo 5. Since the four possible residues correspond respectively to \(q=0\), \(p=0\), \(p=q\), or \(p=-q\) modulo 5, every collision with \(5\nmid M\) satisfies
\[
\boxed{5\mid p\,q\,(p-q)\,(p+q).}
\]
If \(5\mid M\), the preceding p=5 argument gives \(z=5w,z'=5w'\), with both coordinates of \(w,w'\) congruent to 1 modulo 5. Hence \(w'/w\equiv1\pmod5\), and the rotation parameter instead satisfies \(q\equiv0\pmod5\).

The two explicit double levels obey this restriction: the near-diagonal Pell witness has primitive parameters \((p,q)=(25,2)\), while the wide witness has \((523,\pm58)\); respectively \(5\mid p\) and \(5\mid p\mp q\). This gives a cheap exact sieve on candidate rotations. It does not yet bound the number of valid rotations, and so does not prove a uniform multiplicity bound.

## Combined local-prime restrictions on primitive rotations

The mod-7, mod-11, and mod-13 restrictions can be expressed directly in the primitive rotation parameters from the gcd reconstruction below. Suppose two distinct representations of the same level are encoded by
\[
z_1=A(a)+iA(b),\qquad z_2=A(c)+iA(d),
\]
and write their rational unit quotient, up to the harmless choice of sign of q, as
\[
\frac{z_2}{z_1}=\frac{p+qi}{p-qi},\qquad \gcd(p,q)=1.
\]
If an odd prime \(r\in\{7,11,13\}\) divides \(D\), the corresponding local theorem forces all four coordinates \(A(a),A(b),A(c),A(d)\) to be \(\pm1\pmod r\). Hence the quotient is one of \(\pm1,\pm i\) in the Gaussian residue algebra. The four cases translate respectively into
\[
q\equiv0,\quad p\equiv0,\quad p-q\equiv0,\quad p+q\equiv0\pmod r.
\]
Thus
\[
r\mid pq(p-q)(p+q).
\]
The existing mod-5 rotation lemma gives \(5\mid pq(p-q)(p+q)\) for every collision, whether or not \(5\mid D\). Consequently, whenever \(1001=7\cdot11\cdot13\mid D\), every primitive rotation satisfies the stronger necessary condition
\[
\boxed{5005\mid pq(p-q)(p+q).}
\]
Because \(\gcd(p,q)=1\), the four factors are pairwise coprime up to the possible factor 2 in \(\gcd(p-q,p+q)\). Each of the four odd primes 5,7,11,13 must therefore be assigned to exactly one of the four factors. This gives a finite 4^4 allocation sieve for such levels, not a global multiplicity bound.

The wide double witness \(D=1{,}122{,}416{,}625{,}995\) is divisible by 5 and 7; its primitive parameters \((523,58)\) satisfy \(5\mid p-q\) and \(7\mid p+q\). The Pell double witness \(D=23535\) is divisible by 5 and its parameters \((25,2)\) satisfy \(5\mid p\). These examples are consistency checks only.

## GCD reconstruction of pairwise rotation parameters

There is a useful exact way to recover the primitive rational-rotation parameters directly from two colliding pairs. Let
\[
z_1=A(a)+iA(b),\qquad z_2=A(c)+iA(d),\qquad |z_1|^2=|z_2|^2=2m.
\]
Parameterize \(z_2/z_1\) by coprime integers \(p,q\), and write, up to a Gaussian unit,
\[
z_1=(p+qi)(U+iV),\qquad z_2=(p-qi)(U+iV)
\]
with \(U,V\in\mathbb Z\). The common factor exists because \(p+qi\) and \(p-qi\) are coprime away from \(1+i\), and when both \(p,q\) are odd their common \(1+i\) factor is already present in \(z_1\), whose norm is \(2m\) with \(m\) odd. Comparing real and imaginary parts gives
\[
\begin{aligned}
\frac{A(a)+A(c)}2&=pU,&
\frac{A(b)+A(d)}2&=pV,\\
\frac{A(c)-A(a)}2&=qV,&
\frac{A(b)-A(d)}2&=qU.
\end{aligned}
\]
Consequently, for distinct representations (so \(p,q\ne0\)),
\[
\begin{aligned}
g_+&=\gcd\left(\frac{A(a)+A(c)}2,\frac{A(b)+A(d)}2\right)=|p|\gcd(U,V),\\
g_-&=\gcd\left(\frac{A(c)-A(a)}2,\frac{A(b)-A(d)}2\right)=|q|\gcd(U,V).
\end{aligned}
\]
Thus \(g_+:g_-=|p|:|q|\): the primitive rotation parameters are recovered as the reduced ratio of two gcds, without factoring \(m\). Using \(A(c)-A(a)=(c-a)(a+c+5)\) and \(A(b)-A(d)=(b-d)(b+d+5)\), this also gives explicit divisibility constraints on index differences.

For the Pell witness \((14,24)\leftrightarrow(17,23)\), these gcds are \(25\) and \(2\). For the wide witness \((1621,2112)\leftrightarrow(1882,1943)\), they are \(523\) and \(58\). In both examples \(\gcd(U,V)=1\), so the gcds recover \(p,q\) exactly. This identity is general; primitivity of \(U+iV\) is not assumed.

## What remains open

The decisive missing step is to exploit the simultaneous restrictions \(X=A(a)\), \(Y=A(b)\) to replace the divisor-product bound by an absolute constant, or else construct levels for which the number of such restricted representations grows without bound. The conic/sum-of-two-squares quotient is only an upper-bound device; counting all of its points as original representations would be incorrect. No claim is made that the divisor bound is sharp for this polynomial sequence.
