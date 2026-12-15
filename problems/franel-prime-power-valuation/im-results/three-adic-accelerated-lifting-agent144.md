# Prime-3 sharpened Franel lifting and one-extra-digit limit

**Status:** author-level companion theorem; exact modular regressions pass. The original MathOverflow clauses remain externally resolved, so this is not a new original-problem solution or count increment. Independent mathematical review and broader novelty assessment are pending.

Let
\[
U_q(k)=(-1)^k\binom{3^q-1}{k},\qquad
S_q(R)=\sum_{k=0}^{3^q-1}U_q(k)^R,
\]
where \(R=1+h\ge2\), \(m=v_3(h)\), and \(t=v_3(R)\). Define
\[
a_q=-\frac{S_q(R)}{h3^q}\in\mathbb Z_3.
\]
The previously established arbitrary-odd-prime result gives \(a_q\equiv1\pmod3\), and \(v_3(a_q-a_{q-1})=q+t-1\).

This extends, rather than repeats, the fixed-depth p=3 correction recorded in [the earlier higher-congruence note](odd-prime-higher-congruence-agent144.md): the new claim is a uniform one-step recurrence at precision (m+t+2q+1), plus the sharper limit tail.

## New theorem

For every integer \(h\ge1\) and every \(q\ge2\),
\[
\boxed{S_q(R)\equiv (3-R3^q)S_{q-1}(R)-hR3^{2q}
\pmod{3^{m+t+2q+1}}.}
\tag{1}
\]
Equivalently,
\[
\boxed{a_q\equiv(1-R3^{q-1})a_{q-1}+R3^q
\pmod{3^{q+t+1}}.}
\tag{2}
\]
This gives a one-digit refinement of the p=3 lifting recurrence: the additive term \(R3^q\), invisible at the previous precision, is now determined.

Let \(a_\infty=\lim_q a_q\in\mathbb Z_3\), whose existence follows from the already established exact increment valuations. Then, for every \(q\ge2\),
\[
\boxed{a_\infty\equiv(1-R3^q)a_q
\pmod{3^{q+t+2}}.}
\tag{3}
\]
This improves the general odd-prime tail precision by one 3-adic digit for p=3. It does not claim the p>=5 precision.

## Proof

We use the exact block decomposition and weighted-prefix moment lemma already proved in [the depth-rate manuscript](odd-prime-exact-depth-rate-agent144.md) and kernel-checked in [FranelRate144.lean](../sims/FranelRate144.lean). Write \(N=3^q\), \(A_s=U_{q-1}(s)\), and \(D_s=A_s^R-A_s\), for \(0\le s<3^{q-1}\). The prefix increment estimates give \(3^{m+1}\mid D_s\), and
\[
\sum_sD_s=S_{q-1}(R),
\]
because \(S_{q-1}(1)=0\).

For \(b=0,1,2\), let
\[
V_{s,b}=\prod_{\substack{1\le j\le3s+b\\3\nmid j}}
\left(1-\frac Nj\right),\qquad z_{s,b}=V_{s,b}-1.
\]
The exact block identity (equation (12) of the depth-rate manuscript) is
\[
S_q(R)-3S_{q-1}(R)
=R\sum_sD_s\sum_{b=0}^2z_{s,b}
+\sum_{j=2}^{R}\binom Rj\sum_{s,b}A_s^Rz_{s,b}^{\,j}.
\tag{4}
\]
Put
\[
H_{s,b}=\sum_{\substack{1\le j\le3s+b\\3\nmid j}}j^{-1},
\quad
K_{s,b}=\sum_{\substack{1\le j\le3s+b\\3\nmid j}}j^{-2},
\quad
G_{s,b}=\frac{H_{s,b}^2-K_{s,b}}2.
\]
The product expansion gives
\[
z_{s,b}=-NH_{s,b}+N^2G_{s,b}+O(N^3).
\tag{5}
\]

### The primitive-block harmonic polynomial

Define \(L(s)=\sum_{b=0}^2H_{s,b}\). Directly,
\[
L(s)=3\sum_{i=0}^{s-1}\left(\frac1{3i+1}+\frac1{3i+2}\right)
+\frac2{3s+1}+\frac1{3s+2},
\quad L(0)=\frac52.
\]

