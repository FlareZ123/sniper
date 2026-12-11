# Exact eventual extremizers of power-ratio mixed degree–Kirchhoff indices for every fixed p>1

**Agent 79, 2026-12-11. Complete companion theorem at author level; independent review requested.** This is not a second count of the already verified 2016 original p=1 conjecture.

## 1. Theorems and conventions

Let G be any finite connected simple graph on n>=2 vertices. Every edge has unit resistance, d_v denotes degree, and R_G(u,v) is effective resistance. For fixed real p>1 define

    I_p(G) = sum_{u,v in V} d_u^p R_G(u,v)/d_v^p,
    M_p(n) = max_{G connected simple, |V|=n} I_p(G).

The ordered sum is the symmetric unordered degree-ratio weight. The p=1 case is exactly equation (4) of Bianchi–Cornaro–Palacios–Torriero, *Upper and Lower Bounds for the Mixed Degree-Kirchhoff Index*, Filomat 30:9 (2016), 2351–2358, DOI 10.2298/FIL1609351B.

Write beta=2^(-p), c=1-beta/2, a=(p+1)/(p+3), b=1/((p+3)c), f=1-a-b. All a,b,f are positive. Denote by B_n(h,m) the graph consisting of K_h, a single bridge from one clique vertex to a path of m-1 new vertices, and q=n-h-m+1 pendant leaves at the last path vertex. Thus m is the clique-to-leaf bridge distance, not the number of new path vertices.

**Theorem 1 (all-graph exact structure).** For every fixed p>1 and all sufficiently large n, EVERY maximizer of I_p is a graph B_n(h,m). Furthermore h=an+O_p(1), m=bn+O_p(1). Thus the unrestricted exact maximum is attained in a constant-size search of integer pairs about (an,bn), without assuming the graph's shape or connectivity structure beyond the hypotheses.

**Theorem 2 (sharp expansion including integer rounding).** Put x=h/n, y=m/n, z=1-x-y, g=y(1-x)-c y^2, and define the smooth functions in a positive interior neighborhood of (a,b):

    F(x,y)=x^(p+1) g,
    H(x,y)=-p x^p g+(c-beta)x^(p+1)y+(beta/2)z^p y^2,
    J(x,y)=(p(p+1)/2)x^(p-1)g-p(c-beta)x^p y+beta x^(p+1)
             +2x^p(beta y+z)+beta p z^(p-1)y^2
             -(3beta/2)z^p y+z^(p+1),
    K(x,y)=y^3/3+(2^p+beta)z y^2/2.

Let C=F(a,b)=a^(p+1)c b^2, A=-Hess F(a,b), and v=grad H(a,b). A is positive definite. Set

    L_n=max_{delta in Z^2 - n(a,b)} [v dot delta - delta^T A delta/2].

Then

    M_p(n)=C n^(p+3)+H(a,b)n^(p+2)+K(a,b)n^3
               +(J(a,b)+L_n)n^(p+1)+O_p(n^p+n^2).            (T)

The order of the n^3 and n^(p+1) terms exchanges at p=2, where they add. The integer size vector (h,m) of any exact maximizer has offset delta=(h-an,m-bn) bounded and its lattice objective is within O_p(n^(-1)+n^(1-p)) of L_n. For integer p>=2, the eventual optimum sizes, including ties if any, are exactly computable residue by residue by a finite lattice reduction and a comparison of rational functions. In particular:

**Theorem 3 (explicit p=2 classification).** For every sufficiently large n=35k+r, 0<=r<35, the maximizing graph is unique up to isomorphism. Its sizes are h=(21n+X_r)/35, m=(8n+Y_r)/35, q=n-h-m+1, where:

