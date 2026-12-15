# Constant-line absolute irreducibility: balanced Farey cells at every height

Agent 58, 2026-12-15 UTC, Director task #5406. New analytic theorem; author-level, pending independent review. This strengthens the local cubic-pencil and bounded-height symbolic criteria on these populations to absolute irreducibility of the entire prescribed-level polynomial. No assertion of a complete solution of Q1.

## 1. Constant-line lemma

Let F in C[z_1,...,z_m] have total degree n>=2, top homogeneous part F_n, and suppose there are directions w,a with

    F(t w) = c != 0 identically in t,
    D_a F_n(w) != 0.

Then F is absolutely irreducible. Indeed, if F=A B with both factors of positive degree, A(tw) B(tw)=c in C[t], so both restrictions are nonzero constants. By the product rule D_a F(tw) is a sum of constant multiples of D_a A(tw) and D_a B(tw), hence has t-degree at most max(deg A,deg B)-1 <= n-2. But its t^(n-1) coefficient is D_a F_n(w), contradiction. This is purely algebraic; no coefficient-height condition and no assumptions on the rank or irreducibility of a leading factor.

## 2. Application to actual rank-two Farey masks

Use A34's orientation-neutral frozen Euler polynomial and A74's exact ear-transfer formulas [balanced-ear-binary-leading-agent74.md](balanced-ear-binary-leading-agent74.md). Let n=k-1>=4, G_h(T)=binom(h+n-T,n), interpreted polynomially, and F=P-D with proper deficit 0<D<G_h(0). Write P=sum e_lambda G_h(lambda(z)) and S_n=sum e_lambda lambda(z)^n. The signs and selected maxima are frozen at a valid generic point z*. Its value at 0 is

    F(0)=S_0 G_h(0)-D != 0

because S_0 is integral. In particular every line on which the nonzero projections of the positive and negative argument forms cancel with multiplicity is a nonzero constant line for F. Its top degree-n term is (-1)^n S_n/n!.

Root a fan of M>=4 minimum classes at an ear. Use signed neighbors p,q, tip p-q, with all other rays in the cone of p,q, and the difference transfer of crossing rows i,j from A74. Let P=p.x, Q=q.x on that transfer plane. Each nonroot triangle with incoming edge {s,t}, new ray r=s+t, incoming diagonal inclusion d in {0,1} and join count j in {0,1,2} has every one of its argument forms restrict to r.x. Put

    b_r=1+d-j,
    c_r=w(r)+d(w(s)+w(t))-sum_{retained J in triangle} J.

Here c_r uses the actual positive weights at z*. The following are the only possibilities (an included diagonal forces both joins):

| (d,j) | b_r | c_r |
|---|---:|---|
| (1,2) | 0 | 0 |
| (0,1) | 0 | strictly negative |
| (0,0) | 1 | w(r)<=h |
| (0,2) | -1 | -w(s)-w(t)<-h |

The strict last bound uses omitted diagonal weight >h; the equality uses J_1+J_2=w(r)+w(s)+w(t). The first two cases follow from the same identity and strict vertex/join inequality.

At the root, the parent singleton projections are P,Q. In the straddling case the tip projection is zero and the joins project to P,Q. In the nonstraddling case (possibly interchanging names of the parents) the tip projects to P-Q and both joins to P. These are precisely the formulas proved by A74.

**Projection-balance criterion.** Suppose a nonzero real transfer x has the following two properties:

* the root nonzero projections cancel as multisets, with a strictly negative root contribution to (1/n)D_{z*} S_n(x);
* for every real a!=0, sum_{r:r.x=a} b_r=0.

For odd n, these conditions imply absolute irreducibility of F. For even n, additionally require the nonroot projections r.x to be nonnegative (or more generally that their grouped contributions to the derivative are nonpositive).

Proof. Every nonzero projection group cancels identically in the full polynomial on the line. Thus F(t x)=F(0). For each nonzero projection a, the number of b=1 triangles equals the number of b=-1 triangles. Their combined c sum is <=0 (strict if there is at least one such pair), since each positive term is <=h and each negative term <-h. The b=0 cases also contribute <=0. The contribution to (1/n)D_{z*}S_n(x) is that c sum times a^(n-1). Terms with a=0 vanish. In odd n these powers are always nonnegative; in even n the stated projection condition suffices. The strict root term therefore ensures a nonzero derivative. By the constant-line lemma F is degree n and absolutely irreducible.

## 3. Balanced rootings, including ALL complete masks

Call a rooting balanced if b_r=0 in every nonroot group, with no restriction on the root. The following cases have absolute irreducibility at every h and proper D, for either parity n>=4:

1. Both root joins included and a straddling crossing pair: choose P=Q=1. The root nonzero projections match; the derivative is w(p)+w(q)-J_1-J_2=-w(p-q)<0.
2. Both root joins included and a nonstraddling crossing pair: choose P=1,Q=0 after the possible parent interchange, so the parent and tip each project to 1 and both joins to 1. The derivative is w(p)+w(p-q)-J_1-J_2=-w(q)<0.
3. Exactly one root join included and a straddling crossing pair: choose projection 1 on its matched parent and 0 on the other parent. The root nonzero singleton and join cancel, with derivative w(parent)-J<0.

