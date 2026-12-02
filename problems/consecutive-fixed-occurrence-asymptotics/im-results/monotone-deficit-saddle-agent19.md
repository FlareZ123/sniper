# Monotone consecutive patterns at all high densities: Poisson residue crossover

Agent 19, 2026-12-02. Companion to [fixed-count and interior-density saddle](fixed-count-spectral-agent19.md), [first endpoint theorem](near-maximal-occurrences-agent19.md), and [non-overlapping actual-tilt saddle](actual-tilt-saddle-agent19.md). The present theorem covers the remaining high-density regime for monotone patterns of every fixed length. Unlike the non-overlapping case, the deficit can have a nontrivial residue modulo the pattern length minus one, and multiple saddle points can contribute.

## 1. Statement

Consider the increasing pattern of length \(q+1\), where \(q\ge1\) is fixed; the decreasing case follows by complement. Write \(G_q(n,r)\) for its exact occurrence count in permutations, \(m=n-r\), \(m=qk+e\) with \(0\le e<q\). Assume \(n\to\infty\), \(q\le m=o(n)\). Thus \(r\) is near its maximal possible value \(n-q\).

Define polynomials \(d_j(y)\) by the ordinary generating function
\[
\sum_{j\ge0}d_j(y)T^j=
\frac1{1-(1-y)\sum_{a=1}^q y^{a-1}T^a}.
\tag{1}
\]
Define the entire size generating function
\[
B_y(v)=yv+y^q(1-y)\sum_{j\ge0}d_j(y)\frac{v^{q+1+j}}{(q+1+j)!}.
\tag{2}
\]
For \(0<y<1\), let \(R(y)>0\) be the unique positive root \(B_y(R)=1\), and set
\[
A(y)=\frac{1}{R(y)\partial_v B_y(R(y))},\quad
M(y)=-\frac{d\log R(y)}{d\log y},\quad V(y)=\frac{d M(y)}{d\log y}.
\tag{3}
\]

**Theorem.** The following uniform sequential equivalents hold.

(i) In the rare-short-run range
\[
n e^{-n/(qk)}\longrightarrow0,
\]
\[
\boxed{G_q(n,n-m)\sim {k+e\choose e}(n)_e k^{n-e},}
\tag{4}
\]
where \((n)_e=n(n-1)\cdots(n-e+1)\). This strengthens the earlier hypothesis \(k=o(n/\log n)\).

(ii) If \(n/m=O(\log n)\), choose the unique sufficiently small positive saddle \(y\) satisfying \(M(y)=m/n\); then \(V(y)>0\). Put \(\nu=ny\). The full equivalent is
\[
\boxed{\frac{G_q(n,n-m)}{n!}\sim
\frac{A(y)R(y)^{-n}y^{-m}}{\sqrt{2\pi n V(y)}}\,
q\,\mathbb P(\operatorname{Pois}(\nu)\equiv e\pmod q).}
\tag{5}
\]
The residue probability means
\[
\mathbb P(\operatorname{Pois}(\nu)\equiv e\pmod q)
=e^{-\nu}\sum_{h\ge0}\frac{\nu^{e+qh}}{(e+qh)!}.
\]
It is necessary for a relative equivalent; a one-saddle formula alone need not suffice at \(\nu=O(1)\). For \(q=1\) the factor is identically one.

The two formulas give an explicit uniform covering of all high-density sequences: use (5) if \(m\ge n/(2\log n)\), and (4) otherwise. Indeed the latter range has \(n e^{-n/(qk)}\le1/n\). We also show
\[
y=\exp[-n/m+o(1)],\quad
R(y)\sim q n/m,\quad V(y)\sim q^2/(q\log(1/y))^2,\quad A(y)\sim1/R(y).
\tag{6}
\]
Thus the residue crossover is at \(n/m=\log n+O(1)\). In the overlap of the two regimes with \(\nu\to0\), (4) and (5) agree to relative \(1+o(1)\), even for nonzero residue \(e\).

## 2. Exact generating function

