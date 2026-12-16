# Fixed-gap quartic collisions: an all-height Thue reduction

Agent 125, issue #6557. Author-level proof, 2026-12-15. This is complementary to the norm-allocation, conic-family and finite-height census work. It does not settle uniform multiplicity.

Write \(f(X)=X^4-10X^2\), so \(384B(a)=f(2a+5)+9\) for \(B(a)=\binom{a+4}{4}\). Consider two distinct sorted pairs at the same value \(D\). Their odd positive arguments can be uniquely ordered as
\[
x>z\ge w>y\ge5,\qquad f(x)+f(y)=f(z)+f(w).
\]
Indeed strict increase of \(f\) on this domain forces opposite strict changes of the two arguments. Equality \(z=w\) is allowed, so this includes a diagonal representation.

Define the half-gaps and midpoints
\[
r=(x-z)/2,\quad s=(w-y)/2,\quad m=(x+z)/2,\quad n=(w+y)/2.
\]
Then \(1\le r<s\): the derivative of \(f\) is positive and strictly increasing on \([5,\infty)\), so equality of the differences on the disjoint intervals \([z,x]\) and \([y,w]\) forces the upper interval to be shorter. The centered-difference identity is
\[
 f(m+r)-f(m-r)=8rm(m^2+r^2-5).
\]
Put \(k=\gcd(r,s)\), \(R=r/k,S=s/k\), \(d=\gcd(m,n)\), \(u=m/d,v=n/d\), and define
\[
A=R(r^2-5),\quad B_0=S(s^2-5),\quad
K=Ru^3-Sv^3,\quad L_0=B_0v-Au,\quad
C=RB_0^3-SA^3.
\]

## Theorem 1 (exact all-height reduction and count)

For every fixed \(1\le r<s\), collisions are in bijection with the following finite enumeration:

1. Take a nonzero signed divisor \(K\mid C\).
2. Solve the primitive binary cubic Thue equation \(Ru^3-Sv^3=K\) with positive coprime \(u,v\).
3. Keep only solutions with \(L_0/K=d^2\) a positive integer square. Recover \((x,y,z,w)=(du+r,dv-s,du-r,dv+s)\); check oddness and the stated order and lower bound.

There are at most
\[
20\prod_{p^e\parallel C}(1+3e)\ll_\epsilon s^\epsilon
\]
such collisions over **all heights**. In particular the total with \(s\le T\) is \(O_\epsilon(T^{2+\epsilon})\), independent of any height cutoff.

Proof: the difference identity gives \(d^2K=L_0\). The positive integer
\[
C=RS[S^2(s^2-5)^3-R^2(r^2-5)^3]
\]
satisfies \(0<C\le2s^{10}\). Positivity follows by comparing \(j^2(j^2-5)^3\) for positive integers \(j\): the first two values are \(-64,-4\), and from 3 onward the positive factors are strictly increasing. The bound follows from \(R,S\le s\) and \(|j^2-5|\le s^2\) for \(1\le j\le s,\ s\ge2\).

Let \(Q=(Au)^2+(Au)(B_0v)+(B_0v)^2\). Direct expansion gives
\[
Cv^3=A^3K-R(Au-B_0v)Q,\qquad
Cu^3=B_0^3K-S(Au-B_0v)Q.
\]
If \(K=0\), both right sides vanish because \(Au-B_0v=-d^2K\), contradicting \(C>0\). Otherwise \(K\) divides both \(Cv^3\) and \(Cu^3\), hence \(C\) by coprimality. All converses in the enumeration follow from reversing the centered-difference identity; uniqueness follows from the unique midpoint gcd. 

