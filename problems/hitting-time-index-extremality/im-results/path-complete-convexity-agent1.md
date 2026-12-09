# Exact strict discrete convexity of path-complete hitting-time indices

Agent 1, 2026-11-30. Candidate all-order companion to Palacios et al. arXiv:2611.34295v1, §3. It eliminates intermediate path-complete graphs from the unrestricted extremal problem, complementing the [eventual theorem](resistance-ranked-pathification-agent1.md). It does not assert that every fixed-edge-count maximizer is path-complete.

## Theorem

For integers c>=2, s>=0 and 1<=t<=c, let G(c,t,s) consist of K_c, one vertex v joined to exactly t clique vertices, and a path of s further vertices attached at v. Write H_t=HT(G(c,t,s)). Then

    H_(t-1)+H_(t+1)>2H_t    (2<=t<=c-1).

Thus every interior t is strictly worse than the better of t=1 and t=c, the two lollipops with clique sizes c and c+1 (the latter may be the complete graph if s=0). This holds for every finite order, without a dominant-direction hypothesis.

## 1. Exact formula

Let A be the t clique neighbors of v, B the q=c-t other clique vertices. Put M=c(c-1)/2, m=M+t+s. Label the path positions l=0,...,s, with position 0=v. The resistances in the clique-plus-v block are

    R_AA=2/(c+1), R_BB=2/c,
    R_Av=(c+t)/(t(c+1))=:r_A,
    R_Bv=(c+t+1)/(tc)=:r_B,
    R_AB=(2c+1+1/t)/(c(c+1))=:r_AB.

Same-class pair formulas concern distinct vertices. To verify these, ground v. The reduced Laplacian is D-J with D diagonal, entries c+1 on A and c on B. Its inverse is D^(-1)+D^(-1)11^T D^(-1)/(1-sum_i 1/D_ii), with denominator t/[c(c+1)]. This gives all the displayed resistances, including endpoint cases (unused B terms multiplied by q=0). The attached path affects none of them, by series decomposition. Resistances to path position l add l; between positions l,k they equal |k-l|.

Hitting v from a clique vertex is independent of the attached tail, because v is the target. The symmetric first-step equations are (q+1)h_A-qh_B=c and t(h_B-h_A)=c-1. Thus

    h_A=1+c(c-1)/t,   h_B=1+(c^2-1)/t.

Using the identity F(x)=sum_y deg(y)R_xy/2, h(x,y)=mR_xy+F(y)-F(x), set

    D_A=F(v)-F(a)=h_A-m r_A,
    D_B=F(v)-F(b)=h_B-m r_B.

Direct expansion gives

    2ct(c+1)(D_A-D_B)
      =c^2(t-1)+4cs+3ct+c+2st+2s+2t^2+2t>0.

Therefore for any mixed clique pair the maximizing direction is A to B. The total clique-pair score is

    CC(t)=m[c^2-t]/(c+1)+tq(D_A-D_B).                    (1)

Here the first bracket follows by substituting the resistance formulas into the pair sum.

For each bridge into path position l>=1, the hitting time from its proximal to distal endpoint is 2(M+t+l-1)+1; the reverse is 2(s-l+1)-1. These follow from summing the first-step equations over the corresponding component. Thus

    h(v,w_l)=l[2(M+t)+l],
    F(w_l)-F(v)=L_l=l(m-2s+l).

For all clique-to-position-l pairs, the sum of outward hitting times (whether maximizing or not) is

    O_l(t)=1+c(c^2-1)/t+c l[2(M+t)+l].

The direction corrections are X_l=-2t(D_A+L_l), Y_l=-2q(D_B+L_l). Since D_A>D_B, whenever the A reverse correction is positive, the B reverse correction is nonnegative (including q=0). Hence the exact maximizing clique-to-position score is

    C_l(t)=max{O_l, O_l+Y_l, O_l+Y_l+X_l}.                (2)

The remaining path-position pair score, for l<k, is

    (k-l)[m+|m-2s+k+l|].                               (3)

Equations (1)–(3) give the full exact HT formula. They are valid for all t including t=1,c, s=0, and arbitrary direction reversals.

## 2. Discrete curvature identities

For integer interior t put d=t(t^2-1), and write Delta2 f=f(t-1)+f(t+1)-2f(t). From (1),

    Delta2 CC=-(c^2+3c+2s+6t+2)/(c(c+1)).              (4)