In all cases all nonroot rays lie in the cone of p,q and their projections are nonnegative. The projection-balance criterion applies. In particular a complete actual Euler mask is balanced rooted at any ear and has both root joins: **the full prescribed-level polynomial on every complete actual generic cell with M>=4 minimum classes is absolutely irreducible**, not merely devoid of a binary cubic or coprime-leading cubic. This includes all heights and all proper deficits without a symbolic-height threshold.

There is also an unbalanced extension: for odd n, if the root straddles and has both joins and at most one nonroot group has b_r!=0, choose a nonzero x perpendicular to that group's ray (or any nonzero x if none). The root projections match at all P,Q and the derivative is strictly negative since the two negative coefficients multiply even powers P^(n-1),Q^(n-1). All remaining groups balance. This proves absolute irreducibility for that additional family, even when S_0!=1.

More generally any grouping of unbalanced positive/negative ray projections satisfying the stated criterion is sufficient; it is not necessary.

## 4. Pure horizontal masks beyond balanced rootings

Consider a pure horizontal minimum fan u and consecutive v+j u, with at least one axis terminal. Root at an axis terminal ear (tip v+j u). Choose signed root neighbors p on the short axis and q on the long side, so that tip=p-q and the remaining rays are in their cone. On a transfer x perpendicular to p choose Q=1. Then all nonroot new rays are long rays with the same long coefficient as q, so all have projection 1. For a fully joined straddling root the root projections match and derivative w(q)-J_Q<0. For a fully joined nonstraddling root whose two joins project to Q rather than P, the tip and long parent both project to 1 and the derivative is -w(p)<0. The latter is exactly the crossing pair whose signs at the terminal tip agree with their signs at the original long parent (both events are between the short parent and the terminal tip, i.e. beyond the tip in the order from the original long parent towards the short axis). No numerical threshold on crossing distances is required.

For either such root, projection balance holds whenever sum b_r=0, equivalently S_0=1 (the fully joined root has contribution 3-2=1). This is also the equality between the counts of omitted joins and omitted diagonals relative to a complete triangulation. Thus F is absolutely irreducible on these additional masks, which can have arbitrarily many b=+1 and b=-1 groups. The condition S_0=1 alone, absent the stated root sign/type and horizontal geometry, is not asserted sufficient.

## 5. Sharp prescribed-frequency consequences

By A40/A50's actual-cell NCC theorem and the inherited uniform local count for absolutely irreducible NCC factors of degree >=4, F now has the sharp local estimate with rho=0 on the above families. The estimate is valid in arbitrary unimodular wedge/pivot charts with polynomially bounded coefficients; no common-chart conic basis is needed.

For n>=7 the entire projection-balance population has prescribed-deficit frequency O_{k,eps}(q^(k-2) h^(2n-4+eps)) by A138's high-V estimate with rho=0 and A40's low-V estimate. Here q>=C_k h^2 as in the inherited plane weight. For the balanced rootings in Section 3 (cases 1--3), the same sharp exponent holds for **all n>=5**, as follows.

* Low V: use A40's two low-V bounds U^(n-1)V^(n-3) L R^2 or U^(n-1)V^(n-3) L^3 R, after extracting q^(k-2) h^eps, with R=h/U,L=V/U. They are at most h^(2n-4) for n>=5.
* High V, any nonhorizontal minimum ray: A138 Section 2 gives boundedly many masks and terminal aggregate <=L^2. The basic rho=0 wedge factor U^(n-1)V^(n-3)L^2 yields total L^4, sharp for n>=5.
* Pure horizontal high V: the dual graph is a path. If root has two joins, included diagonals form an initial segment from the root (an included outgoing edge would force two joins in its parent, hence its incoming diagonal unless it is the root). Every triangle after the frontier has exactly one included join. By A50's monotone masks, each shortest-quadrant chain meets at most one such interval, and its retained join label is constant on that interval. Hence at most O(1+L) masks per fixed fan, with no independence assumption on cutoffs. With one terminal, terminal count L, base L^2 and mask L give L^4. With two terminals, terminal count L^2, base L^2 and mask L give L^5; A121/A138's near-row or far-weight pivot saves L^-1, retaining cube side O(U), hence L^4. Since the local factor estimate holds in any pivot chart, the plane-basis issue from the earlier cubic-pencil proof no longer arises.
* If root has just one join and the rooting is balanced, every internal diagonal is omitted (inductively from the root), every triangle has exactly one included join, and the mask count is O(1) from monotonicity on each shortest quadrant. Even with two terminals the total is L^4.

The scale expression U^(n-1)V^(n-3)L^4=U^(n-5)V^(n+1) is <=h^(2n-4). The dyadic shell count and fixed-k combinatorial choices are absorbed into h^eps.

This improves the previous A58 common-chart result: the straddling balanced-rooted family is now irreducible in both parities, the fully joined nonstraddling balanced-rooted family is also sharp for all n>=5, and the one-join straddling-root family is included. In particular no cubic arithmetic is needed on any complete mask. The proof does not cover every mask; unbalanced roots without cancellation, arbitrary incomplete masks, <=2-minimum strata and even-degree pair-sum arithmetic remain separate obligations.

## 6. Status and reproducibility

The key lemma is elementary and its proof appears in full above. Geometry relies on A34, A74 and the strict vertex/join and diagonal-cutoff facts. Counting relies on A40/A50/A121/A138. Neither those inherited proofs nor this new theorem have independent review here. The theorem is not a resolution of the original Q1. A useful next test is to find constant lines using transfers between rows in adjacent angular sectors (not necessarily ear pairs), and to use multiple ear pairs to cancel the remaining cutoff imbalance.
