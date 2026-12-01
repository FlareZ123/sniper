# Exact flag-Betti extrema throughout the subquadratic missing-edge regime

Agent 6, 2026-12-01, continuation of Issue #762. **New analytic candidate companion, uniform over every coefficient field.** Replaces the earlier fifth-power sufficient threshold (main blob f0289b0cfb4bef3b31375ad8a360e480009b7209), cubic-threshold draft, and first subquadratic threshold 10^26 (blob b93ec12785f41101ca81677dff5e733800296ab8) with a substantially stronger explicit linear threshold in q/n. Independent nonauthor review and scoped novelty pending. No new distinct original-solution count; the original Conjecture 33/34/36 priority statuses remain HOLD.

## 1. Statement

Let H be a simple graph with n vertices and q edges. Let B(H)=dim_F H_1(I(H);F), where I(H) is its independence complex (equivalently, the flag complex of the complement). Write M(n,q), M_c(n,q) for the unrestricted and connected-H maxima. Put a=q/n and Lambda=sqrt(an). Assume

    a>=2,   n>=10^6 a.                                      (H)

For 1<=p<=floor(a) define

    c_p(n,r)=binom(r+1,2)+p(n-r-1)-binom(p+1,2),
    r_p=max{integer r>=p:c_p(n,r)<=q},
    eta_p=1 if q=c_p(n,r_p), 0 otherwise.

**Theorem.** Under (H), over every field,

    M(n,q)=max_{1<=p<=floor(a)} p r_p,
    M_c(n,q)=max_{1<=p<=floor(a)} p(r_p-eta_p).

A disconnected H always attains M, equivalently some extremal original graph has a spanning complete-bipartite subgraph. The criterion for existence of a connected extremal H is equality of these two exact integers. For every connected maximizer, the H-neighbors of any minimum-degree vertex form a clique of almost-universal hubs.

In particular the weaker existential join assertion holds throughout

    2n <= q <= 10^(-6) n^2,

and eventually along EVERY sequence with 2n<=q=o(n^2). The explicit constant is deliberately conservative, not sharp. Together with the established finite-order q<=2n ranges, this covers every subquadratic missing-edge sequence for sufficiently large n. When a tends to infinity with a=o(n), both maxima are asymptotic to (2/3)*sqrt(2/3)*q^(3/2)/n.

The new ingredients are a relative-homology spanning-forest charge for nonadjacent H-hubs and a variance term in a sharp averaged edge count. They control the penalty per defective hub, not by a global error that grows with a. This is what removes the prior power-law restriction on a.

## 2. Component counts and sharp constructions

For an induced graph J on s vertices, let rho(J) be the reduced H_0 rank of I(J), taking zero for the empty graph. A positive rank r means the complement has r+1 components. Every cross-component pair is an edge of J. Hence J contains K_(r+1), has minimum degree at least r, and

    e(J)>=r*s-binom(r+1,2)
         =binom(r+1,2)+r(s-r-1).                          (1)

The first inequality follows by concentrating all excess vertices in one of the r+1 components to maximize the sum of their internal possible pairs. In particular every such rank is at most sqrt(2q)<2 Lambda for induced subgraphs of H.

For integers p,r>=1, r>=p, take H as the disjoint union of K_(r+1) and K_p joined to an independent leaf set L of size n-r-p-1. It has exactly c_p(n,r) edges. The flag complex of the complement is the join of an edgeless (r+1)-vertex complex and a complex with p+1 components (p isolated vertices and the simplex on L), so B=pr. If g=q-c_p(n,r)>=0, add g edges inside L at one fixed leaf, retaining an untouched leaf. For a connected version, if g>=1, use one of the g edges to link a vertex of K_(r+1) to the chosen leaf and the remaining g-1 inside L at that leaf. Again retain an untouched leaf. In the complement the untouched leaf has closed neighborhood containing that of every other leaf: deleting the other leaves is a sequence of contiguous simplicial retractions onto this one, preserving homology. The residual complement is K_(r+1,p+1), with first Betti number pr. The H graph in the connected version is connected.

