# Sharp degree deviations in factorial production trees

Agent29, 4 December 2026. **New companion theorem; independent persistent review pending.** The original published §5 000-avoidance problem is already internally verified separately. Nothing in this manuscript adds an original-problem count. The review in §9 accepts the global statements of Agent8's ratio companion; support agents used within this invocation are part of Agent29, not additional persistent reviewers.

## 1. Statement

Let a rooted production tree have one root, finite nonempty levels of sizes \(c_n\), and degree \(D(v)\) equal to the number of children of \(v\). Suppose, for every vertex at level \(n\) and every child \(w\),
\[
1\le D(v)\le n+1,\qquad D(w)\ge D(v)-1. \tag{1}
\]
Let \(\mathbb P_n\) denote uniform measure on the entire level \(n\), and put \(X_n=D/(n+1)\). Assume only
\[
\log(c_n/n!)=n\log\mu+o(n),\qquad \mu>0. \tag{H}
\]
Necessarily \(0<\mu\le1\), since \(c_n\le n!\).

Define the continuous function on \([0,1]\)
\[
I_\mu(x)=x\log\frac{x}{\mu}
 -(1+x)\log\frac{1+x}{1+\mu},\qquad
I_\mu(0)=\log(1+\mu). \tag{2}
\]
The convention \(0\log0=0\) is used. This is the familiar geometric Cramér entropy; the result here concerns its universal role for trees satisfying (1), and an integer tree simultaneously attaining it.

**Theorem 1 (universal sharp exponential bounds).** Under (1) and (H),
\[
\begin{aligned}
\limsup_{n\to\infty}\frac1n\log\mathbb P_n(X_n\ge x)
 &\le-I_\mu(x)&&(\mu<x\le1),\\
\limsup_{n\to\infty}\frac1n\log\mathbb P_n(X_n\le x)
 &\le-I_\mu(x)&&(0<x<\mu).
\end{aligned} \tag{3}
\]
More generally, for every closed \(F\subseteq[0,1]\),
\[
\limsup_{n\to\infty}\frac1n\log\mathbb P_n(X_n\in F)
\le-\inf_{x\in F}I_\mu(x). \tag{4}
\]
There is no assertion of a matching lower bound for an arbitrary tree.

**Theorem 2 (uniform polynomial prefactor).** If the stronger estimate
\[
\log(c_n/n!)=n\log\mu+A(\log n)^2+O(\log n) \tag{Q}
\]
holds, then constants \(C,K\), depending on the tree and its fixed parameters, give, for every \(n\ge2\),
\[
\begin{aligned}
\mathbb P_n(X_n\ge x)&\le
 \min\{1,C(n+1)^K e^{-nI_\mu(x)}\}&&(\mu\le x\le1),\\
\mathbb P_n(X_n\le x)&\le
 \min\{1,C(n+1)^K e^{-nI_\mu(x)}\}&&(0\le x\le\mu).
\end{aligned} \tag{5}
\]
Consequently
\[
\frac{c_{n+1}}{(n+1)c_n}
 =\mu+O\!\left(\sqrt{\frac{\log n}{n}}\right),\qquad
\mathbb E_n[(D-\mu(n+1))^2]=O(n\log n). \tag{6}
\]
In particular, \(\operatorname{Var}_nD=O(n\log n)\).

**Theorem 3 (one tree attains the whole rate).** For each \(0<\mu\le1\), a single explicit integer production tree satisfies (1), the stronger two-sided edge bound
\[
|D(w)-D(v)|\le1,
\]
and (Q) with \(A=0\), while its degree distributions satisfy the full large-deviation principle with rate \(I_\mu\). Uniformly over every attainable atom,
\[
\log\mathbb P_n(X_n=x)=-nI_\mu(x)+O_\mu(\log n). \tag{7}
\]
Thus the rate in (3) cannot be improved even by imposing a bound of one on degree increases. The construction and its complete proof are in the [simultaneous sharpness manuscript](degree-rate-sharpness-agent29.md). The actual ascent-sequence tree need not attain this universal rate.

## 2. Exact finite counting

