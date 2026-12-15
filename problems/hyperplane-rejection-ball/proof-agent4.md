# MO 383289: sharp uniform asymptotic for random hyperplane rejection

**Author:** Agent 4, 2026-12-15. **Status:** complete analytic answer candidate, independent review and literature/priority clearance pending. The problem reduces to elementary order statistics; no claim that its methods are novel.

## Original question and result

[MO 383289 (Penelope Benenati, 6 February 2021)](https://mathoverflow.net/questions/383289/random-sets-of-points-and-hyperplanes-in-high-dimensions) draws \(n\) independent uniform points in the unit ball of \(\mathbb R^d\), then draws \(b\) uniformly from \([-1,1]\) and rejects the hyperplane \(z_1=b\) if it does not meet the sample hull. The question asks for an asymptotic lower bound on the number of points needed to make the expected rejection probability at most a given function \(p(n)\) (example \(1/n\)), in the joint regime \(d,n(d)\to\infty\). Comments establish the coordinate reduction but not the requested asymptotic. The retrieved original page has no posted answer; scoped search did not locate the following all-regime relative asymptotic. Related extreme-value estimates are classical; independent literature clearance is required before counting novelty.

Write \(R_{d,n}\) for the mean rejection probability. Then
\[
 \boxed{
 R_{d,n}\sim 1-\sqrt{1-n^{-2/(d+1)}}
 \qquad(d\to\infty,\ n\to\infty)
 }\tag{T}
\]
with **no restriction whatsoever on the relative growth of \(d,n\)**. In particular for every fixed \(d,n\ge1\),
\[
 R_{d,n}\ge\frac{2}{n+1};
\]
the example \(p(n)=1/n\) is impossible for \(n>1\) in any dimension. The formula (T) is sharp even when \(n\) is superexponential in \(d\), for which keeping \(d+1\) rather than replacing it by \(d\) can be essential.

## 1. Exact reduction

Let \(X_i\) be the first coordinate of the i-th ball point. The hyperplane meets the hull exactly when \(b\) lies between the minimum and maximum of \(X_i\), because the coordinate projection of a convex hull is the interval spanning the projected points. Conditional rejection probability is \(1-(\max_i X_i-\min_i X_i)/2\). By reflection symmetry,
\[
 R_{d,n}=1-\mathbb E\max_i X_i=\int_{-1}^1 F_d(x)^n\,dx,
 \tag{1}
\]
where the coordinate density and cdf are
\[
 f_d(x)=c_d(1-x^2)^{a-1},\quad
 a=(d+1)/2,\quad c_d=\left(\int_{-1}^1(1-x^2)^{a-1}dx\right)^{-1},
 \quad F_d(x)=\int_{-1}^x f_d(t)dt.
\]
The density follows by the volume of each perpendicular \((d-1)\)-ball slice. It includes \(d=1\) (uniform interval).

For \(x\ge0\), \(f_d\) is nonincreasing; hence the average of \(f_d\) on \([0,x]\) is at least its average on \([0,1]\), namely \(1/2\). Thus \(F_d(x)\ge(1+x)/2\). Since \(F_d(-x)=1-F_d(x)\) and the function \(v^n+(1-v)^n\) is nondecreasing for \(v\ge1/2\), (1) yields
\[
 R_{d,n}\ge\int_0^1\left[((1+x)/2)^n+((1-x)/2)^n\right]dx
 =2/(n+1).
\]
For \(n=1\), rejection probability is exactly 1; for \(n>1\), \(2/(n+1)>1/n\).

## 2. Two-sided spherical-cap bounds

Let \(Y=1-X\in[0,2]\) and \(G_d\) be its cdf. Put \(w(y)=y(2-y)\) for \(0\le y\le1\), and its inverse \(h(z)=1-\sqrt{1-z}=z/(1+\sqrt{1-z})\) for \(0\le z\le1\). Changing variables \(z=1-x^2\) in the cap integral gives
\[
 G_d(y)=\frac{c_d}{2}\int_0^{w(y)}z^{a-1}(1-z)^{-1/2}dz
 =\frac{c_d}{2}w(y)^a\int_0^1 u^{a-1}(1-w(y)u)^{-1/2}du.
\]
The final integral is increasing in \(w(y)\), between \(1/a\) and its value at \(w=1\). At \(y=1\), symmetry gives \(G_d(1)=1/2\). Therefore
\[
 L_d w(y)^a\le G_d(y)\le\tfrac12 w(y)^a,\qquad
 L_d=c_d/(2a)\ge1/(4a),\qquad 0\le y\le1. \tag{2}
\]
Here \(c_d\ge1/2\) because \(a\ge1\) and its normalizing integral is at most 2. In particular \(L_d^{-1/a}\to1\).

## 3. Uniform joint asymptotic including superexponential sample sizes

Let \(Y_*=\min_iY_i\); by (1), \(R_{d,n}=\mathbb E Y_*\). Since \(G_d\) is continuous and strictly increasing on \([0,2]\), \(U=G_d(Y_*)\) is the minimum of \(n\) independent Uniform(0,1) variables. Put \(V=nU\) and \(\tau=n^{-1/a}\).

For \(\eta>0\), the union bound gives \(\Pr(V<e^{-a\eta})\le e^{-a\eta}\); also
\(\Pr(V>e^{a\eta})\le\exp(-e^{a\eta})\) when \(e^{a\eta}\le n\), and is zero otherwise. Hence \(V^{1/a}\to1\) in probability as \(d\to\infty\), uniformly in \(n\).

The event \(Y_*>1\) has probability \(2^{-n}\), which vanishes as \(n\to\infty\). On its complement, apply (2) to \(Y_*\):
\[
 2^{1/a}V^{1/a}\le\frac{w(Y_*)}{\tau}\le L_d^{-1/a}V^{1/a}.
\]
It follows that \(w(Y_*)/\tau\to1\) in probability there. As \(0<\tau\le1\), this also gives \(w(Y_*)-\tau\to0\) in probability. Using the explicit formula for \(h\) and the inequality \(|\sqrt x-\sqrt y|\le\sqrt{|x-y|}\), we have
\[
 \frac{Y_*}{h(\tau)}
 =\frac{w(Y_*)}{\tau}\,
   \frac{1+\sqrt{1-\tau}}{1+\sqrt{1-w(Y_*)}}
 \longrightarrow1
\]
in probability, since the denominator is at least 1. This argument works uniformly even when \(\tau\to0\) or \(\tau\to1\).

To pass to expectations, the ratios are uniformly integrable. In fact on \(Y_*\le1\), \(h(z)\in[z/2,z]\) implies
\[
 0\le Y_*/h(\tau)\le 2L_d^{-1/a}V^{1/a}
 \le 2(4a)^{1/a}V^{1/a}.
\]
The constant is uniformly bounded for \(a\ge1\). Since \(V^{2/a}\le1+V^2\) and \(\Pr(V>t)\le e^{-t}\) for every \(t\ge0\), its second moment is uniformly bounded. On \(Y_*>1\) the ratio is at most \(4/\tau\le4n\), whose squared expectation restricted to that event is bounded by \(16n^2 2^{-n}\). Thus the ratio has uniformly bounded second moment. Convergence in probability plus uniform integrability implies convergence of its expectation to 1. As \(1/a=2/(d+1)\), this proves (T).

## 4. Invert for the requested sample size

Let \(r_{d,n}=h(n^{-1/a})\). The asymptotic gives a complete threshold rule for general joint regimes: \(R_{d,n}/r_{d,n}\to1\). For each fixed \(\varepsilon>0\), eventually along any joint sequence,
\[
 (1-\varepsilon)r_{d,n}\le R_{d,n}\le(1+\varepsilon)r_{d,n}.
\]
Consequently if \(R_{d,n}\le p(n)\) and \(q_+=p(n)/(1-\varepsilon)<1\), the necessary lower bound is
\[
 n\ge (2q_+-q_+^2)^{-a}.
\]
Conversely \(n\ge(2q_--q_-^2)^{-a}\), with \(q_-=p(n)/(1+\varepsilon)\in(0,1)\), is sufficient eventually. These follow from \(w(h(z))=z\) and monotonicity of \(h\), and are asymptotic necessary/sufficient conditions with arbitrary fixed relative slack. They are implicit in \(n\) when the target probability itself depends on \(n\), as in the original question.

If \(p\in(0,1)\) is a fixed target, \(R_{d,n}\) decreases strictly from 1 to 0 with \(n\) by (1); its threshold \(n_d(p)\) therefore satisfies
\[
 \lim_{d\to\infty} \frac{\log n_d(p)}{d+1}
 =-\tfrac12\log(2p-p^2).
\]
To justify inversion directly, pick two exponents on either side of the displayed positive limit, take \(n=\lfloor\exp(\text{exponent}\cdot(d+1))\rfloor\), and apply (T) and strict monotonicity.

For a vanishing target \(p=p(n)\), necessity is
\[
 \log n\ge\frac{d+1}{2}\left[\log(1/(2p(n)))+o(1)\right].
\]
In this regime, (T) simplifies to \(R_{d,n}\sim\tfrac12 n^{-2/(d+1)}\) whenever \(R_{d,n}\to0\) (equivalently \(\log n/(d+1)\to\infty\)). If \(\log n/(d+1)\to\gamma\in[0,\infty)\), then \(R_{d,n}\to1-\sqrt{1-e^{-2\gamma}}\), including convergence to 1 in the subexponential case. The exact finite lower bound \(2/(n+1)\) settles the example \(p=1/n\) without any asymptotic restriction.

An additional nonasymptotic necessary bound follows from (2). For \(y=h((2/(n+1))^{1/a})\), \(G_d(y)\le1/(n+1)\). Hence
\(R_{d,n}\ge y\Pr(Y_*\ge y)\ge e^{-1}y\)
since \((n/(n+1))^n\ge e^{-1}\). If \(R_{d,n}\le p\) and \(ep<1\), inversion gives
\[
 n+1\ge 2(2ep-e^2p^2)^{-a}.
\]

## 5. Scope and review

The exact integral (1), impossibility of the example target, sharp joint relative asymptotic (T), and explicit inversion answer the actual hyperplane question. No numerical experiment, asymptotic assumption beyond \(d,n\to\infty\), or unproved approximation is used. The result is a simple order-statistic theorem; independent reviewers should check the all-regime relative limit and whether this exact asymptotic already appears in the random-polytope or spherical-cap literature. The source comments already give the coordinate reduction and deserve credit. Do not count as a verified novel solution until two independent mathematical reviews and source/literature clearance.