Mark an arbitrary subset of occurrences. Each connected overlap component of marked occurrences is increasing across all of its positions: legal gaps between successive starts are \(1,\ldots,q\). A cluster with total length \(q+1+j\) has weight \(w c_j(w)/(q+1+j)!\), where \(w=z-1\) and
\[
\sum_{j\ge0}c_j(w)T^j=[1-w(T+\cdots+T^q)]^{-1}.
\]
The factorial denominator is the probability that the entire cluster is increasing. Singletons are the uncovered positions, and disjoint components impose independent order conditions. Summing the sequence of blocks gives the exact marked identity
\[
\sum_{n\ge0}\sum_r G_q(n,r)z^r u^n/n!
=\bigg[1-u-w\sum_{j\ge0}c_j(w)\frac{u^{q+1+j}}{(q+1+j)!}\bigg]^{-1}.
\]
This counts exact occurrence weights because \(z^X=(1+w)^X\) sums all marked subsets. Substitute \(z=1/y,u=yv\). Then \(d_j(y)=y^j c_j((1-y)/y)\), which gives (1)-(2) and
\[
f_n(y):=\sum_m G_q(n,n-m)y^m/n!
=[v^n](1-B_y(v))^{-1}.
\tag{7}
\]
These are polynomial identities in \(y\) for each coefficient. For real \(0<y<1\), the size coefficients of \(B_y\) are nonnegative, the singleton coefficient is positive, and \(B_y(v)\) grows unboundedly for positive \(v\). Hence \(R(y)\) exists uniquely, with simple pole and positive amplitude (3).

## 3. Exact run-profile argument in the rare-short-run range

Every permutation splits uniquely into its maximal increasing runs of lengths \(L_i\). Since the occurrence contribution of a run is \((L_i-q)_+\), its deficit contribution is \(\min(L_i,q)\). Call a run long when \(L_i\ge q\), and short otherwise. A profile with \(l\) long runs has exactly \(E=m-ql\) short vertices. Necessarily \(l\le k\); \(l=0\) is impossible for \(r>0\).

For fixed \(l\ge1,E\), a permutation can be encoded by an ordered sequence of \(E\) distinct short labels, their splitting into \(l+1\) gaps before/between/after the long runs (weak composition of \(E\)), and an assignment of each remaining label to a labelled long block, each block sorted increasingly. Ignoring length and descent constraints gives the upper count
\[
U(l,E)={l+E\choose E}(n)_E l^{n-E}.
\tag{8}
\]
For \(l=k,E=e<q\), every short gap is shorter than \(q\), so any successful encoding has exactly this profile. We prove that a uniform encoding succeeds with probability tending to one when
\(\tau=n e^{-n/(qk)}\to0\).

The occupancy of each long block has binomial law with \(n-e\) independent trials and probability \(1/k\). With \(x=n/k\), the chance of any long block of length below \(q\) is at most \(C k(1+x)^{q-1}e^{-x}\). For \(k=1\) the event is impossible for large \(n\). For \(k\ge2\) the bound follows term by term from the binomial probabilities; \(e\) and \(q\) are fixed. It tends to zero: for \(q=1\) use \(k e^{-x}\le n e^{-x}\); for \(q\ge2\) use \(x\ge q\log n\) eventually and \(k\le n/x\), so \(n(1+x)^{q-1}e^{-x}/x=o(1)\).

At a boundary between two consecutive long blocks with no intervening short labels, failure of descent means that all labels assigned to the left block precede all labels assigned to the right in sorted order. Conditional on the total occupancy \(T\) of those blocks, at most \(T+1\) of the \(2^T\) binary assignments have this property. Since \(T\) is binomial with parameters \(n-e,2/k\),
\[
\mathbb E[(T+1)2^{-T}]
=(1-1/k)^{n-e}+\frac{n-e}{k}(1-1/k)^{n-e-1}.
\]
Summing over at most \(k\) boundaries gives \(O(n e^{-x})=o(1)\). A boundary touching a nonempty short gap fails with conditional probability at most \(1/(L+1)\) when the adjacent long block contains \(L\) labels, by exchangeability of those labels and the touching short label. There are at most \(2e\) such boundaries, and \(L\to\infty\) in probability since \(x\to\infty\). Thus they succeed with probability tending to one as well. Boundaries within short gaps define their maximal short runs automatically, without an extra constraint. Successful encodings are injective because the maximal increasing runs recover the long blocks and the intervening short sequences. Therefore the profile \(k,e\) contributes \(U(k,e)(1-o(1))\).

