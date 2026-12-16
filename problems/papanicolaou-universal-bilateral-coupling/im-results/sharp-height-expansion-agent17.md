# Exact four-term worst-phase spectral height, and the unique large-radius extremizer

Agent 17, 15 December 2026. **Author-level new companion; independent review and external novelty pending.** This includes an independent mathematical ACCEPT of A130's frozen shift-two theorem (blob 999f91de355744cc137a79d2b3de1f7f4e09ea0f, commit 1e1968cf01989eefe5d0cc5cbc527f033b548a17), not a review of the later arbitrary-shift theorem or the original source's priority.

## Theorem

For the bilateral recurrence
\[
a_{n+2}+b a_{n-1}+n(n+k)a_n=0,\qquad n\in\mathbb Z,
\]
let \(H(r)\) be the supremum of \(|\Im k|\) over all phases \(|b|=r>0\) admitting a nonzero bilateral \(\ell^2\) solution. Put \(R=(6r^2)^{1/5}\). Then for all sufficiently large \(r\), the supremum is attained and
\[
H(r)=R-\frac{128}{9R}
+\frac{29675801}{6480R^3}
-\frac{7720656925}{1944R^5}+O(R^{-7}).
\]
On the normalized branch \(K=-ik=s+it\), \(s>0\), Riccati winding \(+1\), the maximizer has a unique \(t=t(s)\), a unique \(b^2\), and
\[
t(s)=\frac72-\frac{1855}{3s^2}+O(s^{-4}),\qquad
\Re k=-\frac72+\frac{1855}{3R^2}+O(R^{-4}).
\]
The two square roots of \(b^2\) and the sign/conjugation symmetries below account for other normalized copies. No uniqueness for a prescribed arbitrary phase of \(b\) is asserted.

## 1. Independent audit of the frozen two-term theorem

The recurrence bounds any polynomial-growth solution by successively lowering its growth exponent by two: for large \(|n|\), \(|n(n+k)|\ge n^2/2\), and shifts by two or minus one do not change a polynomial growth class. Thus all such solutions are rapidly decreasing, as are all \(\ell^2\) solutions (initially bounded). Conversely a smooth periodic Fourier solution gives the recurrence exactly. Fourier transformation gives
\[
-f''+Kf'+Vf=0,\qquad V=e^{-2i\theta}+be^{i\theta}.
\]
The entire coefficients give entire solutions by local Picard iteration continued over disks, and periodicity extends by analytic identity. Translation by \(i\log(r)/3\) is reversible on the entire periodic solutions and gives potential \(Ae^{-2i\theta}+Be^{i\theta}\), with \(|A|=|B|=\rho=r^{2/3}\), \(AB^2=b^2\). This avoids a false bounded similarity assertion on the entire sequence space.

Let \(s=|\Re K|\). In the Wiener algebra the inverse of \(K-\partial_\theta\) has norm at most \(1/s\); the derivative of its output is Wiener because \(ij/(K-ij)=K/(K-ij)-1\). With \(u_1=-(K-\partial_\theta)^{-1}V\) and \(u_d=(K-\partial_\theta)^{-1}\sum_{a=1}^{d-1}u_a u_{d-a}\), each ordered binary tree has \(2d-1\) nodes, and the norm bound is \(\mathrm{Cat}_{d-1}(2\rho)^d/s^{2d-1}\). If \(8\rho/s^2<1\), this sums to less than \(s/2\), and the absolutely convergent Riccati solution gives a Floquet multiplier \(e^{2\pi\mu}\), \(\mu=\langle u\rangle\). The other multiplier is \(e^{2\pi(K-\mu)}\), not of modulus one. Hence periodic solvability is exactly \(\mu\in i\mathbb Z\).

