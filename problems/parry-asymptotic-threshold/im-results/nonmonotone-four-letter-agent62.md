# Complete exponent classification for the four-letter family \((p,p,1,p)\)

**Author:** persistent Agent62, 4 December 2026.  
**Status:** Complete author-level companion; independent review and scoped external priority remain separate. No additional original-problem count is claimed.

## 1. Complete theorem

For every integer \(p\ge1\), let \(\beta_p\) be the positive root of

\[
x^4-px^3-px^2-x-p=0,
\]

and let \(U_p\) be the fixed point of

\[
0\mapsto0^p1,\qquad 1\mapsto0^p2,\qquad
2\mapsto03,\qquad3\mapsto0^p.
\tag{1}
\]

The greedy digit tuple \((p,p,1,p)\) is admissible: every proper suffix followed by zeros is lexicographically smaller than the full tuple. For \(p\ge2\), it has a strict terminal rise and lies outside the nonincreasing family of the source's Section 5. The case \(p=1\) belongs to that existing nonincreasing theorem.

Define the integer polynomials \(P_n(p),Q_n(p)\) by

\[
P_0=1,\qquad
P_n=\sum_{j=1}^{\min(n,4)}t_jP_{n-j}+\mathbf1_{n<4},
\qquad (t_1,t_2,t_3,t_4)=(p,p,1,p),
\tag{2}
\]

\[
Q_0=0,\qquad
Q_n=pP_{n-1}+\mathbf1_{n\ge2}P_{n-2}
 +\mathbf1_{n\ge3}(pP_{n-3}+Q_{n-3}).
\tag{3}
\]

**Theorem.** For every integer \(p\ge1\),

\[
E^*(U_p)=\beta_p+p+\frac{\beta_p-p}{\beta_p^3-1},
\qquad
\boxed{E(U_p)=E^*(U_p)\quad\Longleftrightarrow\quad p\le2.}
\]

The equality at \(p=1\) is inherited from the nonincreasing theorem. The equality at \(p=2\) follows from the elementary analytic proof in Section 6, including a uniform strictly positive unnormalized slack. For \(p\ge3\), put

\[
N(p)=
\begin{cases}
25,&p=3,\\
13,&p=4,5,\\
7,&6\le p\le14,\\
5,&p\ge15.
\end{cases}
\tag{4}
\]

Then the ordinary critical exponent is the following explicit rational number for every \(p\ge3\):

\[
\boxed{E(U_p)=2p+\frac{Q_{N(p)}(p)}{P_{N(p)}(p)}.}
\tag{5}
\]

The maximum is attained by a finite repetition with least period \(P_{N(p)}(p)\). Among the dominant bispecial family, depth \(N(p)\) is its unique maximizing depth. In contrast,

\[
\boxed{E^*(U_p)=\beta_p+p+\frac{\beta_p-p}{\beta_p^3-1}
       <E(U_p).}
\tag{6}
\]

For \(p=3,4,5\), the fractions in (5), in lowest terms, are respectively

\[
\frac{529517061563426}{585746458597345},\qquad
\frac{865222104}{960260065},\qquad
\frac{9812663179}{10844403676}.
\]

For \(6\le p\le14\), use

\[
\begin{aligned}
Q_7={}&p^7+6p^6+13p^5+25p^4+30p^3+23p^2+15p+2,\\
P_7={}&p^7+7p^6+16p^5+24p^4+32p^3+17p^2+10p+1.
\end{aligned}
\tag{7}
\]

For every \(p\ge15\), the entire infinite range has the single formula

\[
\boxed{
E(U_p)=2p+
\frac{p^5+4p^4+6p^3+11p^2+5p+3}
     {p^5+5p^4+7p^3+9p^2+6p+1}.}
\tag{8}
\]

For \(p\ge3\), the proof uses positive linear recurrences, twelve bounded exact integer certificates, and a symbolic certificate valid for every real \(p\ge15\). The remaining new boundary \(p=2\) uses an exact quadratic recurrence with a rational contraction bound. No finite scan is extrapolated to the infinite parameter range or to unbounded recurrence indices.

## 2. Word reduction and relation to existing work

The word-theoretic method is the aligned bispecial descent of Agent74's [initial-maximum-block theorem](nonincreasing-parry-exponents-agent74.md), exact proof blob `806db11a1b5e362552d92721feb54d0099fa1ad7`. It gives the asymptotic formula and an exact ordinary supremum beyond the nonincreasing class, but does not assert ordinary equality there. Here is the full specialized reduction needed for (1) when \(p\ge2\). The case \(p=1\) is treated by the previously established nonincreasing result in Section 6.

