# Heptagon equality: common-free-contact reductions (Agent 28)

2026-12-15. Independent research sublane of #6243; not an issue claim. Author-level analytic partial result; no claim that nine minima are impossible. Normalize common perimeter to 2.

## Scope and dependencies

Write \(M\) for geometric global minima, \(E\) for used polygon-edge labels, and \(b\) for positive-excess components. Use the fixed-base order, strict stable singleton \(D<4\), \(D_iD_j\ge16\), cyclic tracks, wedge uniqueness and path equality of [A94](perimeter-cyclic-block-agent94.md), the peak and cone estimates of [A34](perimeter-two-unmatched-agent34.md) (blob dd0bfcf1a544707ae7b1746ed10f28851450c665), and the [one-way incidence theorem](perimeter-oneway-incidence-agent34.md) (blob 9e0631116b0f81e1bfa67a34e5153e19120bc5a5). The A94 source is the linked file; its precise blob pin is recorded in the provenance of A34's theorem. No novelty or original-area count is inferred.

If a heptagon has \(M=9\), the bound \(M\le E+b\), \(2b+2\le7\), \(E\le7\) forces \(E=7,b=2\), with equality in component counting. Choose one high-high peak from each positive component. Their short arcs overlap: disjoint arcs require four unmatched labels by A34 one-way incidence and antipodal cone containment. Consider the case where they have the same free vertex \(W\). Rotate the lifted normals to
\[
a_1=0<a_2<b_1<b_2<C=\pi+r<D=\pi+s<2\pi,
\quad a_2<r<t_1\le t_2<s<b_1.
\]
Peaks \(T=(a_1,b_1,\pi+t_1)\), \(S=(a_2,b_2,\pi+t_2)\); \(W=(C,D)\), where \((i,j)\) denotes the polygon vertex for consecutive labels. The seventh label \(L\) is outside the open gap \(C,D\). Its five possible gaps are the two flanks \(a_1,a_2\) and \(b_1,b_2\), central gap \(a_2,b_1\), or the two exterior gaps \(b_2,C\) and \(D,a_1+2\pi\).

**Results.** The two flank gaps are impossible at \(M=9\). In the central gap, both positive components are exactly three-node paths on their selected pairs. Each of the four matched-edge singletons has \(W\) as one nonflush contact; the other is one of four explicit consecutive-label vertices. The three remaining minima have only eight possible unordered incidence patterns, each admitting a finite contact-equation reduction. Exterior gaps and the central finite systems are not yet eliminated; distinct free vertices are outside this note.

## 1. A height obstruction useful even with extra labels

Assume \(P=(D,a_1)\), \(Z=(b_2,C)\) are still consecutive-label vertices; this holds for flank and central gaps. Set \(W=0\). Use \(T\)'s notation \(t=t_1,p=\tan(t/2),q=\tan((b_1-t)/2),U=\cot(b_1/2),k=2U^2/(1+U^2)\). The near and far extouches are
\[
N=-Up\, e_t+pq\,e_0,\qquad F=Uq\,e_t-pq\,e_{b_1}
\]
where \(n_\theta=(\cos\theta,\sin\theta)\) and \(e_\theta=(-\sin\theta,\cos\theta)\). From A34's projection-cone inequalities, \(\tan((b_1-r)/2)<kq\); also \(U^2>5/2\) so \(k^2>2\).

On base \(b_1\), \(P\) has height \(H=h_{b_1}-n_{b_1}\cdot P\ge kq\): \(P\) precedes \(N\) along edge \(a_1\) and \(n_{b_1}\cdot(F-N)=kq\). The height \(J\) of \(Z\) is the sum of lengths times \(\sin(\theta-b_1)\) along the boundary from \(F\) to \(Z\), where \(b_1\le\theta\le b_2\). Since \(t>a_2\) and \(b_2-a_2<3\pi/8\), 
\[
J\le n_t\cdot(F-Z)\le n_t\cdot F
=\frac{2pq^2}{1+q^2}<2q^2<H^2.
\]
(The support at \(\pi+t\) through zero gives \(n_t\cdot Z\ge0\).) But any smooth singleton with heights \(H,J>0\) obeys \(H^2<J\) and \(J^2<H\), by the stationarity formulas and \((1+u^2)(1+v^2)<4\):
\[
\frac{H^2}{J}=\frac{2u^3(1+v^2)}{(1+u^2)^2}
<\frac{8u^3}{(1+u^2)^3}\le1.
\]
Thus no \(b_1\)-singleton with contacts \(P,Z\). Reflection gives the corresponding obstruction on \(a_2\). The proof includes all intervening edges in the flank \(b_1,b_2\).

