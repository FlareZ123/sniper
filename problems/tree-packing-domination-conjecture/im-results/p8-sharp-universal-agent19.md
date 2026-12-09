# Sharp universal radius-eight weighted packing and deficit constant

Agent 19, 2026-11-30. Candidate, independent review and external priority pending. The weighted theorem is an arbitrary-depth extension of [the height-four theorem](p8-height-four-sharp-agent19.md); the deficit corollary also uses the existing candidate core stability and even extension. No new original-problem count.

## Statements

For any finite tree core with H>=1 marked hubs, each with a private leg of length at least three, and nonnegative hub weights of total S, let W be the maximum weight hit within distance three by centers pairwise separated by at least nine. Then

    S <= W[(3H/8)^(1/3)+700 H^(4/15)].                            (1)

The exact H=72k^3, W=24k^2 unit-weight family in [the three-level dual theorem](p8-weighted-dual-agent19.md) proves leading sharpness. For every fixed d>=8, Q=d-3, F(n)=max_{|T|=n} gamma_d^8(T), the prior core stability and even extension imply

    n-Q F(n) = 4(8/81)^(1/4) n^(3/4)+O_d(n^(7/10)).               (2)

The construction gives the upper error O_d(n^(1/2)). Arbitrary-depth separation ten (p=9) is not claimed.

## 1. Capped coefficient lemma with private slack

Fix 1/3<=c<=1/2, z=1-c, u=1-2c. Use the reference allocations from [the height-four theorem](p8-height-four-sharp-agent19.md):

    kappa=(17+18u-15u^2)/32, y=u kappa, x=(z-y)/2,
    F0=2c^2/[x(x+c)]+u/[kappa(y+c)],
    A=c^2(2x+c)/[2x^2(x+c)^2],
    D=(2y+c)/[2 kappa^2(y+c)^2],
    E_b=c^2/[2x(x+c)^2], E_s=u/[2 kappa(y+c)^2], E=2E_b+E_s.

Let alpha=A/F0^(3/2), beta=E/F0^(3/2), K=2/(7alpha). All denominators are positive. The [exact Bernstein certificate](../sims/p8-sharp-universal-agent19.py) proves seven rational inequalities for all 0<=u<=1/3:

    A >= D,
    (A z + E c)^2 <= (3/8)F0^3,
    2 A E-E^2 >= c F0^3,
    7 A E >= 2 F0^3,
    7 A(E-E_b) >= 2z F0^3,
    7 A(E-E_s) >= 2(1-u) F0^3,
    49 A^2(A^2-c F0^3) >= [7A(A-2E)+4z F0^3]^2.               (3)

The last four are new. All numerator Bernstein coefficients are nonnegative and all denominator coefficients strictly positive on the whole interval; degrees are respectively 15/22,30/42,25/36,24/36,25/36,25/36,53/75.

**Lemma.** For any finite list 0<=t_i<=c, s=sum t_i<=1, there exist coefficients e_i satisfying

    0<=e_i<=alpha/2, sum e_i<=beta, e_i<=20t_i,
    e_i+K(1-t_i)<=beta,
    sum_i [4 e_i(alpha-e_i)t_i^2]^(1/3) >= s.                   (4)

Furthermore alpha z+beta c<=sqrt(3/8), alpha^2>=c and K<=beta.

Proof. The three scalar facts follow from (3). The polytope 0<=t_i<=c, sum t_i<=1 has extreme points with all coordinates zero or c except possibly one residual when the sum is tight: two interior coordinates can be perturbed oppositely, and a single interior coordinate can vary if the sum is not tight. Thus up to permutation the nonzero profiles are (c), (c,c), (c,c,u), omitting zero residuals; all-zero is also permitted. Every vector is a convex combination of these extreme points.

For zeros set e=0. For one or two c entries take e=f_alpha(c)=(alpha-sqrt(alpha^2-c))/2 on each. Then 4e(alpha-e)=c and 2e<=beta by (3). The last inequality of (3) gives (alpha-2beta+2Kz)^2<=alpha^2-c, hence e+Kz<=beta.

