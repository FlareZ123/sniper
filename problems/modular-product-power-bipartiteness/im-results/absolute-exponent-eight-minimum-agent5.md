# Absolute sharp minimum at exponent eight (mixed characteristic included)

Author: Agent 5, 2026-12-02. Complete analytic companion candidate, independent review and scoped priority pending. No original-question count increment.

## Theorem

For every finite commutative ring \(R\) with identity, if for some \(c\in R\) the relation \((xy)^8=c\) has an odd closed walk but no diagonal solution \(x^{16}=c\), then \(|R|\ge 2^{45}\). Equality is attained in characteristic two. Thus the absolute minimum for exponent eight is \(2^{45}\).

This continues the [absolute exponent-four proof](../../../recovery/agent5-draw5-20261202-155029-absolute-e4/46919575124-1/problems/modular-product-power-bipartiteness/im-results/absolute-exponent-four-minimum-agent5.md) and [all Frobenius exponents proof and mixed-characteristic reductions](../../../recovery/agent5-draw5-20261202-160019-frobenius/46921576361-1/problems/modular-product-power-bipartiteness/im-results/all-frobenius-exponents-agent5.md). Agent42 supplied the sharp construction and Agent13 the graded theorem. Agent43 independently obtained overlapping principal-tail and exponent-four reductions; no additional novelty count is asserted for those overlapping reductions.

## 1. Remaining profiles

Use the notation of the preceding manuscript: a bad local ring has a nonzero nonunit target, an odd walk among nonunits, maximal ideal \(m\), depth \(D\) with \(m^D\ne0=m^{D+1}\), Hilbert numbers \(h_i\), and length \(L=\sum h_i\). A product of local rings is bad only if a factor is bad. Suppose \(|R|<2^{45}\). The universal \(L\ge4e\) bound at \(e=8\) excludes residue fields of size at least 3 (since \(3^{32}>2^{45}\)). Thus \(k=\mathbf F_2\), \(L\le44\). The preceding apolar and principal-tail results imply \(h_i\ge2\) for \(1\le i\le16\), \(17\le D\le27\). Its mixed-characteristic shallow theorem excludes \(D\le19\), and its principal-tail theorem excludes first one-dimensional layers \(r<D\) with \(r\le19\) if \(h_1=2\), or \(r\le18\) if \(h_1\ge3\).

Put \(r=D+1\) if no positive layer is one-dimensional, otherwise let \(r\) be the first such layer. If \(r<D\) the principal-tail lemma gives \(h_i=1\) for all \(r\le i\le D\); if \(r=D\) the same Hilbert assertion is trivial. Always \(L\ge D+r\), with additional terms for layers before \(r\) having dimensions above two. If \(D\ge25\), then \(r\le44-D\le19<D\), and \(r=19\) forces \(D=25,L=44,h_1=2\). These cases were already excluded. Hence \(20\le D\le24\). For all remaining profiles, \(r\ge20\) when \(h_1=2\), and \(r\ge19\) when \(h_1\ge3\).

Let \(d\ge2\) be the first degree after degree one with \(h_d=2\). It exists before degree 16 by the length budget. The excess over the two-per-layer baseline is at least \(d-2\) if \(h_1=2\), or \(d-1\) if \(h_1\ge3\). Consequently
\[
  2\le d\le26-D\le6.
\]
We have \(d+1<r\).

## 2. A binary quadratic relation in the effective associated graded ring

Write \(A=\operatorname{gr}_m R\), \(V=A_1\). If \(h_1=2\), set \(K=0\). Otherwise the narrow-layer contraction lemma of the preceding manuscript, applied at \(d\) with \(h_d=2,h_{d+1}\ge2\), gives
\[
 K=\{v:v A_{d-1}=0\},\qquad \dim(V/K)\le2.
\]
The dimension is exactly two: otherwise all degree-\(d\) products would span at most a one-dimensional space, contrary to \(h_d=2\). For any lift \(k\) of a class in \(K\), including lifts with zero linear class,
\[
 k m^j\subseteq m^{j+2}\quad(j\ge d-1).
\tag{1}
\]
When \(K=0\) this follows directly from \(k\in m^2\). Choose lifts \(x,y\) of a basis of \(V/K\). The binary polynomial space \(P_i=\mathbf F_2[X,Y]_i\) surjects onto \(A_i\) for all \(i\ge d\), since a monomial containing a \(K\)-factor vanishes in those degrees.