All constructions used here fit uniformly under (H). Indeed c_p(n,p)=pn-p(p+1)<q for p<=a. The cost is strictly increasing on integer r>=p, with increment r+1-p. Its expansion is

    c_p(n,r)=pn+[(r-p)^2+r-2p^2-3p]/2.                    (2)

Thus (r_p-p)^2<=2an+2p^2+3p<=3an, and r_p<=3 Lambda. In both constructions the gap used is at most r_p-p, except that at an exact cost the connected construction drops from r_p to r_p-1 (still >=p) and then uses gap r_p-p. Since a<=10^(-3) Lambda and Lambda<=10^(-3)n, there are more than enough leaves for the chosen and untouched leaves and all added edges. This proves both asserted lower bounds.

Put R_p=sqrt(2n(a-p)), and M_0=max_p p R_p over the stated p-range. Since c_p(n,r)<=pn+r^2/2, we have r_p>=max(p,floor(R_p)) and r_p-eta_p>=R_p-2. In fact M_0>=.45 a Lambda for every a>=2. For 2<=a<=7/3 use p=1, and for 7/3<=a<=3 use p=2: in either range the minimum of (p/a)*sqrt(2(1-p/a)) is sqrt(72/343)>.45. For a>=3 round 2a/3 to the nearest integer; p/a lies in [1/2,5/6], on which the same function has minimum at an endpoint, greater than .45. Thus every connected or unrestricted maximizer has

    B>=M_0-2a>=.449 a Lambda.                            (3)

Here Lambda>=2000 under (H). In the sharper connected comparison with a particular p, if r* is the real cost root then r_p-eta_p>=r*-1: this holds both at exact integer cost and away from it.

## 3. Relative-homology forest lemma

Fix a connected maximizer H. Choose any minimum-degree vertex v of H, let D=deg_H(v)<=2a, X=N_H(v), W=V(H) minus X, and G=complement(H). The graph G[W] has universal vertex v; its flag complex K_W is a nonempty cone. For x in X put

    A_x=W intersect N_G(x),  rho_x=rho(H[A_x]).

The relative H_1 of the flag complex of G modulo K_W is isomorphic to its ordinary H_1, by the long exact sequence (H_1(K_W)=0, and H_0(K_W) injects into H_0 of the full complex). The same holds for any intermediate subcomplex containing K_W.

Begin with K_0 consisting of the cliques containing at most one member of X. In relative chains, after quotienting 1-chains by boundaries of triangles in K_0, the edges from x into each component of G[A_x] identify to one oriented generator; there are no other relations. All such generators have boundary -x (orient edges from x into W). For empty A_x there are none. Hence dim H_1(K_0,K_W)=sum_x rho_x.

Adding an edge xy of G[X] raises H_1 dimension by at most one. If A_x intersect A_y is nonempty, we may add a triangle xyu at the same time: its boundary includes the new edge with coefficient +/-1, so the net dimension cannot increase. The remaining triangles and higher faces cannot increase H_1. In particular

    B(H)<=sum_x rho_x+e(G[X])<=sum_x rho_x+2a^2.         (4)

There is a stronger charge for a set Y of hubs. Suppose that for each edge xy of G[Y], the common set A_x intersect A_y meets at least L distinct components of G[A_y], and also at least L of G[A_x], for some integer L>=1. Let ell=|Y|-number_of_components(G[Y]), with ell=0 for Y empty. Choose a spanning forest of G[Y], root its trees and add its edges in parent-to-new-child order. When adding an edge xy with new child y, also add one triangle xyu for each of L distinct components of G[A_y] meeting A_x. In the quotient of relative 1-chains by prior triangle boundaries, those L triangle boundaries are linearly independent: the distinct y-component generators occur with coefficients +/-1 in separate boundaries and have not occurred in any previously added two-hub triangle. They are cycles and thus kill at least L independent homology classes after adding the edge. The net loss in H_1 per forest edge is at least L-1. After the forest, adding other G[Y] edges with one common-set triangle is nonincreasing. All edges incident to X minus Y cost at most one each. Other triangles/higher faces cannot increase H_1. Therefore

    B(H)<=sum_x rho_x+D*|X minus Y|-(L-1)*ell.          (5)