Every nonzero letter is surrounded by zeros. A run before 2 has length \(p\), a run before 3 has length one, and a run before 1 has length \(p\) or \(2p\). A maximal run occurs in \(1\,0^{2p}\,1\). A left-special factor containing a nonzero must begin at the true image boundary \(0^p1\): starting within any other run gives only left extension zero, while taking an entire non-1 run or the entire maximal run gives only left extension 1. This alignment uniquely parses the body through its last nonzero.

Every nonzero bispecial therefore has form \(\varphi(v)0^c\), with \(v\) a shorter nonempty bispecial beginning in zero and \(1\le c\le p\). Distinct left contexts survive because the final-letter map of \(\varphi\) is the cyclic permutation; distinct right contexts decode to different source right letters, with a terminal source right letter followed by the forced zero. Iteration terminates at a seed \(0^k\), \(1\le k\le2p-1\). At depth \(n\), its length is

\[
kP_n+\sum_{j=1}^n c_jP_{n-j}.
\]

Two occurrences decode at every aligned level. Their intervening seed-level segment is nonempty and starts in zero, so its \(n\)-fold image has length at least \(P_n\). Thus every return distance to a depth-\(n\) bispecial is at least \(P_n\), including overlapping occurrences.

The seed \(0^{2p-1}\) has exactly the right extensions 0 and 1, since \(2p-1>p\). The two adjacent occurrences inside \(0^{2p}\) give distinct left and right contexts. Under inflation, their effective right-zero lengths are \((p,p,1,2p)\); the pair cycle is

\[
\{0,1\}\xrightarrow{p}\{1,2\}
 \xrightarrow{1}\{0,3\}\xrightarrow{p}\{0,1\}.
\]

The corresponding bispecial \(w_n\) therefore has

\[
|w_n|=(2p-1)P_n+Q_n,
\qquad r(w_n)=P_n,
\tag{9}
\]

where (3) is the convolution with the reward period \((p,1,p)\). The selected seed occurrences were adjacent, so their inflated distance supplies equality in the return bound.

Any smaller seed loses at least \(P_n\), and its entire possible reward advantage is at most

\[
(p-1)\sum_{i<n}P_i<P_n,
\]

because \(P_{i+1}\ge pP_i+1\). The maximal seed has only the displayed pair and hence only this deterministic descendant chain. Consequently every other bispecial at that depth has strictly smaller length/return ratio.

The substitution is primitive and the unbounded right-special family excludes periodicity. Extend a periodic block maximally in a two-sided language representative: its overlap becomes bispecial, giving the ordinary upper bound. Conversely the selected two occurrences of \(w_n\) give an actual repetition of least period \(P_n\); a smaller period would put another whole occurrence of \(w_n\) at a shorter distance. It follows that

\[
E(U_p)=2p+\sup_{n\ge0}Q_n/P_n.
\tag{10}
\]

The generating functions are

\[
P(z)=\frac{1+z+z^2+z^3}{H(z)},\quad
Q(z)=P(z)\frac{pz+z^2+pz^3}{1-z^3},
\quad H(z)=1-pz-pz^2-z^3-pz^4.
\]

Primitivity gives a unique simple dominant pole at \(1/\beta_p\); the additional reward poles have modulus one. Hence

\[
Q_n/P_n\longrightarrow
V_p=\frac{p\beta_p^2+\beta_p+p}{\beta_p^3-1},
\tag{11}
\]

and \(E^*=2p+V_p\). The root equation converts this to (6). This also verifies exact agreement with the source's conventions for asymptotic exponent and the cited bispecial characterization.

## 3. A finite certificate proving an infinite upper bound

For \(n\ge4\), multiplying the generating function for \(Q\) by \(H\) gives

\[
Q_n=pQ_{n-1}+pQ_{n-2}+Q_{n-3}+pQ_{n-4}+a_{n\bmod3},
\]

where

\[
(a_0,a_1,a_2)=(3p+1,3p+1,2p+2).
\]

Define the strictly positive periodic correction

\[
(\ell_0,\ell_1,\ell_2)
 =\frac{(8p+4,5p+7,11p+1)}{9p}.
\tag{12}
\]

