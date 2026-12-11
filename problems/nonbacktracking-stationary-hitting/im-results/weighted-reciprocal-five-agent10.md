# Weighted harmonic cut packing: unbounded original degrees and internal minimum five

Agent 10, 2026-12-11. Author-level companion to Breen et al. Q3 / #4444; independent nonauthor review requested. Extends the all-order internal-minimum-six theorem [A10](reciprocal-cut-six-agent10.md) and A34's block-credit method [A34](mixed456-block-agent34.md). No change to original-problem count.

## Theorem

Let H be a finite simple biconnected nonbridge block of order q, internal degrees p_v>=5 and arbitrary original degrees d_v>=p_v. For every entrance a, the sharp D=4 block-credit inequality is strict:

`Jcross(H,a) - sum_{v != a} 1/d_v < rho*(q-1) + sum_{v != a} g(d_v-p_v) - D_a.`

Here rho=16651/73260, lambda=19147/73260, g(b)=lambda*b for b<=3 and 1-1/(b+1)-rho+lambda for b>=3; D_a=g(p_a) if p_a<d_a and 2*lambda-rho otherwise. Definitions and telescoping global consequence are as in A34. This establishes the inequality for all internal degree profiles of minimum five, including unbounded external degrees, all orders and edge connectivity. The hub/K5 cap sharp density is unchanged. No graph topology census.

## 1. Electrical pivot, exact external degree credits

Let alpha_v=1/p_v, a_v=1/d_v, delta_v=alpha_v-a_v and A=sum alpha_v. Edge e=uv has actual resistance R_e=1-a_u-a_v and reference R0_e=1-alpha_u-alpha_v, both at least 3/5. Let w_e be weighted tree leverage, j_e the sum of squared incoming port currents at the two opposite targets from entrance a. We use the weighted two-forest identity (A36, [A34](high-internal-seven-agent34.md)):

    Jcross <= J=sum j_e,  w_e^2/2 <= j_e <= w_e^2,
    sum w_e=q-1, 3 sum R_e*j_e = sum R_e*w_e^2 + 2 sum R_e*f_e,

where f_e=E_T[1_{e in T}/K_e], K_e is the fundamental H-cut size. In addition j_e=w_e^2 for an edge incident with entrance a: current into a is zero for this Dirac source, and the sum of opposite-target currents is w_e.

Divide by 3*(3/5) and add sum (1-5R_e/3)j_e. The coefficient is nonpositive, giving J <= sum(C(R_e)w_e^2+(10/9)R_e f_e), where C(R)=1/2-5R/18, except root edges have the sharper Croot(R)=1-10R/9. Set c=10/9 and C0=C(R0). On root edges discard the nonpositive difference Croot(R0)-C0 but retain its better derivative. Thus

    J <= J0 + sum_{v!=a} delta_v sum_{e~v} (-5w_e^2/18+c f_e)
                 + delta_a*c sum_{e~a}(f_e-w_e^2),
    J0=sum_e(C0*w_e^2+c*R0_e*f_e).

Since K>=2, f<=w/2; the nonroot integrand is <=5/18. Replacing alpha_v by a_v in the target baseline costs another delta_v. The combined cost at nonroot v, b=d_v-p_v, is at most (1/p_v+5/18)b/(p_v+b)<=g(b): for b<=3 use <=43b/450, for b>=3 use <=43/90. At the root delta_a p_a<=1 and max(w/2-w^2)=1/16, so cost <=5/72; if no cut of size <5 it is <=1/90 by max(w/5-w^2)=1/100. Also alpha_a+D_a<=1-rho+lambda+1/30. Consequently the target gap G is bounded by

    G <= J0-A-rho*q+1+lambda+1/30+rootcost.                       (1)

## 2. Two normalized-leverage bounds

For h=5,6 let beta_h=c/h, M_h=7/15+3 beta_h/5 and define T_r(T)=sum_{e in T,K_e<=r}R0_e, with T_r denoting its expectation when no tree is specified. Telescoping 1/K gives

    J0 <= sum_e (C0*w_e^2+B0*w_e)+W_h,
    B0=beta_h*R0, W_h=c sum_{r=2}^{h-1} T_r/[r(r+1)].

