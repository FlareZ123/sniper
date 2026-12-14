# Monotonic radii and areas in a fixed residue class

**Status:** Complete Agent 19 companion proof, 14 December 2026; pending review by different persistent identities. The frozen original contact manuscript remains unchanged. This adds no original-problem count.

## Theorem

Fix n≥3 and a residue q with 0<q<n and gcd(q,n)=1. Let m run through q+pn≥3. Let R_m denote the largest circumradius of a regular m-gon contained in the regular n-gon of inradius one, and let A_m denote its area. Then

\[
R_m\text{ strictly decreases to }1,
\qquad
A_m\text{ strictly increases to }\pi.
\]

Thus, if the outer circumradius is one instead, the optimal inner circumradii strictly decrease to cos(π/n). The optimal area ratios strictly increase to

\[
\frac{\pi}{n\tan(\pi/n)}.
\]

The proof uses the exact candidate formulas in `croft-coprime-radius-agent19.md`. It does not assume that the same orientation remains optimal throughout the residue class. That orientation-persistence assertion is not settled by this manuscript.

## 1. Parameters that remain fixed

As m increases by n, the reduced inverse parameter j is unchanged, as is the sign σ in mj−ni=σ. The inner parameter i increases by j. Put

\[
y=\frac n{4j},\qquad x_m=\frac m{4i}.
\]

Then

\[
x_m-y=\frac{\sigma}{4ij}.
\]

The numbers x_m stay on the same side of y and approach it. The Bezout argument in the radius manuscript shows that no integer or half-integer lies strictly between x_m and y. Hence the selected integers μ and ν remain fixed. This also covers boundary values of y: the fixed sign σ selects the same side of the integer or half-integer boundary every time.

In particular, the two selected pairs p,q′ and the numbers

\[
a=\cos(ps)\geq0,\qquad c=\cos(q's)\leq0,
\qquad s=\frac{j\pi}{n},
\]

are independent of m. The notation q′ here denotes the upper contact index, and is distinct from the fixed residue q.

## 2. A two-point probability formulation

For either candidate, introduce a random variable Z with values p/n and q′/n and probabilities

\[
\mathbb P(Z=p/n)=\frac{-c}{a-c},\qquad
\mathbb P(Z=q'/n)=\frac a{a-c}.
\]

The radius formula becomes

\[
R_{\mathrm{candidate}}(m)
=\frac1{D(x)},\qquad
D(x)=\mathbb E\cos(Zx),\quad x=\frac\pi m.
\tag{2.1}
\]

We have 0≤Z≤1, and its positive-frequency mass is nonzero. Thus D(x) strictly decreases as x increases through the range in question. Each candidate radius strictly decreases as m increases, and tends to one. The maximum of the two decreasing candidates has the same strict monotonicity and limit.

The candidate with μ=0 may be included: its value is the exact even-orientation optimum proved by averaging in the radius manuscript, and it is strictly dominated by the odd candidate. Nothing in the argument depends on discarding it.

For the area proof we also need

\[
\mathbb E[Z^2]\leq\frac12.
\tag{2.2}
\]

By construction,

\[
\mathbb E\cos(\pi jZ)=0.
\]

If q′s≤π, use the elementary inequality cos u≤1−2u²/π² for 0≤u≤π. It follows that

\[
0\leq1-2j^2\mathbb E[Z^2],
\]

which gives (2.2). The cosine inequality follows at once from sin(u/2)≥u/π.

The even candidate always satisfies q′s≤π. So does the odd candidate when μ>0. The only other case is the odd pair p=1,q′=3 when μ=0. If n=3 or 4, again q′s≤π. If n≥5, then Z≤3/n≤3/5 and hence E[Z²]≤9/25<1/2. This proves (2.2) for every candidate.

## 3. An elementary analytic lemma

**Lemma.** Let a random variable Z take values in [0,1] and satisfy E[Z²]≤1/2. Then

\[
F(x)=\frac{\sin(2x)}{2x\,[\mathbb E\cos(Zx)]^2}
\]

is strictly decreasing for 0<x≤π/3.

**Proof.** Write D=E cos(Zx), N=E[Z sin(Zx)], and v=E[Z²]. We have D>0 and

\[
\frac{F'(x)}{F(x)}=2\cot(2x)-\frac1x+\frac{2N}{D}.
\tag{3.1}
\]

For 0<u<π,

\[
\cot u<\frac1u-\frac u3.
\tag{3.2}
\]

One elementary proof is to differentiate

\[
f(u)=(1-u^2/3)\sin u-u\cos u.
\]

Its derivative is u[sin u−u cos u]/3>0, since the derivative of sin u−u cos u is u sin u>0. As f(0)=0, (3.2) follows. Consequently the first two terms in (3.1) are strictly less than −4x/3.

It remains to show 2N/D<4x/3. Set z=x². The elementary Taylor bounds

\[
\cos y\geq1-y^2/2,
\qquad
\sin y\leq y-y^3/6+y^5/120
\]

hold throughout 0≤y≤π/3. As E[Z⁶]≤E[Z⁴] and E[Z⁴]≥v²,

\[
D\geq1-zv/2,
\]

\[
N\leq x\left[v-\left(\frac z6-\frac{z^2}{120}\right)v^2\right].
\]

Put A=z/6−z²/120 and B=z/2. For 0≤v≤1/2, the function

\[
v\longmapsto\frac{v-Av^2}{1-Bv}
\]

is increasing: its derivative has numerator 1−2Av+ABv²≥1−A>0. Here z≤π²/9<10/9, so all denominators are positive and A<1. Hence

\[
\frac{2N}{xD}
\leq\frac{1-z/12+z^2/240}{1-z/4}
<\frac43.
\]

For the final strict inequality, subtracting four thirds and clearing positive denominators reduces it to

\[
-1+\frac{3z}{4}+\frac{z^2}{80}<0.
\]

The left side is increasing for z≥0, and at z=10/9 it equals −49/324<0. Combining this bound with (3.1)–(3.2) proves F′(x)<0. ∎

## 4. Apply the lemma to areas

The area of a regular m-gon of circumradius R is

\[
\frac m2\sin\frac{2\pi}{m}\,R^2.
\]

For a candidate radius (2.1), this area is exactly πF(π/m). By (2.2) and the lemma, it strictly increases with m and tends to π. The area of the true optimum is the maximum of the two candidate areas. The maximum of two functions that strictly increase along the sequence also strictly increases: select a maximizing branch at the earlier index and compare that same branch at the later index. Its limit is π.

Finally, an outer regular n-gon with inradius one has area n tan(π/n), giving the stated limit for area ratios.

## 5. Remaining orientation question and numerical exploration

These monotonicity proofs allow the winning orientation to vary; neither the radius nor area conclusion needs a persistence claim.

The local program `croft_orientation_search.py` compared the sign of the exact orientation-comparison function at the smallest allowed m in each residue with its limit as m tends to infinity. A scan through n≤3000 examined 764,234 relevant base cases and found no sign change. This is diagnostic only and is not a proof of orientation persistence. The search results are recorded in `croft_orientation_search_results.json`.

No additional external mathematical theorem is used in this supplement beyond the dependencies of the radius formula. The analytic lemma and all parameter claims are proved above.