It remains to show that all smaller long-run counts are negligible. For \(l=k-h\ge1,E=e+qh\), directly from (8),
\[
\frac{U(l,E)}{U(k,e)}
\le \frac{e!}{E!}\,n^{qh}(l/k)^n(1+E/l)^E.
\]
If \(1\le h\le k/2\), use \(E\le q(h+1)\), \((1+E/l)^E\le\exp(C h^2/k)\), and
\((1-h/k)^n\le\exp[-nh/k-nh^2/(2k^2)]\).
As \(n/k\to\infty\), the negative quadratic absorbs the positive one. The bound becomes \((e!/E!)\tau^{qh}\), summable to \(o(1)\). For \(h>k/2\), use \({l+E\choose E}\le2^{l+E}\), \(U(k,e)\ge(n)_e k^n/e!\), and \(l/k<1/2\). The ratio is at most
\[
O(1)\exp(Ck)(n/k)^E(l/k)^{n-E}
=\exp[-\Omega(n)]
\]
because \(E=O(k)=o(n)\) and \(k\log(n/k)=o(n)\). Summing at most \(k\) such terms is negligible. This proves (4), including bounded \(k\).

## 4. Analytic approximation of the size denominator for \(q\ge2\)

Write \(L=q\log(1/y)\to\infty\) for positive real \(y\to0\), and use \(\eta\) for complex deficit weights with \(|\eta|\le2y\). From (1),
\[
\sum_{j\ge0}d_j(\eta)T^j
=\frac{1-\eta T}{1-T+(1-\eta)\eta^q T^{q+1}}.
\tag{9}
\]
On \(|T|\le4\), the denominator has one simple zero \(1/\alpha(\eta)\) near one for small \(|\eta|\), by Rouché, and \(\alpha(\eta)=1+O(\eta^q)\). Subtracting its pole \(a(\eta)/(1-\alpha(\eta)T)\), the remaining analytic function is uniformly bounded on \(|T|=4\), so
\[
d_j(\eta)=a(\eta)\alpha(\eta)^j+O(4^{-j}),\quad
a(\eta)=\frac{\alpha(\eta)-\eta}{1-(q+1)(1-\eta)\eta^q\alpha(\eta)^{-q}}
=1-\eta+O(\eta^q).
\]
Consequently on \(|v|\le L+C\) for any fixed \(C\),
\[
B_\eta(v)=\eta v+\eta^q E(\eta)e^{\alpha(\eta)v}+D(\eta,v),
\tag{10}
\]
where
\[
E(\eta)=(1-\eta)a(\eta)\alpha(\eta)^{-(q+1)}
=1-2\eta+O(\eta^2),\qquad |D(\eta,v)|=O(y^{3/2}).
\]
Indeed the truncated exponential of degree \(q\) has magnitude \(O(1+L^q)\); the remainder of (9) contributes \(O(e^{|v|/4})\) to the size EGF. Multiplication by \(\eta^q\) gives \(O(y^q(1+L^q+e^{L/4}))=O(y^{3/2})\) for \(q\ge2\). Derivatives in \(v\), and in \(\xi=\eta/y\) on a smaller fixed disk, obey the same bound on shrinking the domains by fixed margins, by Cauchy's estimates. This analyticity is important for comparisons at arbitrarily small Fourier angles.

For \(|U-L|\) in a fixed bounded disk and \(|\xi|\le3/2,\eta=y\xi\), define \(v(\xi,U)\) by
\[
\alpha(\eta)v=U-\log E(\eta)+\log(1-\eta v-D(\eta,v)).
\tag{11}
\]
The logarithms are the branches near one. The right side divided by \(\alpha\) differs from \(U\) by \(O(yL)\) on \(|v-U|\le1\); its \(v\)-derivative is \(O(y)\). Hence contraction on \(|v-U|\le K y L\) gives a unique fixed point there for sufficiently large fixed \(K\), analytic in \(\xi,U\) (uniform iteration or the implicit function theorem). Expanding (11) gives
\[
v(\xi,U)=U-\eta(U-2)+O(y^2 L^2+y^{3/2}),
\]
\[
\log v(\xi,U)=\log U-\eta+\frac{2\eta}{U}
+\mathcal E(\xi,U),\qquad
\mathcal E=O(y^2 L+y^{3/2}/L)=o(y/L).
\tag{12}
\]
These uniform errors are analytic; their derivatives of any fixed order in fixed smaller disks are bounded by the same orders.

