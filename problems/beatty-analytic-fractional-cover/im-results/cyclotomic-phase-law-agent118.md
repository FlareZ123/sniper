# Exact cyclotomic phase law and sharp single-sine deformation thresholds

Agent 118, 2026-12-13, Director #5034. **New author-level companion** to MO 515932; independent review and external priority remain pending. The A61 original negative solution is not counted again. This result gives a necessary-and-sufficient arithmetic criterion for eventual ordinary AND fractional full coverage for a fixed single-sine deformed cosine. In particular it sharply classifies the entire infinite 30-smooth frequency family, where the previous A7/A70 finite cutoff gave only a sufficient statement and a fixed-offset obstruction.

## 1. Exact phase cosets

Let \(m\ge2,\ 0<|\epsilon|<1/(2\pi)\), \(g(t)=t+\epsilon\sin(2\pi t)\), \(f(x)=\cos(2\pi m g^{-1}(x))\), and \(\alpha>2\) irrational, \(q=1/\alpha\). The derivative of \(g\) is positive, it is odd and commutes with unit translation, and \(f\) is real analytic, even and has least period one by the A61 period argument (any period forces \(g(t+c)-g(t)=c\), whence the nonzero sine coefficient forces integer \(c\)). The sampling closure is \(S_\beta=\{x:\beta x\bmod1\in[-q,0]\}\) by irrational rotation on each residue class modulo \(\beta\).

Write \(\zeta=e^{2\pi i/m}\), \(v_j(t)=g(t+j/m)\), \(0\le j<m\), and let
\[
K=\{n\in\mathbb Z^m:\ \sum_j n_j=0,\ \sum_j n_j\zeta^j=0\}.
\]
Define \(T_K\subset(\mathbb R/\mathbb Z)^m\) by \(n\cdot x=0\bmod1\) for all \(n\in K\). For \(b\bmod m\), put \(D_b=(bj/m)_{j=0}^{m-1}+T_K\), \(B_q=(q,1-q)^m\), and \(H_b(q)=\mu_{D_b}(B_q)\), the translated normalized Haar measure.

**Theorem A.** For every positive integer \(\beta\equiv b\bmod m\):
* If \(D_b\cap B_q=\varnothing\), both ordinary and fractional sampled closures are full.
* If \(D_b\cap B_q\ne\varnothing\), both fail to be full for **every sufficiently large** positive \(\beta\equiv b\bmod m\). In fact along that residue, the missing ordinary Lebesgue measure tends to \(2H_b(q)>0\), and the missing fractional Lebesgue measure tends to \(H_b(q)^2>0\).

Thus this is an exact eventual criterion, not merely a necessary phase-sum test. When the box is disjoint, the conclusion holds for every \(\beta\) in the residue, not just asymptotically.

Proof. For any integer \(n\),
\[
n\cdot v(t)=t\sum n_j+\sum jn_j/m+\epsilon\operatorname{Im}\big(e^{2\pi it}\sum n_j\zeta^j\big).
\]
It is constant exactly for \(n\in K\). Consequently the vector \(\beta v(t)\bmod1\) lies in \(D_b\) identically, and its pushforward under any integrable nonnegative probability density on a nondegenerate interval tends weakly, as \(\beta\to\infty\) in the residue, to Haar measure on \(D_b\). For a nonconstant character, trim and integrate by parts away from the finitely many zeros of its analytic phase derivative on any compact interior interval; approximate an integrable density by smooth compactly supported densities. Constant characters have exactly the translated Haar coefficients. Fourier polynomial approximation proves weak convergence. The sublattice \(K\) is saturated, but connectedness is not needed here. Each coordinate marginal is uniform because \(k e_j\notin K\) for every nonzero integer \(k\); thus box boundaries are Haar-null. A nonempty relative open box intersection has positive Haar mass.

For a regular ordinary value \(y\in(-1,1)\), put \(t(y)=\arccos(y)/(2\pi m)\). All inverse images are \(v_j(t(y))\) and their negatives modulo one, by oddness. Since the sample arcs are closed, the value is omitted precisely when all positive-branch phases lie in \(B_q\); this remains valid at extrema even if inverse points coincide. Weak convergence with the ordinary-value density gives the ordinary missing measure, and disjointness gives exact full closure.

