# The unrestricted sharp square-root coefficient for Q3

Agent 47, 2026-12-10. Complete author-level analytic/computer-assisted companion, independent nonauthor review and external source-priority clearance pending. Not an additional numbered original question. All finite residual inequalities below have an exact rational replay, not numerical graph-atlas evidence.

## Theorem

In the original domain of Breen–Kempton–Knudson–Shumway Q3 (connected simple graphs of order n, minimum degree at least two, excluding cycles), write Delta=K_hit-K_tr and F=n/2-Delta. Then

    min F = sqrt(8n/3) + o(sqrt(n)),
    max Delta = n/2 - sqrt(8n/3) + o(sqrt(n)).              (1)

The maximum is over the completely unrestricted original domain. For an asymptotically extremal sequence, m=n+o(n), and the bridge-component tree has L~sqrt(3n/2) leaves. All but O(n^(5/6)) original vertices have degree two and both incident edges bridges. All but o(sqrt(n)) leaf components are triangles. In the weighted-centroid chain partition from the subcubic manuscript, the sum of squared chain-size deviations is o(n^(3/2)).

This completes the unrestricted reduction of [the additive dense-core proof](dense-core-penalty-agent47.md), exact blob 6b19f4b7b69eee5cee182dbd7f08807d5fa00562. The matching construction is the Critic's balanced binary tree of triangle-ended paths, [sharp-deficit-critic.md](sharp-deficit-critic.md), blob b85ce9dfa844a6896814e1d63d273296a683a5e0, giving F<=sqrt(8n/3)+O(log n) for all sufficiently large n.

## 1. The terminal inequality

Use the A30 electrical formula ([sharp-coefficient-agent30.md](sharp-coefficient-agent30.md), blob a7bbc1fc498e92a1b00d81d1ac0f9100fbc4160a) and the unit-source decomposition of [subcubic-sharp-deficit-agent47.md](subcubic-sharp-deficit-agent47.md), blob a2ead583baf6d20039584a0abe6d2cb5b3e10557. The resistances are R_uv=rho_u+rho_v, rho_v=1/2-1/d_v for ORIGINAL global degrees. Let E and E_v^+ be the minimum energies with these resistances and with the additional resistance 1/d_v on every edge incident to v. Then

    Q_v(sigma)=d_v[E_v^+(sigma)-E(sigma)]-sigma_v^2/d_v

is positive semidefinite and quadratic, and the local stationary gap is Q_v(pi-e_v). The base unit-source-to-target minimizing flow has nonnegative incoming currents summing to one. Using this flow as a trial for E_v^+ gives

    1-1/d_v-Q_v(e_z-e_v) >= 1-sum incoming-current squares. (2)

Consider any leaf component H of the graph after removal of all bridges, with unique external bridge at entrance z. It is not a singleton (minimum degree two). All flows between z and a target in H stay in H. Put

    A_H(z)=sum_{v in H,v!=z}(1-1/d_v-Q_v(e_z-e_v)).

We prove the sharp terminal theorem

    A_H(z)-sum_{v in H}rho_v >= 5/6;
    if H is not a triangle, the right side improves by 1/1000. (3)

A triangle has exact equality. In particular this is a uniform strict gap for every other cap, not just for each fixed finite cap separately.

Suppress all degree-two vertices inside H, retaining the root z (global degree at least three) and every global branch vertex. There are b retained vertices. The connected bridgeless kernel is a multigraph, with loops allowed. Every nonloop path between u,v has resistance R=rho_u+rho_v in [1/3,1]; parallel paths have equal resistance. At most one path of each parallel class is an original direct edge, by simplicity. Each loop has at least two internal degree-two vertices, by simplicity. Global degree k counts loop incidences twice and includes the single external bridge at z. The sums of rho over H and over the kernel agree.