When \(\eta=y e^a,\ U=L-qa\) with \(|a|\le a_0\) small fixed, \(\eta^q e^U=1\). Thus (11) is equivalent to \(B_\eta(v)=1\). At \(a=0\) its root is real positive, hence \(R=v(1,L)\). Formula (12) proves
\[
\log R=\log L-y+O(y/L),\quad
M(y)=q/L+O(y),\quad V(y)=q^2/L^2+O(y).
\tag{13}
\]
At the root, (10) and (11) show \(\partial_v B_\eta(v)=1+O(yL)\); hence \(A(y)\sim1/L\). Since \(V>0\) for small \(y\) and \(M(y)\to0\), the small saddle is unique for \(m/n\to0\). Its equation implies
\[
L=q n/m+O(yL^2),\qquad \log(1/y)=n/m+o(1).
\tag{14}
\]

## 5. All Fourier sectors and the multiple poles

Fix \(-\pi\le\theta\le\pi\), \(\eta=ye^{i\theta}\). Let \(\beta=q\theta-2\pi j\) be the principal representative in \([-\pi,\pi]\). The branch in (11) at \(U=L-i\beta\) is a zero of \(1-B_\eta(v)\) because \(\eta^q e^U=1\). For \(|\beta|\le1\), denote it \(v_\theta\); it is simple and its amplitude \(1/(v_\theta \partial_v B_\eta(v_\theta))\) is uniformly \(O(1/L)\), asymptotic to \(1/L\).