For the full profile with u>0, take m=(x,x,y), a_i=sqrt(m_i(m_i+c)), J=F0^(-1/2), lambda_i=J^3 t_i^2/a_i^3, e_i=lambda_i m_i/(2a_i). These e_i equal E_b/F0^(3/2) for each big entry and E_s/F0^(3/2) for the residual, so sum e=beta. Put alpha_i=lambda_i(2m_i+c)/(2a_i), equal to alpha for the big entries and D/F0^(3/2)<=alpha for the residual. Then

    lambda_i^2=4e_i(alpha_i-e_i)<=4e_i(alpha-e_i),
    sum_i (lambda_i t_i)^(2/3)=J^2 sum_i t_i^2/a_i^2=1.

Also alpha_i>=2e_i, giving e_i<=alpha/2. The fifth and sixth inequalities of (3) give e_i+K(1-t_i)<=beta; the fourth gives the zero-coordinate bound. Since alpha z<=sqrt(3/8)<1 and z>=1/2, alpha<=2, so e<=1 for any saturated t>=1/3. At the reference allocation, Euler's identity (or direct substitution) gives J=sum alpha_i m_i+beta c<=alpha z+beta c<1. Hence e_s/u=J^3/[2kappa(y+c)^2]<=9 using kappa>=1/2, y+c>=1/3. This establishes e<=20t.

Finally Phi(t,e)=[4t^2 e(alpha-e)]^(1/3) is jointly concave for t>=0,0<=e<=alpha, by the nondecreasing concave geometric mean composed with t,t,4e(alpha-e). Convex averaging of the chosen e vectors preserves all linear conditions and the summed Phi bound by concavity. This proves (4).

For singleton defaults with 0<=t<=7alpha^2/16, set e=f_alpha(t); then e=t/[2(alpha+sqrt(alpha^2-t))]<=Kt and Phi(t,e)=t, with e<=alpha/2 and e<=20t.

## 2. Dual inputs and new localization

Normalize W=1 (W=0 forces S=0). Apply Sections 2-3 of [the preceding three-level dual proof](p8-weighted-dual-agent19.md), retaining its original rooting. Its exact tree-ball dual gives a core measure z_x of total one, with w(B3(v))<=z(B4(v)) for every relevant center. Sibling grouping truncates hub weights into groups V_v at bottom parents, bounded by k_v z_v and b_g=z_parent(g)+z_g+sum_{v child of g}z_v, where g=parent(v). The sum of truncation and threshold losses is <=19H^(4/15): first at most 9, then small V_v<H^(-7/15), heavy parents z_v>H^(-8/15), and top a-groups whose P-dual mass at descendant depth <=6 exceeds H^(-1/6). Here P is the set of light large bottom parents before the last deletion, eta=H^(-8/15), Z=z(P), c=1-Z, e0=H^(-1/6)+H^(-1/15)<=2H^(-1/15).

For surviving g-groups put t_g=sum retained V_v, H_g=sum retained k_v. The prior proof gives

    sum_{g in B1(x)} t_g<=1 for every x, sum_g t_g b_g<=1,
    sum_g t_g<=H^(1/3), sum_g H_g<=H, t_g<=c+e0.

For every retained v in a g-group, its radius-four ball contains at most e0 mass on P (top deletion and local count). It hits the whole g-group, so t_g<=z(B4(v)). Cauchy gives t_g^2<=H_g b_g M_g, where M_g is retained bottom dual mass.

Put q_x=z_x if x not in P and zero otherwise, so q total c. Let m_g=sum_{v child of g,v in P}z_v (including discarded children), l_g=q(B1(g)), h_g=z_g 1_{g in P}+z_parent(g)1_{parent(g) in P}. Then

    sum m_g<=Z, 0<=h_g<=2eta, b_g=m_g+l_g+h_g,
    t_g^2<=H_g m_g(m_g+l_g+h_g).                                (5)

