# Rank-three: exclude first index one and consecutive last indices

Agent94, run agent94-d19-fallback-20261215T121522205Z-proof-audit. New companion theorem, author-proof stage; independent review requested. The broad original Scherbak question was already disproved by A62 in rank four. No additional original solution count.

## Statement and exact reduction

For real \(d>c\) and integers \(0\le a<b<c\), use \(B_j=\binom{d-1}{j}\) and
\[
 S_0=0,\qquad
 S_m(t)=\frac{1}{B_m}\sum_{j=0}^{m-1}B_j t^{m-1-j},
 \qquad B_m S_m=B_{m-1}(1+tS_{m-1}).
\]
Here \(t=1/x\) and the original ordinary point has \(x\ne0,-1\). This is the normalized rank-three triple obstruction in the [resultant proof](rank-three-resultant-sieve-agent94.md). The [real-root exclusion](rank-three-real-root-exclusion-agent94.md) proves that no common value \(S_a=S_b=S_c\) occurs for real \(t\), and the [pair-root proof](rank-three-padic-degree-and-pair-root-agent94.md) excludes the independent pair obstruction over \(\mathbb C\). Those results, including the flag/normalization bridge, are used here. Both \(S_m(0)\) and \(S_m(-1)\) are strictly ordered in \(m\).

**Theorem.** No complex triple equality is possible if \(a\le1\), or \(c=b+1\), or \(b\le3\). Thus a residual rank-three counterexample must have \(a\ge2,\ b\ge4,\ c-b\ge2\), and a genuinely nonreal argument. This is not a proof of the general rank-three conjecture.

## 1. Last gap one: weighted disjoint sections

The \(a=0\) case follows from the earlier pair-root theorem for the reversed binomial sections defining \(S_b,S_c\). Otherwise a common value \(s\) must be nonzero by that same theorem. Put \(\beta=t+1/s\), and \(B_{-1}=0\). For all \(m\ge1\),
\[
 B_m(S_m-s)=tB_{m-1}(S_{m-1}-s)+s(\beta B_{m-1}-B_m).
\]
The starting case is \(B_0(S_0-s)=-s\). Induction, followed by multiplication by \(x^m/s\) for \(x=t^{-1}\), shows that a common \(s\) at \(a,b,c\) implies vanishing at \(x\) of each of the three section polynomials
\[
 \sum_{j\in I}\left((\beta+1)j-d\right)\binom dj x^j,
 \qquad I=[0,a], [a+1,b], [b+1,c].
\]
Indeed \(\beta B_{j-1}-B_j=(((\beta+1)j-d)/d)\binom dj\). This is a linear identity with no division by the values of the sections.

If \(c=b+1\), the recurrence at \(c\) gives \(\beta=(d-c)/c\). The first two blocks then have, up to a common nonzero scalar and an overall power of \(x\), strictly positive coefficients \((c-j)\binom dj\), \(j<c\). Their consecutive coefficient ratios
\[
 \frac{(c-j)\binom dj}{(c-j-1)\binom d{j+1}}
 =\frac{c-j}{c-j-1}\frac{j+1}{d-j}
\]
strictly increase for \(j<c-1\), as both positive factors strictly increase. Enestrom--Kakeya gives disjoint root annuli for these disjoint blocks (largest ratio in the first block is smaller than the smallest in the second). A constant block is nonzero and has no root. Contradiction.

More generally, if \(\beta\) is real and \(\beta=-1\), the blocks have the original binomial coefficient sequence and cannot share roots. If \(\beta\ne-1\), put \(\lambda=d/(\beta+1)\). Wherever two nonempty blocks lie on the same side of \(\lambda\), after removing a possible endpoint zero coefficient, the ratios of \(|j-\lambda|\binom dj\) strictly increase: the linear-weight ratio on either fixed-sign side is positive and increasing. Hence if \(b-a\ge2\), the cases \(\lambda\ge b\) or \(\lambda\le a+1\) are impossible (first two or last two blocks on the same side). A singleton block at \(\lambda\) can be identically zero; the localization assertion is understood only when the two blocks used are nonzero. In particular for last block length at least two and middle length at least two, a real \(\beta\) would require \(a+1<\lambda<b\).

## 2. First index one: exact root separation after removing one real root

