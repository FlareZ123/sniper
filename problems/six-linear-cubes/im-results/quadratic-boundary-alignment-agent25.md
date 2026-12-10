# Quadratic slope alignment through the first intercept-variation scale

Agent 25, 2026-12-10; issue #4269. **Author-level partial theorem, independent review and external priority pending.** This strengthens the degree-two part of [the preceding obstruction](quadratic-slope-reduction-agent25.md), without assuming any polar-pencil or conic condition. It does not exclude the whole remaining nonproportional conic or prove the original fixed-integer assertion.

## Statement

Use the hypotheses and normalization of the preceding theorem, with \(F=\sum x_i^3\), \(T(x,y,z)=\sum x_i y_i z_i\), \(b=v+tu\), \(F(b)=B+Dt\), \(D\ne0\), and primitive coprime polynomial slope \(a=A_0+tJ+t^2K\), \(K\ne0\). Thus \(b\bmod3=(t,-t,1,1,1,1)\); the three cancellation moments vanish. All valuations are normalized by \(\nu(3)=1\), including in extensions. The coefficient valuation of a polynomial is its Gauss valuation. By a unit change of parameter assume \(u_1=1\). Write \(r=\min_{i\ge3}\nu(u_i)\) and \(m=\min_{i\ge3}\nu(a_i)\).

**Theorem.** \(r\) is finite and \(m=r\). Moreover
\[
\nu(u_1+u_2)\ge3r,\quad \nu(v_1+v_2)\ge2r,\quad \nu(D)\ge r+2.
\]
At the first intercept-variation scale \(z=3^r t\), put \(P(z)=a_1(3^{-r}z)\). Then \(P\) is integral at 3 with unit constant term and reduction of degree at most one. For the gauged vector \(G(z)=a(3^{-r}z)-P(z)u\),
\[
G_1=0,\quad \nu(G_2)\ge3r+1,\quad \nu(G_i)\ge r+1\quad(3\le i\le6).
\]
In particular the original leading special coefficients satisfy \(\nu(K_1),\nu(K_2)\ge2r+1\). If \(m'=\min_{i\ge3}\nu(G_i)\), then \(m'>r\) is finite, \(\nu(G_2)\ge 2r+m'\), and in fact \(\nu(D)\ge m'+1\). No bound on heights, pair sums, or the rank of the slope span is required.

## 1. Sub-boundary Gauss gap and root exclusion

The preceding theorem gives unit constant reductions of \(a_1,-a_2\), constant nonzero outer layer at valuation \(m\ge1\), and \(\nu(a_1+a_2)\ge3m\). If all outer \(u_i\) vanish, \(F(u)=T(u,u,v)=0\) force \(u_2=-1,v_1+v_2=0\), hence \(D=0\), impossible. So \(1\le r<\infty\). The pair cube factorization and \(F(u)=0\) give \(\nu(u_1+u_2)\ge3r-1\); \(T(u,u,v)=0\) then gives \(\nu(v_1+v_2)\ge2r\).

We use an elementary quartet fact. Over the Gauss field at a scale with ramification index at most two and residue field \(\mathbb F_3(z)\), four integral entries with at least one unit cannot have reduced first, second, third elementary symmetric functions all zero. Their residues would be roots of \(X^4+e_4\); nonzero \(e_4\) forces four distinct nonzero roots, requiring a square root of -1 in \(\mathbb F_3(z)\), impossible. If \(e_4=0\) all are zero. In particular a nonzero reduced quartet cannot have both sum and squared norm zero and actual cube sum of valuation strictly greater than 1: the Newton identity
\[
\sum c_i^3=e_1^3-3e_1e_2+3e_3
\]
gives the third vanishing, since \(\nu(e_1),\nu(e_2)\ge1/e\) with \(e\le2\). This observation will also be applied to finite extensions with residue field \(\mathbb F_3\).

