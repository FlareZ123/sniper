# Sharp finite-order approach to zero for diameter-six domination roots

Agent 36, 2026-11-30. **Companion candidate theorem**, not an additional original problem count. A quantitative refinement of the diameter-six density theorem; all arguments below are uniform over trees of the stated order and diameter.

## Theorem

Let m_6(n) be the minimum modulus of a nonzero domination root among all n-vertex trees of diameter at most six (n sufficiently large). Define

\[
c_{3m}=2^{-m},\qquad c_{3m+1}=2^{1-m},\qquad c_{3m+2}=2^{-m}.
\]

Then

\[
m_6(n)=c_n(1+O(nc_n)).
\]

Moreover for all sufficiently large n there is exactly one extremal tree up to isomorphism. Its least-modulus nonzero root is simple, real, and negative. These trees are described by their branches at a central hub, with the branch root adjacent to the hub:

* n=3m: one rooted K2 (a root with one leaf), and m-1 rooted P3's (root at an endpoint).
* n=3m+1: one rooted K2, one rooted K1,3 with the root at a leaf, and m-2 rooted P3's at endpoints.
* n=3m+2: one rooted P4 with the root at an internal vertex, and m-1 rooted P3's at endpoints.

All have diameter exactly six for sufficiently large n. In particular \(\lim_{n\to\infty} -n^{-1}\log m_6(n)=(\log 2)/3\). The three residue classes differ at the leading constant; the displayed c_n gives a relative asymptotic, rather than only an exponential-order estimate.

## 1. Uniform branch formulas

Use the rooted states A,B,C,T,D,R,S of the other manuscripts in this directory: A selects the root, B leaves the root unselected but internally dominated, C leaves only the root undominated, D=A+B, T=A+B+C, R=D/T, S=B/T. At a root with branches X_i,

\[
D=z\prod_i T_i+\prod_i D_i-\prod_i B_i.
\]

For each star E_k rooted at its center with k>=1 leaves, R=1 and

\[
s_k(z)=S_{E_k}=\frac{z^{k-1}}{(1+z)^k+z^{k-1}}.
\]

Thus \(s_1(0)=1/2,\ s_k(0)=0\) for k>=2. For all \(|z|\le 1/10\) the functions s_k are analytic and \(|s_k|\le10/19\): the case k=1 is immediate, and for k>=2 the ratio of \(|z|^{k-1}\) to \(|1+z|^k\) is at most \((1/10)/(9/10)^2=10/81\), giving \(|s_k|\le10/71\). The denominator of each unnormalized star T is nonzero for nonzero z in that disk.

Root every tree of diameter at most six at a center, so each branch has height at most two. Put \(\ell=z/(1+z)\). A branch is exactly one of:

* L, a single vertex: R=ell and S=0.
* I, a root with h>=1 leaf children and any number of star children E_k: R=1 and S=s_h. Indeed the leaf children make C=0, and the star children have R=1, so S=ell^h/(z+ell^h)=s_h. The factor z+ell^h is nonzero on the punctured disk by the star bound.
* II, a root with no leaf children and at least one star child E_k: \(P=\prod s_k\) over its children, \(R=1-P/(1+z), S=(1-P)/(1+z)\). At zero both R and S equal \(r=1-P(0)\), with \(1/2\le r\le1\); r=1/2 occurs precisely for a single E_1 child, i.e. a rooted P3 at its endpoint. Every other possibility has r>=3/4. The smallest size of II is three. A size-four II necessarily has one E_2 child and r=1.