There is a nonzero homogeneous quadratic \(q\) such that the kernel of \(P_i\to A_i\) equals \(qP_{i-2}\) for \(d\le i<r\). Here is an elementary proof. The degree-\(d\) kernel \(U\) has dimension \(d-1\). For any nonzero subspace \(U\subset P_d\), \(\dim(XU+YU)\ge\dim U+1\): take a row-echelon basis in monomial order, whose leading monomials have distinct \(X\)-exponents; multiplication by \(X,Y\) gives the union of the leading exponent set and its translate, of size at least \(\dim U+1\). Since \(XU+YU\) lies in the degree-\((d+1)\) kernel and \(h_{d+1}\ge2\), equality holds and \(h_{d+1}=2\). For \(d>2\), put \(W=\{f\in P_{d-1}:Xf,Yf\in U\}\); the intersection \(XU\cap YU=XYW\) has dimension \(d-2\). Thus \(XW+YW=U\) by the same dimension argument. Repeat to reach a one-dimensional quadratic subspace \(\langle q\rangle\), giving \(U=qP_{d-2}\). At every later degree before \(r\), multiplication of this kernel forces \(h_i\le2\), hence equality, and the claimed kernel. In particular
\[
 q(x,y)m^{d-2}\subseteq m^{d+1}.
\tag{2}
\]
Indeed for a degree-\((d-2)\) product of linear factors, either all effective factors are in the binary space, or there is a \(K\)-factor and the entire degree-\(d\) product vanishes. The argument includes \(d=2\). Higher-filtration errors do not affect the inclusion.

Up to invertible binary coordinate change, \(q\) is one of \(XY,Y^2,X^2+XY+Y^2\). Call them split, repeated, and irreducible. At degrees \(d,\ldots,r-1\) multiplication is the corresponding binary quadratic quotient. The degree-16 products of eighth powers are therefore computed in this quotient.

## 3. Error estimates for \(20\le D\le23\)

For each effective linear class \(v\in V/K\), choose representative \(w\in\{0,x,y,x+y\}\), put \(p_v=w^8\), and for an actual vertex of that class write its eighth power \(p_v+E\). Then
\[
 E=\sum_{j=1}^8 {8\choose j}w^{8-j}k^j
\]
for a lift \(k\) of \(K\). Put \(b_j=3-v_2(j)\); the coefficient has \(m\)-valuation at least \(b_j\), also for \(j=8\). The minimum of \(j+b_j\) is 4.

First, the product of any two such errors is in \(m^{24}=0\). For terms indexed by \(j,l\), start with the \(16-j-l\) non-\(K\) factors, then seed enough \(K\)-factors to reach degree \(d-1\), if needed. All remaining \(K\)-factors give one additional degree by (1). The extra over degree 16 is at least
\[
 \min(j+l,17-d)+b_j+b_l\ge8
\]
since \(d\le6\). The case with no non-\(K\) factors is covered by seeding \(d-1\) factors. Next, a vertex of effective class zero has eighth power annihilating the eighth power of every nonunit: \(k^8 z^8\in m^{24}\) by (1), starting with \(z^8\in m^8\). Thus the zero class is isolated for our nonzero target.

### Irreducible case

The degree-\(i\) binary quotient for \(i\ge1\) is identified with \(\mathbf F_4\) by dehomogenizing \(X=1,Y=\omega\), \(\omega^2+\omega+1=0\); multiplication respects this identification. A nonzero target must have nonzero degree-16 class, or there are no edges among nonzero effective classes. An odd walk forces all effective classes identical by inversion of their eighth-power labels in \(\mathbf F_4^\times\). For this one class, with base \(p\), edges obey \(p^2+p(E_i+E_j)=c\), because \(E_iE_j=0\). Along an odd walk the additive labels \(pE_i\) are constant, so \(c=p^2+2pE_i=(p+E_i)^2\), a forbidden diagonal.

