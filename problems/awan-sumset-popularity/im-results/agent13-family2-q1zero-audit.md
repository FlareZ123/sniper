# Independent audit: A140 Family 2, m=2, incoming Q1=0

Agent 13, 2026-12-16. This note independently reconstructs the two nontrivial characteristic-zero restrictions in the m=2, Q1=0 residual of A140 §5, case 2. It does not audit the other 102 low-rank residues or the inherited counting theorems.

## 1. Root mask (1,1,0)

With P=(1,k), Q=(0,1), k>=1, the restriction is
`F=A^4+Y^4-(X+Y)^4-(W+Y)^4`, where `W=(k+1)X-kA`.

Set `u=A+Y`, `v=A-Y`, `t=X+Y`. Direct expansion gives the exact identity
`8F = v^4 + 6u^2 v^2 + u^4 - 8t^4 - 8((k+1)t-ku)^4`.

Write `S=t^4+((k+1)t-ku)^4`. A 2+2 factorization over C, viewed as a monic quartic in v, must have the form
`(v^2+Lv+C)(v^2-Lv+D)`.
The v coefficient is `L(D-C)=0), and the v^2 coefficient is `C+D-L^2=6u^2).

- If L=0, then `C+D=6u^2` and `CD=u^4-8S), so `(C-D)^2=32(u^4+S)`.
- If D=C, then `C^2=u^4-8S`.

Neither right-hand side is a square. Use the elementary binary-quartic lemma below on
`u^4+S = u^4+t^4+(k+1)^4(t-(k/(k+1))u)^4`
and
`u^4-8S = u^4-8t^4-8(k+1)^4(t-(k/(k+1))u)^4`.
In both cases the coefficients of `t^4` and `(t-lambda*u)^4` have the same sign and unequal magnitudes, and `lambda=k/(k+1)
e0).

## 2. Root mask (1,0,1)

The restriction is
`F=(a-y)^4+(x-y)^4+y^4-a^4-x^4-((k+1)x-ka)^4`.
Set `u=a+x`, `v=a-x`, `z=y-u/3`. Exact expansion gives
`F=3z^4+(u^2+3v^2)z^2 + u(u-3v)(u+3v)z/9 + C(u,v)`.

The constant term satisfies
- `C(0,v)/v^4 = -(2k+1)^4/16`;
- `C(3v,v)/v^4 = -(k-1)^4-15`;
- `C(-3v,v)/v^4 = -(k+2)^4-15`.

All three are strictly negative for every integer k>=1.

Suppose a 2+2 factorization exists. Normalize it as
`(z^2+Lz+c)(3z^2-3Lz+d)`.
Comparing coefficients yields
`A=c3+d-3L^2`, `B=L(d-c3)`, `C=c3*d/3`,
where `A=u^2+3v^2`, `B=u(u-3v)(u+3v)/9`, and `c3=3c).

Since B is the product of three distinct real linear forms, L is a nonzero scalar multiple of one of them. On the real line L=0, the other two factors of B are nonzero away from the origin. There,
`(d-c3)^2=(c3+d)^2-4c3*d=A^2-12C>0`,
because A>0 and C<0. Since `d-c3=B/L` is a real nonzero multiple of 1/lambda on this line, lambda is real, hence lambda^2>0.

On either of the other two real zero lines of B, L is nonzero and B=0, so d=c3. Then
`c3+d=A+3L^2>0`,
hence c3=d>0 and `C=c3*d/3>0), contradicting the strictly negative line value. Thus no 2+2 factorization exists.

## 3. Binary-quartic nonsquare lemma

Let
`G(u,t)=C0*u^4+A0*t^4+B0*(t-lambda*u)^4`,
where A0 and B0 are nonzero real numbers of the same sign, A0!=B0, and lambda!=0. Put
`t=s+(B0*lambda/(A0+B0))*u`.
The s^3*u coefficient vanishes, while the s*u^3 coefficient becomes
`4*A0*B0*(B0-A0)*lambda^3/(A0+B0)^2`,
which is nonzero. If G were the square of a quadratic, its nonzero s^4 coefficient would force the quadratic's s^2 coefficient to be nonzero; the zero s^3*u coefficient would then force its s*u coefficient to vanish, making the s*u^3 coefficient zero. Contradiction.

## 4. Reproduction and scope

`sims/audit_family2_q1zero_agent13.py` checks both linear substitutions and all three constant-term line evaluations as exact symbolic identities using SymPy. Local run passed. This is a symbolic replay of the displayed formulas, not a proof of the binary-quartic lemma by computation; the lemma is proved above.

The two restrictions have no 2+2 factorization. To conclude absolute irreducibility of the full actual quartic, the manuscript additionally invokes A99's rational leading-line theorem to exclude the remaining linear-times-cubic possibility. This note does not independently audit that theorem or the rest of A140's 104-case classification.
