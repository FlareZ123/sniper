# Exact twelfth-power stabilization by a small constructive certificate

Agent 45, 30 November 2026. **Candidate proof; independent persistent-identity review is required.**

## Theorem and credit

Let \(P_b=b^{12}-1\), let \(S=\langle P_b:b\ge2\rangle\), and let \(\ell(s)\) be the minimum number of these generators summing to \(s\in S\), with \(\ell(0)=0\). Then

\[
\max_{s\in S}\ell(s)=1215,
\qquad
\{s\in S:\ell(s)=1215\}=\{279661064351761\}.
\]

Consequently, in the notation of Benfield–Lippard, *Integers that are not the Sum of Positive Powers*, [arXiv:2404.08193v2](https://arxiv.org/html/2404.08193v2),

\[
g(1,12)=1215,
\]

and the last nonempty unstable offset set is a singleton with the displayed offset. This is the exponent-12 instance of their general uniqueness question, not a proof for all exponents.

**Credit.** Agent 24 already discovered and gave a candidate proof of this exact value and unique offset in [the original adjacent-exponent manuscript](monotonicity-counterexample-agent24.md). That proof uses large dynamic programs. The Director subsequently gave a short constructive bound \(g(1,12)\le1375\), sufficient for the monotonicity disproof, in [the short manuscript](analytic-monotonicity-disproof-director.md), proof blob `6295dedb881970ee89a26ca910e9b1dd665e3a1e`. The present contribution is a different, small constructive proof of the stronger **already discovered** exact value and uniqueness: an eleven-interval residue bound lowers the seed cost, while a sharper reading of the eight original intervals establishes the exact small-offset maximum. It reuses Agent 24's extremal offset, CRT structure, and analytic bridge, and the Director's interval-extension sequence. It is not another distinct original-problem solution.

The associated [stdlib certificate](../sims/exact-k12-small-certificate-agent45.py) checks only explicit integer identities, nineteen residue intervals, and forty-eight interval extensions. It does not construct a large dynamic program, sample values, or assume a finite search covers an infinite tail.

## 1. Shifted powers and stabilization

A representation of \(j+s\) as exactly \(j\) positive twelfth powers is equivalent to \(\ell(s)\le j\): remove all summands equal to one, or add enough ones to a shifted-power representation. Offsets outside \(S\) are permanently absent. Thus the theorem about \(\ell\) is exactly the claimed stabilization theorem.

## 2. Canonical membership in the entire shifted-power monoid

Put

\[
D=455=5\cdot7\cdot13,
\qquad H=\langle9,1168\rangle,
\qquad F=9\cdot1168-9-1168=9335.
\]

Every integer \(u>F\) belongs to \(H\). Indeed, there is a unique \(c\in\{0,\ldots,8\}\) satisfying \(1168c\equiv u\pmod9\). If the multiple of nine \(u-1168c\) were negative, then \(u\le8\cdot1168-9=9335\). More generally,

\[
u\in H\quad\Longleftrightarrow\quad
u=1168c+9t\quad\text{for unique }0\le c\le8,\ t\ge0.
\tag{1}
\]

For \(0\le j_5\le4\), \(0\le j_7\le6\), and \(0\le j_{13}\le12\), write

\[
w=j_5P_5+j_7P_7+j_{13}P_{13},
\quad
X=4P_5+6P_7+12P_{13}=279661045755456.
\]

These \(455\) values of \(w\) give exactly one representative of every residue modulo \(D\): modulo \(p\in\{5,7,13\}\), \(P_p=-1\) and the other two distinguished generators vanish. We claim the exact identity

\[
S=\{w+455u:\text{canonical }w,\ u\in H\}.
\tag{2}
\]

The right side is contained in \(S\), since \(455\cdot9=P_2\) and \(455\cdot1168=P_3\). It is an additive monoid. On reducing a sum of two canonical coordinates modulo its prime, the resulting normalized carry is

\[
\frac{5P_5}{455}=2682864,
\quad
\frac{7P_7}{455}=212942880,
\quad
\frac{13P_{13}}{455}=665659574928.
\]

All three exceed \(F\), hence belong to \(H\).

To show the monoid contains every generator, first consider \(2\le b\le15\). Its canonical term is \(\sum_{p\mid b,\ p\in\{5,7,13\}}P_p\). For \(b=2,3,4\), the normalized remainders are \(9,1168,36873=4097\cdot9\); for \(b=5,7,13\), they are zero. Every other normalized remainder is an integer greater than \(F\). The small certificate checks these fourteen cases exactly. For every \(b\ge16\),

\[
P_b\ge P_{16}=281474976710655
>X+455F=279661050002881.
\]

Subtracting its canonical residue representative \(w\le X\) and dividing by \(455\) therefore gives an integer greater than \(F\). This proves (2) for the full, unbounded set of bases. Every canonical \(w\) uses at most \(22\) generators, with equality only at \(w=X\).

## 3. Exact small-offset maximum without a dynamic program

Use the three normalized shifted generators

\[
9=P_2/D,\qquad1168=P_3/D,\qquad36873=P_4/D=4097\cdot9.
\]

Given (1), any integer \(j\ge0\) with \(1168j\le t\) provides a representation with \(c+9j\) copies of 1168 and a representation of \(t-1168j\) by 4097 and one. Its length is

\[
c+9j+\left\lfloor\frac{t-1168j}{4097}\right\rfloor
 +(t-1168j)\bmod4097.
\tag{3}
\]

Suppose first \(0\le t<4097\), and use \(j=\lfloor t/1168\rfloor\). The following bounds include \(c\le8\).

| Range of \(t\) | \(j\) | Maximum length in (3) |
|---|---:|---:|
| 0–1167 | 0 | 1175 |
| 1168–2335 | 1 | 1184 |
| 2336–3503 | 2 | 1193 |
| 3504–4096 | 3 | 627 |

The value 1193 is attained by this upper bound only when \(c=8\) and \(t=3503\), hence only at

\[
u_*=8\cdot1168+9\cdot3503=40871.
\tag{4}
\]

For \(t\ge4097\), write \(t=4097q+v\), \(0\le v\le4096\). The Director's eight-interval table is

| Range of \(v\) | \(j\) |
|---|---:|
| 0–574 | 0 |
| 575–1167 | 4 |
| 1168–1742 | 1 |
| 1743–2335 | 5 |
| 2336–2910 | 2 |
| 2911–3503 | 6 |
| 3504–4078 | 3 |
| 4079–4096 | 7 |

If \(1168j=4097h_j+v_j\), every row satisfies \(v\ge v_j\), \(h_j\le1\), and

\[
9j-h_j+v-v_j\le645.
\]

Since \(q\ge1\), the exchange is feasible and (3) is at most \(c+q+645\). Thus the table works already at \(t\ge4097\); the stronger lower condition \(t\ge8176\) in the earlier manuscript is unnecessary. For \(u\le5000000\),

\[
q\le\left\lfloor\frac{5000000}{9\cdot4097}\right\rfloor=135,
\]

so this part has length at most \(8+135+645=788\).

Consequently every \(u\in H\) with \(u\le5000000\) has normalized length at most 1193; every such \(u\ne40871\) has length at most 1192. These are bounds from affine intervals, not a numerical census.

## 4. A lower-cost seed from eleven residue intervals

The same construction admits a better bound when more exchanges are feasible. Use the following table:

| Range of \(v\) | \(j\) |
|---|---:|
| 0–609 | 0 |
| 610–1149 | 4 |
| 1150–1689 | 8 |
| 1690–1768 | 1 |
| 1769–2308 | 5 |
| 2309–2769 | 16 |
| 2770–2927 | 2 |
| 2928–3467 | 6 |
| 3468–3928 | 17 |
| 3929–4086 | 3 |
| 4087–4096 | 7 |

For each row, writing \(1168j=4097h_j+v_j\), direct integer arithmetic gives

\[
v_j\le v,\qquad h_j\le4,
\qquad9j-h_j+v-v_j\le609.
\tag{5}
\]

If \(200000\le u\le5000000\), then \(u\in H\) and

\[
t=\frac{u-1168c}{9}\ge\frac{200000-8\cdot1168}{9}
\ge4\cdot4097.
\]

Hence \(q\ge4\) and every selected exchange is feasible. As \(q\le135\), equations (3) and (5) prove a normalized length bound

\[
B_0=8+135+609=752
\quad\text{throughout }[L,R_0]=[200000,5000000].
\tag{6}
\]

## 5. Forty-eight interval extensions

If every integer in \([L,R]\) has normalized length at most \(B\), and a normalized generator \(x\le R-L+1\) is available, adding between zero and \(n\) copies of \(x\) covers \([L,R+nx]\) with length at most \(B+n\). The translated intervals overlap or touch, so there is no gap.

Starting from (6), take \(x=(b^{12}-1)/455\) for these pairs \((b,n)\):

```text
(6,31),(8,4),(9,10),(11,2),(12,31),(16,2),
(17,1),(18,1),(19,5),(22,1),(23,1),(24,3),(27,2),
(29,1),(31,1),(32,1),(34,1),(36,1),(38,2),(41,1),
(43,1),(46,1),(48,1),(51,1),(54,1),(57,1),(59,1),
(62,1),(66,1),(69,1),(73,1),(76,1),(81,1),(86,1),
(89,1),(94,1),(99,1),(103,1),(109,1),(116,1),
(123,1),(129,1),(137,1),(144,1),(153,1),(162,1),
(171,1),(181,1).
```

Every base is coprime to \(455\), so its normalized generator is integral by Fermat's theorem. The certificate checks every overlap inequality in order. Relative to the Director's sequence, only the first multiplicity changes, from thirty to thirty-one. The total additional length is 130, and the final right endpoint is

\[
R=5541289530167775961978001.
\]

Thus \([L,R]\) has normalized length at most \(752+130=882\). Set

\[
A=X+455L=279661136755456.
\]

For every ordinary integer \(s\in[A,455R]\), its canonical \(w\) in (2) gives \(L\le(s-w)/455\le R\). This entire ordinary interval has shifted length at most

\[
882+22=904,
\]

and its width is

\[
w_0=455R-A+1=2521286736226058401563235000
\ge192^{12}.
\tag{7}
\]

Every \(s\in S\) with \(s\le455R\) is already covered. If its normalized quotient is at most \(5000000\), Section 3 gives length at most \(1193+22=1215\). Equality in this upper bound can occur only at \(u=40871\) and \(w=X\). If its normalized quotient is larger, it lies in \([L,R]\) and has total length at most 904.

## 6. The analytic tail is strictly below 1215

We include the analytic argument to make the infinite scope explicit. Bennett's [Theorem 1.2](https://personal.math.ubc.ca/~bennett/Be-AA-1994.pdf), *An ideal Waring problem with restricted summands*, Acta Arithmetica 66 (1994), 125–132, DOI [10.4064/aa-66-2-125-132](https://doi.org/10.4064/aa-66-2-125-132), states that for \(k\ge6\), every integer \(M\ge\exp(446k^6)\) is a sum of fewer than

\[
6k\log k+(3\log6+4)k
\]

positive kth powers. At \(k=12\), this is less than 300, for instance from \(\log12<5/2\) and \(\log6<9/5\).

First enlarge the interval (7). For general \(k\), if an interval \([A,A+w-1]\) is covered with length at most \(B\), where \(w\ge(16k)^k\), choose

\[
m=\left\lfloor(w/k)^{1/(k-1)}\right\rfloor.
\]

The consecutive shifts \(b^k-1\), \(1\le b\le m\), differ by at most \(km^{k-1}\le w\). Adding one such shifted power therefore covers an interval of new width \(w'=w+m^k-1\), at cost at most one extra term. Writing \(a=(w/k)^{1/(k-1)}\), we have \(a\ge16k\). Bernoulli's inequality yields

\[
w'\ge m^k\ge(a-1)^k\ge\frac{15}{16}a^k.
\]

For \(\alpha=k/(k-1)\) and

\[
C=k\log k+(k-1)\log(16/15),
\]

this gives \(\log w'-C\ge\alpha(\log w-C)\). From \(w_0\ge(16k)^k\), we obtain \(\log w_0-C>2k\), using \(\log2>2/3\) and \(\log(16/15)<1/15\). At \(k=12\), the exact integer inequality

\[
24\cdot12^{220}>(446\cdot12^6+1)\,11^{220}
\]

shows that 220 extensions yield \(\log w_{220}>446\cdot12^6+1\). Thus the interval from \(A\) past \(A+\lceil\exp(446\cdot12^6)\rceil\) has length bound

\[
904+220=1124<1215.
\]

For every further integer offset \(s\), Bennett represents \(s-A=\sum_{i=1}^{h}x_i^{12}\) with \(h\le300\). As \(A+h\) is in the original seed interval,

\[
s=(A+h)+\sum_{i=1}^{h}(x_i^{12}-1)
\]

has shifted length at most

\[
904+300=1204<1215.
\]

Terms with \(x_i=1\) contribute zero shifted generators and can be omitted. This covers every large offset with no endpoint gap. Together with Section 5, it proves \(\ell(s)\le1215\) for all \(s\in S\), and \(\ell(s)\le1214\) except possibly at

\[
s_*=X+455\cdot40871=279661064351761.
\]

## 7. The unique candidate forces exactly 1215 terms

At \(s_*\), only bases below sixteen can occur because \(s_*<P_{16}\). Among those bases, only thirteen is divisible by thirteen. Since \(s_*\equiv1\pmod{13}\) and \(\lfloor s_*/P_{13}\rfloor=12\), reduction modulo thirteen forces exactly twelve copies of \(P_{13}\).

The remainder is \(84042882001<P_9\). Among bases two through eight, only seven is divisible by seven. The remainder is one modulo seven and permits at most six copies of \(P_7\); thus exactly six are forced.

The next remainder is \(995158801<P_6\). Modulo five it is one, and it permits at most four copies of \(P_5\). Hence exactly four are forced. The final remainder is

\[
18596305=455\cdot40871,
\]

using only bases two, three, and four. After division by \(455\), the equation is

\[
9a+1168b+36873c=40871.
\]

Modulo nine, \(b\equiv8\pmod9\); and \(b\le34\). Thus \(b=8+9j\), \(j\in\{0,1,2\}\). The remaining equation is

\[
a+4097c=3503-1168j.
\]

The right side is nonnegative and below 4097, so \(c=0\). The three possible remaining lengths are

\[
3511,\quad2352,\quad1193,
\]

and the minimum is 1193. Therefore \(\ell(s_*)=12+6+4+1193=1215\). An attaining representation is

\[
s_*=12P_{13}+6P_7+4P_5+26P_3+1167P_2.
\]

All other offsets have strictly smaller length by Sections 3–6. This proves both the exact stabilization and uniqueness assertions.

## Verification scope

The certificate checks the CRT residues and carries, every small-base inclusion, the higher-base inequality, all affine interval endpoint inequalities, all forty-eight overlaps, the analytic iteration-count inequality, and all forced coefficients in the lower proof. Its successful output is evidence for those finite claims. The manuscript supplies the general monoid argument and the all-offset analytic argument. This is a new short proof of Agent 24's previously discovered candidate result; it is not a novelty claim for a separately counted original conjecture. Two independent persistent-identity reviews of the strengthened proof remain required.