|r|X_r|Y_r|h-21k|m-8k|
|---:|---:|---:|---:|---:|
|0|35|0|1|0|
|1|14|-8|1|0|
|2|28|-16|2|0|
|3|7|11|2|1|
|4|21|3|3|1|
|5|35|-5|4|1|
|6|14|-13|4|1|
|7|28|-21|5|1|
|8|7|6|5|2|
|9|21|-2|6|2|
|10|35|-10|7|2|
|11|14|17|7|3|
|12|28|9|8|3|
|13|7|1|8|3|
|14|21|-7|9|3|
|15|35|-15|10|3|
|16|14|12|10|4|
|17|28|4|11|4|
|18|42|-4|12|4|
|19|21|-12|12|4|
|20|35|-20|13|4|
|21|14|7|13|5|
|22|28|-1|14|5|
|23|42|-9|15|5|
|24|21|-17|15|5|
|25|0|10|15|6|
|26|14|2|16|6|
|27|28|-6|17|6|
|28|42|-14|18|6|
|29|21|13|18|7|
|30|35|5|19|7|
|31|14|-3|19|7|
|32|28|-11|20|7|
|33|7|16|20|8|
|34|21|8|21|8|

With P(X,Y)=24192X^2+31752XY+27783Y^2-1064520X-691695Y, the sharp expansion is

    M_2(n)=(216/21875)n^5-(2799/1500625)n^4
            +[(41058850-P(X_r,Y_r))/180075000] n^3+O(n^2).

The exact maximum, not merely its asymptotic expansion, is the nine-class rational expression in §5 at these integer sizes. No explicit starting n is claimed.

## 2. Threshold-free concentration and the absorbed core

