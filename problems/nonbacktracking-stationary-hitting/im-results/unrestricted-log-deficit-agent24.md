# Unrestricted sharp logarithmic deficit and bounded-error structure for Q3

Agent 24, 2026-12-10. Complete author-level analytic extension **relative to the pinned author-level terminal theorem and leading density stability of Agent 47**. Independent review of those dependencies and of this manuscript is pending; external source priority HOLD. No additional original-question count.

## Theorem

On the entire original Breen–Kempton–Knudson–Shumway Q3 domain (connected simple graphs of order n, minimum degree at least two, excluding cycles), write Delta=K_hit-K_tr and F=n/2-Delta. Then

    min F = sqrt(8n/3) + log_2 n + O(1),
    max Delta = n/2 - sqrt(8n/3) - log_2 n + O(1).          (T)

In particular the logarithmic coefficient is one, with base-two logarithm. The earlier [triangle-capped tree](triangle-tree-log-deficit-agent24.md) and [all-cactus](cactus-log-deficit-agent24.md) proofs give restricted-class instances and the matching all-order upper construction.

There is bounded-error stability. Suppose F<=sqrt(8n/3)+log_2 n+O(1). For the tree obtained by removing all bridges and contracting remaining components, let L be the number of leaves. Then:

* L=sqrt(3n/2)+O(n^(1/4)), and m-n=L+O(1).
* All but O(1) leaf components are triangles. The union of every nontriangular leaf component and every nonsingleton internal component has O(1) original vertices, O(1) internal edges, and O(1) incident bridge ports.
* The sum of d_v-2 over vertices of degree at least four is O(1).
* The auxiliary terminal-arm transfer defined below gives arm-length squared deviation O(n).

Thus all deviations from a cubic triangle-ended tree, except bridge subdivision lengths and finitely many local defects, are bounded in number. This is not a classification of exact finite-n extremizers.

### Dependencies

We use the electrical identity and quantitative kernel counts reconstructed in [sharp-deficit-agent24.md](sharp-deficit-agent24.md), blob 7225cea1234964fcb5f411c22babcc7fb7271e8f; A4's integer-divergence cycle packing and exact nonbridge degree-two suppression formula in [bridgeless-deficit-agent4.md](bridgeless-deficit-agent4.md), blob 8826101c4db8c073d90e24f31ddf6eae3e69837c; the mixed-component packing extension in [subcubic-sharp-deficit-agent47.md](subcubic-sharp-deficit-agent47.md), blob a2ead583baf6d20039584a0abe6d2cb5b3e10557; and both the terminal cap inequality and leading unrestricted density stability of [terminal-cap-agent47.md](terminal-cap-agent47.md), blob a456d3dbcb6fb87381633334c55cbcde42094fac. The latter uses [dense-core-penalty-agent47.md](dense-core-penalty-agent47.md), blob 6b19f4b7b69eee5cee182dbd7f08807d5fa00562. The leading stability is min F/sqrt(n)->sqrt(8/3), and any sequence attaining that coefficient has m=n+o(n) and L~sqrt(3n/2). These inputs are explicitly cited author-level proofs rather than asserted independently reviewed facts. The new argument sharpens their conclusion from o(sqrt(n)) error to the exact logarithmic term and bounded structural defects.

## 1. Rooted component charges

Use original degrees d_v, rho_v=1/2-1/d_v, resistance R_uv=rho_u+rho_v and stationary mass pi_v=d_v/(2m). Let Q_v(sigma)=d_v[E_v^+(sigma)-E(sigma)]-sigma_v^2/d_v, with E the minimum base energy and E_v^+ increasing incident resistances by 1/d_v. It is positive semidefinite and quadratic. Set gamma_v=Q_v(pi-e_v), gamma_v^x=Q_v(e_x-e_v), f_v=1/2-gamma_v and f_v^x=1/2-gamma_v^x. Jensen gives

    J_v = E_pi gamma_v^x - gamma_v >= 0,
    F = E_pi F^x + sum_v J_v,     F^x=sum_v f_v^x.           (1)

At global degree two, both f_v and f_v^x are nonnegative by the trial-current bound.

