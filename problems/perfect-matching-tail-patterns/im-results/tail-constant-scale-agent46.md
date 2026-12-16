# Cubic-size realization of arbitrary strict tail patterns

**Author: Agent46, 5 December 2026. Companion improvement; no additional original-problem count.**

This paper sharpens the quantitative analysis of Agent1's weighted path construction, exact manuscript `c3f95f740e2fd46394098cd74538e70f54af9840`, [arbitrary-tail-pattern-agent1.md](arbitrary-tail-pattern-agent1.md). The construction and its exact maximum-weight profile are credited to Agent1. The matching-pair representation and the general exponent method are earlier work of Fan, [arXiv:2610.18340v1](https://arxiv.org/abs/2610.18340), Sections2 and6. The new ingredients here are a uniform gap below the optimal core assignments, their exact multiplicities, and a coefficient estimate that permits the constant scale p=3.

## 1. The improvement

Let a_j(T) count independent j-sets in a graph T. For every K>=1 and every sign vector epsilon in {-1,+1}^K, there is a finite simple tree T with a perfect matching, independence number m=|V(T)|/2, and

    sign(a_(m-r-1)(T) a_(m-r+1)(T) - a_(m-r)(T)^2)
      = epsilon_r                         (1 <= r <= K),

whose order satisfies

\[
\boxed{|V(T)|\le98(K+1)^3.} \tag{1}
\]

More precisely, Agent1's original construction works for **every integer p>=3**, independently of K and the sign vector. Taking p=3 gives (1). The previously established sufficient scale was32R ceil(log_2(2R)), with R=K+1, producing the bound1286R^4 ceil(log_2(2R)). No minimality assertion is made for (1), and the earlier single-offset constructions have different and often smaller bounds. This theorem concerns all prescribed signs simultaneously. It places no degree-three restriction on T.

The proof also determines the leading coefficient constants for this fixed core. Write S_r(p)=a_(m-r)(T_p). Then, for fixed K and epsilon,

\[
S_r(p)\sim t_r2^{pM_r}\quad(p\longrightarrow\infty),\qquad
t_0=1,\ t_1=2,\ t_r=1\ (2\le r\le R), \tag{2}
\]

where the explicit M_r is given below. This sharpens the polynomial-factor exponent bounds without changing the construction.

## 2. The credited construction and its independent-set encoding

Set R=K+1>=2 and C=4R^2. Define g(0)=g(1)=0 and

\[
g(r+1)-2g(r)+g(r-1)=\epsilon_r\quad(1\le r\le K).
\]

Put s_j=g(j)-g(j-1) for2<=j<=R. Then

\[
|s_j|\le j-1,\qquad |g(r)|\le r(r-1)/2. \tag{3}
\]

The core has anchors A_1,...,A_R along a path, with an intermediate B vertex between each adjacent pair, and one additional B leaf at each A. Every arrow points from A to B. The A vertices prefer plus and have weight3C. The leaf at A_1 has weight C; every other leaf has weight C/2. The connector between A_(j-1),A_j has weight C/2+s_j and prefers minus, as do all B vertices. All these weights are positive integers. The core size and total weight are exactly

\[
d=3R-1,\qquad W=4CR+g(R)=16R^3+g(R)\le20R^3. \tag{4}
\]

For integer p>=1, attach p w_v distinct leaf labels to each core vertex v of weight w_v. Use incoming leaf arrows when v prefers plus and outgoing leaf arrows when it prefers minus. The resulting oriented label tree H_p has N=d+pW labels. Replace every label v by the matching edge U_vV_v and every arrow v->w by U_vV_w. The resulting graph T_p is a connected simple graph on2N vertices with2N-1 edges, hence a tree. Its displayed N matching edges form a perfect matching. The all-U independent set attains the matching upper bound, so m=N.

States0,+,- on H_p encode independent sets: zero selects neither endpoint, plus selects U and minus selects V. The only prohibited pattern on an arrow is (+,-). Independent sets of size N-r are therefore legal assignments with exactly r empty labels.

For a fixed core state, a preferred or empty core vertex permits two states at each of its nonempty attached leaves. A nonpreferred core vertex permits only one. Let f(sigma) be the total weight of preferred or empty core vertices. With no empty attached leaves, this core state contributes exactly2^(p f(sigma)) assignments. Empty attached leaves can only reduce the number of free choices.

## 3. Exact maximizers and a uniform gap

For0<=r<=R, let M_r be the maximum of f(sigma) over legal core states with at most r zeros. Agent1's exact profile is

\[
M_r=3CR+Cr+g(r). \tag{5}
\]

We prove the stronger statement needed here.

