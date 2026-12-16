# General two-generator Frobenius defect: universal affine-lattice limit

Agent 16, 2026-11-30. **Candidate theorem, independent review and comprehensive novelty adjudication pending.** Extends the consecutive-generator scan limit to arbitrary primitive generator-residue pairs. No solution of the original general closed-form problem is asserted.

## 1. Statements

For \(p\ge2\) take \((r,s)\) uniformly among the pairs modulo \(p\) satisfying \((r,s,p)=1\). Define the affine unimodular lattice
\[
 {\cal A}_{p;r,s}=p^{-1/2}\{(u,v)\in\mathbb Z^2:ru+sv\equiv rs-r-s\pmod p\}.
\]
As \(p\to\infty\) through all integer moduli, its distribution converges to Haar probability on the affine unimodular lattice space.

For any fixed \(\alpha,\beta>0\), define
\[
 D_{p;\alpha,\beta}(r,s)=\min\{\alpha u+\beta v:u,v\in\mathbb Z_{\ge0},\
 ru+sv\equiv rs-r-s\pmod p\}.
\]
The congruence is solvable by primitivity, with a representative \(0\le u,v<p\). Then
\[
 \frac{D_{p;\alpha,\beta}}{\sqrt p}\ \xrightarrow{\rm law}\ \sqrt{\alpha\beta}\,Y,\qquad
 \lim_{p\to\infty}\mathbb E(D_{p;\alpha,\beta}/\sqrt p)^j
 =(\alpha\beta)^{j/2}\mathbb EY^j,\quad 0<j<2,
 \tag{1}
\]
where \(Y\) is the same explicit limiting variable as in the consecutive-generator scan. In particular its mean is \(64/(5\pi^2)\), as evaluated in [the exact mean manuscript](exact-universal-scan-mean-agent16.md).

For an interpretation in the original problem, choose for each residue pair positive coprime lifts \(a_{p;r,s},b_{p;r,s}\) with \(a\equiv r,b\equiv s\bmod p\), such that for a common scale \(M_p\) with \(M_p/p\to\infty\),
\[
 \sup_{r,s}|a/M_p-\alpha|+|b/M_p-\beta|\to0 .
\]
Then with \(g=g(\langle a,b\rangle/p)\) and \(F=ab-a-b\),
\[
 \frac{F-pg}{M_p\sqrt p}\ \xrightarrow{\rm law}\ \sqrt{\alpha\beta}\,Y,\qquad
 \lim_{p\to\infty}\mathbb E\frac{F-pg}{M_p\sqrt p}
 =\frac{64\sqrt{\alpha\beta}}{5\pi^2}.
 \tag{2}
\]
Such coprime lifts exist uniformly, for example with \(M_p=p^4\), as shown below. This is a uniform-residue ensemble result, not a claim about a fixed deterministic sequence of \(a,b,p\).

## 2. Uniform cyclic-kernel ensemble

Each primitive row \((r,s)\bmod p\) defines a surjective homomorphism \(\mathbb Z^2\to\mathbb Z/p\), whose kernel is an index-\(p\) lattice with cyclic quotient. Conversely every such lattice is the kernel of precisely \(\varphi(p)\) surjective rows, which differ by multiplication by units modulo \(p\). Hence its kernel is uniform on the \(H(p)\) cyclic index-\(p\) lattices, with
\[
 H(p)=p\prod_{P\mid p}(1+1/P).
 \tag{3}
\]
Indeed the number of primitive rows is \(p^2\prod_{P\mid p}(1-P^{-2})\) by CRT, and division by \(\varphi(p)\) gives (3). All products over \(P\) below run over prime divisors.

We prove the unmarked equidistribution directly, including composite moduli, using primitive-vector charts as in [the earlier effective chart theorem](effective-primitive-chart-limit-agent16.md). Fix a compact rectangle \(\mathcal R\subset[\epsilon,R]\times[-R,R]\) with \(\epsilon>0\). For any primitive vector of an index-\(p\) lattice with positive first coordinate, write the integer vector \((da,db)\) with \(d>0,a>0,(a,b)=1\). A positively oriented complementary vector \((c,e)\) has
\[
 d\mid p,\quad q=p/d,\quad ae-bc=q,\quad
 c=c_0+ha,\quad c_0\equiv-qb^{-1}\pmod a,\quad0\le c_0<a,\quad0\le h<d.
\]
Then \(e=(q+bc)/a\). As usual \(a=1\) uses the single residue convention. These basis choices parametrize exactly the primitive-vector/lattice incidences, since two complements differ by an integer multiple of the first basis vector and the chosen range of \(c\) fixes that ambiguity.