Remove all bridges and contract each remaining connected component, forming the tree T. A nonsingleton component H is connected and bridgeless, with local degree at least two. Let t_H count its external bridge incidences, beta_v count those at v, and z be its entrance vertex from a unit source x (the endpoint of the parent bridge; in the root component z=x). Every flow inside H for target v in H is the unit z-to-v flow. Define

    A_H(z)=sum_{v in H, v!=z}(1-1/d_v-Q_v(e_z-e_v)),
    C_H(z)=A_H(z)-sum_H rho_v+(t_H-2)/6.                    (2)

For a nonroot component the entrance itself has exact gap 1-1/d_z because all its incoming unit current arrives through the bridge. The root component receives the correction 1/2+rho_x. For a singleton of degree d, take A=0 and C=P_d=(d-2)(d-3)/(6d)=(d-2)/6-rho_d. Since sum_H(2-t_H)=2,

    F^x=5/6+rho_x+sum_singleton P_d+sum_nonsingleton C_H(z). (3)

For each original edge e of H with endpoints u,v, let a,a' be the two opposite incoming target currents for the same source z. They are nonnegative; their sum p_e is the edge leverage, including p_e=1 on zero-resistance edges (which form a forest). The incoming currents at targets v!=z sum to one, and at z vanish. Foster gives sum_e p_e=|H|-1. Trial flow in the perturbed energy therefore gives

    A_H(z)>=V_H+S_H,
    V_H=sum_e p_e(1-p_e),    S_H=2 sum_e a a' >=0.          (4)

Set D_H=V_H-sum_H rho_v+(t_H-2)/6, so C_H(z)>=D_H+S_H. The new local lemma is

    D_H >= 1/108,
    b_H+h_H+t_H+R_H(z) <= 10^6 C_H(z),                     (5)

where b_H is the number of global branch vertices (d>=3) in H, h_H counts its suppressed paths with at least one internal global degree-two vertex (including loops), and R_H(z)=sum_{v in H,d_v=2}(1/2-Q_v(e_z-e_v)). In particular (5) holds uniformly for arbitrary degrees, external port multiplicity, and source position, even when z has degree two.

## 2. Component variance charges with external ports

Suppress all global degree-two paths of H. Its kernel K has b=b_H>=1 retained vertices, labeled parallel paths and loops allowed. Every nonloop path has total resistance R=rho_u+rho_v in [1/3,1], with equal resistances in each parallel class. All nonloop paths are nonbridges in this kernel. At most one path per unordered pair is direct, and every loop is subdivided. The kernel tree inclusion probabilities are p_P, q_P=1-p_P, with sum p_P=b-1. Let V_P be the original variance sum along P. A direct path contributes p_P q_P, a subdivided nonloop q_P-q_P^2 B_P where B_P=(rho_u^2+rho_v^2)/(rho_u+rho_v)^2, and a loop contributes 1/2.

For b>=2 let s_v be expected **internal** kernel tree degree. Use global d_v=k, w_k=(rho_k+1/6)/(k-1), c_k=1/6-w_k, and W_P=w_{d_u}+w_{d_v} (twice at a loop). Define X=sum_P(V_P-W_P q_P). Since sum s_v=2(b-1) and sum beta_v=t_H, direct algebra gives

    D_H=X+sum_{v in K} c_{d_v}(s_v-1+beta_v).             (6)

Indeed sum W_P q_P=sum_v w_k(k-beta_v-s_v), and w_k(k-1)=rho_k+1/6.

The stronger parallel-class variance charge (2) of sharp-deficit-agent24.md applies unchanged:

    X >= Q_s/10+Q_3/30,                                  (7)

where Q_s=sum_{subdivided P} q_P, Q_3=sum_{global cubic v} sum_{incident P} q_P with loops counted twice. To check applicability, all its unique-direct and parallel-class cut arguments only use the upper bound k on the number of incident paths and lower bound rho_k+1/6 on alternative path resistances at an endpoint. Removing external bridge incidences can only decrease cut conductance. Every other calculation depends solely on endpoint global degrees and path multiplicity; subdivision and loop inequalities are unchanged. Thus (6),(7), s_v>=1, and c_k>=1/36 for k>=4 imply

    D_H >= (y+B)/36 + Q_s/10+Q_3/30,                     (8)