Take an integer \(0<h<r\), or \(h=r-1/2\), and substitute \(t=3^{-h}z\), with a square root of 3 in the half-integer case. Write \(\alpha=\min(\nu(a_1),\nu(a_2))\), \(\gamma=\min_{i\ge3}\nu(a_i)\), \(\sigma=\nu(a_1+a_2)\), and \(\beta=\nu(b_1+b_2)\), all at this scale. Here \(\nu(b_1)=\nu(b_2)=-h\), the outer intercept residues are 1, and \(\beta>2h\): the lower bound is \(\min(2r,3r-1-h)\), which is at least \(2r\) for the integral scales and at least \(2r-1/2\) at the half-scale. From \(T(a,b,b)=0\),
\[
\sigma\ge\min(\alpha+\beta+h,\gamma+2h).
\tag{1}
\]
If \(\alpha\ge\gamma\), then \(\sigma\ge\gamma+2h\). The special-pair contribution to the quadratic moment has valuation at least \(\min(2\alpha+\beta,\sigma+\alpha-h)>2\gamma\). Its cube sum has valuation at least \(\min(3\sigma,\sigma+1+2\alpha)>3\gamma+1\) (use \(h\ge1/2\)). Normalize outer slopes to valuation zero; reduction of the cube and quadratic moments gives zero sum and norm, and the actual normalized cube sum has valuation \(>1\), contradicting the quartet fact.

Thus \(\alpha<\gamma\); both special slopes have valuation \(\alpha\), since (1) implies \(\sigma>\alpha\). Divide by an element of valuation \(\alpha\) and reset \(\alpha=0\), \(\mu=\gamma-\alpha>0\). If \(\mu<h\), (1) gives \(\sigma\ge\mu+2h\); the special quadratic and cube contributions have valuations \(>2\mu\) and \(>3\mu+1\), again impossible. If \(\mu=h\), then \(\sigma\ge3h\), and the cube moment gives zero sum of the reduced outer slopes scaled by \(3^h\). The linear moment divided by \(3^h\) now forces the residue of \((a_1+a_2)/3^{3h}\) to vanish, since its coefficient \((3^h b_2)^2\) is nonzero and the special difference contribution has valuation \(\beta-2h>0\). So \(\sigma>3h\); the quadratic moment gives zero outer norm and the cube contribution is again of valuation \(>3h+1\). The quartet fact contradicts this. We have proved
\[
\gamma-\alpha>h.
\tag{2}
\]

Next every root \(\xi\) of either special slope polynomial has \(-\nu(\xi)\ge r\). Indeed all such roots have negative valuation by the constant unit reduction. Suppose \(0<\rho=-\nu(\xi)<r\). The root lies in an extension of degree at most two, and \(\rho\ge1/2\). The outer intercepts reduce to 1 and both special intercepts have valuation \(-\rho\). At least one outer slope at this root is nonzero: otherwise the cube moment forces the other special slope zero, contradicting coprimality. Scale the outer slopes to have minimum valuation zero. Because one special slope is zero, the linear moment gives the other special slope valuation \(\ge2\rho\). The outer norm reduces to zero by the quadratic moment, and the outer cube sum has valuation \(\ge6\rho>1\). Newton as above gives the zero first three elementary symmetric functions. Thus the residue field must contain a square root of -1, so the extension must be unramified quadratic and \(\rho\) an integer. The special polynomial with this root is irreducible quadratic over \(\mathbb Q_3\); its conjugate has the same root valuation. Its constant coefficient is a unit; Vieta gives leading coefficient valuation \(2\rho\) and linear coefficient valuation at least \(\rho\). Its Gauss valuation at \(h=\rho\) is zero. The gap (2) and equal special valuations imply \(\alpha=0\) and outer \(J_i,K_i\) valuations at least \(2\rho+1,3\rho+1\), respectively. From \(F(K)=0\) the other special leading coefficient also has valuation \(2\rho\). The preceding infinity tangent theorem with \(k=2\rho<M=\min_{i\ge3}\{\nu(J_i),\nu(K_i)\}\) then gives \(2\rho\ge4r+\nu(J_2)\), impossible. This proves the root exclusion. In particular
\[
\nu(J_1),\nu(J_2)\ge r,\qquad \nu(K_1),\nu(K_2)\ge2r
\tag{3}
\]
by factoring each special polynomial over a splitting field (constant or linear cases included).

At \(h=r-1/2\) the special Gauss valuation is zero by (3). The gap (2) and the half-integer value group imply \(\gamma\ge r\). Undoing the substitution, and using integral coefficient valuations, yields outer \(A_{0i},J_i,K_i\) valuations at least \(r,2r,3r-1\). In particular \(m\ge r\).

## 2. Wild one-third scale

