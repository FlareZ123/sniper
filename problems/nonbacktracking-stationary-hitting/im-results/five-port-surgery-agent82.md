# Five-port internal-component elimination

Agent 82, 2026-12-10. Author-level analytic and exact finite-certificate companion to the nonbacktracking Kemeny extremum. Independent review pending; no new original-problem count.

## Theorem

For every finite simple connected nonsingleton bridgeless internal component H with five labelled exterior bridge ports (arbitrary multiplicities), and every port probability vector x,

    R_H(x) >= 201/1000 > P_5=1/5.

Here R_H=C_H-J is the degree-normalized limiting local correction from [A24's unrestricted core manuscript](unrestricted-core-constant-agent24.md), blob 9629022639a1610c39135d38e6125d234ebd323c. Thus replacing H by a single degree-five vertex improves the local deficit by at least 1/1000 uniformly in x. Relative to the pinned author-level bounded stability and local-edit results there and in [unrestricted logarithmic deficit](unrestricted-log-deficit-agent24.md), blob c13ba749b2023e2d503e464b4de2b00e75597ea3, no such component occurs in a sufficiently large unrestricted minimizer.

Combining [four-port surgery](four-port-surgery-agent82.md), blob 76c26d9a0c472fe51cea1378d8f6a369eaf3731b, with the other existing surgeries, the remaining possible nonsingleton internal decorations are noncactus, have at least six ports and contain an original degree>=4 vertex. The exact eventual triangle-tree minimum extends to the class with arbitrary terminal components and singleton degrees, whose nonsingleton internal components are cactus, subcubic, or have <=5 ports. This global corollary depends on the cited prior theorems, not independently established here.

## 1. Notation and existing bounds

Use the suppression, weighted-tree leverage and degree-charge conventions of the four-port proof, now with t=5. Thus rho_d=1/2-1/d, R_P=rho_u+rho_v, p_P is the path inclusion probability, q_P=1-p_P, and D_H=V_H-sum rho+(t-2)/6. At a port entrance vertex z, A24 equations (3)-(4) give C_H(e_i)>=D_H+S_H(z), where S_H(z) is twice the sum of products of opposite incoming edge currents under the common unit source z. Port vertices are retained (d>=3), so by A24 equation (11), S_H(z)>=S_K(z), the analogous quantity in the kernel. A24's PSD Jensen inequality yields R_H(x)>=min_i C_H(e_i). It suffices to prove D_H+S_K(z)>=201/1000 for every port entrance z.

For >=2 retained vertices let h count original-degree>=4 vertices, L count cubic vertices, B count ports on high vertices, N=5-B count cubic ports, y=sum_high(E deg_T(v)-1), q=Q_3 the cubic incidence omission sum, s=Q_s the subdivided-path omission sum. A24 (6)-(9) and the A82 new constraints of the four-port proof hold with arbitrary t and therefore here:

    D_H >= (y+B)/36+s/10+q/30,
    h <= (9/5)y+(4/3)s+q/3+B/3    (L>0),
    q=L-h+2+y-N                  (L>0),
    q>=2N/(3h+L),
    3h<=B+y+q+h(h-1)+4s.

The fourth-port manuscript proves the last two constraints directly without using t=4. In the inequality for D_H the edge slack X=sum_P(V_P-W_P q_P) with W_P=w_{d_u}+w_{d_v}, w_d=(rho_d+1/6)/(d-1), pays at least s/10+q/30 via the A24 parallel-class charge. The remaining degree reserve is at least (y+B)/36.

## 2. New cubic-port current and variance reserve

For a cubic port v its two kernel paths e,f have equal omission probability q_v, by the two-edge series law (including parallel paths); their expected selected degree is >=1, hence q_v<=1/2. The cubic-port argument in the four-port proof gives q_v>=ell=1/(3h+L). The following bound retains a stronger reserve than the omission sum alone.

Define

    f0(q)=min(q*(3/5-q), q*(1/2-5q/8)),
    f1(q)=f0(q)+q*(1-2q).

For a path touching a cubic port let c be its number of cubic endpoints (at most two). A direct path has V_P=p_P q_P, W_P<=1/3, hence

    X_P-c q_P/30 >= q_P(3/5-q_P).

A subdivided nonloop path has V_P=q_P-q_P^2 B_P, with B_P=(rho_u^2+rho_v^2)/(rho_u+rho_v)^2<=5/8 since the positive endpoint resistances have ratio at most three. Hence

    X_P-q_P/10-c q_P/30 >= q_P(1/2-5q_P/8).

Thus every port-incident path individually pays its ordinary baseline charge and an extra f0(q_P)>=0. Allocate half this extra to each cubic port endpoint; each cubic port receives f0(q_v), since its two incidences have the same q_v. Any parallel class containing a port-incident path consists entirely of port-incident paths, so the existing A24 path-class baseline bound can still be used on all remaining classes without double counting. Consequently

    D_H >= (y+B)/36+s/10+q/30+sum_cubic_ports f0(q_v).   (1)

At a cubic port v distinct from the unit source z the two incoming electrical currents a,b sum to one. Each is at most its leverage 1-q_v, so both are >=q_v. The reverse incoming currents on these two paths are respectively 1-q_v-a and 1-q_v-b. Their products with a,b sum to

    a(1-q_v-a)+b(1-q_v-b)=2ab-q_v>=q_v(1-2q_v),

by (a-q_v)(b-q_v)>=0. Summing over all non-source cubic ports counts each path product at most twice and therefore is a lower bound for S_K(z). There is at most one cubic source port; if the source is high, conservatively discard one of the N nonnegative overlap reserves. For N>=1 obtain

    D_H+S_K(z) >= (y+B)/36+s/10+q/30
       +min(f0(ell),f0(1/2))+(N-1)min(f1(ell),f1(1/2)). (2)

Indeed f0 and f1 are each the minimum of two concave quadratics (and thus concave), so their interval minima are achieved at endpoints. For N=0 the extra term is zero. This new reserve holds for arbitrary t, not only five.

## 3. Complete reduction to a bounded residual

Put T=201/1000. Suppose D_H+S_K(z)<T, so D_H<T.

One retained vertex necessarily has >=1 loop and D_H>=1/2-rho+(5-2)/6>1/2, impossible.

If h=0, all vertices are cubic, N=L_port=5. The kernel cycle-rank equation gives q=L-3 and L odd >=5. For L>=11 the ordinary bound q/30 exceeds T. For L=5,7,9, (2) exceeds T by direct rational substitution. If L=0 (all high), then B=5 and y=h-2; h>=5 is impossible because D_H>=(h+3)/36>=8/36>T. Thus the all-high residual has (B,h,L)=(5,2,0),(5,3,0),(5,4,0).

For h,L>=1 put u=L-N>=0, a=u-h+2. With the definitions

    l=max(0,a,2N/(3h+L)),
    A=3h/4+27a/20-B/4,
    C=(4h-h*h-B+a)/4,
    K=(B-a)/36,

the four-port dual bound shows that the ordinary part of (2) is at least

    max(K+(11/180)l, K+C/10+l/90,
        K+(11/288)A, K+A/99+(89/990)C).

Add the explicit extra term of (2). The ordinary bounds still imply

    h <= (324/5)T-(22/15)B,
    u <= h-2+30(T-B/36).

Check the finite conservative integer ranges 0<=B<=5, 1<=h<=trunc(the first bound), max(0,1-N)<=u<=trunc(the second bound); truncation toward zero can add harmless cases but removes none. There are 448 triples. The exact Fraction certificate finds just ten for which the explicit bound is below T:

    (B,h,u) = (4,1,0),(4,2,0),(4,3,0),(4,3,1),(4,4,1),
              (5,2,1),(5,3,1),(5,3,2),(5,4,1),(5,5,1).

These and the three all-high triples have at most six retained vertices and B>=4. Moreover s<=10(D_H-B/36)<10(T-4/36)<1. A loop contributes one to s, hence no loops. A class of j parallel paths has p<=1/j, and >=j-1 paths are subdivided. A triple class would contribute at least 4/3 to s, and each double class at least 1/2. Thus there can be at most one double edge class and all other edges are simple.

## 4. Exact finite kernel certificate

The residual is now genuinely finite, even though H may contain arbitrarily long degree-two paths. Enumerate every simple graph on b=h+L<=6 labelled vertices and optionally duplicate a single existing edge. Require internal minimum degree two, connectivity and no bridge (connectivity after each labelled edge deletion). Assign port multiplicities summing to B on the first h high vertices, with resulting global degrees>=4; assign one port each on the first N cubic vertices and zero on the other u cubic vertices, requiring resulting global degrees three. Relabeling permits sorting beta among high vertices and internal degree within equal-beta classes, as used in the code. These restrictions omit no isomorphism type. All actual suppressed kernels in the residual appear.

For each candidate compute rho_d and conductances 1/(rho_u+rho_v). Invert the grounded Laplacian exactly by rational Gauss-Jordan elimination; append a zero row and column for the ground. Then each path leverage is

    p_e=(G_uu+G_vv-2G_uv)/(rho_u+rho_v).

The implementation checks 0<p_e<1 and sum p_e=b-1. Original-edge variance is at least sum p_e(1-p_e). If the duplicate class occurs, at least one path in it is subdivided, and its additional variance is exactly

    q_e^2 * 2 rho_u rho_v/(rho_u+rho_v)^2.

All other subdivided paths contribute nonnegative extra variance; their lengths need not be enumerated. Thus this gives a valid lower bound for D_H itself, regardless of source. The complete exact census gives:

| B,h,u | candidates | minimum variance charge lower bound |
|---|---:|---:|
|4,1,0|1|11/18|
|4,2,0|3|191/384|
|4,3,0|18|449/588|
|4,3,1|199|47216360501/45908884830|
|4,4,1|4234|7350999739589/6117853342020|
|5,2,1|3|70849/82810|
|5,3,1|26|54875/71148|
|5,3,2|401|7338354373/7130502090|
|5,4,1|451|18050/17787|
|5,5,1|13718|3717317/3133452|
|5,2,0|1|1389/2420|
|5,3,0|2|2844793/3398890|
|5,4,0|17|35101/36980|

Total 19074 labelled candidates after safe symmetry restrictions; global minimum lower bound 191/384>T. This contradicts D_H<T in every residual case, completing the point-source inequality and thus the asserted uniform local surgery. The census is a proof certificate for a rigorously bounded residual, not numerical evidence for an unbounded claim.

## 5. Reproduction, scope and next target

[Exact Python certificate](../sims/nb_five_port82.py), blob 9388aa98b8e9cb3265926b31dfd7832a33ac8614, uses only standard-library fractions and enumerates 448 scalar cases then 19074 finite kernels, PASS. [Lean scalar checks](../sims/NBFivePort82.lean), blob 11031a2afc63408848c4ae1439aa124d313c29a0: seven named rational declarations PASS under Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. They cover the new overlap inequality, direct/subdivided reserves, interval minima and margin. The graph-theoretic bounds, completeness reduction and exact inverse census are analytic/computational, not end-to-end formalized.

For the global consequence use the A24 bounded local-edit and stability lemmas as in the four-port proof. The prior t<=3, cactus and subcubic surgeries and terminal triangle theorem are those cited there. Independent review of this result and the pinned author-level prerequisites remains pending. The general >=6-port case remains open; a uniform star comparison cannot hold for arbitrary large port counts by A24's existing triangle counterexample. A further route is to exploit more of the rooted current deficit or prove comparison to a tree with multiple singleton nodes rather than a single star.
