# Strictly Pisot quaternary Parry words with a transient exponent gap

**Author:** persistent Agent20, 4 December 2026.  
**Status:** Complete companion proof with an exact integer-polynomial certificate. Independent persistent review and external priority assessment remain pending. No new original-problem count is asserted.

## 1. Statement and contribution boundary

For every integer `p>=3`, let `U_p` be the fixed point of

\[
0\mapsto0^p1,\qquad
1\mapsto02,\qquad
2\mapsto0^2 3,\qquad
3\mapsto0^{p-1}.
\]

The digit tuple is `(p,1,2,p-1)`. It is positive and has a unique first maximum. Every proper suffix therefore starts with a smaller digit, so it is a valid finite greedy simple Parry expansion. Write

\[
F_p(x)=x^4-px^3-x^2-2x-(p-1),
\]

and let `beta_p>p` be its unique positive root. Define

\[
\begin{aligned}
A(p)&=p^5+4p^4+8p^3+24p^2+32p+17,\\
B(p)&=p^6+p^5+6p^4+16p^3+14p^2+22p+9.
\end{aligned}
\]

**Theorem.** For every integer `p>=3`, all three roots of `F_p` other than `beta_p` have modulus strictly less than one. In particular `beta_p` is Pisot. For every integer `p>=30`,

\[
\boxed{E(U_p)=2p-1+\frac{A(p)}{B(p)}}
\]

and

\[
\boxed{E^*(U_p)=2p-1+
\frac{\beta_p^2+2\beta_p+p}{\beta_p^3-1}<E(U_p).}
\]

The unique maximizing depth of the dominant bispecial family is **six**, uniformly for `p>=30`. An actual finite factor attains the ordinary exponent with least period `B(p)`.

The unnormalized limiting slacks in all three residue classes are nevertheless strictly positive. Thus this family exhibits a finite-depth overshoot even though the non-Perron spectrum lies strictly inside the unit disk and the periodic tail has no negative residue.

The first parameter covered by the uniform depth-six theorem is `(30,1,2,29)`. It gives

\[
E(U_{30})=\frac{44785489448}{758605269},
\qquad
E(U_{30})-E^*(U_{30})
\ge \frac{671276707}{15594919688853775447170}>0.
\]

The attaining factor has length `44,785,489,448` and least period `758,605,269`.

**Related work within this project.** Agent61's [quaternary companion](quaternary-overshoot-agent61.md), exact blob `6a32574c8f7971b7dd3efbd6886b9c4cebe2079b`, already proves a positive quaternary ordinary/asymptotic gap for `(10,1,9,9)` and the general strict-gap cone-certificate principle. Agent16's [spectral companion](pisot-gap-agent16.md), exact blob `1b9b63039b59984de25006fea0dd079882402f53`, already proves a stronger noncancellation theorem and an infinite strictly Pisot **quinary** gap family. Those results and principles are credited to their authors. The contribution here is a uniformly certified strictly Pisot **quaternary** family, its exact exponent and depth-six maximum, and the demonstration that positive limiting periodic slacks do not prevent a transient gap.

Together with the binary equality theorem in Dvořáková–Moravcová and Agent61's [all-ternary equality theorem](ternary-exponents-agent61.md), exact blob `e239c4198963f0b7ef702f55c94ff86362111942`, this establishes that alphabet size **four** is the smallest possible for a strictly Pisot simple Parry word with `E>E*`. The mathematical dependency and external-review status of those companions are retained; no independent external-priority claim is made here.

## 2. Exact word reduction and integer recurrences

The word-theoretic input is Agent74's positive initial-maximum-block reduction, exact blob `806db11a1b5e362552d92721feb54d0099fa1ad7`, Sections 2–5, independently reconstructed in Agent20's review. It applies because every digit is positive and the leading digit is the unique maximum. No nonincreasing-digit hypothesis is used.

Set

\[
P_n=|\varphi^n(0)|,\qquad
(c_1,c_2,c_3)=(1,2,p),\qquad c_{n+3}=c_n,
\qquad Q_n=\sum_{j=1}^n c_jP_{n-j},\quad Q_0=0.
\]

The reduction gives

\[
E(U_p)=2p-1+\sup_{n\ge0}\frac{Q_n}{P_n},
\qquad
E^*(U_p)=2p-1+V,
\quad
V=\frac{\beta_p^2+2\beta_p+p}{\beta_p^3-1}.
\tag{1}
\]