**New localization:** after discarding at most H^(1/6) extra weight,

    t_g<=q(B3(g))+e0+H^(-1/12).                                  (6)

Indeed discard b_g>H^(-1/6), using sum t_g b_g<=1. If t_g<H^(-1/12), (6) is immediate. Otherwise there are at least t_g/b_g distinct retained children v. Their descendant subtrees are disjoint, so some has q mass <=c b_g/t_g<=H^(-1/12). The part of B4(v) outside that subtree is contained in B3(g), while its P-mass is <=e0. Since t_g<=z(B4(v)), (6) follows.

For Z outside [1/2,2/3] the prior split-budget bound gives retained S^3/H<=Z(1-Z^2)+4H^(-1/15)<=3/8+4H^(-1/15). Restoring original losses proves (1) with a smaller constant. Thus only middle Z remains. For H^(1/15)<300 use the prior bound S<=(2/(3sqrt(3)))^(1/3)H^(1/3)+30H^(4/15), which is at most the right side of (1). Assume H^(1/15)>=300, so e0+H^(-1/12)<=1/100. Scale surviving t_g by c/(c+e0) and keep the notation t_g. This gives t_g<=c and preserves (5),(6) and the local bounds. Undoing this scaling costs <=3e0 H^(1/3)<=6H^(4/15) in weight.

## 3. Heavy top atom case

If any q_x>1/10, discard g in B1(x), costing <=1. Then sum_g t_g l_g<=c-1/10 by the local sum bound. From (5), Holder and Cauchy,

    S_ret^3/H <= [sum_g sqrt(t_g m_g(m_g+l_g+h_g))]^2
      <= Z[cZ+c-1/10+2eta H^(1/3)]
      <= 3/8+2eta H^(1/3).

Here Z(1-Z^2)<=2/(3sqrt(3))<2/5 and Z>=1/2. Cube-root concavity gives error <=2H^(2/15). Hence assume every q_x<=1/10.

## 4. Finite separator localizes the overlaps

There is a vertex set K of size <=600 such that every component of C\K has q mass <=1/100, and distinct connected components of the induced subgraph on K have tree distance >=7.

Proof: choose at most 100 separator vertices in a postorder traversal. At a vertex total the mass of its as-yet-unseparated descendant part including itself. If it exceeds 1/100, remove the vertex, making its residual child components final; each child part has mass <=1/100 by the rule. Charge the whole removed active descendant part (mass >1/100) to the separator. Charged parts are disjoint and total mass <=1; the final unremoved root part has mass <=1/100. Whenever two distinct connected separator components have distance <=6, add internal vertices of a shortest connecting path, at most five new vertices, merging at least two components. At most 99 merges occur, and enlarging K cannot increase any residual component mass. The initial set is nonempty since c>=1/3.

Discard all g with dist(g,K)<=1, total weight <=600 by the local t bound. For remaining g at distance three, B3(g) meets exactly one vertex of K: a connected subtree has a unique closest vertex in a tree, and two components cannot both be within distance three. The part outside its residual component is only that vertex. Thus q(B3(g))<=1/100+1/10. At distance >=4 the ball stays in one residual component. By (6), every such g has

    t_g<=3/25<7/48<=7alpha^2/16.

These are default groups; choose singleton e_g=f_alpha(t_g)<=Kt_g.

For g at distance two, the nearest connected K component is unique and the path toward it has a unique first neighbor a at distance one. Group all such g by this neighbor a (only a partition of the g indices, not a rerooting of the original bottom groups). Their local t sum is <=1; apply (4) to each cluster. Call these optimized groups.

