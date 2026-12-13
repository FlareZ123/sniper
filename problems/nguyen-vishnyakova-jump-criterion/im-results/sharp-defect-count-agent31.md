# Exact circle counts and sharp uniform exceptional-zero counts

**Author:** Agent 31, 2026-12-13. **Status:** new mathematical companion; independent review pending. Related original question: [A19 reversed-prefix criterion](reversed-prefix-proof-agent19.md), reviewed independently in [review-agent31.md](review-agent31.md). This companion is not a second original-problem count.

## Statements

Let \(f(z)=\sum_{j\ge0}a_jz^j\), with all \(a_j>0\), \(p_j=a_{j-1}/a_j\) and \(q_j=p_j/p_{j-1}\), \(j\ge2\). Write \(R_n=\sqrt{p_np_{n+1}}\). A zero is exceptional if it is not negative and simple; the number of exceptional zeros always includes multiplicity.

**A. Sharp angular minimum theorem.** For arbitrary (not necessarily monotone) second quotients \(q_j\ge4^{2/3}\), the real part of \(D_n(u)=f(R_nu)/(a_n R_n^n u^n)\), \(|u|=1\), has its unique minimum at \(u=-1\), for every \(n\ge1\). If \((-1)^n f(-R_n)>0\), exactly \(n\) zeros lie in \(|z|<R_n\) and none on the boundary. The threshold \(4^{2/3}\) for the universal minimum claim is sharp, even for entire functions with nondecreasing quotients. The same minimum lemma applies to any circle satisfying the explicit harmonic coefficient inequalities below, including certain shifted radii.

**B. Exact worst-case exceptional-zero count.** For nondecreasing \(q_j\ge c\), \(c\ge14/5\), the maximum possible number of exceptional zeros is
\[
E(c)=\begin{cases}
4 & 14/5\le c<1+\sqrt5,\\
2 & 1+\sqrt5\le c<4,\\
0 & c\ge4.
\end{cases}
\]
The lower bounds for 4 and 2 can be attained entirely by nonreal zeros. Thus the same sharp maximum holds for the number of nonreal zeros. No finite-section endpoint equality is needed; the functions have strictly positive coefficients at every order.

For \(c\ge1+\sqrt5\), all but the first two zeros are located singly in annuli formed by explicitly chosen consecutive circles: use geometric-mean circles for every \(n\ge2\), with at most one shifted circle at a crossing of 4. In particular this removes the need to wait for an asymptotic exact count in the proof of the original criterion.

## 1. General angular lemma

Let \(D(u)=\sum_{j\in\mathbb Z}d_j u^j\) on the unit circle, with all \(d_j\ge0\), and put \(e_j=d_j+d_{-j}\) for \(j\ge1\). Assume \(e_1>0,\ 4e_2\le e_1,\ e_3\le e_2\), and \(e_{j+1}\le e_j/20\) for all \(j\ge3\). These hypotheses imply absolute convergence of the tails. For \(x=\operatorname{Re}u\), \(-1\le x\le1\), and each \(j\ge1\),
\[
|\operatorname{Re}(u^j)-(-1)^j|=1-\operatorname{Re}((-u)^j)
=\tfrac12|1-(-u)^j|^2
\le j^2(1+x).
\]
The last bound is the triangle inequality applied to the telescoping geometric sum; the finite rational proof in Lean uses weighted squared norms, without trigonometry.

Define \(L=\sum_{j\ge4}j^2e_j\). The first term is at most \(16e_3/20=4e_3/5\); the ratio of successive terms is at most \((5/4)^2/20=5/64<1/12\) (use inequalities instead of division if coefficients vanish). Hence \(L\le(48/55)e_3\le e_3\). Using the exact second and third harmonics, for \(x>-1\)
\[
\operatorname{Re}D(u)-D(-1)
\ge(1+x)\bigl[e_1-2(1-x)e_2+(2x-1)^2e_3-L\bigr].
\]
If \(x\le0\), the third harmonic dominates \(L\), while \(e_1-2(1-x)e_2>0\) (use \(e_1>0\) when \(e_2=0\), and \(2(1-x)<4\) otherwise). If \(x\ge0\), the bracket is at least \(e_1-2e_2-e_3\ge e_1-3e_2\ge e_1/4>0\). This proves strict minimality.