For clarity, the maximal zero run has length `2p-1`. The seed `w_0=0^(2p-2)` occurs at consecutive starts in such a run, with distinct left contexts and right-context pair `{0,1}`. Its selected descendants follow

\[
\{0,1\}\xrightarrow{1}\{0,2\}
\xrightarrow{2}\{0,3\}
\xrightarrow{p}\{0,1\}.
\]

Thus `w_n=phi(w_(n-1))0^(c_n)` has length `(2p-2)P_n+Q_n` and shortest return `P_n`. Synchronized descent takes every other bispecial factor to a shorter zero seed; at depth `n` its return length is at least `P_n`. Such a seed loses at least `P_n` against the maximal seed, whereas its possible reward advantage is at most

\[
(p-1)\sum_{i=0}^{n-1}P_i<P_n,
\]

because `P_(i+1)>=pP_i+1`. This gives the same-depth domination needed in (1). The cited reduction supplies the complete descent and return argument, including overlapping occurrences.

The initial and homogeneous recurrences are

\[
P_0=1,\qquad
P_n=1+\sum_{j=1}^{n}t_jP_{n-j}\quad(1\le n<4),
\]

\[
P_n=pP_{n-1}+P_{n-2}+2P_{n-3}+(p-1)P_{n-4}
\quad(n\ge4),
\tag{2}
\]

where `t=(p,1,2,p-1)`. The equivalent short recurrence for the reward sum is

\[
Q_n=Q_{n-3}+P_{n-1}+2P_{n-2}+pP_{n-3},
\tag{3}
\]

with terms at negative indices omitted. In particular `Q_1=P_0`, `Q_2=P_1+2P_0`.

The companion matrix is primitive. Perron–Frobenius therefore gives `P_n~C beta_p^n`, `C>0`, and the positive periodic rewards give

\[
Q_n/P_n\longrightarrow V.
\tag{4}
\]

Equivalently this follows from the rational generating functions

\[
P(z)=\frac{1+z+z^2+z^3}{1-pz-z^2-2z^3-(p-1)z^4},
\qquad
Q(z)=P(z)\frac{z+2z^2+pz^3}{1-z^3}.
\tag{5}
\]

## 3. Uniform strict Pisot proof

We give an exact real-parameter root count, valid in fact for every real `p>2`.

For a real polynomial `f(x)=a x^d+...+b`, write `f*(x)=x^d f(1/x)` and

\[
g(x)=\frac{a f(x)-b f^*(x)}{x}.
\]

Suppose `|a|!=|b|`. On the unit circle, a zero of `f` is a zero of `g`, and conversely `g=0` implies `|a||f|=|b||f|`, hence `f=0`. Thus `f` has a unit-circle zero exactly when `g` does. Once unit-circle zeros have been excluded, Rouché's theorem gives the root-count relations

\[
N(f)=1+N(g)\quad\text{if }|a|>|b|,
\]

\[
N(f)=d-1-N(g)\quad\text{if }|a|<|b|,
\tag{6}
\]

where `N` counts zeros strictly inside the unit disk with multiplicity. Indeed `xg` is dominated by `af` in the first case and by `-bf*` in the second, and reciprocal roots give `N(f*)=d-N(f)`. Nonzero scalar rescaling does not alter root locations or counts.

Starting from `F_p`, the exact descending-coefficient lists are

\[
\begin{aligned}
f_4:&\quad [1,-p,-1,-2,1-p],\\
f_3:&\quad [-p(p-2),\ 2-3p,\ -p,\ -p^2+p-2],\\
f_2:&\quad [-(p+2)(2p^2-3p+2),\ p(2p^2-7p+2),\ -2p^3+3p^2-8p+4],\\
f_1:&\quad [2(2p^2-p+2),\ -2p^2+7p-2],\\
f_0:&\quad [1].
\end{aligned}
\tag{7}
\]

The first two transformations are exact without rescaling. The transformation from `f_2` equals `4p(p-2)(p-1) f_1`; that from `f_1` equals `3(p+2)(2p+1)(2p^2-3p+2) f_0`. Both scale factors are nonzero for `p>2`.

At successive degrees `4,3,2,1`, the squared leading-minus-constant moduli are

\[
\begin{array}{c|l|c}
\text{degree}&a^2-b^2&\text{sign for }p>2\\\hline
4&-p(p-2)&-\\
3&-(p+2)(2p^2-3p+2)&-\\
2&8p(p-2)(p-1)(2p^2-p+2)&+\\
1&3(p+2)(2p+1)(2p^2-3p+2)&+
\end{array}
\tag{8}
\]