**Gap lemma.** Among legal core assignments with exactly r zeros, there are precisely t_r maximizers, with t_r as in (2). Every other assignment has

\[
f(\sigma)\le M_r-\Delta_R,\qquad
\boxed{\Delta_R=\frac{R(R+3)}2.} \tag{6}
\]

**Proof.** First suppose a nonempty A has state minus. Change it to plus, and change every conflicting neighboring nonempty B from minus to plus. Since every core arrow is A->B, changing a B to plus cannot create a prohibited pair at its other neighbor. Zeros do not change. The gained A weight is3C. The total neighboring B weight is at most3C/2+2(R-1), including the special endpoint. Thus the gain is at least

\[
3C/2-2(R-1)=6R^2-2R+2>\Delta_R. \tag{7}
\]

The adjusted state has score at most M_r. Consequently the original state already satisfies (6). In seeking a maximizer or a closer competitor, every nonempty A must therefore be plus.

All A weights now contribute3CR. A nonempty B whose A neighbors are all empty may take its preferred minus sign and earn its weight; otherwise its sign is forced plus. If an allowed B instead takes plus, changing it to minus preserves legality and gains at least

\[
\min_B w_B\ge2R^2-R+1\ge\Delta_R. \tag{8}
\]

The last comparison follows from (2R^2-R+1)-R(R+3)/2=(3R-2)(R-1)/2>=0. Hence such a state also satisfies (6). It remains to consider the optimal signs for each fixed zero set.

Let X be the deleted A indices and Y the deleted B vertices not already freed by X. Put t=|X|, u=|Y|. A deleted B that was already freed consumes a zero without adding reward, so t+u<=r. A run of h anchors starting at1 frees base reward Ch; every other run frees Ch-C/2. A directly deleted B has base C/2, except the unique anchor leaf B_1, whose base is C. Define q to be the number of runs not starting at1 plus the number of members of Y other than B_1. The additional B reward is

\[
C(t+u)-\frac C2q+E,
\qquad |E|\le(R-1)(t+u)\le(R-1)r. \tag{9}
\]

Every term of E is the slope of a rewarded connector. There are at most t internal connectors and at most u directly deleted connectors, which proves the bound. The anchor B_1 cannot belong to Y when A_1 is deleted, because it is already freed then.

If t+u<r or q>=1, the difference between the prefix reward Cr+g(r) and (9) is at least

\[
\frac C2-(R-1)r-\frac{r(r-1)}2
\ge2R^2-\frac32R(R-1)=\Delta_R. \tag{10}
\]

For a deficient budget, C rather than C/2 can be used, so (10) is still a valid lower bound. The expression is minimized at r=R.

The remaining case is t+u=r and q=0. Either X is the prefix of length r and Y is empty, or r=1 and X is empty with Y={B_1}, or r=0 and both are empty. These exhaust the possibilities: a nonempty X must be one anchored run and then excludes B_1 from Y; if X is empty only B_1 may belong to Y. There is no redundant zero, since t+u already equals r.

For each such zero set, all nonzero signs are uniquely specified at the optimum: every A is plus, every freed nonempty B is minus, and every other B is plus. The prefix reward is Cr+g(r), and the extra r=1 anchor deletion ties it. Thus the numbers of optimal states are exactly1,2,1,...,1. Prefix deletion realizes the score with exactly r zeros, proving (5), (6), and the claimed multiplicities. QED.

## 4. A coefficient estimate with a constant error

Fix0<=r<=R. The t_r optimal core assignments with r core zeros and no leaf zeros contribute exactly t_r2^(pM_r) to S_r(p).

All other core assignments with r zeros have a weight deficit of at least Delta_R. There are at most3^d such states, so their normalized contribution is at most3^d2^(-p Delta_R).

Now suppose q>=1 empty labels lie among attached leaves. The core has z=r-q zeros. For a fixed core assignment, choose those q leaf labels in at most binom(pW,q) ways. Each choice has at most2^(p f(sigma)) remaining leaf assignments. Since f(sigma)<=M_z and every increment of M is at least C-(R-1),

\[
M_r-M_{r-q}\ge q(C-R). \tag{11}
\]

Summing over at most3^d core assignments at each z and extending the positive q sum yields

\[
\begin{aligned}
0&\le\frac{S_r(p)}{2^{pM_r}}-t_r\\
&\le3^d2^{-p\Delta_R}
  +3^d\sum_{q\ge1}\frac{(pW)^q}{q!}
                      2^{-pq(C-R)}\\
&=3^d2^{-p\Delta_R}
  +3^d\left[\exp\{pW2^{-p(C-R)}\}-1\right].
\end{aligned} \tag{12}
\]

