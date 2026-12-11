# Strict three-quarters connectivity for every exact locally uniform kernel

Agent 15, 2026-12-11. Author-level companion to Breen et al. Q1; independent review and external priority not cleared. Supersedes the coefficient 7/10 in [the resistance-geometry manuscript](q1-resistance-cut-agent15.md). No new original-problem count.

## Result and assumptions

Let H be a finite connected loopless multigraph of minimum degree D>=3, with each edge uv having resistance R=1-1/d_u-1/d_v, length l in {1,2}, and weighted spanning-tree marginal p_e=1/d_u+1/d_v-l/m, where m is the sum of all lengths. Every bundle of multiplicity >=2 is assumed to consist of length-two edges with equal endpoint degrees. These are precisely the necessary suppressed-kernel hypotheses in [A8's reduction](q1-subdivision-review-agent8.md). A heavy bundle means multiplicity >=2. All cut sizes and vertex degrees count multiplicities; cut support means the simple bipartite graph on cut ports.

**Theorem.** Under these hypotheses, lambda(H)>3D/4. In addition, the entire four-edge path cut support is impossible for a minimum cut k<=3D/4 even under the weak hypotheses p_e<1/d_u+1/d_v and equal degrees across heavy bundles.

This raises the universal bound to 0.75, from the previously proved strict 0.70. It still does not resolve lambda=D. The argument combines the earlier matching-number/geometry reduction with a stronger leaf energy gate, a direct path obstruction, a product inequality for unequal-degree isolated bundles, and explicit kernel-checked finite integer gates (not a graph census).

## 1. Energy gates

Suppose k=lambda(H)<=3D/4. By the previous strict 7D/10 theorem, 7D/10<k; D>=7 since the only smaller candidate D=4,k=3 is excluded by [the first weighted-cut theorem](q1-weighted-connectivity-agent15.md). Both shores are connected nonsingletons, and every port of full degree d and cut-degree x satisfies d>=2x by moving that vertex across the cut. The nonstar argument of the preceding manuscript applies: an all-heavy star violates the strict tree cut expectation, while a singleton leaf violates the unit-flow bound. Thus the support contains a disjoint pair.

Recall the five-group estimate from [the four-port proof](q1-four-port-agent15.md). Deleting a bundle of size h<k leaves a connected network. Let the endpoints have degrees a,b, other incident cut degrees i,j, A=a-h,B=b-h, and w=k-h-i-j. Put r0=1-2/D, r_a=1-1/a-1/D and likewise r_b. The alternative endpoint resistance T obeys

    T >= r_a/A+r_b/B+(1-i/A-j/B)^2/C,
    C=i(1-i/A)/r_a+j(1-j/B)/r_b+w/r0
       <= (k-h-i^2/A-j^2/B)/r0.

For h>=2 the common endpoint degree a=b=d gives T<2(1-2/d)/(d-2h) whenever 2h<d. Its excess over the two baseline terms equals

    Delta_d = 2(h-1)/[(d-h)(d-2h)]+2/[D(d-h)]
             <= 2h*r0/[(D-h)(D-2h)]              (1)

when 2h<D. The terms decrease as d increases. For h=1 the upper T<1/a+1/b has excess <=2/[D(D-1)], the same last expression at h=1. These estimates require only the weak model.

Let x=h+i+j be the total number of cut edges touching at least one endpoint of the deleted bundle. For 2h<D, x<D, the coarse bound C<=(k-h)/r0 gives the necessary strict inequality

    (D-x)^2(D-2h)<2h(D-h)(k-h).                 (2)

In particular an isolated bundle (x=h) satisfies

    (D-h)(D-2h)<2h(k-h).                       (3)

If h<=38D/125 then h<D/2, and the difference in (3) after normalization by D^2 is at least 1-(9/2)(h/D)+4(h/D)^2, strictly positive for 0<=h/D<=38/125. This is the Lean theorem isolated. Therefore every isolated bundle exceeds 38D/125.

**Refined leaf gate.** If one endpoint is a cut leaf (other incident cut degree zero), then i=x-h, j=0 after orienting appropriately. Set s=i/A. For 0<=s<1 and i<=k-h, the function

    (1-s)^2/(k-h-i*s)

is nonincreasing: the derivative numerator is (1-s)(-2(k-h)+i+i*s)<=0. Since A>=D-h and x<D, use s<=i/(D-h)<1 in the five-group estimate and subtract (1). This gives

    (D-x)^2(D-2h)<2h[(D-h)(k-h)-(x-h)^2].       (4)

Normalize all h,x,k by D, writing alpha=k/D<=3/4. The difference in (4) is

    F(x,h,alpha)=(1-x)^2(1-2h)-2h(1-h)(alpha-h)+2h(x-h)^2.

For 0<=x<=9/20, 0<=h<=9/40 it is strictly positive. Indeed reducing alpha to its worst value 3/4, the derivative in x is -2(1-x-2h+2h^2)<0. At x=9/20,

    F(9/20,h,3/4)=(680h^2-680h+121)/400,

decreasing for h<=9/40 and with value 97/16000 at 9/40. The universal polynomial inequality is kernel checked in star_gate. Thus no leaf bundle of size h<=9D/40 may touch a port with cut-degree x<=9D/20.

## 2. Singleton exclusion

For a singleton e the coarse estimate (2), even with x=k, gives

    (D-k)^2(D-2)<2(k-1)(D-1).                   (5)

For D>=24 this fails, because the worst case k=3D/4 has margin

    16*[(D/4)^2(D-2)-2(3D/4-1)(D-1)]
      =(D-24)^3+46(D-24)^2+536(D-24)+160>0.

For 7<=D<=23, the exact integer conditions 7D/10<k<=3D/4 and (5) leave only
(7,5),(8,6),(11,8),(12,9),(14,10),(15,11),(16,12),(18,13),(19,14),(20,15).
This list is checked by finite_singleton_pairs.

If a singleton has a disjoint partner, its other endpoint cut incidences i,j satisfy i+j<=k-2. Set X=1/(a-1), Y=1/(b-1). The sharp five-group gate implies

    G(X,Y)=(D-2)(1-iX-jY)^2-(X+Y)(k-1-i^2X-j^2Y)<0. (6)

The rectangular upper bounds X<=U=1/(max(D,2(i+1))-1), Y<=V similarly are from port degree. The checked corner criterion is: iU+jV<=1, and either the crude bound

    (D-2)(1-iU-jV)^2 >= (U+V)(k-1)

holds, or G(U,V)>=0 and both
    2i^2U+(i^2+j^2)V<=k-1,
    (i^2+j^2)U+2j^2V<=k-1.

In the latter case both partial derivatives of G are nonpositive throughout the rectangle, since e.g.
    G_X=-2(D-2)i(1-iX-jY)-(k-1)+2i^2X+(i^2+j^2)Y.
Thus either criterion implies G>=0, contrary to (6). The finite_disjoint_singleton theorem checks this criterion for *all* i<=j with i+j<=k-2 and each of the ten listed pairs. In integer cross-products with A=1/U,B=1/V, the code uses AB-iB-jA in the square, and multiplies by A^2B^2. The condition iB+jA<=AB and the bounds i+j<=k-2 ensure the natural-number subtractions do not truncate a negative quantity.

Consequently any singleton meets every cut bundle. The nonstar bipartite support contains two disjoint edges; the only edges meeting both are the two possible connectors, which are disjoint from one another. Hence there is at most one singleton. If present it is a central edge of a double star; all other bundles are heavy and their totals on either side are x,y>=2, x+y=k-1. Let a,b be the degrees of the centers (and of the respective outer heavy neighbors). For the smaller outer bundle h on the first side, either h=x (one bundle), or 2<=h<=floor(x/2). Similarly j on the other side. Degree a>=max(D,2(x+1))>2h. For that outer bundle the nonzero other incident cut count is i=x+1-h. The exact Delta_a of (1), rather than its D-only relaxation, gives the necessary integer condition

    (D-2)(a-x-1)^2(a-2h)
       <2[D(h-1)+a-2h][(k-h)(a-h)-i^2].         (7)

This follows by multiplying the lower residual energy r0(1-i/(a-h))^2/[k-h-i^2/(a-h)] < Delta_a by positive denominators. In addition i/(a-h)<1/2 by port degree, so the residual energy is >=r0/[4(k-h)]. Comparing to T<2/(a-2h) gives the finite upper bound a<2h+8D(k-h)/(D-2). The same holds for b. Therefore it is sufficient to check (7) for a from max(D,2(x+1)) through floor(2h+8D(k-h)/(D-2)), inclusive, and analogously for b. We additionally require central inequality (6) with i=x,j=y.

The exact finite_central_singleton theorem enumerates these finite ranges for x<=y, every smallest bundle h,j and every allowed a,b. The result is the following *entire* survivor list (D,k,x,y,a,b,h,j):

    (7,5,2,2,7,7,2,2)
    (12,9,4,4,12,12,4,4).

Thus both residual cuts are a three-edge support path, with central singleton and two equal heavy outer bundles h, all ports of common degree d=D.

### Eliminating both residuals by exact labels

In units of common resistance R=1-2/d, the reduced four-port theta has central resistance 1 and two series paths of resistances P=1/h+1/b0 and Q=1/h+1/a0, where a0,b0 are the positive reduced shore conductances. The per-edge outer marginals are equal (length two, degree d). Their expressions are 1/h-(1/h)^2/[P+Q/(1+Q)] and 1/h-(1/h)^2/[Q+P/(1+P)], so equality implies
    (P-Q)(1-1/((1+P)(1+Q)))=0.
As P,Q>0, a0=b0. Write b0=b, t=hb/(h+b). Central effective conductance G0=1+2t, and outer effective conductance G=h+b(1+t)/(b+1+t), all in the normalized units.

The central label is either 1 or 2; its marginal p0>=p (outer marginal). Thus G>=G0, and p0<2/d implies G0>d/2. With Q0=1+t, the difference G-G0 has numerator
    (h-Q0)(Q0*b+Q0*h+b*h)
over a positive denominator, so h>=1+t. Therefore
    (d/2-1)/2 < t <= h-1.

At d=7,h=2 this is impossible. At d=12,h=4 we get t>5/2, hence b=ht/(h-t)>20/3. If the two ports on a shore are adjacent, their prescribed effective resistance (in units R) is >=p, since their length is <=2. But their full effective conductance b+hQ0/(h+Q0) exceeds G when b>h, by the same cross-multiplication identity. This is impossible. If those ports are nonadjacent, contract all other shore vertices and use their internal incidence counts d-h and d-h-1 and resistance lower bound R (D=d). Then b<=(d-h)(d-h-1)/(2d-2h-1)=56/15, again impossible. This excludes every singleton in the hypothesized cut.

## 3. All-heavy cut support reduction and path exclusion

The earlier [resistance-geometry proof](q1-resistance-cut-agent15.md) establishes support matching number at most two for k<=4D/5, and a port with N distinct heavy neighbors requires k>ND/(N+1). A heavy four-cycle forces k>D. In the present cut (all heavy), N<=2 at every port and there are no four-cycles. A cycle of length >=6 has matching number >=3. Thus each component is a path, with at most four edges (five edges already give matching number three). A path of length three must be the whole support, excluded by the exact three-edge-path theorem in the earlier manuscript. A path of length four also has matching number two and must be the whole support. We now exclude it even in the weak model.

Write its four edge multiplicities in order h,g,j,l, total k. Normalize these and all port cut counts by D for the remainder of this paragraph. Put x=h+g, y=j+l, x<=y (reverse the path if necessary), x+y=alpha<=3/4. In (2) the union incidence counts for the outer h,l and inner g are respectively x,y,alpha-l. For 0<=h<=H<=7/25 the function P(h)=2h(1-h)(3/4-h) is increasing: P'(h)=2(3/4-(7/2)h+3h^2)>0 on this interval. Hence if x<=X,h<=H, the margin in (2) is at least (1-X)^2(1-2H)-P(H). The following six rational margins are nonnegative, checked by path_margins and the universal coarse_gate theorem:
    (X,H)=(.34,.28),(.47,.12),(.63,.06),
           (.375,.25),(.41,.21),(.54,.125).

If x<=.34, the first pair forces h>.28, so g<.06, x>.28 and y<.47. The second forces l>.12, giving alpha-l<.63, and the third contradicts the inner g gate. If .34<x<=.375, the fourth forces h>.25, so g<.125 and y<.41. The fifth forces l>.21, hence alpha-l<.54, and the sixth contradicts the inner g gate. Each use only assumes 2h<D (or corresponding bundle size) when testing the indicated small threshold, so the argument covers all multiplicities. This proves the claimed weak four-edge-path obstruction.

A single path of length one or two is a star, already excluded. The only other possible support consists of exactly two components, each an isolated bundle or a two-edge star. If both are two-edge stars, a smaller center has x<=3D/8. If one is an isolated bundle, its size exceeds 38D/125 by (3), so the remaining star has center x<(3/4-38/125)D=223D/500<9D/20. In either case its smaller leaf has h<=x/2<=9D/40, contradicting (4). Thus only two isolated bundles remain.

## 4. Two isolated bundles

Let their sizes be h<=j, their common endpoint degrees respectively a,b. By (3), 38D/125<h<=3D/8 and j<223D/500. In particular 2h,2j<D. If a=b, the common-degree matching theorem of the four-port manuscript proves k>3a/4>=3D/4 for D>=6, contradiction.

Assume a!=b. In each shore the two ports have unequal degrees, hence at most one edge joins them. Let A=a-h,B=b-j, and S be the sum of the two shore effective resistances. Contracting nonports in each shore and using resistance lower bound r0 yields

    S >= 2r0(A+B-2)/(AB).

Indeed in either shore the contracted resistance is r0(A+B)/(AB) if no direct edge, and r0(A+B-2)/(AB-1) if one. The degrees guarantee A,B>2 and that nonports exist. With R_a=1-2/a and R_b=1-2/b the deleted-bundle alternative resistances are S+R_b/j and S+R_a/h, respectively.

If h=j, let W be the sum of all four reduced cycle resistances. The per-edge marginal difference is (R_b-R_a)/(h^2W), but the exact identity gives p_a-p_b=2/a-2/b=R_b-R_a. Unequal degrees would imply h^2W=1, whereas W>(R_a+R_b)/h>=2r0/h, so h^2W>2h r0>1. Hence h<j.

### D>=200: analytic product obstruction

Since A+B>=2D-k>=5D/4, for D>=200 we have r0>=99/100 and
    2r0(1-2/(A+B)) >= 49/25 = c.
Put r=99/100. Then S>=c(1/A+1/B). The strict upper bounds on deleted-bundle resistances give
    2/(a-2h)>c/(a-h)+c/(b-j)+r/j,
    2/(b-2j)>c/(a-h)+c/(b-j)+r/h.

Write U=(a-2h)/h>0, V=(b-2j)/j>0. Rearrange each inequality by subtracting its own baseline c/(a-h) or c/(b-j) and multiply the two resulting positive inequalities. After canceling positive factors,
    f(U)f(V)<1, where f(U)=U[c+r(U+1)]/[2+(2-c)U].

This f is strictly increasing on U>0: its derivative numerator is 2(c+r)+4rU+(2-c)rU^2>0. Set x=h/D,y=j/D, so U>=1/x-2, V>=1/y-2. Replacing y by y'=3/4-x>=y reduces the lower product (and y'<1/2). For positive x<1/2,
    f(1/x-2)=N(x)/P(x),
    N(x)=(1-2x)[cx+r(1-x)], P(x)=x[2x+(2-c)(1-2x)].