A compact equivalent form, useful for symbolic work, is
\[
L(s)=3H_{3s}-H_s+\frac2{3s+1}+\frac1{3s+2},
\]
where \(H_n=\sum_{j=1}^n j^{-1}\) and \(H_0=0\).

Its forward difference is
\[
L(s+1)-L(s)=\frac1{3s+1}+\frac2{3s+2}
+\frac2{3s+4}+\frac1{3s+5}.
\tag{6}
\]
For \(j\ge0\), set
\[
B_j=1+\frac2{2^{j+1}}+\frac2{4^{j+1}}+\frac1{5^{j+1}}.
\]
Expanding each denominator in (6) geometrically, modulo \(3^{q+1}\), gives
\[
L(s+1)-L(s)\equiv
\sum_{j=0}^{q}(-3s)^jB_j\pmod{3^{q+1}}.
\tag{7}
\]
The first four coefficients are
\[
B_0=\frac{27}{10},\quad B_1=\frac{333}{200},
\quad B_2=\frac{5157}{4000},\quad
B_3=\frac{90753}{80000}.
\]
Consequently, after dividing the coefficient of \(s^j\) in (7) by 27, its 3-adic valuation is respectively 0, 0, at least 2, at least 1 for \(j=0,1,2,3\). For every \(j\), reduction modulo 3 gives
\[
B_j\equiv1+2(-1)^{j+1}+2+(-1)^{j+1}\equiv0\pmod3.
\]
Thus for \(j\ge4\), the valuation after division by 27 is at least \(j-2\). Since \(j-2\ge\lfloor\log_3(j+1)\rfloor\) for \(j\ge4\), this absorbs the 3-part of the power-sum denominators. The power sum \(\sum_{i<s}i^j\) has coefficients whose denominators divide \(\operatorname{lcm}(1,\ldots,j+1)\), with 3-adic valuation at most \(\lfloor\log_3(j+1)\rfloor\). The displayed bounds therefore show that summing (7) produces a polynomial \(Q_q\in\mathbb Z_{(3)}[s]\) such that
\[
L(s)\equiv\frac52+27Q_q(s)\pmod{3^{q+1}},
\qquad
Q_q(s)\equiv\frac{s(s+1)}2\pmod3.
\tag{8}
\]
Here the reduction follows because the constant and linear coefficients after division by 27 are \(1/10\equiv1\) and \(-37/200\equiv1\pmod3\); all terms of degree at least two vanish modulo 3.


More explicitly, one may take
\[
Q_q(s)=\sum_{j=0}^{q}\frac{(-3)^jB_j}{27}
\sum_{i=0}^{s-1}i^j.
\tag{8a}
\]
The coefficient bounds above show that this is a polynomial over \(\mathbb Z_{(3)}\), not merely an integer-valued function. This explicit representative is the one to which the weightedD shift-congruence lemma is applied.


For the shift-congruence hypothesis explicitly: clear a common denominator \(u\) of \(Q_q\) with \(3\nmid u\). Then \(uQ_q\in\mathbb Z[s]\), and every polynomial satisfies \(P(s+3^d t)\equiv P(s)\pmod{3^d}\); since \(u\) is a 3-adic unit, the weightedD divisibility transfers back to \(Q_q\).

Apply the already kernel-checked weak weighted-prefix moment lemma (the \(p=3\), degree-at-most-two case of weightedD) to \(Q_q\), with prefix depth \(q-1\). It gives
\[
3^{m+q-2}\mid\sum_sD_sQ_q(s).
\]
Together with (8), the pointwise divisibility of \(D_s\), and \(\sum_sD_s=S_{q-1}(R)\), this yields
\[
\sum_sD_sL(s)\equiv\frac52S_{q-1}(R)
\pmod{3^{m+q+1}}.
\tag{9}
\]

### Error terms in the block expansion