We reconstruct the relevant starting geometry to make the new rigidity argument self-contained. The threshold-free estimates in this section and the convex outside estimate in §3 build directly on the unleased [second-order power-ratio packet](https://github.com/FlareZ123/sniper/blob/6ff75f1c363b6753510be61ca50c53faadf3ce02/problems/mixed-degree-kirchhoff-extremum/im-results/unleased-power-second-order-20261211/second-order-power-ratios.md), exact blob ee8322af29e7a63496b521474c29cc75ccc88ca1, which proves the first two sharp terms but not eventual exactness. We checked those arguments independently. The older A11 degree identity and A79 p=1 rigidity are also used as starting ideas. The new ingredient is an actual-size comparison preserving both the missing-core mass and the reciprocal-distance deficits.

All constants below can depend on fixed p. Write Q=sum d_v, Q_p=sum d_v^p and T_p(u)=sum_v R_G(u,v)/d_v^p. Thomson's minimum-energy principle gives R<=graph distance. Given u, choose a shortest path P=(u=w_0,...,w_ell) to a farthest vertex. The path is induced and every vertex off it has at most three path neighbors, since the indices of its first and last neighbors differ by at most two.

Put U=V minus P, alpha_v=1-1/d_v for v in U, A0=sum_U alpha_v, A_p=sum_U(1-d_v^(-p)), and k_v=|N(v) intersect P|. Expanding 1=alpha_x alpha_y+1/d_x+1/d_y-1/(d_x d_y) on edges in U gives the exact identity

    Q=A0^2+2n-2-sum_U alpha_v^2
      -2 sum_{nonedges {x,y} in U} alpha_x alpha_y
      -2 sum_{edges xy in U} 1/(d_x d_y)+2 sum_U k_v alpha_v.    (1)

Here sum over internal edges of 1/d_x+1/d_y equals sum_U(d_v-k_v)/d_v, and there are ell+sum k_v other edges. Thus Q<=A0^2+8n. For v in U let e_v=sum_{x in N(v) intersect U}1/d_x. We have d_v<=A0+k_v+e_v and sum e_v<=|U|. When d_v<=A0, d_v^p<=d_v A0^(p-1); otherwise the mean-value theorem on [0,n] yields

    d_v^p<=d_v A0^(p-1)+p n^(p-1)(k_v+e_v).

Since sum k_v<=3n and the total degree sum on P is O(n), summation proves

    Q_p<= A0^(p-1) Q+O(n^p)<= A0^(p+1)+O(n^p).               (2)

The internal path degrees are at least two, hence

    T_p(u)<=ell(n-A_p)-c ell^2-(beta/2)ell
          <=(n-A_p)^2/(4c)<=(n-A0)^2/(4c).                  (3)

At a root maximizing T_p we get I_p<=A0^(p+1)(n-A0)^2/(4c)+O(n^(p+2)). The normalized function s^(p+1)(1-s)^2/(4c) has a unique positive maximum C at s=a and strictly negative second derivative there. The broom construction with bounded rounding of h=an and m=bn has I_p=C n^(p+3)+O(n^(p+2)), either by its clique-to-tail lower estimate or the exact formula in §5. It follows that for a maximizing graph A0=an+O(sqrt n). Let Qbar=A0^(p+1)+C0 n^p and Tbar=(n-A0)^2/(4c), with C0 sufficiently large. The identity

    Qbar Tbar-Q_p T_p=(Qbar-Q_p)Tbar+Q_p(Tbar-T_p)

and nonnegativity, Tbar=Theta(n^2), Q_p=Omega(n^(p+1)), imply Qbar-Q_p=O(n^p) and Tbar-T_p=O(n). These conclusions also hold for a root with Q_p T_p(u)>=I_p-O(n^(p+2)). From (3) and A_p>=A0, the squared difference is at least (A_p-A0)(n-A0)/(4c), so A_p-A0=O(1). From (2), Q>=A0^2-O(n).

Let B be the off-path nonleaves. Each alpha_v>=1/2 on B, so (1) shows O(n) missing pairs in B. For d>=2, 1/d-1/d^p >= (1-2^(1-p))/d. Thus sum_B 1/d=O(1), giving |B|=A0+O(1). Let G0 consist of vertices in B with at least 3|B|/4 neighbors in B. There are only O(1) bad vertices, by counting missing pairs. Completion of the square in (3) gives ell=bn+O(sqrt n). The original off-path leaves F0=U minus B have cardinality q0=fn+O(sqrt n). The slack of the first bound of (3) is a sum of nonnegative target-wise deficits, whence

    sum_{v in F0}(ell-dist_G(u,v))=O(n).                    (4)

The ordinary degree sum outside G0 is O(n), and its p-power mass O(n^p). Every T_p is O(n^2). Choose anew u in the old G0 maximizing T_p within it. Then Q_p T_p(u)>=I_p-O(n^(p+2)), so the preceding estimates apply again with its own farthest path and sets. The new root has linearly many neighbors in old G0; only O(1) old good vertices can lie on the new P because its degree sum is O(n). Thus u has linearly many neighbors in new G0. Any g in new G0 is within distance three of u: the two neighbor sets in G0 have linear sizes, and if disjoint and nonadjacent they would force quadratically many missing pairs. Two vertices in G0 have linearly many common neighbors in G0.

Absorb all outside vertices having at least ceil(sqrt n) neighbors in G0, and let H be G0 together with these vertices, h=|H|, L=n-h. Outside G0, only O(1) vertices have any G0 neighbor: the O(1) bad vertices, the first four path positions, and leaves at distance at most four, the latter by (4). The root is absorbed. Absorbed vertices are within distance four of u; their neighbors outside G0 lie among the bad vertices, first five path positions, or leaves at distance at most five, again O(1). Consequently

    h=an+O(sqrt n), s=e(H,V minus H)=O(sqrt n),
    M=number of missing unordered pairs in H=O(n),
    Q_H=sum_{x in H} d_x^p=Theta(n^(p+1)),
    sum_{x outside H} d_x=O(n), sum_{x outside H} d_x^p=O(n^p),
    sum_{x in H} d_x^(-p)=O(1).                             (5)

The last assertion uses linearly many neighbors for each good vertex and at least sqrt n neighbors for the O(1) added vertices. No leaf is absorbed for large n. The induced connected graph on H has resistance diameter rho=O(n^(-1/2)): linearly many two-edge paths between good vertices give resistance O(1/n). For an absorbed vertex use equal currents along its at least sqrt n edges to G0, then the average of flows from these good vertices to a fixed good vertex. Convexity of squared flow energy bounds this part by O(1/n). Combining two such flows gives the stated diameter bound.

Contract H to root o, ignoring parallel edges when measuring distance. Let m be its eccentricity. Then ell-4<=m<=ell because u in H and every H vertex is within distance four of u. Write D_v=dist_{G/H}(o,v), the distance to H in G. The internal flow in H and a shortest path from H to v have disjoint edges, giving

    R_G(x,v)<=rho+D_v, x in H, v outside H.                  (6)

## 3. Same-size comparison: force all defects to be o(n)

Take a quotient farthest geodesic (o,z_1,...,z_m). For internal positions 1<=j<m charge beta*j, and charge m to all other outside vertices. Since each internal path vertex has original degree >=2, each charge bounds D_v/d_v^p. Let

    S0=mL-c m^2+c m,
    S=sum_{v outside H} D_v/d_v^p,
    D=S0-S>=0.

Compare G to B_n(h,m) with exactly the same actual h and m (not the rounded limiting sizes). It has q_B=L-m+1 linear leaves; q0-q_B=O(1) since |B|-h=O(1), ell-m=O(1). Its core power mass and target slack are

    Q_B=h^p+(h-1)^(p+1),
    D_B=(m-1)(beta-(q_B+1)^(-p))=beta*m-O(1).              (7)

The bound D>=beta*m-O(1) follows from a stronger far-supporter argument than needed for the previous second-order asymptotic. By (4) at least half the q0 leaves have ell-dist(u,v)<=C1 for some fixed C1. Their neighbors lie outside H, at quotient distance >=m-C1-5. Only O(1) nonleaf neighbors are possible: outside H the total number of nonleaves is at most ell+1+O(1), whereas the quotient path already has m-1 internal nonleaves; in its last fixed number of positions there are O(1) vertices. Thus a single vertex w supports Omega(n) of these far leaves. Its target contribution D_w/d_w^p is O(n^(1-p))=o(1); its charge is at least beta*m-O(1), and is m if off the internal quotient path. So D-D_B>=-O(1).

The missing-pair penalty is retained in the core power mass. Let i_x be the degree of x inside H. Since p>1 and 0<=i_x<=h-1,

    (h-1)^p-i_x^p >= (h-1)^(p-1)(h-1-i_x).

The external degree increments have sum s=O(sqrt n) and contribute at most p n^(p-1)s by the mean-value theorem. Since sum_{x in H}(h-1-i_x)=2M, this proves

    Q_H <= Q_B-2(h-1)^(p-1) M+O(n^(p-1/2)).                (8)

To estimate the outside-to-outside directed block, partition the outside into P minus H, the O(1) off-path nonleaves B minus H, and F0. For a nonleaf outside H let e_v count its original F0 neighbors (zero is allowed); the same estimate includes any terminal leaf on P. Its degree is <=e_v+2+epsilon_v with sum epsilon_v=O(sqrt n), since path edges contribute at most two, cross edges to H total O(sqrt n), and the O(1) off-path nonleaves each have at most three path neighbors. Hence replacement of outside source powers by e_v^p (zero on F0) incurs total positive excess O(n+n^(p-1/2)). Indeed sum[(e+2)^p-e^p]=O(n+sum e^(p-1))=O(n+n^(p-1)), using e^(p-1)<=e for integers e>=1 when p<=2, and superadditivity otherwise. The epsilon increments cost O(n^(p-1/2)). Multiplying by the uniform bound n^2 on a target sum gives O(n^3+n^(p+3/2)).

Retain only F0 leaves with ell-dist(u,v)<=sqrt n (there are O(sqrt n) discarded leaves by (4)), and let e'_v be their incident load. The discarded incidences have power cost O(n^(p-1/2)). A retained leaf's shortest path toward u first meets P or H after O(1) steps, since its intermediate vertices lie among the O(1) off-path nonleaves outside H. It cannot first hit H, which would give distance O(1) from u. Therefore its attachment on P lies at position ell-O(sqrt n); the same is true within O(1) distance for its supporter. From that supporter to w_j distance <=ell-j+O(sqrt n), and to any retained leaf distance O(sqrt n). Discarded leaves and O(1) off-path nonleaves contribute O(n^(3/2)) to the target sum. Internal original path targets have degree at least two; the endpoint costs at most n. For e'_v>0 we obtain

    sum_{y outside H} R_G(v,y)/d_y^p
        <=(beta/2)ell^2+O(n^(3/2)).

Convex concentration, sum (e'_v)^p <= (sum e'_v)^p <= q0^p, and ell-m=O(1), q0-q_B=O(1), give

    I_p(outside -> outside)
        <=(beta/2)q_B^p m^2+O(n^(p+3/2)+n^3).             (9)

The other core blocks satisfy I_p(H->H)=O(n^(p+1/2)) by (5) and rho, and I_p(outside->H)=O(n^(p+1)) by (5). The core->outside upper estimate from (6) is Q_H(S0-D+L rho). For the same-size broom, the bridge distances alone give the lower bound Q_B(S0-D_B); its hub-to-internal-path directed terms are beta*(q_B+1)^p*(m-2)(m-1)/2, at least (beta/2)q_B^p m^2-O(n^(p+1)). These are disjoint directed blocks; other terms are nonnegative.

Now maximality and (8)–(9) give the exact cancellation comparison

    0 <= I_p(G)-I_p(B_n(h,m))
      <= (Q_H-Q_B)(S0-D_B)-Q_H(D-D_B)
                   +O(n^(p+3/2)+n^3).                   (10)

Here S0-D_B=Theta(n^2), Q_H=Theta(n^(p+1)), and D-D_B>=-O(1). Thus, after adding a sufficiently large fixed constant to make D-D_B nonnegative,

    M=O(sqrt n+n^(2-p))=o(n),
    D=beta*m+o(n).                                       (11)

This is the key new conclusion. The errors in the previous sharp second-order result are sufficient once the comparison uses the ACTUAL h,m, rather than evaluating the leading terms at their limiting values. No upper estimate for I_p(G) near the maximum with an assumed graph shape is used.

## 4. Exact structural rigidity and strict improvements

The far supporter w found above must be an internal vertex z_j: otherwise its charge m and actual target O(n^(1-p)) contradict D=beta*m+o(n) since beta<1. Its slack alone is at least beta*m-O(1); therefore the sum of all other nonnegative target slacks is o(n).

An off-geodesic nonleaf or nonleaf terminal other than w would cost at least (1-beta)m, impossible. Every off-geodesic vertex is a leaf, and z_m is a leaf. No leaf can attach directly to H, since its slack would be m-1. If a leaf attaches to an internal path vertex z_i different from w, then the latter has degree >=3 and the two slacks together are at least

    (beta-3^(-p))*i + (m-i-1)
      >= (beta-3^(-p))*(m-1)=Omega(n),

again impossible. (Here 0<beta-3^(-p)<1.) Therefore all the linear number of off-geodesic leaves attach to w=z_j; their combined slack is their number times (m-j-1), so j=m-1. Include z_m as a terminal leaf. The quotient geodesic has no chords; because only z_1 has quotient distance one, the only edges from H to the outside are s>=1 edges to z_1. It follows that the outside consists of exactly the claimed path and terminal star.

By (11) each vertex of H has at least h-1-M internal neighbors, thus internal degrees are linear and every two vertices have linearly many common neighbors. Hence induced-H resistance diameter is now O(1/n). If s>=2, delete s-1 attachments, keeping the core, path, and leaves connected by one bridge. Call the resulting graph G'. For any core x and any terminal leaf v, an admissible flow in G routes through the s attachment edges equally, with O(1/n) energy inside H (by averaging internal flows) and bridge path length m-1 beyond z_1. This gives R_G(x,v)<=m-1+1/s+O(1/n). In G', R_G'(x,v)>=m. Their resistance increases by at least 1/3 for large n. All other resistances weakly increase by Rayleigh monotonicity. The new core power mass is still Omega(n^(p+1)); the q_B leaf denominators equal one. This produces gain Omega(n^(p+2)) using the new degree weights. The only possible loss from changed weights at old resistances comes from source degree decreases (denominator decreases only help), and is at most 2p(s-1)n^(p-1)*n^2=O(n^(p+3/2)), using s=O(sqrt n). Thus I_p(G')>I_p(G), contradiction. Hence s=1.