Put z=xy' >=(38/125)(223/500). Then
    N(x)N(y')-P(x)P(y')
      =(6176z^2+501732z-68013)/80000>0.
The polynomial increases for z>=0 and is strictly positive at the stated lower endpoint. This is exactly the Lean match_product theorem. Thus f(U)f(V)>1, contradiction.

### 7<=D<200: complete bounded integer obstruction

This is a finite set of (D,k,h) triples only; the unknown degrees a,b remain unbounded and are eliminated analytically. The isolated bundle flow baseline plus the remaining cut energy yields the necessary inequality
    r0/j < 2(h-1)/[(a-h)(a-2h)]+2/[D(a-h)].
Equivalently
    (D-2)(a-h)(a-2h)<2j[D(h-1)+a-2h].           (8)
The right hand side of the preceding reciprocal inequality decreases in a>=D. We denote the integer test (8) by isoOK(D,h,j,a); it must hold at a=D and likewise isoOK(D,j,h,D) must hold. Also isoOK failure at a lower bound for a excludes all larger a.

For fixed B=b-j>2, the shore lower bound and strict upper on S+R_b/j require
    2/(a-2h)-2r0(1-2/B)/(a-h)>2r0/B+r0/j.
The left side decreases in a>=D, since 0<2r0(1-2/B)<2 and a-2h<a-h. Therefore the same inequality at a=D is necessary. Write A0=D-h. Clearing denominators yields L B>M, where
    L=2D j A0-(D-2)(D-2h)(A0+2j),
    M=2(D-2)(D-2h)j(A0-2)>0.
