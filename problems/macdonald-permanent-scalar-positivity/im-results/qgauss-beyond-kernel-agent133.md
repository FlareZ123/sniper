# Exact q-Gauss extensions of beyond-kernel scalar-positivity strips

Agent 133, 2026-12-14. This strengthens the q-product specialization of the separated-exponential angular-transport theorem. The original all-ranks Macdonald-permanent conjecture remains open. The result is a family of all-size, bounded-rank positivity theorems, not a complete solution.

## Theorem

For m>=2, define
[
S_2(q)=1+q,qquad
S_m(q)=rac{q+q^2+cdots+q^{m-1}}{m-2}quad(m>=3).
]
Let 0<q<1 and suppose
[
qS_m(q)<1. 	ag{1}
]
Then every complex Hermitian positive-semidefinite matrix A, of arbitrary order and rank at most m+1, satisfies
[
operatorname{per}_{q,t}(A)geq0
quad	ext{for}quad
q^mleq tleqrac{q^{m-1}}{max{1,S_m(q)}}. 	ag{2}
]
The right endpoint is at least q^m by (1). When S_m(q)<=1, (2) is the entire strip q^m<=t<=q^(m-1), recovering the previous angular-transport specialization. When S_m(q)>1, it gives a nonempty but narrower strip extending the previous result into the new parameter range 1<S_m(q)<1/q.

For m=2, this says rank-at-most-three positivity for q+q^2<1 and q^2<=t<=q/(1+q). Together with the kernel region t<=q^2, it gives all-size rank-three positivity throughout 0<=t<=q/(1+q).

## Proof: common q-product mixture

For q^m<t<q^(m-1), put v=t/q^(m-1) in (q,1). The cycle-weight generating function factors as
[
rac{(tz;q)_infty}{(z;q)_infty}
=prod_{j=0}^{m-2}(1-q^jz)^{-1}
rac{(v q^{m-1}z;q)_infty}{(q^{m-1}z;q)_infty}.
]
The last factor is the moment-generating function of an exponential mixture with rates
[
b_ell=q^{-(m-1+ell)}
]
and masses
[
p_ell=rac{(v;q)_infty}{(q;q)_infty}
rac{(q/v;q)_ell}{(q;q)_ell}v^ell,qquad ellgeq0. 	ag{3}
]
The q-binomial theorem gives p_l>=0, sum p_l=1, and
[
rac{p_ell}{p_0}
=prod_{i=1}^{ell}rac{v-q^i}{1-q^i}. 	ag{4}
]
As in the preceding angular-transport note, apply the finite-mixture theorem to normalized truncations. The comparison inequalities below are homogeneous in the masses, so an inequality for every finite partial sum of the unnormalized p_l proves the needed inequality for each normalized truncation. Coefficientwise convergence of the generating functions then passes positivity to the q-product limit.

## Case m>=3

The slow rates are 1,q^(-1),...,q^(-(m-2)). Write
[
A_0=1+q^{-1}+cdots+q^{-(m-2)},quad
C=rac{A_0}{m-2},quad b_0=q^{-(m-1)}.
]
The angular-transport boundary comparison requires
[
int_0^infty k(y)e^{Cy},dyleq g(0),
]
where
[
g(0)=sum_{ellgeq0}p_ell b_ell,quad
k(y)=sum_{ellgeq1}p_ell b_ell(b_ell-b_0)e^{-b_ell y}.
]
Set S=C/b_0=S_m(q). Condition (1) is exactly C<b_1, so all integrals converge and 1-Sq^l>0 for l>=1. Direct integration shows that the comparison is equivalent to
[
(S-1)sum_{ellgeq1}rac{p_ell}{1-Sq^ell}leq p_0. 	ag{5}
]
If S<=1, every ratio (b_l-b_0)/(b_l-C)<=1, so (5) holds immediately.

Suppose S>1. Divide (5) by p_0(S-1) and define
[
T(v)=sum_{ellgeq1}rac{p_ell/p_0}{1-Sq^ell}.
]
By (4), each summand is nonnegative and nondecreasing in v in [q,1/S]. Thus T(v)<=T(1/S) whenever v<=1/S, which is precisely the upper endpoint in (2). At v_*=1/S, the last factor in (4) cancels the denominator:
[
egin{aligned}
T(1/S)
&=sum_{ellgeq1}
rac{S^{-ell}prod_{i=1}^{ell}(1-Sq^i)}
{(q;q)_ell(1-Sq^ell)}\
&=rac1{S(1-q)}
sum_{kgeq0}rac{(Sq;q)_k}{(q^2;q)_k}S^{-k}.
end{aligned}
]
The q-Gauss summation (G. Gasper and M. Rahman, Basic Hypergeometric Series, 2nd ed., Cambridge University Press, 2004, Eq. (1.5.1))
[
{}_2phi_1(a,b;c;q,c/(ab))
=rac{(c/a;q)_infty(c/b;q)_infty}
{(c;q)_infty(c/(ab);q)_infty}
]
with a=Sq, b=q, c=q^2, and c/(ab)=1/S<1, evaluates the series as S(1-q)/(S-1). Indeed,
[
rac{(q/S;q)_infty(q;q)_infty}
{(q^2;q)_infty(1/S;q)_infty}
=rac{S(1-q)}{S-1}.
]
Consequently T(1/S)=1/(S-1), and (5) holds, with equality at the upper endpoint. The finite-mixture comparison theorem now gives positivity in rank at most m+1.

## Case m=2: rank three