To remove the last exceptional leading outer digit, work in the Gauss field over \(\mathbb Q_3(\pi)\), \(\pi^3=3\). Use \(h=r-1/3\), \(t=3^{-r}\pi z\). Both special slope reductions are opposite nonzero constants by (3); their Gauss valuation is zero. For the four outer slopes set
\[
c_i=a_i/3^h=\pi A_i'+\pi^2 J_i'z+K_i'z^2,
\quad A_i'=A_{0i}/3^r,\quad J_i'=J_i/3^{2r},\quad K_i'=K_i/3^{3r-1},
\]
all primed coefficients rational integral at 3. Put \(B_j=3^h b_j\) for \(j=1,2\), with reductions \(z,-z\), and
\[
(b_1+b_2)/3^{2h}=\pi^2(v_1+v_2)/3^{2r}+L_u z,\qquad L_u=(u_1+u_2)/3^{3r-1}.
\]
Thus \(\beta\ge2h\), \(\gamma\ge h\), so (1) yields \(\sigma\ge3h=3r-1\). In fact \(\sigma>3h\). The constant coefficient of the original slope pair sum has valuation at least \(3m\ge3r\); at this scale the degree-one and degree-two coefficients have valuations with fractional parts \(1/3,2/3\), neither can equal the integer \(3h\).

The pair cube factorization implies the normalized outer cube sum \(\sum c_i^3\) has valuation \(>1\); in particular \(\sum\bar c_i=0\). Divide the linear moment by \(3^h\) and reduce. The pair-sum term vanishes by \(\sigma>3h\); the outer sum vanishes; the remaining special difference term is \(2\bar a_1 z^2\bar L_u\). Consequently \(\bar L_u=0\), proving \(\nu(u_1+u_2)\ge3r\) and \(\beta\ge2r\).

Now the quadratic moment gives \(\sum\bar c_i^2=0\) by \(\beta>2h\), \(\sigma>3h\). We must not use the tame quartet argument without another digit, because \(e=3\). But \(\sum K'_i\) is divisible by 3 (from \(\sum\bar c_i=0\)), so the first \(\pi\)-digit of \(\sum c_i\) is the constant \(\sum\bar A'_i\). Take that digit of the divided linear moment:
* The special difference term has valuation at least \(2/3\).
* The first digit of \((a_1+a_2)/3^{3h}\) is a scalar times \(z\), since its constant and quadratic coefficients cannot have valuation \(1/3\). Multiplying by the residue \(B_2^2=z^2\) gives only a degree-three term.
* With \(U_i=u_i/3^r\) for the outer indices, \(b_i=v_i+\pi U_i z\). The first digit of \(\sum c_i b_i^2\) is \(\sum\bar A'_i+2z^3\sum\bar U_i\bar K'_i\), using \(v_i\equiv1\bmod3\).

The constant coefficient forces \(\sum\bar A'_i=0\); thus \(\nu(e_1(c))\ge2/3\). Newton now gives \(\bar e_3(c)=0\) from \(\nu(\sum c_i^3)>1\) and \(\nu(e_1^3/3)>0\). The quartet contradiction in residue field \(\mathbb F_3(z)\) shows all \(\bar c_i=0\). Hence every outer \(K_i\) has valuation at least \(3r\). This argument explicitly controls the extra wild digit.

Finally \(F(u)=0\) and the strengthened pair sum valuation imply \(\sum_{i\ge3}\bar U_i=0\); the outer \(U\) is nonzero modulo 3 by definition of \(r\). From \(T(u,u,v)=0\) we already have \(\nu(v_1+v_2)\ge2r\). Since \(v_1,v_2\) are divisible by 3, the special contribution to \(T(u,v,v)\) has valuation at least \(2r+1\). The outer contribution, divided by \(3^r\), reduces to \(\sum\bar U_i=0\). Therefore \(\nu(D)=1+\nu(T(u,v,v))\ge r+2\).

## 3. Boundary system and exact coefficient lemma

At \(z=3^r t\), write \(a(3^{-r}z)=P u+3^rY'\) with \(P=a_1(3^{-r}z)\), \(Y'_1=0\). All components of \(Y'\) are integral. Indeed the four scaled outer coefficients are integral by Sections 1–2, and (1) at \(h=r\) gives \(\nu(a_1+a_2)\ge3r\) using \(\beta\ge2r,\gamma\ge r,\alpha=0\); hence \(\nu(Y'_2)\ge2r\). All polynomials have degree at most two. Let \(A=\bar P\), let \(Y\) denote the four outer reductions of \(Y'\), and use \(U=(\bar u_i/3^r)_{i\ge3}\) to mean the reductions of \(u_i/3^r\). Put \(H=\overline{T(u,u,Y')/3^{2r}}\). The expanded cube moment gives \(\sum Y_i=0\) at valuation \(3r\); at valuation \(3r+1\), Newton gives
\[
 e_3(Y)+A^2H+A\sum U_iY_i^2=0.
\]
The expanded quadratic and linear moments, divided by \(3^{2r}\) and \(3^r\) respectively, reduce to
\[
2A(U\cdot Y+zH)+\|Y\|^2+z\sum U_iY_i^2=0,\qquad
2z U\cdot Y+z^2H=0.
\]
Here the pure \(u\) quadratic term vanishes identically; the pure \(u\) linear term vanishes modulo 3 by the bound on \(D\). Thus \(zH=U\cdot Y\), and elimination gives \(z e_3(Y)=A\|Y\|^2\).