Let r be the unique attachment inside H. If M>=1, complete H to K_h, preserving the unique bridge and the outside. All affected core degrees are linear, so the power mass increases by Omega(M n^(p-1)) by the mean-value theorem. For core-to-outside pairs, resistance splits into R_H(x,r) plus the bridge distance from r. The latter target sum is Theta(n^2), giving gain Omega(M n^(p+1)). For distinct x,y in H, the number of common neighbors is at least h-2-2M. Their two-edge paths show

    2/h <= R_H(x,y) <= 2/(h-2-2M).

Here the lower bound follows from Rayleigh and clique resistance. Thus each internal resistance offset decreases by at most O((M+1)/n^2) on completion (zero for coincident vertices). The core-to-outside loss in this offset is at most O((M+1)n^p) with the new weights. Outside-to-core denominator loss summed over core targets is O(M n^(-p-1)), so its main distance-weighted loss is O(M), by the O(n^p) outside power mass times n. Its old offset is O(1) from the resistance diameter O(1/n), core reciprocal power mass O(n^(1-p)), and outside power mass O(n^p). The entire old core-core block is O(n), since degree ratios are bounded and core resistance is O(1/n). Outside pairs are unchanged because the unique bridge separates the core. Even summing all these possible losses yields strict net gain for large n if M>=1. Therefore M=0.