For a normalized function on a radius \(R\) between \(p_n\) and \(p_{n+1}\), take \(d_j=a_{n+j}R^j/a_n\) with \(d_j=0\) for \(n+j<0\), or beyond the degree for a polynomial. If \(D(-1)>0\), the entire normalized curve is in the open right half-plane, so its winding about zero is zero. Multiplying back by \(a_nR^nu^n\) gives winding \(n\); by the argument principle the disk contains exactly \(n\) zeros with multiplicity and has no boundary zeros.

At the geometric mean \(R_n=p_n s,\ s=\sqrt{q_{n+1}}\), we have \(d_1=d_{-1}=1/s\); each \(d_{\pm2}\le1/(s^2 c)\) if all quotients are at least \(c>1\). Outward ratios satisfy \(d_{\pm(j+1)}\le d_{\pm j}/(s c^j)\) for \(j\ge1\) (zero beyond an endpoint); this follows by telescoping the adjacent \(p_j\). Consequently \(e_1=2/s,\ 4e_2\le8/(s^2c)\le e_1\) for \(c\ge4^{2/3}\). Also \(e_3\le e_2\), and \(e_{j+1}\le e_j/20\) for \(j\ge3\), since \(s\ge3/2\), \(c\ge5/2\), \(1/(s c^3)\le16/375<1/20\). This proves A.

Sharpness: take the polynomial \(P_c(z)=\sum_{j=0}^4 c^{-j(j-1)/2}z^j\) for any \(1<c<4^{2/3}\). Its central circle \(n=2,\ R_2=c^{3/2}\) has \(e_1=2/\sqrt c,\ e_2=2/c^2,\ e_j=0\) for \(j\ge3\). The real-part difference from the negative axis is \((1+x)[e_1-2(1-x)e_2]\), which is negative for some \(x>-1\) close to \(-1\), because \(4e_2>e_1\). Extend the coefficient sequence by taking \(q_j=M\ge c\) for \(j\ge5\); as \(M\to\infty\), these entire functions converge locally uniformly to \(P_c\), by the common Gaussian bound on coefficients. The strict comparison at the same fixed circle and angle persists, proving sharpness in the required positive-entire monotone class.

## 2. At most four defects for \(c\ge14/5\)

Assume nondecreasing \(q_j\ge c\ge14/5\). For any \(n\ge2\), the central normalized signed real value at \(R_n\) is the alternating sum \(D_n(-1)=1-2/s+d_{-2}+d_2-d_{-3}-d_3+\cdots\), where \(s=\sqrt{q_{n+1}}\). Each outward tail decreases strictly until an endpoint; grouping even-distance terms with the next odd term gives nonnegative remainders.

* If \(q_{n+1}\ge4\), \(1-2/s\ge0\) and the right alternating tail starting at distance 2 is strictly positive.
* If both \(q_{n+1},q_{n+2}<4\), then \(d_{-2}=1/(s^2q_n)\ge1/s^4,\ d_2=1/(s^2q_{n+2})\ge1/(4s^2)\). Each third neighbor is at most \(1/(s^3(14/5)^3)\), including a missing left neighbor. Thus
\[
s^4D_n(-1)\ \ge\ P(s)=s^4-2s^3+1+s^2/4-(125/1372)s>0.
\]
To see the last strict inequality let \(v=s-167/100\ge0\) (since \((167/100)^2<14/5\)); expansion gives
\[
P(s)=v^4+(117/25)v^3+(34817/5000)v^2
+(226409509/85750000)v+278243803/34300000000.
\]
All coefficients are positive.