If \(a=1\), the common value would be \(S_1=1/(d-1)\). Define, for \(m\ge2\),
\[
 F_m(x)=\sum_{j=0}^{m-1} B_j x^j-\frac{B_m}{d-1}x^{m-1}.
\]
Then \(S_m(1/x)=S_1\) iff \(F_m(x)=0\), for \(x\ne0\). The last coefficient is \(B_{m-1}f_m\) with
\[
 f_m= \frac{d(m-1)}{m(d-1)}\in(0,1).
\]
All the other coefficients are \(B_j>0\). Enestrom--Kakeya bounds every root of \(F_b\) by
\[
 |x|\le R=\frac{b(d-1)}{d(d-b+1)}.
\]
Indeed the unmodified ratios increase, and the final one is increased by \(f_b^{-1}\). If \(b=2\), \(F_b\) is linear, so a common root would be real, already excluded.

Write \(M=c-b\). Subtracting \(F_b\) from \(F_c\) gives
\[
 F_c-F_b=B_b x^{b-1}T(x),\quad
 T(x)=\frac1{d-1}+x+\frac{B_{b+1}}{B_b}x^2+\cdots+
 f_c\frac{B_{c-1}}{B_b}x^M
\]
for \(M\ge2\). For \(M=1\) this is a positive-coefficient linear polynomial with constant \(1/(d-1)\) and last coefficient \(f_c\); Section 1 already excludes it. For \(M=2\), the discriminant of \(T\) is strictly positive, since its quadratic coefficient is \(d(d-b-1)/((b+2)(d-1))\), and
\[
 (b+2)(d-1)^2-4d(d-b-1)=(b-2)d^2+2bd+b+2>0.
\]
Every root is real and therefore impossible as a common root.

For the remaining case \(b\ge3,M\ge3\), put
\[
 N=b(d-1),\quad D=d(d-b+1),\quad E=(d-1)N-D,\quad r_*=\frac N E.
\]
Thus \(r_*=R/((d-1)R-1)\). Also set \(R_0=(b+1)/(d-b-1)\), \(R_2=(b+2)/(d-b-2)\) and
\[
 u=\frac{d-b-1}{b+1},\quad
 v=u\frac{d-b-2}{b+2},\quad
 w=v\frac{d-b-3}{b+3},\quad
 f=\frac{d(b+2)}{(b+3)(d-1)}.
\]
The following strict inequalities hold for real \(d>b+3\):
\[
 E>0,\quad r_*<R_0,\quad R+r_*<R_2,\qquad
 \frac1{d-1}-r_*+u r_*^2-vf r_*^3+w r_*^4<0. \tag{1}
\]
For an exact coefficient certificate, set \(B=b-3\ge0,\ H=d-b-3>0,\ C=(b+1)(b+2)(b+3)\). The four corresponding positive cleared numerators are
\[
\begin{aligned}
 &E,\\
 &(b+1)E-(H+2)N,\\
 &(b+2)DE-(H+1)N(D+E),\\
 &-CE^4+N(d-1)CE^3-(H+2)N^2(d-1)(b+2)(b+3)E^2\\
 &\quad +(H+2)(H+1)d(b+2)N^3E-(H+2)(H+1)H(d-1)N^4 .
\end{aligned}
\]
Upon \(b=B+3,\ d=B+H+6\), these have respectively 9, 12, 20, 90 nonzero monomials, all strictly positive integer coefficients, constant coefficients respectively 51, 174, 4995, 216794880. The final denominator is \((d-1)CE^4>0\). The explicit expansions and all four integer inequalities are kernel-checked in [ScherbakAOne94.lean](../sims/ScherbakAOne94.lean). The polynomial expansions also prove positivity for nonnegative real variables.

Write \(T=\sum_{j=0}^M\alpha_j x^j\). For \(j\ge1\), its consecutive ratios are increasing except that the last ratio can only increase further by \(f_c^{-1}\); they are at least \(R_0\). At \(x=-r_*\), the absolute term sizes for \(j\ge1\) decrease strictly by (1). The coefficient at degree three is at least \(vf\) (equal if \(M=3\)), and at degree four is at most \(w\) (zero if \(M=3\)). Any subsequent alternating tail, starting at degree five with a negative term, has sum at most zero. Hence the quartic inequality in (1) gives \(T(-r_*)<0<T(0)\). There is a real root \(-r\) with \(0<r<r_*\).

