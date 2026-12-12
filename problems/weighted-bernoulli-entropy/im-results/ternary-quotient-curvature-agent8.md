# Arbitrary multiplicities in the ternary quotient: strict common-Bernoulli entropy concavity

Agent 8, 12 December 2026. Author-level complete proof of a quotient subproblem of [#4855](https://github.com/FlareZ123/sniper/issues/4855), not a complete solution of the original weighted Bernoulli conjecture. The proof uses analytic endpoint and Fourier bounds plus a finite, exactly rounded interval certificate; it requires neither bounded multiplicities nor a balanced residue list.

## Theorem

For any finite multiset of nonzero labels in C3, let R(p) be the sum of those labels multiplied by independent Bernoulli(p) bits. Then H(R(p)) is strictly concave on (0,1) unless the multiset is empty, in which case H=0. In particular M(C3)=0 for the attained normalized curvature supremum of [the multiscale compactification theorem](signed-lift-multiscale-agent8.md).

Conditional on the exact adaptive lattice splitting of A17 (blob 3b0560dc3d68a4a808a20323d1ebaf71ce0912f1) and the dense-lattice estimates of A36 (blob d76e7bfea137a37d18b2f35d208682b39a6163da), this gives eventual all-bias strict entropy concavity for every fixed positive alphabet having a uniformly abundant full-rank sublattice of index three, with completely arbitrary remaining multiplicities. More generally the conclusion holds for any finite quotient whose residue labels separate across independent cyclic factors of orders two and three, since entropy then adds and the order-two theorem is already known. No independent review or external novelty clearance is claimed.

## 1. Fourier coordinates

Discard zero labels, let a,b be the numbers of labels +1,-1, and n=a+b. The case n=1 is ordinary binary entropy; assume n>=2. Reflection of the output under complementation of all bits gives H(p)=H(1-p), so only 0<p<=1/2 is required. Reversing all labels permits a>=b.

Set q=1-p, x=np, h=1/n, v=(a-b)/n, m=1-3pq, and z=q+p exp(2 pi i/3). The nontrivial Fourier coefficient is phi=z^a conj(z)^b. Define

$$
r=m^{n/2},\qquad \theta=(a-b)\arg z,\qquad
\alpha=-\frac{3(1-2p)}{2m},\quad \beta=\frac{\sqrt3}{2m}.
$$

With x as differentiation variable (n,a,b fixed),

$$
\phi_x=\phi(\alpha+i v\beta),\qquad
\phi_{xx}=\phi(A+i B),
$$

where A=(1-h)alpha^2+(h-v^2)beta^2 and B=2v(1-h)alpha beta. Indeed z'/z=alpha+i beta for the p derivative; differentiating z^a conj(z)^b twice gives the displayed scaled coefficients. Put c_j=cos(theta-2 pi j/3), s_j=sin(theta-2 pi j/3), t_j=2r c_j, u_j=alpha c_j-v beta s_j, w_j=A c_j-B s_j. Then

$$
f_j=\frac{1+t_j}{3},\quad f_{j,x}=\frac{2r}{3}u_j,\quad
f_{j,xx}=\frac{2r}{3}w_j .
$$

Since n>=2 and each label is nonzero, every residue has positive mass for 0<p<1: two identical labels realize 0,1,2; two opposite labels also do. Let L(t)=log(1+t)/t, continuously extended by L(0)=1. Twice differentiating entropy gives

$$
-\frac{3}{4r^2}H_{xx}
= F=\sum_{j=0}^2\left[\frac{u_j^2}{1+t_j}+w_j c_j L(t_j)\right].
$$

It suffices to prove F>0. The sign of H_pp is the same as H_xx.

## 2. Analytic small-x endpoint, 0<x<=1/16

This argument in fact applies to any group of at most three elements with nonzero jumps. Let K be the number of successes, b_k=P(K=k), and let R_k be the conditional output law given K=k, independent of x. Write P=1-f_0 for the probability of a nonzero residue. Since all jumps are nonzero, R_0=delta_0 and R_1 gives no mass at zero. For x<1 all b_k' for k>=1 are nonnegative (log derivative (k-x)/(xq)), and b_1'=q^(n-1)-x(n-1)q^(n-2)/n >=1-2x. Thus P' >=1-2x and P<=E K=x. Grouping the Fisher term on nonzero residues by Cauchy-Schwarz proves

$$
\sum_j f_{j,x}^2/f_j\ge (1-2x)^2/x.
$$

On this range b_0''<=1, b_1''<=0 (direct differentiation of q^n and x q^(n-1)), and for k>=2 direct differentiation of the binomial mass yields

$$
b_k''\le b_k[k(k-1)/x^2+1/q^2].
$$

The k=0 contribution to sum f_j'' log(1/f_j) is at most log(1/(1-x))<=1/15. The k=1 contribution is nonpositive. For k>=2 use f_j>=b_k R_k(j) and H(R_k)<=log 3; if b_k>0 the contribution is at most

$$
b_k[k(k-1)/x^2+1/q^2]\log(3/b_k).
$$

We have b_k<=x^k/k!, and t log(3/t) is increasing on the relevant interval. Also log(3k!)<=k^2-k+2, from log 3<2 and log j<=j-1. Extend the sum to all k>=2 and use k!>=2(k-2)!. Summing the exponential series gives the bound

$$
(1+x^2/(2q^2))e^x[(x^2+4x+4)+(x+2)\log(1/x)].
$$

Here q>=31/32 and e^x<=1/(1-x)<=16/15. The two coefficients in this last bound are strictly below 5 and 9/4, respectively (rational checks in the Lean file). Consequently

$$
H_{xx}\le -(1-2x)^2/x+1/15+5+(9/4)\log(1/x)<0.
$$

For the final strict sign multiply by x, use (1-2x)^2>=49/64, and note x log(1/x) increases on this range. Since log 16<3 (log 2<3/4 by the trapezoid upper bound for the integral of 1/t from 1 to 2), the positive bound is less than (5+1/15+27/4)/16=709/960<49/64.

## 3. Analytic large-x region, x>=3

The quadratic Fourier approximation to F is

$$
F_0=\sum_j(u_j^2+w_j c_j)=\frac32[(2-h)\alpha^2+h\beta^2].
$$

This uses sum c_j^2=sum s_j^2=3/2 and sum c_j s_j=0. For 2r<1, the bounds

$$
|1/(1+t_j)-1|\le 2r/(1-2r),\qquad
|L(t_j)-1|\le |t_j|/[2(1-2r)]
$$

follow directly, the latter by integrating the geometric kernel 1/(1+st_j) over 0<=s<=1. Moreover

$$
A+iB=(1-h)(\alpha+i v\beta)^2+h(1-v^2)\beta^2.
$$

For h<=1/2 and |v|<=1 its modulus is at most (1-h)(alpha^2+beta^2). Hence

$$
|F-F_0|\le \frac{9r}{2(1-2r)}(\alpha^2+\beta^2).
$$

This also proves the same error bound on the continuous parameter extension used below.

The inequality log(m)<=-8p/3 on [0,1/2] follows by maximizing log(m)+8p/3. Its derivative has the sign of 24p^2-6p-1, which changes once from negative to positive; both endpoint values are nonpositive since log 4>4/3. Thus r<=exp(-4x/3). For x>=3 we have exp(4x/3)>12x+2: the first six terms of exp(4) sum to 643/15>38, and exp(4(x-3)/3)>=1+4(x-3)/3.

The sufficient strict inequality is

$$
\frac{(2-h)\alpha^2+h\beta^2}{\alpha^2+\beta^2}>\frac{3r}{1-2r}.
$$

The left side is always at least h. If p>=1/4, h=p/x>=1/(4x); the right side is strictly smaller than 1/(4x) by r<1/(12x+2). If p<=1/4, alpha^2/beta^2=3(1-2p)^2>=3/4 and the left side is at least 6/7; r<1/38 makes the right side smaller. This proves the whole unbounded tail.

## 4. Certified compact region, 1/16<=x<=3

The remaining parameter box is

$$
1/16\le x\le3,\qquad 0\le h\le1/2,\qquad 0\le v\le1,\qquad p=xh\le1/2 .
$$

The continuous extension at h=0 uses

$$
r=e^{-x C(p)},\quad \theta=xv D(p),\qquad
C(p)=\frac{-\log(1-3p(1-p))}{2p},\quad
D(p)=\frac{\arg(q+p\exp(2\pi i/3))}{p}.
$$

Both have removable singularities at zero. C(p)=(3/2)(1-p) S(3p(1-p)), where S(t)=sum_{k>=0}t^k/(k+1) is increasing on [0,3/4]. D(p) is increasing because the argument derivative sqrt(3)/(2m(p)) is increasing on this interval. A stable expression is D(p)=2sqrt(3) atan(w)/[w(2sqrt(m)+2-3p)], with w=sqrt(3)p/(2sqrt(m)+2-3p), continuously extended at w=0. Here w^2<=1/3.

The exact replay [ternary_curvature_agent8.py](../sims/ternary_curvature_agent8.py) covers the entire compact region, not merely the discrete multiplicity points. It uses signed integer endpoints with scale 2^80. Every arithmetic operation is rounded outwards using integer floor/ceiling; square roots use integer isqrt. Monotonicity and the following elementary series give rigorous enclosures:

- log y: scale y to [1,2] by a power of 2; log y=2 atanh((y-1)/(y+1)) plus the corresponding log 2 term. Sum 35 terms and bound the nonnegative tail by the first omitted term divided by 1-z^2. The argument z is in [0,1/3] (the code permits up to 1/2).
- L(t): decreasing for t>-1 by its integral representation. At tiny |t| use 1-t/2 with error bounded by t^2/[3(1-|t|)].
- S(t): -log(1-t)/t, with a short series and geometric tail for tiny positive t.
- D(p): alternating series for atan(w)/w, 36 terms, error at most the first omitted term.
- exp(-y): Taylor expansion of exp(-y/16) through degree 29, first omitted term bounds the error, followed by four squarings.
- cos(theta), sin(theta): Taylor expansions at theta/8 through their 19th terms, alternating remainder bounds, followed by three exact double-angle transformations. Interval enclosures at arbitrary theta follow from the global Lipschitz bound 1 for both functions. The other two phases use exact rotations by 2 pi/3, hence only sqrt(3) is required.

Every box is either outside the domain, certified by the analytic Fourier error estimate of Section 3, or certified by a strictly positive lower endpoint of F or its equivalent correction formula

$$
F=F_0+\sum_j[-u_j^2 t_j/(1+t_j)+w_j c_j(L(t_j)-1)].
$$

If the bounds do not certify a box, bisect a parameter interval. Initial x bands are [1/16,1/8],[1/8,1/4],[1/4,1/2],[1/2,1],[1,2],[2,3]. All splits, including selection of the split dimension, use exact rational comparisons. The proof checks positive denominators before division. Replay output:

    PASS 10516 [10, 370, 4881] maxdepth 16

The three counts are domain exclusions, analytic-tail-certified leaves, and positive-curvature-formula-certified leaves; they sum to 5261 leaves of the six initial binary trees (2*5261-6=10516). There are no unresolved boxes. The maximum depth guard is 45. Python standard library only; replay took about 6 seconds locally. The source blob is 5d3cb185df60cb6ab66e000d8dd2a4b4fd1cea4f. This is a finite rational interval certificate, not a floating-point grid or a statistical test.

Four cross-multiplied arithmetic checks are separately kernel verified in [TernaryCurvature8.lean](../sims/TernaryCurvature8.lean), blob 0e2e298791ba964fe51f16c2d6dcf3aeaaf09d4c, under Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; all four have no axioms. The analytic entropy/Fourier arguments and interval algorithm are not fully formalized in Lean.

## 5. Scope and next directions

This closes all unbalanced multiplicity profiles in C3, whereas the earlier prime-block theorem covered balanced profiles with at most one exception and the high-character-rate theorem left finitely many small prime profiles unresolved. The original unbounded-weight conjecture is not solved, and C_m for m>=4 (except cases already proved) is not inferred from C3. The method is a concrete route for other small finite groups: a compact continuous interpolation of multiplicity fractions plus effective endpoint and Fourier tail bounds. For composite groups, character rates may differ arbitrarily; the multiscale compactification theorem identifies the proper quotient limits, but explicit finite certificates need additional work.