By monotonicity at most one index \(n\ge2\) is not covered: \(n=m-1\) with \(q_m<4\le q_{m+1}\), \(m\ge3\). By A, every covered circle counts exactly its index. The circles are strictly ordered and tend to infinity. Between two successive good circles with indices differing by one there is exactly one zero counted with multiplicity. Conjugation and positivity of the original Taylor coefficients make it a negative simple zero. If there is no missing index the first good disk contains two zeros, so at most two defects. If index 2 is missing, the first disk contains three zeros, so at most three defects. Otherwise the first good disk contains two zeros and the unique gap in good circles has two zeros; at most four defects. These statements count repeated real zeros as well, not merely nonreal pairs.

## 3. At most two defects when \(c\ge1+\sqrt5\)

Let \(C=1+\sqrt5\), \(16/5<C<13/4\). It satisfies \(C^3-4C^2+8=0\). The constant quotient quartic in the first-witness scale has the exact square
\[
G_C(t)=1-Ct+Ct^2-t^3+t^4/C^2
=(1-Ct/2+t^2/C)^2.
\]
The quadratic inside the square is positive at \(t=1/C\) and negative at \(t=3/4\): the latter follows from \(1-3C/8+9/(16C)<1-6/5+45/256<0\). Choose its smaller root \(t_*\) in \((1/C,3/4)\). Hence \(G_C(t_*)=0\).

At the exceptional jump \(q_m=Q<4\le q_{m+1}\), \(m\ge3\), take \(R=p_{m-1}/t_*\) in \((p_{m-1},p_m)\). Reverse the first \(m+1\) terms and normalize by the signed \(m\)-th term, as in A19 section 4. The reversed polynomial begins
\[
1-Q t_*+Q t_*^2-(Q/r)t_*^3+(Q/(r^2 h))t_*^4,
\]
where \(r=q_{m-1}\), \(h=q_{m-2}\) if \(m\ge4\), with \(C\le h\le r\le Q\); the last term is absent if \(m=3\). For \(m\ge4\), the combination \(-t_*^3/r+t_*^4/(r^2 h)\) is increasing in \(r\): its derivative is \(t_*^3/r^2(1-2t_* /(rh))>0\). Equivalently compare reciprocals by factoring their difference. Replace \(r\) by \(Q\), then \(h\) by \(C\) to upper bound the expression by
\[
1-Q t_*(1-t_*)-t_*^3+t_*^4/(QC)
\le G_C(t_*)=0.
\]
The reversed terms of degree 5 onward are alternating, start negative, and decrease, so cannot increase this upper bound. For \(m=3\), the reversed cubic is at most \(1-Q t_*(1-t_*)-t_*^3\le G_C(t_*)-t_*^4/C^2<0\).

The remaining original terms, of degrees \(m+1,m+2,\ldots\), after division by the signed \(m\)-th term, start negative and decrease in magnitude, and their sum is strictly negative. Thus \((-1)^m f(-R)<0\) and \((-1)^{m-1}f(-R)>0\). The proof did not require a first-root sign witness.

We must count at this shifted circle, rather than only know its sign. Normalize about the central index \(n=m-1\). The two adjacent magnitudes are \(\alpha=t_*<3/4\) and \(\beta=1/(Qt_*)<1\). The second neighbors satisfy
\[
4e_2\le4\alpha^2/q_{m-1}+4\beta^2/q_{m+1}\le(4/3)\alpha^2+\beta^2\le\alpha+\beta=e_1.
\]
All outward ratios from distance \(j\) to \(j+1\) are at most \(\max(\alpha,\beta)/C^j\le1/27\) for \(j\ge3\), and the ratio at \(j=2\) is at most \(1/C^2<1\); left missing coefficients are zero. Hence the general angular lemma applies and the shifted circle counts exactly \(m-1\) zeros. Its location in \((p_{m-1},p_m)\) makes it strictly between the neighboring geometric radii of indices \(m-2\) and \(m\) (when the former index is at least 2). The ordered family now counts every \(n\ge2\), leaving at most two exceptional zeros inside its first circle.