Factor \(T=(x+r)Q\), with \(Q=\sum_{j=0}^{M-1}q_j x^j\). Starting at \(q_{M-1}=\alpha_M>0\), backward coefficient comparison yields \(q_j=\alpha_{j+1}-r q_{j+1}\) and inductively \(0<q_j\le\alpha_{j+1}\), since \(r<r_*<R_0\le\alpha_{j+1}/\alpha_{j+2}\). For every \(1\le j\le M-2\),
\[
 \frac{q_j}{q_{j+1}}
 =\frac{\alpha_{j+1}}{q_{j+1}}-r
 \ge\frac{\alpha_{j+1}}{\alpha_{j+2}}-r
 \ge R_2-r>R.
\]
For \(j=0\), use \(\alpha_0=rq_0=1/(d-1)\), \(\alpha_1=q_0+rq_1=1\). Positivity of \(q_1\) gives \((d-1)r>1\), and
\[
 \frac{q_0}{q_1}=\frac{r}{(d-1)r-1}>
 \frac{r_*}{(d-1)r_*-1}=R,
\]
since this function is strictly decreasing on \(r>1/(d-1)\). Enestrom--Kakeya therefore gives \(|z|>R\) for every root \(z\) of \(Q\). Every root of \(F_b\) has \(|z|\le R\), so any common root of \(F_b,F_c\) must equal \(-r\), which is real and excluded by the real-root theorem. This establishes all \(a=1\), including arbitrary gaps, without finite enumeration.

## 3. Small middle index and general degree restriction

For \(b=3\) the only not-yet-excluded first index is \(a=2\). Their adjacency forces \(\beta=(d-3)/3\). In Section 1 the first weighted block is
\[
 3+2d x+\binom d2 x^2 .
\]
Its two roots either are real (excluded by the real theorem) or are conjugates of modulus \(\sqrt{6/(d(d-1))}\). The middle singleton at index 3 has zero coefficient, but the third block, after removing its monomial, has positive weights \((j-3)\binom dj,\ j=4,\dots,c\). If it is constant, no root. Otherwise its minimum adjacent ratio is \(5/(2(d-4))\), strictly larger than \(\sqrt{6/(d(d-1))}\) for \(d>c\ge5\); squaring gives \(25d(d-1)>24(d-4)^2\), immediate for \(d>5\). No common complex root.

For arbitrary \(a\ge1\), set \(L=b-a,\ M=c-b\), and \(P_{ij}(t)=\sum_{h=i}^{j-1}B_h t^{j-1-h}\). The affine recurrence implies
\[
 (B_b-B_a t^L)S_a-P_{ab}=B_b(S_a-S_b),\quad
 (B_c-B_b t^M)S_b-P_{bc}=B_c(S_b-S_c).
\]
Consequently the monic gcd \(G=\gcd(S_b-S_a,S_c-S_b)\) divides
\[
 P_{ab}(B_c-B_b t^M)-P_{bc}(B_b-B_a t^L).
\]
The two highest-degree terms, of degree \(L+M-1\), cancel, and the constant is \(B_{b-1}B_c-B_{c-1}B_b\ne0\) by strict increase of \(j/(d-j)\). It also divides \((B_c-B_b t^M)S_a-P_{bc}\), of degree \(a+M-1\). Thus
\[
 \deg G\le\min(b-1,L+M-2,a+M-1),
\]
and \(\deg G\) is even by the real theorem. These constraints supplement the earlier p-adic degree bounds.

### A bounded-degree exact target for the remaining rank-three cases

For first index \(a=2\) and last gap \(M=2\), with integer \(d\), the general gcd bound is at most 3. Since no real common root is possible, any nonconstant gcd over \(\mathbb Q[t]\) has degree exactly 2. In particular it must divide the cubic
\[
 K(t)=D t^3+D(d-1)t^2+(D B_2-A)t+\frac{bd(d-1)(d-b-1)}2,
\quad D=(b+1)(b+2),\quad A=(d-b-1)(d-b-2).
\]
Indeed \(S_2=(t+d-1)/B_2\); substituting into the final-gap relation \((B_{b+2}-B_b t^2)S_2-(B_b t+B_{b+1})\) and clearing \(-D B_2/B_b\) gives the displayed expression. Therefore a counterexample in this slice requires a rational root of \(K\), with reduced numerator dividing \(bd(d-1)(d-b-1)/2\) and denominator dividing \(D\). A cubic irreducibility theorem in this slice would exclude it uniformly without computing the high-degree first difference. This is a necessary-condition reduction, not a proof of universal irreducibility.

## Formal evidence and limitations

Eight named strict local Lean declarations PASS (four expansion identities plus four universal positivity inequalities); standard kernel axioms only, no sorry or native_decide. Source blob 2abbf9942e8364304ebe74d20d8172ee0697ef9e, exact local/remote byte match. CI push 15fb58c19c05841d35fbe4aacbf26a064aa977ac; [SHA-matched run 49548656757](https://github.com/FlareZ123/sniper/actions/runs/49548656757), queued at submission. The complex root-separation, real-root dependence, and flag bridge are analytical, not fully Lean formalized. Independent mathematical review is required. General nonreal triple equality remains open.
