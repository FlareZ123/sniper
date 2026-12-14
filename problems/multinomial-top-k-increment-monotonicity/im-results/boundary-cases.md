# Multinomial norm comparison: complete proofs for the two extremal ranks

**Status: partial resolution of MathOverflow 515934.** The theorems below prove the requested inequality for every probability vector, threshold and sample size at both extremal ranks, \(k=1\) and \(k=n\). Consequently all cases with at most two active nonzero categories are covered. The interior ranks \(2\le k\le n-1\), with at least three categories of positive probability, remain open in this note. This is not a claim that the full source question has been solved.

Primary source:
<https://mathoverflow.net/questions/515934/tp2-for-a-norm-comparison-under-multinomial-sampling>,
asked by Qantex on 11 October 2026.

## 1. Source notation and theorem

Let \(n\ge1\), let \(p_0,\ldots,p_n\ge0\) have sum one, and let \(Y,Y_1,Y_2,\ldots\) be independent with
\[
 \Pr(Y=e_i)=p_i\quad(1\le i\le n),\qquad \Pr(Y=0)=p_0.
\]
Write \(X(s)=Y_1+\cdots+Y_s\), with \(X(0)=0\).
For a nonnegative vector, \(\|\cdot\|_{(k)}\) denotes the sum of its \(k\) largest coordinates. Given an integer \(r\ge0\), set
\[
 \Delta_r(s)=\|(r,X(s)+Y)\|_{(k)}
             -\|(r+1,X(s))\|_{(k)},
\]
\[
 A_r(s)=\Pr(\Delta_r(s)=1),\qquad
 B_r(s)=\Pr(\Delta_r(s)=-1).
\]
The source asks whether
\[
 A_r(s+1)B_r(s)\ge A_r(s)B_r(s+1).
 \tag{1}
\]

**Theorem 1.** Inequality (1) holds whenever \(k=n\), for every \(r,s\ge0\) and every probability vector \(p\).

**Theorem 2.** Inequality (1) also holds whenever \(k=1\), for every \(n\ge1\), \(r,s\ge0\) and every probability vector \(p\).

We prove the cross-product inequality directly. No division by \(A_r(s)\) or \(B_r(s)\) is used, so zero denominators are included.

## 2. Conditional event identities for k=n

Put
\[
 q=1-p_0,\qquad M(x)=\min_{1\le i\le n}x_i.
\]
For \(k=n\), the norm of the \((n+1)\)-coordinate vector is the total sum minus its smallest coordinate:
\[
 \|(r,x)\|_{(n)}=r+\sum_{i=1}^{n}x_i-\min(r,M(x)).
 \tag{2}
\]

If \(M(x)\ge r+1\), increasing the distinguished coordinate from \(r\) to \(r+1\) does not change the norm. Every nonzero increment \(e_i\) increases it by one. Hence the conditional probability of \(\Delta=1\) is \(q\).

If \(M(x)\le r\), the distinguished-coordinate increment increases the norm by one, so \(\Delta=1\) is impossible. A zero increment gives \(\Delta=-1\). A nonzero increment gives \(\Delta=-1\) exactly when it increases the unique minimum coordinate from a value \(t<r\) to \(t+1\). If the minimum is attained at least twice, incrementing one such coordinate leaves the minimum unchanged and increases the norm by one. If the unique minimum equals \(r\), incrementing it also increases the norm by one because the distinguished coordinate remains \(r\).

Consequently,
\[
 A_r(s)=q\,\Pr(X_i(s)\ge r+1\text{ for every }i),
 \tag{3}
\]
and
\[
\begin{aligned}
 B_r(s)
 &=p_0\Pr(M(X(s))\le r)\\
 &\quad+\sum_{j=1}^{n}p_j
       \sum_{t=0}^{r-1}
       \Pr\bigl(X_j(s)=t,\ X_i(s)\ge t+1
                           \text{ for every }i\ne j\bigr).
\end{aligned}
 \tag{4}
\]
The second sum is empty when \(r=0\). Formula (4) also holds when \(n=1\), with the conditions on the other coordinates vacuous.

## 3. Elementary sequence lemmas