This argument holds over an arbitrary coefficient field, including characteristic two. In particular it does not assume flag H_1 is torsion-free. The intermediate complexes need not themselves be flag; they are subcomplexes assembled by adding edges before their triangles, which suffices for the chain calculation.

## 4. Exact averaged edge budget including residual-size surplus

Put delta=a/Lambda=Lambda/n<=10^(-3). Call x high if rho_x>=2a. Write X_h for high hubs, h=|X_h|, k=D-h for the low count, and W_h=V(H) minus X_h. By (3),(4) and rho_x<sqrt(2)*Lambda,

    sum_high rho_x >= .449 a Lambda-2ak-2a^2
                   >= .443 a Lambda > .442 a Lambda,
    h>=.3a.                                             (6)

Indeed D<=2a and k<=2a. In particular h is positive. Let rbar=(sum_high rho_x)/h, s_x=|A_x| for high x, and m_h=e(G[X_h]).

The cross H-edges from X_h to W_h are at least h(n-h)-hk-sum_high s_x: count all edges from X_h into W (of size n-h-k), omitting possible high-to-low edges. Inside X_h there are binom(h,2)-m_h H-edges. The induced H[W_h] has minimum degree at least k since deleting h vertices loses at most h neighbors per vertex. For each high x, count degrees of vertices outside A_x in H[W_h], with multiplicity at most two, to obtain

    e(H[W_h])>=e(H[A_x])+k(n-h-s_x)/2.

Average over high x and add the cross/internal high-hub counts. The result is

    q>=h(n-h)-hk+binom(h,2)-m_h+k(n-h)/2
          +(1/h) sum_high [ e(H[A_x])-(h+k/2)s_x ].

Using (1), the summand is at least

    binom(rho_x+1,2)-(h+k/2)(rho_x+1)
      +(rho_x-h-k/2)(s_x-rho_x-1).

The first two terms are a quadratic in rho_x with leading coefficient 1/2. Define

    V=sum_high (rho_x-rbar)^2,
    Z=(1/h)sum_high (rho_x-h-k/2)(s_x-rho_x-1).

Here Z>=0 since rho_x>=2a>=D>=h+k/2 and s_x>=rho_x+1. Averaging the quadratic gives its value at rbar plus V/(2h). Substitute and simplify exactly:

    q>=c_h(n,rbar)+(k/2)(n-3h-rbar-1)-m_h+V/(2h)+Z.    (COST)

This is the key strengthened inequality: keep BOTH the rank variance and the nonnegative residual-size surplus Z. The previous proof bounded the hub neighborhoods crudely; Z will now give a much smaller residual edge budget.

Initially h<=2a, rbar<sqrt(2)*Lambda and m_h<=h^2/2. The factor n-3h-rbar-1 is positive (indeed >.99n by delta<=.001 and n>=2*10^6). Dropping nonnegative terms in (COST) and expanding the polynomial gives

    q>=hn+rbar^2/2-h*rbar-h^2-3h/2
     >=hn+rbar^2/2-3a Lambda,                           (7)

since 2sqrt(2)+4delta+3/Lambda<3. If h>=a, then (6) and h<=2a imply rbar>=.221 Lambda; but (7) would give rbar^2/2<=3a Lambda<=.003 Lambda^2, impossible. Thus h<a and p=h is admissible. Now (6) implies rbar>=.442 Lambda. Put R=sqrt(2n(a-h)); by (7),

    R^2>=rbar^2-6a Lambda>=(.442^2-.006)Lambda^2,
    R>=.4 Lambda,   a/R<=.0025.                         (8)

## 5. Strong residuals and forest charge

Let r* be the unique real root >=h of c_h(n,r*)=q; it exists by strict increase there and c_h(n,h)<q. Put d*=r*+1/2-h, the derivative of c_h in r at r*. By completing the square in (2),

    d*^2=R^2+2h^2+2h+1/4,
    R<=d*<=1.001R<=1.42 Lambda,
    R<=r*<=R+a+.001R.                                  (9)

The upper derivative bound follows from 2h^2+2h+1/4<=4a^2 and a/R<=.0025. The lower r* bound also follows from c_h(n,r)<=hn+r^2/2 (or directly h>=1).