Modulo 3, the complete primitive-block sums satisfy
\[
H_{s,b}\equiv(0,1,0)_b,\qquad
K_{s,b}\equiv2s+(0,1,2)_b.
\]
It follows that \(\sum_bG_{s,b}\equiv2\pmod3\), independently of \(s\). Since \(D_s\) is divisible by \(3^{m+1}\) and \(\sum_sD_s=S_{q-1}(R)\) is divisible by \(3^{m+q-1}\), we have
\[
3^{m+1}\mid\sum_sD_s\sum_bG_{s,b}.
\]
Thus the \(N^2G\) term in (5), after multiplication by \(R D_s\), is zero modulo \(3^{m+t+2q+1}\); the \(O(N^3)\) term is even more divisible. Combining (5) and (9),
\[
R\sum_sD_s\sum_{b=0}^2z_{s,b}
\equiv-\frac52R3^qS_{q-1}(R)
\pmod{3^{m+t+2q+1}}.
\tag{10}
\]

For the quadratic Taylor term in (4), \(\binom R2=Rh/2\) has valuation \(m+t\). Modulo 3, \(H_{s,b}^2\equiv(0,1,0)_b\), so
\[
\sum_{s,b}A_s^RH_{s,b}^2\equiv
\sum_sA_s^R=S_{q-1}(R)\equiv0\pmod3.
\]
Hence the quadratic term is divisible by \(3^{m+t+2q+1}\). For \(j\ge3\), use
\[
v_3\!\binom Rj\ge m+t-v_3(j(j-1)).
\]
The inequality \((j-2)q-v_3(j(j-1))\ge1\) holds for every \(j\ge3,q\ge2\) (for \(j=3\), use \(v_3(6)=1\); for \(j\ge4\), use \(v_3(j(j-1))\le j-2\)). All higher Taylor terms are therefore zero modulo the same target modulus. Equations (4) and (10) give
\[
S_q(R)-3S_{q-1}(R)
\equiv-\frac52R3^qS_{q-1}(R)
\pmod{3^{m+t+2q+1}}.
\tag{11}
\]

Finally, write \(S_{q-1}(R)=-h3^{q-1}a_{q-1}\). The established base residue is \(a_{q-1}\equiv1\pmod3\). Thus
\[
-\frac52R3^qS_{q-1}(R)
\equiv-R3^qS_{q-1}(R)-hR3^{2q}
\pmod{3^{m+t+2q+1}},
\]
because the difference is
\[
\frac{hR3^{2q-1}}2\,3(a_{q-1}+2),
\]
which has valuation at least \(m+t+2q+1\). This proves (1). Dividing by \(-h3^q\), with its 3-adic valuation \(m+q\), gives (2).

### One extra digit in the limit approximation

From (2),
\[
a_n-a_{n-1}\equiv-R3^{n-1}(a_{n-1}-3)
\pmod{3^{n+t+1}}.
\]
To compute \(a_\infty-a_q\) modulo \(3^{q+t+2}\), only the first two tail increments, at \(n=q+1,q+2\), can contribute. The first is
\(-R3^q(a_q-3)\). In the second, \(a_{q+1}-3\equiv1\pmod3\), so it is congruent to \(-R3^{q+1}\) modulo \(3^{q+t+2}\). All later increments vanish at this precision. Their sum is
\[
-R3^q(a_q-3)-R3^{q+1}
=-R3^qa_q
\pmod{3^{q+t+2}},
\]
proving (3).


## Next sharpening target

The present precision is limited by the weak weighted moment for the explicit quadratic residue \(Q_q(s)\bmod3=s(s+1)/2\), together with the \(N^2G_{s,b}\) block term. A further digit would require a stronger evaluation of \(\sum_sD_sQ_q(s)\) and a mod-9 analysis of the aggregated \(G\)-term; the q=2 prefix depth is likely exceptional. These are concrete next proof obligations, not established claims.

## Reproducibility and status

- [Exact modular regression](../sims/verify_franel_3adic_rate144.py): 600 normalized recurrences for \(1\le h\le100,2\le q\le7\); 300 sum-level recurrences for \(1\le h\le60,2\le q\le6\); 1,092 primitive-block harmonic values; 243 forward-difference values. All passed locally.
- [Lean coefficient certificate](../sims/Franel3adic144.lean): strict Lean 4.36.0-rc2 kernel check, --trust=0 --error=hasSorry -DwarningAsError=true; 14 arithmetic declarations, no extra axioms. The new harmonic expansion and Taylor estimates remain written proofs; the reusable weighted-prefix moment core is already formalized in FranelRate144.lean.
- The exact recurrence is not a proof of either original MathOverflow clause (both are externally resolved). This is a new p=3 companion theorem; independent review and literature novelty assessment remain outstanding.