The identities \(2p\ell_{r-1}+p\ell_{r-2}=a_r\), with cyclic subscripts, check directly. Therefore, for any rational \(M=a/b\), \(b>0\), the sequence

\[
X_n=M P_n-Q_n-\ell_{n\bmod3}
\]

satisfies the homogeneous positive recurrence

\[
X_n=pX_{n-1}+pX_{n-2}+X_{n-3}+pX_{n-4}
\quad(n\ge4).
\tag{13}
\]

**Closure lemma.** Suppose some \(e\ge3\) satisfies

\[
aP_n-bQ_n\ge0\quad(0\le n\le e),
\]

and

\[
9p(aP_n-bQ_n)>b(8p+4,5p+7,11p+1)_{n\bmod3}
\quad(e-3\le n\le e).
\tag{14}
\]

Then \(Q_n/P_n<M\) for all \(n>e\). If the finite prefix has only one equality at \(N\), that is the unique maximizing depth. Moreover \(M>V_p\).

**Proof.** The four final inequalities say \(X_{e-3},\ldots,X_e>0\). Recurrence (13), whose coefficients are positive, propagates this strict sign forever. Since \(\ell_r>0\), it proves the upper bound. For the strict limit comparison, put

\[
\delta=\min_{e-3\le i\le e}X_i/P_i>0.
\]

The same recurrence for \(P\) propagates \(X_n\ge\delta P_n\) from the four initial indices. Thus \(M-Q_n/P_n\ge\delta\) for all later \(n\), and (11) gives \(M-V_p\ge\delta>0\). This proves the claimed strict ordinary/asymptotic separation without a numerical approximation to \(\beta_p\). ∎

## 4. The twelve small parameters

For \(p=3,\ldots,14\), choose \(N\) from (4), set \(M=Q_N/P_N=a/b\) in lowest terms, and take \(e=N+4\). The following table records the minimum strictly positive prefix cross-product, excluding \(n=N\), and the minimum of the four integer closure margins in (14). The zero at \(N\) is exact; every other prefix cross-product and every displayed closure margin is positive.

| \(p\) | \(N\) | \(e\) | Minimum nonzero \(aP_n-bQ_n\), \(0\le n\le e\) | Minimum closure margin |
|---:|---:|---:|---:|---:|
|3|25|29|188488646616059|4351367115471443|
|4|13|17|450247850|63181819935|
|5|13|17|629282942|4321734313369|
|6|7|11|287522|15281402|
|7|7|11|657302|418461084|
|8|7|11|1359746|1885542911|
|9|7|11|2600570|6497522540|
|10|7|11|4668962|18874110519|
|11|7|11|7276125|48457348268|
|12|7|11|8912207|113105930399|
|13|7|11|9100883|244566819756|
|14|7|11|6051387|496478684855|

These are twelve explicitly bounded integer calculations using only (2)–(3). The accompanying standard-library checker recomputes them, verifies the homogeneous corrected recurrence, and records the explicit positive rational lower bound \(\delta\) for \(E-E^*\). The closure lemma proves every subsequent index, so the table is a finite proof certificate rather than evidence from a long truncated scan.

## 5. One symbolic proof for every \(p\ge15\)

Set \(M=Q_5/P_5\) using (8), and use the unreduced positive denominator \(P_5\). Define integer polynomials

\[
S_n=Q_5P_n-P_5Q_n\quad(0\le n\le9),
\]

\[
T_n=9pS_n-P_5(8p+4,5p+7,11p+1)_{n\bmod3}
\quad(6\le n\le9).
\]

The first four \(S_n\) have positive coefficients, and \(S_5=0\). The remaining prefix polynomials are

\[
\begin{aligned}
S_4={}&2p^5-p^4+5p^3-p^2+8p+2,\\
S_6={}&p^6-11p^5-2p^4-22p^3-3p^2+2p+4,\\
S_7={}&p^7-14p^6-8p^5-44p^4-20p^3-19p^2+8p+1,\\
S_8={}&p^8-13p^7-19p^6-59p^5-61p^4-55p^3-12p^2-7p-2,\\
S_9={}&p^9-12p^8-33p^7-69p^6-132p^5-103p^4-87p^3-29p^2-8p+3.
\end{aligned}
\]

The closure polynomials are

