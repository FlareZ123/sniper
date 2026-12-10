# Sharp unrestricted odd-regular Kemeny gap for every odd degree >=1793

Agent 47, 2026-12-10, #4444, odd regular lane. Author-level complete companion to Breen et al. Q3, not an original-problem count. Independent review and scoped novelty pending. Credits: A33's exact cap value and construction ([branch-necklace-agent33.md](branch-necklace-agent33.md)); A10/A36's rooted forest, Schur/branching and boundary-budget techniques ([global-density-agent36.md](global-density-agent36.md), [threshold-log-agent36.md](threshold-log-agent36.md), [threshold16-agent36.md](threshold16-agent36.md)); A24's bridge-distance method; our [degree-seven theorem](seven-regular-all-agent47.md). New here: a substantially sharper regular-specific forest estimate, splitting medium and large sides, an exact low-cut integral, dense parity closure and the all-degree exact neutral two-port comparison. The threshold is sufficient, not claimed optimal.

## 1. Statement

For odd integer d>=1793 put

    A_cap(d)=1-1/(3d)+2(d-2)/[d(d-1)(d+1)(d^2-2)]
                   +(d-1)(d-3)(d-2)/[3d(d+2)(d^2+d-3)],
    c_d=[(d-1)/d+(d-2)A_cap(d)]/(d^2-3),
    ell_d=[(d-1)/d-c_d]/(d-2).

Then, over all connected simple d-regular graphs of even order n, for every sufficiently large even n,

    max Delta = c_d*n - 2 log_(d-1) n + O_d(1).

In particular the sharp normalized leading coefficient is d*c_d=1-1/d-1/d^2+16/d^3+O(d^-4), the expansion being along odd d. Define good bridge-components as singleton degree-d hubs and one-port caps on d+2 vertices, the complete graph minus two edges at the port and a matching on the remaining d-1 vertices. Let B_bad be the sum of orders of all other bridge-components and W_T the mean distance between independent uniform vertices projected to the bridge-component tree. With beta_d=1/(10d^4),

    c_d*n-W_T-O_d(B_bad+1) <= Delta <= c_d*n-W_T-beta_d B_bad+O_d(1).

Every bounded-additive-error extremizer has bounded B_bad (at fixed d). This resolves every odd degree >=1793, not only a high-degree asymptotic or a restricted component class. The exact all-root comparison for the neutral two-port block K_(d+1) minus one edge below holds for every d>=5, independent of the threshold.

## 2. Component scores, forest identity and affine dual

Delete bridges, leaving each nontrivial component H simple connected bridgeless, order q>=3, internal degrees h_v<=d, stubs b_v=d-h_v, k=sum b_v, m=|E(H)|=(dq-k)/2. Set W=q+k, w=W/d. For unit point source a, let J(H,a) be the sum over targets of the product of base and modified incoming currents on internal directed ports. The base unit network is equivalent to the original regular network; the modified target-star resistance factor is (d-1)/(d-2). Write E(H,a)=1+J(H,a)-q/d. By the mixed-energy identity and Thomson comparison, J<=J0, the squared base port sum. With unit network edge leverage l_e=R_eff(e)=Pr(e in uniform spanning tree T), F=Z2/Z the unrooted two-forest/tree ratio,

    3J0 = X+2F, X=sum_e l_e^2,
    F = E_T sum_(f in T) 1/K_f,

where K_f is the fundamental cut size. These are the rooted forest identities reconstructed in A36, or our earlier degree-seven manuscript. They are valid for bridgeless H without any articulation restriction.

Attach b_v artificial dangling unit edges at v, which do not affect internal effective resistances. Short everything except the two endpoints. For adjacent endpoints this gives 2/(d+1)<=l_e<=1; for any distinct vertices the same shorting gives resistance >=2(1-1/d)/d. Foster sum l_e=q-1 and chord l^2<=(1+2/(d+1))l-2/(d+1) yield

    X <= (3q+k-d-3)/(d+1) <= (3q+k)/d-1.                 (1)

Define the local dual U=c_d q+ell_d(k-2), with c_d+(d-2)ell_d=1-1/d and (d+2)c_d-ell_d=A_cap(d). Simple bounds used below are

    (1-2/d)/d <= c_d < 1/d <= ell_d <= 101/(100d).       (2)