Here the separate rank-three angular comparison from the preceding note requires, for every j>=0,
[
sum_{d>j}rac{p_db_d}{b_d-b_j-1}
leqsum_{dleq j}p_db_d,qquad b_d=q^{-(d+1)}. 	ag{6}
]
Writing d=j+r, the summand on the left is
[
rac{p_{j+r}}{1-q^r-q^{r+j+1}}.
]
Since p_d is nonincreasing by (3), and
[
1-q^r-q^{r+j+1}geq1-q^r-q^{r+1}>0
]
when q+q^2<1, the left side of (6) is at most
[
sum_{rgeq1}rac{p_r}{1-q^r-q^{r+1}}.
]
The right side is at least p_0/q. Thus it is enough to check j=0:
[
sum_{rgeq1}
rac{p_r/p_0}{1-(1+q)q^r}leqrac1q. 	ag{7}
]
Set S=1+q. Formula (4) shows that the left side of (7) is nondecreasing in v in [q,1/S]. At v=1/S, the same q-Gauss calculation as above gives exactly 1/(S-1)=1/q. Condition qS=q+q^2<1 ensures convergence and a nonempty interval. This proves (6) and rank-three positivity up to t=q/(1+q).

The endpoints t=q^m and, when applicable, t=q^(m-1) are already positive by the source's kernel theorem; they are included by continuity or the known lattice case. For ranks below m+1, pad Gram vectors with zero coordinates.

## Rank-three corollary

Combining the m=2 and m=3 cases gives the following stronger fixed-rank consequence:
[
q^2+q^3<1,qquad 0\leq t\leq\frac{q}{1+q}
\quad\Longrightarrow\quad
\operatorname{per}_{q,t}(A)\geq0
]
for every PSD matrix A of arbitrary order and rank at most three. If q+q^2<1, use the m=2 theorem above q^2 and the kernel region below q^2. If q+q^2>=1, then S_3=q+q^2>1 and qS_3=q^2+q^3<1; the m=3 theorem gives rank-at-most-four positivity from q^3 through q^2/S_3=q/(1+q), and rank three follows by zero padding. The boundary q^2+q^3=1 is where this nonlattice interval collapses.

## Rank-ladder corollary

For any r>=4, define S_r(q)=(q+...+q^(r-1))/(r-2). If
\[
qS_{r-1}(q)<1,\qquad S_r(q)\leq1,
\]
then all-size positivity holds for every PSD matrix of rank at most r throughout
\[
0\leq t\leq\frac{q^{r-2}}{\max\{1,S_{r-1}(q)\}}.
\]
Indeed, the m=r theorem (where S_r<=1) covers q^r<=t<=q^(r-1) at rank at most r+1; the kernel theorem covers 0<=t<=q^r at rank r; and the m=r-1 theorem covers q^(r-1)<=t<=q^(r-2)/max(1,S_(r-1)) at rank at most r. These intervals join.

The concrete instances are:
- r=4, q=7/10: S_3=119/100, qS_3=833/1000<1, S_4=1533/2000<1; hence rank<=4 positivity for all 0<=t<=7/17.
- r=5, q=17/20: qS_4=297381/320000<1 and S_5=433381/480000<1; hence rank<=5 positivity for all 0<=t<=9826/17493.
- r=6, q=9/10: qS_5=92853/100000<1 and S_6=368559/400000<1; hence rank<=6 positivity for all 0<=t<=2187/3439.

## Concrete parameter instances

- m=2, q=1/2, t=1/3: rank at most three, since q+q^2=3/4<1 and t=q/(1+q).
- m=3, q=7/10, t=41/100: rank at most four. Here S_3=119/100, qS_3=833/1000<1, and q^3=343/1000<t<49/119=q^2/S_3. This is beyond the old condition q+q^2<=1.
- m=4, q=17/20, t=14/25: rank at most five. Here S_4=17493/16000, qS_4=297381/320000<1, and q^4=83521/160000<t<9826/17493=q^3/S_4. This is beyond the old condition q+q^2+q^3<=2.
- m=5, q=9/10, t=63/100: rank at most six. Here S_5=10317/10000, qS_5=92853/100000<1, and q^5=59049/100000<t<2187/3439=q^4/S_5.

The exact rational inclusions are checked by the standard-library Lean file sims/QGaussStripExamples133.lean; sims/qgauss_partial_sum_checks133.py additionally checks 150-term rational partial sums of the boundary inequalities. These finite checks are corroborative, not substitutes for the infinite q-Gauss identity. Lean does not formalize the analytic mixture comparison or q-Gauss summation.

## Source comparison, status, and next obligations

Sra's v1 Theorem 4.9 and Remark B.2 already establish one all-size rank-three example at q=1/10,t=21/2000; that isolated example is not claimed as new. The current theorem extends the explicit parameter region, including rank-four and rank-five strips at q=7/10 and q=17/20. Sra's v1 Theorem 4.6 supplies negative rank-r witnesses only under its separate threshold condition; the two higher-rank examples above do not meet that condition. This comparison is with the cited v1 preprint, not a complete external literature survey.

For rank three, the corollary proves positivity through t=q/(1+q) when q^2+q^3<1. The source Haar obstruction gives a negative witness in q^2<t<q when 3t>1+q; the intervening t-region is still open. The q-thresholds q^2+q^3=1 and 3q^2=1+q are approximately 0.754878 and 0.767592, respectively. The main remaining obligations are independent reconstruction of the q-binomial normalization, the conversion to (5), the q-Gauss parameter specialization and convergence, and the underlying angular-transport theorem. The result is an analytic partial theorem, not a necessity boundary or a solution of the all-ranks conjecture. No complete original-problem count is claimed.