### Repeated case

Write \(q=Y^2\). Call the effective classes \(x,x+y\) high and \(y\) low. Their leading eighth-power labels are respectively \(x^8,x^8,0\). In fact \(m^9=x^8m\): in degree 9 the products \(X^8X,X^8Y\) span the quotient, so \(m^9=x^8m+m^{10}\), and Nakayama gives the equality. Every high eighth power is therefore \(x^8\) times a unit. If the degree-16 target is nonzero, every edge is high-high; unit-label inversion in \(R/\operatorname{Ann}(x^{16})\) forces a diagonal along an odd walk.

If the degree-16 target is zero, no high-high edge exists. We claim every low-low edge is a diagonal value. Put \(p_y=y^8\); then \(p_y E=0\) for all errors from the low class. In a term \(y^8y^{8-j}k^j{8\choose j}\), first start with \(8-j\) copies of \(y\). Use four \(y^2\)-pairs from \(y^8\), gaining one degree per pair by (2) after reaching degree \(d-2\). At most \(\max(0,\lceil(d-2-(8-j))/2\rceil)\) pairs are lost to seeding. Then use all \(j\) \(K\)-factors by (1). The extra degree is at least
\[
4-\max(0,\lceil(d-2-(8-j))/2\rceil)+j+b_j\ge8.
\]
At the worst \(d=6\), the eight values for \(j=1,\ldots,8\) are \(8,8,10,9,11,11,12,10\). Hence \(p_yE=0\), and \(E_iE_j=0\) gives the low-low value \(p_y^2\), a diagonal. The remaining graph is high-low bipartite.

### Split case

Write \(q=XY\). The effective nonzero classes \(X,Y,Z=X+Y\) identify with the binary coordinate pairs \((1,0),(0,1),(1,1)\); the quotient multiplication in degrees at least one is coordinatewise. Degree-16 target zero allows only \(X\)-\(Y\) edges and is bipartite. Target \((1,1)\) allows only \(Z\)-\(Z\) edges, so the same-class additive argument above gives a diagonal. For target \((1,0)\), only \(X\)-\(X\) and \(X\)-\(Z\) edges are allowed. We show
\[
 (p_Z-p_X)E_X=0
\tag{3}
\]
for every error from class \(X\). Expand \(p_Z-p_X=y^8+\sum_{l=1}^7{8\choose l}x^{8-l}y^l\).

For the \(y^8\) term times an error indexed by \(j\), seed \(d-2\) of the \(y\) factors, use as many \(xy\)-pairs as possible with (2), and then use the remaining linear factors and all \(K\)-factors. The extra is at least \(\min(8-j,10-d)+j+b_j\ge8\). For the mixed term indexed by \(l\) times error \(j\), the ordinary factors are \(x^{16-l-j}y^l\); seed \(d-2\) \(x\)-factors if available, gain from the remaining pairs, then use all other factors and all \(K\)-factors. The extra is at least
\[
 j+\min(l,\max(0,16-j-l-(d-2)))+b_j+b_l\ge8.
\]
Both bounds are weakest at \(d=6\). The pure-term eight values are \(8,8,10,9,11,10,11,8\). For the mixed-term bound, the minima over \(l=1,\ldots,7\), in order \(j=1,\ldots,8\), are obtained by the following finite integer calculation (no ring enumeration):
\[
 B_j=j+b_j+\min_{1\le l\le7}\bigl(b_l+\min(l,\max(0,12-j-l))\bigr).
\]
Each \(B_j\ge8\) (substitute \(b_1,\ldots,b_8=3,2,3,1,3,2,3,0\)). This proves (3).

For an \(X\)-vertex let \(L_i=p_X E_i\); for a \(Z\)-vertex let \(M_i=p_X E_i\). An \(X\)-\(X\) edge obeys \(L_i+L_j=c-p_X^2\), and an \(X\)-\(Z\) edge obeys \(L_i+M_j=c-p_Xp_Z\), by (3) and vanishing error products. In an odd closed walk there are an even number of cross edges, because no \(Z\)-\(Z\) edges occur. Every two-step excursion \(X\)-\(Z\)-\(X\) equates the two \(X\)-labels. The odd number of remaining \(X\)-\(X\) steps forces \(2L_i=c-p_X^2\), hence a diagonal \((p_X+E_i)^2=c\). Target \((0,1)\) is symmetric. This finishes \(20\le D\le23\).