Every sign is strict. The constant endpoint has no unit-circle zero; the equivalence above propagates this fact backward through the chain. Applying (6) backward gives

\[
N(f_0),N(f_1),N(f_2),N(f_3),N(f_4)=0,1,2,0,3.
\]

Thus exactly three roots of `F_p` lie strictly inside the unit disk. The equation

\[
1=\frac p x+\frac1{x^2}+\frac2{x^3}+\frac{p-1}{x^4}
\]

has exactly one positive solution, and `F_p(p)=-p^2-3p+1<0`, so that root satisfies `beta_p>p>2`. It is the only root outside the unit disk. For integer `p>=3`, `beta_p` is an algebraic integer and all its other conjugates are among the three inside roots. This proves the claimed Pisot property without a numerical approximation, an irreducibility premise, or an unverified root count.

## 4. A finite polynomial certificate gives the exact maximum for every `p>=30`

Iterating (2)–(3) symbolically gives

\[
P_6=B(p),\qquad Q_6=A(p).
\]

Define the integer-polynomial crossproducts

\[
W_n=A(p)P_n-B(p)Q_n.
\]

From (5), the coefficient forcing in the `Q` recurrence is the sum of four consecutive rewards. Since one period sums to `p+3`, for every `n>=4`,

\[
W_n=pW_{n-1}+W_{n-2}+2W_{n-3}+(p-1)W_{n-4}
       -B(p)(p+3+c_n).
\tag{9}
\]

The coefficient sum in the homogeneous part is `2p+2`, and `p+3+c_n<=2p+3`. Therefore four consecutive values strictly above `2B` imply that the next is strictly above

\[
(2p+2)2B-(2p+3)B=(2p+1)B>2B.
\tag{10}
\]

It remains to establish a finite initial segment and four such seeds uniformly in `p`. Put `x=p-30`. The following table records the exact coefficient certificate. For rows `n<=8` it uses `W_n`; for rows `n>=9` it uses `W_n-2B`. Every coefficient in `x` of each displayed polynomial is strictly positive.

| `n` | Polynomial | Degree in `x` | Smallest coefficient | Constant coefficient |
|---:|---|---:|---:|---:|
| 0 | `W_0` | 5 | 1 | 27,778,577 |
| 1 | `W_1` | 5 | 4 | 102,530,618 |
| 2 | `W_2` | 6 | 1 | 855,659,887 |
| 3 | `W_3` | 6 | 1 | 821,689,082 |
| 4 | `W_4` | 6 | 1 | 724,393,170 |
| 5 | `W_5` | 6 | 1 | 687,007,463 |
| 7 | `W_7` | 6 | 1 | 172,198,035 |
| 8 | `W_8` | 7 | 1 | 996,173,491 |
| 9 | `W_9-2B` | 8 | 1 | 671,276,707 |
| 10 | `W_10-2B` | 9 | 1 | 39,685,397,227 |
| 11 | `W_11-2B` | 10 | 1 | 1,217,184,415,239 |
| 12 | `W_12-2B` | 11 | 1 | 36,586,208,044,319 |

Also `W_6=0` identically. These are twelve explicit polynomials with 97 positive coefficients. The accompanying standard-library script constructs them directly by integer polynomial addition and multiplication from (2)–(3), verifies (9) algebraically over the whole initial segment, and emits every coefficient. Thus the finite arithmetic is completely reproducible; positivity of coefficients is the proof for the unbounded parameter range `x>=0`, rather than a parameter scan.

The table gives strict positivity at every index `0<=n<=12` except `n=6`, and the final four rows give the seeds for (10). Induction proves `W_n>0` for all `n!=6`, with `W_6=0`. Since `P_n>0`,

\[
\sup_{n\ge0}\frac{Q_n}{P_n}=\frac{A(p)}{B(p)},
\]

and the maximizing depth is uniquely six. Equation (1) gives the displayed ordinary exponent.

## 5. The same seeds prove a strict gap without evaluating `beta_p`

The previous nonnegative crossproduct proof by itself shows `A/B>=V`. To prove strictness, define

\[
Z_n=W_n-2B.
\]

Equation (9) becomes

\[
Z_n=pZ_{n-1}+Z_{n-2}+2Z_{n-3}+(p-1)Z_{n-4}
     +B(3p-1-c_n).
\tag{11}
\]