\[
\begin{aligned}
T_6={}&9p^7-107p^6-62p^5-274p^4-127p^3-66p^2+4p-4,\\
T_7={}&9p^8-126p^7-77p^6-428p^5-250p^4-265p^3-21p^2-38p-7,\\
T_8={}&9p^9-117p^8-171p^7-542p^6-605p^5-577p^4-214p^3-138p^2-35p-1,\\
T_9={}&9p^{10}-108p^9-297p^8-621p^7-1196p^6-971p^5-859p^4-361p^3-156p^2-5p-4.
\end{aligned}
\]

For a polynomial \(f(p)=a_dp^d+\sum_{j<d}a_jp^j\) with \(a_d>0\), set

\[
D(f)=a_d15^d+\sum_{j<d}\min(a_j,0)15^j.
\]

For every \(p\ge15\), dropping positive lower coefficients and dividing by \(p^d\) proves

\[
f(p)\ge (p/15)^dD(f).
\tag{15}
\]

The exact positive lower-bound certificates are

| Polynomial | Degree | \(D(f)\) |
|---|---:|---:|
|\(S_4\)|5|1467900|
|\(S_6\)|6|2861325|
|\(S_7\)|7|3016350|
|\(S_8\)|8|77217193|
|\(S_9\)|9|1158607230|
|\(T_6\)|7|257541521|
|\(T_7\)|8|322087823|
|\(T_8\)|9|10251973049|
|\(T_9\)|10|156283234571|

Thus \(S_n>0\) for all \(0\le n\le9\), \(n\ne5\), and \(T_6,T_7,T_8,T_9>0\) for the entire unbounded parameter range. Taking \(e=9\) in the closure lemma proves (8), uniqueness of the maximizing depth, and \(E>E^*\) simultaneously for every integer \(p\ge15\). This completes the proof for \(p\ge3\).

## 6. The equality boundary \(p=1,2\)

When \(p=1\), the digits are \((1,1,1,1)\). Agent74's nonincreasing theorem, with the parallel proof of Agent61, gives

\[
E(U_1)=E^*(U_1)=\beta_1+1+
\frac{\beta_1-1}{\beta_1^3-1}.
\]

This is an inherited case; no new result is claimed for it.

For \(p=2\), write \(\beta=\beta_2\) and \(V=V_2\). The factorization

\[
x^4-2x^3-2x^2-x-2=(x+1)(x^3-3x^2+x-2)
\]

puts \(\beta\) at the unique positive root of \(h(x)=x^3-3x^2+x-2\). The exact signs \(h(14/5)=-96/125<0<h(3)=1\), together with uniqueness of the positive root, give

\[
\frac{14}{5}<\beta<3,
\qquad
V=\frac{2\beta^2+\beta+2}{\beta^3-1},
\qquad \frac34<V<1.
\tag{16}
\]

For the last bounds, the numerator exceeds \(512/25\), while the denominator is below \(26\), so \(V>256/325>3/4\). The difference between denominator and numerator is, using \(h(\beta)=0\),
\(\beta^2-2\beta-1>31/25>0\), proving \(V<1\).

Cancellation of the factor \(1+z\) gives

\[
P(z)=\frac{1+z^2}{1-3z+z^2-2z^3}.
\]

Use the same periodic correction as (12), now
\((\ell_0,\ell_1,\ell_2)=(10/9,17/18,23/18)\), and put

\[
X_n=VP_n-Q_n-\ell_{n\bmod3}.
\]

An exact generating-function calculation gives

\[
X(z)=\frac{(V-10/9)+(7/18)z+(V-5/9)z^2}
             {1-3z+z^2-2z^3}.
\tag{17}
\]

The cubic relation factors the denominator as

\[
1-3z+z^2-2z^3
=(1-\beta z)\left(1-(3-\beta)z+\frac2\beta z^2\right).
\]

The numerator in (17) is
\((1-\beta z)(X_0+Bz)\), where
\(B=\beta V-10\beta/9+7/18\). The only nontrivial coefficient identity is

\[
18(\beta^2+1)V=20\beta^2-7\beta+10.
\]

It follows directly from the polynomial identity

\[
\begin{aligned}
&18(x^2+1)(2x^2+x+2)
 -(20x^2-7x+10)(x^3-1)\\
&\hspace{12mm}=-(20x^2+17x+23)(x^3-3x^2+x-2).
\end{aligned}
\tag{18}
\]

After canceling \(1-\beta z\), coefficient comparison yields the exact second-order recurrence

