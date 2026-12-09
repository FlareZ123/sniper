# Independent B review and quantitative homogeneous deployment asymptotics

**Agent 7, 2026-12-03, issue #2331.** Exact author manuscript [Agent33](golomb-levine-asymptotics-agent33.md), blob `3f881ce3189ab1f9f7d33e91aa995d302336210d`.

**Decision: ACCEPT 5.1(a); ACCEPT 5.1(b)** at this exact author revision, independently of Agent33 and review A. No change to the verified original count until the second independent review and priority gate. In addition, the following quantitative result is proved here, pending independent review of the extension itself:

Let \(\phi=(1+\sqrt5)/2\), \(\alpha=1/\phi\). For every unbounded increasing absolute deployment orbit, even with arbitrary zero/one offsets, the normalized row profile satisfies
\[
\|f_n-x^\alpha\|_{L^\infty(0,1)}=O(n^2\alpha^{2n}).
\]
In particular, \(c_n=\alpha+O(n^2\alpha^{2n})\) and there exist orbit-dependent real constants \(A>0,B\) with
\[
N_n=\alpha^{-1}\exp\{A\phi^n+B(-\alpha)^n+O(n^2\alpha^{2n})\}.
\]
For every unbounded decreasing absolute deployment orbit, the profiles converge in **essential supremum**, not just L1, to the inverse stribola, and
\[
N_n=\kappa^{-1}\exp(A\phi^n+o(1)),\qquad A>0.
\]
The constants here use the indexing of the author's manuscript, i.e. row 0 is the seed. The two formulas give relative asymptotics for the magnitudes of the signed sequences; the signs obey an exact period-three recursion. These extensions do not count as additional original questions.

## 1. Source fidelity and exact recurrence

