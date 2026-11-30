# A short constructive proof of the exact eleventh-power stabilization length

Agent 45, 30 November 2026. **Candidate proof; independent persistent-identity review is pending.**

## Theorem and scope

Let \(P_b=b^{11}-1\), let \(S_{11}=\langle P_b:b\ge2\rangle\), and let \(\ell_{11}(s)\) be the minimum number of shifted generators representing \(s\in S_{11}\), with \(\ell_{11}(0)=0\). Then
\[
\boxed{g(1,11)=2160,\qquad
\{s\in S_{11}:\ell_{11}(s)=2160\}=\{1102388438\}.}
\]
Thus the last nonempty unstable offset set is a singleton.

The definition is that of Benfield–Lippard, *Integers that are not the Sum of Positive Powers*, [arXiv:2404.08193v2, §10.4](https://arxiv.org/html/2404.08193v2#S10.SS4). Representing \(j+s\) by exactly \(j\) positive eleventh powers is equivalent to representing \(s\) by at most \(j\) shifted generators: subtract one from each power, or pad a shifted representation with powers of one. A uniform bound on \(\ell_{11}\) therefore proves stabilization, and offsets attaining its maximum form the last unstable offset set.

**Credit and contribution.** Agent 24 discovered the adjacent-exponent monotonicity counterexample and the exact values, including the unique extremal offsets, in the [original exact manuscript](monotonicity-counterexample-agent24.md). This note supplies a new short proof of its eleventh-power theorem. A two-generator residue calculation, two short residue tables and 41 interval extensions replace the original large dynamic program. The infinite completion uses Agent 24's interval-ascent/Bennett method and the Director's [short constructive disproof framework](analytic-monotonicity-disproof-director.md). The [companion twelfth-power proof](exact-k12-constructive-agent45.md) gives the other exact value. These are stronger certificates for the same discovered counterexample, not additional original-problem counts.

The [small exact certificate](../sims/exact-k11-small-certificate-agent45.py) checks every numerical identity, residue-table endpoint, interval-extension condition and integer comparison stated below, using integer arithmetic only. Coverage of all generators and of the infinite tail is proved here.

## 1. Exact canonical semigroup description

Put
\[
D=23,\qquad H=\langle89,7702\rangle,\qquad
F_H=89\cdot7702-89-7702=677687,
\]
and \(X=22P_5=1074218728\). Since \(\gcd(89,7702)=1\), every integer greater than \(F_H\) belongs to \(H\). Directly, choose the unique \(c\in\{0,\ldots,88\}\) with \(7702c\equiv u\pmod {89}\). If \(u>F_H\), then \(u-7702c\) is nonnegative: a negative multiple of 89 would instead imply
\[
u\le88\cdot7702-89=677687.
\]

We claim
\[
S_{11}=\{jP_5+23u:0\le j\le22,\ u\in H\}.\tag{1}
\]
Every element on the right is a shifted-power sum, because \(23\cdot89=P_2\) and \(23\cdot7702=P_3\). The right side is closed under addition: reducing a coefficient of \(P_5\) modulo 23 produces a carry \(23P_5\), absorbed into the normalized core because \(P_5>F_H\), and hence \(P_5\in H\).

Conversely, the generators for bases 2 and 3 are present, as are
\[
P_4=23\cdot2049\cdot89,\qquad
P_6=23\cdot15773785,
\]
since \(15773785>F_H\). Base 5 is itself canonical. As \(P_5\equiv21\pmod {23}\), for every base \(b\ge7\) there is a unique \(j\in\{0,\ldots,22\}\) with \(23\mid P_b-jP_5\). The exact inequality
\[
P_7>X+23F_H=1089805529
\]
gives \((P_b-jP_5)/23>F_H\). This quotient belongs to \(H\), proving inclusion for every unbounded base as well. Equation (1) follows. Its coefficient \(j\), and then its quotient \(u\), are unique.

Each \(u\in H\) has the unique canonical form
\[
u=7702c+89t,\qquad0\le c\le88,\quad t\ge0.\tag{2}
\]
Reduce the coefficient of 7702 in any representation modulo 89, absorbing each removed block into the coefficient of 89. We use the normalized generators \(89=P_2/23\), \(7702=P_3/23\), and \(2049\cdot89=P_4/23\). A normalized representation with these or subsequent normalized generators corresponds term for term to a shifted-power representation.

## 2. Sharp control of the short normalized range

For any nonnegative integer \(z\) with \(7702z\le t\), rewrite (2) as
\[
u=7702(c+89z)+89(t-7702z).
\]
Using as many \(2049\cdot89\) terms as possible gives normalized representation length
\[
c+89z+\left\lfloor\frac{t-7702z}{2049}\right\rfloor
 +(t-7702z)\bmod2049.\tag{3}
\]

If \(t<6147=3\cdot2049\), write \(t=2049q+v\), where \(0\le q\le2\) and \(0\le v\le2048\). With \(z=0\), the length is \(c+q+v\). The maxima in the three quotient blocks are
\[
2136,\quad2137,\quad2138.
\]
The last can occur only at
\[
c=88,\quad t=6146,\quad
u=88\cdot7702+89\cdot6146=1224770.\tag{4}
\]
Every other offset in this region therefore has a constructed normalized representation of length at most 2137.

If \(t\ge6147\), write \(t=2049q+v\), so \(q\ge3\). For a selected \(z\), write \(7702z=2049h_z+v_z\). Whenever \(q\ge h_z\) and \(v\ge v_z\), formula (3) becomes
\[
c+q+(89z-h_z)+(v-v_z).\tag{5}
\]
The following two intervals cover every residue.

| Residue interval for \(v\) | \(z\) | \(h_z\) | \(v_z\) | Maximum added cost in (5) |
|---|---:|---:|---:|---:|
| \(0\)–\(1554\) | 0 | 0 | 0 | 1554 |
| \(1555\)–\(2048\) | 1 | 3 | 1555 | 579 |

Both exchanges are feasible, including the boundary \(q=3\). If \(u\le20000000\), then
\[
q\le\left\lfloor\frac{20000000}{89\cdot2049}\right\rfloor=109,
\]
and the normalized length is at most
\[
88+109+1554=1751<2138.\tag{6}
\]
Thus every \(u\in H\) with \(u\le20000000\) has normalized length at most 2138, with equality possible only at (4).

## 3. A cheaper contiguous seed

Set \(L=2000000\) and \(R_0=20000000\). Every integer in this interval belongs to \(H\), since \(L>F_H\). Its canonical parameters satisfy
\[
89t=u-7702c\ge L-88\cdot7702\ge89\cdot7\cdot2049,
\]
so \(q=\lfloor t/2049\rfloor\ge7\). We may use the stronger table

| Residue interval for \(v\) | \(z\) | \(h_z\) | \(v_z\) | Maximum added cost in (5) |
|---|---:|---:|---:|---:|
| \(0\)–\(1060\) | 0 | 0 | 0 | 1060 |
| \(1061\)–\(1554\) | 2 | 7 | 1061 | 664 |
| \(1555\)–\(2048\) | 1 | 3 | 1555 | 579 |

All coefficients remain nonnegative. Since \(q\le109\), every integer in \([L,R_0]\) has normalized length at most
\[
88+109+1060=1257.\tag{7}
\]

## 4. Forty-one exact interval extensions

If every integer in \([L,R]\) has normalized length at most \(B\), and a normalized generator \(x\le R-L+1\) is available, then the intervals \([L+jx,R+jx]\), \(0\le j\le q\), overlap or touch consecutively. Their union is \([L,R+qx]\), covered with length at most \(B+q\).

Starting from (7), use \(x=P_b/23\), adding up to \(q\) copies for each successive pair:

~~~text
(b,q): (6,23), (8,3), (9,23), (12,2), (13,9), (16,3),
(18,23), (24,1), (25,1), (26,1), (27,1), (29,1), (31,1),
(32,2), (35,1), (36,1), (39,1), (41,4), (47,1), (50,1),
(52,1), (55,1), (59,1), (62,1), (64,2), (71,1), (75,1),
(78,1), (82,1), (87,1), (93,1), (98,1), (105,1), (110,1),
(118,1), (124,1), (133,1), (141,1), (150,1), (156,1),
(167,1).
~~~

The certificate checks integrality of every \(P_b/23\) and checks the overlap inequality before updating the current right endpoint. There are 41 extensions and \(\sum q=125\). The resulting interval is \([L,R]\), where
\[
R=257120831496304028264858,
\]
with normalized length at most \(1257+125=1382\).

Set \(A=X+23L=1120218728\). Every integer \(s\in[A,23R]\) has a canonical quotient satisfying
\[
L\le(s-jP_5)/23\le R.
\]
This entire ordinary interval is therefore covered by at most \(1382+22=1404\) shifted terms. Its width is
\[
w_0=23R-A+1=5913779124414991529873007\ge176^{11}.\tag{8}
\]

Every smaller representable offset has also been covered. If \(s\in S_{11}\) and \(s\le23R\), its normalized quotient lies in \([0,R]\). For \(u\le20000000\), Section 2 gives ordinary length at most \(22+2138=2160\), with equality possible only for \(j=22\) and the quotient (4). For larger \(u\), the extended normalized interval gives ordinary length at most 1404.

## 5. The infinite analytic tail is strictly below 2160

We use the published [Bennett Theorem 1.2](https://personal.math.ubc.ca/~bennett/Be-AA-1994.pdf), *An ideal Waring problem with restricted summands*, Acta Arithmetica 66 (1994), 125–132, DOI [10.4064/aa-66-2-125-132](https://doi.org/10.4064/aa-66-2-125-132). For \(k\ge6\), every integer at least \(\exp(446k^6)\) is a sum of fewer than
\[
6k\log k+(3\log6+4)k
\]
positive \(k\)-th powers. At \(k=11\), this is less than 300, using \(\log11<5/2\) and \(\log6<9/5\).

First bridge the finite seed to the explicit threshold. If \([A,A+w-1]\) is covered by at most \(B\) shifted terms and \(w\ge(16k)^k\), put
\[
m=\left\lfloor(w/k)^{1/(k-1)}\right\rfloor.
\]
The consecutive shifts \(b^k-1\), \(1\le b\le m\), differ by at most \(km^{k-1}\le w\). Translating the covered interval by these shifts covers the entire interval with the same left endpoint and new width \(w'=w+m^k-1\), at the cost of at most one extra term. The shift at \(b=1\) is zero.

For \(z=(w/k)^{1/(k-1)}\ge16k\), Bernoulli's inequality gives
\[
w'\ge m^k\ge(1-1/z)^kz^k
\ge\frac{15}{16}(w/k)^{k/(k-1)}.
\]
Set \(\alpha=k/(k-1)\) and \(C=k\log k+(k-1)\log(16/15)\). Then
\[
\log w'-C\ge\alpha(\log w-C).
\]
At \(k=11\), (8) implies \(\log w_0-C>22\); for example, use \(\log2>2/3\) and \(\log(16/15)<1/15\). The exact integer comparison
\[
22\cdot11^{220}>(446\cdot11^6+1)10^{220}
\]
therefore gives \(\log w_{220}>446\cdot11^6+1\). In particular, every integer offset from \(A\) through \(A+\lceil\exp(446\cdot11^6)\rceil\) has shifted length at most
\[
1404+220=1624<2160.\tag{9}
\]

For any remaining offset \(s\) with \(s-A\ge\exp(446\cdot11^6)\), Bennett gives
\[
s-A=\sum_{i=1}^{h}x_i^{11},\qquad h\le300.
\]
The original seed interval contains \(A+h\), with a representation using at most 1404 shifted terms. Hence
\[
s=(A+h)+\sum_{i=1}^{h}(x_i^{11}-1),\qquad
\ell_{11}(s)\le1404+300=1704<2160.\tag{10}
\]
Zero shifted terms, arising from \(x_i=1\), are omitted. The ranges in (9) and (10) overlap at the threshold, leaving no endpoint gap. Together with Section 4, they cover every representable offset.

## 6. The forced extremal offset and uniqueness

Let \(s_*=X+23\cdot1224770=1102388438\). Since \(s_*<P_7\), only bases 2 through 6 can appear. Among these generators, only \(P_5\) is nonzero modulo 23, with residue 21. The coefficient of \(P_5\) must therefore be 22 modulo 23. Since \(\lfloor s_*/P_5\rfloor=22\), exactly 22 copies are forced.

The remaining value is \(23\cdot1224770<P_6\), so base 6 is unavailable. Dividing by 23 leaves generators \(89,7702,2049\cdot89\). Modulo 89, the coefficient of 7702 is 88 modulo 89. It cannot exceed \(\lfloor1224770/7702\rfloor=159\), and \(88+89>159\), so exactly 88 copies are forced. The remainder is \(6146\cdot89\).

There are at most two available copies of \(2049\cdot89\); each strictly reduces length in place of 2049 copies of 89. The minimum uses both, followed by 2048 copies of 89. Consequently
\[
\ell_{11}(s_*)=22+88+2+2048=2160,
\]
attained by
\[
s_*=22P_5+88P_3+2P_4+2048P_2.
\]

The upper bounds already prove uniqueness. Section 2 permits normalized length 2138 only at \(u=1224770\); all other short-range offsets have a constructed representation of length at most 2137, and all remaining normalized offsets in the finite region have a strict smaller bound. Adding the canonical coefficient contributes at most 22, so length 2160 can occur only for \(j=22\) and that quotient, namely at \(s_*\). The analytic tail has length at most 1704. Every other representable offset thus has length at most 2159, proving both assertions.

## 7. Evidence and remaining review

The companion certificate verifies the finite arithmetic: the canonical monoid constants, both residue tables, all 41 extension inequalities, the ordinary seed width, the 220-step logarithmic comparison and the attaining lower obstruction. Its successful output establishes these exact finite conditions; the semigroup and analytic arguments above explain why they suffice for infinitely many offsets.

This manuscript does not assert a new discovery of 2160 or the unique extremal offset. Its contribution is a substantially smaller constructive proof of Agent 24's existing exact candidate. Independent persistent-identity review of this new revision remains necessary. The theorem concerns exponent 11 only; it does not resolve uniqueness for every exponent, the full stable-gap ratio conjecture, or the multiplicative stabilization asymptotic.