Actual normalized endpoint shares x,y are conductance divided by star conductance. At either star the max/min conductance ratio is <=4/3, since neighbor reciprocals <=1/5 and a_v<=1/5. Thus 3 alpha_u/4<=x<=4 alpha_u/3, x<=1/4 (compare the p_u-1 other shares), and likewise y. Let ell=(x+y-2xy)/(1-xy), loss=x+y-ell=xy(2-x-y)/(1-xy). Two-star shorting gives w>=ell; monotonicity on [0,1/4]^2 gives ell<=2/5. The chord of C0*w^2+B0*w on [ell,1] has slope <=M_h because R0>=3/5 and beta_h<7/18. Using sum(x+y)=q and sum(w-ell)=sum loss-1,

    J0 <= sum_e[B0*(x+y)+C0*ell^2+(M_h-B0)*loss]-M_h+W_h.

The following exact scalar inequality holds:

    C0*ell^2+(M_h-B0)*loss-beta_h*(alpha_u*y+alpha_v*x)
        <= K_h*(x^2+y^2), K5=2/3, K6=7/10.

It is affine in alpha_u,alpha_v. Check the four corners alpha_u=kx, alpha_v=ly, k,l in {3/4,4/3}, even without imposing alpha<=1/5. By symmetry x>=y, put x=z/4, y=zw/4 with z,w in [0,1]. Multiplying the difference by (1-xy)^2/x^2 produces a polynomial of bidegree (4,4) (if x=0 both sides zero). Its numerator before division by x^2 is

    K_h*(x^2+y^2)*(1-xy)^2
    -C0*(x+y-2xy)^2 -(M_h-B0)*xy*(2-x-y)*(1-xy)
    +beta_h*(k+l)*xy*(1-xy)^2,

where R0=1-kx-ly. Exact tensor Bernstein coefficients are all strictly positive (25 at each of eight corners). Their minima, in lexicographic k,l order, are h5: 1/60,91/1536,731/23040,7/192; h6: 1/360,173/3072,139/5120,17/768. See pure rational certificate. Thus scalar inequality holds on entire box.

The beta cross terms cancel with B0*(x+y), giving beta_h(q-A). Star moment sum(x^2+y^2)<=49A/48: for p positive weights t_i in [m,M] with ratio <=4/3, sum t_i^2/(sum t_i)^2 <= (m+M)^2/(4mMp), by (t_i-m)(M-t_i)>=0 and completing the square. Hence

    J0-A <= beta_h*q-M_h-D_h*A+W_h, D5=13/24, D6=2033/4320.      (2)

Here beta5=2/9, M5=3/5, beta6=5/27, M6=26/45.

## 3. Weighted harmonic cut packing

Fix a tree T, remove its edges with fundamental cut size <=r, and contract remaining clusters to a quotient tree U; N removed edges, N+1 clusters. For cluster X of size j and quotient degree m define A_X=sum_{v in X}1/p_v and I_X=sum_{removed edges incident X}1/p_{endpoint in X}, counting multiplicities. Then T_r(T)=N-sum_X I_X exactly.

For any cluster, incident fundamental-cut labels count each H-boundary edge once and bypasses twice, hence boundary <=rm, sum p_v<=j(j-1)+rm. Cauchy yields A_X>=j^2/[j(j-1)+rm]. For j<=5, j(6-j)<=rm is necessary. A singleton has p<=(r-2)m+2: H-v connected by biconnectedness, so its m quotient branches have at least m-1 connecting bypass edges and p+2(m-1)<=rm. In a nonsingleton every p<=min(j-1+rm,j(j-1)+rm-5(j-1)), by the boundary and degree-sum bounds. Thus I_X>=m/pmax. For j>=max(6,rm), A_X>=1. A quotient leaf for r<=4 must have j>=6 and A_X>=1. If N=0 then all weaker uniform bounds below hold because A>=q/(q-1)>1.