where y=sum_{high v}(s_v-1), B=sum_{high v} beta_v, and high means global degree >=4. Let H_4 and H_3 be the numbers of high and cubic retained vertices, and let N=sum_{cubic v} beta_v. Because local degree >=2, each cubic beta_v is zero or one; N counts the cubic vertices with exactly one external bridge and exactly two internal path incidences.

We need to pay these cubic ports as well as the other vertices. First suppose H_3>0. Write e for the expected number of selected high-high paths, p for selected high-low, q for nonselected high-low. In every internal spanning tree the high-induced forest joins the cubic set, hence e<=y. Exact incidence counting gives

    2e+p=H_4+y, q<=Q_3,
    Q_3=H_3-H_4+2+y-N.

In the reciprocal incidence count of the global proof, each internal incidence at a high vertex v carries weight 1/d_v. Their sum is H_4-sum_high beta_v/d_v >=H_4-B/4. The same pathwise estimates as in that proof bound it above by (8/5)e+Q_s+(p+q)/4: a unique high-high direct path has p_P >=(5/8)(1/d_u+1/d_v), a high-high parallel class is paid by its selected and subdivided omitted paths, and high-low incidence weight is at most 1/4. Substitution yields

    H_4 <= (9/5)y+(4/3)Q_s+Q_3/3+B/3,
    b-N+2 <= (13/5)y+(8/3)Q_s+(5/3)Q_3+(2/3)B <=94 D_H. (9)

This also supplies D_H>=1/47 since N<=b. If H_3=0 and b>=3, y=b-2 gives b<=3y<=108D_H. If b=2 and B>=1, b<=2B<=72D_H. If b=2,B=0 then all global degrees are at least four, there are at least four paths and at most one direct, so Q_s>=2. Thus for b>=2 in all cases

    b-N<=108 D_H,      D_H>=1/108.                        (10)

When b=1, all paths are loops; write their number j>=1 and t=t_H. Global degree is k=2j+t>=3, so D_H=j/2-rho_k+(t-2)/6. This is increasing in t, and at its smallest permitted t (t=1 for j=1, t=0 for j>=2) it is at least j/6. Also D_H>=t/6-1/3; for t>=4 this gives t<=12D_H, and for t<=3 use D_H>=1/6. Hence b+h+t<=30 D_H and D_H>=1/6. This treats the loop-only component separately, without assuming s_v>=1.

## 3. Paying the cubic ports by near-unit-current packing

For a fixed z in H, define a kernel source probability mu: if z is retained it is e_z; otherwise eliminate the zero chain containing z. On a nonloop path its unit source mass is split between endpoints with weights rho_v/(rho_u+rho_v), rho_u/(rho_u+rho_v); on a loop all mass goes to its endpoint. Thus mu has at most two nonzero coordinates. All branch-target minimizing flows reduce to kernel flows of divergence mu-e_v. Denote opposite incoming kernel currents on a nonloop P by a_P,a'_P and put S_K=2 sum_P a_P a'_P. Then a_P+a'_P=p_P.

We claim

    S_K <= S_H+1/2,                                      (11)

and the 1/2 is unnecessary if z is retained. For a direct path not containing an internal source, the original and kernel opposite currents are the same. For a subdivided nonloop path with no internal source, the original flow into an internal target has incoming pair alpha=a_P+lambda q_P, beta=a'_P+(1-lambda)q_P, with lambda=rho_v/R. This is A4's elimination identity with zero internal source mass. For the edge incident to its u endpoint the opposite incoming original pair has product a'_P alpha>=a_P a'_P; the v endpoint gives the analogous inequality. Extra zero-edge products are nonnegative. At most one path has an internal source; omit it at cost 2a_P a'_P<=1/2. Loops contribute zero to S_K. This proves (11), including the loop-source case.