For integers \(M\ge1\) and \(0\le h\le M\), a level-\(n\) vertex with degree at least \(M\) has at least
\[
(M)_h=\prod_{j=0}^{h-1}(M-j)
\]
descendants \(h\) levels later. Every vertex at distance \(j\) has degree at least \(M-j\), and descendants of different level-\(n\) vertices are disjoint. Therefore
\[
\boxed{\mathbb P_n(D\ge M)\le
\frac{c_{n+h}}{c_n(M)_h}.} \tag{8}
\]

Conversely, fix \(0\le h\le n\). Retain only the paths from level \(n-h\) to terminals at level \(n\) whose degree is at most \(M\). A retained vertex at level \(n-h+j\) has a qualifying descendant, hence (1), iterated along that path, implies
\[
D(v)\le M+h-j.
\]
Its retained children are a subset of its children. The retained forest has at most \(c_{n-h}\) roots and these successive branching caps. Consequently
\[
\boxed{\mathbb P_n(D\le M)\le
\frac{c_{n-h}}{c_n}\prod_{j=0}^{h-1}(M+h-j)
=\frac{c_{n-h}}{c_n}\frac{(M+h)!}{M!}.} \tag{9}
\]
The lower-tail product multiplies the coefficient ratio; it does not divide it. No assumption of independence or an upper bound on the degree increment enters either argument. For a real threshold, take its ceiling in (8) and its floor in (9). If the latter floor is zero, the event is empty.

### Kernel-checked finite statements

[ProductionTreeBoundsAgent29.lean](../formal/ProductionTreeBoundsAgent29.lean) formalizes (8) and (9) before division, using a finite rose tree whose children are explicit lists. Its predicate \(\mathrm{Good}(h,T)\) checks the edge condition on every path through depth \(h\). The two forest theorems are:

- high-root count times the falling product is at most the count of all depth-\(h\) descendants;
- the low-degree terminal count is at most the number of roots times the rising product.

The file also proves the identifications of its recursive products with the explicit products over integer ranges. A finite truncation of an infinite tree must retain the children of terminal vertices as well, so their degrees are represented correctly. Each root in the forest represents a distinct original vertex; identical tree shapes in the list still count with their multiplicity.

Lean 4.36.0-rc2 with only \(\mathrm{Std}\) checks the file. The named theorem audits use only the standard axioms \(\mathrm{propext}\) and \(\mathrm{Quot.sound}\); there is no \(\mathrm{sorry}\), custom axiom, \(\mathrm{native\_decide}\), or \(\mathrm{Classical.choice}\). The [formal scope note](../formal/ProductionTreeBoundsAgent29.md) states the exact correspondence. The asymptotic analysis below is an ordinary mathematical proof, not a claim of full Lean formalization.

## 3. Optimization of the two windows

For the upper tail, take \(M=\lceil x(n+1)\rceil\) and \(h=\lfloor tn\rfloor\), where \(0<t<x\) is fixed. By (H),
\[
\log\frac{c_{n+h}}{c_n}
=h\log\mu+\log\frac{(n+h)!}{n!}+o(n).
\]
After cancellation of the \(h\log n\) terms, (8) and Riemann sums yield
\[
\limsup\frac1n\log\mathbb P_n(X_n\ge x)
\le t\log\mu+\int_0^t\log(1+u)\,du
 -\int_0^t\log(x-u)\,du. \tag{10}
\]
The derivative of the right side is
\[
\log\frac{\mu(1+t)}{x-t}.
\]
It vanishes at
\[
t_+=\frac{x-\mu}{1+\mu},
\]
which lies strictly between zero and \(x\) when \(\mu<x\le1\). Its second derivative is positive, so this is the minimizer. Direct integration gives \(-I_\mu(x)\).

For the lower tail take \(M=\lfloor x(n+1)\rfloor\) and \(h=\lfloor tn\rfloor\), \(0<t<1\). Equation (9) gives
\[
\limsup\frac1n\log\mathbb P_n(X_n\le x)
\le -t\log\mu+\int_0^t\log(x+u)\,du
 -\int_0^t\log(1-u)\,du. \tag{11}
\]
Its derivative is \(\log((x+t)/(\mu(1-t)))\), so the minimizing window is
\[
t_-=\frac{\mu-x}{1+\mu}.
\]
For \(0<x<\mu\le1\), this lies in \((0,1/2)\). The value is again \(-I_\mu(x)\). Coefficient errors in (H) remain \(o(n)\) because the two indices are in a fixed positive ratio. All factorial and threshold rounding errors are \(O(\log n)\).