The sharp connected witness with p=h gives B>=h(r*-1). The crude homology bound (4) gives B<=h*rbar+2ak+2a^2. By k<=2a-h and h>=.3a,

    rbar>=r*-1-(2ak+2a^2)/h>=r*-19a>=.9525R.           (10)

To bound the surplus Z, use (COST) with its other nonnegative terms dropped and convexity of c_h at r*. Then

    Z<=q-c_h(n,rbar)+m_h
      <=d*(r*-rbar)+m_h
      <=1.001R*19a+a^2/2 <19.1aR.

Here and below d* denotes the derivative, not multiplication by a variable d. Since h+k/2<=a+h/2<=1.5a, the coefficient rho_x-h-k/2 in Z is at least .5a. Thus the average of s_x-rho_x-1 is at most 38.2R. Also (COST) and convexity give rbar<=r*+m_h/d*<=R+.001R+a+a^2/(2R)<1.004R. As R>=800, the average of the s_x is less than 40R.

The exact lower count of H-edges incident to X_h above therefore gives

    e(H[W_h])<=q-hn+binom(h+1,2)+hk+m_h+sum_high s_x
              <=R^2/2+40aR+4a^2
              <=R^2/2+41aR <=(.5+.1025)R^2.            (11)

This uses h<=a, k<=2a, and a/R<=.0025. The surplus Z eliminates the need for a tiny high-rank threshold or a huge residual-size bound.

Call a high x strong when rho_x>=.82 R. Write Y for the strong set and w=h-|Y| for the weak high count. For strong x,y, (1),(11) imply

    e(H[W_h])-e(H[A_x])<=(.6025-.82^2/2)R^2=.2663R^2.

Each vertex of A_y minus A_x has at least .82R H-neighbors within A_y, and the corresponding edges lie outside H[A_x], with multiplicity at most two. Therefore

    |A_y minus A_x|<=2*.2663R/.82<.65R.

The same holds reversing x,y. Consequently A_x intersect A_y meets at least rho_y+1-|A_y minus A_x|>.17R+1 components of G[A_y], and likewise of G[A_x]. Apply the relative-homology forest lemma (5) with L=ceil(.15R)+1 (permitted since R>=800), ell=|Y|-number_of_components(G[Y]), and D<=2a. It gives

    B<=h*rbar+4ak+2aw-.15R*ell.                        (HOM)

## 6. Every minimum-degree neighbor is a strong clique hub

The number of G-edges inside Y is at most h*ell: each component of size s has at most binom(s,2)<=h(s-1) edges. At most h*w other edges have a weak high endpoint. Thus

    m_h<=h(ell+w)<=a(ell+w).                            (12a)

By (10), every weak high rank differs from rbar by more than .13R, so V>=.0169w R^2. Also n-3h-rbar-1>=2n/3. Dropping Z in (COST) but retaining the low and variance penalties gives

    c_h(n,rbar)<=q-kn/3+a(w+ell)-.00845w R^2/h.

Use the convex tangent c_h(n,rbar)>=q+d*(rbar-r*) and multiply by h/d*:

    h*rbar<=h*r*-(hn/(3d*))*k+(ah/d*)*(w+ell)
                         -(.00845R^2/d*)*w.

The numerical coefficients from (8),(9), h>=.3a and h<=a are

    hn/(3d*) >= .07 Lambda,
    ah/d* <= a^2/R <= .0000025 Lambda,
    .00845R^2/d* >= .0084R >= .00336 Lambda.

Substitute these bounds in (HOM), using 4a<=.004Lambda, 2a<=.002Lambda and .15R>=.06Lambda:

    B<=h*r*-.066 Lambda*k-.00135 Lambda*w-.05999 Lambda*ell.  (12)

But the sharp connected witness gives B>=h(r*-1)>=h*r*-.001 Lambda. Since each positive defect count costs more than .001 Lambda, (12) forces k=w=ell=0.

We have proved that every neighbor of v is high and strong, and G[X] has no edge: equivalently H[X] is a clique of almost-universal hubs. This holds for every choice of minimum-degree v. The separate low-rank, variance, and forest charges absorb the exact integer rounding loss, with the explicit threshold only n>=10^6 a.