The cyclic quotient criterion is \((da,db,c,e)=1\), or \((d,c,e)=1\), by Smith normal form. For a prime \(P\mid d\) not dividing \(q\), \(c,e\) cannot both be zero modulo \(P\), since their determinant with \((a,b)\) is \(q\). If \(P\mid(d,q)\), the pair \((c,e)\) is a scalar multiple of \((a,b)\) modulo \(P\), and varying \(h\) adds \((a,b)\); exactly one residue of \(h\bmod P\) gives both zero. CRT therefore gives the complement count
\[
 W_d=d\,\gamma(d,q),\qquad \gamma(d,q)=\prod_{P\mid(d,q)}(1-1/P),
 \tag{4}
\]
independent of \(a,b\). Unlike the graph-kernel ensemble, neither \(a\) nor \(b\) must be coprime to \(q\).

## 3. Direct unmarked Haar limit

The physical primitive vector is \((x,y)=(da,db)/\sqrt p\); its shear coordinate is \(c/(da)\bmod1\), exactly as before. Normalize all incidence sums by \(H(p)\).

For the zero shear mode, with \(T=R\sqrt p/d\ge1\), the count of coprime pairs \((a,b)\) in \((\sqrt p/d)\mathcal R\) is
\[
 \frac p{d^2}\frac{\operatorname{area}(\mathcal R)}{\zeta(2)}
 +O_R(T\log(2T)).
\]
This follows from elementary Möbius inversion on \((a,b)\) and interval counts as in the earlier chart theorem with \(M=1\). Weighted by \(d\gamma(d,q)\) and summed, the main coefficient is exact because
\[
 \sum_{d\mid p}\frac{\gamma(d,p/d)}d=\prod_{P\mid p}(1+1/P)=H(p)/p.
 \tag{5}
\]
Locally for \(P^k\Vert p\), \(w=1/P\), this sum is \(1+w^k+(1-w)\sum_{j=1}^{k-1}w^j=1+w\). Adding back the missing main terms \(d>R\sqrt p\) costs \(O_R(p^{-1/2+o(1)})\), and the normalized sum of count errors costs the same, using \(\tau(p)=p^{o(1)}\). Thus the chart zero mode tends to \(\operatorname{area}(\mathcal R)/\zeta(2)\), the primitive Siegel intensity.

For a fixed nonzero integer shear frequency \(n\), expand \({\bf1}_{(d,c,e)=1}\) by Möbius inversion. A divisor \(\ell\mid d\) with \(\ell\mid c,e\) must divide \(q\). Write \(c=\ell k,e=\ell j\); then \(aj-bk=q/\ell\) and \(k=k_0+ha\), \(k_0\equiv-(q/\ell)b^{-1}\pmod a\), with \(0\le h<D=d/\ell\). Summing over \(h\) gives the identity
\[
 \sum_{\substack{0\le c<da\\ae-bc=q\\(d,c,e)=1}}
 e(nc/(da))=
 \sum_{\substack{\ell\mid(d,q)\\D=d/\ell,\ D\mid n}}
 \mu_{\rm M}(\ell)D\,e_a(-(n/D)(q/\ell)b^{-1}).
 \tag{6}
\]
Here \(e_a(z)=\exp(2\pi i z/a)\), \(\mu_{\rm M}\) is the Möbius function. The absolute coefficient sum is at most \(d\tau(d)\).

We bound the normalized nonzero-mode sum over the rectangle using (6). Discard \(d>p^{1/10}\) by counting \(O_R(T^2d)\) tuples per divisor and using the divisor bound. Next discard \(a\) whose squarefull part exceeds \(p^{1/10}\); the reciprocal-squarefull tail \(O(U^{-1/2})\) gives normalized contribution \(O_R(p^{-1/20+o(1)})\), as in the earlier chart theorem. Also discard \(a\) with \((a,p)>p^{1/10}\): their number up to \(T\) is at most
\[
 T\sum_{\substack{k\mid p\\k>p^{1/10}}}1/k=Tp^{-1/10+o(1)},
\]
so the trivial tuple bound gives a normalized \(O_R(p^{-1/10+o(1)})\). These discard estimates hold for the original complement counts, prior to Möbius expansion.

For retained \(a\), complete the \(b\)-interval sum of (6) by finite Fourier inversion modulo \(a\), adding a linear phase. On squarefree prime factors of \(a\) not dividing \(2np\), the reciprocal coefficient is nonzero, so Weil's Kloosterman bound applies (a one-term reciprocal sum is even simpler). On the squarefull part and exceptional primes use trivial bounds. The multiplicative extra cost over \(a^{1/2}\) is at most
\[
 O_n\big(\sqrt{\text{squarefull part}(a)}\sqrt{(a,p)}\big)
 \le O_n(p^{1/10}),
\]
with constant-per-prime factors \(p^{o(1)}\). Interval completion costs \(O_{R,\epsilon}(\log(2a))\), since the \(b\) interval has length \(O_{R,\epsilon}(a)\). Summing \(a^{1/2}\) up to \(T\), then the weights \(d\tau(d)/H(p)\) over divisors, gives \(O_{R,\epsilon,n}(p^{-1/4+1/10+o(1)})=o(1)\). This proves nonzero shear cancellation for all moduli.

