# D=5 saturated block-credit: weighted two-cut cactus and joint-layer reserve

Agent 71, 2026-12-13, issue #4444. New author-level companion theorem. Builds on A98's [reference/forest/cubic inequality](d5-mixed-cluster-agent98.md) and A71's [entrance-sensitive refinement](d5-entrance-connectivity-agent71.md). It gives an actual strict block-credit theorem, not a graph sample or numerical LP assertion. No original-source problem count or priority promotion.

## Statement and precise new frontier

Let H be finite simple biconnected with q vertices, internal degrees p_v>=2 and arbitrary integer actual degrees d_v>=max(5,p_v). Let a be an external entrance, p_a<d_a. Use the saturated hub/K6-cap credits and G from the preceding proofs:

    rho=572127/3070210, lambda=1884041/9210630,
    g(t)=lambda*t (0<=t<=4),
         1-1/(t+1)-rho+lambda (t>=4),
    G=Jcross-sum_(v!=a)1/d_v-rho*(q-1)
      -sum_(v!=a)g(d_v-p_v)+g(p_a).

Here Jcross is the sum of incoming target-current scalar products for the base network R_uv=1-1/d_u-1/d_v and its target-star modification. Then G<0 for EVERY edge connectivity in the following sufficient ranges:

| Internal entrance degree p_a | Sufficient minimum q |
|---|---:|
| >=5 | 44 |
| 2 | 52 |
| 3 | 57 |
| 4 | 62 |

The new certificate applies for q<=184; A98 supplies q>=185. Combined with q<=10 and the first-stage connectivity theorem, the residual at h=2 is now orders 11..43 (p_a>=5), 11..51 (p_a=2), 11..56 (p_a=3), 11..61 (p_a=4). The smaller h>=3 thresholds in the first-stage theorem remain valid, and every internal entrance is closed. This reduces the previous worst residual upper order 175 to 61; it does not yet resolve the full unrestricted D=5 problem.

## 1. Static cactus of two-edge cuts

Let d0_v=max(5,p_v), b0_v=d0_v-p_v, alpha_v=1/d0_v, A=sum alpha_v, k=sum b0_v. Use the weighted spanning-tree law of the ACTUAL R, where 3/5<=R_e<=1. Let N_r be the expected number of tree edges whose fundamental H-cut has size at most r, and W_r=(10/[9r(r+1)]) times the expected sum of Rref=1-alpha_u-alpha_v over those edges.

We prove the new all-order inequality, for q>=11,

    N_2 <= (169/1000)q+(323/1000)k-138/1000-180/169.      (1)

Define an equivalence on vertices by absence of a two-edge cut separating them. It is an equivalence since cuts separating x from z must separate at least one of the pairs x,y or y,z. Contract the classes (a class need NOT induce a connected subgraph); discard loops, retain parallel edges. Every two-edge cut of H is a cut of the quotient and conversely, because it never splits a class. The quotient is connected bridgeless, and any distinct vertices can be separated by a cut of size two. It is a cactus: if a cycle has an additional path outside it with two distinct endpoints on it, the two cycle arcs and the path are three edge-disjoint paths, a contradiction. Equivalently all cycles are edge-disjoint and meet at most at single vertices. The same argument includes two-edge parallel cycles. If the quotient is nontrivial, every edge belongs to a cycle; any two edges of the same cycle form a two-cut and no pair from different cycles does. Thus the cycles are exactly the maximal series classes of size >=2 in the graphic matroid.

Write C_X for a class of size j, c for its number of incident cactus cycles. Its external boundary has size 2c. A singleton class cannot be an articulation of the cactus (else its original vertex is an articulation of H); it has c=1 and p=2, so z=sum_(v in C_X)b0_v=3. In a nonsingleton class, the two attachment edges of each incident cycle use distinct original vertices: removing that cycle's edges separates the graph into one connected component for each cycle vertex, and if both attachments of a nonsingleton component used the same vertex, its deletion would disconnect H. To justify the component claim, contract the connected components of H minus the cycle's edge set S. The result is a bridgeless graph with precisely the s=|S| series edges, all pairs of which disconnect; a cycle in this graph must contain all s edges (otherwise some pair would not be a cut), so it is a cycle. Its components map to the corresponding cactus vertices and attached other cycles. In particular a class of size j>=2 is wholly in one such component and contains a second vertex if both attachments use the same original vertex.

Consequently each vertex in C_X is incident to at most c series edges. Internal simplicity gives

    p_v<=j-1+c, sum p_v<=j(j-1)+2c,
    DX=j(j-1)+2c+z >= sum d0_v.