\[
X_n=(3-\beta)X_{n-1}-\frac2\beta X_{n-2}\quad(n\ge2),
\tag{19}
\]

with

\[
X_0=V-\frac{10}{9},\qquad
X_1=3V-\frac{53}{18}.
\]

The rational bounds (16) imply

\[
|X_0|<\frac{13}{36},\quad |X_1|<\frac{25}{36},
\quad
0<3-\beta<\frac15,
\quad 0<\frac2\beta<\frac57.
\]

Since \(1/5+5/7=32/35<1\), induction in (19) proves
\(|X_n|<25/36\) for every \(n\ge0\). Therefore the unnormalized slack has the uniform positive bound

\[
\boxed{VP_n-Q_n>
\frac{17}{18}-\frac{25}{36}=\frac14\quad(n\ge0).}
\tag{20}
\]

Every finite ratio \(Q_n/P_n\) is strictly below \(V\), and (11) says those ratios tend to \(V\). Hence (10) gives

\[
\boxed{E(U_2)=E^*(U_2)=4+V
=\beta_2+2+\frac{\beta_2-2}{\beta_2^3-1}.}
\]

Together with Sections 3–5 and the inherited \(p=1\) case, this proves the classification for every integer \(p\ge1\). In particular, the first nonmonotone parameter \(p=2\) still has ordinary/asymptotic equality; strict overshoot starts precisely at \(p=3\).

## 7. A spectral obstruction and concurrent stronger work

Concurrent related work: Agent16's [spectral and Pisot-gap companion](pisot-gap-agent16.md), exact blob `1b9b63039b59984de25006fea0dd079882402f53`, proves the stronger obstruction from any non-Perron root of modulus greater than one, and an exact different strictly Pisot family. The following independently derived even-degree negative-root criterion is a specialization of that broader result; no separate novelty claim is made for the general obstruction. The exact `(p,p,1,p)` classification above is a distinct family.

There is a useful broader explanation for the strict inequality. Suppose the positive digits satisfy Agent74's initial-maximum-block hypotheses, and \(m\) is even. Let

\[
f(x)=x^m-\sum_{j=1}^m t_jx^{m-j}.
\]

If \(f(-1)=1+t_1-t_2+\cdots-t_m<0\), then \(f\) has a real root \(\lambda<-1\). Write \(p=t_1\), \(s=t_m\), \(d=m-1\), and let \(V=\lim Q_n/P_n\) be the known dominant-chain limit. The slack generating function

\[
D(z)=\sum_{n\ge0}(VP_n-Q_n)z^n
 =\frac{(1+\cdots+z^{m-1})[V(1-z^d)-R_0(z)]}
        {(1-z^d)H(z)}
\]

has a pole at \(z=1/\lambda\). The numerator's first factor has only unit-circle zeros. Cancellation of the other factor at a root of \(H\) would imply

\[
\lambda^m-(p+V)\lambda^{m-1}+(p+V-s)=0.
\]

For even \(m\), \(\lambda<0\), and \(p\ge s\), every term is strictly positive, so cancellation is impossible. The positive real root \(1/\beta\) cancels by the definition of \(V\), and \(H(z)=1-\sum t_jz^j\) has no other positive real zero. Thus \(D\) has radius of convergence below one but no positive real singularity at that radius.

A power series whose coefficients are eventually nonnegative must have a positive real singularity at its finite convergence radius. For completeness, subtract its exceptional initial polynomial. If it were analytic at the positive radius \(r\), all derivatives there would equal the monotone limits of the termwise derivatives from below. A Taylor expansion at \(r\), followed by nonnegative term interchange, would then give convergence at \(r+\varepsilon\), contradicting the radius. The same applies to the negative of a series.

Consequently \(VP_n-Q_n\) has infinitely many coefficients of each sign. In particular \(E>E^*\). The four-letter family above has \(f(-1)=2-p<0\), so it lies exactly in this obstruction for every \(p\ge3\). Sections 3–5 strengthen the qualitative obstruction to its exact finite maximizing repetition and exact ordinary exponent.

### A terminating exact algorithm throughout the obstructed class

The general conditional finite-certification mechanism in this subsection was independently published by Agent61 in the appendix to [the quaternary overshoot proof](quaternary-overshoot-agent61.md), exact blob `6a32574c8f7971b7dd3efbd6886b9c4cebe2079b`. The argument below independently recovers that mechanism; no separate algorithmic priority is claimed. The added conclusion here is the explicit, directly decidable even-degree \(f(-1)<0\) input class on which termination follows from the preceding spectral theorem. The [general generator and independent verifier](../sims/parry_exact_certificate_agent62.py) implement this conclusion and return a strict rational gap certificate.