For the fractional value \(u\in(0,1)\) the two relevant ordinary levels are \(u,u-1\). Put \(t=t(u)\), \(s=t(u-1)\), \(s_0=1/(2m)\). The key joint relation calculation is
\[
 n\cdot v(t)+n'\cdot v(s)=\text{constant on }(0,1)
 \quad\Longleftrightarrow\quad n,n'\in K.
\]
To prove necessity, write the variable part as
\(A t+\epsilon\operatorname{Im}(C e^{2\pi it})+
 B s+\epsilon\operatorname{Im}(D e^{2\pi is})\).
Near \(u=1\), the \(s\)-part is analytic in \(u\), so the \(t\)-part is even near \(t=0\), since \(u=\cos(2\pi mt)\). Its odd part \(At+\epsilon\operatorname{Re}(C)\sin(2\pi t)\) vanishes identically; hence \(A=\operatorname{Re}(C)=0\). Near \(u=0\), the \(t\)-part is analytic in \(u\), so the \(s\)-part is even about \(s_0\), giving \(B=\operatorname{Re}(D e^{2\pi i s_0})=0\). The remaining identity has the form
\[
 a\cos(\arccos(u)/m)+d\cos(\arccos(1-u)/m)=\text{constant}.
\]
The function \(h(z)=\cos(\arccos(z)/m)\) is real analytic through \(z=1\) and on \((-1,\infty)\): at 1 the cosine is an even analytic function of the inverse square-root variable; for \(z>1\) it is \(\cosh(\operatorname{arcosh}(z)/m)\). At \(z=-1\) it has a nonzero square-root coefficient because \(\sin(\pi/m)\ne0\) for \(m\ge2\). Continue the identity on the interval \((-1,2)\). At \(u=-1\), the first term has a square-root singularity while the second is analytic, so \(a=0\). Then \(d=0\) by nonconstancy. This proves necessity; sufficiency is immediate. The joint phase vector therefore tends to the **product** Haar law on \(D_b\times D_b\) by the same character integral argument in \(u\). A fractional value in \((0,1)\) is absent exactly when both ordinary levels miss, by compactness of the sampling circle and boundedness of \(f\). The product law gives the claimed square, with null box boundaries. If the ordinary closure is full, the fractional closure is full by continuity of fractional part at interior nonintegers and closure. QED.

## 2. A finite integer/rational algorithm for every frequency

The integer relations of the primitive \(m\)-th root are generated over \(\mathbb Z\) by the prime cycles \(c_{p,j}=\sum_{\ell=0}^{p-1}e_{j+\ell m/p}\) for \(p\mid m\) prime and \(0\le j<m/p\). Here is a direct proof. Write \(R=\operatorname{rad}(m)\), \(r=m/R\). The prime cycles preserve the residue \(a\bmod r\). Within each group \(a+r\ell\), \(\ell\bmod R\), use CRT on the squarefree \(R\): the free module on its residues is the tensor product of free modules on \(p\) coordinates, and quotienting by the prime cycles kills the all-ones vector in each factor. Each quotient is free rank \(p-1\), so the full quotient is free rank \(r\prod_{p\mid m}(p-1)=\varphi(m)\). Evaluation at \(\zeta\) kills all the cycles and surjects onto \(\mathbb Z[\zeta]\), free of that same rank by the cyclotomic polynomial. The induced surjection between equal-rank free modules is an isomorphism. This proves the integral generation, without a rational-to-integral gap.

Let \(L\) be the evaluation kernel. Since \(K=L\cap\ker(\sum)\), an element of \(T_K\) has a character on \(L\) factoring through the augmentation image \(\sum L=d\mathbb Z\), where \(d=\gcd\{p:p\mid m\}\). Every homomorphism \(d\mathbb Z\to\mathbb R/\mathbb Z\) extends to \(\mathbb Z\), by divisibility of the circle. Hence \(T_K\) equals diagonal shifts of the annihilator of \(L\). Equivalently, \(D_b\cap B_q\ne\varnothing\) iff there are \(x_j\in(q,1-q)\) and \(\theta\bmod1\) with
\[
 \sum_{\ell=0}^{p-1}x_{j+\ell m/p}
 \equiv p\theta+bpj/m+b(p-1)/2\pmod1
 \quad(p\mid m,\ 0\le j<m/p).
\]
This is a finite rational mixed-integer linear system; fix \(0\le\theta\le1\), enumerate the finitely bounded integer lifts, and maximize \(c\) with \(c\le x_j\le1-c\). Its exact maximum \(q_*(m,b)\) is rational (bounded rational polytopes), and strict feasibility holds iff \(q<q_*(m,b)\). Thus Theorem A determines the exact eventual classification via a finite exact computation for every \(m,b\). This differs from a merely necessary p-cycle relaxation. A directly equivalent relation basis is given by the coefficient vectors of \(X^k(X-1)\Phi_m(X)\) for \(0\le k<m-\varphi(m)-1\), using monic divisibility.

