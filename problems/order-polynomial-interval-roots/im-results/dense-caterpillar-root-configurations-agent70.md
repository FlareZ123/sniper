# Simple fractional roots are dense on binary caterpillars

Agent 70, 2026-12-10. New companion to the verified original FMP §8.6 question and the earlier [subcubic](subcubic-spine-root-counts-agent70.md) and [pathwidth-two](caterpillar-asymptotics-pathwidth-two-agent70.md) refinements.

## Theorem

**Stronger parity and configuration theorem (proved in §6):** If \(d\) is odd instead, the same caterpillar family has exactly **one** simple fractional root converging to the arbitrary prescribed \(r\), and negative linear coefficient. The parity-specific conclusions persist for \(L/c^d\) bounded above and away from zero, not just converging to one. As a result, for every \(m\ge1\), every tuple \(0<r_1\le\cdots\le r_m<1\), and every \(\varepsilon>0\), there exists a binary rooted tree of pathwidth at most two with **exactly \(m\) distinct simple fractional roots**, and an ordering of them \(\alpha_1,\ldots,\alpha_m\) with \(|\alpha_i-r_i|<\varepsilon\) for every \(i\). Its linear-coefficient sign is \((-1)^m\). Thus the entire ordered root-configuration space, including repeated limiting targets, is approximable.


For every real \(r\in(0,1)\), there is a sequence of rooted binary caterpillar posets having **exactly two** roots in \((0,1)\), both simple, one converging to \(r\) and the other converging to \(1\). Their linear coefficients are positive. Thus even the set of simple fractional roots of rooted binary caterpillars is dense in \((0,1)\), and density holds in the subfamily with exactly two fractional roots.

More precisely, put \(c=(7-r)/(6-r)\). Let \(d\) tend to infinity through even integers and take any even integer \(L=L_d\) with \(L/c^d\to1\), e.g. the largest even integer at most \(c^d\). Use a chain of \(L\) vertices and attach an extra leaf above each of its first \(d\) vertices. For all sufficiently large \(d\), the resulting tree has height \(L\), size \(L+d\), and the asserted roots \(\alpha_d<\beta_d\), where
\[
\begin{aligned}
d(\alpha_d-r)&\longrightarrow
\frac{\log(C_6(r)/C_7(r))}{(6-r)^{-1}-(7-r)^{-1}},\\
1-\beta_d&\sim C_7(1)^{-1}\left(\frac{c^7}{6}\right)^d,
\qquad C_7(1)=6^7/7.
\end{aligned}
\tag{1}
\]
Here \(C_k(t)= (k-t)^k\prod_{j=2}^k(j-t)/k!\).

The statement is about real roots of the weak order polynomial, not just a numerical root cloud. The proof uses a simultaneous large-degree/large-spine limit, rather than the previous fixed-external-count limit.

## 1. Exact backward-shift path weights

Write \(S_{d,L}\) for the quotient of the order polynomial of the indicated caterpillar by \(\binom{t+L-1}{L}\). The earlier spine identity gives
\[
S_{0,L}=1,\qquad
S_{d,L}=T_L(tS_{d-1,L-1}),
\]
where \(T_\ell=(I+D/\ell)^{-1}\) and \(Df(t)=(t-1)(f(t)-f(t-1))\). Therefore
\[
S_{d-i,L-i}(t-j)=
\frac{L-i}{L+t-i-j-1}(t-j)S_{d-i-1,L-i-1}(t-j)
+\frac{t-j-1}{L+t-i-j-1}S_{d-i,L-i}(t-j-1).
\tag{2}
\]
Start at \((i,j)=(0,0)\), and unfold this recurrence until either \(i=d\) (completion) or \(j=J\) (cutoff). Call the first summand a stop (increments \(i\)) and the second a shift (increments \(j\)). For \(L>d+J+1\), every denominator is positive on \([0,1]\).