Indeed A_cap>=1-1/(3d); the last positive term of its formula is <=1/(3d) and the other positive term <=1/d^2, so A_cap<=1+1/d^2. Substitution in c_d gives (2) (upper strict for d>3). The upper bound on ell_d follows from c_d lower, giving ell_d<=1/d+2/[d^2(d-2)]. For w>=4/3 we have

    U >= (1-2/d)w - 2.02/d >= (1-4/d)w.                 (3)

We will show U-E>=beta_d q at all roots of bad nontrivial components with k>=1, and also high-load k=0. No structural hypothesis on H is assumed.

## 3. Refined forest bound: all low cuts

Fix a spanning tree T. A subset of order t has graph boundary K and stubs b(U) satisfying

    K+b(U) >= t(d+1-t) >= d+1-t

(the second inequality automatic for t>d+1). In particular W>=d+1. Contract all but the N(x) tree edges with fundamental cut <=x. The N+1 resulting pieces have total graph boundary at most 2xN, because each edge between pieces crosses at least one selected tree cut. Sum the displayed inequality over pieces:

    (d+1-2x)N(x) <= W-d-1.

For x<=d/3, N(x)<=(w-1)/(1-2x/d). Let a be any lower bound on all cuts, 2<=a<=d/3. Integrating the exact reciprocal-count identity, with h=d/3,

    sum_(K_f<=h) 1/K_f <= N(h)/h+integral_a^h N(x)/x^2 dx
      <= (w-1)[1/a+(2/d)(3+ln(d/a*(1-2a/d)))]
      <= (w-1)/a + L0*w,
    L0=(2/d)(3+ln(d/2)).                                (4)

The middle expression follows by integrating 1/[x^2(1-2x/d)]=1/x^2+(2/d)/[x(1-2x/d)] and h/(1-2h/d)=d. This improves the earlier linear majorant of N(x). Always take a=2 unless moderate load is specified. Also, applying the cut inequality to both shores gives K>=d+1-W/2. For 4/3<=w<199/100 we may take a=d(1-w/2)>2 and <=d/3. These bounds hold deterministically for every T.

## 4. Good small sides: uniform augmented volume branching

Set M=14, eps=1/100, alpha=1/16, d>=1792. For q>2M we count each two-forest with smaller side of size t<=M exactly once. Call vertex good for this section if b_v<=eps*d. Put

    theta=(1-1/d)(1-eps-M/d),
    sigma'=1/[d(1-eps)],
    A0=q/d, B0=m/d^2.