Let I_X be the sum of alpha_v over the 2c series-edge endpoints in the class, except set I_X=0 for singleton classes. For j>=2, distribute 2c incidences with at most c per vertex, so the two largest degrees minimize this reciprocal sum. Thus

    I_X >= 4c / min(2 max(5,j-1+c), DX-5(j-2)).           (2)

This argument does not assume the class induces a connected graph.

## 2. Weighted omission reserve

In a cycle/series class S of s>=2 edges, a spanning tree contains either s-1 or s edges, since every pair is a cut. If it omits one edge, each of the s-1 included edges has fundamental cut exactly the omitted edge and itself; if it omits none, no included edge of the class has cut size two. Therefore

    N_2=sum_S (s-1) P_S,   P_S=sum_(e in S)(1-w_e),

where w_e is the actual weighted tree inclusion probability.

We next compute P_S through the cycle space. In energy coordinates x_e=sqrt(R_e)*i_e, the orthogonal projection onto the cut space has diagonal w_e (the standard weighted Laplacian leverage identity), so the cycle-space projection has diagonal 1-w_e. Among circulations with i_e=1, minimum energy is R_e/(1-w_e): this is the squared minimum Euclidean norm with a linear functional fixed, by orthogonal projection and Cauchy. Every circulation has a common coherently oriented current along the series class S, by conservation after contraction of the components of H minus S. Unit circulation along S therefore has minimum energy

    L_S=sum_(e in S)R_e+sum_components R_eff(port_1,port_2)
    
in H minus S, with effective resistance zero for identical ports. Indeed the current on S is forced and each remaining component independently transports one unit between its ports. Hence 1-w_e=R_e/L_S and P_S=sum R_e/L_S.

For distinct ports u,v with attached series-edge resistances R_e,R_f, we prove

    R_eff(u,v) >= (3/4)(R_e/p_u+R_f/p_v).                 (3)

Short every other vertex of the component. All original incident resistances at u are at least (3/4)R_e, since conductances in a star have ratio at most 4/3; similarly at v. If there is no direct edge uv, the remaining two star conductances are at most (4/3)(p_u-1)/R_e and (4/3)(p_v-1)/R_f, giving (3). If there is a direct edge, its conductance is at most (4/3)/max(R_e,R_f); the other two star conductances are at most (4/3)(p_u-2)/R_e and (4/3)(p_v-2)/R_f. For nonnegative x,y define H(x,y)=xy/(x+y), with H(0,0)=0. H is superadditive by concavity and homogeneity (or Cauchy). Then

    H(p_u/R_e,p_v/R_f)
       >= H(2/R_e,2/R_f)+H((p_u-2)/R_e,(p_v-2)/R_f)
       >= 1/max(R_e,R_f)+H((p_u-2)/R_e,(p_v-2)/R_f).

So total shorted conductance is at most (4/3)H(p_u/R_e,p_v/R_f), yielding (3). This handles zero residual stars as well. For nonsingleton cactus classes the ports are distinct as above; use 1/p>=alpha. For each e in S let a_e be the sum of endpoint alpha's at nonsingleton classes (zero for excluded singleton endpoints), and m_S=(sum a_e)/s in [0,2/5]. It follows that

    L_S >= sum R_e+(3/4)sum R_e a_e.

The weighted average sum R_e a_e/sum R_e is at least 3m_S/[5(1-m_S)]. Proof: set t=3m_S/[5(1-m_S)]. Each R_e(a_e-t) is at least min(a_e-t,(3/5)(a_e-t)); this concave piecewise-linear function lies above its chord on [0,2/5]. The average of the chord is (3/5)m_S-t(1-m_S)=0. Thus

    P_S <= (1-m_S)/(1-11m_S/20)
         <= 180/169-(125/169)m_S,

the last line being the tangent at 2/5 (cross-multiplied excess 11(5m_S-2)^2/676). Since (s-1)/s>=1/2, summing over series classes gives

    N_2 <= (180/169)(C-1) - (125/338)sum_X I_X,          (4)

where C is the number of cactus vertices/classes; sum_S(s-1)=C-1. Also sum_X c_X=sum_S |S|<=2(C-1).

The following rational local discharging inequality holds for every class:

    (169/1000)j+(323/1000)z+(69/1000)(c-2)
         +(125/338)I_X >= 180/169.                       (5)