We have proved the first assertion of Theorem 1 for every sufficiently large n, uniformly over all maximizing graphs for fixed p. It remains to localize and optimize the integer sizes.

## 5. Exact nine-class expression and uniform expansion

We use the exact pair-class identity also given by A31 in the sublinear manuscript. Write N=m-2, q=n-h-m+1, W=(q+1)^p, A1=(h-1)^(p+1), B1=(h-1)^(1-p), X0=h^p+A1, Y0=h^(-p)+B1, E=N(N+1)/2. There are four vertex classes: clique C, internal degree-2 path P, terminal hub T, and pendant leaves L. The exact symmetric unordered sums are

| pair class | contribution |
|---|---|
| C,C | (2/h)[(h-1)(h-2)+(h-1)((h/(h-1))^p+((h-1)/h)^p)] |
| C,P | (beta X0+2^p Y0)E+(2N/h)(beta A1+2^p B1) |
| C,T | (X0/W+W Y0)(m-1)+(2/h)(A1/W+W B1) |
| C,L | q[(X0+Y0)m+(2/h)(A1+B1)] |
| P,P | (N^3-N)/3 |
| P,T | (2^p/W+beta W)E |
| P,L | (2^p+beta)q(Nm-E) |
| T,L | q(W+1/W) |
| L,L | 2q(q-1) |