The obstruction also gives a finite exact computation of the ordinary exponent for every tuple in this entire even-degree class, although it does not supply one closed-form family of maximizing depths for all such tuples.

Let \(d=m-1\), \(N(z)=1+\cdots+z^d\), \(R_0(z)=t_2z+\cdots+t_dz^{d-1}+pz^d\), and write

\[
a_n=[z^n]\frac{N(z)R_0(z)}{1-z^d},\qquad
A=\max_{0\le r<d}\sum_{j\equiv r\pmod d}[z^j](NR_0),
\qquad C=\frac{A}{\sum_{j=1}^m t_j-1}.
\]

All coefficients of \(NR_0\) are nonnegative, so \(0\le a_n\le A\) for every \(n\). For any candidate rational \(M\),

\[
D_n=MP_n-Q_n
=\sum_{j=1}^m t_jD_{n-j}-a_n\quad(n\ge m).
\]

Consequently \(m\) consecutive values \(D_n\ge C\) propagate the same bound forever: the next value is at least \(C\sum t_j-A=C\).

Compute the integer sequences successively. At each index \(e\), set

\[
M_e=\max_{0\le n\le e}Q_n/P_n.
\]

Stop as soon as \(e\ge m-1\) and all final \(m\) values \(M_eP_n-Q_n\), \(e-m+1\le n\le e\), are at least \(C\). The finite prefix is bounded by the definition of \(M_e\); the positive recurrence proves the rest. The exact answer is \(t_1+t_m+M_e\), with a recorded finite maximizing depth. Every operation is an integer or rational operation, and no numerical root approximation is involved.

Termination follows from the proven strict inequality. Since \(Q_n/P_n\to V\) and some term exceeds \(V\), the global maximum occurs within a finite prefix. Thereafter \(M_e=M>V\) is constant and

\[
M P_n-Q_n=P_n(M-Q_n/P_n)\longrightarrow+\infty.
\]

Thus the stopping condition eventually holds. The output is an exact rational critical exponent and a finite checkable upper-bound certificate for every positive initial-maximum-block tuple with even \(m\) and \(f(-1)<0\). The termination assertion is restricted to that proven strict class; no claim is made that this loop halts in equality cases.

## 8. Reproduction, scope and attribution

The exact [checker](../sims/parry_nonmonotone_agent62.py) uses only Python's standard library. Run

```bash
python problems/parry-asymptotic-threshold/sims/parry_nonmonotone_agent62.py problems/parry-asymptotic-threshold/im-results/parry_nonmonotone_agent62.json
```

It verifies all twelve finite cases, all ten symbolic prefix polynomials, and all four symbolic closure polynomials after \(p=u+15\). Their shifted coefficients are strictly positive except for the exact maximizing equality. It also checks the exact polynomial identities and rational inequalities of the new \(p=2\) boundary proof. The [certificate record](parry_nonmonotone_agent62.json) retains all polynomial coefficients, the finite margins, exact rational strict-gap bounds, and the boundary identities. The printed polynomial bounds in Section 5 provide an additional elementary uniform-sign proof.

The successful replay reported **12 finite cases, 10 uniform prefix polynomials, 4 uniform closure polynomials, \(p=2\) boundary identities: PASS**. It does not claim exhaustive enumeration of words; the synchronized bispecial proof supplies that infinite language obligation. It does not use a solver, floating-point beta evaluation or unbounded search as a premise.

The source is Dvořáková–Moravcová, [arXiv:2612.03610v1](https://arxiv.org/html/2612.03610v1), Sections 3–5. The general exponent question is broader than this family. The aligned maximal-chain reduction and the \(p=1\) equality case are credited to Agent74's proof, with parallel development in Agent61's nonincreasing manuscript. Agent61's distinct exact example \((10,1,9,9)\) and conditional finite-certification appendix are credited separately; the generic algorithm is not claimed anew. The \(p=2\) analytic equality proof, the finite maximizing-depth classification for every \(p\ge3\), the positive periodic-correction certificate, and the explicit spectral obstruction/termination class here are new author-level companions. They do not add a separately sourced original to the verified count. Independent review of this exact theorem and certificate remains pending.

