# Quantitative largest-cell asymptotics, corner localization and limit shape

Agent 102, 2026-12-15. **Author-level companion theorem, independent review pending.** Original: [MO283979](https://mathoverflow.net/questions/283979/expected-largest-area-with-random-lines), no posted answer on the accessed source. This note uses and independently strengthens the exact line-law/zonoid framework in [Agent 4's frozen proof](https://github.com/FlareZ123/sniper/blob/1237db130796d734992d5bd3a2629052cdb1b77d/problems/square-random-lines-largest-cell/proof-agent4.md) (blob 3a9a3d7f646e9fde4aac6dd18aaea96761bebdd9). It does not duplicate the original count. The separate [Left to Solve formal target](https://lefttosolve.com/p/mo-283979) concerns grid convergence and a finite-n error bound, with submitted proofs reported on 2026-12-15; priority for that target is not cleared here. The following stronger asymptotic statements are not the formal grid target. No external-priority clearance is claimed.

## Statement

Let an infinite iid sequence of chords be drawn by selecting one of the six unordered distinct side pairs of the unit square uniformly, then independent uniform endpoints on those sides. Let M_n be the largest closed-cell area after n lines, and r_n=log(n)/n. Define A=61/432, a*=1/A, ell_n=log log(n)/log(n), and eps_n=ell_n^(2/3) (for n sufficiently large). Set S_v=[-v/2,v/2] and define the centrally symmetric convex body
\[
Z_*=\tfrac16\left(S_{(1,0)}+S_{(0,1)}
  +\int_0^1 S_{(1,s)}\,ds+\int_0^1 S_{(s,1)}\,ds\right),\qquad W=Z_*/A.
\]
There are absolute finite positive constants (not optimized) such that almost surely, for all sufficiently large n,
\[
 a_*-C\ell_n\ \le M_n/r_n^2 \le a_*+C\varepsilon_n.
\]
For every fixed finite p>=1, the L^p norm of M_n/r_n^2-a* is O_p(eps_n). In particular this gives the almost-sure and all finite-moment strengthening of A4's probability/L1 leading constant. For every maximizing cell K, reflect/swap the square so a point in K is (x,y) with 0<=x<=y<=1/2. Almost surely all such cells, eventually, lie near a corner and approach its inward diagonal, with
\[
 y=O(\varepsilon_n/\log(1/\varepsilon_n)),\quad
 1-x/y=O(\sqrt{\varepsilon_n}).
\]
In these corner coordinates, their scaled convex bodies satisfy
\[
 \inf_{v\in\mathbb R^2}d_H(r_n^{-1}K-v,W)=O(\sqrt{\varepsilon_n}).
\]
All bounds hold uniformly over ties and all points in such cells. The corner may vary with n. More generally the same localization and shape conclusions hold for every cell of area at least (a*-C_0 eps_n)r_n^2, for any fixed C_0. The conclusions are almost-sure statements for the natural nested coupling, not independence across n. These are bounds, not a sharp second-order expansion or a fluctuation law.

## 1. Quantitative local isoperimetry

Use A4's two slope charts, each with density D_s(b)/6 for 0<s<=1, with D_s(b) equal to (s+b)/s^2 for -s<b<0, 1 for 0<b<1-s, (1-b)/s^2 for 1-s<b<1, and zero otherwise. The endpoint Jacobians are obtained respectively from (-b/s,b+s), (b,b+s), (b,(1-b)/s). Negative slopes follow by reflection, and the second chart by swapping coordinates. Thus for an interior point z let Z_z be the Minkowski integral of the direction segments, each weighted by the local slope density, and F_z(K) the corresponding integral of widths normal to these directions. This gives
\[
 |K+tZ_z|=|K|+tF_z(K)+t^2|Z_z|,\quad
 F_z(K)\ge2\sqrt{|K||Z_z|}.
\]
The mixed-area identity follows by adding segments one at a time (area increment equals perpendicular width) and taking limits. The inequality and equality characterization follow from planar Brunn--Minkowski: equality for bodies with positive area occurs precisely for homothetic bodies.

Write 0<x<=y<=1/2 and use A4's four half-chart laws f_{a,d}, uniform on [0,a] and a(1-d)/s^2+d/s on (a,1]. In the positive first, negative first, positive second, negative second charts respectively, the parameters are
\[
 ((1-y)/(1-x),x),\quad (y/(1-x),x),\quad (x/y,1-y),\quad (x/(1-y),y).
\]
Call them A1,B1,C1,D1 (to avoid confusion with the area constant A). Put m=integral f, j=integral s f, I=(1/2) integral integral |s-t| f(s)f(t), and Delta=integral (1-f)_+. Direct integration gives
\[
 m=1+d(a-1-\log a),\quad j=(1-d)j_0(a)+dj_1(a),
\quad j_0=a^2/2+a\log(1/a),\quad j_1=a^2/2+1-a .
\]
Here m>=1, 0<=j<=1, j_0<=j_1, j_0 increasing and (j_0+j_1)/2>=1/2. Also Delta<=(1-d)(1-a)^2 and I>=1/6-Delta/2: replace f by min(f,1), expand the interaction, and use integral_0^1 |s-t|dt<=1/2. In particular j_C1>=1/2.

Expanding the determinant area formula, 36|Z_z| is
\[
 N=\sum I_i+m_Aj_B+m_Bj_A+m_Cj_D+m_Dj_C+
 (m_A+m_B)(m_C+m_D)-(j_A-j_B)(j_C-j_D),
\]
where indices in this display mean the four half charts. Replace B,D by unit slope-zero atoms, obtaining N_0=I_A+I_C+j_A+j_C+(m_A+1)(m_C+1)-j_Aj_C. The difference is at least m_A j_B+m_C j_D-j_Bj_D>=j_B, since every other added term is nonnegative. Let e_C=m_C-1. From j_A>=1/2-Delta_A, j_C>=1/2 and j_i<=1, it follows that
\[
 N_0\ge61/12-\Delta_A+2e_C-\Delta_C/2.
\]
As a-1-log a >=(1-a)^2/2 and d_C>=1/2, Delta_C<=2e_C and e_C>=(1-x/y)^2/4. Moreover Delta_A<=y^2 and j_B>=j_0(y)=y^2/2+y log(1/y). Since y<=1/2 implies y<=log(1/y), this yields the **strict quantitative gap**
\[
 36(|Z_z|-A)\ \ge\ \tfrac12 y\log(1/y)+\tfrac14(1-x/y)^2. \tag{Q1}
\]
It follows that any sequence minimizing local zonoid area must approach a corner along its diagonal. For x=y=t->0 the two positive half laws are exactly uniform; the two negative laws have m->1 and j->0. They converge weakly to unit atoms at slope zero. Consequently Z_z->Z_* in Hausdorff distance, whose exact area is A: the two same-chart uniform interactions total 1/3, the same-chart uniform-atom interactions total 1, the cross-chart interaction is 4-1/4. This proves the matching infimum 36A=61/12 and identifies the limit body. For example its finite m midpoint zonotopes have exact areas (61/12-1/(3m^2))/36.

There is also a uniform modulus. For any convex K of diameter D, the function s->w_K(u_s) in either slope chart is Lipschitz with constant D, since w_K is the support function of K-K. For a>=1/2, |f_{a,d}-1| has integral O((1-a)^2): its tail is decreasing, its maximum there is 1/a, and its minimum is at least a. If x/y>=1/2 and y is small, the A and C laws thus differ from uniform by total variation O((1-x/y)^2+y^2). The B,D parameters have a comparable to y and d<=y, giving m-1 and j both O(y log(1/y)). Replacing their width integrals by their values at zero costs O(D((m-1)+j)). Hence
\[
 |F_z(K)-F_*(K)|\le C D\{y\log(1/y)+(1-x/y)^2\}. \tag{Q2}
\]
Here F_* is the mixed functional with Z_*. In particular after (Q1) the right-hand side is O(D(|Z_z|-A)). All statements extend to reflected/swapped corner coordinates. No assertion of uniform continuity of the line density on the entire closed square is needed.

## 2. Interior approximation and global diameter bound

We record exact uniform estimates from the line law, to specify the dependencies of the new rates. If z is at distance >=delta from all sides and K is within radius R<delta/8 of z, then
\[
 |\mu(K)-F_z(K)|\le C R^2/\delta. \tag{Q3}
\]
Indeed for s<delta/2 the density is constant throughout the offset interval. For s>=delta/2 its smooth slope is bounded by s^-2; jumps across b=0 or b=1-s have height <=1/s. For a crossing of b=0, integrate 1/s over |y-sx|<=2R to get at most log((y+2R)/(y-2R))=O(R/y); the other boundary is reflected. Multiplying the integrated oscillation by projection width O(R) proves the estimate. The two-chart law also gives a two-hit bound for bodies of diameter O(r) centered at distance d>>r, if both centers are at least delta from the boundary and r<<delta:
\[
 \mu(K_i,K_j)\le C r^2/(\delta d). \tag{Q4}
\]
In each chart the offset intersection requires slopes in an interval of length O(r/d) if the relevant coordinate difference is >=d/2, and is impossible otherwise. The offset length is O(r), and density is O(1/delta) (constant at very small slopes).

For completeness the coarse robust-separator estimate needed below holds for all p,q in the square at distance L: a set of lines of probability >=L/4096 separates them with perpendicular margins >=L/512. Reflect/swap their midpoint to 0<=m_x<=m_y<=1/2. Then m_y>=L/(2 sqrt(2)); for 0<=s<=1/4 the midpoint offset lies at least 3L/(8 sqrt(2)) from 0 and >=1/4 from 1-s. Slopes with |dy-s dx|>=L/64 occupy measure >=3/16 (if |dx|>=L/2, the excluded interval has length <=1/16; otherwise all qualify). Offsets within L/256 of midpoint give the stated margins and probability under the constant density 1/6. Thus mu(K)>=diam(K)/4096 for positive-area convex K. Applying the margin estimate to a lattice approximation of every pair of points at distance >=t, with mesh at most t/8192, shows for maximum diameter D_n that
\[
 P(D_n>=t)\le C t^{-4}e^{-nt/8192},\quad 0<t<=1. \tag{Q5}
\]
Choose fixed L large enough that P(D_n>L r_n)=O(n^{-B}) for any preassigned finite B. All later constants may depend on L, and the same choice works for all large n.

## 3. Quantitative lower bound (near-diagonal shrinking patch)

Set h=log n, t=h^{-2}. Take a square of centers [t,t+t^2]^2. All centers are at least t from the boundary, and in sorted corner coordinates y=O(t), 1-x/y=O(t). Thus (Q2) gives F_z(W)=2+O(t log(1/t))=2+o(ell_n); note |W|=a* and F_*(W)=2. Put K_i=z_i+r_n(1-C_1 ell_n)W, using grid spacing h^12/n inside the patch. There are at least c n^2/h^32 centers for large n, since the side length is h^-4. By (Q3) and r_n/t->0,
\[
 p_i=\mu(K_i)\le [2-(2C_1-1)\ell_n]r_n,\quad
 np_i^2=o(1).
\]
Consequently each void event has probability >=c n^-2 h^{2C_1-1}. If X counts empty bodies, choose C_1>=24, so EX>=c h^15. For distinct centers, (Q4) yields n p_ij<=C h^{-8}, uniformly. The fixed-n identity
\[
 \frac{P(E_i\cap E_j)}{P(E_i)P(E_j)}
 =\left(1+\frac{p_{ij}-p_ip_j}{(1-p_i)(1-p_j)}\right)^n
 \le e^{2np_{ij}}
\]
gives Var(X)/(EX)^2<=C h^-8+1/EX. Chebyshev and containment of an unhit convex body in a closed cell now imply
\[
 P(M_n/r_n^2<a_*-C_2\ell_n)\le C(\log n)^{-8}. \tag{Q6}
\]
This construction uses neither Poissonization nor a fixed patch away from the minimizing corner. The logarithmic loss accounts explicitly for patch volume, grid separation and pair dependence.

## 4. Economical inscribed templates: an elementary entropy improvement

A convex polygon K of diameter <=Lr and area >=a_0 r^2 (a_0>0 fixed) has perimeter P<=4Lr, since the coordinate total variations around its boundary are twice its horizontal and vertical widths. It has an inscribed disk of radius >=a_0 r/(6L): take a diameter segment of length l, find a point at height at least |K|/(2l), and use the triangle inradius 2 area/perimeter.

For any integer m>=3, mark m points equally spaced by perimeter length, and take their convex hull P_m. The area loss satisfies
\[
 |K|-|P_m|\le\frac{\pi P^2}{2m^2}. \tag{Q7}
\]
Here is a direct proof valid for polygons of arbitrary numbers of sides. Cut the boundary at the marked points. For one arc of length s=P/m, let e_1,...,e_k be its consecutive edge displacements and theta its internal total turning angle. Its signed cap area (close by the chord) is (1/2)sum_{i<j}det(e_i,e_j). Every absolute determinant is <=theta |e_i||e_j|, by sin u<=u and monotone turning. Thus its absolute area is <=theta s^2/4. The arc turning angles sum to at most 2pi; summing the cap identities gives (Q7), also if a marker lies in the interior of a side. This avoids any smoothness or bounded number of sides.

Use a square lattice in Q of mesh b=1/ceil(1/(eps r)) (eps small). Contract K about the disk center by ratio 1-tau, tau=sqrt(2)b/r_in=O(eps), so each contracted point is at least sqrt(2)b from the complement of K. Choose m=ceil(eps^-1/2)+3 marked points on this contracted polygon and round each to a lattice vertex within sqrt(2)b. All rounded points belong to K. Their hull H satisfies
\[
 H\subset K,\quad |K|-|H|\le C\varepsilon r^2,\quad d_H(H,K)\le C\sqrt{\varepsilon}r. \tag{Q8}
\]
Indeed contraction costs O(eps r^2), (Q7) costs O(r^2/m^2), and the rounded/unrounded marked hulls are within sqrt(2)b. For the latter area comparison, the parallel-body bound |H+rho B|<=|H|+4Lr rho+pi rho^2 holds by the elementary planar Steiner formula, including degenerate hulls; take rho=sqrt(2)b. For the Hausdorff estimate every point on a perimeter arc is at distance <=P/m from a marked point, and the entire convex hull is therefore in their hull plus that disk. Add contraction and rounding. These estimates are uniform in K.

Anchor H at one rounded vertex; all the other vertices are within Lr. Since b>=eps r/2 for small eps r, there are <=C eps^-2 possible offsets per vertex, and <=(C eps^-2)^m ordered templates at each anchor. Thus the log template multiplicity per anchor is
\[
 O(\varepsilon^{-1/2}\log(1/\varepsilon)). \tag{Q9}
\]
This improves the all-subsets lattice encoding O(eps^-2) in the leading-constant argument. The improved entropy is the reason for the power 2/3 in the upper error.

## 5. Upper tail, forbidden local costs, and boundary strips

Take r=r_n, eps=eps_n, a_0=a*/4, L as in (Q5). For large n, every cell with area >=(a*/2)r^2 and diameter <=Lr has a template H with area >=a_0 r^2 by (Q8). The total number of anchors is O((eps r)^-2). Write h=log n. Then eps^-1/2 log(1/eps)=O(eps h), and log(1/eps)=o(eps h). In particular the log number of templates is at most 2h+C_3 eps h. The numerical constant C_3 depends on L and the lattice construction, but not on the eventual cost cutoff.

Choose fixed 0<beta<alpha<1 sufficiently close to one that 2(1-beta)<sqrt(a_0)/4096. Let delta=n^-alpha and eta=n^-beta. Interior anchors are at distance >=delta from every side. For such H, (Q3) gives
\[
 n\mu(H)=h F_z(H/r)+O(n r^2/\delta)
       =h F_z(H/r)+o(1).
\]
All interior templates with F_z(H/r)>=2+C_4 eps therefore have total survival probability <=exp(-c eps h), by choosing C_4>C_3+2. No condition on their shapes is needed.

For a corner anchor (both orthogonal side distances <=eta), the number of anchors is O((eta/(eps r)+1)^2) and log per-anchor multiplicity is o(h). The separator bound implies n mu(H)>=sqrt(a_0)h/4096. Thus their total survival is O(n^-c0) for some c0>0. For a remaining noninterior anchor reflect/swap to z=(x,y) with eta<x<=1/2, 0<=y<delta. Every (u,v) in H has eta/2<=u<=0.6, 0<=v<=2delta for large n. For 8delta/eta<=s<=min(1/4,a_0/(2L^2)), every offset b=v-su is negative, b>-s, and D_s(b)>=0.4/s. If horizontal/vertical widths are W_h,T, then W_h<=Lr and T>=a_0r/L; projected width is >=T-sW_h>=T/2. Hence n mu(H)>=c h^2 by integrating 1/s. This beats all template counts. The cases exhaust all anchors.

Combining, except on an event of probability
\[
 O(e^{-c\varepsilon_n\log n}+n^{-c_0}+n^{-B}), \tag{Q10}
\]
every cell with area >=(a*/2)r_n^2 has an interior anchor and its constructed H satisfies F_z(H/r_n)<=2+C_4 eps_n; D_n<=Lr_n also holds. In fact (Q10) controls all surviving templates of area >=a_0 r^2 with the prescribed diameter, not just the selected ones. By the local isoperimetric inequality and |Z_z|>=A,
\[
 |H|/r_n^2\le (2+C_4\varepsilon_n)^2/(4A).
\]
Using (Q8) proves the upper bound M_n/r_n^2<=a*+C_5 eps_n on the good event.

For any cell K with |K|/r_n^2>=a*-C_0 eps_n, the same event gives |H|/r_n^2>=a*-C_6 eps_n. The inequality for F_z now yields |Z_z|-A=O(eps_n). From (Q1), y log(1/y)=O(eps_n), hence y=O(eps_n/log(1/eps_n)) and 1-x/y=O(sqrt(eps_n)). Since z is interior at distance >=delta>>r_n and K has diameter <=Lr_n, the same rates hold for every point of K, in the same corner coordinates; the relative coordinate perturbation is O(r_n/delta)=o(eps_n). Thus boundary cells do not compete at this near-maximum scale.

## 6. Quantitative anisotropic shape stability

For the selected near-optimal H, (Q2) and (Q10) imply F_*(H/r_n)<=2+C eps_n. Because H and K are close only at O(sqrt(eps)) in Hausdorff by (Q8), using this estimate directly on K would lose an exponent. Instead apply the following planar stability lemma to H and then use (Q8).

**Lemma.** For a fixed positive-area planar convex body Z, put A_Z=|Z|. For any convex body P, t=F_Z(P)/(2A_Z) and Delta=t^2 A_Z-|P|>=0, where F_Z is twice the mixed area. Then
\[
 \inf_v d_H(P-v,tZ)\le C_Z\sqrt{\Delta}.
\]
Proof: use the periodic support function h_P(theta), with h'_P interpreted weakly. The classical area formula is B(h_P,h_P)=|P|, where B(f,g)=(1/2)integral_0^{2pi}(fg-f'g'). Polarizing gives F_Z(P)=2B(h_P,h_Z). One can obtain the identity first for smooth strictly convex support functions from the parametrization h u+h' u', whose oriented area is (1/2)integral(h^2-h'^2); arbitrary convex bodies follow by angular smoothing (averages of rotated convex bodies) and adding a vanishing disk, with uniform and H^1 convergence of support functions. Remove first harmonics by translations; these harmonics are exactly the kernel of B. Write h_Z=b+g with b its mean and g supported on Fourier modes |k|>=2. Write f=h_P-t h_Z after removal of its first harmonics, f=a+u. On the high modes let ||u||_-^2=(1/2)integral(u'^2-u^2), a positive norm controlling H^1 by the Fourier inequality k^2>=4. Orthogonality B(f,h_Z)=0 implies pi a b=<u,g>_-. Since A_Z=pi b^2-||g||_-^2>0,
\[
 \pi a^2\le (1-A_Z/(\pi b^2))||u||_-^2,\qquad
 -B(f,f)\ge [A_Z/(\pi b^2)]||u||_-^2.
\]
Also -B(f,f)=Delta by the choice of t. Thus ||f||_{H^1}<=C_Z sqrt(Delta), and the one-dimensional Sobolev bound (or Cauchy--Schwarz on the Fourier coefficients) yields ||f||_infty<=C_Z sqrt(Delta). Uniform distance of support functions is the Hausdorff distance. This proves the lemma including the translation freedom.

Apply it to P=H/r_n, Z=Z_*: isoperimetry and the area lower bound give F_*(P)>=2-O(eps_n), so t=1/A+O(eps_n), and Delta=O(eps_n). Therefore d_H(P-v,W)=O(sqrt(eps_n)). Use (Q8) for K to obtain the asserted rate for every near-optimal cell. This explicit limiting body is not a disk; for instance it has straight sides arising from the two axial atoms. The stability argument does not require differentiability or strict convexity of Z_*.

## 7. Almost-sure interpolation and moment bounds

Let n_j=floor(exp(sqrt(j))) for sufficiently large j, ignoring repeated integers if any. From (Q6),(Q10) the failure probabilities on this subsequence are summable: log n_j is asymptotic to sqrt(j), and eps_{n_j} log n_j grows as a positive power of j. Borel--Cantelli gives all claimed inequalities and near-optimal-cell conclusions eventually on the subsequence. Since M_n is nonincreasing under the nested iid coupling and n_{j+1}/n_j=1+O(1/log n_j), the ratios r_{n_{j+1}}/r_{n_j}=1+O(1/log n_j). Squeezing M_n between the two adjacent subsequence values proves the stated almost-sure scalar bounds at every n; 1/log n=o(ell_n).

To transfer localization and shape, each cell at n_j<=n<n_{j+1} is contained in some closed cell at n_j. A near-optimal child at n has a parent with area at least (a*-C'_0 eps_{n_j})r_{n_j}^2. The parent satisfies the location estimates and diameter bound, so the child inherits location and corner coordinates. For the shape, their scaled areas differ by O(eps_n) using the parent upper and child lower bounds. If compact convex bodies P' subset P have diameters bounded, P contains a disk of radius >=c>0, and |P|-|P'|<=eta, then d_H(P,P')<=C sqrt(eta). To see this choose a point p in P of distance d=d_H(P,P') from P', and a unit supporting separator u with u.p-h_{P'}(u)=d. The homothetic copy p+lambda(B_c-p) of the interior disk B_c is inside P and strictly beyond that supporting line for lambda=d/(2D') where D' bounds all distances from p to B_c (if necessary use a larger fixed D'); its area pi c^2 lambda^2 is lost from P'. Thus eta>=c' d^2. Apply this to parent and child in units r_{n_j}; area and diameter bounds ensure a uniform interior disk by Section 4. The scale ratio contributes only O(1/log n). This proves the asserted all-n shape rate. The same proof holds for fixed C_0; choosing a countable increasing set of constants also makes the event simultaneous for every fixed C_0.

Finally, on D_n<=Lr_n the normalized maximum is bounded by L^2. On the intersection of this event with (Q6),(Q10) the absolute error is O(eps_n), since ell_n<=eps_n. For any fixed p choose B>2p+2 in (Q5); outside D_n<=Lr_n the error is O(r_n^-2), giving negligible pth-moment contribution. The other failure probabilities are O(h^-8)+superpolynomial in h. For p arbitrarily large, replace the grid spacing h^12/n in Section 3 by h^k/n with k>p+10, and choose C_1>k+p+10 so EX grows faster than h^p; then (Q6) has exponent at least p+2. These constants may depend on p and the lower margin is still O_p(ell_n). The exceptional contribution is o(eps_n^p). This establishes the L^p rate as stated.

## Scope and reproducibility

The main new obligations are the quantitative local gap (Q1), logarithmically shrinking lower patch with explicit dependence control (Q6), perimeter-cap entropy bound (Q7)--(Q9), quantitative limit-shape stability and the monotone almost-sure interpolation. The analytic proofs are independent of floating-point checks. The accompanying standalone diagnostic (if present in the test branch) checks exact rational limiting zonotope areas, the determinant cap identity, and sampled numerical local gap inequalities; it cannot establish the continuum proof or external novelty. No Lean end-to-end formalization is claimed. Remaining question: sharp second-order asymptotics, corner/diagonal scaling distribution, and possible extreme-value limit law; the present upper and lower error rates do not match.