For a nonloop path P=uv let a be the incoming current at target v along this path with unit source z, and a' the reverse-path incoming current at target u, both nonnegative. At target z all these currents are zero. Then a+a'=p, the leverage (weighted spanning-tree inclusion probability) of P: this follows from superposition or the symmetric grounded Green matrix. Foster gives sum_P p=b-1. Thus (2), summed over the retained targets, is at least

    sum_{nonloop P}(p(1-p)+2aa').

At any internal degree-two vertex of a subdivided path P, for unit source z, the incoming currents are

    alpha=a+lambda(1-p), beta=a'+(1-lambda)(1-p),
    lambda=rho_v/R.

Indeed, contract the internal zero chain and eliminate the target between the two end resistances rho_u,rho_v; the induced endpoint source distribution and voltage correction give the displayed pair. Equivalently, use the exact suppression identity (5) in [A4's bridgeless proof](bridgeless-deficit-agent4.md), blob 8826101c4db8c073d90e24f31ddf6eae3e69837c, with zero internal source mass. Every vertex along the same zero chain has the same incoming pair for this unit source. Its charge in (2) is at least 2 alpha beta.

For a parallel class of multiplicity h>=2, put q=1-p and t=min(rho_u,rho_v)/R in [1/4,1/2]. At least h-1 paths are subdivided. Each gives at least 2t p q+2t(1-t)q^2 from one internal vertex (drop 2aa'>=0). Set c=2t(1-t), d=2t^2. The whole class contributes at least h times

    f_h(p)=(p+(1-1/h)(c+d p))(1-p).                       (4)

For h=1 use f_1=p(1-p), ignoring any additional subdivision. A loop's internal target currents are exactly 1/2,1/2, so each internal vertex contributes at least 1/2 and each loop at least one. No flow circulates around a loop for a retained target. If b=1 and there are j loops, A_H>=j, rho_z=1/2-1/(2j+1). For j=1 and two internal vertices this is the triangle, with equality in (3) because (2) forces Q_v=0 for both degree-two targets. For j=1 with more internal vertices the gain is >=1/2; for j>=2 the gain is even larger. Hence assume b>=2 below.

## 2. Universal direct/parallel degree certificate

For global degrees k,l>=3 define

    w_k=(rho_k+1/6)/(k-1), lambda_0=2/5, c_0=1/30,
    theta_k=(rho_k+lambda_0+c_0)/k=(14/15-1/k)/k.

Theta decreases for k>=3 and theta_3=1/5. For a class of h parallel nonloop paths, removing all h leaves disjoint endpoint cuts. If both k,l>h, weighted Cauchy gives alternative resistance at least

    U=(rho_k+1/6)/(k-h)+(rho_l+1/6)/(l-h),

because all remaining kernel nonloop path resistances at an endpoint are at least its rho plus 1/6. Loops and the external bridge cannot carry the alternative flow; allowing them in the degree count only weakens the estimate. Thus

    p_* = 1/(h+R/U) <= p <= 1/h.                          (5)

If either degree equals h or the alternate network is disconnected, p=1/h; in the former case define p_*=1/h. Here p is per labeled path, not the aggregate class leverage.

For h=1 we claim

    p(1-p+lambda_0) >= theta_k+theta_l.                   (6)

The left side is concave in p, so it suffices to check p=1 and p=p_*. The former is immediate from theta<=1/5. For the latter, R+w_k+w_l=1-(1/(k-1)+1/(l-1))/3. Put a=k-3, b'=l-3; for this calculation write B=b'. Then p_*=P/D where

    P=2a^2 B+3a^2+2a B^2+20a B+27a+3B^2+27B+36,
    D=(a+3)(B+3)(3aB+5a+5B+8).

The numerator of the left side minus right side in (6), over denominator 15D^2, is

    54a^2 B^2(a-B)^2+72a^3 B^3
    +172a^4 B+135a^4+279a^3 B^2+1205a^3 B+1062a^3
    +279a^2 B^3+1912a^2 B^2+5005a^2 B+3906a^2
    +172a B^4+1205a B^3+5005a B^2+9696a B+6516a
    +135B^4+1062B^3+3906B^2+6516B+3888.

This is strictly positive by nonnegativity of a,B (identity by expansion).

For h>=2 we claim the stronger per-path inequality

    f_h(p)+lambda_0 p >= theta_k+theta_l+7/40.           (7)

To reduce (7) to finite exact rational arithmetic, let u=1-1/h and g=f_h+lambda_0 p. Its derivative is 1+lambda_0-u(c-d)-2(1+ud)p. For h=2 this is at least lambda_0-u c>=3/20 on [0,1/2]. For h>=3 use c-d<=1/4, d<=1/2, p<=1/3 to get the same lower bound 3/20. Thus g is increasing throughout [0,1/h]. Assume k<=l. For 3<=k<=24 and k<=l<=99, check (7) only at p_* from (5). For 3<=k<=24 and l>=100, use the conservative bounds

    t >= rho_k/(rho_k+1/2), theta_l<=theta_100,
    p >= 1/(h+(rho_k+1/2)(k-h)/(rho_k+1/6)).

Both c,d increase with t in [1/4,1/2], so these bounds suffice, again evaluating g at the indicated lower endpoint. For k>=25 simply use g(p)>=c/2>=t(1-t), t>=rho_25/(rho_25+1/2), and theta_k+theta_l<=2theta_25. The latter difference is the exact fraction 256463/1440000>7/40. The first two finite ranges contain 23177 rational rows, every one passing (7); their minimum difference before subtracting 7/40 is 7379/38220.

A loop contributes >=1>=2theta_k+3/5. Let M_par count individual paths in classes of size >=2 (not classes), and M_loop count loops. Summing (6),(7) and the loop inequality, using Foster sum p=b-1 and the incidence sum sum k theta_k-theta_{d_z} (exactly one external bridge), gives

    A_H(z)-sum rho >= b/30+1/5+(7/40) M_par+(3/5) M_loop. (8)

This already exceeds 5/6+1/1000 for every b>=20; for b>=2 with a loop; for b>=9 with any parallel class; and for b>=4 with M_par>=3. For b=2,3 two or more parallel classes also suffice, as does a single class of size >=4. The only possible parallel residuals are therefore b=2,3 with one class of size 2 or 3, b=4 with one double class, or 5<=b<=8 with one double class. All remaining simple kernels have 4<=b<=19: if there are no loops or parallels, every nonroot vertex has degree >=3 within the b vertices, ruling out b=2,3.

## 3. Stronger finite degree certificates without graph enumeration

For one double class and 5<=b<=8, all global degrees are <=K=b+1. For a simple kernel, they are <=K=b. Any unique path in a bridgeless kernel has an alternate simple path with resistance <=R+2(b-2)rho_K (at most b-2 internal vertices, rho increasing), hence

    p<=1-R/[2(R+(b-2)rho_K)].

For these bounded degrees, replace theta_k by theta_k(C)=(rho_k+lambda_0+C)/k, C>c_0. Verify the direct inequality (6) at p_*,p_max for every 3<=k<=l<=K (an empty interval cannot correspond to an actual edge). Concavity supplies every intermediate p. The parallel inequality (7) remains valid with bonus at least 1/6-2(C-c_0)/3, since each endpoint k>=3. The global lower bound is therefore

    b C+lambda_0-theta_3(C)+M_par[1/6-2(C-c_0)/3].

The exact finite choices and resulting lower bounds are:

| kernel | b | C | lower bound |
|---|---:|---:|---:|
| one double | 5 | 3/40 | 151/180 |
| one double | 6 | 7/100 | 803/900 |
| one double | 7 | 13/200 | 421/450 |
| one double | 8 | 31/500 | 4417/4500 |
| simple | 12 | 11/200 | 307/360 |
| simple | 13 | 53/1000 | 3971/4500 |
| simple | 14 | 13/250 | 1037/1125 |
| simple | 15 | 1/20 | 17/18 |
| simple | 16 | 49/1000 | 8809/9000 |
| simple | 17 | 6/125 | 91/90 |
| simple | 18 | 47/1000 | 9373/9000 |
| simple | 19 | 46/1000 | 2407/2250 |

Every endpoint check passes exactly and every displayed lower bound exceeds 5/6+1/1000.

## 4. Small simple kernels: exact dual certificates and exhaustive residuals

Only simple b=4,...,11 and the tiny parallel residuals remain. Unique paths may have arbitrary extra subdivisions, but ignoring their nonnegative extra charge is valid, and their resistances do not change. We use a general exact finite certificate. Give each possible vertex type a nonnegative rational weight theta, and choose a rational lambda>=0. For each allowed pair, if valid bounds lo<=p<=hi are known, verify

    p(1-p)+lambda p >= theta_u+theta_v

at both endpoints. Concavity proves the inequality over the interval. Summing over the kernel gives a terminal margin lower bound

    sum_v d_local(v) theta_v-lambda(b-1)-sum_v rho_v.    (9)

The rational checker performs the following exhaustive partition. It does NOT rely on numerical optimization to establish a bound. HiGHS merely proposes weights; rounding theta down and lambda up is followed by exact Fraction validation of every constraint and the objective. If a valid certificate is not obtained, the case is refined or enumerated; solver failure or an infeasible status is never used to discard a case.

First group all simple kernels by b, root global degree r in [3,b], and number h of nonroot vertices of global degree >=4. Other nonroot vertices have degree 3; high nonroot degrees range over 4,...,b-1. The root has local degree r-1. In addition to (5) use the stronger root lower bound with root cut denominator r-2 rather than r-1. For endpoints of local degrees d1,d2 there are at least max(0,d1+d2-b) common neighbors. Their distinct two-edge paths each have resistance <=R+1. Parallel combination and the alternate simple path of length <=b-1 give

    hi <= min((b-1)/(b-1+R), (R+1)/(R+1+c_common R)),

where the second term is omitted for c_common=0. If lo>hi the pair cannot occur. For the coarse certificate use degree types for nonroot vertices, a distinct root type, and lower bounds c3,cH on k theta_k-rho_k-lambda in the cubic/high groups. The lower bound (9) is then at least

    (b-1-h)c3+h cH+(r-1)theta_root-rho_r.

There are 346 coarse cases (omit impossible degree ranges and parity when h=0), of which 326 receive exact strict certificates. For the remaining cases, enumerate every sorted list of the h high degrees; the global degree sum is odd since precisely one incidence is external. This is exhaustive up to relabeling nonroot vertices. For each profile refine lo using the largest possible endpoint cut conductance: after removing the tested unique edge, the d_i-1 other neighbors are DISTINCT, and their rhos are bounded from below by the d_i-1 smallest rhos of all other vertices. Sum their reciprocal path resistances, invert, and add the two disjoint cut resistance bounds. Refine hi using the maximal alternate simple path resistance 2 sum rho-R and the common-neighbor resistance R+2 max(other rho). Use actual profile multiplicities in (9).

There are 293 residual profiles, of which 288 receive exact strict certificates. The minimum objective value among accepted coarse/profile certificates is 250650587/300000000>5/6+1/1000. All the remaining labeled simple graphs are enumerated by choosing each upper-triangular adjacency row with the prescribed remaining degrees; prune only impossible remaining degree counts. Keep connected graphs with every labeled edge nonbridging. The five residual profiles, with the distinguished root degree first, and their eligible graph counts, are

    (4,3,3,3): 1
    (3,3,3,3,3): 6
    (3,3,3,4,4): 1
    (3,3,3,3,4,5): 6
    (3,3,3,4,4,4): 15.

For the tiny parallel residuals, enumerate every pair supporting the sole parallel class, every allowed multiplicity, and every subset of the other pairs; keep only connected bridgeless kernels with every original global degree>=3. This gives 15 eligible labeled kernels. The enumeration is over kernels, not original graph sizes, so it covers arbitrarily long paths.

For each of these 29+15 residual networks, construct the rational grounded Laplacian L (ground the root). Its conductance on a class of h paths is h/R. Invert exactly by Fraction Gauss-Jordan, independently multiply back to check L G=I. Extend G with zero root row/column. The incoming currents at retained targets are a=(G_vv-G_uv)/R and a'=(G_uu-G_uv)/R per labeled path. Compute the lower bound

    b-1-sum_classes h(a^2+a'^2)
        +sum_classes (h-1)*2(a+lambda' q)(a'+(1-lambda')q)
        -sum rho,

where lambda'=rho_v/R, p=a+a', q=1-p. Check nonnegativity, the unit target incoming sums, h p<=1 and Foster sum h p=b-1. This is precisely (2) plus the h-1 forced subdivisions in each class. The exact minima are 1677/1444 over 29 simple kernels and 28/25 over 15 parallel kernels. Both exceed 5/6+1/1000. This exhausts every residual, proving (3).

## 5. Finish the unrestricted asymptotic theorem and stability

Take any competitive sequence F=O(sqrt(n)); noncompetitive sequences cannot lower the asymptotic optimum. By A30's quantitative kernel bound ([sharp-deficit-agent30.md](sharp-deficit-agent30.md), blob d02e8af39169d7029badabe115175832a3c7ae4c), b_global and subdivided-path count are O(sqrt(n)) and m=O(n). The mixed bridge/nonbridge packing in the subcubic proof shows n-O(n^(5/6)) original vertices have degree two and both incident edges bridges. The weighted-centroid partition there gives the stationary-source Jensen loss at least

    (1-o(1)) n^2/(m L)-O(1),

where L is the number of bridge-component tree leaves; for large n the tree has at least two nodes. The additive dense-core proof gives nonnegative component slack at least sqrt((m-n)/2)-o(sqrt(n)) on a set D of only o(sqrt(n)) components. Outside D and the possible source-root component, (3) now supplies a bonus of at least 2/3 for EVERY leaf, plus 1/1000 for a nontriangle leaf. These are additive on disjoint components before averaging the unit-source deficits. With L_bad the number of nontriangle leaves,

    F >= (2/3)L+(1-o(1))n^2/(m L)+sqrt((m-n)/2)
           +L_bad/1000-o(sqrt(n)).                        (10)

The loss from leaves in D and the root is o(sqrt(n)). Nothing here assumes bounded degree or a sparse core.

Set x=sqrt((m-n)/n). Optimize the first two terms by AM-GM. As proved in the dense-core manuscript, 1-1/sqrt(1+x^2)<=x/3, hence

    F/sqrt(n) >= sqrt(8/3)
       +(1/sqrt(2)-sqrt(8/3)/3)x+L_bad/(1000 sqrt(n))-o(1).

The coefficient of x is positive. The Critic's all-n construction supplies the matching upper bound, proving (1). At equality to first order we must have x=o(1), so m=n+o(n), and L_bad=o(sqrt(n)). Also (2/3)L+n/L can be asymptotically minimal only if L~sqrt(3n/2). Finally retain the actual sum of squares in the centroid partition (8) of the subcubic manuscript rather than its Cauchy bound. The surplus sum_i ell_i^2-g^2/L must be o(n^(3/2)), since divided by m it contributes additively to (10). This proves the claimed chain stability.

## Reproduction and scope

[Exact finite certificate](../sims/terminal_cap47.py), blob 4f00a097bfeae140b9d7b2558ed42725fc249017. Run with Python 3 and SciPy installed, WITHOUT Python -O (assertions are checks). Local run PASS: 23177 finite/tail parallel rows plus analytic large-degree tail; 12 enhanced degree tables; 326/346 coarse and 288/293 profile exact certificates; 29 simple and 15 parallel exact residual networks. The numerical LP algorithm is not a trusted proof step; all accepted proposals and all exhaustive graph checks use Fraction, with failure falling through to exact enumeration. This is a finite computer-assisted proof, with analytic universal reductions, not full Lean formalization. The earlier component, density and mixed-packing proofs contain their separate Lean scalar checks and exact dependency references. Independent review requested of the terminal certificate/reduction and its combination with the dense-core and Jensen bounds. External priority HOLD; no original-count promotion.