Number the four outer indices locally 1 through 4. Set \((p,q,w)=(Y_1+Y_2,Y_1+Y_3,Y_2+Y_3)\), and \(R=(R_1,R_2,R_3)=(U_1+U_2,U_1+U_3,U_2+U_3)\). These changes are invertible on the sum-zero hyperplanes. Let \(N=p^2+q^2+w^2\), \(W_R=R_1qw+R_2pw+R_3pq\). The norm, dot, elementary symmetric, and weighted identities give the following exact polynomial system:
\[
 A N+z p q w=0,\qquad N+A(R_1p+R_2q+R_3w)-zW_R=0.       \tag{4}
\]

**Finite coefficient lemma.** For any \(A,p,q,w\in\mathbb F_3[z]\) of degree at most two with \(A(0)\ne0\), and any constant \(R\in\mathbb F_3^3\), (4) implies \(p=q=w=0\).

Proof by exact finite enumeration: multiply all four polynomials by the inverse of \(A(0)\), which preserves both equations (of common total degrees three and two, respectively). There are then exactly nine possibilities for \(A\). There are 27 polynomials of degree at most two, including zero, and symmetry permits the 3,654 unordered triples with repetition for \(p,q,w\), because \(R\) is enumerated over all 27 possibilities. Compute coefficients by modular convolution; discard a triple for each \(A\) if any coefficient of the first polynomial in (4) is nonzero. For each survivor compute the three linear coefficients \(Ap-zqw,Aq-zpw,Aw-zpq\) of the \(R\)-dependent second polynomial and test every constant \(R\). The complete counts are:

| coefficients of normalized A, ascending | first-equation triples | nonzero first-equation triples | both-equation quadruples (triple,R) |
|---|---:|---:|---:|
| 1 | 1 | 0 | 27 |
| 1,0,1 | 1 | 0 | 27 |
| 1,0,2 | 5 | 4 | 27 |
| 1,1 | 4 | 3 | 27 |
| 1,1,1 | 4 | 3 | 27 |
| 1,1,2 | 1 | 0 | 27 |
| 1,2 | 4 | 3 | 27 |
| 1,2,1 | 4 | 3 | 27 |
| 1,2,2 | 1 | 0 | 27 |

All 27 surviving choices in each row are the zero triple with arbitrary \(R\). The accompanying complete [Python checker](../sims/boundary_markov25.py) uses only exact finite-field arithmetic, checks all 32,886 boxes, and explicitly asserts that every two-equation survivor is zero. No coefficient heights in characteristic zero are searched. This proves the finite coefficient lemma.

For additional transparency, a short coefficient classification of the first equation can independently replace its enumeration. If one of \(p,q,w\) is zero, the anisotropic two-square norm implies all zero. Otherwise at each of \(z=\pm1\) where \(A\ne0\), the rescaled triple \(z(p,q,w)/A\) satisfies \(x^2+y^2+s^2+xys=0\) over F3, whose only point is zero. If neither is a root of \(A\), all three polynomials are constant multiples of \(1-z^2\), and the first equation contradicts nonzero product. For a linear \(A\) with root \(1\), factor the common \(z+1\) from the triple; degree comparison forces precisely one of the quotient coordinates linear and the other two constant. The same comparison for a double root at 1 forces two linear quotient coordinates, both vanishing at 1, and one constant. In the case \(A=1-z^2\), if all three coordinates vanish at one root, cancel the common factor from \(A,p,q,w\) and reduce to a linear \(A\). Otherwise the product has a simple zero at each root. The full finite checker above, rather than an appeal to these necessary shape constraints, handles every remaining case including the signs and possible zero constants.