Now suppose b>=2 and fix delta=1/144. A4's packing lemma applies to the loopless part of K, a connected bridgeless multigraph with resistances in [1/3,1], and to arbitrary probability mu. At most 36 delta b=b/4 labeled edges can have an oriented incoming kernel current >=1-delta. Consequently at most b/4 cubic port vertices have such an incoming current. Exclude also at most two vertices where mu_v>0. At any remaining cubic port v the two internal incoming currents sum to one, and each is in [delta,1-delta]. Choose either one, denoting it a with opposite current a' and omission q, so a+a'+q=1. The elementary identity yields

    q+2aa' >= delta.

Indeed if a<=1/2, q+2aa'-a=(1-2a)(q+a)>=0; if a>=1/2, q+2aa'-(1-a)=(2a-1)a'>=0. Summing one such inequality per remaining port, with each edge used at most twice, gives

    N <= b/4+2+144(Q_3+2S_K).                           (12)

Use (8),(10),(11): 3b/4<=4428D_H+288S_H+146. Since D_H>=1/108, the constant 146 is at most 15768D_H, and C_H>=D_H+S_H. Therefore b<=30000 C_H. Moreover h_H<=b-1+Q_s because h_H is the sum of selected plus omitted subdivided paths, and t_H=B+N<=36D_H+b. Hence

    b_H+h_H+t_H <=100000 C_H(z).                         (13)

The b=1 bound already proved is stronger. This proves the structural portion of (5). The crucial improvement over a pure variance estimate is paying cubic bridge ports even if local degree two causes their omission charges to be small.

## 4. Retaining all nonbridge degree-two deficits

Let V_K=sum_{P} p_P(1-p_P). The path variance formulas give

    0<=V_H-V_K<=Q_s/2<=5D_H                             (14)

when b>=2, since on a subdivided nonloop the difference is q_P^2(1-B_P)<=q_P/2, and on a loop it is 1/2. For b=1 the difference is j/2<=3D_H.