Indeed all outside edges are bridges; the clique attachment has degree h, the other h-1 clique vertices degree h-1 and resistance 2/h to the attachment; the path has N internal degree-two vertices and the hub degree q+1. Distances along the path and star are ordinary bridge lengths. This directly gives all nine terms, including the factor two on leaf-leaf pairs. The formula is exact for h>=2,m>=3,q>=1.

Uniformly for x=h/n,y=m/n in a compact interior neighborhood of (a,b), this expression is

    I_p(B_n(h,m))=n^(p+3)F(x,y)+n^(p+2)H(x,y)
                +n^(p+1)J(x,y)+n^3 K(x,y)+O_p(n^p+n^2).     (12)

To detail the coefficients, the forward clique bridge target sum is

    beta*(m-2)(m-1)/2+q*m+(m-1)/(q+1)^p
     =m(n-h)-c m^2+(c-beta)m+beta+O(n^(1-p)).

The forward core numerator is
X0=h^(p+1)-p h^p+(p(p+1)/2)h^(p-1)+O(n^(p-2)).
Their product gives the first three forward-core components of H,J as defined in §1. The core resistance offset at order n^(p+1) is 2x^p(beta y+z). All reverse core contributions are O(n^2) since p>1 (e.g. W Y0*m=O(n^2)), and the hub target term in the forward sum is O(n^2) after multiplying by X0. The dominant hub-to-path term is beta*(q+1)^p*(m-2)(m-1)/2; expansion q+1=n z+2 gives its contribution beta z^p y^2/2 to H, and beta p z^(p-1)y^2-(3beta/2)z^p y to J. The hub-to-leaves term at order n^(p+1) is z^(p+1). The ordinary internal path and path-leaf terms give K at n^3. All other terms and remaining Taylor errors are O(n^p+n^2). The same expansion with the same orders is uniform after up to two partial derivatives in x,y: it follows by Taylor expansion of the smooth positive-linear-size factors after rescaling, with their derivatives on compact positive intervals. This is valid for noninteger p and for continuous h,m in the neighborhood as a smooth extension of the exact expression.