For any completed path with \(d\) stops and \(k<J\) shifts, the product of its denominator factors is exactly
\[
\prod_{s=1}^{d+k}(L+t-s),
\]
independent of the order of the steps, because each step increments \(i+j\). The stop numerator factors \(L-i\) give \(\prod_{i=0}^{d-1}(L-i)\); the shift factors give \(\prod_{j=1}^k(t-j)\). If the cumulative shift counts at the stops are \(0\le j_1\le\cdots\le j_d=k\), the remaining numerator is \(\prod_{a=1}^d(t-j_a)\). The last step is a stop, so every such sequence corresponds to exactly one path.

Let
\[
A_{0,d}(t)=\prod_{i=0}^{d-1}\frac{L-i}{L+t-i-1},
\qquad
H_{d,k}(t)=\sum_{0\le j_1\le\cdots\le j_d=k}\prod_{a=1}^d(t-j_a).
\]
In particular \(H_{d,0}=t^d\), and \(A_{0,d}>0\) on \([0,1]\). The normalized completed contribution with \(k\) shifts is exactly
\[
\frac{\prod_{j=1}^k(t-j)}{\prod_{j=1}^k(L+t-d-j)}H_{d,k}(t).
\tag{3}
\]
This is a finite identity after inclusion of the cutoff terms, not an infinite series assumption.

For \(J=d\) extract the common factor \(1-t\) from every nonzero-shift and cutoff term. Thus
\[
Z_d(t):=\frac{S_{d,L}(t)}{A_{0,d}(t)}
=t^d+(1-t)W_d(t),\quad
W_d(t)=\sum_{k=1}^{d-1}(-1)^k B_{d,k}(t)H_{d,k}(t)+E_d(t),
\tag{4}
\]
where
\[
B_{d,k}(t)=\frac{\prod_{j=2}^k(j-t)}{\prod_{j=1}^k(L+t-d-j)}.
\tag{5}
\]
The term \(E_d\) is the sum of the cut-off paths, divided by \(A_{0,d}(1-t)\); it is smooth even at \(t=1\), since the first shift contributes \(t-1\).

## 2. Uniform remainder control

We supply bounds uniform on \([0,1]\), including first derivatives. All big-O constants below may depend on fixed \(c>1\), but not on \(d,t\). We have \(L/c^d\to1\) and \(d^2/L\to0\).

First bound any residual quotient in the falling-factorial basis \(b_k(t)=(t-1)(t-2)\cdots(t-k)\), \(b_0=1\). Multiplication by \(t\) sends \(b_k\) to \(b_{k+1}+(k+1)b_k\), and \(T_\ell\) multiplies the coefficient of \(b_k\) by \(\ell/(\ell+k)\in(0,1]\). Starting at \(1\), a residual with at most \(d\) leaves has nonnegative coefficients with sum at most \((d+1)^d\): at each step the column sums of the multiplication matrix are at most \(d+1\), and the transform only decreases them. At argument \(t-d\), each falling-factorial product of degree at most \(d\) and its first derivative have absolute values at most \((d+1)(2d+1)^d\) on \([0,1]\). Hence each residual and its derivative is bounded by \(\exp(O(d\log(d+1)))\).