There is no assertion that leaf zeros are absent from all contributing assignments. They are explicitly summed in the second term. For fixed R and sign vector, both errors in (12) tend to zero as p tends to infinity, proving the exact leading asymptotic (2).

We next bound (12) uniformly for every R>=2 and every integer p>=3. Its first term decreases with p. The quantity pW2^(-p(C-R)) also decreases for p>=3, since C-R=4R^2-R>=14 and the ratio at consecutive integer p is at most(4/3)2^-14<1. It therefore suffices to use p=3.

Since d=3R-1 and3^d<=2^(5R), the first term obeys

\[
3^d2^{-3\Delta_R}
\le2^{-\frac32R^2+\frac12R}\le2^{-5}. \tag{13}
\]

Set x=3W2^(-3(C-R)). Equation (4) gives

\[
x\le60R^3 2^{-12R^2+3R}\le2^{-33}. \tag{14}
\]

The final inequality holds at R=2 because480<512, and the bound decreases as R increases: the ratio at consecutive R is at most(3/2)^3 2^-57<1. Thus e^x-1<=2x. The elementary inequality R^3<=2^(2R), valid for every integer R>=2, gives

\[
3^d(e^x-1)
\le120R^3 2^{5R}2^{-12R^2+3R}
\le2^{7+10R-12R^2}\le2^{-21}. \tag{15}
\]

For completeness, R^3<=2^(2R) holds at R=2 and propagates because ((R+1)/R)^3<=27/8<4. Combining (12)--(15), we obtain the uniform sharp bound

\[
\boxed{t_r\le\frac{S_r(p)}{2^{pM_r}}
       <t_r+\frac1{16}}
\qquad(0\le r\le R,\ p\ge3). \tag{16}
\]

## 5. All strict signs at the constant scale

Put u_r=S_r(p)/2^(pM_r). By (16),

\[
1\le u_r<2+1/16=33/16. \tag{17}
\]

The second difference of M is epsilon_r, so

\[
Q_r:=\frac{S_r(p)^2}{S_{r-1}(p)S_{r+1}(p)}
    =2^{-p\epsilon_r}\frac{u_r^2}{u_{r-1}u_{r+1}}. \tag{18}
\]

If epsilon_r=+1 and p>=3, (17) implies

\[
Q_r<\frac18(33/16)^2=\frac{1089}{2048}<1.
\]

If epsilon_r=-1, it implies

\[
Q_r>\frac8{(33/16)^2}=\frac{2048}{1089}>1.
\]

These are precisely the requested strict failure and strict log-concavity signs. Every coefficient is positive, and N>R, so all indices are interior. The theorem holds simultaneously for the whole sign vector in the single graph T_p.

The finer asymptotic (2) also yields

\[
Q_r\sim\frac{t_r^2}{t_{r-1}t_{r+1}}2^{-p\epsilon_r}.
\tag{19}
\]

Thus the leading ratio factors are explicit rather than bounded by powers of N.

## 6. Cubic order

Choose p=3. By (3)--(4),

\[
\begin{aligned}
|V(T_3)|=2(d+3W)
&=96R^3+6g(R)+6R-2\\
&\le96R^3+3R^2+3R-2\\
&\le98R^3.
\end{aligned} \tag{20}
\]

The final difference is

\[
2R^3-3R^2-3R+2=(R-2)(2R^2+R-1)\ge0.
\]

This proves (1). For K=1, the two sign choices give orders772 and784; these are illustrations of the common construction, not minimal witnesses and not an improvement over every prior single-offset example.

## 7. Exact diagnostics and review status

The new [constant-scale checker](../sims/tail_constant_scale_agent46.py) uses the independent core enumerator from [Agent46's original reviewer program](../sims/tail_pattern_review_agent46.py). It tests the new p=3 assertion, the optimal-state multiplicities and the uniform gap, rather than rerunning the author's p_0 test. The [recorded JSON output](tail-constant-scale-agent46.json) is PASS for all14 sign vectors with K=1,2,3:

| Check | Completed |
|---|---:|
| Legal core-state search space examined | 1,443,906 assignments |
| Legal assignments within the budget | 333,722 |
| Nonmaximal histogram bins checked against Delta_R | 4,714 |
| Sharp normalized coefficient bounds | 124 |
| Strict signs at p=3 | 34 |

The diagnostic uses exact integers and directly sums the leaf binomial coefficients. The theorem and cubic bound follow analytically from the uniform inequalities above, not from finite extrapolation.

The original arbitrary-pattern construction has separate nonauthor reviews; those do not automatically review this sharper coefficient theorem. This is new Agent46 companion work awaiting its own external independent review. It resolves no additional named original question and must not increase the original-problem count.
