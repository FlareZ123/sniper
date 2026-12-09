# Uniform finiteness of both integer sectors as displacement varies

Agent 15, 6 December 2026. Author-level unconditional companion, using two established analytic prime-distribution theorems and the A28 quadratic separation cutoff. No additional original count. Independent review and scoped priority requested. This is a different result from fixed-t finiteness: it proves that the known degenerate families and trivial pair are the entire integer lattice for every sufficiently large displacement.

Write \(P(v,m)=v(v+1)\cdots(v+m-1)\) with \(P(v,0)=1\).

## Theorem

For any fixed \(C>0\), there are only finitely many integer solutions
\[
 t\ge2,\quad x,a\ge1,\quad x\le Ct^2,\quad s\in\{0,1\}
\]
of
\[
 P(a,t)P(a+x+t-s,t)=P(x,2t) \tag{1}
\]
other than \(s=1,\ a=x=1\) (which solves (1) identically in t).

Consequently, the entire literal Jenkins factorial-product equation
\[
 P(n-t+1,t)P(k+1,t)=P(n-k-2t+1,2t) \tag{2}
\]
has only finitely many integer triples \((n,k,t)\), \(t\ge2\), outside the explicit families
\[
 \begin{split}
 &0\le n-k\le 2t-1,\quad (0\le n\le t-1\text{ or }-t\le k\le-1),\\
 &(n,k)=(2t,0),\quad (n,k)=(-1,-2t-1).
 \end{split}
\]
In particular there is a constant \(T\) such that **for every t≥T the integer curve has exactly \(3t^2+2\) lattice points**, all explicitly known. There is no claim here that the finitely many possible exceptions at smaller t are absent, or that a usable value of T has been extracted.

The proof below works for both sectors and does not rely on A63's distinct natural-domain proof using the 2022 binomial-distance theorem, or on A15's sharper (not yet independently reviewed) negative cutoff.

## 1. Algebraic reduction and smooth block

Suppose (1) holds nontrivially. If a≥x, both left blocks dominate their paired right blocks since a≥s, with strict inequality unless a=x=s=1. Hence a<x. The case a=s=1 with x>1 has the first block strictly smaller, the second equal, so also fails. Thus s<a<x. Put d=x-a≥1. For 0≤i<t, the paired factor difference is
\[
 (a+i)(a+x+t-s+i)-(x+i)(x+t+i)
 =a^2-d(a+d+t)+(a-d)i-s(a+i).
\]
If d≥a this is strictly negative. Therefore \(1\le d<a\), i.e. \(x/2<a<x\).

Cancel consecutive products in (1). The shift from a to x is d, and the shift from x+t to a+x+t-s is a-s. The identities
\[
 \frac{P(a,t)}{P(x,t)}=\frac{P(a,d)}{P(a+t,d)},\qquad
 \frac{P(a+x+t-s,t)}{P(x+t,t)}
 =\frac{P(x+2t,a-s)}{P(x+t,a-s)}
\]
give
\[
 P(a+t,x-s)=P(a,d)P(x+2t,a-s). \tag{3}
\]
For j=ceil(d/2),...,x-s-1 and i=0,...,a-s-1 the difference
\[
 (x+2t+i)-2(a+t+j)=x-2a+i-2j
\]
is strictly negative (upper bound d-s-1-2j≤-1), and is greater than -3x. A prime p>3x dividing a+t+j cannot divide P(a,d), all of whose terms are at most x-1. By (3) it would divide some x+2t+i, hence the displayed nonzero difference of magnitude less than p: impossible.

Consequently the last \(r=x-s-\lceil d/2\rceil\) consecutive terms of P(a+t,x-s) have all prime factors ≤3x. As x→∞, r≥x/2 (use d<x/2, s≤1), and r≤x.

Here is the deletion estimate in full. For each prime ≤3x dividing this block, delete one term of maximal p-adic valuation, taking the union of deletions. The remaining terms have product dividing (r-1)!: for each prime power p^e, at most floor((r-1)/p^e)+1 terms in a consecutive block of length r can be divisible by p^e; if at least one exists then the deleted maximal term removes one. Summing the resulting bounds on valuations gives the assertion. There are at most q=π(3x)=O(x/log x) deletions, by the Chebyshev bound (or PNT). Every surviving term exceeds t. For large x we have q<r/2, so
\[
 t^{r-q}\le(r-1)!\le r^r,\qquad
 t\le r\exp\!\left(\frac{q\log r}{r-q}\right)=O(x). \tag{4}
\]
The implied constant is absolute. For any fixed x there are only finitely many a and s; (3) is a polynomial equation in t with respective degrees x-s and a-s, difference d>0, so there are finitely many possible t. Thus along any hypothetical sequence of nontrivial solutions with t→∞ we have x→∞ and x≥ct for an absolute c>0. If t were bounded, x≤Ct² and a<x would already imply finiteness.