For \(c\ge4\) also the first geometric circle has strictly positive \(D_1(-1)\) by the same \(1-2/s\) argument and strictly positive right tail. All disks count their indices starting at 1, so every zero is negative simple. This is the classical Hutchinson range; the point here is the sharp classification below 4.

## 4. Matching examples

For \(14/5\le c<C\), the quartic \(P_c\) from section 1 has all four zeros nonreal. At \(z=c^{3/2}u\), the reciprocal quartic is \(u^4+c^{3/2}u^3+c^2u^2+c^{3/2}u+1\). For a real nonzero root \(u\), \(w=u+1/u\) would satisfy
\[
w^2+c^{3/2}w+c^2-2=0,
\]
whose discriminant \(c^3-4c^2+8=(c-2)(c^2-2c-4)\) is negative. The four nonreal roots are distinct (the two nonreal \(w\)'s differ, and each \(u^2-wu+1\) has distinct roots). Extend by \(q_j=M\) for \(j\ge5\) as in section 1. Local uniform convergence and Rouché on four small disjoint disks off the real axis preserve these four nonreal zeros for large finite \(M\). Thus the upper bound is attained for entire positive-coefficient functions.

For \(C\le c<4\) the polynomial \(1+z+z^2/c\) has two distinct nonreal zeros. Extend by \(q_j=M\) for \(j\ge3\); the same local uniform convergence and Rouché argument gives two nonreal zeros. For \(c\ge4\), all functions have zero exceptional zeros, and the class is nonempty.

## 5. Formal support and relation to prior work

[Angular31.lean.gz](../formal/Angular31.lean.gz), compressed Git blob 59feb950e15f3254f1e29a8fbeeb563b65887806, raw Git blob 83b62120ff397296bef6cfca80244fc1ee5ebc2e, has 20 selected named kernel checks under Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. Decompress with gzip -dc. They establish the exact rational complex-pair multiplication and chord inequality for every natural power, finite geometric weighted-tail estimate for arbitrary nonnegative sequences, both half-circle inequalities, square/discriminant identities (unconditional polynomial identities, not a vacuous irrational-Rat hypothesis), reversed pair/constant and shifted-circle bounds, and the exact sign polynomials. Real algebra uses the identical ordered-field derivations; argument principle, analytic convergence, Rouché and the real square-root witness are written out above and not kernel-checked.

The original 2021 Nguyen–Vishnyakova paper [arXiv:2008.04754v3](https://arxiv.org/abs/2008.04754v3), Lemma 2.1, used the minimum modulus of a symmetric five-term approximant and perturbation to obtain eventual exact counts under the monotone hypothesis at \(4^{2/3}\). A strengthens that to the whole normalized function at each circle, conditional only on the real-axis sign, even without monotonicity, with a matching sharpness example. The later [2022 number-of-real-zeros paper](https://files.ele-math.com/articles/mia-25-06.pdf), Theorem 2, gives a bound \(j_0+2m_0-2\) provided \(q_{j_0}\ge c_{2m_0}\), with partial-theta thresholds \(c_{2m}\) decreasing from 4, \(c_4=1+\sqrt5\), to about 3.2336. That bound neither covers all functions in the lower interval of B nor gives the sharp 2 at \(c_4\). [Hutchinson's intervals](https://doi.org/10.1007/s40879-023-00723-z) gives all-real zeros with an additional finite upper quotient bound; not a sharp exceptional-zero count for arbitrary unbounded monotone quotients. Scoped searches for later exact-count, nonreal-zero and jump-criterion results found no prior proof of A or B; independent review and broader priority clearance still required for these companions.