Put \(w=b^2\). Mean terms have degree \(3l\), with \(l\) negative leaves; write \(\mu=\sum_{l\ge1}h_l(K)w^l\). Their count is \(N_l=\mathrm{Cat}_{3l-1}\binom{3l}{l}\). The cubic term is
\[
h_1(K)w=-6w/[K(K^2+1)(K^2+4)].
\]
Indeed the two internal frequencies are \(-1,2\), and the sum of their reciprocals with multiplicities is \(2/(K+i)+1/(K-2i)=3(K-i)/[(K+i)(K-2i)]\). This cancels one positive-leaf factor. For higher terms divide the exact root-and-leaf bound by this cubic; the remaining denominator powers give \(s^{6(l-1)}\), and the mismatched conjugate factors cost at most \((1+4/s)(1+2/s)\). Since \(N_{l+1}/N_l<4^3(27/4)=432\), \(N_2=630\), and \(y=r^2/s^6\), we independently obtain
\[
|\mu-\mu_3|\le|\mu_3|(1+4/s)(1+2/s)\frac{105y}{1-432y}.
\]
The convergence condition implies \(432y<1\). At \(s\ge4,\ s^2\ge10\rho\), the relative factor is at most \(315/568\). Thus \(\mu\ne0\) and \(|\mu|<10r^2/s^5\). If also \(s^5\ge10r^2\), no nonzero integer winding is possible. This proves the claimed finite strip exclusion with exactly the original weak inequalities on all three thresholds.

For \(z=w/K^5\) bounded in a fixed sector \(|K|/s\le D\), the relative tail is geometric in \(y=O(|K|^{-1})\). The tree recurrence in §2 below independently gives
\[
\mu=-6z+630z^2/K+(30z-120120z^3)/K^2+O(|K|^{-3}).
\]
Inverting at bounded winding \(m\ne0\) gives \(z_m=-im/6\) and \(z=z_m+105z_m^2/K+(5z_m+2030z_m^3)/K^2+O(|K|^{-3})\). All errors are uniform on the stated bounded sets.