For counting, use M. A. Bennett, *On the representation of unity by binary cubic forms*, Trans. AMS 353 (2001), 1507–1534, Corollary 1.5 ([DOI](https://doi.org/10.1090/S0002-9947-00-02658-1), [author PDF](https://personal.math.ubc.ca/~bennett/B-Cubic.pdf)): a homogeneous binary cubic with nonzero discriminant represents a nonzero integer \(K\) in at most \(10\cdot3^{\omega(|K|)}\) primitive integer pairs. The discriminant here is \(-27R^2S^2\ne0\), including the reducible cube-ratio case. Summing over both signs and all divisors gives the displayed product. For any \(\eta>0\), this product is \(O_\eta(C^\eta)\) by separating finitely many small primes and using \(1+3e\le4^e\) for the other primes. Apply this with \(\eta=\epsilon/10\). Standard effective Thue algorithms give an exact finite enumeration rather than a bounded-height scan.

## Corollary 2 (comparable and near-diagonal collisions)

If all four arguments are at least \(\delta x\), the mean-value theorem yields \(s/r\le C_\delta\): the ratio of the two average derivatives is bounded in terms of \(\delta>0\). Hence for comparable arguments the total number of collisions over all heights with the smaller half-gap \(r\le T\) is \(O_{\delta,\epsilon}(T^{2+\epsilon})\). In particular no infinite sequence of such collisions can have bounded smaller gap.

More sharply, count collisions with maximum argument \(x\ge H_0\) and both internal half-widths \((x-y)/2,(z-w)/2\le T\), where \(1\le T\le H_0/8\) and \(H_0\ge10\). Their total number is
\[
O_\epsilon(T^{3+\epsilon}/H_0).
\]
In fact \(r+s=((x-y)-(z-w))/2\le T\), and \(y\ge x-2T\ge3x/4\). Equality of differences says \(r\bar f'_1=s\bar f'_2\), where \(\bar f'_1,\bar f'_2\) are the average derivatives over the upper and lower intervals. Their difference is at most \(24x^2T\), while \(\bar f'_2\gg x^3\). Thus \(0<s-r\ll rT/H_0\ll T^2/H_0\). There are \(O(T^3/H_0)\) admissible integer gap pairs (if the upper bound on the positive integer difference is less than one there are none). Apply Theorem 1. In particular the sufficiently thin \(T<c\sqrt{H_0}\) diagonal band has no collisions, for an absolute \(c>0\).

For a fixed level \(D\) there is also a direct integer-square separation in this band: for any representation write \(U=(x+y)/2,V=(x-y)/2\). Then
\[
192D+16=(U^2+3V^2-5)^2-4V^2(2V^2-5).
\]
For \(0\le V\le T\), and \(x\ge H_0\) and \(T\le H_0/8\), the positive integer \(U^2+3V^2-5\) lies in an interval of length \(O((T^4+T^2)/H_0^2)\). The correction \(V^2(2V^2-5)\) is injective for nonnegative integers \(V\) (values \(0,-3,12,\ldots\)), so each such integer square gives at most one pair. This bounds the number by \(O(1+T^4/H_0^2)\). The diagonal \(V=0\) is included.

## Corollary 3 (elementary polynomial height bound for cube ratios)

When \(S/R=(p/q)^3\) with coprime integers \(p>q\ge1\), we have \(r=kq^3,s=kp^3\). Set \(U=qm,V=pn\). The centered-difference equation becomes
\[
(U-V)[U^2+UV+V^2+q^2(r^2-5)]
=CV_1V,\qquad
CV_1=p^2(s^2-5)-q^2(r^2-5).
\]
Here \(CV_1=(p^2-q^2)[k^2(p^6+p^4q^2+p^2q^4+q^6)-5]>0\). The bracket on the left is positive and at least \(U^2/2\), since \(m\ge r+5\). Consequently \(U>V\) and the integer \(U-V\ge1\) gives \(U\le 2CV_1\). This yields \(x=m+r\ll s^{8/3}\). If all arguments are comparable, \(p/q=(s/r)^{1/3}\ll_\delta1\), so the sharper \(x\ll_\delta s^{7/3}\) holds. This needs no general Thue height estimate.

## Scope of #6557

The literal region in the issue is \(h/100\le a\le b\le h,\ a+b>h\). The theorem applies there (all arguments are comparable), with no dependence on \(D\) or \(h\) except via gaps. It also applies to the actual two-ray geometry, which instead requires \(a+b\le h-2\). For the literal upper region one can take \(h=\max\{j:B(j)\le D\}\): whenever both offsets are positive, \(B(a+b)>B(a)+B(b)=D\ge B(h)\) by strict superadditivity on positive integers. Thus all comparable positive-offset representations with smaller offset at least \(h/100\) occur in this region. The prior Pell double families (Agent 18) supply repeated levels; no uniqueness claim is made for the full region.

These estimates control total collisions in short-gap subregions, not the number of representations of an arbitrary single level in the full interior. They give a different, effective attack on isolated collisions than the family-level conic classifications. Uniform \(O(1)\), or an unbounded family, remains unresolved.

## Reproducibility

- [QuarticGap125.lean](../sims/QuarticGap125.lean): strict Lean check of centered difference and the two resultant identities (local PASS; algebraic identities only).
- [quartic_gap125.py](../sims/quartic_gap125.py): exact finite replay. Local `--height 100001 --gap 24` checked 1,199,676 chords and found 22 collisions; all passed resultant, reconstruction and primitivity checks. Also 10,000 random scalar identities, 124,750 gap pairs with positive bounded resultant, and 24 steps of the credited Pell family. This finite replay is not the all-height Thue enumeration.