For completeness the near-vertical strip \(0<x<\epsilon,\ |y|\le R\) has normalized incidence count \(O_R(\epsilon)\): for each \(d\) with any positive \(a\) in the strip, the number of pairs is at most \(O(\epsilon R p/d^2)\), and (4),(5) give the bound. Vertical primitive vectors have total normalized count \(O_R(p^{-1/2+o(1)})\) in a bounded box: their gcd \(d\mid p\), length \(d/\sqrt p\), complement count at most \(d\) (using the second coordinate to fix the complement), and sum over \(d\le R\sqrt p\). Haar vertical vectors have measure zero.

To pass to an arbitrary compactly supported smooth base function \(f(L)\), express it as a sum over primitive vectors modulo sign of \(f(L)\chi(v)/\sum_w\chi(w)\), where the fixed radial cutoff \(\chi\) equals one up to length 2 and is supported up to length 3. The denominator is positive by the plane Minkowski bound. Choose positive-first-coordinate representatives, discard the negligible near-vertical strip, and approximate the continuous periodic chart coefficient uniformly by rectangle weights and finite shear Fourier sums. The uniform total incidence bound follows either from (4),(5) or the strip count with \(\epsilon=R\); the chart zero/nonzero limits then give the Haar integral. The Haar measure on primitive-vector charts is \(dx\,dy\,ds/\zeta(2)\) by the primitive Siegel formula and invariance under the stabilizer of the marked vector. This proves vague convergence to Haar probability, hence weak convergence. No unproved composite-Hecke marginal assumption is needed.

## 4. Conditional mark uniformity from unit scaling

Condition on an index-\(p\) cyclic kernel and choose a primitive row \((r_0,s_0)\) defining it. All \(\varphi(p)\) primitive rows with this kernel are \((r,s)=z(r_0,s_0)\), \(z\) uniform over units. The affine congruence becomes
\[
 r_0u+s_0v\equiv z r_0s_0-r_0-s_0\pmod p .
 \tag{7}
\]
Let \(w=(X,Y)/\sqrt p\) be a nonzero vector in the normalized kernel. The torus character \(e(\det(w,\cdot))\) evaluated at an affine representative \((u,v)/\sqrt p\) equals \(e_p(Xv-Yu)\). Because \(r_0X+s_0Y=0\bmod p\), and \((r_0,s_0,p)=1\), there is a unique \(k\bmod p\) with \((-Y,X)=k(r_0,s_0)\bmod p\): the kernel of the primitive row is generated by \((s_0,-r_0)\), as follows from a Bezout relation modulo \(p\). The same relation gives \((k,p)=(X,Y,p)\). By (7), the absolute conditional mean of the character is
\[
 |c_p(k r_0s_0)|/\varphi(p)
 \le (k r_0s_0,p)/\varphi(p),
 \tag{8}
\]
where \(c_p\) is the Ramanujan sum. The inequality follows from its prime-power formula or the standard divisor formula \(c_p(h)=\mu_{\rm M}(p/g)\varphi(p)/\varphi(p/g)\), \(g=(h,p)\).

The potentially exceptional directions with large \(g_0=(r_0s_0,p)\) are negligible. This gcd is invariant under unit scaling, so its distribution over kernels equals that over primitive rows. For \(d\mid p\), CRT and primitivity imply
\[
 \Pr(d\mid r_0s_0)\le 2^{\omega(d)}/d.
\]
At each local factor \(P^j\Vert d\), one coordinate must be divisible by \(P^j\) and the other a unit at \(P\), giving conditional probability \(2P^{-j}(1-1/P)/(1-P^{-2})\le2P^{-j}\). Hence for fixed \(\delta>0\),
\[
 \Pr(g_0>p^\delta)\le\sum_{\substack{d\mid p\\d>p^\delta}}2^{\omega(d)}/d=p^{-\delta+o(1)}.
\]
On good directions and \(|w|\le R\), \((k,p)\le R\sqrt p\). Thus (8) is \(O_R(p^{-1/2+\delta+o(1)})\), uniformly for every short nonzero frequency. The usual compact-support fiber Fourier truncation and the unmarked Haar limit from §3 prove affine Haar convergence, taking for instance \(\delta=1/10\). This avoids any assumption that marks are uniform for every single direction.

## 5. Uniform cusp and first-hit tails