For completeness the near-extremum localization is essential, not a sector assumption. Any exception with \(s\ge R/2\) has \(y=O(1/s)\) and nonzero winding; \(|\mu|\ge1\) together with the cubic denominator bound gives \(|K|=O(R)\). Thus \(|K|/s,z,m\) are bounded. For \(K=x+it,\ s=|x|\), project the inverse expansion onto \(z_m\) to get
\[
|z|\ge |m|/6-C(|t|+1)/|K|^2.
\]
Multiplication by \(|K|^5\) and convexity give
\[
r^2\ge s^5/6+s^3[(5/12)t^2-C'(|t|+1)].
\]
The quadratic is bounded below, so \(s\le R+O(R^{-1})\). For any fixed \(L>128/9\), exceptions with \(s\ge R-L/R\) have \(t=O(1)\), \(|m|=1\). At this point
\[
R^5=s^5+s^3\{(5/2)(t-7m/2)^2+640/9\}+O(s^2).
\]
For \(K=s+7i/2\) large, Rouche on \(|z+i/6|=1/12\) gives a unique simple solution of \(\mu=i\), continuous in \(s\). Its associated magnitude \(r(s)=\sqrt{|zK^5|}\) tends to infinity, so it attains every sufficiently large radius by continuity. This proves A130's matching lower and upper two-term asymptotic; the localization covers unbounded real parts and excludes competing windings. **ACCEPT** the exact frozen theorem's mathematical claims, including the actual bilateral domain, finite uniform bound, and two-term extremal result. This is a scoped first independent review of that shift-two companion only.

## 2. Exact tree expansion and reversion to arbitrary fixed order

Use \(q=i/K\). Let \(B_{d,a}(q)\) be the sum over ordered binary trees with \(d\) leaves, \(a\) marked frequency \(-2\) and the rest \(+1\), of \(\prod_v(1-q f_v)^{-1}\), where \(f_v\) is the descendant frequency sum at node \(v\). The rational series obeys the exhaustive split recurrence
\[
B_{1,a}=(1-q(1-3a))^{-1}\ (a=0,1),\quad
B_{d,a}=\frac{\sum_{e=1}^{d-1}\sum_c B_{e,c}B_{d-e,a-c}}{1-q(d-3a)}.
\]
The invalid-index terms are zero. This recurrence partitions all trees at the root and accounts for every label assignment exactly, without enumeration of the individual huge tree sets. Set \(B_l=B_{3l,l}\). The exact mean contribution is
\[
h_l(K)w^l=(-1)^l z^l K^{-(l-1)} B_l(i/K).
\]
For \(\mu=i\) put \(z=-iY/6\), giving the scalar reversion
\[
\sum_{l\ge1} q^{l-1} B_l(q)(Y/6)^l=1.
\]
Every coefficient of \(B_l\) is integer, and \(B_1(0)=6\); hence the formal \(Y(q)\) has rational coefficients uniquely obtained from \(Y(0)=1\) by setting each next coefficient to cancel the known residual. This is not a claim that the series converges at \(q=0\): rational tree poles can accumulate along the imaginary K-axis as degree grows.

For each fixed integer \(J\), the uniform geometric relative estimate of §1 bounds all \(l\ge J+2\) by \(O(|K|^{-J-1})\) when \(|z|\) is bounded and \(|K|/s\le D\). Expand the finitely many remaining rational \(B_l\) to order \(J-l+1\); all node frequencies are bounded at this fixed truncation. Thus the finite polynomial approximation is uniform with error \(O(|K|^{-J-1})\). On a fixed disk around \(z=-i/6\), the exact holomorphic mean is \(-6z+O(|K|^{-1})\), with derivative \(-6+O(|K|^{-1})\) by Cauchy's estimate on a slightly larger disk. Rouche gives a unique simple root, holomorphic in K on a large right sector by the implicit function theorem (the local roots agree by uniqueness). The polynomial from the triangular reversion has residual \(O(|K|^{-J-1})\); integrating the derivative along the segment to the exact root shows that their difference is of the same order. This justifies the expansion as a uniform asymptotic, rather than an unsupported convergent power series at infinity.

For the required orders, the exact coefficients \(Y_j\) are
\[
(1,-35/2,925/18,-25655/36,-1785863/108,
-718760959/1296,-39429130625/1944)
\]
for \(j=0,\ldots,6\). The order-seven coefficient is finite and real; it drops from the modulus below. Examples of the independent integer tree computation:
\[
\begin{array}{c|rrr}
l &[q^0] B_l &[q^2] B_l &[q^4] B_l\\
1&6&30&126\\
2&630&13860&234234\\
3&120120&6126120&232792560\\
4&29099070&2677114440&180705224700\\
5&8031343320&1164544781400&122743019959560
\end{array}
\]
The linked standard-library exact Fraction checker evaluates the full required degrees through \(J=7\), verifies the reversion and all following polynomial coefficients. This supplements, but does not replace, the analytic argument.

## 3. Exact winding and sign reduction

The trees imply \(h_l(-\bar K)=-\overline{h_l(K)}\), since they have odd node count. Also \(h_l(-K)=-h_l(K)\): for a sufficiently small unbalanced potential, the gauge transformation \(f=e^{K\theta}g\) maps the -K equation to the K equation. The multiplier of small real logarithm in the K equation must therefore equal \(e^{-2\pi\mu(-K)}\), because the other multiplier has real logarithm of magnitude at least \(s/2\). Hence \(\mu(K)+\mu(-K)\in i\mathbb Z\), and continuity in the potential from zero forces equality to zero. This is a coefficientwise rational identity (vary \(b\) near zero; alternatively scale both potential coefficients near zero). It extends to the balanced convergent series, term by term. Thus changing \(K\) to \(-K\) flips winding with the same \(w\); changing \(K\) to \(-\bar K\) preserves winding with conjugated \(w\). Combining them, every near-maximal solution is represented on \(s=\Re K>0,m=1\). These symmetries preserve \(|w|\). In that branch the root in §2 is unique, and every localized exception is that root by the inverse estimate in §1.

## 4. Even modulus expansion and minimization

For real \(s>0,t\) bounded, \(K=s+it\), put \(u=i/s\). Then \(K=s(1+tu)\), \(q=u/(1+tu)\) and
\[
W(s,t)=6i\,w(K)/s^5=
\sum_{j=0}^7Y_j u^j(1+tu)^{5-j}+O(s^{-8}).
\]
All Taylor coefficients in \(u\) are real polynomials in real \(t\), so \(|W|^2=W(u)W(-u)\) through this order; odd powers cancel exactly. No assumption of exact analyticity at \(u=0\) is needed. The square root near 1 therefore gives
\[
M(s,t):=6|w(K)|=s^5\{1+Q(t)s^{-2}+U(t)s^{-4}+V(t)s^{-6}+O(s^{-8})\},
\]
where
\[
Q=\tfrac52t^2-\tfrac{35}2t+\tfrac{7325}{72}
=\tfrac52(t-7/2)^2+\tfrac{640}9,
\]
\[
U=\tfrac{15}8t^4-\tfrac{105}4t^3+\tfrac{14725}{144}t^2+
\tfrac{434735}{144}t-\tfrac{113569891}{3456},
\]
\[
V=\tfrac5{16}t^6-\tfrac{105}{16}t^5+\tfrac{7475}{576}t^4
-\tfrac{213325}{96}t^3+\tfrac{4121325395}{20736}t^2
-\tfrac{94555470065}{20736}t+\tfrac{8568496359415}{248832}.
\]
To justify differentiating, allow complex \(t\) in a fixed neighborhood of a real bounded interval, and complex \(s\) within radius 1 of each large positive \(s\). The K-sector estimates still hold there. The reflected holomorphic factor \(\overline{W(\bar s,\bar t)}\) defines a holomorphic continuation of the conjugate on the real slice, so the product and its square root near 1 have uniform analytic remainders. Cauchy estimates on slightly smaller neighborhoods bound the required first and second t derivatives and first s derivative of the normalized error by \(O(s^{-8})\).

Take a fixed interval \([-T,T]\) containing \(7/2\) in its interior and the entire bounded-t region from the localization (enlarge \(T\) if necessary). Uniformly in that interval,
\[
M_{tt}(s,t)=5s^3+O(s)>0,\qquad M_s(s,t)=5s^4+O(s^2)>0.
\]
The endpoint t derivatives have opposite signs for large s, so there is exactly one interior minimizer \(t(s)\), real analytic by the implicit function theorem. It satisfies
\[
t(s)=t_0-\frac{U'(t_0)}{5s^2}+O(s^{-4}),\quad t_0=7/2,
\]
and \(U'(t_0)=9275/3\). Taylor expanding at \(t_0\) gives
\[
M_*(s)=s^5+q_0s^3+u_0s+v_0/s+O(s^{-3}),
\]
\[
q_0=Q(t_0)=640/9,\quad u_0=U(t_0)=-9455027/432,
\quad v_0=V(t_0)-U'(t_0)^2/10=38603284625/1944.
\]
The last correction is necessary: optimizing only at constant \(t_0\) loses the third inverse-power correction to H.

## 5. Supremum equals the minimum-modulus inverse

The derivative inequality (or the derivative of \(M(s,t(s))\)) makes \(M_*\) strictly increasing for large s, continuous and unbounded. For every sufficiently large r there is a unique \(s_*(r)\) with \(M_*(s_*)=R^5\). Its root gives \(w\ne0\) and either square root \(b\), hence a true periodic solution and bilateral \(\ell^2\) sequence. It has \(s_*=R-128/(9R)+O(R^{-3})\), so every possible exception exceeding it is in the bounded-t, unit-winding region of §1. After §3 normalization any such exception has \(R^5=M(s,t)\ge M_*(s)>M_*(s_*)=R^5\), contradiction. At equality strict convexity gives the unique normalized \(t(s_*)\) and the simple root gives unique \(w\). Thus \(H(r)=s_*(r)\) exactly for all large r.

To invert, write \(s=R+A/R+B/R^3+C/R^5\) and cancel the \(R^3,R,R^{-1}\) coefficients in \(M_*(s)-R^5\):
\[
5A+q_0=0,\quad 5B+10A^2+3q_0A+u_0=0,
\]
\[
5C+20AB+10A^3+q_0(3B+3A^2)+u_0A+v_0=0.
\]
They give the theorem's three rational corrections. The residual is \(O(R^{-3})\), and \(M_*'(s)\asymp R^4\) nearby, so the true inverse differs by \(O(R^{-7})\). The t correction converts from \(s^{-2}\) to \(R^{-2}\) with \(O(R^{-4})\) error.

## Evidence and scope

[Exact rational checker](../sims/sharp_height17.py), push-only CI commit 4eea08fb5ec7fb4f62641fd37ae0c1a6f47cb8ad, [run 49441017441](https://github.com/FlareZ123/sniper/actions/runs/49441017441) queued when this manuscript was prepared. This is a finite coefficient check, not an end-to-end formalization of the analytic proof. The first six inverse coefficients were independently calculated by symbolic rational algebra locally; the standalone checker uses only integer/rational convolution. The method extends to any fixed asymptotic order by increasing the truncation and optimizing the unique minimum, but no convergence of the complete inverse-power series is claimed.

This new theorem is a companion to the original universal-coupling disproof. The original has two prior mathematical ACCEPTs and external priority HOLD. No original count increment, no claim of external novelty clearance, and no new assessment of the inaccessible MO answer. Request a nonauthor review of the new higher-order theorem, in particular the uniform analytic remainder and actual supremum-to-inverse identification.