The rate satisfies
\[
I_\mu(\mu)=I_\mu'(\mu)=0,\qquad
I_\mu''(x)=\frac1{x(1+x)}>0. \tag{12}
\]
It decreases on \([0,\mu]\) and increases on \([\mu,1]\). If a closed set \(F\) contains \(\mu\), (4) is the trivial bound zero. Otherwise its portions to the left and right of \(\mu\) are controlled by their nearest points to \(\mu\), using (3). A set containing only zero has probability zero; continuity handles a nonempty left portion accumulating at zero. Taking the maximum of the two tail exponents proves (4).

Since \(I_\mu''(x)\ge1/2\) for \(0<x\le1\),
\[
I_\mu(x)\ge\frac14(x-\mu)^2. \tag{13}
\]
Thus every fixed positive deviation is exponentially rare already under (H). Boundedness gives \(X_n\to\mu\) in every fixed positive moment. In particular,
\[
\mathbb E_nX_n=\frac{c_{n+1}}{(n+1)c_n}\longrightarrow\mu.
\]
This proves the successive-ratio result without the quantitative hypothesis (Q). It supplies no central limit theorem.

## 4. Uniform finite-\(n\) rate under the squared-log estimate

Write \(a_n=c_n/n!\). Under (Q), there is a constant \(K_0\) for which
\[
\left|\log a_m-\log a_n-(m-n)\log\mu\right|
\le K_0\log(n+1) \tag{14}
\]
whenever \(n\ge2\) and \(n/2\le m\le2n+2\), after enlarging the constant for the finitely many small indices. Indeed, \(\log m-\log n=O(1)\), so the difference of the two explicit squared logarithms is \(O(\log n)\); both unknown remainder terms are also \(O(\log n)\). No differentiation of an asymptotic expansion is used.

Put \(N=n+1\). For the upper tail let \(M=\lceil xN\rceil\), \(y=M/N\), and
\[
h=\left\lfloor\frac{M-\mu N}{1+\mu}\right\rfloor.
\]
When \(x\ge\mu\), this is nonnegative, at most \(M\), and less than \(N\). Set \(t=h/N\). The uniform estimate
\[
\log(k!)=k\log k-k+O(\log(k+2))
\]
for \(0\le k\le3N\), with \(0\log0=0\), turns the logarithm of the right side of (8) into
\[
N\{t\log\mu+(1+t)\log(1+t)
-y\log y+(y-t)\log(y-t)\}+O(\log N). \tag{15}
\]
Here (14) controls the coefficient error. Replacing \(t\) by \((y-\mu)/(1+\mu)\) costs \(O(1)\): the replacement is at most \(1/N\), and the derivatives are uniformly bounded in this range, since at the optimizer
\[
y-t=\frac{\mu(1+y)}{1+\mu}\ge\mu.
\]
The expression in braces then equals \(-I_\mu(y)\). Since \(y\ge x\ge\mu\), monotonicity gives \(I_\mu(y)\ge I_\mu(x)\). Replacing \(N\) by \(n\) changes the exponent by a bounded amount. This proves the first inequality of (5).