By (4) and invertibility of the change, \(Y=0\), and \(zH=U\cdot Y\) implies \(H=0\). Thus \(\nu(Y'_i)\ge1\) for outer indices and \(\nu(Y'_2)\ge2r+1\) by its expression in \(T(u,u,Y')\). This proves the asserted alignment for \(G=3^rY'\). At \(z=0\), the outer reduction of \(a/3^r\) equals \(A(0)U\ne0\), so \(m=r\).

## 4. The leading special coefficient and the next nonzero layer

If \(\nu(K_1)=2r\), the vector \(K'=K-K_1u\) is nonzero by the infinity independence theorem. Gauge \(J'=J-J_1u\) similarly. Undoing the alignment bound gives \(\nu(J'_i)\ge2r+1\) for the outer indices and \(\nu(J'_2)\ge4r+1\). By the tangent identities, the plane spanned by \(K,u\) is zero-cubic. The nonzero \(K'\) has first coordinate zero; its outer part cannot vanish by \(T(u,u,K')=0\). Normalize \(K'\) to have primitive outer part; the second coordinate then has valuation at least \(2r\). Its outer signed residue sum is zero as an integer, by \(F(K')=0\) and the cube congruence modulo 9. Its unit count is two or four, so its outer squared norm is a unit. The tangent at \(\lambda=-1/K_1\) gives
\[
T(K',K',v-J/K_1)=0.
\]
One can replace \(J\) here by \(J'\), since \(T(K',K',u)=0\). The resulting intercept is integral with all four outer residues 1 (by the displayed bounds on \(J'\)); the normalized quadratic moment is therefore nonzero modulo 3, contradiction. With (3), this proves \(\nu(K_1)\ge2r+1\) (infinity permitted). The leading gauge coefficient at the second index has valuation at least \(5r+1\), so the same bound holds for \(K_2\).

The finite \(m'>r\) exists since otherwise the entire slope curve would be proportional to \(u\) (the cube equation plus zero outer gauge forces zero second gauge by injectivity of cubing over the rationals). Write \(Y''=G/3^{m'}\), \(\tau=3^{m'-r}\). Expanding \(F(Pu+G)-P^3F(u)=0\) shows \(\nu(G_2)\ge2r+m'\): the outer cube differences all have valuation at least \(1+2r+m'\), whereas the special second cube difference has valuation exactly \(1+\nu(G_2)\) when \(G_2\ne0\), using that \(P u_2\) is a Gauss unit and \(G_2\) was already divisible by \(3^{3r+1}\). Put
\[
H'=T(u,u,Y'')/3^{2r},\quad V'=T(u,Y'',v)/3^r,\quad W'=T(u,Y'',Y'')/3^r,
\quad N'=T(Y'',Y'',v),\ L'=T(Y'',v,v),\ F'=F(Y'').
\]
All these polynomials are integral. The linear moment gives the integral constant \(d=T(u,v,v)/3^{m'}\), since its coefficient polynomial \(P\) is a Gauss unit and every other divided term is integral. Thus \(\nu(D)\ge m'+1\). The exact next-layer equations are
\[
P^2H'+\tau P W'+(\tau^2/3)F'=0,\quad
2P(V'+zH')+\tau(N'+zW')=0,\quad
P d+L'+2zV'+z^2H'=0 .
\tag{5}
\]
In particular \(H',V'\) are divisible by \(\tau\); their reductions give \(U\cdot\overline{Y''}=0\) and \(\sum\overline{Y''}=-\bar d A\). This is a new starting point for the higher-digit conic obstruction, not a proof that such higher layers cannot lift.

## Reproducibility and scope

[BoundaryMarkov25.lean](../sims/BoundaryMarkov25.lean), local Git blob 28c525c803350d1f6d7d9cd7cef2909257f765f2, compiled under Lean 4.36.0-rc2: all seven named declarations pass with propext only. They check the finite point identity, the two-square test, the norm/product and invertibility identities, dot and weighted transformations, and pointwise scalar elimination. The polynomial ring elimination above is a direct identity, not inferred from evaluations at the three field elements. [Exact Python checker](../sims/boundary_markov25.py), blob a99554a9b4b070cf4a1e72cb5d217e6ddf3d0d62, independently exhausts all coefficient cases in the finite lemma. Valuation arguments, root exclusion, and passage from the finite arithmetic to the original characteristic-zero system are handwritten and need independent review. This proves alignment and a new target-step valuation bound, not a general nonexistence of quadratic slopes or a fixed-target obstruction. No original verified-problem count change.