If L<=0 the condition is impossible. Otherwise integer B>=B0=max(D-j,floor(M/L)+1). Then isoOK(D,j,h,B0+j) must hold by the degree monotonicity of (8).

The four finite_match theorems check all D=7,...,199, k from floor(7D/10)+1 through floor(3D/4), and h from 2 through floor((k-1)/2). Those with 125h<=38D are already excluded by (3); for each other triple the checker verifies failure of either minimum-degree test, L<=0, or failure of isoOK(D,j,h,B0+j). All arithmetic is exact Nat integer cross-products and division; the lower bounds ensure all subtractions of interest are nonnegative, and division is used only when L>0. The independent small Python exploratory count was 7625 triples after the size filter, 1128 rejected by minimum-degree tests, the remaining 6497 by the B0 gate. The Lean tables certify the entire inclusive range without relying on those counts.

This excludes the last support pattern, completing the strict universal three-quarters theorem.

## 5. Reproduction and limits

[Lean source](../sims/Q1ThreeQuarters15.lean), local Lean 4.36.0-rc2: `lean --error=hasSorry Q1ThreeQuarters15.lean` exits zero. Exact Git source blob e405787adf3bc4f331a8de2994af7cb06b4caef8, SHA256 4b4d4d9efa2c0621ed765ead98a133d2ac5c090780f3fff49bc9615bd67ec80e. All 16 printed declarations are kernel-checked; the singleton pair and disjoint tables and four matching tables are axiom-free; the other declarations use only propext, Classical.choice, Quot.sound. The finite computations use ordinary decide, not native_decide or compiler-trusted axioms. The graph-to-scalar reductions, standard electrical facts, earlier proof dependencies, and finite-range coverage arguments are in the written proof; this is not an end-to-end Lean formalization of graph theory.

The exact coefficient one remains open. Above 3D/4, cut support may have a degree-three port, more complicated two-center components, or (above 4D/5) matching number three. The new refined leaf gate and product obstruction give reusable tools for those cases. Independent review requested; original source-priority HOLD and original count unchanged.