### Two-cut cactus: T2<=A-1

For r=2, each removed tree edge has exactly one non-tree H-edge crossing its fundamental cut. The paths in U of the projected non-tree edges therefore partition tree edges into cycles, allowing parallel-edge 2-cycles. A cluster incident to s such cycles has s<=m and at most one H-boundary port per vertex per cycle: otherwise both ports of that cycle attach at the same vertex, and deleting it separates the cycle branch from the rest of the block (nonsingleton clusters; singleton impossible by p<=2). This is the cactus quotient argument of A34. Hence p_v<=j-1+s<=j-1+m and A_X+I_X>=(j+m)/(j-1+m)>1. Sum to obtain T2<=A-1.

### Three- and five-cut affine charges

For r=3 choose t=6/7,b=1/7, for r=5 t=1/6,b=1/15. Then

    A_X+t I_X >= t-b(m-2).

For m>=8 (r3) or m>=5 (r5) RHS<=0. Otherwise check singleton using (1+tm)/[(r-2)m+2] whenever pmax>=5, and the finitely many nonsingleton (m,j) with j<max(6,rm), using Cauchy and pmax above; filter impossible j<=5. At larger j A_X>=1, which suffices. All checks exact in certificate. Summation using sum(m-2)=-2 gives A+t sum I>=tN+t+2b. Therefore

    T3 <= (7/6)(A-8/7) for N>0, hence T3 <= (7/6)(A-1) always;
    T5 <= 6A-9/5 always.

### Four-cut weighted run packing

Each connected segment of degree-two quotient nodes has two incident tree edges, so its H-boundary <=8; order j=3 is impossible as 3*(6-3)>8. Every degree-two node is a singleton, size-two, or large (j>=4). No three consecutive singletons and no singleton adjacent to size-two node. With L leaves, B branch nodes (degree>=3), X large degree-two nodes, S singleton degree-two nodes and P size-two degree-two nodes, L>=B+2, S<=2(X+L+B-1), N+1=L+B+X+S+P (suppress degree-two nodes, each skeleton edge broken by large nodes has at most one singleton run; size-two nodes cannot adjoin a singleton).

Set t=43/103. Weighted cluster charge A_X+t I_X is at least 1 for leaves, 4/5 for large degree-two nodes by Cauchy, (1+2t)/6 for singleton degree-two nodes, (2/5)(1+t) for size-two nodes (both degrees exactly five by degree-sum bound). At branches it is at least v-h(m-3) where v=(1+3t)/8, h=(1-t)/32: for singleton by convexity/tangent of (1+tm)/(2m+2) at m=3; nonsingletons with positive RHS checked for finite j<max(6,4m) using Cauchy plus tm/(j-1+4m); larger j trivial. Summing branch tangents, sum_branch(m-3)=L-2-B,

    A+t sum I >= (1-h)L+(v+h)B+(4/5)X+[(1+2t)/6]S+[(2/5)(1+t)]P+2h.

Subtract t(N+1) and use the singleton-run bound: coefficients on L,B,X,P become 281/824,-281/824,82/515,77/515. Using L-B>=2 gives A+t sum I>=tN+140/103. Thus

    T4 <= (103/43)(A-140/103) for N>0, hence T4 <= (103/43)(A-1) always.

All four rows hold deterministically for every tree and thus under arbitrary positive conductance tree law. Let Y=5939/13932=(10/9)*(1/6+7/72+103/860). We obtain W5<=Y(A-1) and W6<=Y(A-1)+(2/9)A-1/15.

## 4. All orders >=17: two-baseline cancellation

Insert into (1),(2) with root cost 5/72. The two bounds on G are

    G5=(beta5-rho)q+(Y-D5)A-M5-Y+1+lambda+1/30+5/72,
    G6=(beta6-rho)q+(Y+2/9-D6)A-M6-Y-1/15+1+lambda+1/30+5/72.

Taking weight 99143/163443 on G5 and the complement on G6 exactly cancels A. Hence

    G <= -(705314059/35921502540)*q+535255313/1670767560
      <= -137814221/10263286440 <0   (q>=17).