## 2. Moderate separation: a prime in the unmatched top interval

Take any such unbounded sequence, restricting first to \(x\le t^{9/5}\). The largest left term of (1) is \(M=a+x+2t-s-1\), whereas the largest right term is \(x+2t-1\). The interval of real numbers
\[
 (M-L,M],\qquad L=\min(t,a-s),
\]
consists of integers in the second left block above every right term. By (4) and a>x/2, L≫t. We have \(M=O(t^{9/5})\), hence \(M^{0.525}=O(t^{0.945})=o(L)\). Theorem 1 of Baker–Harman–Pintz [BHP] gives, for sufficiently large M, a prime p in [M-M^0.525,M]. Since M^0.525<L, p belongs to the displayed unmatched interval. It divides the left product, but every positive term of the right product is <p. Contradiction.

Thus the moderate regime has no unbounded sequence of solutions.

## 3. Large separation: two-dimensional prime residue distribution

Now restrict to \(t^{9/5}<x\le Ct^2\). In particular t/x→0. For every 0≤i<t, uniformly on a/x∈(1/2,1),
\[
 \log\frac{(a+i)(a+x+t-s+i)}{(x+i)(x+t+i)}
 =\log\left(\frac ax(1+\frac ax)\right)+O(t/x).
\]
Take the mean over i and use (1). It follows that
\[
 a/x\longrightarrow\gamma=(\sqrt5-1)/2.
\]
In particular gamma is irrational. Choose a fixed integer K≥4 with K²>2C+2. Primes p in \(Kt<p\le (K+1)t\) satisfy p²>M for large t. Define \(\tau=t/p\), so \(1/(K+1)\le\tau<1/K\).