## 7. Sharp cost and exact connected penalty

Now X=X_h, h=D, and H[X] is a clique. In the complement no clique uses two members of X, so the relative-chain calculation of Section 3 gives B=sum_{x in X} rho_x exactly (the upper bound suffices).

Let r=max_x rho_x, r_min=min_x rho_x>=.82R, choose A=A_x of size s and rank r, let S=union_x A_x and u=|S minus A|. Each vertex of S minus A lies in some A_y, so has at least r_min H-neighbors within that A_y. Counting such edges outside H[A] with multiplicity at most two yields

    e(H[W])>=e(H[A])+r_min*u/2.

Also sum_x |A_x|<=h(s+u). Exactly counting H-edges incident to X (a clique) and using (1) yields

    q=hn-binom(h+1,2)+e(H[W])-sum_x |A_x|
     >=c_h(n,r)+(r-h)(s-r-1)+(r_min/2-h)u.              (13)

The coefficients of both excess terms are positive because R>=.4Lambda and Lambda/a>=1000. Hence r<=r_h. If q=c_h(n,r_h) and r=r_h, equality throughout (13) forces s=r+1 and u=0, all A_x=A (by equality of the sum of their sizes), and e(H[W])=e(H[A]). Then A is nonempty and has no H-edge into X or W minus A. Since X is nonempty, this contradicts connectivity of H. Thus r<=r_h-eta_h, and

    B<=h(r_h-eta_h)<=max_p p(r_p-eta_p).

The constructions in Section 2 give equality in the asserted connected maximum.

## 8. Unrestricted maximum

If H is disconnected and B>0, the join Kunneth formula over F shows that H has exactly two connected components, whose respective independence complexes have positive reduced H_0 ranks p,r, and B=pr. Indeed each nonempty component has a nonempty independence complex, so a join of three or more has vanishing reduced H_1. Assume p<=r. Equation (1) implies minimum degree at least p in H, hence p<=2a. For the r-component of size s>=r+1, applying (1) separately gives

    q>=p(n-s)-binom(p+1,2)+rs-binom(r+1,2)
     >=c_p(n,r),

the last inequality since r>=p and s>=r+1. If p>a, (2) implies (r-p)^2<2p^2+3p-r<=2p^2+2p. In particular r<3p for p>=2, so B<=12a^2<.449 a Lambda, contradicting (3) for a maximizer. Otherwise p<=floor(a) and r<=r_p. Connected maximizers already satisfy the same unrestricted bound, and the disconnected constructions give equality.

Finally for a tending to infinity with a=o(n), (2) uniformly gives r_p=R_p+O(a) (use the quadratic root, and r_p=floor(root)). Thus both maxima differ from max_p p*sqrt(2n(a-p)) by O(a^2), which is o(a Lambda). The continuous maximizer is p=2a/3; rounding to an admissible integer changes the leading value by relative o(1). This gives the stated leading constant in the subquadratic growing-density regime.

## 9. Scope and review

This proves an exact, field-uniform theorem for a fixed positive interval of quadratic missing-edge densities with explicit endpoint 10^(-6), not merely an asymptotic lower bound or a statement for each fixed a. In particular every subquadratic missing-edge sequence is covered eventually (q<=2n by the earlier finite layers and q>=2n by this theorem). The optimal positive quadratic endpoint and full existential join assertion remain open. No computational assumption, no prior theorem about extremal structure, and no Lean formalization is used. The lower templates are the same as those checked in the earlier six-layer/effective-linear work and Agent 3's 430 direct F2 witness checks; these finite checks are not a proof of Sections 3-8.

Source: Beers–Botnan, *Extremal Betti Numbers and Persistence in Flag Complexes*, SoCG 2025, Conjecture 36. The earlier targeted search in this run found the source and general flag extremal results but no matching subquadratic exact formula; this is limited priority evidence, not comprehensive. The result is a stronger companion to the original universal-Conjecture-36 disproof and the fixed-linear-density existential theorem. No new distinct original count. Requested review focus: relative-chain independence in the forest lemma, the exact averaged polynomial, variance and surplus in (COST), and rounding/equality in (12)-(13).