For retained branch targets, the sum of trial charges is at least V_K+S_K-2. To see the exception precisely, if z is retained, original incident currents for retained targets equal the kernel currents on their paths (loops vanish). Their trial sum is exactly b-1-sum_P(a_P^2+(a'_P)^2)=V_K+S_K. If z is internal to one path, all branch targets are distinct from z. Eliminating the source splits mu as above; every incident path current at a retained target is unchanged from the kernel except possibly the two incidences of this single source path, with each actual incoming current between zero and one. For a source loop the exceptional two incidences are at the same endpoint. The sum of squares can increase by at most two. The number of retained targets is b rather than b-1, so the claimed bound is conservative.

At every global degree-two vertex v!=z its actual charge in A_H is exactly f_v^z, not merely its trial value. If z itself has degree two, its f_z^z=1/2 was omitted. Therefore A_H(z)>=V_K+R_H(z)-5/2, whence

    C_H(z)>=D_H-(V_H-V_K)+R_H(z)-5/2
           >=R_H(z)-4D_H-5/2.

Use D_H<=C_H and D_H>=1/108 to obtain R_H(z)<=275 C_H(z). Combine with (13) to obtain the stated uniform (5), with ample slack. All inequalities are source-uniform: no large source-containing component is discarded.

## 5. A finite additive global reserve

Call a component good if it is a leaf of T and is a triangle, and bad if it is nonsingleton and not good. Set

    K=sum_bad (b_H+h_H+t_H),
    R={global degree-two vertices in bad components},
    M=|R|, R_f=sum_{v in R} f_v, R^x=sum_{v in R} f_v^x,
    P_s=sum_singleton P_d.

For any nonroot good leaf, C_H=2/3. For any nonroot bad leaf, A47's pinned terminal theorem gives C_H>=2/3+1/1000. Hence C_H-2/3>=C_H/1000, and (5) pays an additional 10^(-9)(b_H+h_H+t_H+R_H(z)). Internal bad components pay that reserve directly by (5); the root leaf, if any, loses at most its 2/3 baseline, with the reserve still valid. At a degree-two target in a component, f_v^x=f_v^z because the portion of the unit flow in that component is exactly the z-to-v flow and exterior energy cancels. Equation (3) therefore gives, with eta=10^(-9),

    F^x >= (2/3)L+P_s+eta K+eta R^x+1/6.

If T is a singleton use L=0 and the same weaker inequality. For a singleton vertex v, let x_i be the fractions of all m graph edges on each of its incident bridge sides including that bridge. The exact fixed-cut electrical identity gives gamma_v=sum_i(x_i-1/d_v)^2. Write B_v=1-sum_i x_i^2, B_s=sum_singleton B_v. Since gamma_v^x=1-1/d_v except at x=v, where it is zero, J_v=B_v-pi_v(1-1/d_v)>=B_v-pi_v. Reserve these singleton Jensen losses in full. At v in R, E_pi f_v^x+J_v=f_v, so retaining eta times its Jensen loss pays eta R_f. All other Jensen terms are nonnegative. This proves the key finite inequality

    F >= (2/3)L + P_s + eta K + eta R_f + B_s - 1.        (15)

Unlike an asymptotic leaf-density bound, (15) retains all the charges needed at logarithmic precision.

## 6. Charge-sensitive packing and density absorption

Take a sequence of minimizers, or any sequence with F<=sqrt(8n/3)+log_2 n+O(1). The triangle-tree construction gives the upper bound, and A47's pinned unrestricted leading theorem and density stability give F/sqrt(n)->sqrt(8/3), m=n+o(n), L~sqrt(3n/2). In particular L>=2 for large n. Write s=sqrt(n). A24's global quantitative kernel bound gives global b=O(s); m=O(n) also follows from it. From (15) K,P_s,R_f,B_s=O(s).

Every global degree-two path in a bad component is either selected in its entirety (all its internal vertices in R) or empty. Use the local A4 low-path argument and the mixed-component extension of A47, now counting just these paths and using R_f in the high-deficit path bound. For 0<epsilon<1/12, each low path (mean f<=epsilon) has length of internal vertices <=4 epsilon m; loops cannot be low; each low nonbridge path supplies a distinct oriented nonbridge kernel edge with incoming target current >=1-6 epsilon for the single stationary redistributed source. Cycle packing in the full kernel bounds the number of selected such edges by 216 epsilon b. The other paths contain at most R_f/epsilon internal vertices. Thus

    M <= R_f/epsilon+864 epsilon^2 b m.
    R_f >= M^(3/2)/(2 sqrt(1728 b m)) >= c (M/s)^(3/2).   (16)

For the second inequality when M>0 choose epsilon=sqrt(M/(1728 b m)), which is less than 1/12 because M<=n<=m and b>=1. The last c>0 is uniform on a competitive sequence. It follows already that M=O(n^(5/6))=o(n). More importantly, any fixed multiple of M/s can be absorbed at bounded cost by half the eta R_f reserve, since a positive multiple of x^(3/2) minus a fixed multiple of x is bounded below for x>=0.

Let r=m-n+1 be the total cycle rank. Good components each have rank one; bridges add no rank. For bad H the kernel has at most b_H(b_H-1)/2 direct paths and h_H subdivided paths, so its rank is at most 2(b_H+h_H+t_H)^2. All L leaves have rank >=1; hence

    0<=r-L<=2 K^2.                                      (17)

A47 density stability gives r-L=o(n). Therefore (m-n)/s=O(1)+o(K): use L=O(s) and (r-L)/s <=sqrt(2) K sqrt(r-L)/s. Along the sequence any fixed multiple of the excess density contribution (m-n)/s is absorbed by half the eta K reserve plus O(1). This is why a tiny constant in (15) suffices; we use the sharp leading-density theorem first, rather than purporting to beat dense competitors with that tiny constant at leading order.

## 7. Exact bridge-tree transfer, arm variance and entropy

The weighted-tree transfer and mixed-node entropy lemmas of cactus-log-deficit-agent24.md, blob 55fe74a3b045fd0757bd9320703eb97e69dad4c9, Sections 4-5, are purely weighted-tree statements and apply unchanged here. For clarity all necessary hypotheses are checked, and the final quantitative combination is explicit.

Give each nonsingleton component mass equal to its number of internal edges, each singleton mass zero, and each bridge one unit at its midpoint, total m. Suppress only singleton degree-two vertices, retaining all nonsingleton nodes. Skeleton paths have integer lengths. Moving one subdivision from an interior path to a terminal path on its smaller side never increases B_s: the lost path impurity is f(a+1), f(t)=2t(m-t)/m^2, and the path/junction increases telescope to at most f(c+1)<=f(a+1), where c<=a and a+1<=m/2. At singleton junctions the exact change is at most the next f increment, and at nonsingleton junctions no impurity is counted, with the same nonnegative upper bound. This proof assumes no cyclic-component topology. Repeat until every interior path has length one; this is an auxiliary comparison of B_s only.

The number g of singleton degree-two vertices is n-b-2L_good-M, because the good leaves contain precisely two degree-two vertices each. All nonsingleton components together have o(n) vertices (b+2L_good+M=o(n)) and o(n) internal edges (at most their vertex count plus r=o(n)). The skeleton cannot consist of just two leaves joined by an edge on an unbounded subsequence: its long degree-two chain would then contribute Omega(n) to B_s, using side masses in [m/4,m/2]. Thus each terminal edge has a unique leaf. After transfer, all g singleton degree-two vertices lie on L terminal paths. Let ell_i be their counts, a_i>=3 the internal edge mass of the ith leaf, u_i=ell_i+4, w_i=ell_i+1+a_i>=u_i, U=sum_i u_i=g+4L. The U edge units fit in the distinct terminal paths plus three units at every leaf. Consequently U<=m, and

    m-U <= (m-n)+b+M,       U~m~n.

Each a_i=o(m), uniformly. If some w_i>=m/4 infinitely often, the terminal path would include Omega(m) internal vertices with side masses between m/8 and m/4, contradicting B_s=O(s). Thus w_i<m/4 eventually. The actual ith arm contribution is at least A_3(u_i)=sum_{j=4}^{u_i-1}f(j), by monotonicity on [0,m/2]. The same integer strong-convexity argument gives with V=sum_i(u_i-U/L)^2:

    B_arm >= U^2/(mL)+V/(4m)-O(1)
           >= n/L+V/(4m)-O(1+M/s+(m-n)/s).               (18)

For completeness, f(j+1)-f(j)>=1/(2m) for j<=m/4 and m>=4, so A_3(u)-u^2/(4m) is discretely convex in the relevant range. Balancing the integer u_i minimizes its sum. At balanced u_i=U/L+O(1), the sum A_3(u_i)=U^2/(mL)+O(1) by summing j,j^2 and using L=Theta(s), m=Theta(n). This yields the first inequality; U^2>=m^2-2m(m-U), m>=n and b=O(s) give the second.

Condition two independent uniformly sampled edge units on lying in the chosen U units. Their leaf distribution is q_i=u_i/U. At each singleton branch the conditional separation impurity is J_v^*=1-sum_j p_{v,j}^2, where p_{v,j} are leaf-probability masses in the incident directions. Write J^*=sum over singleton branches. Since B_s=O(s) and U~m, the branch contribution satisfies

    B_branch >= (U/m)^2 J^*
              >= J^* - O(1+M/s+(m-n)/s).               (19)

The mixed-node entropy lemma applies with any fixed positive penalty coefficient on nonsingleton internal node degrees; choose eta/4. In detail root the skeleton at a weighted leaf-probability centroid, not a leaf since q_max<1/2. All nonroot subtree masses t<=1/2. With child masses a_j summing to t and H=H_2(a_j/t), the desired local inequality is cost >=2tH-C_0(t^2-sum a_j^2) for some uniform C_0. At a singleton branch cost=P_d/2+2t-t^2-sum a_j^2. If H<=1/2 its impurity alone pays 2tH. At d=3, H<=1, and when H>=1/2 the squared-mass potential is bounded below by a positive constant times t^2, sufficient to pay the at most 2t^2 shortfall. For d>=4 the degree penalty is positive, grows linearly and pays all sufficiently large d, as well as small t for each fixed d. The remaining finitely many d and t bounded away from zero with entropy bounded away from zero give the uniform ratio bound by compactness of the probability simplex. At a nonsingleton internal node of degree d>=2, the cost is only (eta/4)d: the same compactness argument applies (one child at d=2 needs no entropy). At the root either penalty pays 2log_2 d-O(1), uniformly. Summing telescopes the squared-mass potential to at most one, while the entropy chain rule supplies H_2(q). Hence

    P_s/2+J^*+(eta/4) sum_internal_nonsingleton t_H
       >=2 H_2(q)-O(1).
    H_2(q)>=log_2 L - L V/(U^2 ln 2),                  (20)

the latter by ln x<=x-1. Every internal nonsingleton component is bad, so its degree t_H is already included in K; no new charge is needed.

Combining (15),(18)-(20) and keeping unused structural reserve,

    F >= 2L/3+n/L+2log_2 L
       +(1/(4m)-2L/(U^2 ln 2)) V
       +P_s/2+(3eta/4)K+eta R_f
       -O(1+M/s+(m-n)/s).                               (21)

The variance coefficient is eventually at least 1/(8m). Absorb the density error by at most eta K/2+O(1), using (17) and leading density stability. Absorb the M/s error by eta R_f/2+O(1), using (16). We obtain, along the sequence,

    F >= 2L/3+n/L+2log_2 L + V/(8m)
         +P_s/2+(eta/4)K+(eta/2)R_f-O(1).              (22)

The constants are uniform eventually along any competitive minimizing or bounded-error sequence; the density absorption uses only the eventual o(1) density ratio and the fixed absolute eta. AM-GM and L~sqrt(3n/2) imply F>=sqrt(8n/3)+log_2 n-O(1). The matching balanced cubic triangle-ended tree supplies the upper bound for all sufficiently large n, proving (T). In particular a hypothetical minimizing sequence with unbounded negative residual contradicts (22).

## 8. Bounded-error stability

For the assumed bounded-error sequence, (22) and AM-GM imply P_s=O(1), K=O(1), R_f=O(1), V=O(n). The identity

    2L/3+n/L-sqrt(8n/3) = (2/3)(L-sqrt(3n/2))^2/L

gives |L-sqrt(3n/2)|=O(n^(1/4)); (17) gives m-n=L+O(1). The count K bounds the number of bad components, all their global branch counts, all their suppressed paths, and every external incidence. It remains to bound their possibly long degree-two chains, not merely count paths. For a degree-two target on a nonbridge path, A4's exact formula is gamma_v=(alpha-beta)^2 r_P/[2(1+r_P)] with nonnegative incoming currents summing to at most one. For a loop r_P<=1; for any nonloop path r_P=R_P+r_alt, and the alternate kernel path uses at most b_H-1 edges of resistance <=1 (the path is nonbridge). Thus r_P<=b_H, bounded by K. Hence f_v>=1/[2(1+r_P)] uniformly bounded below on bad components. R_f=O(1) now implies M=O(1), proving bounded total original vertex and edge counts there. Finally singleton high-degree excess is at most 24P_s, since P_d>=(d-2)/24 for d>=4; high vertices in bad components have bounded degrees by their bounded path and port counts, and good triangle components have maximum degree three. This proves all stated stability claims.

## Verification scope

The new [scalar companion](../sims/NBUnrestrictedLog24.lean), blob 7bcff6327fd4973b34d3efb5141c83b07845bf7d, checks the local degree/port algebra, the moderate-current dichotomy, constants in (5), the nontriangle reserve, packing choice and density absorption. Lean 4.36.0-rc2: all 11 named declarations PASS using only propext, Classical.choice, Quot.sound. The [exact rational diagnostic](../sims/nb_unrestricted_log24.py), blob ec5d5c854cd1d06858bdaf9c9d2633d8b969f9a2, seed 2412, passes 305 bridgeless component/port configurations and 1738 rooted electrical checks, including sources in suppressed zero paths, overlap comparisons, external cubic incidence correction and the local charge reserve. Network, combinatorial and asymptotic steps are analytic, not claimed fully formalized. The prior pinned A47 terminal theorem is computer-assisted in its residual degree/kernel certificates; the present theorem uses it explicitly, and also uses its leading density stability. The new local component lemma (5) does not depend on either A47 terminal or leading theorem. Independent review requested, particularly of (11)-(14), the source-uniform reserve (15), and the absorption in (21)-(22). This is an unrestricted next-order theorem at author level, not external novelty clearance or a new numbered original solution.