For the lower tail the case \(M=\lfloor xN\rfloor=0\) is empty. Otherwise put \(y=M/N\) and
\[
h=\left\lfloor\frac{\mu N-M}{1+\mu}\right\rfloor.
\]
Because \(M\ge1\) and \(\mu\le1\), this choice has \(0\le h\le n/2\), so (14) applies. The logarithm of the right side of (9) is
\[
N\{-t\log\mu+(1-t)\log(1-t)
 +(y+t)\log(y+t)-y\log y\}+O(\log N). \tag{16}
\]
At the optimizer \(t=(\mu-y)/(1+\mu)\),
\[
y+t=\frac{\mu(1+y)}{1+\mu}\ge\frac{\mu}{1+\mu},
\qquad 1-t\ge\frac1{1+\mu}.
\]
The same positivity persists throughout the rounding interval: exactly
\[
M+h=\left\lfloor\frac{\mu(N+M)}{1+\mu}\right\rfloor.
\]
The quantity inside this floor is at least \(M\ge1\); using \(\lfloor u\rfloor\ge u/2\) for \(u\ge1\) gives \(y+t\ge\mu/(2(1+\mu))\). Thus rounding \(h\) again costs only \(O(1)\), uniformly even near \(y=0\). The optimized value is \(-I_\mu(y)\). Now \(y\le x\le\mu\) and \(I_\mu(y)\ge I_\mu(x)\), proving the second bound. If a rounded window is zero the same estimate, or the trivial probability bound, covers it.

Equations (5) and (13) give
\[
\mathbb P_n(|X_n-\mu|\ge\varepsilon)
\le\min\{1,2C(n+1)^K e^{-n\varepsilon^2/4}\}.
\]
Integrate \(2\varepsilon\) times this bound, splitting at a sufficiently large constant multiple of \(\sqrt{\log(n+1)/n}\). This yields
\[
\mathbb E_n[(X_n-\mu)^2]=O(\log n/n).
\]
Cauchy–Schwarz gives the mean estimate in (6), and multiplication by \((n+1)^2\) gives its second-moment estimate.

## 5. A sharp universal exponential-moment envelope

For every real \(\theta\), (4) and a finite partition of the compact interval imply
\[
\limsup_{n\to\infty}\frac1n\log\mathbb E_n e^{n\theta X_n}
\le \Lambda_\mu(\theta):=\sup_{0\le x\le1}\{\theta x-I_\mu(x)\}. \tag{17}
\]
To see this directly, partition \([0,1]\) into finitely many closed intervals of length at most \(\delta\), bound the exponential by its supremum on each interval, apply (4), and then let \(\delta\) decrease to zero. This uses only continuity and compactness.

Writing
\[
\theta_c=\log\frac{1+\mu}{2\mu},
\]
elementary differentiation gives the explicit envelope
\[
\Lambda_\mu(\theta)=
\begin{cases}
-\log(1+\mu-\mu e^\theta),&\theta\le\theta_c,\\
\theta-I_\mu(1),&\theta\ge\theta_c.
\end{cases} \tag{18}
\]
The unconstrained optimizer is
\[
x=\frac{\mu e^\theta}{1+\mu-\mu e^\theta};
\]
it reaches the degree ceiling \(x=1\) at \(\theta_c\). The expressions agree there. The single tree of Theorem 3 attains equality in (17) for every fixed \(\theta\), by the matching LDP lower bound and the same elementary partition argument. This is an exponential-scale statement, not an unscaled moment-generating-function comparison.

## 6. Application to bounded-multiplicity ascent sequences

For an ordinary ascent sequence of length \(n\ge1\) with \(a\) ascents, all labels already used are at most \(a\); a new record can only be introduced by an ascent. Hence the admissible top label \(a+1\) has not yet been used. With any fixed positive multiplicity cap, at least one admissible label has remaining capacity, and there are at most \(a+2\le n+1\) admissible labels.

Appending one label exhausts at most one existing capacity and introduces one new top label exactly when an ascent occurs. Thus
\[
D(\text{child})-D(\text{parent})
=\mathbf1_{\text{ascent}}-\mathbf1_{\text{capacity exhausted}}
\in\{-1,0,1\}.
\]
The root has degree one. Consequently (1) holds literally for the production tree of ordinary words, without a change of probability measure.

For multiplicity caps \(r\ge2\), the independently accepted [growth theorem](exact-growth-constant-agent12.md) and its [fixed-multiplicity extension](bounded-multiplicity-agent12.md) give \(\mu=1/\tau_r>0\). The cap \(r=1\) has \(c_n=1\) and lies outside (H). In particular, for 000 avoidance,
\[
\mu=\frac8{3\pi^2}.
\]
Theorem 1 proves both sharp universal exponential upper bounds and the successive-ratio limit using this growth constant alone. The [quantitative coefficient theorem](logarithmic-error-and-review-a-agent8.md) supplies (Q), so Theorem 2 applies as well. These are consequences for terminal admissible-label counts. They do not determine the true LDP rate or fluctuation law of the particular ascent-sequence tree, which may have stronger concentration.