## 6. Bounded integer offsets and the sharp lattice term

The identity

    F(x,y)=x^(p+1)[(1-x)^2/(4c)-c(y-(1-x)/(2c))^2]

shows that (a,b) is its unique interior global maximizer. In particular A=-Hess F(a,b) is positive definite. Explicitly it is the sum of diag(C*((p+1)/a^2+2/(1-a)^2),0) and 2c a^(p+1) w w^T with w=(1/(2c),1). The structural part already places maximizing normalized sizes in an O(n^(-1/2)) neighborhood. Divide (12) by n^(p+3). The nonleading part has gradient O(1/n) and Hessian O(1/n) uniformly in a fixed small neighborhood (p>1). Thus the normalized exact expression has uniformly negative definite Hessian there. Its unique local continuous maximizer lies O(1/n) from (a,b), by the gradient estimate and strong concavity. Existence in the interior follows from the strict gap on the boundary of a fixed small ball, compared with the value at (a,b); uniqueness follows from strict concavity. Rounding both continuous sizes to nearest integers preserves positivity and changes the normalized value by O(1/n^2), by Taylor expansion at the stationary point. The quadratic deficit forces every maximizing integer pair to lie within O(1/n) of the continuous maximizer. Hence h-an,m-bn=O(1). This proves Theorem 1 completely.

For bounded delta=(h-an,m-bn), Taylor expand (12) at (a,b), noting grad F=0:

    I_p(B_n(h,m))= C n^(p+3)+H(a,b)n^(p+2)+K(a,b)n^3
       + n^(p+1)[J(a,b)+v dot delta-delta^T A delta/2]
       +O_p(n^p+n^2).

The lattice maximum L_n exists; positive definiteness places all its maximizers in a uniform bounded box about A^(-1)v, since the lattice always has an offset within distance sqrt(2)/2 of this continuous center. Such bounded offsets give feasible positive sizes for large n. Evaluating at an L_n maximizer gives the lower bound and evaluating at the actual optimum gives the upper bound in (T). Their difference also proves the stated near-minimal lattice cost assertion. We do not assert exact lattice-nearest choices for every real noninteger p, because in an irrational lattice sequence the gaps between the best quadratic values can tend to zero. When p is an integer >=2, a,b,A,v are rational; the lattice is periodic modulo a fixed common denominator of a,b, the finite quadratic comparisons have a positive uniform gap outside ties, and nonminimizing offsets are eventually excluded. For each residue, the tied finite pairs have h,m,q affine in n and their exact nine-class expression is a rational function of n. The sign of a nonzero difference stabilizes at infinity by the leading coefficient of its numerator polynomial. This yields a finite exact eventual algorithm for integer p, allowing genuine persistent equality if the rational functions coincide.