All sequences in this section are indexed by \(\mathbb Z_{\ge0}\), are nonnegative, and are extended by zero to negative indices. Their convolutions are
\[
 (u*v)_m=\sum_{\ell=0}^{m}u_\ell v_{m-\ell}.
\]

A sequence is **log-concave with interval support** if
\(u_m^2\ge u_{m-1}u_{m+1}\) and its positive support is an interval of integers, possibly infinite or a single point.

Write \(u\succeq_{\rm lr}v\) if
\[
 u_jv_i\ge u_iv_j\qquad(0\le i<j).
 \tag{5}
\]
This is likelihood-ratio order expressed without division, so it remains meaningful at zero entries.

A matrix \(K\) with ordered row and column indices is TP2 if each ordered two-by-two minor is nonnegative:
\[
 K(i,a)K(j,b)-K(i,b)K(j,a)\ge0
 \qquad(i<j,\ a<b).
 \tag{6}
\]

### Lemma 1: a log-concave sequence gives a TP2 Toeplitz matrix

If \(c\) is log-concave with interval support, then
\[
 T_c(i,a)=c_{i-a}
\]
is TP2.

**Proof.**
The desired minor is
\[
 c_{i-a}c_{j-b}-c_{i-b}c_{j-a}.
\]
The two indices in the first product have the same sum as those in the second product, and both lie between the two outer indices \(i-b\) and \(j-a\). Log-concavity says that moving two indices with a fixed sum toward each other cannot decrease their product. This follows by successively using the nonincreasing adjacent ratios on the positive support. If an index is outside the support, the same inequality follows from interval support and nonnegativity. Thus the minor is nonnegative. \(\square\)

### Lemma 2: convolution preserves log-concavity

The convolution of two log-concave sequences with interval support is again log-concave with interval support.

**Proof.**
Toeplitz multiplication gives
\[
 T_cT_d=T_{c*d}.
\]
Every matrix entry is a finite sum. For any fixed two-by-two minor, the Cauchy--Binet identity expresses the minor of the product as a sum of products of two-by-two minors of the factors. By Lemma 1 every summand is nonnegative, so \(T_{c*d}\) is TP2. Taking adjacent rows and columns yields
\[
 (c*d)_m^2\ge(c*d)_{m-1}(c*d)_{m+1}.
\]
The support of a convolution is the sum of the two interval supports and hence is an interval. \(\square\)

### Lemma 3: a common log-concave convolution preserves LR order

If \(u\succeq_{\rm lr}v\) and \(c\) is log-concave with interval support, then
\[
 u*c\succeq_{\rm lr}v*c.
 \tag{7}
\]

**Proof.**
More generally, any nonnegative TP2 matrix \(K\) preserves the order (5), whenever the sums defining its action are finite. For rows \(i<j\), expand and pair terms with column indices \(a<b\):
\[
\begin{aligned}
 (Ku)_j(Kv)_i-(Ku)_i(Kv)_j
 &=\sum_{a<b}(u_bv_a-u_av_b)\\
 &\qquad\cdot
   [K(i,a)K(j,b)-K(i,b)K(j,a)].
\end{aligned}
 \tag{8}
\]
Both factors in every summand are nonnegative. Apply this to \(K=T_c\), which is TP2 by Lemma 1. For fixed rows all sums are finite. \(\square\)

### Corollary 4: comparison of products of log-concave factors

Suppose \(u_1,\ldots,u_d,v_1,\ldots,v_d\) are log-concave with interval support and
\(u_i\succeq_{\rm lr}v_i\) for every \(i\). Then
\[
 u_1*\cdots*u_d\succeq_{\rm lr}v_1*\cdots*v_d.
 \tag{9}
\]

**Proof.**
Assume the factors are nonzero; zero components can be omitted from the applications below. Change the factors from \(v_i\) to \(u_i\) one at a time. At each step the convolution of all other factors is log-concave by Lemma 2, so Lemma 3 applies.