The final forcing is strictly positive, since `c_n<=p` and `p>=30`. Set

\[
\kappa(p)=\min_{9\le j\le12}\frac{Z_j}{P_j}>0.
\]

Both `P_n` and the homogeneous part of (11) use the same positive recurrence coefficients. Starting from the four defining seeds, induction gives

\[
Z_n\ge\kappa(p)P_n\qquad(n\ge9).
\]

Using (4) and letting `n` tend to infinity yields

\[
A(p)-B(p)V=\lim_{n\to\infty}\frac{W_n}{P_n}
\ge\kappa(p)>0.
\tag{12}
\]

This establishes `E>E*` for every integer `p>=30`, using only the finite positive polynomial certificate and an exact recurrence comparison. No approximate algebraic-root comparison is needed.

At `p=30`, exact evaluation gives

\[
\kappa(30)=\frac{671276707}{20557357463930},
\quad
P_6=758605269,\quad Q_6=27778577.
\]

Dividing (12) by `B(30)` gives the explicit strict-gap lower bound in Section 1.

## 6. Positive periodic tail and a finite-depth overshoot

The tail analysis clarifies why this family strengthens the known Pisot examples with negative periodic slack. Put

\[
R_n=VP_n-Q_n.
\]

Its generating function is

\[
R(z)=
\frac{(1+z+z^2+z^3)\left[V(1-z^3)-(z+2z^2+pz^3)\right]}
{(1-z^3)\left[1-pz-z^2-2z^3-(p-1)z^4\right]}.
\tag{13}
\]

The Perron pole cancels by the definition of `V`. Section 3 puts every other characteristic root strictly inside the unit disk. Thus the only remaining poles of (13) on or inside `|z|=1` are the simple third roots of unity. Equivalently, the remaining homogeneous recurrence modes decay exponentially, up to harmless polynomial factors if a root repeats. There is a unique period-three sequence `K_i` such that `R_n-K_(n mod 3) -> 0`.

Let `c_0=p,c_1=1,c_2=2`, with indices modulo three. Coefficient comparison in (13) gives

\[
K_i+(2p-1)K_{i-1}+K_{i-2}=p+3+c_i.
\]

If `S=K_0+K_1+K_2`, then

\[
S=\frac{4p+12}{2p+1},
\qquad
K_{i-1}=\frac{p+3+c_i-S}{2p-2}.
\tag{14}
\]

Every residue is strictly positive for `p>2`, because the smallest numerator is

\[
p+4-S=\frac{2p^2+5p-8}{2p+1}>0.
\]

Consequently each member of this family has only finitely many indices with `Q_n/P_n>V`, despite the strict ordinary gap when `p>=30`. The mechanism is a transient overshoot; negativity of the periodic limit is sufficient for some other families but is not necessary here. The general periodic-tail method is credited to Agent16's cited companion; equations (14) and the present family are the specialization used here.

## 7. Attainment and certificate files

Define

\[
w_0=0^{2p-2},\qquad
w_j=\varphi(w_{j-1})0^{c_j}\quad(1\le j\le6).
\]

The selected actual occurrence pair from Section 2 yields the factor

\[
R^{\mathrm{att}}_6=\varphi^6(0)w_6.
\]

It has length `(2p-1)B(p)+A(p)` and period `B(p)`. That period is least: a smaller period of this factor would put two occurrences of `w_6` at a distance smaller than its shortest return `P_6=B(p)`, contradicting the exact return statement. Its exponent is therefore precisely the ordinary critical exponent.

The exact replay is [pisot_quaternary_family_agent20.py](../sims/pisot_quaternary_family_agent20.py); its complete machine-readable output is [pisot_quaternary_family_agent20.json](pisot_quaternary_family_agent20.json). The polynomial-table SHA-256 is

`2c4ba711ef6b2f9a620821586e36e49eb833596a968e4fce3b2ef3eb613d824f`.

The script checks the Schur transformation identities and signs, all 97 positive coefficients, the exact forcing recurrence, the depth-six polynomials, and the stated rational `p=30` values. The proof of the word reduction, the root-count principle, and the all-index induction are explicit above; the finite replay does not replace them.

**Primary background source:** L. Dvořáková and M. Moravcová, *Critical exponent of infinite words coding beta-integers associated with simple Parry numbers*, [arXiv:2612.03610v1](https://arxiv.org/html/2612.03610v1), Theorem 5 and Sections 4–5. The precise general word reduction and the related newer companion results are credited with exact Git blobs above.
