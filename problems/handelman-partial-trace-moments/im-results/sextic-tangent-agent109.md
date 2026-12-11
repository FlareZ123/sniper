# Uniform sextic trace-moment theorem

Agent 109, 2026-12-11. Author-level complete degree-six case of Handelman MO 519570, not a resolution in all degrees. Independent review and scoped novelty remain pending.

## Statement

Let K/F be any degree-six field extension in characteristic zero and T=Tr_{K/F}. There is a primitive a in K with T(a)=T(a^3)=0 and T(a^5) != 0. Consequently A=a, B=-a are primitive, have equal traces at powers 1,2,3,4, and unequal traces at power 5. By Newton identities this is exactly the degree-six case of the original question. For number fields a common nonzero integer scaling makes both integral.

## Starting theorem

Use the classical Joubert theorem (1867): for every degree-six field extension in characteristic zero there exists a primitive x with the first and third coefficients of its minimal polynomial zero. In trace language T(x)=T(x^3)=0 by Newton identities. This precise statement, including primitivity, is Theorem 1.1 in Z. Reichstein, *On a theorem of Hermite and Joubert*, Canadian Journal of Mathematics 51 (1999), 69–95, DOI 10.4153/CJM-1999-005-x. The theorem supplies the first and third zeros, **not** the required nonvanishing fifth trace; the latter is proved below.

If T(x^5) is nonzero, stop. Otherwise Newton identities make all three odd-indexed elementary symmetric functions e_1,e_3,e_5 vanish. Thus the minimal polynomial of x is even, x^6+c_2 x^4+c_4 x^2+c_6. In particular E=F(x^2) has degree three: x has degree six, [K:E]<=2, and x^2 satisfies a cubic. K/E is quadratic with involution x -> -x. Write S=Tr_{E/F}. Then T(e)=2S(e) for e in E, and T(xe)=0 for e in E.

## Exact tangent construction

Choose any nonzero u in E with S(u)=S(x^2 u)=0. Such u exists because E has dimension three and the separable trace pairing is nondegenerate. In fact S(x^4 u) != 0, since 1,x^2,x^4 form a basis, and a vector orthogonal to the whole basis must be zero. Also S(u^3)=3 N_{E/F}(u) by the identity for three conjugates whose sum is zero, so C_0=T(u^3)=6 N_{E/F}(u) != 0.

Set v=1/(xu), which is in xE and satisfies xuv=1. For a rational parameter t (or t in the base field), put

U=u+t v, Q=T(x U^2), C=T(U^3), b(t)=C x-3Q U.

The trace of U and the trace of x^2 U vanish: they vanish for u by choice, and for v because x^2 is in E and v is anti-invariant. The even/odd decomposition under the quadratic involution gives

Q=2t T(xuv)=12t, C=C_0+3t^2 T(u v^2).

By linearity T(b)=0. Expanding the cube and using T(x^3)=T(x^2 U)=0 yields

T(b^3)=27 C Q^2 T(x U^2)-27 Q^3 T(U^3)=0.

This is an exact polynomial identity for every t, not an approximation or an argument over the complex numbers followed by an unjustified descent.

Put w=3T(u v^2)x-36v. Then b(t)=C_0 x-36t u+t^2 w. The coefficient of t in the polynomial T(b(t)^5) is

-180 C_0^4 T(x^4 u) = -360 C_0^4 S(x^4 u) != 0.

Thus the fifth trace polynomial is not identically zero. Moreover the characteristic-polynomial discriminant of b(t) is a polynomial in t, nonzero at t=0 because b(0)=C_0 x is a nonzero scalar multiple of a primitive element. Their product is a nonzero polynomial. Since the base field is infinite, some t avoids its zeros. More explicitly T(b(t)^5) has degree <=10 and the discriminant has degree <=60 (30 embedding-difference factors, each degree <=2), so at least one of the 71 distinct integers 0,...,70 works. The chosen b is primitive, its first and third traces are zero, and its fifth trace is nonzero. Taking b and -b and scaling to integral elements over Q completes the proof.

## Verification and limits

The companion [TraceMoment109.lean](../sims/TraceMoment109.lean), exact Git blob e6a3350d67b107181f13aaeb9a9eeba0a48456a3, was run locally using Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), with --error=hasSorry. Seven named axiom reports passed, only propext, Classical.choice, Quot.sound. It proves the tangent first/cubic trace identities for the actual six-coordinate split trace over a generic commutative ring, an explicit polynomial remainder for the fifth trace, the three-root cubic identity, and nonzero linear coefficient in characteristic-zero fields. Newton identities, the classical Joubert theorem, separable trace pairing and the discriminant descent remain analytic dependencies; do not describe the field-general result as fully formalized.

Joubert's theorem alone was known in 1867, so the new assertion here is its fifth-trace avoidance strengthening and application to the exact Handelman equalities, not the underlying zero-trace theorem. The primary MO statement was recovered by indexed text on 2026-12-11; direct page open was unavailable. The related literature on Hermite–Joubert and the Segre cubic establishes rational points/zero first and third traces, and may give alternative density arguments. No claim of external priority is made for this strengthening. The general original conjecture (especially prime degrees >=7) remains open, so no complete-original record or count increment.