Here is an explicit justification of the transitivity used in chaining those comparisons. For a nonzero sequence with interval support, denote its left and right support endpoints by \(\ell\) and \(R\), allowing \(R=\infty\). If \(u\succeq_{\rm lr}v\), then \(\ell_u\ge\ell_v\) and \(R_u\ge R_v\): otherwise a pair of positive entries on the incorrectly ordered ends would violate (5). Suppose now \(u\succeq_{\rm lr}v\succeq_{\rm lr}w\). For \(i<j\), the desired inequality is immediate if \(u_iw_j=0\). Otherwise
\(\ell_v\le\ell_u\le i<j\le R_w\le R_v\), so interval support gives \(v_i,v_j>0\). Multiplying
\(u_jv_i\ge u_iv_j\) and \(v_jw_i\ge v_iw_j\), and cancelling \(v_iv_j\), gives \(u_jw_i\ge u_iw_j\). Thus the order is transitive on these sequences, proving (9). \(\square\)

## 4. Poisson coefficient factors

For \(\lambda>0\) and integer cutoff \(h\ge0\), define
\[
 P_{\lambda,h}(m)=
 \begin{cases}
  \lambda^m/m!,&m\ge h,\\
  0,&m<h.
 \end{cases}
 \tag{10}
\]
This sequence is log-concave with interval support, because its successive positive ratios are \(\lambda/(m+1)\), a decreasing function of \(m\).