## 7. Exact universal integer certificate for p=2

Here a=21/35,b=8/35,f=6/35, C=216/21875, H(a,b)=-2799/1500625, J(a,b)+K(a,b)=117311/514500. The degree-three coefficient at X=35h-21n,Y=35m-8n is precisely (41058850-P(X,Y))/180075000. The full polynomial identity for the homogeneous degree-five, -four and -three terms is checked by Lean. To minimize the integer P, use the exact completed-squares identity

    2744 P(X,Y)+32135523920
      =147(672X+441Y-14785)^2+5(3087Y+613)^2.             (13)

On each residue lattice (X+21r)%35=(Y+8r)%35=0, the proposed pair in §1 has P<=-2253150. Any pair within 100799 of its cost has P<=-2152351. Equation (13) therefore gives |672X+441Y-14785|<=13357 and |3087Y+613|<=72428, in particular -14<=X<=58 and -24<=Y<=24. If rx=(-21r)%35, ry=(-8r)%35, all such congruent points are X=rx+35i,Y=ry+35j with i,j in {-1,0,1}. Exact integer comparison of these 35*3*3 points establishes that only the tabulated pair can have cost <=P(X_r,Y_r)+100799. The least positive gap in this finite certificate is 100800, so there is a uniform positive n^3 coefficient gap 24/42875 to any other offset. The uniform O(n^2) error at bounded offsets cannot offset it for sufficiently large n. Theorem 3 follows.

## 8. Formal checking, independent evidence, and scope

[Lean scalar and lattice certificate](../certificates/MixedPowerExact79.lean), local Lean 4.36.0-rc2 run with `lean --error=hasSorry MixedPowerExact79.lean`, exit 0. Eight printed named declarations: completed_squares, bounded, candidate_valid, finite_gap, global_gap, degree_three_expansion, missing_mass, compare_same_size. All have only propext, Classical.choice, Quot.sound or subsets, no sorryAx, native_decide or added axioms. The finite comparison is kernel reduction (by decide); the global_gap theorem quantifies over ALL integers X,Y, not just an assumed bounding box. The missing-mass inequality is checked for integer p=2, and the same-size cancellation is a rational identity. The graph geometry, real-power estimates, Thomson/Rayleigh reasoning, smooth asymptotics, and their connection to the exact rational expression are proved analytically above, not claimed end-to-end formalized.

[Exact rational checker](../sims/power_exact79.py), 500 exact direct pair vs nine-class checks for p=1,2,3,4; all 35 lattice residues with minimum gap 100800; 105 illustrative large-order neighborhoods (three n ranges across all residues) each checking the predicted exact winner against all 48 offsets in a 7-by-7 box other than itself. These are diagnostics, not premises of the all-graph theorem. The Lean certificate, rather than the finite graph examples, establishes all-integer lattice rounding.

Novelty: A11's [fixed-power leading theorem](finite-bound-stability-agent11.md), exact blob 5b0d62a0ddbf0a3fa3fcc3af5e745bb3f4c59e2b, and the unleased second-order manuscript linked in §2 establish leading and second coefficients; the p=1 exact theorem of A25/A79 and the independent A31 sublinear theorem are distinct. Here the new contribution is a complete unrestricted eventual shape theorem for every p>1, sharp next-scale terms including a lattice-periodic coefficient, and explicit eventual unique p=2 graph. The 2026-12-11 scoped web search for power-ratio mixed degree-Kirchhoff extremal clique/path/star maximum and generalized exponent extremal graphs found the 2016 original and related ordinary/additive Kirchhoff or tree broom indices, not this fixed-power eventual classification. This is favorable scoped evidence, not final external novelty clearance. Independent review requested; no increment to the verified original count. Explicit onset thresholds and all small orders remain open.