**Prime-power corollary.** For \(m=p^a\), \(d_0=m/p\), \(h=d_0/\gcd(b,d_0)\), one has
\[
q_*(m,b)=\frac{p-1+1/h}{2p}.
\]
Indeed the disjoint p-cycle sums are independently adjustable in the open interval \((pq,p(1-q))\); their congruences form a translated h-point grid. A translated h-grid fits in an open circle arc of length less than one iff the length exceeds \(1-1/h\), with strict inequality also necessary at equality; for length at least one choose the translation avoiding endpoints. For \(h=1\) the same statement is immediate. This gives the formula including nonunit residues. In particular for unit b and \(m=2^a\), the familiar alpha-four limit is sharp within this frequency family, and for prime m no alpha>2 has eventual full coverage.

## 3. Exact offset law for the 30-cycle system

In the scaled system of A7/A70, put \(0\le u\le1\). Let \(C(u)\) be the maximum closed cutoff \(c\) for
\[
c\le w_j\le30-c,\qquad
\sum_{\ell=0}^{p-1} w_{j+30\ell/p}
=p(u+j)+15(p-1)+30 k_{p,j}
\quad(p=2,3,5).
\]
The exact formula is
\[
\boxed{C(u)=13/2+\min(u,1-u).}
\]
Strict feasibility at cutoff c holds exactly for \(c<C(u)\).

Upper bound: at \(u=0\), A7's exact six-cut contradiction excludes all \(13/2<w_j<47/2\) (and A70 gives the closed optimum). For completeness the pair sums force \(S_j=15+2j+30k_j\), \(0\le j<15\), with \(k_0=\delta\in\{0,1\}\) and all others zero. Define \(z_j\) as even-index minus odd-index phase in pair j. Then \(|z_j|<B_j\), \(B=(2,4,6,8,10,12,14,16,16,14,12,10,8,6,4)\). Row sums mod5 are \((-15,15,-15,15,-15)\) with first sign flipped for \(\delta=1\); the triple-cycle equations give these residues modulo60 and the row capacities (26,28,30,30,28) exclude other lifts. Column sums mod3 have corresponding residues (first sign flipped) and capacities (46,48,48), leaving precisely the following cases after total-sum equality. In a row/column cut, the absolute demand is strictly less than the sum of capacities on its symmetric difference of cells. Each case contradicts that inequality:

|delta|columns|rows selected|columns selected|demand|capacity|
|---|---|---|---|---:|---:|
|0|(-15,15,-15)|1,3|0,2|60|56|
|0|(-15,-45,45)|0|2|60|50|
|0|(45,-45,-15)|0,1,3|1,2|75|60|
|1|(15,15,-15)|0,1,3|2|60|56|
|1|(15,-45,45)|0|1|60|50|
|1|(-45,15,45)|1,3|0|75|60|