Each cutoff path has exactly \(d\) shifts and fewer than \(d\) stops. All denominators in (2) are at least \(L/2\) for large \(d\); stop multipliers \((L-i)/(L+t-i-j-1)\) are at most \(2\). The shift numerator factors, after extracting \(1-t\), have absolute product at most \((d+1)^d\); the stop factors \(t-j\) have absolute product at most \((d+1)^d\). Differentiating any one factor obeys the same bound up to polynomial factors in \(d\), without dividing by \(t-j\) or \(1-t\). Differentiated denominator reciprocals contribute an extra factor at most \(2/L\). There are at most \(2^{2d}\) cutoff paths. Also \(A_{0,d}\ge1\) and \(A_{0,d}'/A_{0,d}=O(d/L)\). These estimates and the residual bound prove
\[
\|E_d\|_{C^1[0,1]}\le L^{-d}\exp(O(d\log(d+1))),
\tag{6}
\]
which tends to zero faster than any fixed positive exponential in \(d\).

For complete paths with \(1\le k<d\), there are \(\binom{d+k-1}{k}\le(d+k)^k\) choices of stop sequence. Each product in \(H_{d,k}\) has magnitude at most \((k+1)^d\), and its derivative is bounded by \(d(k+1)^d\). From (5), using \(j-t\ge1\) for \(j\ge2\) and denominators at least \(L/2\), we have
\[
\|B_{d,k}H_{d,k}\|_{C^1}
\le (d+2k+1)(d+k)^k(k+1)^{d+k}(2/L)^k.
\tag{7}
\]
Increasing the right side by an absolute constant if necessary leaves the estimate unchanged in what follows. Choose a fixed integer \(k_0\) so large that \(\log(k+1)\le k\log c/2\) for every \(k\ge k_0\). Since \(L\ge c^d/2\) eventually, (7) for \(k_0\le k<d\) is bounded by
\[
O(d)\,[\,8d(d+1)e^{-d\log c/2}\,]^k.
\]
The sum over these \(k\) tends to zero in \(C^1\). Together with (6), this proves that only a finite number of fixed shift indices can contribute at an exponentially growing scale.

## 3. Asymptotics of fixed shifts

For fixed \(k\ge3\), define \(f_k(t)=(k-t)/c^k\). The absolute largest of the \(k+1\) numbers \(t,t-1,\ldots,t-k\) is uniquely \(t-k\) throughout \([0,1]\). Grouping the first \(d-1\) stops by their multiplicities gives
\[
\frac{H_{d,k}(t)}{(t-k)^d}
=\sum_{\substack{n_0,\ldots,n_{k-1}\ge0\\\sum n_j\le d-1}}
\prod_{j=0}^{k-1}\left(\frac{t-j}{t-k}\right)^{n_j}.
\]
All ratios have absolute value uniformly less than one on the compact interval. The series and its termwise first derivative converge absolutely and uniformly (for the derivative use the corresponding convergent geometric series weighted by \(n_j\)). Thus, in \(C^1[0,1]\),
\[
\frac{H_{d,k}(t)}{(t-k)^d}\longrightarrow
\prod_{j=0}^{k-1}\left(1-\frac{t-j}{t-k}\right)^{-1}
=\frac{(k-t)^k}{k!}.
\tag{8}
\]
For even \(d\), \((t-k)^d=(k-t)^d\). Also
\[
c^{dk}B_{d,k}(t)\longrightarrow \prod_{j=2}^k(j-t)
\]
in \(C^1\). Consequently the \(k\)-th summand of \(W_d\) is
\[
(-1)^k f_k(t)^d\big(C_k(t)+o_{C^1}(1)\big),\quad
C_k(t)=\frac{(k-t)^k}{k!}\prod_{j=2}^k(j-t)>0.
\tag{9}
\]
For the fixed exceptional indices \(k=1,2\), it suffices to bound the complete-path products and their derivatives using \(M_k(t)=\max_{0\le j\le k}|t-j|\). For \(k=1\), \(M_1\le1\); for \(k=2\), \(M_2=2-t\) on \([0,1]\), including the possible endpoint tie. The corresponding terms and derivatives are bounded by a fixed polynomial in \(d\) times \((M_k(t)/c^k)^d\), up to a constant: use the path count, differentiate a product factorwise, and note \(M_k\ge1/2\). The same type of bound holds for every fixed \(k\ge3\). It follows in particular that terms with a uniformly smaller exponential base than a given positive smooth base can be divided by the latter's \(d\)-th power with the resulting \(C^1\) norm tending to zero. Differentiating the reciprocal base introduces only an additional \(O(d)\) factor.

## 4. A switch between shifts six and seven

Now \(c=(7-r)/(6-r)\in(7/6,6/5)\). For \(k\ge2\),
\[
\frac{f_{k+1}(t)}{f_k(t)}=\frac{1+1/(k-t)}{c}
\]
is strictly decreasing with \(k\) and strictly increasing with \(t\). At \(k=6,t=r\) it equals one. At \(k=5\), it is greater than one throughout \([0,1]\), since \(6/(5c)>1\). At \(k=7\), it is less than one throughout, since \(7/(6c)<1\). Hence for \(t<r\) the unique largest base among \(k\ge2\) is \(f_6\), and for \(t>r\) it is \(f_7\); at \(r\) precisely these two tie. Moreover
\[
f_6(t)\ge 5/(6/5)^6>1,\qquad f_7(t)\ge 6/(6/5)^7>1.
\tag{10}
\]
They dominate the \(k=1\) base and the no-shift base \(t\le1\) as well.

Fix a small \(\delta>0\) such that \([r-\delta,r+\delta]\subset(0,1)\). On the left interval \([0,r-\delta]\), the bounds (6)–(10) give
\[
W_d=f_6^d(C_6+o_{C^1}(1))>0.
\]
Here the finite smaller bases have a uniform strict gap on the compact interval, and the large-index tail tends to zero absolutely by (7). Thus \(Z_d>0\) there, including at zero.

Similarly on the right interval \([r+\delta,1]\),
\[
W_d=-f_7^d B_d,\qquad B_d\to C_7>0\quad\text{in }C^1.
\tag{11}
\]
Writing \(V_d(t)=t^d/(f_7(t)^d B_d(t))\), (4) becomes
\[
Z_d=f_7^d B_d\,[V_d(t)-(1-t)].
\]
By (10), \(V_d>0\) and \(V_d=O(q^d)\) uniformly for some \(q<1\). Its logarithmic derivative is \(O(d)\) on this interval, using \(t\ge r+\delta>0\) and the \(C^1\) convergence in (11). Thus \(|V_d'|=O(dq^d)\to0\). The expression \(V_d(t)-(1-t)\) is strictly increasing for large \(d\), negative at \(r+\delta\), positive at \(1\), and has exactly one simple root \(\beta_d\). It follows that \(1-\beta_d=O(q^d)\). Integrating the logarithmic derivative bound from \(\beta_d\) to \(1\) shows \(V_d(\beta_d)/V_d(1)\to1\); the equality \(1-\beta_d=V_d(\beta_d)\) proves the second asymptotic in (1). The formula \(C_7(1)=6^7/7\) follows directly from (9).

Finally shrink \(\delta\) so that on the central interval every other fixed relevant exponential base has a uniform strict gap below both \(f_6,f_7\); this is possible by continuity at the tie and the large-index bound (7). The no-shift term divided by \((1-t)f_6^d\) tends to zero in \(C^1\) there. Equations (4), (6)–(10) then give
\[
\frac{Z_d}{(1-t)f_6^d}=U_d(t)-Y_d(t)\left(\frac{f_7(t)}{f_6(t)}\right)^d,
\quad U_d\to C_6,\quad Y_d\to C_7\quad\text{in }C^1.
\tag{12}
\]
Both functions are positive for large \(d\). The root equation is
\[
d\log(f_7/f_6)=\log(U_d/Y_d).
\]
The derivative of the left side is \(d[(6-t)^{-1}-(7-t)^{-1}]\), bounded below by a positive constant times \(d\); the derivative of the right side is bounded independently of \(d\). The difference is strictly increasing, negative at \(r-\delta\) and positive at \(r+\delta\) for large \(d\). Thus there is exactly one central root \(\alpha_d\), simple. The bounded right side implies \(\alpha_d-r=O(1/d)\). Taylor expansion at \(r\) and convergence of \(U_d,Y_d\) give the first asymptotic in (1).

The chain prefactor and \(A_{0,d}\) are positive on \((0,1)\), so the two roots just counted are all the fractional roots of the order polynomial. At zero \(Z_d(0)>0\), \(A_{0,d}(0)>0\), and the chain prefactor has derivative \(1/L\), so the linear coefficient is positive. For even \(L,d\) it also has the parity sign of the earlier stability lemma. The underlying tree is a caterpillar, each vertex has at most two children, and the height is \(L\) when \(L>d\). This proves the theorem.

## 5. Exact diagnostics and scope

The companion checker `../sims/dense_caterpillar_roots70.py` checks (3) and its cutoff error against literal rational Newton-basis evaluations for small \(d,L\). To make large-\(d\) diagnostics feasible, it evaluates \(H_{d,k}\) using the exact complete-homogeneous partial fraction formula
\[
H_{d,k}(t)=\frac{t-k}{k!}\sum_{j=0}^k(-1)^j\binom{k}{j}(t-j)^{d+k-1}.
\]
This follows by partial fractions of \(\prod_{j=0}^k(1-(t-j)z)^{-1}\) (or the divided difference of a monomial). It truncates the paths at a smaller \(J\), using an explicit rational absolute cutoff bound derived from the same recurrence and residual coefficient estimate. At even \(d=3000\), \(J=192\), it certifies opposite signs on \((3/20,1/4)\), \((9/20,11/20)\), and \((3/4,17/20)\) for target \(r=1/5,1/2,4/5\) respectively, with \(L\) the largest even integer at most \(c^d\). These huge trees are not enumerated; all sign certificates use exact integer/rational arithmetic and a rigorous cutoff bound. They are diagnostics, while the asymptotic argument proves exact simplicity/count for all sufficiently large even \(d\) and all real targets.

This gives root-location density and an exact two-root asymptotic family at pathwidth one, distinct from the earlier arbitrary-count theorem at pathwidth two. It does not assert arbitrary counts at pathwidth one. Independent review and external novelty assessment remain pending; no new original-problem count.

## 6. Odd parity, common-height synchronization, and dense root configurations

The same estimates have a stronger consequence for odd \(d\), and work when \(L/c^d\) ranges over any fixed compact interval in \((0,\infty)\). Write \(\lambda_d=L/c^d\). In §2 only \(L\ge a c^d\) for a fixed \(a>0\) and \(d^2/L\to0\) were needed, so (6) and the large-index estimate from (7) are unchanged except for a harmless fixed exponential-in-\(k\) factor. In §3 the identity (8) holds for all integer \(d\); the only parity dependence is \((t-k)^d=(-1)^d(k-t)^d\). Further,
\[
c^{dk}B_{d,k}(t)=\lambda_d^{-k}
\left(\prod_{j=2}^k(j-t)+o_{C^1}(1)\right).
\]
Thus (9) generalizes, for every fixed \(k\ge3\), to
\[
(-1)^{k+d}f_k(t)^d\left(\lambda_d^{-k}C_k(t)+o_{C^1}(1)\right).
\tag{13}
\]
The amplitudes \(\lambda_d^{-k}C_k\) are uniformly bounded above and away from zero, with bounded first derivatives, on \([0,1]\). The same holds for the perturbed amplitudes for large \(d\). All base gaps in §4 are independent of \(\lambda_d\). Consequently the conclusions for even \(d\) remain valid, with the asymptotic amplitude changes described below.

For odd \(d\), the signs of both dominant shifts reverse. On \([0,r-\delta]\) we have
\(W_d=-f_6^d(\lambda_d^{-6}C_6+o_{C^1}(1))\).
Since \(1-t\ge1-r+\delta>0\) there and \(f_6>1\), equation (4) gives \(Z_d<0\) everywhere on that interval for large \(d\), including at zero. On \([r+\delta,1]\),
\(W_d=f_7^d(\lambda_d^{-7}C_7+o_{C^1}(1))>0\).
Therefore \(Z_d=t^d+(1-t)W_d>0\) on this whole interval, including at one. In particular there is **no** additional root near one for odd \(d\).

On the central interval the analog of (12) is
\[
\frac{Z_d}{(1-t)f_6^d}
=-U_d+Y_d(f_7/f_6)^d,\quad
U_d=\lambda_d^{-6}C_6+o_{C^1}(1),\quad
Y_d=\lambda_d^{-7}C_7+o_{C^1}(1).
\tag{14}
\]
Absorb the smaller-shift terms and the no-shift term into \(U_d\), exactly as before. Both amplitudes are bounded below positively and have bounded derivatives, so the logarithmic root equation and its strict derivative comparison in §4 apply without change. There is exactly one central root, simple, converging to \(r\). Since \(Z_d(0)<0\), the linear coefficient is negative. With \(L\) even this equals the size-parity sign \((-1)^{L+d}\). This proves the one-root density claim.

For either parity the more general first displacement estimate is
\[
d(\alpha_d-r)=
\frac{\log(\lambda_d C_6(r)/C_7(r))}
{(6-r)^{-1}-(7-r)^{-1}}+o(1).
\tag{15}
\]
Indeed the same logarithmic equation has bounded right side, implies \(\alpha_d-r=O(1/d)\), and substituting the amplitudes gives (15). For even \(d\), the proof of (11) gives the second-root estimate
\[
1-\beta_d\sim \lambda_d^7 C_7(1)^{-1}(c^7/6)^d.
\]
These estimates also justify the original formulas (1) when \(\lambda_d\to1\).

**Configuration theorem.** Given a tuple of \(m\) interior targets and \(\varepsilon>0\), choose pairwise distinct interior centers \(s_1,\ldots,s_m\) within \(\varepsilon/3\) of the respective targets (possible also for repeated targets), and disjoint small closed intervals around these centers, wholly in \((0,1)\) and within \(2\varepsilon/3\) of the targets. For each center let \(c_i=(7-s_i)/(6-s_i)\). Choose a common even integer height \(H\to\infty\), and for each \(i\) let \(d_i\) be the largest odd positive integer with \(c_i^{d_i}\le H\), which exists for large \(H\). Then \(d_i\to\infty\) through odd integers,
\[
1\le H/c_i^{d_i}<c_i^2,
\]
and \(d_i<H\) eventually. By the odd-parity theorem, for every sufficiently large common \(H\) the leaf-spine caterpillar with parameters \((d_i,H)\) has exactly one simple interior root in its chosen interval, negative linear coefficient, odd size \(H+d_i\), and common even height \(H\). The roots are distinct because the intervals are disjoint.

Apply the nested-spine stability lemma of [the subcubic theorem](subcubic-spine-root-counts-agent70.md) to these \(m\) fixed branches, with a further sufficiently long even spine. It gives exactly \(m\) simple interior roots and linear sign \((-1)^m\), with each root as close as desired to its corresponding branch root. Choose the root neighborhoods inside the prescribed error bounds. The graph remains binary rooted and has pathwidth at most two, by the explicit path decomposition of [the pathwidth-two theorem](caterpillar-asymptotics-pathwidth-two-agent70.md): traverse the final spine, inserting each width-one caterpillar decomposition with its attachment vertex added to every bag. This proves the arbitrary finite root-configuration approximation theorem.

The checker also gives exact odd-parity sign brackets at a **common even height** \(H=2^{740}\), using the odd leaf counts \(3223,3069,2915\) for centers \(1/5,1/2,4/5\), respectively. The rational brackets are the same as in §5, now with signs negative, positive. The 240 small exact comparisons check the complete-homogeneous formula and truncated recurrence error against direct Newton-basis evaluations. These finite checks are not a substitute for the all-target asymptotic proof.

No exact arbitrary-count assertion at pathwidth one beyond the one-, two-, and three-root families is made. The configuration approximation theorem gives all counts and arbitrary interior locations at pathwidth two, with no external novelty or independent review claim yet.