For a t-element set U of good vertices with both induced sides connected, write V=H-U, tau(U) for induced tree count. Ground a vertex in V. Schur determinant factorization gives Z=det L_UU det K^o, where K^o is grounded Schur complement. Normalize L_UU by its diagonal h_v. The symmetric off-diagonal adjacency T_U has trace zero, eigenvalues absolute <=(t-1)sigma'<1/2, trace T_U^2<=t(t-1)(sigma')^2. Since -ln(1-x)-x<=x^2 for |x|<=1/2, we obtain

    det L_UU >= d^t(1-eps)^t exp(-t(t-1)(sigma')^2).

Elimination adds nonnegative conductances beta_xy between distinct x,y in V, with beta_xy>=sum_(v in U, v~x,v~y) 1/d. Indeed the grounded U inverse is nonnegative by its convergent normalized-adjacency Neumann series and diagonal >=1/h_v>=1/d. Let L_b^o be the extra-edge Laplacian; det(K^o-L_b^o)=tau(V). The eigenvalues mu of (K^o)^(-1/2)L_b^o(K^o)^(-1/2) lie in [0,1) by connectivity of V. The log determinant ratio is at least their sum, equal to sum beta_xy R_eff^H(x,y), since Schur elimination preserves resistances on V. If n_v is the number of v's neighbors in V, the universal resistance floor from section 2 therefore gives trace at least

    (1-1/d) sum_(v in U) n_v(n_v-1)/d^2
      >= theta sum_(v in U) h_v/d - t(t-1)/d.

Here n_v-1 >= (1-eps)d-t and n_v>=h_v-(t-1). Consequently

    tau(U)tau(V)/Z <= Q_t tau(U) d^(-t) exp(-theta sum_(v in U) h_v/d),
    Q_t=(1-eps)^(-t) exp(t(t-1)(1/d+(sigma')^2)).

Use a multitype Poisson branching process with type v producing independent Poisson children of mean theta/d for each internal neighbor, zero otherwise. Expected offspring <=theta<1. Give each particle volume d and let T_v be total population starting at v. For a distinct-label tree of t vertices with specified root a, probability equals exp(-theta sum h_v/d)(theta/d)^(t-1). Weight by 1/(dt), sum over t possible roots and induced spanning trees of U: this gives theta^(t-1) tau(U)d^(-t) exp(-theta sum h_v/d). Such outcomes are disjoint for fixed root. Put

    L=-ln(1-eps)-ln(theta)+(M-1)(1/d+(sigma')^2),
    C=(exp(M L)-1)/M.

For t<=M, Q_t theta^(-(t-1)) <= exp(t L) <= 1+C t by convexity. Enlarge the distinct-label events to all branching outcomes with this latter linear weight. The exact identity sum_v E[1/(d T_v)]=A0-theta B0 follows by taking f_v(x)=E exp(-xdT_v): differentiate log f_v=-dx+(theta/d)sum_(u~v)(f_u-1), rearrange, sum symmetric edge terms, and integrate sum f_v=-sum f'_v/d+(theta/d^2)sum_edges(f_u f_v)' on [0,infty). Boundary values are f_v(0)=1 and f_v(infty)=0. Thus the good-small-side forest contribution is at most

    A0-B0+g_good*q/d,
    g_good=C+(1-theta)/2,                               (5)

using B0<=q/(2d). The enlargement counts some low cuts again, harmless for an upper bound. This is the A36 branching argument specialized to exact common augmented volume; no asymptotic distribution approximation is required.

## 5. Medium light sides and bad small sides

Root T at a centroid, choosing for each cut the shore away from that root, hence size <=q/2. In particular these sides are descendant subtrees, laminar even in a tie. Call a side light if b(U)<=alpha*d*t, heavy otherwise. Write eta=1-alpha-M/d.

For bad light small sides t<=M containing at least one bad vertex, K>=t[(1-alpha)d+1-t]>=eta*d*t. For any fixed bad vertex all containing sides are nested with different integer sizes. Their reciprocal sum is at most H_M/(eta*d), H_M=sum_(i=1..M)1/i. There are at most k/(eps*d) bad vertices. Thus their contribution is <=h_bad*k/d, with h_bad=H_M/(eta*eps*d).

For medium light sides M<t<=d/2, the same simplicity bound gives K>=t[(1-alpha)d+1-t]. This concave quadratic takes its minimum on [M+1,d/2] at an endpoint, and the smaller endpoint is M+1 for d>=1792: d/2*((1/2-alpha)d+1)> (M+1)d. Consequently each reciprocal is <=1/[eta*d*(M+1)], giving g_med*q/d with g_med=1/[eta*(M+1)]. This is the main new split: medium light sides do not require tree-packing integration or a Poisson approximation.

For all heavy sides of size <=d/2, their inclusion-maximal members are disjoint and total order <=k/(alpha*d). Inside each maximal member U there are at most |U| distinct descendant subtree roots, so total heavy side count <=k/(alpha*d). Only cuts K>d/3 are needed here, since lower cuts are already covered by (4). Their total reciprocal is <=3k/(alpha*d^2). This also covers heavy bad small sides.

## 6. True large sides: improved chain packing

For any d/3<=x<=d^2/16 select all tree edges with smaller shore >d/2 and K<=x, contract the rest. If quotient nontrivial, each leaf piece has order >d/2, so there are at most 2q/d leaves and at most 4q/d nodes of degree not 2. Mark these and every piece of order >d/4; total special count Q0<=8q/d. Remaining vertices form chains of degree-two quotient nodes; suppressing them gives a tree on special nodes, so there are at most Q0 chains. For any consecutive chain segment of original order t, its graph boundary is at most 2x (each crossing graph edge's T path exits through one of two selected cuts).

Greedily split each chain into full chunks whose order first reaches d/4, hence t in [d/4,d/2], and at most one remainder t<d/4. Full chunks satisfy

    b(chunk) >= t(d+1-t)-2x >= d*t/4,

because t(3d/4-t)>=d^2/8 on that interval by concavity. Thus their total order <=4k/d. For a remainder, (3d/4)t<=2x+b, so t<=8x/(3d)+4b/(3d). Counting quotient vertices by original order for ordinary nodes, summing all disjoint stub charges, gives the deterministic bound

    N_large(x) <= (1+8x/(3d))*8q/d + 4k/d.               (6)

It holds also for the trivial quotient. Integrate the reciprocal-count bound for d/3<K<=d^2/16; use 16/d^2 per edge for the remaining larger cuts. Then

    F_large <= g_large*q/d + 12k/d^2,
    g_large=[8(3+(8/3)(1+ln(3d/16)))+16]/d.              (7)

This uses only large shores >d/2, rather than >M as in the earlier A36 analysis. Both the medium estimate and tighter full-chunk boundary charge are important.

## 7. Assemble the forest and high-load inequalities

For q>28, (4)-(7), all other bad-side charges, and the identity for F give

    F <= A0-B0+(w-1)/a+g*q/d+h*k/d,                     (8)
    g=g_good+g_med+g_large+L0,
    h=h_bad+3/(alpha*d)+12/d+L0.

Every cut is covered: all low cuts, good small sides, bad light small sides, medium light sides, heavy small/medium sides above the low threshold, and large sides above the low threshold. Good and light small sides may be counted twice, harmless. Every error function decreases on d>=1792: theta and eta increase, L decreases, remaining log-over-d terms decrease by differentiation. At d0=1792 exact outward upper bounds are g<24185/100000, h<23959/100000, both <G=61/250. The certificate uses positive atanh and exponential Taylor series with rational geometric remainder; no numerical sampling. Thus (8) holds throughout d>=1792 with g,h replaced by G.

By 2(A0-B0)=q/d+k/d^2 and (1), with a=2,

    E <= 1/3+[(2+2G)/3]*(q/d)+[(2+2G+1/d)/3]*(k/d).
    
For w>=199/100, divide by w to get E/w<=1/(3*(199/100))+(2+2G+1/d)/3. For 4/3<=w<199/100 use a=d(1-w/2) in (8). Then

    E/w <= (2/3-2/(3d))/w + (2/(3d))/(2-w) + (1+2G+1/d)/3.

The formula uses (w-1)/(w(1-w/2))=-1/w+1/(2-w). The right side is convex on [4/3,199/100], so maximum at endpoints; it decreases in d for w>1. By (3), all these cases have U-E>=w/2000: at d0 the exact differences between 1-4/d0 and the high-load expression, moderate-left expression and moderate-right expression are respectively 33179/44576000, 1751/1344000, 29021/224000, each >1/2000. All improve with d.

For q<=28, q>=3, simplicity gives w>=q(1-(q-2)/d)>49q/50. The trivial estimates X<=q-1,F<=(q-1)/2 give E<=1+2(q-1)/3<=7q/9. In particular w>=4/3 and U-E>=w/2000 by (3). This handles tiny components without applying the small-side enumeration. We have proved strict slack for all high loads w>=4/3.

## 8. Dense-load parity and exact neutral block

Suppose w<4/3, k>=1. If q<=d then W>=q(d+2-q)>=2d for 3<=q<=d, impossible. Write q=d+1+s0, M0=s0+k=W-d-1 with M0+1<d/3. (M0 here is an integer load, not a forest variable.) For odd d, degree-sum parity gives k=q mod 2, hence k=s0 mod 2 and M0 is even. Therefore M0>=2.

The complement of H has maximum degree <=M0, all internal degrees >=d-k>2d/3. In the unit base network on the zero-sum subspace L=qI-L_complement, so lambda_min(L)>=q-2M0>d/3. For unit a-to-v flow let f be mean-zero potential and f0=(e_a-e_v)/q. Resolvent identity gives ||f-f0||<=2sqrt(2)M0/[q(q-2M0)]<=9M0/d^2. Center incoming port coordinates on neighbors of v; the norm for the complete-graph potential is <=1/q (only source entry can be nonconstant), so for v!=a the centered current norm is <=1/q+9M0/d^2. Mean incoming current is 1/h_v. Hence

    E <= 1+sum_v(1/h_v-1/d)-1/h_a+q*(1/q+9M0/d^2)^2
      <= 1+56 M0/d^2.                                  (9)

Indeed sum(1/h_v-1/d)<=3k/(2d^2), -1/h_a cancels 1/q, and the square's last term 81 q M0^2/d^4<=36 M0/d^2, since q<4d/3 and M0<d/3. The other term is 18 M0/d^2. This regular unit-network estimate is much sharper than the old heterogeneous dense estimate.

For M0>=4, use U=A_cap+c_d(s0-1)+ell_d(k-1)>=A_cap+c_d(M0-2), since k>=1 and ell_d>=c_d. As M0-2>=2(M0+1)/5 and 1-A_cap<=1/(3d), (2),(9) yield

    U-E >= (M0+1)[1/(3d)-(284/5)/d^2] >= (M0+1)/(4d).

The final scalar inequality holds at d=1792 and improves thereafter. For M0=2, the only possibilities are (s0,k)=(1,1) or (0,2). First is precisely the unique one-port cap: complement degrees 2 at port and 1 at all other vertices force a length-two path and disjoint perfect matching. Its entrance score equals A_cap by A33, so exactly U. The second is K_(d+1) minus one edge. We now close this case exactly.

Call missing-edge endpoints P,Q, other vertices ordinary. Let g be the target-star conductance (1 or (d-2)/(d-1)); other edges unit. With target potential grounded and source unit, the following systems are obtained by grouping symmetry-equivalent vertices. Solve for g times the group potentials (incoming currents for groups adjacent to target). For source P, target ordinary, group order P,Q,R (d-2 other ordinary):

    M1 = [[d-2+g,0,-(d-2)],[0,d-2+g,-(d-2)],[-1,-1,2+g]]
    v1 = [(dg+d+g^2-2)/((d+g)(d+g-2)),(d-2)/((d+g)(d+g-2)),1/(d+g)].

For source ordinary, target P, groups source, other d-2 ordinary, Q (nonneighbor):

    M2 = [[d-1+g,-(d-2),-1],[-1,2+g,-1],[-1,-(d-2),d-1]]
    v2 = [(dg+d-g)/((d-1)(d+g)), d/((d-1)(d+g)),1/(d-1)].

For source ordinary, target another ordinary, groups source, two ports, d-3 other ordinary:

    M3 = [[d-1+g,-2,-(d-3)],[-1,d-2+g,-(d-3)],[-1,-2,3+g]]
    v3 = [(g+1)/(d+g),1/(d+g),1/(d+g)].

In each case M_i v_i=g*(1,0,0); direct substitution proves the formula. Cross-dot the g=1 and g=(d-2)/(d-1) values with respective multiplicities (1,1,d-2), (1,d-2,0), (1,2,d-3), yielding products j1,j2,j3. The remaining source-port/target-other-port case gives 1/(d-1) by symmetry. Thus the all-target J values are

    J_P=1/(d-1)+(d-1)j1
       =(d^5+d^4-5d^3+6d^2-6d+1)/[d(d-1)(d+1)(d^2-2)],
    J_O=2j2+(d-2)j3=J_P+1/[d(d^2-2)].

The ordinary root is worst. Since q=d+1,k=2, E=J-1/d and U=c_d(d+1). Exact subtraction gives

    U-E_O = (d-2)(5d^4-9d^3-41d^2+13d+58) /
             [(d+1)(d+2)(d^2-3)(d^2-2)(d^2+d-3)].

Numerator has positive coefficients after d=x+5, proving strictness for all d>=5; multiplying numerator by 4d^3 and subtracting denominator gives nonnegative shifted coefficients at d=x+10, so gap >=1/(4d^3) for d>=10. These identities are checked symbolically by the accompanying script. In particular the slack dominates beta_d q for d>=1792. All high- and dense-load slack bounds dominate beta_d q as well. This completes the local theorem for every k>=1. A k=0 component is the whole graph: high-load covered, and any dense-load exception has order <4d/3, harmless for O_d(1).

## 9. Global sharpness and stability

Singleton hubs have k=d, J=0, E=1-1/d=U. For probability sources the internal product J is a nonnegative convex quadratic by the mixed-energy and PSD contraction identity, so all-root upper bounds apply to projected stationary sources. On a good one-port cap, all outside mass enters its port and nonport mass is (d+1)/n. Exact port value is U. At any Dirac root currents lie in [0,1], giving a per-cap upper and lower deviation O_d(1/n) by convexity and affine currents. Summing over O(n) caps costs O_d(1). On bad components J>=0 and E-U>=-O_d(q), since k<=dq. The exact regular stationary bridge identity from our degree-seven theorem is

    Delta=sum_H E(H,alpha_H)-1-W_T+2/d-1/(dn),
    sum_H U=c_d*n-2ell_d.

The second equality uses sum k=2(number of components-1). Thus the asserted two-sided bound holds uniformly, absorbing bounded n when k=0.

For the distance bound root the component tree arbitrarily. Good nonroot nodes have at most d-1 children, good root at most d, good component weight <=d+2; total excess children at bad nodes <=d B_bad, plus one at root. Descendant layer sizes satisfy N_(j+1)<=(d-1)N_j+d B_bad+1. Hence mass of a layer is <=O_d(B_bad+2)(d-1)^j. For any ordered pair at distance r, choose the endpoint whose path to lowest common ancestor has length a>=r/2; the other endpoint lies in a descendant layer of depth r-a of that ancestor. For fixed first endpoint, sum the geometric bound over a; over endpoints, both choices and all r<=R, get Pr(distance<=R)<=O_d(B_bad+2)(d-1)^(R/2)/n. Tail summation gives W_T>=2 log_(d-1)(n/O_d(B_bad+2))-O_d(1). The upper extremal gap is therefore c_d n-2log_(d-1)n-beta_d B_bad+2log_(d-1)(B_bad+2)+O_d(1). The final two terms bounded above, and tend to minus infinity as B_bad grows, proving upper and stability.

For the lower, a tree with I degree-d hubs and (d-2)I+2 leaves has height <=log_(d-1) I+O_d(1) by starting with the d-leaf star and expanding shallowest leaves to d-1 children. Replace leaves by the d+2 caps. Its order n0=(d^2-3)I+2(d+2). For any sufficiently large even n choose I=floor((n-2(d+2))/(d^2-3)); even r=n-n0 lies in [0,d^2-5]. Replace one cap by a cap of order d+2+r: on the even cycle of order d+1+r put all cyclic distances 1,...,(d-1)/2 and the antipodal matching; remove (d-1)/2 matching edges, and attach a new port to their d-1 endpoints. Graph simple, every old vertex degree d, port d-1, and bridgeless since the cycle survives and the new port has >=2 neighbors. The incoming bridge restores degree d. Thus B_bad=O_d(1), W_T<=2log_(d-1)n+O_d(1), proving the lower at ALL large even orders. Expansion of the explicit rational c_d gives the stated normalized series.

## 10. Replay and status

[odd_large47.py](../sims/odd_large47.py) uses standard-library exact Fraction and SymPy to verify outward rational endpoint inequalities using positive Taylor remainders, three grouped Kirchhoff systems, exact dual gap and shifted polynomial positivity; [output](odd-large-agent47-output.txt). [NBOddLarge47.lean](../sims/NBOddLarge47.lean) checks eight scalar declarations in Lean 4.36.0-rc2 with no axioms, including polynomial coefficient-level positivity and cleared endpoint margins. The graph, Schur/branching, integration, and asymptotic proofs are analytic; not end-to-end Lean. No graph sampling or finite graph census enters this theorem. Request two independent mathematical reviewers and scoped novelty check. The original Q3 count/priority is unchanged. For smaller odd degrees 9..1791 the unrestricted sharp coefficient remains open in this lane; the new neutral formula and forest estimates are reusable.