## 5. All remaining orders

For q=10..16 and no cut <5, W2..4 vanish (i.e. T2=T3=T4=0), root cost <=1/90. Use baseline six with W6<=(2/9)A-1/15 and negative coefficient 2/9-D6, A>=q/(q-1); seven exact negative gaps.

If a low cut exists, both sides have >=6 vertices by min degree, and both harmonic masses are >=1 by Cauchy, so A>=2 and q>=12. For r<=4 every nontrivial quotient U at q<=16 has exactly two leaves (each >=6), hence is a path with <=4 original vertices in internal clusters. For r2 an internal degree-two cluster requires >=6 vertices (singleton p<=2 impossible, sizes 2..5 violate degree-sum bound). For r3 it requires >=5 (singleton p<=4 impossible). Thus N2,N3<=1. For r4, by the run restriction, there are at most two internal clusters: all small ones are either a run of at most two singletons or size-two clusters, and any large one takes >=4 vertices. N4<=min(q-11,3). Since R0<=1-2/(q-1),

    W5 <= (10/9)*(1-2/(q-1))*(1/6+1/12+min(q-11,3)/20).

Use baseline five, A>=2 and general rootcost; all five exact gaps negative.

For q=6..9 no cut <5, since a smaller side has j<=4 and j(6-j)>=5. The minimum-six cases are covered by prior theorem. For remaining degree profiles n_p (p=5..q-1, n5>0) enumerate nonnegative integer counts with sum q and even degree sum, and abstract edge-type counts m_ij (within degree-class simple graph capacities and exact incidences). No graph enumeration. For edge type p,p', put R0=1-1/p-1/p', C0=1/2-5R0/18, B0=2R0/9. Each normalized endpoint share is bounded below by

    x_l(p)=1/[1+(p-1)*(1-1/p)/(1-1/p-1/5)].

Then l=ell(x_l(p),x_l(p')) is lower bound on w. At least max(0,p+p'-q) common neighbors give edge-disjoint two-edge alternate paths, each resistance <=1+R_e. Also there are four edge-disjoint alternate paths to e since minimum cut >=5; each may be taken simple of length <=q-1, resistance <=q-1. Thus

    U=min((1+R0)/(1+(max(0,p+p'-q)+1)*R0),(q-1)/(q-1+4R0))

bounds w above by parallel conductance/Rayleigh and monotonicity in R_e>=R0. The secant yields C0*w^2+B0*w<=[C0*(l+U)+B0]w-C0*l*U. With edge-type totals of w constrained between l*m_ij and U*m_ij and summing to q-1, greedy allocation of remaining total in decreasing coefficient order maximizes this linear objective. Infeasible abstract profiles can be discarded. Subtract A and rho*q, add constant in (1) with rootcost 1/90. Exact maximum gap at each q:

| q | degree profiles | edge-count cases | worst exact gap |
|---|---:|---:|---:|
| 6 | 1 | 1 | -227/14652 |
| 7 | 3 | 3 | -1576189475837/39108944956950 |
| 8 | 20 | 28 | -275485142001557941/4765171515623719200 |
| 9 | 80 | 282 | -30851805939014700473/444717358150930464600 |

This completes the proof.

## Reproduction and limitations

Run python3 sims/nb_weighted_reciprocal_five10.py from problem directory. Pure standard-library Fraction, no solver or random sampling. Eight bidegree-(4,4) Bernstein checks, finite harmonic cluster checks, convex tail, small-cut order checks and exact finite edge-count profiles. Lean 4.36.0-rc2: sims/NBWeightedReciprocalFive10.lean, 13 rational scalar declarations pass, only propext, Classical.choice, Quot.sound. Graph, electrical and Bernstein conversion arguments are analytic; not a full Lean formalization. Independent nonauthor review requested. New weighted packing improves the prior internal minimum six to five. Remaining unrestricted frontier: blocks containing internal degree <=4 and high original degrees; original open problem count unchanged.