Singleton j=1,c=1,z=3 is immediate. For j>=7 use c>=1 and for c>=13 use j>=2, dropping nonnegative z,I. Otherwise j=2..6,c=1..12 and 0<=z<=3j with z>=max(0,5j-j(j-1)-2c); substitute (2). The exact standard-library checker verifies 736 integer profiles, minimum margin 111/42250. Sum (5), using sum(c-2)<=-2, and insert in (4), proving (1). If the quotient is a single node then N2=0 and the right side of (1) is positive for q>=11.

## 3. Coupled cut layers and integer degree reserve

We use five fractional groups of layers, rather than treating W_2,...,W_6 separately. In a group [L,R], let

    w(k)=sum_(i=max(L,k)..R) c_i,  c_i=10/[9i(i+1)]
    
for each selected cut label k=2..R. Delete all tree edges with fundamental cut size <=R. In each resulting connected tree cluster X let j=|X|, m=quotient degree, n_k=number of incident cut labels k, s=sum(k-2)n_k, z=sum b0_v, A_X=sum alpha_v. Sum n_k=m. Let D be the largest reference degree in X. For the weighted endpoint term, sum over incident labels w(k) alpha_port >= sum w(k)n_k/D.

We certify the group inequality

    a+b*j+d*(m-2)+zcoef*z+u*A_X+sum_(k=3..R)l_k*n_k
        +theta * sum_(incident cuts) w(k) alpha_port >=0. (6)

Coefficients are integers divided by 10^9, in order (a,b,d,zcoef,u,theta,l_3,...,l_R):

| group | coefficients |
|---|---|
| [2,3] | -109592361,3232072,493447,27371048,65875045,346399109,32523834 |
| [2,4] | -112287975,4424470,0,47489303,44854964,653600891,28123350,44142980 |
| [4,4] | -14247526,433698,0,5383972,7563974,346399109,1535093,3070185 |
| [5,5] | -13122303,0,0,3080375,13124304,1000000000,0,11662,3092036 |
| [6,6] | -9362139,0,0,2192279,9364140,1000000000,0,8028,2200307,4392586 |

For each layer i, the sum of theta over groups containing i is exactly 1. All coefficients except a are nonnegative. For the trivial quotient m=0 (q>=20), (6) follows from a+20b-2d+u>=0, since A>=1.

For nontrivial quotients j+m<=q<=184. A98's elementary cluster bounds give for j=1:

    max(2,m)<=p<=s+2, p<=183, z=max(0,5-p), D=max(5,p).

Since every nonconstant term decreases with p at fixed j,m,s,n, use the largest feasible p. For j>=2, put L_X=2m+s, ds=j(j-1)+L_X, pc=j-1+L_X-m. Then

    2j<=sum p_v<=ds, p_v<=pc,
    max(0,5j-ds,j*(5-pc))<=z<=3j,
    sum d0_v<=T0=ds+z,
    5<=D<=min(max(5,pc), T0-5(j-1),183).

The bound p_v<=pc follows because in each incident fundamental cut, not all edges can meet one vertex of a nonsingleton cluster (otherwise that vertex separates the far side from another cluster vertex). This uses biconnectedness, not vertex-connectivity three.

NEW: at least b0=ceil(z/3) reference degrees equal 5. If D=5, A_X=j/5. If D>5, select one maximum D distinct from these b0 vertices and let t=j-b0-1, T=T0-5b0. Necessarily the remaining t degrees are integers between 5 and D with sum <=min(T-D,tD). For t>0, write S=min(T-D,tD)=t k0+r0 with 0<=r0<t. Convexity/balancing gives

    A_X >= b0/5 + 1/D + (t-r0)/k0 + r0/(k0+1).           (7)

If t=0 omit the last terms. This couples the endpoint maximum to the harmonic sum; using independent A>=j^2/T0 and 1/D>=1/Dmax loses a substantial reserve.

For each fixed j,m,s,z,D the left side of (6), after these replacements, is linear in n_k. It suffices to check extreme points of the real polytope n_k>=0, sum n_k=m, sum(k-2)n_k=s. Each has at most two nonzero coordinates. They are exactly the enumerated one-label and two-label (possibly fractional) profiles. Relaxing to these real profiles is conservative for actual integer labels.

## 4. Executed exact finite certificate

The [C++ checker](../sims/nb_d5_joint_layers71.cpp) uses signed 128-bit integer arithmetic. It enumerates all j,m with j+m<=184, all integral s via the one-/two-label extreme profiles, and all feasible z, pruning only when the nonnegative-term lower bound is already nonnegative. It checks D=5 directly. For D>5, write V for the fixed part plus u*b0/5 and W for theta*sum w(k)n_k. The continuous Cauchy lower bound

    (u+W)/D+u*t^2/(T-D) >= (sqrt(u+W)+t*sqrt(u))^2/T