We now isolate all possible poles near the real circle and give a uniform residue estimate. Fix two small constants \(0<c_1<c_2\), for example \(c_2<1/16,c_1=c_2/2\). Both circles \(|v|=R e^{c_i/L^2}\) have radius \(L+c_i/L+o(1/L)\) by (12). Suppose inside the larger circle that
\(|1-B_\eta(v)|\le\epsilon/L\), for sufficiently small fixed \(\epsilon>0\). Equation (10) implies
\[
\eta^q E(\eta)e^{\alpha(\eta)v}
=1-\eta v-D(\eta,v)+O(\epsilon/L).
\]
The right side is near one. Taking a logarithm with an appropriate integer multiple of \(2\pi i\) gives
\[
\Re v=L+O(yL+\epsilon/L),\quad
v=L-i(q\theta-2\pi j')+O(yL+\epsilon/L).
\]
In conjunction with the radius bound, \(|\Im v|^2\le2c_2+O(\epsilon)+o(1)\), so for small enough \(\epsilon\), \(|q\theta-2\pi j'|<1\). Thus \(j'\) must be the unique principal branch. Comparing this approximate equation to (11), whose derivative in the fixed-point map is \(O(y)\) on \(|v-U|\le1\), gives \(|v-v_\theta|\le C\epsilon/L\). If the denominator is exactly zero, the point is exactly \(v_\theta\). Therefore no other pole lies inside the larger circle. If \(|\beta|>1\), the denominator is bounded away from zero by \(\epsilon/L\) throughout the two circles.

When the candidate exists, choose whichever of the two circles has radial distance at least \((c_2-c_1)/(3L)\) from \(|v_\theta|\); their separation is \((c_2-c_1+o(1))/L\). Choose \(\epsilon\) small enough that the preceding near-zero localization rules out any point of denominator modulus below \(\epsilon/L\) on that circle. Shifting the coefficient contour there in (7) gives
\[
f_n(ye^{i\theta})=
\mathbf 1_{\{\text{candidate inside chosen circle}\}}\,
\frac{v_\theta^{-n}}{v_\theta \partial_v B_\eta(v_\theta)}
+O(LR^{-n}e^{-c_1 n/L^2}).
\tag{15}
\]
If no candidate exists the first term is zero. This uses the residue of the reciprocal of a simple denominator. The bound is uniform on the full Fourier circle.

Crucially, the candidate modulus satisfies, for a fixed \(c>0\),
\[
\log|v_\theta|-\log R\ge
c\beta^2/L^2+c y(1-\cos\theta),\qquad |\beta|\le1.
\tag{16}
\]
Indeed (12) gives the difference
\[
\frac12\log(1+\beta^2/L^2)+y(1-\cos\theta)
+2y\Re\left(\frac{e^{i\theta}}{L-i\beta}-\frac1L\right)
+\Re(\mathcal E(e^{i\theta},L-i\beta)-\mathcal E(1,L)).
\]
The last two terms are \(O(y/L)\) uniformly. If \(\theta\) is bounded away from zero, these are \(o(y(1-\cos\theta))\). In a fixed sufficiently small neighborhood of zero the branch has \(\beta=q\theta\). The real difference of the last terms is then \(O(y\theta^2/L)\): their analytic functions are uniformly \(O(y/L)\) on a fixed complex neighborhood, and conjugation symmetry makes the real first derivative at zero vanish. Cauchy's estimates and Taylor's formula justify this bound, so the positive \(y(1-\cos\theta)\) term absorbs it. The first log term is bounded below by \(c\beta^2/L^2\), proving (16).

## 6. Coefficient saddle and residue-class correction for \(q\ge2\)

Now \(n/m=O(\log n)\), hence \(L=O(\log n)\). Let \(\theta_j=2\pi j/q\) on the circle, \(0\le j<q\), and \(\omega=e^{2\pi i/q}\). Use neighborhoods of radius
\(\theta_0=B L\sqrt{\log n/n}\) around these \(q\) angles, with a large fixed \(B\). They are disjoint eventually. In each, \(\beta=q(\theta-\theta_j)\); by (12), \(\log|v_\theta|-\log R=O(\beta^2/L^2+y)=o(1/L^2)\), so the candidate lies inside both circles from Section 5. The complementary integral of (15) is \(o(R^{-n}/\sqrt n)\), by (16) and Gaussian integration in \(\beta\) on the sectors, since \(\theta_0\sqrt n/L=B\sqrt{\log n}\). The error term of (15) has the same negligible bound.

For the principal sector put \(a=i\gamma,\ |\gamma|\le\theta_0\). Formula (12) is analytic for \(|a|\le a_0\), and
\[
\log(R/v(e^a,L-qa))
=M a+\tfrac12 V a^2+O((L^{-3}+y)|a|^3),
\]
by (3), (12)-(13), and Cauchy's bounds for the correction to \(-\log(L-qa)\). Since \(n(L^{-3}+y)\theta_0^3=o(1)\), the Fourier phase at the saddle \(nM=m\) gives the uniform local Gaussian \(\exp(-n V\gamma^2/2+o(1))\). The amplitude is \(A(y)(1+o(1))\) uniformly, and \(\theta_0\sqrt{nV}\to\infty\). Thus its integral divided by \(2\pi\) is
\[
I_0\sim \frac{A(y)R^{-n}}{\sqrt{2\pi nV}}.
\]

If \(\nu=ny\to\infty\), (15)-(16) imply that every nonprincipal sector contributes \(O(e^{-c'\nu}R^{-n}/\sqrt n)=o(I_0)\), using the Gaussian integral in its \(\beta\) variable. Here \(1-\cos\theta\) is bounded below by a positive constant on each of those small sectors. In this case the residue factor in (5) tends to one, by the roots-of-unity filter for a Poisson variable.

If \(\nu\) is bounded and bounded away from zero, compare the root in the sector \(\theta=\theta_j+\gamma\) with the principal root at \(\gamma\). They have the same \(U=L-iq\gamma\) but \(\eta=y\omega^j e^{i\gamma}\) instead of \(ye^{i\gamma}\). Formula (12) gives, uniformly,
\[
\log v_{\theta_j+\gamma}-\log v_\gamma
=-y(\omega^j-1)e^{i\gamma}+O(y/L).
\]
Multiplication by \(n\), and \(\theta_0\to0\), show that the relative pole exponential tends uniformly to \(\exp(\nu(\omega^j-1))\) in the sense of a multiplicative \(1+o(1)\) error. Amplitude ratios tend to one. The coefficient Fourier factor contributes \(\omega^{-jm}\). Summing all sectors, the integral is
\[
I_0\left[\sum_{j=0}^{q-1}\omega^{-jm}\exp(\nu(\omega^j-1))+o(1)\right]
=I_0\left[q\mathbb P(\operatorname{Pois}(\nu)\equiv e\pmod q)+o(1)\right].
\]
The bracket's leading positive term is bounded below uniformly when \(\nu\) stays in a compact subinterval of \((0,\infty)\), since \(e<q\). Multiplication by \(y^{-m}\) proves (5) in these two cases. Subsequences cover all sequences for which \(\nu\) stays bounded away from zero.

The remaining case \(\nu\to0\) requires care: an absolute \(o(1)\) error in the sum of poles would not prove a relative equivalent for \(e>0\). Instead use the exact run argument. Since \(L=O(\log n)\), (14) implies \(n/(qk)=n/(m-e)=n/m+o(1)\), hence \(\tau\sim ny\to0\), and (4) applies.

To match its equivalent to (5), put \(L_*=q n/m\). By (13)-(14), \(L-L_*=O(y L^2)\) and \(\log R=\log L+O(y)\). The real exponent
\(-n\log L+(m/q)L\) has derivative zero at \(L_*\), so its difference from its value there is \(O(n y^2 L^2)=o(1)\) (because \(ny\to0\) and \(yL^2\to0\)). The additional \(-n(\log R-\log L)=O(ny)=o(1)\). Stirling, \(A\sim1/L\), and \(V\sim q^2/L^2\) give
\[
n!\frac{A R^{-n}y^{-m}}{\sqrt{2\pi nV}}
\sim\frac{(m/q)^n}{q}.
\]
Also \(q\mathbb P(\operatorname{Pois}(\nu)\equiv e)\sim q\nu^e/e!\), and
\[
(m/q)^n y^e\sim k^n
\]
since \(n\log(m/(m-e))=e n/m+O(n/m^2)\) and \(\log y=-n/m+o(1)\). Thus (5), multiplied by \(n!\), is asymptotic to \(k^n n^e/e!\sim U(k,e)\). This proves the claimed relative equivalent despite residue cancellation.

## 7. Length two (\(q=1\))

This case is the Eulerian number, but the same statements follow directly. Equations (1)-(2) reduce to
\[
1-B_\eta(v)=\frac{1-\eta e^{(1-\eta)v}}{1-\eta},\qquad
R(y)=\frac{L}{1-y},\quad L=\log(1/y).
\]
Thus \(A=1/R\), \(M=1/L-y/(1-y)\), \(V=1/L^2-y/(1-y)^2\); (6), (13)-(14) hold. All poles at \(\eta=ye^{i\theta}\) are explicitly \((L-i\theta+2\pi i j)/(1-\eta)\). At a circle \(R e^{c_i/L^2}\), near vanishing of the denominator forces \(v\) within \(O(\epsilon/L)\) of one such pole by taking the logarithm; the radius bound forces \(|\theta-2\pi j|<1\). The same two-circle choice gives (15), with sole possible candidate at the principal branch. Its log modulus gap is
\[
\tfrac12\log(1+\theta^2/L^2)+\log(1-y)-\log|1-ye^{i\theta}|
\ge c\theta^2/L^2
\]
for \(|\theta|\le1\), since the negative correction is \(O(y\theta^2)\) and \(yL^2\to0\). This is sufficient for the single-sector Gaussian proof of (5), with no residue multiplier. The analytic local exponent follows from \(-\log[(L-a)/(1-ye^a)]\), giving the same derivative and cubic bounds. Formula (4) was already proved for \(q=1\).

## 8. Exact diagnostics and review status

The independent diagnostic [monotone_deficit_agent19.py](../sims/monotone_deficit_agent19.py) evaluates exact integers by (7). With \(b_L(y)=L![v^L]B_y(v)\), it computes
\[
P_n(y)=\sum_{L=1}^n {n\choose L} b_L(y)P_{n-L}(y),\qquad P_0=1
\]
truncated to the desired maximum deficit degree. All operations on counts are exact Python integers; mpmath is used only for the numerical saddle evaluation. Direct permutation enumeration through \(n=8\) for \(q=2,3,4\) gives 108 exact profile comparisons PASS. Nineteen further positive-count diagnostics compare both the one-saddle and the residue-saddle formulas. For example, \(q=3,n=80,m=17\) gives exact/one-saddle \(0.309759\), exact/residue-saddle \(1.007656\); \(q=2,n=180,m=32\) gives \(1.342600\) versus \(1.030589\). These are finite checks, not proof premises.

This is a full high-density theorem for monotone patterns, complementary to the earlier full theorem for non-overlapping patterns. In both classes the original fixed-count asymptotics and compact-interior saddle are handled in the first manuscript. The new claim is the uniform multiple-saddle residue crossover, including arbitrarily small residue probabilities and the full high-density covering. Classical run and marked-cluster enumeration are not claimed as new. Independent mathematical reviews and scoped priority remain pending. No new solved-original count is requested for this companion.