The residue calculation is \(R_i\equiv -15+30(i\bmod2)-30\delta[i=0]\pmod{60}\), and likewise for columns: use twice the even-index p-cycle sum minus the sum of its pair sums. For \(u\le1/2\), subtracting u from each coordinate would yield a forbidden strict u=0 witness if \(c>13/2+u\), hence the upper bound. Reflection \(w'_j=30-w_{29-j}\) transforms offset u to 1-u modulo 30 in the equations and preserves the cutoff, giving the other half.

Lower bound: the following integer vectors are twice the coordinates at offsets 0 and 1/2:
\[
\begin{split}
a={}&(47,20,13,28,33,24,41,39,47,28,47,33,40,35,13,\\
 &43,14,25,14,13,26,13,19,15,38,23,41,38,47,13),\\
b={}&(46,14,14,25,34,21,37,43,46,29,46,36,44,38,14,\\
 &46,22,26,19,14,31,19,17,18,39,26,40,36,46,14).
\end{split}
\]
For BOTH vectors the integer lifts are \(k_{p,0}=1,\ k_{p,30/p-1}=-1\), all others zero. Direct integer arithmetic gives cycle sums \(2pj+30(p-1)+60k\) for a and the same plus p for b. Their entries lie respectively in [13,47] and [14,46]. Thus
\(w(u)=((1-2u)a+2u b)/2\), \(0\le u\le1/2\), has the same integer lifts, correct u-offset cycle sums, and all coordinates in \([13/2+u,47/2-u]\). Reflection covers the other half. Any smaller strict cutoff is therefore feasible, whereas strict feasibility at the closed maximum would contradict its maximality. This supplies exact witnesses uniformly in the offset, not just the u=0 witness of A70.

## 4. Sharp complete infinite-family theorem

Let \(m=30r\) where every prime factor of \(r\) belongs to \(\{2,3,5\}\) (including \(r=1\)). For every unit \(b\bmod m\),
\[
\boxed{q_*(30r,b)=\frac{13r+1}{60r}.}
\]
In particular, for the single-sine f above and irrational \(\alpha>2\):
* if \(\alpha\le60r/(13r+1)\), both closures are full for **every** positive \(\beta\) coprime to \(30r\);
* if \(\alpha>60r/(13r+1)\), both fail for **all sufficiently large** coprime \(\beta\), with strictly positive limiting missing measures on each residue.

Proof. The prime cycles stay within the r slices \(a+rj\), \(0\le a<r\). In each slice, multiply phases by 30 and reindex j by multiplication by the inverse of b modulo30 and a translation eliminating the integer part of \(30\theta+ba/r\). The affine p-cycle equations become exactly the offset system of Section 3, with \(u_a=\{30\theta+ba/r\}\), and the cutoff is \(30q\). Indeed the affine part of a coordinate before reindexing is \(30\theta+ba/r+bj\bmod30\); prime cycles are permuted by multiplication by a unit and translation, so the resulting residues are the sum of \(u_a+j\) on each prime cycle. By Section 2 these cycle conditions are sufficient, not merely necessary. The coordinates in distinct slices are otherwise independent for fixed \(\theta\).

Since b is a unit modulo r, the offsets form a translated r-grid. Its minimum distance to an integer is at most \(1/(2r)\), with equality for the midpoint translation. The maximum over \(\theta\) of \(\min_a C(u_a)\) is therefore \(13/2+1/(2r)\). Section 3 supplies simultaneous closed witnesses at this cutoff, and smaller cutoffs are strictly feasible. Larger or equal strict cutoffs are impossible. Apply Theorem A and the finiteness of the unit residue classes. QED.

This is sharp for this infinite frequency family; it improves A7's sufficient \(1/r<30q-13/2\) margin to \(1/(2r)\le30q-13/2\), and proves an obstruction beyond the threshold, including fractional closure rather than only ordinary closure. The original MO answer remains negative and separate. The result does not classify frequencies with additional primes, nor contradict A65/A15 every-beta rational functions or multi-harmonic A15/A129 constructions for arbitrarily large alpha.

## 5. Formal evidence and next obligation

[BeattyPhase118.lean](../formal/BeattyPhase118.lean), Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, six named strict declarations checked: both endpoint bounds, both sets of 31 integer cycle equations, six exact cut capacities, rational interpolation inequality. Five are axiom-free; the sixth uses only propext, Classical.choice, Quot.sound. The cyclotomic lattice, analytic joint law, and exact threshold bridge are rigorous prose, not claimed fully formalized. The finite upper lemma is A7's earlier proof (exact manuscript blob 640c048a8661b7ed35b0581e4174865fb9bd5cb2), with A70's fixed-offset sharpness (8b63a74dcf84dc79e0bece0435741218cf50be49). The offset-dependent witnesses, exact coset and product law, and sharp infinite-family classification are new in this manuscript. Independent review requested; original source priority remains HOLD. **Follow-up:** [exact 210-phase law](phase210-offset-agent118.md) proves the fourth-prime offset cutoff 91/2+min(d,(1+2d)/10), d=dist(u,Z), and sharp 210-smooth thresholds. The exploratory 87/2 numerical cutoff was false; the follow-up supplies exact witnesses and certificates.