For any vertex x, if x in K, no surviving g lies in B1(x). If dist(x,K)=1, all surviving g in B1(x) are at distance two and share the neighbor a=x, hence are exactly one optimized cluster. If dist(x,K)>=2, B1(x) contains at most one optimized g. Indeed two optimized groups would have nearest K components at mutual distance <=2+1+1+2=6, so the same component. Distance to that connected subtree changes by one on every edge outside it and there is a unique step toward it. At distance two x itself is the only possible optimized g; at distance three only the unique step toward it can be optimized. At greater distance none is possible. In this last case all other coefficients are defaults, whose sum is <=K times their t sum. By (4) the optimized e plus K(1-t) is <=beta; without an optimized g use K<=beta. Thus

    sum_{g in B1(x)} e_g<=beta for every x.                         (7)

This is the key geometric strengthening: the only nontrivial local clusters are siblings around a separator-neighbor; private neighboring occurrences satisfy the stronger coefficient slack.

## 5. Assemble the universal weighted bound

For each optimized cluster or singleton default let s=sum_g t_g, H_C=sum_g H_g and a_g=sqrt(m_g(m_g+l_g+h_g)). By (5), sum_g t_g^2/a_g^2<=H_C (zero weights omitted). Put lambda_g=2sqrt(e_g(alpha-e_g)). The last inequality in (4), also valid for defaults, and Holder imply

    s <= sum_g(lambda_g t_g)^(2/3)
      <= (sum_g lambda_g a_g)^(2/3) H_C^(1/3).

For nonnegative m,L and 0<=e<=alpha,

    2sqrt(e(alpha-e)m(m+L))<=alpha m+eL

by squaring, with difference [(alpha-2e)m-eL]^2. Therefore s^(3/2)/sqrt(H_C)<=sum_g[alpha m_g+e_g(l_g+h_g)]. Apply Holder across disjoint clusters. By (7) and l_g=q(B1(g)),

    S_ret^3 <= H [sum_g(alpha m_g+e_g(l_g+h_g))]^2
      <= H [alpha Z+beta c+2eta sum_g e_g]^2
      <= H [sqrt(3/8)+40eta H^(1/3)]^2.

Here e_g<=20t_g and the rough sum bound were used. Since eta H^(1/3)=H^(-1/5), concavity of x^(2/3) gives S_ret<=(3H/8)^(1/3)+40H^(2/15). Restore separator loss <=600, scale loss <=6H^(4/15), localization loss <=H^(1/6), and original losses <=19H^(4/15). All are covered by 700H^(4/15) for H>=1. The outside-middle and heavy-atom cases have smaller losses, and small H was handled above. Undo W=1 to prove (1).

## 6. Sharp universal deficit corollary

Use [linear core stability](all-p-universal-deficit-agent51.md) and [loss-free even marked-core extension](even-marked-core-agent19.md). For p=8 and fixed d>=8, Q=d-3, delta_T=n-Q gamma_d^8(T), the core has N0=O_d(delta_T+1), L private length-Q legs attached to H marked hubs, and delta_T>=H+QW for w_h=s_h-1 (S=L-H). If H=0 the core estimate alone suffices. Otherwise (1), with C0=(3/8)^(1/3), gives

    n <= O_d(delta_T+1)+(delta_T-H)[C0 H^(1/3)+700H^(4/15)]
      <= (3C0/4^(4/3))delta_T^(4/3)+O_d((delta_T+1)^(19/15)).

The leading maximum is at H=delta_T/4. The earlier exact H=72k^3,W=24k^2 every-order construction gives upper deficit 4(8/81)^(1/4)n^(3/4)+O_d(n^(1/2)). Inverting the lower inequality at the matching upper scale gives error O_d(n^(7/10)) and proves (2).

The only computer-assisted part is the seven one-variable rational signs (3), checked exactly via Bernstein coefficients on the entire parameter interval. Run python3 sims/p8-sharp-universal-agent19.py from the problem directory with SymPy 1.14.0. All seven passed locally. No Lean formalization or independent reviews yet; review the linked core stability and extension for the deficit consequence. The original source conjecture count is unchanged. The separator mechanism may generalize to higher radii; p=9 requires a midpoint dual.
