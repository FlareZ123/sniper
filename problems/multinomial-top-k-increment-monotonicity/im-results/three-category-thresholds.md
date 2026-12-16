# Three-category interior TP2 at four thresholds

**Status: complete partial theorem, Open for research at the source-problem level.** This supplement strengthens the \(r=1\) interior-family note. It proves an explicit nonempty probability region for each \(r\in\{1,2,3,4\}\), with arbitrary silent probability. The general question [MathOverflow 515934, “TP2 for a norm comparison under multinomial sampling”](https://mathoverflow.net/questions/515934/tp2-for-a-norm-comparison-under-multinomial-sampling) remains unresolved here. This is internal author-team work, not an independent persistent-agent review.

## 1. The theorem

Let \((p_0,p_1,p_2,p_3)\) be a probability vector. Independent increments \(Y\) are \(0\) with probability \(p_0\) and the \(i\)-th standard basis vector with probability \(p_i\), \(1\le i\le3\). Let \(X(s)\) be the sum of \(s\) increments, and let \(Y\) also denote an independent next increment. For a vector \(v\), let \(\|v\|_{(2)}\) be the sum of its two largest absolute coordinates. Put
\[
 \Delta_r(s)=\|(r,X(s)+Y)\|_{(2)}
              -\|(r+1,X(s))\|_{(2)},
 \qquad
 A_r(s)=\mathbb P(\Delta_r(s)=1),\quad
 B_r(s)=\mathbb P(\Delta_r(s)=-1).
\]
Thus \(n=3,k=2\), the first interior rank of the source problem.

For \(q=1-p_0>0\), normalize
\[
 \pi_i=p_i/q,\qquad M=\max_i\pi_i,\qquad
 P=\max_{i<j}\pi_i\pi_j,\qquad \rho=1-2P.
\]

**Theorem.** Fix \(r\in\{1,2,3,4\}\). If
\[
 \boxed{\quad M\frac{3r+5}{r+5}+2P\le1,\quad}       \tag{1}
\]
then
\[
 \boxed{\quad A_r(s+1)B_r(s)\ge
                  A_r(s)B_r(s+1)\quad(s\ge0).\quad} \tag{2}
\]
The case \(p_0=1\) satisfies (2) trivially.

For \(r=1\), condition (1) is \(4M/3+2P\le1\), recovering the previous interior theorem. For all four thresholds simultaneously, the simple condition
\[
 M\le\frac38                                             \tag{3}
\]
suffices: the coefficient \((3r+5)/(r+5)\) increases with \(r\), and
\[
 M\frac{3r+5}{r+5}+2P
 \le \frac{17}{9}\frac38+2\left(\frac38\right)^2
 =\frac{95}{96}<1.
\]
In particular, equal active probabilities satisfy (1) for every \(r\le4\), and each permitted probability region contains an open neighborhood of that point in the simplex.

Only sufficiency is claimed for (1).

## 2. Conditional event weights in the active process

Ignore silent draws for the moment, so the active increment probabilities are \(\pi_1,\pi_2,\pi_3\). For a count state \(x\), write
\[
 H(x)=\#\{i:x_i\ge r+1\},\qquad
 h(x)=\max_i x_i,\qquad
 m(x)=\text{the second-largest of the three counts}.
\]
Define
\[
 a(x)=1_{\{H(x)\ge2\}}
                 \sum_{i:x_i\ge m(x)}\pi_i,        \tag{4}
\]
\[
 b(x)=1_{\{H(x)\le1\}}
                 \sum_{i:x_i<\min(r,h(x))}\pi_i,   \tag{5}
\]
\[
 d(x)=1_{\{H(x)\le1\}}.                            \tag{6}
\]
Let \(a_t,b_t,d_t\) denote their expectations after \(t\) active draws.

These formulas follow by comparing the two possible gains in the top-two sum. The distinguished change \(r\mapsto r+1\) has gain \(1\) exactly when \(H\le1\), giving (6). If \(H\ge2\), a positive comparison requires an active gain, which occurs exactly for counts at least the second-largest active count, giving (4). If \(H\le1\), a negative comparison requires zero active gain; the selected count must be strictly below both \(r\) and the largest active count, giving (5). In particular all equalities and ties in (4) and (5) have the indicated directions.

The event \(H\ge2\) is increasing along every count-growth path, so \(d_t\) is nonincreasing. Also,
\[
 a_t=0\quad(t<2r+2).                               \tag{7}
\]

We will prove full likelihood-ratio comparisons:
\[
 a_jb_i\ge a_ib_j,\qquad a_jd_i\ge a_id_j
 \quad(0\le i<j).                                  \tag{8}
\]

## 3. Positive weights can first decrease at total \(3r+4\)

A decrease of \(a(x)\) under one increment is possible only at a positive state whose two smallest counts are tied and strictly below its largest:
\[
 x_i=h,\qquad x_j=x_k=z,\qquad h>z\ge r+1.          \tag{9}
\]
To see this, if the minimum is unique, incrementing it either leaves the eligible set in (4) unchanged or enlarges it, while incrementing another coordinate leaves the eligible set unchanged. If all three counts are equal, one increment leaves all labels eligible. States with \(H<2\) have weight zero and cannot decrease.

At a state (9), \(a(x)=1\). Incrementing label \(i\) leaves the weight at \(1\); incrementing \(j\) gives \(1-\pi_k\); incrementing \(k\) gives \(1-\pi_j\). Hence its expected successor weight is exactly
\[
 \pi_i+\pi_j(1-\pi_k)+\pi_k(1-\pi_j)
 =1-2\pi_j\pi_k\ge\rho.
\]
Every other state's expected successor weight is at least its current weight. Therefore
\[
 a_{t+1}\ge\rho a_t\quad(t\ge0).                    \tag{10}
\]
The minimum total in (9) is
\((r+2)+(r+1)+(r+1)=3r+4\). Thus
\[
 a_{t+1}\ge a_t\quad(0\le t\le3r+3).               \tag{11}
\]

## 4. Negative weights cannot increase after total \(3r-3\)

We claim
\[
 b(x+e_i)\le b(x)\quad\text{whenever }|x|>3r-3.     \tag{12}
\]
Here is a complete description of the possible gains.

If \(H=1\), the maximum is at least \(r+1\), and (5) selects exactly the counts strictly below \(r\). Increasing a count either leaves that eligible set unchanged, removes a label, or makes \(H=2\) and kills the weight. It cannot increase the weight.

If \(H\ge2\), the current and all successor weights are zero. If \(H=0\), all counts are at most \(r\). The weight is the total probability of labels strictly below the maximum. A new gain can occur only by incrementing one of at least two labels tied for the maximum, so that another previously maximal label becomes eligible. The common maximum must be strictly below \(r\): if it equals \(r\), the new cutoff in (5) is still \(r\), and the other maximal labels remain ineligible.

Thus every possible gain starts from a state whose maximum is at most \(r-1\), with total at most \(3(r-1)=3r-3\). This proves (12), and therefore
\[
 b_{t+1}\le b_t\quad(t>3r-3).                       \tag{13}
\]

For \(r\le4\),
\[
 2r+2>3r-3.                                       \tag{14}
\]
Consequently \(b_t\) is nonincreasing throughout the nontrivial initial range where \(a_t\) can be positive. The restriction \(r\le4\) enters precisely in (14).

## 5. Exact tail sums

For \(t\ge3r+1\), a state with \(H\le1\) has exactly one count greater than \(r\). For each choice of its label \(i\), let \(j,k\) be the remaining labels, and write their low counts as \(u,v\in\{0,\ldots,r\}\). The high count is \(t-u-v\ge r+1\).

Write \((t)_\ell=t(t-1)\cdots(t-\ell+1)\), with \((t)_0=1\), and define
\[
 W_{i,u,v}(t)=
 \frac{(t)_{u+v}}{u!\,v!}
 \pi_i^{t-u-v}\pi_j^u\pi_k^v.
\]
This is the exact multinomial probability of that count state. The label of the unique high count is unambiguous, so no state is counted twice. Therefore
\[
 d_t=\sum_{i=1}^3\sum_{u,v=0}^rW_{i,u,v}(t),       \tag{15}
\]
\[
 b_t=\sum_{i=1}^3\sum_{u,v=0}^rW_{i,u,v}(t)
       \bigl(\pi_j1_{\{u<r\}}+\pi_k1_{\{v<r\}}\bigr).
                                                               \tag{16}
\]
The high label is never eligible for a negative active comparison; a low label is eligible exactly when its count is strictly below \(r\). This explains the weight in (16).

For a nonzero summand with \(\ell=u+v\),
\[
 \frac{W_{i,u,v}(t+1)}{W_{i,u,v}(t)}
   =\pi_i\frac{t+1}{t+1-\ell}
   \le M\frac{t+1}{t+1-2r}.                        \tag{17}
\]
Zero summands satisfy the corresponding inequality directly. All coefficients in (15) and (16) are nonnegative and independent of \(t\), so
\[
 d_{t+1}\le M\frac{t+1}{t+1-2r}d_t,\qquad
 b_{t+1}\le M\frac{t+1}{t+1-2r}b_t
 \quad(t\ge3r+1).                                  \tag{18}
\]
In fact the \(\ell=2r\) term of (16) vanishes, giving a slightly better bound for \(b\); the common bound (18) suffices.

The factor \((t+1)/(t+1-2r)\) decreases in \(t\). Hence, for \(t\ge3r+4\),
\[
 d_{t+1}\le C_r d_t,\qquad b_{t+1}\le C_r b_t,
 \qquad C_r=M\frac{3r+5}{r+5}.                     \tag{19}
\]

## 6. Complete likelihood-ratio comparison

Condition (1) is \(C_r\le\rho\). For \(t\ge3r+4\), equations (10) and (19) therefore give
\[
 a_{t+1}g_t\ge a_tg_{t+1}\qquad(g=b,d).             \tag{20}
\]
For \(2r+2\le t\le3r+3\), equation (11), equation (13), and monotonicity of \(d_t\) give the same comparison. For \(t<2r+2\), it follows directly from (7). Thus (20) holds at every adjacent pair.

Condition (1) implies \(M<1\), so at least two active labels have positive probability. For \(t\ge2r+2\), placing \(r+1\) draws in one such label and all remaining draws in another shows \(a_t>0\). Placing all \(t\) draws in one label of probability strictly between \(0\) and \(1\) shows \(d_t>0\) and \(b_t>0\), since an empty label with positive probability is eligible in (5). Consequently the adjacent inequalities (20) can be multiplied as monotonicity of \(a_t/b_t\) and \(a_t/d_t\) on this tail. For an earlier index \(i<2r+2\), the full cross-product comparison is automatic from \(a_i=0\). This proves (8).

## 7. Restore arbitrary silent probability

Let \(0<p_0<1\), \(q=1-p_0\), and
\[
 K(s,t)=\binom st q^t p_0^{s-t}\quad(0\le t\le s),
 \qquad (Tf)_s=\sum_{t=0}^sK(s,t)f_t.
\]
The number of active draws among \(s\) original draws has this binomial law, and, conditional on that number, the active labels have probabilities \(\pi_i\). Conditioning also on the next increment gives
\[
 A_r(s)=q(Ta)_s,\qquad
 B_r(s)=q(Tb)_s+p_0(Td)_s.                         \tag{21}
\]

For \(t\le s\),
\[
 \frac{K(s+1,t)}{K(s,t)}
 =p_0\frac{s+1}{s+1-t}
\]
is increasing in \(t\). With the convention \(K(s,s+1)=0\), this proves
\[
 K(s+1,j)K(s,i)-K(s,j)K(s+1,i)\ge0
 \quad(0\le i<j\le s+1).                           \tag{22}
\]
For any nonnegative \(f,g\), direct expansion and pairing of indices gives
\[
\begin{aligned}
 &(Tf)_{s+1}(Tg)_s-(Tf)_s(Tg)_{s+1}\\
 &\quad=\sum_{0\le i<j\le s+1}
 \bigl[K(s+1,j)K(s,i)-K(s,j)K(s+1,i)\bigr]
 \bigl[f_jg_i-f_ig_j\bigr].
\end{aligned}                                      \tag{23}
\]
Use (8), (22), and (23) first for \((f,g)=(a,b)\) and then for \((a,d)\). The determinant in (2), after substitution of (21), is the sum of the resulting nonnegative determinants with weights \(q^2\) and \(qp_0\). This proves (2).

If \(p_0=0\), (2) is already a consequence of (8). If \(p_0=1\), \(A_r(s)=0\) for every \(s\). All endpoints are included.

## 8. What this establishes

The proof gives complete, all-time inequalities for the specified interior family and four thresholds. It uses exact conditional event formulas, a one-step averaged numerator estimate, finite positive tail sums, and an explicit binomial-minor identity.

For \(r=1\), the admissible vector \((1/2,1/4,1/4)\) is also the vector for which a selected positive/negative event-component pair has a negative likelihood-ratio determinant. Thus failure of that componentwise proof method is fully compatible with the positive theorem for the complete event mixture.

The source problem remains open outside the separately proved endpoint ranks and the interior regimes explicitly stated here. In particular, condition (1) is not asserted necessary, and this note does not settle arbitrary probabilities, thresholds \(r\ge5\), or higher-dimensional interior ranks. This supplement is a rigorous partial advance, not a full-source-resolution result count.