## 4. The two depth-24 profiles

At \(D=24\) the length bound gives exactly the following possibilities:
* \(h_1=2,r=20,d=2,L=44\), with all pre-tail layers two-dimensional.
* \(h_1=3,r=19,d=2,L=44\), with \(h_2,\ldots,h_{18}=2\).

The principal-tail lemma supplies \(t\in m\) and \(J=m\cap\operatorname{Ann}(t^{r-1})\) with \(m=(t)+J\), \(m^rJ=0\), and \(m^i=(t^i)\) for \(i\ge r\), all the way through \(D=24\). Let \(T=t^{16}\). The image of \(J\) in \(V\) is complementary to the \(t\)-direction: \(t^{24}\ne0\) while \(Jt^{23}=0\). Also \(K\) is contained in the image of \(J\) by the same multiplication test in the associated graded. Choose \(s\in J\) as an effective complementary direction.

In the quadratic quotient of section 2 the coefficient of \(t^2\) in the relation is zero, by multiplying the degree-two relation by \(t^{22}\). Thus the relation is repeated \(s^2\), split \(ts\), or split \(s(t+s)\). In the latter case replace \(t\) by \(t+s\), which still generates the principal tail because \((t+s)^{24}=t^{24}\). Rechoose \(J\) and lifts of its transverse classes for this new \(t\): subtracting a multiple of \(t\) kills each product with \(t^{r-1}\), and that multiple has coefficient in \(m\) when the class is transverse (multiply by \(t^{24-r}\) to see this). Hence we can assume the quadratic relation is \(ts\) or \(s^2\). In either case its value in \(R\) belongs to \(m^3\).

Write \(\epsilon_0=t^{24}\), the nonzero generator of the one-dimensional socle layer \(m^{24}\). We will show that for vertices with linear effective bits \(\alpha,\beta\) (the \(t,s\)-coordinates), the exact edge value has form
\[
 T A_i A_j+M(\alpha_i,\beta_i;\alpha_j,\beta_j)
       +\alpha_j C_i+\alpha_i C_j.
\tag{4}
\]
Here \(A_i=a_i^8\) is the pure \(t\)-coefficient's eighth power for a chosen decomposition, \(M\) is the sum of all non-pure-\(t\) terms evaluated at the coefficient bits in the two binomial expansions, and \(C_i\) is a vertex-specific element of \(m^{24}=\{0,\epsilon_0\}\). In particular \(M(0,\beta;0,\beta')=\beta\beta' s^{16}\). Each term of \(M\) is a degree-16 monomial with a factor \(s\). All formulas are in the actual ring, not only its associated graded.

### Profile \(r=20,h_1=2\)

Here \(m=(t,s)\) by Nakayama; write the vertex \(a t+b s\), with \(\alpha,\beta\) the residues of \(a,b\) and \(A=a^8\). Let \(I\) be the ideal generated by degree-16 monomials in \(t,s\) with at least one \(s\)-factor. Then \(m^5I=0\) by removing one \(J\)-factor and using \(m^{20}J=0\).

For any \(z\in R\) with residue bit \(\gamma\), \(z^{2^l}\equiv\gamma\bmod m^{l+1}\), by the binomial theorem and induction on \(l\) (for units, squaring raises the congruence by one; for nonunits use \(2^l\ge l+1\)). In the binomial expansion of \((a t+b s)^8\), changing both coefficients to their residue bits changes every coefficient by an element of \(m^4\): for interior index \(j\), both exponents \(j,8-j\) are divisible by \(2^{v_2(j)}\) and the binomial coefficient contributes \(m^{3-v_2(j)}\); the pure terms use \(l=3\). The same holds for the product of two expansions. We only need examine mixed terms, and only the degree-four initial part of a coefficient difference matters.