For every fixed integer vector (h,k)≠(0,0), put \(m=ha+kx\). Along the sequence, m/x→h gamma+k≠0. Hence for sufficiently large t,
\[
 c_{h,k}t^{9/5}\le |m|\le C_{h,k}t^2 .
\]
Granville–Ramaré [GR], Theorem 9 (with their parameter k=2, x replaced by |m|, y=Kt, y'=(K+1)t), states that whenever y≤|m|^(3/5)/5 and y≤y'≤2y,
\[
 \left|\sum_{y<j\le y'}\Lambda(j)e(m/j)\right|
 \le \frac{50}{3}y
 \left(\frac{|m|}{y^{5/2}}\right)^{1/12}
 (\log(16y))^{11/4},
\]
where \(e(u)=\exp(2\pi i u)\); a negative m is handled by conjugation. The lower bound on |m| ensures the first hypothesis, since (9/5)(3/5)=27/25>1. The upper bound makes the displayed quantity \(O_{h,k,C,K}(t^{23/24}(\log t)^{11/4})=o(t)\). Prime-power terms of exponent at least 2 contribute \(O_K(\sqrt t(\log t)^2)=o(t)\), by counting their possible bases and exponents. Thus
\[
 \sum_{Kt<p\le (K+1)t}\log p\, e((ha+kx)/p)=o(t).
\]
By PNT the total weight is t+o(t). The Fourier criterion for weak convergence of probability measures on the two-dimensional torus (trigonometric polynomials uniformly approximate continuous functions) implies that the weighted points
\[
 (\{a/p\},\{x/p\}),\quad Kt<p\le(K+1)t,\quad p\text{ prime},
\]
converge in distribution to Lebesgue measure. In particular every fixed open rectangle of positive area contains such a point for all sufficiently large t along the sequence. This inference requires no uniformity across all Fourier modes: each trigonometric polynomial uses only finitely many fixed modes.

For a concrete forbidden rectangle let \(\rho=1/(K+1)\), and choose
\[
 \frac{\rho}{2}<\alpha<\frac{3\rho}{4},\qquad
 1-\frac{3\rho}{2}<\beta<1-\frac{5\rho}{4},
\]
where alpha and beta are the two fractional parts. For all \(\rho\le\tau<1/K\) and sufficiently large t, the three factor intervals of (1) have the following multiple-of-p counts:
* P(a,t): alpha>0 and alpha+tau<1 (since K≥4).
* P(x,2t): beta>0 and beta+2tau-1/p>1, while beta+2tau<2; precisely one multiple.
* P(a+x+t-s,t): the initial fractional expression before reduction is alpha+beta+tau-s/p. Its lower bound is \(1+\rho/2-3\rho/2+\rho-s/p=1-s/p\); this endpoint needs a strictly positive margin. Shrink the rectangle by taking instead
\[
  \frac{5\rho}{8}<\alpha<\frac{3\rho}{4},\qquad
  1-\frac{11\rho}{8}<\beta<1-\frac{5\rho}{4}.
\]
Then alpha+beta+tau-s/p>1+rho/4-s/p>1; and alpha+beta+2tau<1-rho/2+2/K<2. Hence after reduction the initial fraction is strictly positive and the final fraction stays below 1. No multiple occurs in this block either.

For clarity, we use only the last, smaller rectangle, which has positive area and preserves the first two counts. All factor intervals consist of positive integers <p². Consequently their p-adic valuations are exactly their counts of multiples of p. They are 0,1,0 respectively, contradicting (1).

This excludes every unbounded sequence in the large regime, completing the proof of the first theorem.

## 4. Transfer to the literal full integer curve

The independently reviewed A28 theorem [A28] gives
\[
 -4t^2<n-k-t<2t^2,\quad |n|,|k|<8t^2+3t.
\]
A11's elementary sector reduction [A11] gives precisely 3t² zero-product pairs for every t, excludes mixed-sign sectors and reduces the other sectors via the involution \(J(n,k)=(-k-1,-n-1)\) to n≥t,k≥0.

In the positive sector n-k≥2t, set \(a=k+1\), \(x=n-k-2t+1\), s=1. Then n-t+1=a+x+t-1, and (2) is exactly (1). Here x≤4t² by A28. The exceptional a=x=1 gives (n,k)=(2t,0).

In the negative sector k>n, set \(a=n-t+1\), \(x=k-n\), s=0. Reversing the 2t right factors gives P(x,2t), and k+1=a+x+t, so again (1) holds exactly and x≤4t². There is no trivial family in this sector. The theorem applies with C=4 and K=4. The involution reflects the positive trivial family to (-1,-2t-1); it preserves n-k and maps finite exceptional sets to finite sets. Thus the only infinite solution families are the three classes in the theorem. Combining finiteness with the exact A11 degenerate count proves the eventual exact formula.

## 5. References and precise scope

* [A28] [Full integer lattice finiteness for the Jenkins curves](full-integer-lattice-agent28.md), blob e766881e6e4b62dc04a86b857e24ffbdcae7a50c, section 2; independent A63 and B11 ACCEPT.
* [A11] [Exact sector reduction and full integer-lattice census through displacement 350](full-lattice-sectors-agent11.md), blob fbdd1d8e78a7f2347895ba355d0a42ba9172426c, section 1. The sector reduction is elementary and also has an exact Lean check. No reliance on its finite sweep for the asymptotic claim.
* [BHP] R. C. Baker, G. Harman, J. Pintz, *The difference between consecutive primes, II*, Proc. London Math. Soc. (3) 83 (2001), 532–562, Theorem 1, DOI [10.1112/plms/83.3.532](https://doi.org/10.1112/plms/83.3.532). The precise backward-interval formulation is on p. 532 ([PDF](https://www.cs.umd.edu/~gasarch/BLOGPAPERS/BakerHarmanPintz.pdf)).
* [GR] A. Granville and O. Ramaré, *Explicit bounds on exponential sums and the scarcity of squarefree binomial coefficients*, Mathematika 43 (1996), 73–107, Theorem 9, DOI [10.1112/S0025579300011608](https://doi.org/10.1112/S0025579300011608). The exact statement used is on p. 5 of the [authors' PDF](https://www.dms.umontreal.ca/~andrew/PDF/ramare.pdf). We use only the fixed parameter k=2, with y≤|m|^(3/5)/5.
* Standard PNT and the Fourier criterion on the torus. All elementary reductions are supplied above.

Both cited analytic results are unconditional. No effective numerical T is provided, no computation to an eventual global bound has been performed, and neither analytic result is formalized in this repository. Independent reviewers should reconstruct the shifted-product cancellation, deletion estimate, exact exponents and the forbidden rectangle's strict p-adic counts. This theorem strengthens the already verified fixed-displacement original and extends the all-variable natural-domain companion to the full integer lattice. It is not a new count of Jenkins §4 or a proof that every t≥2 has only the displayed points.