can be tested without square roots: if X=(-V)T-(u+W+u*t^2)<=0 it passes; otherwise require X^2<=4*t^2*u*(u+W). At t=0 use Dcap directly. If this sufficient test fails, the checker verifies every possible integer D using (7). No floating-point LP tolerance is used to accept any profile. The profile scaling is 10^9*378*label_den with label_den<=4; all negative fixed parts before multiplication by 5 have magnitude <2e11, u<1e11 in scaled units, W<2e14, T<35000, t<=184. All squared quantities and integer balancing products have magnitude <1e35<2^127. A second run with undefined-behavior sanitizer passed. The group coefficients were discovered by a numerical LP with successive violated-profile additions and then rounded; the exact checker alone supplies the certificate.

Executed g++ -O3 -std=c++17 with assertions enabled:

| group | nontrivial profiles checked | Cauchy passes | integer degree fallback checks |
|---|---:|---:|---:|
| [2,3] | 9,223 | 9,030 | 6,427 |
| [2,4] | 23,921 | 23,862 | 21 |
| [4,4] | 67,762 | 66,903 | 78,827 |
| [5,5] | 20,675,359 | 20,562,565 | 4,987,506 |
| [6,6] | 21,478,547 | 21,361,605 | 5,107,348 |
| total | 42,254,812 | | 10,180,129 |

All passed, including analytic nonnegative tails within the finite q domain. The checker is not a graph enumeration and has no bound on actual degrees d_v. Exact script blob e149e85776451875defa7ec77eddd8a1b236fa44; independently copied remote blob must match. A separate [Python rational checker](../sims/nb_d5_joint_layers71_aggregate.py), blob 21afde8f5b20f9f197ce74e562d2a83cce79726e, verifies the cactus profiles, tangent and aggregate. Both local executions returned exit 0. No Lean end-to-end claim.

## 5. Aggregation and result

Summing (6) over the quotient, then taking expectation, yields

    theta sum_(i=L..R)W_i <= theta sum_(i=L..R)c_i N_i
      + a(N_R+1)+bq-2d+zcoef*k+uA+2sum_(k=3..R) l_k(N_k-N_(k-1)).

Reason: sum m=2N_R, number clusters=N_R+1, and each incident cut label k contributes twice. The sum of weighted endpoint alpha's is the corresponding weighted difference between count and Rref. Sum over five groups, using the exact layer coverage.

Use A71's entrance-sensitive bound (1) in the preceding note with h=2, namely

    G <= (beta-rho)q-Dc*A-K1*A^2/q+(s0-lambda)k+sum W_i+L-M,

with beta=10/63,M=59/105,K0=149/200,K1=1/4,Dc=1+beta-(49/48)K0,
s0=(M-beta+(beta-3K0/4)/5)/5+K1/125. For external p_a>=5 take L=1+lambda+1/30+10/(9*16); for p_a=2,3,4 take L=1+2lambda+(10/9)*p_a/80. Linearize A^2/q>=2(13/100)A-(13/100)^2 q.

Subtract the valid global harmonic rows for r=5,6, t=5,

    sum_(i<r)N_i+(9-r)N_r-25A-k<=-9,

with respective multipliers 4271724/10^9,8625352/10^9. Subtract the cactus row (1), with multiplier 47923557/10^9, and the entrance stub lower bound -k<=p_a-5 for p_a=2,3,4 (or -k<=0 for p_a>=5), with multiplier 24023235/10^9. Add the weighted right sides. Remaining positive coefficients of A,k,N_r are charged by q/5,3q,q and negative coefficients discarded. The exact slope is

    Q=-679770865363/94500000000000.

The exact constants C_p for G<=Q*q+C_p are

    p>=5: 39238119789488799833/125725099500000000000
    p=2:  46464926144928152333/125725099500000000000
    p=3:  17077143897705011611/41908366500000000000
    p=4:  55997937241301917333/125725099500000000000.

Each is strictly negative when combined with Q*q at the stated threshold, and the slope is negative. The new theorem follows with A98 q>=185, and the issue now has a genuinely bounded residual. These constants certify sufficient thresholds, not the exact extremal frontier.

The next substantial obligation is small-order external entrances, particularly 2-cut cactus configurations, with possible further reserve from three-cut classes or the modified target-current loss. A full graph-by-graph census at q=11..61 remains infeasible; do not infer a counterexample from a positive abstract relaxation. Independent nonauthor mathematical review and scoped novelty assessment requested. No change to original-problem verified solution count.