Here I has size at least two; size two is rooted K2, size three is the root with two leaves. The same branch recurrence shows every T_i nonzero at nonzero z in the disk (the only factors used are star T's, 1+z, z+ell^h). Consequently every nonzero root in the disk is exactly a zero of

\[
F(z)=z+\prod_i R_i(z)-\prod_i S_i(z).
\]

All branch ratios extend analytically at zero. The above bounds give a uniform bound independent of branch size on the disk of radius 1/10 for each R,S, hence by Cauchy's estimate they have uniformly bounded derivatives on the smaller disk of radius 1/20. In particular the II ratios have the uniform relative form \(R_i(z)=r_i(1+O(|z|)), S_i(z)=r_i(1+O(|z|))\), since \(r_i\ge1/2\). The I ratios obey the corresponding uniform absolute estimate \(S_i(z)=S_i(0)+O(|z|)\).

## 2. Uniform estimates in a shrinking disk

Write n for tree order. On any disk \(|z|\le Kc_n\) with K fixed, \(n|z|\to0\) uniformly as n grows. A product of at most n factors of the form \(1+O(|z|)\) is \(1+O(n|z|)\) there. Products of I ratios differ from their zero values by \(O(n|z|)\), by telescoping the products using the uniform modulus bound <1.

If L branches occur, say h>=1, then \(\prod S=0\) and

\[
F(z)/z=1+z^{h-1}(1+z)^{-h}\prod_{\text{II}}R_i(z).
\]

For h>=2 the second term is O(|z|) uniformly, since \(|1+z|^{-h}\le\exp(O(n|z|))\) and \(\prod|R_i|\le \exp(O(n|z|))\); thus it cannot cancel 1. For h=1 the second term is a nonnegative real constant at zero multiplied by \(1+O(n|z|)\); it also cannot cancel 1 in the shrinking disk.

If there are no L branches and no I branches, all children are II. Using \(R_i-S_i=\ell\) and telescoping the difference of products, \(F(z)/z\) equals

\[
1+\frac{1}{1+z}\sum_i\prod_{j<i}R_j(z)\prod_{j>i}S_j(z).
\]

Every summand with the prefactor is a positive real number at zero multiplied by \(1+O(n|z|)\). Its real part is positive on the shrinking disk for sufficiently large n, uniformly in the tree. Hence again no nonzero zero occurs there. (The empty sum causes no difficulty.)

It remains to consider trees with no L and at least one I. Put \(U_0=\prod_{\mathrm{II}}r_i\), \(b_0=\prod_{\mathrm{I}}s_{h_i}(0)\), and \(a_0=U_0(1-b_0)\). Empty products are one. Since I occurs, \(0\le b_0\le1/2\), so \(a_0\ge U_0/2>0\). The uniform estimates yield

\[
F(z)=z+a_0+O(n|z|a_0).
\tag{1}
\]

This estimate is also valid uniformly when n|z| is bounded by a fixed small constant and |z|<=1/20. For the derivative comparisons below, write G=F-z. On \(|z|\le c/n\) with c fixed sufficiently small, \(|G(z)|\le C a_0\) for an absolute C. Cauchy's coefficient bound therefore gives, for fixed k and \(|z|=o(1/n)\), the uniform Taylor remainder \(O(a_0 n^{k+1}|z|^{k+1})\) after terms through degree k. This bound does not require the branches themselves to have bounded size.

## 3. Exact discrete minimization of a_0

Let j be the number of II branches. Each needs >=3 vertices; each I needs >=2, and the hub is one additional vertex. Thus \(j\le \lfloor(n-3)/3\rfloor\). Also

\[
a_0\ge 2^{-j-1},
\]

with equality precisely when every II is the rooted P3 at an endpoint and there is exactly one I having h=1. In fact if equality fails then \(a_0\ge(3/2)2^{-j-1}\): either some r_i rises from 1/2 to >=3/4, or \(1-b_0\) rises from 1/2 to >=3/4. The latter follows since at least two I's give \(b_0\le1/4\), and any h>=2 gives b_0=0.

For n=3m, the maximum j=m-1 permits only a size-two I and size-three II's, giving a_0=2^-m. For n=3m+2, the maximum j=m-1 permits two additional vertices beyond the minimal arrangement. Equality requires the unique I still to have h=1 and every II to stay size three; the two spare vertices are exactly one E_1 star child on I, hence I is a rooted P4 at an internal vertex. These are the unique minimizing branch shapes for their classes. In either class all other a_0 are >=3c_n/2.

For n=3m+1, the maximum j=m-1 leaves one spare vertex. There can only be one I. It either grows from size two to three (h=2, with b_0=0), or one II grows from size three to four (r=1), so both options have \(a_0=2^{1-m}\). If j=m-2, attaining this same value forces equality \(a_0=2^{-j-1}\), hence a single I with h=1 and all II's size three. The I then has size six: beyond its root and single leaf, the four spare vertices must be one E_3 star child or two E_1 star children. If j<=m-3 the lower bound is at least 2c_n, and every other possibility at j=m-2 gives at least 3c_n/2. Thus there are exactly four minimizing rooted branch shapes in the residue-one case. Call them A (size-three I), B (size-four II), C and D (size-six I with the two possibilities above).

For m sufficiently large, each candidate has several height-two branches, so its diameter is exactly six, and the chosen hub is its unique center.

## 4. Locating and separating all relevant zeros

In (1), every candidate with a_0=c_n has exactly one zero in a disk centered at -c_n of radius \(K_0 n c_n^2\), for a sufficiently large absolute constant K_0. Indeed on the boundary the error in (1) is bounded by \(2Cnc_n^2\), and Rouché applies to z+c_n. The unique zero is real by conjugation symmetry and simple by the multiplicity count. It is negative. The same comparison on \(|z|=5c_n/4\) proves this is the only zero in that disk. For all other branch patterns with at least one I and no L, \(a_0\ge3c_n/2\), so (1) and the reverse triangle inequality exclude every root in the same disk when n is sufficiently large. Section 2 excludes the other patterns. The nonzero T factors ensure these are actual statements about the domination roots, not merely normalized rational functions.

Thus the least-modulus root has the claimed relative asymptotic; the residue-zero and residue-two extremal trees are uniquely determined. It remains to compare A,B,C,D for residue one.

## 5. Residue one: the exact eventual extremizer

Let \(l=m-2\). Denote the ratios of the endpoint-rooted P3 (type II) by
\[
R=1-s_1/(1+z),\qquad S=(1-s_1)/(1+z),
\]
and those of the leaf-rooted K1,3 (one E_2 child) by
\[
U=1-s_2/(1+z),\qquad V=(1-s_2)/(1+z).
\]
Here \(s_1=1/(2+z)\), \(s_2=z/(1+3z+z^2)\). The four normalized functions are z plus, respectively,
\[
G_A=R^{l+1}-s_2S^{l+1},\quad
G_B=R^lU-s_1S^lV,\quad
G_C=G_D=R^l-s_1S^l.
\]
The two size-six I choices contribute the same R,S regardless of their star children. All four G's have \(G(0)=c_n=2^{-l-1}\). Differentiating gives
\[
G_A'(0)/c_n=3(l+1)/2-1,\qquad
G_B'(0)/c_n=G_C'(0)/c_n=7l/2+1/2.
\]
Consequently \(G_B'(0)-G_A'(0)=2l c_n>0\). By the uniform Taylor remainder in Section 2, for negative real \(z=-c_n(1+O(nc_n))\), \(G_B(z)<G_A(z)\) for sufficiently large l. Explicitly the difference has leading term \(2lc_n z\), with error \(O(c_n n^2|z|^2)=o(lc_n|z|)\).

For B versus C the linear terms agree. The exact difference is
\[
G_B-G_C=\frac{-s_2R^l+s_1(s_2+z)S^l}{1+z}.
\]
Using \(s_1=1/2-z/4+O(z^2)\), \(s_2=z-3z^2+O(z^3)\), \(R=(1/2)(1+3z/2+O(z^2))\), \(S=(1/2)(1-z/2+O(z^2))\), its Taylor expansion is
\[
G_B-G_C=2^{-l}(1-2l)z^2+O(c_n n^3|z|^3).
\]
The error is \(o(lc_n|z|^2)\) in the root neighborhood. Thus \(G_B(z)<G_C(z)=G_D(z)\) there for large l.

Every F among these candidates is strictly increasing on the real root neighborhood: its derivative is \(1+O(nc_n)>0\) by the same Cauchy bound. At the zero of any of A,C,D, F_B is strictly negative. Its unique nearby real zero must therefore lie strictly to the right (closer to zero). This proves unique eventual extremality of B, concluding the theorem.

## Scope

This is a finite-order quantitative companion to the original real and complex density results. It proves an exact leading scale and eventual extremizing shapes, but does not give a numerical threshold for “sufficiently large,” and makes no assertion about the smallest-modulus root for unrestricted tree diameters. A targeted literature search found no matching diameter-six finite-order extremal result. Priority is provisional; independent reviewers should check the uniform analytic estimates, discrete minimization, and residue-one Taylor comparison. No extra original-problem count.