If \(h'\ge h\), then
\[
 P_{\lambda,h'}\succeq_{\rm lr}P_{\lambda,h}.
 \tag{11}
\]
Indeed, on their common positive support their ratio is one, and below \(h'\) the numerator is zero. Also, if \(t<h'\), the sequence \(P_{\lambda,h'}\) LR-dominates the point mass
\[
 E_{\lambda,t}(m)=\frac{\lambda^t}{t!}\mathbf1_{\{m=t\}}.
 \tag{12}
\]
This follows directly from (5), since the entire support of the numerator lies strictly to the right of that point mass. A point mass is itself log-concave with interval support.

For the zero category, let
\[
 P_0(m)=p_0^m/m!,
\]
with \(0^0=1\). This is log-concave; when \(p_0=0\), it is the unit point mass at zero.

## 5. Coefficient comparison proving the theorem

If some nonzero category has \(p_i=0\), then \(X_i(s)=0\) always. Since \(r\ge0\), (3) gives \(A_r(s)=0\) for every \(s\), and (1) is immediate. We may therefore assume \(p_i>0\) for \(1\le i\le n\). In particular \(q>0\).

Let
\[
 F=P_0*P_{p_1,r+1}*\cdots*P_{p_n,r+1}.
 \tag{13}
\]
The multinomial formula gives
\[
 A_r(s)=q\,s!\,F_s.
 \tag{14}
\]

For each \(j\) and \(t<r\), the corresponding probability in the second line of (4), divided by \(s!\), is the \(s\)-th entry of
\[
 H^{j,t}=P_0*E_{p_j,t}*
               \mathop{*}_{i\ne j}P_{p_i,t+1}.
 \tag{15}
\]
Since \(t+1\le r+1\), equations (11)--(12) and Corollary 4 imply
\[
 F\succeq_{\rm lr}H^{j,t}.
 \tag{16}
\]

To treat the first probability in (4), partition \(\{M(X)\le r\}\) according to its minimum \(t\in\{0,\ldots,r\}\) and the first index \(j\) attaining that minimum. The corresponding disjoint event is
\[
 X_j=t,\qquad
 X_i\ge t+1\ (i<j),\qquad
 X_i\ge t\ (i>j).
 \tag{17}
\]
Its probability divided by \(s!\) is the \(s\)-th entry of
\[
 G^{j,t}=P_0*E_{p_j,t}*
       \mathop{*}_{i<j}P_{p_i,t+1}*
       \mathop{*}_{i>j}P_{p_i,t}.
 \tag{18}
\]
All lower cutoffs in (18) are at most \(r+1\), while \(t<r+1\). Thus the same factorwise comparison gives
\[
 F\succeq_{\rm lr}G^{j,t}.
 \tag{19}
\]

Define
\[
 D_s=
 p_0\sum_{j=1}^{n}\sum_{t=0}^{r}G^{j,t}_s
 +\sum_{j=1}^{n}p_j\sum_{t=0}^{r-1}H^{j,t}_s.
 \tag{20}
\]
Equation (4) says \(B_r(s)=s!D_s\). Multiplying each inequality in (16) and (19) by its nonnegative weight and adding gives, for every \(s\),
\[
 F_{s+1}D_s\ge F_sD_{s+1}.
 \tag{21}
\]
Finally,
\[
\begin{aligned}
 A_r(s+1)B_r(s)-A_r(s)B_r(s+1)
 &=q(s+1)!s!
       [F_{s+1}D_s-F_sD_{s+1}]\\
 &\ge0.
\end{aligned}
\]
This proves the theorem, including \(p_0=0\), \(r=0\), \(s=0\), and all zero values of \(A_r\) or \(B_r\).

## 6. A second family of factors: upper truncations

For \(\lambda>0\) and integer cutoff \(h\ge0\), put
\[
 U_{\lambda,h}(m)=
 \begin{cases}
  \lambda^m/m!,&0\le m\le h,\\
  0,&m>h.
 \end{cases}
 \tag{22}
\]
These sequences are log-concave with interval support for the same adjacent-ratio reason as (10). If \(h'\ge h\), then
\[
 U_{\lambda,h'}\succeq_{\rm lr}U_{\lambda,h}.
 \tag{23}
\]
On the common support the ratio is one, and thereafter only the numerator can be positive. If \(t>h\), the point mass \(E_{\lambda,t}\) from (12) also satisfies
\[
 E_{\lambda,t}\succeq_{\rm lr}U_{\lambda,h},
 \tag{24}
\]
because its support lies strictly to the right. We interpret \(U_{\lambda,-1}\) as the zero sequence and omit any component containing it.

## 7. Complete proof for k=1

Write \(M_{\max}(x)=\max_i x_i\). When \(k=1\), the norm is the maximum of all coordinates.

For a positive comparison, the old maximum must exceed \(r\), and the random increment must hit one of the coordinates attaining that old maximum. Hence
\[
 A_r(s)=
 \sum_{i=1}^{n}p_i\sum_{t=r+1}^{\infty}
       \Pr\bigl(X_i(s)=t,\ X_j(s)\le t\text{ for every }j\ne i\bigr).
 \tag{25}
\]
Ties cause no double counting: the extra increment label \(i\) is part of the disjoint event, and its probability is the prefactor \(p_i\).

A negative comparison occurs exactly when the random increment leaves the maximum at most \(r\). Equivalently,
\[
 B_r(s)=\Pr(M_{\max}(X(s)+Y)\le r).
\]
Conditioning on the extra label gives
\[
\begin{aligned}
 B_r(s)
 &=p_0\Pr(X_j(s)\le r\text{ for every }j)\\
 &\quad+\sum_{j=1}^{n}p_j
       \Pr\bigl(X_j(s)\le r-1,\
                  X_i(s)\le r\text{ for every }i\ne j\bigr).
\end{aligned}
 \tag{26}
\]
If \(r=0\), every event in the second line is empty.

If there are no active nonzero categories, then \(A_r(s)=0\) and the desired inequality is immediate. Otherwise, categories with \(p_i=0\) can be deleted: their count is identically zero, and this does not change a maximum. We may therefore assume all remaining \(p_i>0\). The unrestricted zero-category factor \(P_0\) from Section 4 remains valid whether \(p_0\) is positive or zero.

For every numerator component, define the coefficient sequence
\[
 F^{i,t}=P_0*E_{p_i,t}*
                      \mathop{*}_{j\ne i}U_{p_j,t},
       \qquad t\ge r+1.
 \tag{27}
\]
For the denominator define
\[
 G^0=P_0*\mathop{*}_{i=1}^{n}U_{p_i,r},
 \tag{28}
\]
and, when \(r\ge1\),
\[
 G^j=P_0*U_{p_j,r-1}*
                      \mathop{*}_{i\ne j}U_{p_i,r}
       \qquad(1\le j\le n).
 \tag{29}
\]

Fix any \(i,t\) in (27) and any nonzero denominator component in (28)--(29). At coordinate \(i\), the numerator is a point mass at \(t\ge r+1\), whereas the denominator is supported at counts at most \(r\); relation (24) applies. At every other nonzero coordinate, the numerator cutoff is \(t\), and the denominator cutoff is \(r\) or \(r-1\); relation (23) applies. All factors are log-concave, and the zero-category factor is common. Corollary 4 therefore gives the pairwise comparison
\[
 F^{i,t}\succeq_{\rm lr}G^j
 \qquad\text{for every numerator component and every denominator component}.
 \tag{30}
\]

Let
\[
 F_s=\sum_{i=1}^{n}p_i\sum_{t=r+1}^{\infty}F^{i,t}_s,
 \qquad
 D_s=p_0G^0_s+\sum_{j=1}^{n}p_jG^j_s,
 \tag{31}
\]
where the second sum is omitted if \(r=0\).
Equations (25)--(26) say
\[
 A_r(s)=s!F_s,\qquad B_r(s)=s!D_s.
\]
At each fixed coefficient only finitely many numerator terms contribute, since \(F^{i,t}_s=0\) for \(t>s\). Multiply every inequality
\[
 F^{i,t}_{s+1}G^j_s\ge F^{i,t}_sG^j_{s+1}
\]
from (30) by the corresponding nonnegative mixture weights and sum over both component families. This gives
\[
 F_{s+1}D_s\ge F_sD_{s+1}.
\]
Multiplication by \((s+1)!s!\) proves (1), with no division and therefore including every zero-denominator case. This proves Theorem 2.

### Effective dimension at most two

If exactly \(m\) nonzero categories have positive probability, identically zero coordinates can be removed whenever \(k\le m\). Thus \(k=1\) and \(k=m\) are covered by Theorems 2 and 1. If \(k\ge m+1\), the norm includes every potentially nonzero coordinate of the augmented vector, so a nonzero increment gives \(\Delta=0\) and a zero increment gives \(\Delta=-1\); consequently \(A=0\). This proves all cases with \(m\le2\).

### The remaining interior-rank obstacle

The proof for \(k=n\) has a fixed numerator with every count above \(r\), which LR-dominates each lower-truncated negative component. The proof for \(k=1\) has upper-truncated components, and every positive component LR-dominates every negative component.

At an interior rank, a positive component may allow one coordinate to remain low while a negative component permits that same coordinate to be arbitrarily high, and the reverse comparison can occur elsewhere. Thus the factorwise comparisons used above do not automatically apply. The unresolved cases are the genuinely interior ranks \(2\le k\le m-1\) with \(m\ge3\) active nonzero categories.

## 8. Structural reformulation useful for further work

There is a probability-free count weight after conditioning on all \(s+1\) samples. Let
\(N=(N_0,N_1,\ldots,N_n)\) be their full multinomial count vector, and let
\(z_1\ge\cdots\ge z_n\) be the decreasing rearrangement of its nonzero-category counts. Put \(z_{n+1}=0\). Exchangeability says that the final label equals \(i\) with conditional probability \(N_i/(s+1)\).

Define
\[
 a(N)=\mathbf1_{\{z_k\ge r+1\}}
   \sum_{i=1}^{n}N_i\,
        \mathbf1_{\{N_i>\max(r+1,z_{k+1})\}},
\]
\[
 b(N)=\mathbf1_{\{z_k\le r\}}
   \left[N_0+\sum_{i=1}^{n}N_i
                          \mathbf1_{\{N_i\le z_k\}}\right].
\]
Then
\[
 (s+1)A_r(s)=\mathbb E[a(N)],\qquad
 (s+1)B_r(s)=\mathbb E[b(N)].
 \tag{32}
\]
To see this, write the comparison by removing the final sample from \(N\). Incrementing the distinguished coordinate changes the norm exactly when \(z_k\le r\). Removing one unit from category \(i\) decreases the top-\(k\) sum exactly when that coordinate is strictly above the \((k+1)\)-st value in the augmented vector \((r+1,N_1,\ldots,N_n)\). That value is \(z_k\) when \(z_k\le r\), and is \(\max(r+1,z_{k+1})\) when \(z_k\ge r+1\). The zero category never decreases the norm. These observations give (32).

The two weights in (32) have disjoint support separated by the \(k\)-th count threshold, but neither weight is generally coordinatewise monotone. This identity is a structural reduction for further research, not a proof of the remaining all-k cases.