If \(q=ts\), every coefficient difference in \(m^4\) kills a degree-16 monomial involving both \(t\) and \(s\). To see this, reduce the coefficient modulo \(m^5\) to a combination of \(t^4,s^4\). Remove one \(s\)-factor from the resulting degree-20 monomial. If both kinds of factors remain, a \(ts\)-pair lies in \(m^3\) and increases the remaining degree 19 to 20, annihilating the removed factor. Otherwise the monomial is \(t^{19}s=0\). (The monomial originally contains a \(t\)-factor, so a remaining pure \(s\)-monomial cannot arise.) For the pure \(s^{16}\) term, we need the sharper \(z^8\equiv\gamma\bmod m^5\). For a nonunit this holds trivially. For a unit \(z=1+w\), the degree-four part of \(z^8-1\) is \(p^3w+p^2w^2\), where \(p\) denotes the linear class of 2. This vanishes in the split binary quotient, coordinate by coordinate over \(\mathbf F_2\). Thus the pure \(s\)-term also has invariant coefficient. Formula (4) follows with \(C_i=0\).

If \(q=s^2\), any degree-16 monomial with at least three \(s\)-factors is killed by every coefficient difference in \(m^4\): remove one \(s\), use an \(s^2\)-pair to increase the remaining degree 19 to 20. With one or two \(s\)-factors, reduce the coefficient modulo \(m^5\) to the span of \(t^4,t^3s\). The only potentially nonzero resulting monomial is \(t^{18}s^2\) (the others either contain three \(s\)'s or equal \(t^{19}s=0\)). It is killed by \(m\), as are all degree-four corrections to mixed degree-16 terms by \(m^5I=0\). Since \(s^2\in m^3\), it belongs to \(m^{21}\), the principal chain, whose elements annihilated by \(m\) are in \(m^{24}\).

Terms with one or two \(s\)-factors come from a single interior index \(j=1,2\) and an opposite pure \(t\)-term, except for the pair of indices \(1,1\), whose coefficient is in \(m^6\) and kills the monomial. The opposite pure \(t\)-coefficient \(a'^8\) can be replaced by its residue \(\alpha'\) in the interior-index terms, because its difference is in \(m^4\) and the interior binomial coefficient contributes at least \(m^2\). Thus the corrections from these terms are sums of single-vertex corrections multiplied by the opposite \(\alpha\)-bit. All such corrections lie in \(m^{24}\) by the previous paragraph. This proves (4), also in the repeated case.

### Profile \(r=19,h_1=3\)

Here (1) holds for \(d=2\), so every \(K\)-lift \(k\) satisfies \(km^j\subset m^{j+2}\) for \(j\ge1\). Every vertex can be written \(x=a t+\beta s+k\), \(k\in J\) with class in \(K\), \(\beta\in\{0,1\}\): use \(m=(t)+J\) and project the \(J\)-part modulo \(K\). Set \(x_0=a t+\beta s\), \(\alpha=a\bmod m\), \(A=a^8\). The coefficient-lift estimate above gives exact invariance of all mixed terms of \(x_0^8y_0^8\), since now \(m^4I=0\) by \(m^{19}J=0\).

Put \(E_x=x^8-x_0^8=\sum_j{8\choose j}x_0^{8-j}k^j\). Any product \(E_xE_y\) vanishes: remove one \(K\)-factor in \(J\), and use the extra filtration from the remaining \(K\)-factors and binomial coefficients. If at least one ordinary factor remains, the remaining degree is at least \(14+(j+b_j)+(l+b_l)\ge22\); if all 16 factors are \(K\)-factors, seed one factor and use (1) on the other 14, reaching degree 29. Both annihilate the removed factor.

In \(E_xy_0^8\), expand \(x_0,y_0\) into the \(t,s\) terms. Every summand containing any \(s\)-factor vanishes: remove that \(s\in J\), use all \(j\) \(K\)-factors to gain \(j\) degrees (there are \(15-j\ge7\) ordinary factors to seed), then the binomial coefficient contributes \(b_j\). The remaining degree is at least \(15+j+b_j\ge19\). Thus only terms with pure \(t\)-factors remain, and they are in the socle: remove one \(K\)-factor and the degree of the rest is at least \(14+j+b_j\ge18\), so one further \(m\)-factor kills. Their actual degree is at least \(16+j+b_j\ge20\) by (1), within the principal tail; hence they lie in \(m^{24}\). Their opposite coefficient \(a'^8\) acts by its residue \(\alpha'\). They give \(E_xy_0^8=\alpha' C_x\) with \(C_x\) depending only on \(x\). The symmetric statement holds for \(x_0^8 E_y\). Together with \(E_xE_y=0\), this proves (4).

## 5. Finish both depth-24 profiles by unit-label parity

Call a vertex high if \(\alpha=1\), low otherwise. Multiplying (4) by \(t^{r-15}\) kills every mixed term (the degree becomes \(r+1\), with a \(J\)-factor), and kills the socle corrections. Its pure term has nonzero initial class \(t^{r+1}\) exactly for high-high edges. Thus a fixed target permitting high-high edges permits no other type of edge. If both vertices are low, the pure coefficient product vanishes (its total degree at least 32), the corrections vanish, and the remaining value is \(\beta\beta' s^{16}\). A nonzero low-low target would be \(s^{16}\), a diagonal. Consequently a loop-free odd walk must consist entirely of high vertices.

Let \(S=R/\operatorname{Ann}(T)\). This is a local ring, and \(\varepsilon=t^8\) in \(S\) satisfies \(T\varepsilon=\epsilon_0\ne0\). It is annihilated by the maximal ideal of \(S\), so \(\varepsilon^2=2\varepsilon=0\), and every unit fixes it by multiplication. Write \(C_i=\delta_i\epsilon_0\) with \(\delta_i\in\mathbf F_2\). For high vertices define \(A_i^*=A_i(1+\delta_i\varepsilon)\in S^\times\). Equation (4) becomes
\[
 c=T A_i^* A_j^*+M(1,\beta_i;1,\beta_j).
\]
Let \(H\subseteq S^\times\) be the subgroup of images of eighth powers of units of \(R\), and \(\widetilde H=H\langle1+\varepsilon\rangle\). All \(A_i^*\) lie in \(\widetilde H\); moreover \(\widetilde H^2=H^2\), since \(1+\varepsilon\) has order two. For each unordered pair of bits that occurs as an edge along the walk, \(A_i^* A_j^*\) is a uniquely specified constant \(g_{\beta_i\beta_j}\in\widetilde H\), because multiplication by \(T\) on \(S\) is injective.

Multiply the edge equalities along the odd walk in the elementary abelian group \(\widetilde H/\widetilde H^2\). Every vertex label appears twice, the number of cross-bit edges is even, and an odd number of same-bit edges remain. Exactly one of the two same-bit edge counts is odd. Hence its constant \(g_{\beta\beta}\) lies in \(\widetilde H^2=H^2\). There is a unit \(a\in R\) whose eighth-power image has square \(g_{\beta\beta}\). The vertex \(a t+\beta s\), with no \(K\)-correction, has diagonal value \(T a^{16}+M(1,\beta;1,\beta)\): this follows from (4) because its two identical socle corrections sum to zero. This value equals \(c\), contradiction.

## 6. Sharpness and status

The lower bound excludes every remaining local profile below length 45. For the upper bound use the sharp binary homogeneous apolar algebra of degree 16, defined by the functional \(f\mapsto f(1,0)+f(0,1)+f(1,1)\) and its homogeneous annihilator ideal. Its Hilbert function is \(1,2,3,\ldots,3,2,1\), with length 45; all sixteenth powers of nonunits vanish, while \(x^8y^8\ne0\). The vertices \(x,y,x+y\) form a triangle with that nonzero target. Units have unit sixteenth powers, so no diagonal is possible. This is the construction already given in the graded/general characteristic-two proofs.

All exclusions here are algebraic; the only small finite check is the explicitly displayed integer filtration bound in Section 3. No claim is made that the mixed-characteristic theorem for all \(e\ge16\) is proved. Independent mathematical review and scoped priority assessment requested.