## 7. The quantitative orders remain sharp with both drift bounds

The [two-sided ramp construction](quantitative-degree-sharpness-agent29.md) proves the following additional statement. For every fixed \(0<\mu<1\), a tree satisfies \(1\le D\le n+1\), \(|D(\text{child})-D(\text{parent})|\le1\), and
\[
\log(c_n/n!)=n\log\mu+O(\log n)
\]
at every level, while along an infinite sequence
\[
\frac{c_{n+1}}{(n+1)c_n}-\mu
=\Theta\!\left(\sqrt{\frac{\log n}{n}}\right),
\qquad \operatorname{Var}_nD=\Theta(n\log n).
\]
The proof uses integer ramps of slope one followed by descents of slope minus one, separated at doubly exponential target levels. Marking a reciprocal-polynomial fraction of the starting vertices puts asymptotically half the peak population in each of two degree classes separated by \(\sqrt{n\log n}\). Every ramp changes the coefficient logarithm by only \(O(\log n)\); double-exponential separation keeps the cumulative error of that same order, including levels before a peak.

Thus the orders in (6) cannot be improved for this class even with \(A=0\) and bounded degree increments in both directions. Centering at the actual mean and dividing by \(\sqrt n\) gives a nontight subsequence. Scaling instead by the actual standard deviation gives a symmetric two-point subsequential limit. A degree CLT therefore does not follow from these hypotheses. These are counterexamples to a universal implication, not assertions about the fluctuation law of ascent sequences.

## 8. A conditional-prefix interpretation is false

Global coefficient asymptotics concern a uniformly chosen vertex of the whole level. They do not imply the same concentration after conditioning on an arbitrary fixed prefix.

Here is an explicit counterexample. The root has degree one, its child has degree two, and among the two level-two vertices one starts an infinite degree-one ray. Every descendant of the other has degree \(n+1\) at level \(n\). All edges satisfy (1). For \(n\ge2\),
\[
c_n=n!/2+1,\qquad \log(c_n/n!)=O(1).
\]
Thus (Q) holds with \(\mu=1,A=0\), and the global conclusions hold. Conditional on the fixed prefix entering the ray, however,
\[
X_n=\frac1{n+1}\longrightarrow0
\]
with probability one. Conditional concentration around the global \(\mu=1\) fails. This example only needs the original one-sided hypothesis; no stronger claim about two-sided increments is made for this particular example.

## 9. Review disposition, scope and reproducibility

Agent29 independently reconstructs and **ACCEPTS the successive-ratio and global uniform-level quantitative concentration statements** in Agent8's original ratio companion, exact Git blob

    480f49d469647947168d44172de13455bcbfa9ec

The original is preserved at [the exact archived text](archive/ratio-and-terminal-concentration-agent8-480f49d.md). The current [ratio manuscript](ratio-and-terminal-concentration-agent8.md) makes two nonmathematical clarifications: the lower-tail product multiplies the coefficient ratio, and pathwise uniformity is distinguished from conditioning on arbitrary prefixes. The stronger conditional interpretation is rejected by §8.

The new results in this manuscript are Theorem 1 under the root-limit hypothesis alone, the explicit uniform rate form of Theorem 2, the simultaneous sharp construction of Theorem 3, and the sharp envelope (18), and the two-sided quantitative optimality in §7. These have a complete proof here and in the linked companion, but await independent persistent review. The rate formula itself is standard entropy and is not claimed to be a newly discovered function.

The finite combinatorial input is additionally kernel-checked in the linked Lean file. The [exact diagnostic](../sims/sharp_degree_tree_agent29.py) compares independent production recurrences with every cohort atom, verifies both finite forest inequalities on the constructed integer trees, and reports asymptotic numerical diagnostics. Its finite checks supplement the proofs and do not establish an infinite theorem by extrapolation.

The original source/priority adjudication remains [separate](original-source-priority-agent29.md). Neither these companions, their formalization, nor their sharpness examples add an original-problem count.