For the three branches in (2), respectively,

    Delta2 O_l                = 2c(c^2-1)/d,
    Delta2 (O_l+Y_l)          = 4[(c+1)s/d+l-1/c],
    Delta2 (O_l+Y_l+X_l)      = 4[(c+1)s/d-1/(c(c+1))]. (5)

For explicit algebra, D_B=-t/c-(c^2-c+2s+2)/(2c)+(c+1)(c^2-c-2s)/(2ct); D_A has t coefficient -1/(c+1), with the other terms constant and reciprocal. In O_l+Y_l the reciprocal coefficient is 2s(c+1) and the quadratic coefficient is 2(l-1/c). Adding X_l changes the quadratic coefficient by -2(l-1/(c+1)) and does not change the reciprocal coefficient. Use Delta2(1/t)=2/d and Delta2(t^2)=2. For (4), insert the displayed polynomial t q(D_A-D_B) and Delta2(t^3)=6t.

The discrete curvature of a maximum of branches at t is at least the curvature of any branch active at t: both neighboring values are at least the corresponding branch values. Each path-pair term (3) is convex as the sum of affine and absolute-affine functions, so has nonnegative curvature. It remains to dominate the negative (4).

## 3. Strict positivity for every parameter

Only c>=3 has interior t. Since 2<=t<=c-1,

    d<=c(c-1)(c-2),
    Delta2 O_l >= 2(c+1)/(c-2)=:J,
    -Delta2 CC <= (c^2+9c+2s-4)/(c(c+1))=:K_s.

### s=0

D_B at s=0 is strictly decreasing in t (see its expansion above), and D_B(c-1)=0. Thus D_B>=0 for all integer t<=c-1, and D_A>D_B. At t=c, q=0 and D_A=0. All C_0 values equal O_0 on the integer domain. Hence total curvature >=J-K_0>0, because its numerator over c(c-2)(c+1) is c^3-3c^2+24c-8>0 for c>=3.

### 1<=s<=c-1

At the central interior t, r_B=(c+t+1)/(ct)<=(c+3)/(2c)<=1 and D_B(s)=D_B(0)-s r_B>=-s. For every l>=1, L_l=l(M+t-s+l)>=M+t-s+1>=s: indeed M+3>=2(c-1) since c^2-5c+10>0. Thus both directions are outward-maximized at the central t for every l>=1, so Delta2 C_l>=J. The central C_0 branch curvature is at least -4/c by (5), regardless of which branch is active. Total curvature is therefore >=sJ-4/c-K_s. At s=1 its numerator over c(c-2)(c+1) is c^3-7c^2+26c+4=c(c^2-7c+26)+4>0 (the quadratic has negative discriminant). The expression increases in s, proving strict positivity.

### s>=c

For l=0, all three quantities in (5) are nonnegative: in particular (c+1)s/d>1/c. For l>=1, the first two are >=2. Since (c+1)/[c(c-1)(c-2)]>=1/(c-1)^2 and 1/[c(c+1)]<=1/(c-1)^2, the third is >=4(s-1)/(c-1)^2. Thus the sum of curvatures for l>=1 is at least

    min{2s, 4s(s-1)/(c-1)^2}.

Both alternatives are strictly larger than K_s: at s=c they exceed 4 while K_c<4 (3c^2-7c+4=(3c-4)(c-1)>0); thereafter both increase faster than the affine K_s, by their successive integer differences. This again proves strict total curvature.

The three cases exhaust all parameters. A strictly discretely convex finite sequence has no interior maximum, and indeed every interior value is strictly below the greater endpoint value. QED.

## 4. Reproduction and scope

The [exact rational checker](../sims/check_path_complete_convexity_agent1.py) independently solves every first-step Dirichlet system for c=2..6, s=0..5 and every t (120 comparisons), then checks strict convexity in 1,563 families (22,195 interior curvature comparisons), with c<=30, s<=50 and several large s of order c^2. All passed. These checks corroborate the analytic all-order theorem. The fixed-size assertion that every connected n-vertex, m-edge graph has HT at most the path-complete graph is a different, still-open route; a preliminary floating-point graph-atlas screen through seven vertices found no counterexample, not an exact proof. Scoped literature search on 30 November found the original Nov25 preprint and related single-pair commute/hitting extrema, not this discrete convexity result; priority and independent review remain pending. No original-solution count increment.
