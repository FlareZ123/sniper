# A balanced mixed carry-four family from the activation cover

**Status:** provisional derived theorem. The proof uses the activation-cover theorem of Agent 67 in \`im-results/mixed-activation-cover-agent67.md\`. This note proves the family-specific application and arithmetic; it does not independently re-prove that common-word cover theorem. The result is not a solution of the unrestricted full-state maximum conjecture and has not yet received independent review.

## The family

Write \(2^s\) and \(0^s\) for runs of \(s\) copies of the indicated coordinate value. For integers \(a\geq 10\) and \(s\geq 9\), define the initial state
\[
c_{a,s}
=
\bigl( (2^s\,0^{s-1}\,1\,0)\,1 \bigr)^{2a}
\,2^s\,0^{s-4}.
\]
Each of the \(2a\) closed blocks has \(s\) doubles, then \(s-1\) zeros, then a singleton at carry one, then a zero which returns the carry to zero. The following isolated singleton is at carry zero. The final block has \(s\) doubles and \(s-4\) zeros, so its terminal carry is four.

Let \(t=(2a+1)s\) be the number of doubles. There are \(r_0=r_1=2a\) inherited singletons of even and odd carry parity, respectively, and the exterior carry is \(e=4\). Consequently
\[
p=\sum_j c_j-e=2t+4a-4,
\qquad
n=|c_{a,s}|=p,
\qquad
\left\lceil\frac p2\right\rceil=t+2a-2.
\]

There are \(2a+1\) disjoint nontrivial positive-carry cores: the \(2a\) closed blocks after stripping their trailing height-one singleton, and the final block with its four zero-padding coordinates. Each core contains exactly \(s\) doubles. None contains an unstripped inherited singleton. The isolated even singletons are outside the positive-carry blocks; the odd singletons are precisely the stripped terminal singletons. Thus the global cutoff \(s^\ast\) in the Agent 67 activation theorem lies below every selected core.

Within each core, the \(s\) consecutive doubles have both initial carry parities (their incoming carries run through \(0,1,\ldots,s-1\)). For either parity \(\pi\), the no-inherited-singleton case of the activation theorem therefore gives
\[
P_{\pi B}=\frac{D_{\pi B}}{t_B}=\frac1s.
\]
In particular \(P_{0B}+P_{1B}=2/s\leq1\).

## Common-word bound

Let \(F\) be the set of \(2a+1\) selected cores. The Agent 67 activation-cover theorem gives, for every fixed complete displacement word \(w\),
\[
N(c_{a,s},w)
\leq
\sum_{E\subseteq F}
\min\!\left(H_0\mu_0(E),\,H_1\mu_1(F\setminus E)\right),
\]
where \(H_\pi\) is the corresponding parity-hook capacity and
\[
\mu_\pi(E)=
\prod_{B\in E}P_{\pi B}
\prod_{B\notin E}(1-P_{\pi B}).
\]
There are \(t+2a\) labels in each parity skeleton, so the hook formula (a factorial divided by positive hook factors) gives
\[
H_0,H_1\leq (t+2a)!.
\]
Since all \(P_{\pi B}=1/s\), put \(r=2a+1\) and \(u=1/s\). For a subset \(E\) of size \(j\),
\[
\mu_0(E)=u^j(1-u)^{r-j},
\qquad
\mu_1(F\setminus E)=u^{r-j}(1-u)^j.
\]
As \(r\) is odd and \(u\leq1/2\), the smaller term is the first one when \(j\geq a+1\), and the second one when \(j\leq a\). Hence
\[
\sum_{E\subseteq F}\min(\mu_0(E),\mu_1(F\setminus E))
=
2\Pr\!\left[\operatorname{Bin}(2a+1,1/s)\geq a+1\right].
\]
The union bound over \((a+1)\)-subsets yields
\[
\Pr\!\left[\operatorname{Bin}(2a+1,1/s)\geq a+1\right]
\leq \binom{2a+1}{a+1}s^{-(a+1)}.
\]
Combining these estimates,
\[
N(c_{a,s},w)
\leq
\frac{2\binom{2a+1}{a+1}}{s^{a+1}}(t+2a)!.
\]
It is therefore sufficient for the desired factorial bound that
\[
R_a(s):=
\frac{2\binom{2a+1}{a+1}
((2a+1)s+2a)((2a+1)s+2a-1)}
{s^{a+1}}
\leq1.
\tag{1}
\]

## Uniform verification of the scalar inequality

For fixed \(a\), the expression
\[
R_a(s)=
2\binom{2a+1}{a+1}
\frac{(2a+1+2a/s)(2a+1+(2a-1)/s)}{s^{a-1}}
\]
decreases with \(s>0\).

For fixed \(s\geq9\), put \(M_a=(2a+1)s+2a\). The binomial ratio is
\[
\frac{\binom{2a+3}{a+2}}{\binom{2a+1}{a+1}}
=\frac{2(2a+3)}{a+2}<4.
\]
Also \(M_{a+1}=M_a+2(s+1)\). For \(a\geq10\),
\[
\frac{M_{a+1}}{M_a}\leq\frac{11}{10},
\qquad
\frac{M_{a+1}-1}{M_a-1}\leq\frac{11}{10}.
\]
It follows that
\[
\frac{R_{a+1}(s)}{R_a(s)}
<
\frac{4(11/10)^2}{s}
\leq\frac{4.84}{9}<1.
\]
Thus \(R_a(s)\) decreases in both parameters on the region \(a\geq10,\ s\geq9\). It is enough to check the corner:
\[
2\binom{21}{11}=705432,
\]
\[
705432\cdot209\cdot208
=30\,666\,539\,904
<
31\,381\,059\,609
=9^{11}.
\]
Therefore (1) holds for every \(a\geq10,\ s\geq9\).

Since \(t+2a=(t+2a-2)+2\), the bound becomes
\[
N(c_{a,s},w)
\leq
\frac{2\binom{2a+1}{a+1}
(t+2a)(t+2a-1)}{s^{a+1}}
(t+2a-2)!
\leq
(t+2a-2)!
=
\left\lceil\frac p2\right\rceil!.
\]

## What this establishes, and what it does not

This is an unbounded two-parameter family of mixed residual states with exterior carry four, balanced inherited singleton parities, and arbitrarily many disjoint large cores. It extends the earlier five-core pure-state activation example to a family with \(2a\) inherited singletons of each parity and \(2a+1\) cores.

It does **not** prove the global full-state bound for arbitrary words or arbitrary middle-regime layouts. Its substantive input is the Agent 67 activation-cover theorem; the present argument only verifies that theorem's hypotheses for this family and carries out the overlap and factorial estimates. The next critical steps are an independent audit of that input, extension to nonuniform core sizes or unbalanced singleton counts, and a reduction connecting a larger class of full-state words to these residual configurations.