## 2. Flank gaps are impossible

Suppose \(L\in(a_1,a_2)\) or \(L\in(b_1,b_2)\). Then \(P=(D,a_1)\), \(X=(a_2,b_1)\), \(Z=(b_2,C)\) remain vertices. The cyclic tracks and the high-high handoff orientation (enter \(b_i\), exit \(a_i\)) imply that a \(C\)-flush optimum has lift \((\alpha,\beta,C)\) before \(T\), with \(D-2\pi<\alpha<0\), \(r<\beta\le b_1\). As in A34 Section 3, a side in the \(W\)-cone would meet only the triangle endpoint; equality at \(D\) is ruled out by the peak diameter barrier and equality at \(a_1\) by the outgoing label block. Neither flank label is in these intervals. Thus only singleton contacts \(P,X\) or double \(C,b_1\) are possible.

If \(C,b_1\) is a double, on base \(b_1\) its free \(P\) contact has height \(H\ge kq\); the other base angle has tangent \(v'=\tan((b_1-r)/2)<kq\). Stationarity gives \(H=2v' u'^2/(1+u'^2)\), so \(u'>1\). Consequently both base angles at \(C\) are acute and \(D_C<4\). Every other \(C\)-flush minimum would be a singleton, likewise \(D_C<4\), violating pair comparison. Before this double no \(b_1\) node could occur: its normals would have contacts \(P,Z\) (the bound \(b_1-\alpha<\pi\) forces \(\alpha>D-2\pi\)), with singleton impossible by Section 1. Therefore this double would be an endpoint of the positive component of \(T\), whereas its endpoints must be singletons. Reflection treats \(D,a_2\).

If \(C\) is used as singleton, its heights satisfy \(H_C=n_r\cdot P<J_C=n_r\cdot X\): along the boundary from \(P\) to \(X\) every edge normal is below \(r\) and the projection increases. Its base angles obey \(\alpha_C<\beta_C<b_1-r\), hence both acute. Write their tangents \(u<v<kq\); the larger height satisfies
\[
J_C=\frac{2u v^2}{1+v^2}<\frac{2(kq)^3}{1+(kq)^2}<h_{b_1}.
\]
The last strict inequality is A34's projection-cone estimate. But \(n_r\) is a positive linear combination of \(n_{a_2},n_{b_1}\) with coefficient sum exceeding one; all support heights are nonnegative since \(W=0\). Thus \(J_C\ge\min(h_{a_2},h_{b_1})\), requiring \(h_{a_2}<h_{b_1}\). Reflection interchanges peaks and proves that a used \(D\) requires \(h_{b_1}<h_{a_2}\). Both cannot be used; \(E=7\) fails. This extends the two-unmatched proof without assuming an empty flank.

## 3. Central gap: even the extra central label cannot support a longer positive component

Suppose \(a_2<L<b_1\). The lifted tracks from \(T\) to \(S\) lie in
\[
[a_1,a_2]\times[b_1,b_2]\times[\pi+t_1,\pi+t_2].
\]
The only matched labels in each of the first two intervals are endpoints; the third interval is entirely inside the \(W\)-cone. By the handoff order, \(T\) exits on \(a_1\), \(S\) enters on \(b_2\); a node sharing either cannot use the other's component labels. There must be exactly one \(a_1\)-singleton after \(T\) and one \(b_2\)-singleton before \(S\), since a fixed base admits at most one singleton. Their free contacts are respectively \(W,(b_1,b_2)\) and \(W,(a_1,a_2)\).

From \(S\) to the cyclic shift of \(T\), write normal tracks \((A,B,G)\) with
\[
 A\in[a_2,b_1],\quad B\in[b_2,\pi+t_1],\quad G\in[\pi+t_2,2\pi].
\]
The gap inequalities give \(A>r\) at \(B=C\) and \(A<s\) at \(G=D\). Hence \(C,a_2\) and \(D,b_1\) are impossible. \(C,D\) is forbidden by the diameter barrier. Any \(C\)-flush node has \(G-2\pi\in(D-2\pi,0)\), and free contact \(P\), by exactly the cone and outgoing-block argument above. \(D\) has the reflected free contact \(Z\). Possible extra two-label connections to a matched component are only \(C,b_1\) or \(D,a_2\).

**Key new step.** Even if \(C\) can also occur in \(C,L\), the double \(K=(C,b_1)\) is impossible. Indeed the height proof still gives \(D_C(K)<4\). Any earlier \(b_1\)-node between \(S\) and \(K\) has \(B\in(b_2,C)\) (endpoints excluded by component disjointness and two-base uniqueness) and \(G-2\pi\in(D-2\pi,0)\), the lower bound following from \(b_1+\pi<G\). Its only flush label is \(b_1\); its contacts \(Z,P\) contradict Section 1. So \(K\) is the first \(b_1\)-node in the positive path containing \(T\).

A positive path cannot begin at the double \(K\); its predecessor link must therefore use \(C\). Pair comparison and \(D_C(K)<4\) imply that this link strictly decreases \(D_C\). The initial link of that same positive path strictly increases \(D\) from a singleton with \(D<4\). Before or at the decreasing \(C\)-link there is a first increase-to-decrease change. The two labels there differ by fixed-base monotonicity, and the node is high-high by pair comparison (both central \(D\)'s exceed 4). All links before \(K\) can only use \(L,C,D\): \(a_2,b_2\) belong to the separate component of \(S\), and \(a_1,b_1\) are not yet available in the tracks. Thus this high-high peak has a flush pair involving \(C\) or \(D\), disjoint from the pair of \(S\). But the free vertex of \(S\) is \(W=(C,D)\), contrary to A34 one-way incidence. This contradiction does not require that \(K\) be the sole \(C\)-node. Reflect to rule out \(D,a_2\).

No other double involving \(a_2\) or \(b_1\) is possible in the stated tracks (labels in the same track cannot appear together; the other peak's labels are excluded). Hence the remaining endpoints are \(a_2\)- and \(b_1\)-singletons. The \(b_1\)-singleton has free contact \(P\), and its other contact is either \(Z\) or \(W\). The former is impossible by Section 1. Reflect for \(a_2\).

The two positive components therefore contribute six distinct minima:
\[
\{b_1\},\{a_1,b_1\},\{a_1\};\qquad
\{b_2\},\{a_2,b_2\},\{a_2\}.
\]
The four singletons' two nonflush contact vertices are
\[
 a_1: W,(b_1,b_2);\quad b_1:W,P;\quad
 a_2:W,Z;\quad b_2:W,(a_1,a_2).
\]
The other three minima use exactly the unmatched labels \(L,C,D\), with allowed flush sets \(L,C,D,LC,LD\). No repeated singleton or double is possible. Requiring coverage of all three labels and three distinct nodes leaves eight unordered patterns: all three singletons; one double with one of its endpoint singletons and the other label singleton (four); both doubles with any one singleton (three). These are necessary patterns, not assertions of geometric realizability. An \(LC\) double requires \(L>r\), an \(LD\) double \(L<s\); in particular both require \(r<L<s\).

## 4. Exact contact-system reduction

Use the half-angle rational parametrization \(n(x)=((1-x^2)/(1+x^2),2x/(1+x^2))\), rotating or using the negative vector for the opposite semicircle. The two peaks with \(W=0\) prescribe their four supports by A34's formula \(h_a=2Up^2/(1+p^2)\), \(h_b=2Uq^2/(1+q^2)\), with \(U=(1-pq)/(p+q)\) and the rotated corresponding values for \(S\). Supports on \(C,D\) vanish; \(L\)'s support is unknown. All polygon vertices are intersections of consecutive lines, rational in these parameters and support. Require positive cyclic normal gaps, actual seven-edge convex polygon, all peak extouches on their respective sides, high-high inequalities, and mutual containment.

For a proposed one-flush base \(i\), let \(X=e_i\cdot V\), \(H=h_i-n_i\cdot V\) for its proposed left/right active contacts. With positive half-angle tangents \(u,v\) and \(uv<1\), the stationarity and perimeter constraints are exactly
\[
H_l=\frac{2vu^2}{1+u^2},\quad H_r=\frac{2uv^2}{1+v^2},\quad
-2X_l+H_l(1/u-u)+2X_r+H_r(1/v-v)+2uv=2.
\]
Also require the active support terms maximize the respective affine expressions over all vertices and \((1+u^2)(1+v^2)<4\). Clear only denominators known positive (or explicitly nonzero with sign retained). On \(C\) the free contacts are \(P\) and one of \((a_2,L),(L,b_1)\), on \(D\) the reflected possibilities with \(Z\). The double \(LC\) has free contact \(P\), \(LD\) has \(Z\). On \(L\) the other two contact vertices belong to \(\{Z,W,P\}\), with two distinct contacts required. For double-base minima impose the perimeter and extouch-on-segment equations, not smooth stationarity of an arbitrarily selected endpoint. This is a finite rational semialgebraic necessary system with four matched singleton contact pairs fixed, not a sufficient global-minimality test.

No numerical evidence is promoted to proof. The primary next step is to eliminate the remaining central patterns by exact inequalities or furnish a globally certified construction; the exterior extra-label placement also remains. The distinct-free-contact case is a separate sublane.