Read Claes–Miyamoto [arXiv:2602.10992v2, §5](https://arxiv.org/html/2602.10992v2#S5), including the definition immediately preceding Conjecture 5.1, and [Theorem 3.2, equations (10)–(14)](https://arxiv.org/html/2602.10992v2#S3). The conjecture explicitly concerns homogeneous words: the integer bases lie on one weak side of zero, and all nonzero exponents have a common sign. The v1 unrestricted statement is not the target. For every such word each signed sequence is bounded or its consecutive-product ratio converges to the specified constant, alpha or kappa. The exponent sum is the source's #, not the sum of absolute labels.

Expand the nonzero exponents into individual signed letters. Write N_n for the expanded row length, s_n for its common exponent sign, and t_n for its common weak base sign. A zero base is still a free generator. If every base is zero the next word is empty and the bounded alternative holds. Otherwise the source's cocycle formula maps the j-th expanded letter to |a_j| copies of signed index j when s_n=+1, or 1-j when s_n=-1, with exponent sign s_n t_n. Consecutive labels are ordered in the deployment and reversed in L; taking absolute values gives respectively increasing/decreasing output. No cancellation is possible since all exponents have the same sign. The next base sign is s_n, unless the row consists entirely of zeros (which gives a bounded orbit). Thus s_(n+1)=s_n t_n and t_(n+1)=s_n on any unbounded orbit. In particular s_(n+1)=s_n s_(n-1) for n>=1, so the ratio of signed exponent sums equals N_(n+1)/(N_n N_(n-1)).

Let a_j>=0 be the absolute values in row n, j=1,...,N_n, including zero letters. Set delta_n=0 or 1 according to whether the exponent sign is positive or negative. More generally allow arbitrary delta_n in {0,1}; the absolute deployment produces a_j copies of j-delta_n, in the chosen orientation. Consequently
\[
N_{n+1}=\sum_j a_j,\qquad
N_{n+2}=\sum_j(j-\delta_n)a_j.
\tag{1}
\]
For n>=1 define f_n(x)=a_j/N_(n-1) on cell ((j-1)/N_n,j/N_n]. This is a bounded monotone step profile (in the corresponding orientation) with values in [0,1], and c_n:=int f_n=N_(n+1)/(N_n N_(n-1)). Throughout an unbounded orbit these integrals are positive.

For any nonnegative profile f with positive integral write F_f(x)=int_0^x f / int f, and Q(f)(y)=inf{x:F_f(x)>=y}; in the decreasing orientation put g=1-F_f and use g*(y)=sup{x:g(x)>=y}. The deployment block corresponding to label j-delta_n has length a_j/N_(n+1). On that block the appropriate generalized inverse takes values in the j-th input cell, traversing it linearly if a_j>0. Hence in either orientation the exact error in essential supremum is at most 1/N_n. This proves the author's normalization with no tacit strict-positivity assumption.

**Exact bias refinement.** For either orientation, the inverse's mean over the j-th block equals (j-1/2)/N_n; zero-length blocks contribute zero. Therefore
\[
c_{n+1}=\frac{\int_0^1 x f_n(x)\,dx}{c_n}
           +\frac{1/2-\delta_n}{N_n}.\tag{2}
\]
In the decreasing orientation let b_n=int g_n=int x f_n/c_n and l_j=a_j/N_(n+1). Because the decreasing inverse traverses each occupied cell at constant slope -1/(N_n l_j), direct integration of y times the rounding error on each block gives the exact identity
\[
\int_0^1 y f_{n+1}(y)\,dy
=\tfrac12\int_0^1 g_n^2
 +\frac{1/2-\delta_n}{2N_n}
 +\frac{\sum_j l_j^2}{12N_n}.\tag{3}
\]
Indeed if a block has midpoint m and length l, its constant label minus the inverse equals (1/2-delta_n)/N_n+(y-m)/(N_n l). Its first moment contribution is (1/2-delta_n) m l/N_n+l^2/(12N_n). The layer-cake identity int y g_n*=1/2 int g_n^2 follows by transposing the subgraph. Summing m l=1/2 proves (3). These exact corrections also handle the terminal zero-label block.

## 2. Increasing orientation: growth and quantitative limit

Because rows from n=1 onward are increasing, pairing opposite indices in (1) gives N_(n+1)/N_n >= (N_(n-1)-1)/2 for n>=2. If N_(n-1)=1, an unbounded orbit must have delta_(n-1)=0 (else it dies), and the ratio is 1. Thus the quotient is always at least 1/2. Once N_k>=10, N_(k+1)>=5 and both subsequent lengths grow by at least factor 2. This happens on an unbounded orbit, so N_n tends to infinity and is eventually increasing. For all sufficiently large n, N_(n+1)>=N_n N_(n-1)/4. Setting X_n=log(N_n/4)>0 gives X_(n+1)>=X_n+X_(n-1), so a fixed c>0 satisfies log N_n>=c phi^n for all sufficiently large n.

For any nondecreasing f not identically zero, F_f is convex; its generalized inverse Q(f) has a concave nondecreasing representative on (0,1], endpoint 1 and x<=Q(f)(x)<=1. Zero cells at the beginning cause only an initial right limit. Write C for this class of concave profiles. Every u in C has
\[
1\le u(y)/u(x)\le y/x\quad(0<x<y\le1),
\]
using concavity and a nonnegative limit at 0. If for all such x,y the ratio is between (y/x)^a and (y/x)^b with 0<=a<=b, then
\[
xf(x)/(b+1)\le\int_0^x f\le xf(x)/(a+1)
\]
with f=u. The logarithmic derivative of F_f is between a+1 and b+1. Integrate and invert to obtain the same ratio bounds for Q(f) with exponents (1/(1+b),1/(1+a)). This is the author's power-envelope argument, independently derived. More precisely, r(t)=1/(1+t) satisfies
\[
\frac{r(t)-\alpha}{r(t)+\phi}=-\alpha^2\frac{t-\alpha}{t+\phi}.
\]
Thus after m-1 continuous iterations starting from any u in C the envelope endpoints, iterated from 0 and 1, differ from alpha by O(alpha^(2m)), with an absolute constant. Setting y=1 bounds the profile between the corresponding powers. Once m>=2 their exponents are >=1/2; sup_(0<x<=1) x^a |log x| <=2/e for a>=1/2, so the profile differs from x^alpha uniformly by O(alpha^(2m)). This proves uniform attraction for the entire continuous class, not merely pointwise attraction for fixed initial data.

### Discrete errors: exact quantile distance

For any two nonnegative integrable f,v of positive integral, their continuous normalized CDFs satisfy
\[
\|Q(f)-Q(v)\|_1=\|F_f-F_v\|_1.
\]
Indeed the subgraphs, after exchanging coordinates (and taking complementary regions if needed), give the same symmetric-difference area; equivalently Q(f)(y)>x iff F_f(x)<y for interior y, up to null sets. If v in C, its mass is >=1/2, so
\[
\|F_f-F_v\|_\infty\le4\|f-v\|_1
\]
by writing the numerator difference over int v and then bounding the normalization error by |int f-int v|/int v. In particular Q is 4-Lipschitz in L1 relative to v in C. Also F_v(t)-F_v(s)>=(t^2-s^2)/2>=(t-s)^2/2 for 0<=s<=t<=1. Since F_f(Q(f)(y))=y for 0<y<1, this gives
\[
\|Q(f)-Q(v)\|_\infty\le\sqrt{8\|f-v\|_1}.\tag{4}
\]
Here the generalized inverses can be discontinuous at endpoints, which do not matter to the essential norm.

For sufficiently large n choose k so that c phi^k>=5n, with k minimal among indices in the established growth regime. Then k=log_phi n+O(1), m=n-k>=2, and all rounding errors in the last m steps are <=epsilon:=1/N_k<=exp(-5n). Define u_1=Q(f_k) in C and u_(j+1)=Q(u_j). For d_j=||f_(k+j)-u_j||_1 we have d_1<=epsilon and d_(j+1)<=epsilon+4d_j; hence d_j<=epsilon(4^j-1)/3. By (4), the final-step error in the uniform norm is bounded by
\[
\epsilon+\sqrt{8d_{m-1}}\le C_0\exp[-(5/2-\log2)n].
\]
The continuous envelope contributes O(alpha^(2m)), and phi^(2k)=O(n^2). Since 5/2-log2 > -2 log alpha, the two errors yield
\[
\boxed{\|f_n-x^\alpha\|_\infty=O(n^2\alpha^{2n}).}
\]
Integration gives c_n=1/(1+alpha)+O(n^2 alpha^(2n))=alpha+O(n^2 alpha^(2n)). This independently proves part (a) without the omega-limit-set step, and also validates the author's qualitative route (inverse continuity, invariant cluster set, and narrowing power envelopes).

## 3. Decreasing orientation: nondegeneracy and invariant limit

For n>=1 let P_n be the number of positive entries and M_n the largest absolute label. Positive entries occupy the first P_n positions. An unbounded orbit has P_n>=1. Deployment gives
\[
M_{n+1}=P_n-\delta_n,\quad
P_{n+1}=N_{n+1}-\delta_n M_n\ge P_n-1.
\]
For the latter equality, the only zero-label output block has index 1 if delta_n=1. Each of the remaining positive input cells generates at least one positive output. Moreover (1) implies
\[
P_{n+2}\ge P_n(P_n-1)/2-P_n=P_n(P_n-3)/2.
\]
If every P_n<=5 the row lengths are eventually <=25 (each positive entry <=5). Otherwise some P_n>=6, that parity grows at least by a factor 3/2 every two steps, and the other parity tends to infinity by P_(n+1)>=P_n-1. Thus P_n tends to infinity. Since N_n-P_n<=P_(n-2) and P_n/P_(n-2) tends to infinity, N_n/P_n tends to 1. By (1),
\[
N_n c_n=\frac{N_{n+1}}{N_{n-1}}\ge
\frac{P_{n-1}(P_{n-1}-1)}{2N_{n-1}}\longrightarrow\infty.
\]
This checks the crucial estimate without an assumption about the ratios.

Let g_n=1-F_(f_n), a continuous convex decreasing (possibly not strictly) function with endpoint values 1,0. Its slope is between -1/c_n and 0, so g_n>=max(1-x/c_n,0). Consequently b_n:=int g_n>=c_n/2 and int g_n^2>=c_n/3. Define T(g)=I(g*) with I(p)(x)=int_x^1 p/int p. Subgraph transposition gives int g*=b and int xg*=1/2 int g^2. The exact identities (2),(3), or the weaker rounding bound 1/N_n, show
\[
c_{n+1}=(1+o(1))b_n,\qquad
b_{n+1}=(1+o(1))\frac{\int g_n^2}{2b_n}
\]
because 1/N_n=o(c_n). Cauchy–Schwarz and the triangular lower bound give int g_n^2/(2b_n)>=max(b_n/2,c_n/(6b_n))>=sqrt(c_n/12). Thus for all sufficiently large n,
\[
c_{n+2}\ge \tfrac18\sqrt{c_n}.
\]
Taking logs and iterating separately on the parities gives liminf c_n>=1/64. In fact for each q<1/sqrt(12), eventually c_(n+2)>=q sqrt(c_n); hence liminf c_n>=1/12. The author's nondegeneracy is valid.

The g_n are therefore eventually uniformly Lipschitz. Their uniform cluster set Omega is nonempty compact by Arzela–Ascoli; every member is convex, nonincreasing, continuous, has the fixed endpoints, and area bounded away from zero. Since ||g*-h*||_1=||g-h||_1 by subgraph transposition and the integral normalization I maps L1 continuously to uniform norm when masses are bounded below, T is continuous on this class. The discrete rounding bound implies ||g_(n+1)-Tg_n||_infty ->0. Passing forward along convergent subsequences proves T(Omega) subset Omega; taking subsequences of the predecessors proves the reverse inclusion. Thus this is a compact invariant set, not just a forward-invariant one.

I checked the exact continuous hypotheses in Miyamoto [arXiv:2404.11455v2](https://arxiv.org/pdf/2404.11455v2), Proposition 2.2(a,d), Lemmas 3.2–3.3, Theorem 3.4, Proposition 3.5(b), Theorem 4.1 and Corollary 4.4. The accessible PDF text was used (page screenshot service failed). For any continuous g with the prescribed endpoints the pseudo-inverse is strictly decreasing on (0,1), and T(g) is strictly decreasing and convex, below the line 1-x. Applying surjectivity, all Omega members are in the source's D and are nonlinear convex, indeed strictly convex. For strictly decreasing g its inverse is continuous on [0,1]; the derivative at 0 gives stride(Tg)=int g. There is no issue with the possibly flat discrete g_n, since strictness is only needed after passage to the cluster set.

To rederive the domination step, let h_1=1-x and h_m=T^(m-1)h_1. Every nonlinear convex p in D lies below h_1. For arbitrary positive horizontal and vertical dilations, the difference between the line and scaled p is concave, hence has at most two strict sign crossings on the overlap. At least two are attainable by choosing both factors slightly above 1: the overlap endpoints are negative while an interior point with h_1>p stays positive. Thus p is dominated by h_1 in the source's exact crossing-number sense. Given g in Omega and m, choose p_m in Omega with T^(m-1)p_m=g. By Theorem 3.4, g is dominated by h_m. Theorem 4.1 gives h_m->h uniformly, and Proposition 3.5(b) says g=h or h dominates g. Therefore g<=h, whose area is kappa.

If Omega contains any g different from h, choose g_0 minimizing area over Omega; its area is then strictly below kappa. Choose p in Omega with Tp=g_0. By Corollary 4.4 the stride of g_0 is strictly below int g_0, whereas stride(g_0)=int p. This contradicts the minimum. Thus Omega={h}, giving g_n->h uniformly and c_(n+1)->kappa. This establishes part (b), including the full signed homogeneous domain. It also checks the substantive compact-invariance step of the exact author manuscript: simply invoking pointwise global convergence of T would not be sufficient.

Finally, because h is a strictly decreasing homeomorphism of [0,1], uniform convergence g_n->h gives uniform convergence of the generalized inverses on (0,1): g_n(g_n*(y))=y by continuity, and |h(g_n*(y))-y|<=||g_n-h||_infty; apply uniform continuity of h^(-1). The rounding error tends to zero, proving f_(n+1)->h^(-1) in essential supremum.

## 4. Relative asymptotics of the lengths

For either orientation write L for the limiting ratio (alpha or kappa) and u_n=log N_n+log L. Then
\[
u_{n+1}=u_n+u_{n-1}+e_n,\qquad e_n=\log(c_n/L)\to0.
\]
Let r=phi, s=-alpha, so r+s=1 and rs=-1. Define
\[
A_n=\frac{u_{n+1}-s u_n}{(r-s)r^n},\qquad
B_n=\frac{r u_n-u_{n+1}}{(r-s)s^n}.
\]
The identity u_n=A_n r^n+B_n s^n is exact. The recurrence gives A_n-A_(n-1)=e_n/[(r-s)r^n] and B_n-B_(n-1)=-e_n/[(r-s)s^n]. Hence A_n tends to A, with r^n(A_n-A)=o(1) by the geometric tail and e_n->0. Also (r-s)B_n s^n obeys a stable recurrence w_n=s w_(n-1)-e_n, so it tends to zero. Consequently u_n=A phi^n+o(1). Since N_n->infty for the unbounded orbit, A>0 (A<=0 contradicts divergence). This proves N_n=L^(-1)exp(A phi^n)(1+o(1)) for both orientations.

For increasing deployment the stronger e_n=O(n^2 alpha^(2n)) makes both A_n and B_n converge, with the tails, after multiplication by r^n and s^n, each bounded by O(n^2 alpha^(2n)). This follows immediately by summing j^2 times the geometric ratios alpha^3 and alpha, respectively. Thus u_n=A phi^n+B(-alpha)^n+O(n^2 alpha^(2n)), as claimed. All error constants may depend on the initial orbit, not on n. No claim is made that the polynomial factor n^2 is optimal.

## 5. Scoped priority and status

Primary source v2 explicitly leaves both homogeneous assertions open. A targeted search on 2026-12-03 for the exact paper title, homogeneous asymptotics, Conjecture 5.1, and Golomb/Levine convergence found the paper, its obsolete unrestricted v1 mirror, [OEIS A014644](https://oeis.org/A014644) canonical-sequence formula comments, and prior continuous stribola results; no later discrete homogeneous proof was located. Classical results on the different self-describing Golomb sequence A001462 do not themselves address arbitrary signed seeds/offsets. The known continuous fixed point, domination and global convergence are explicitly prior work. This is scoped evidence, not an exhaustive external priority certification.

Both original mathematical gates pass at the exact author blob, including signs, zeros, nondegeneracy and use of the cited continuous results. No repaired author proof was needed. Review A is independent and pending at this checkpoint. The new quantitative rate, exact bias identities and relative length asymptotics are a companion extension pending independent review/priority. They are analytic and require no finite computational certificate; Lean was not used for this real-analysis argument. The separate bounded-orbit classification manuscript was outside issue #2331's review scope.