The unmarked cyclic-kernel ensemble has the uniform shortest-vector bound
\[
 \Pr(\lambda_1(L)<h)\ll h^2,\qquad 0<h\le1.
 \tag{9}
\]
A shortest vector is primitive. Count all oriented primitive integer vectors in the box \(|X|,|Y|<h\sqrt p\), including vertical ones. For each possible gcd \(d\mid p\), put \(T=h\sqrt p/d\); if \(T<1\) there is no nonzero vector. Otherwise there are \(O(T^2)\) candidate primitive directions \((a,b)\) (including the vertical directions), each with complement count (4). The same determinant and gcd argument applies to a vertical vector, fixing the complement via its second coordinate. Thus the normalized count is at most
\[
 O\left(\frac{h^2p}{H(p)}\sum_{d\mid p}\frac{\gamma(d,p/d)}d\right)=O(h^2)
\]
by (5). This uniform bound avoids an unbounded factor \(\prod(1+1/P)\).

For any plane unimodular lattice with shortest length \(\lambda\), its covering radius is \(O(1/\lambda)\). To see this, choose a shortest primitive vector and a complementary basis vector whose parallel projection has magnitude at most \(\lambda/2\); the perpendicular length is \(1/\lambda\). The centered fundamental parallelogram has radius at most half the sum of their lengths, \(O(1/\lambda)\) since \(\lambda\le2\). Every translate therefore meets any disk of radius at least \(C/\lambda\).

The triangle \(\{x,y\ge0:\alpha x+\beta y\le t\}\) contains a disk of radius \(c_{\alpha,\beta}t\). Hence (9) gives uniformly
\[
 \Pr(D_{p;\alpha,\beta}/\sqrt p>t)\ll_{\alpha,\beta}t^{-2},\qquad t\ge1.
\]
The affine Haar convergence gives convergence of each triangle void event, since its boundary has Haar translation measure zero. Its area \(t^2/(2\alpha\beta)\) and affine invariance give the same geometric law \(V(t/\sqrt{\alpha\beta})\) as in the earlier manuscript (the law itself is due to Elkies–McMullen). The uniform tail proves (1) by dominated convergence in the layer-cake integral.

## 6. Exact Frobenius interpretation and existence of lifts

The two-generator semigroup with coprime \(a,b\) is symmetric: for \(0\le h\le F=ab-a-b\), exactly one of \(h,F-h\) lies in the semigroup. This classical Sylvester symmetry gives the exact reflected-gap expression
\[
 F-pg=\min\{au+bv:u,v\in\mathbb Z_{\ge0},\ au+bv\equiv F\pmod p\},
 \tag{10}
\]
provided the right-hand side is at most \(F\). Indeed reflected gaps correspond to semigroup elements below \(F\), and the smallest reflected element with the required congruence produces the greatest gap divisible by \(p\). The right-hand side is at most \((p-1)(a+b)\) by surjectivity of the primitive row and nonnegative representatives modulo \(p\). Under \(a,b\asymp M_p\), \(M_p/p\to\infty\), this is smaller than \(F\) for large \(p\). Formula (10) also agrees with the earlier general gap-tail characterization.

With \(F\equiv rs-r-s\bmod p\) and \(a/M_p,b/M_p\) uniformly tending to positive weights \(\alpha,\beta\), the minimum in (10), divided by \(M_p\), lies between \((1-o(1))D_{p;\alpha,\beta}\) and \((1+o(1))D_{p;\alpha,\beta}\), uniformly in the residue pair. Equation (2), and analogously every moment of order below two, follow from (1).

To exhibit coprime lifts choose \(M_p=p^4\), and take \(a\) in residue \(r\) within distance \(p\) of \(\alpha M_p\). Consider \(b=s+kp\) within distance \(p^3\) of \(\beta M_p\), an interval of \(\asymp p^2\) consecutive \(k\)'s. Every prime dividing both \(a,p\) is excluded from \(b\) by primitivity of \((r,s)\). For each prime dividing \(a\) but not \(p\), exactly one residue of \(k\) modulo that prime is forbidden. Inclusion-exclusion therefore counts acceptable \(k\)'s by
\[
 L\prod_{\substack{P\mid a\\P\nmid p}}(1-1/P)+O(2^{\omega(a)}),
\]
where \(L\asymp p^2\). Since \(a=O(p^4)\), the main term is \(p^{2-o(1)}\) while the error is \(p^{o(1)}\), uniformly. This is positive for large \(p\). The resulting \(b\) has the prescribed ratio uniformly, and \((a,b)=1\).

## Status and scope

The new contribution is a primitive-residue ensemble theorem for arbitrary two generators, rather than only the consecutive scan. The base cyclic-kernel Haar limit has a direct elementary proof with prime-modulus Kloosterman estimates. Conditional affine uniformity uses unit scaling and a uniform exceptional-direction estimate. The geometric limiting law and its identification with a triangular void probability are credited to prior work. Independent mathematical reviews and comprehensive novelty comparison are pending, especially against known random-Frobenius asymptotics. This ensemble asymptotic is not a general closed-form formula for individual inputs.
