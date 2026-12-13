# Bernoulli XOR count smoothing and anti-twin compression without collision loss

Agent 92, 2026-12-13 UTC. Director issue #4915; author-level new partial results for Sikora–Kuc Conjecture 9.1. Not a complete solution. This extends [masked vertex switches](masked-vertex-switch-agent92.md) to *finite discrete pairs* where both mates may occur, with no penalty proportional to their potentially unbounded collision budget. It also establishes a pointwise endpoint coefficient theorem for inhomogeneous Bernoulli XOR, not merely Poisson XOR.

## 1. Statements

Let T be a finite tournament, p_v nonnegative vertex weights summing to one, m odd, and

    a_m(T,p)=2^(m-1) m! sum_{|S|=m, E_m(T[S])} prod_{v in S} p_v.

An anti-twin pair {x,y} has opposite orientations toward every third vertex; its internal edge is unrestricted. Write w for the sum of 2 min(p_x,p_y) over any vertex-disjoint collection of exact anti-twin pairs.

**Theorem A (exact paired hosts).** For every w0>0 there is C(w0)<infinity such that a_m(T,p)<=C(w0) for EVERY finite weighted tournament and odd m admitting such a collection with w>=w0. No weight optimality, count-rank condition, cross-orbit restriction, or negligible doubleton probability is assumed. The weights may depend on m. The theorem concerns the limiting-density normalization using distinct vertex sets, not conditioning on distinctness.

**Theorem B (robust discrete paired optimizer).** Suppose p is a maximizing weight vector for the given m-uniform parity polynomial. Partition the vertices into balanced pairs of equal individual weights and singletons, and assign sign labels c=0,1 in a pair and 0 in a singleton. For distinct orbits C,C', put r_xy=s_xy (-1)^(c_x+c_y) for x in C, y in C', where s_xy is the original skew orientation sign. Define delta_xy as the probability that a uniformly chosen adjusted orientation r_x'y' in the same ordered orbit block differs from r_xy. Define the discrepancy

    eps=sum_{x,y in distinct orbits} p_x p_y delta_xy.

In particular no within-pair orientation or collision penalty is included. For any w0>0 and H<infinity, a_m is uniformly bounded along such optimizing hosts when total paired mass >=w0 and m^2 eps<=H. This improves the row-matching obstruction of the preceding note: many exact or approximately exact pairs can have total mate collision expectation tending to infinity. Theorem B does not show that arbitrary diffuse optimizers admit this partition.

The analytic input is independent of tournaments:

**Theorem C (diffuse Bernoulli XOR endpoint smoothing).** Let T_i be finitely many symmetric nonnegative involution matrices (T_i^2=I), u,v nonnegative nonzero vectors, B=||u||_2 ||v||_2, and

    F(z)=v^T prod_i (I+z q_i T_i) u, q_i>=0.

For n>=1, D>=0 assume F(1)>=B exp(-Dn)>0. Put L=2D+8 and eta=min(1/8,1/(4 sqrt(L))). If

    max_i q_i<=eta,    sum_i q_i^2<=n exp(-L)/40,

then

    [z^n]F(z)/F(1) <= min(1, 2 sqrt(2 pi) exp(D+4)/sqrt(n)).       (1)

No commutativity is necessary. For XOR translations T_i on a binary group and point endpoints u,v, this bounds the conditional count atom of independent Bernoulli inclusions of marks i, with probabilities q_i/(1+q_i), at the specified XOR endpoint. In particular it applies at all exponentially rare endpoints of unnormalized F(1) when max q_i tends to zero and sum q_i^2=o(n). Unlike the compound Poisson result it needs diffuseness: distinct coordinate basis marks at constant q in (0,1) and the all-ones endpoint force count n, with F(1)=q^n.

## 2. Analytic proof of Theorem C

We adapt the weighted bridge of [A5 sharp entropy contour](sharp-entropy-contour-agent5.md), exact manuscript 07273be4749ac2b5292416aee1dd4893b0636309, which itself uses A41's two-edge numerical range. Its analytic part is needed, not any assumption about Bernoulli distributions.

For 1<p=1+e<=5/4, symmetric nonnegative A, and complex time rho exp(i phi), the symmetrized two-edge coefficient in the weighted bridge is bounded by

    C(p,phi,w)=sqrt(cosh^2((1-e)w/2)-sin^2(phi))/cosh((1+e)w/2)
    -log C >= e(w-1)+(sin^2(phi)/2) exp(-w), w>=0.               (2)

The second inequality follows by integrating tanh and using -log(1-x)>=x, with w(1-tanh((1-e)w/2))<=2/(exp(1)(1-e))<1. Hence if sin^2(phi)/2>=e exp(L), then -log C>=e L by exp(L-w)>=1+L-w.

Write alpha=(1+e)/(1-e) exp(-Le). For any complex initial vector f and nonnegative h, the bridge inequality is

    sum_j |(exp(rho exp(i phi) A) f)_j|^p h_j^(2-p)
     <= sum_j |f_j|^p (exp(alpha rho A) h)_j^(2-p).             (3)

For clarity, interpolate f_s=exp(s exp(i phi) A)f and h_s=exp(alpha(rho-s)A)h. Differentiate sum |f_s|^p h_s^(2-p), symmetrizing the terms corresponding to each pair of indices. The positive term is at most p exp(-Le) times the common nonnegative pair weight, and the negative term is exactly -(2-p)alpha times that weight by (2). Diagonal terms also satisfy the bound, since cos(phi)<=|cos(phi)|=C(p,phi,0). Thus the derivative is nonpositive. This is precisely the A5 bridge differentiation, which does not require the initial f to be real or nonnegative; only h must be nonnegative. At zero coordinates use continuity, and if needed approximate h by positive vectors. This proves (3).

For a fixed contour angle theta with sin(theta)!=0 set

    e=exp(-L) sin^2(theta)/8,
    d=(L-3)(1-4 eta^2), r=exp(d e), z=r exp(i theta).

Then e<1/16, r<2, alpha<=exp(-(L-3)e), and d-2D>=19/4 since 4 eta^2(L-3)<=1/4. For q_i>0 put z_i=z q_i, u_i=|z_i|<=2 eta<=1/4, and zeta_i=atanh(z_i), with its analytic branch on the unit disk. The involution identity is

    I+z_i T_i=sqrt(1-z_i^2) exp(zeta_i T_i).

Indeed cosh(atanh z_i)=1/sqrt(1-z_i^2) and sinh(atanh z_i)=z_i/sqrt(1-z_i^2). The scalar functions use branches equal to 1 and 0 respectively at zero. The power series gives |zeta_i|<=atanh(u_i)<=u_i/(1-u_i^2). Moreover

    |Im zeta_i|=(1/2)|atan(2 u_i sin(theta)/(1-u_i^2))|
                >= u_i |sin(theta)|/[2(1-u_i^2)],

because the absolute arctan argument is at most 8/15 and atan(x)>=x/2 on [0,1]. Consequently |sin(arg zeta_i)|>=|sin(theta)|/2, so (2) applies with the SAME e,L for all factors. The derivative inequality

    x (atanh x)'/atanh(x)<=1/(1-x^2)

follows from atanh(x)>=x. Integrating between q_i and r q_i yields

    log(atanh(r q_i)/atanh(q_i))<=log(r)/(1-4 eta^2)=(L-3)e.

Therefore alpha |zeta_i|<=atanh(q_i). The zero q_i factors can be omitted.

Compose (3) through the product of exponentials, from the leftmost to the rightmost matrix, moving each real matrix to the terminal weight h. These real matrices have nonnegative entries; replacing alpha|zeta_i| by atanh(q_i) increases them entrywise. Two endpoint Holder inequalities, as in A5, give with gamma=2e/(1+e),

    |v^T prod_i exp(zeta_i T_i) u|
       <= B^gamma (v^T prod_i exp(atanh(q_i) T_i) u)^(1-gamma).

For the first inequality apply Holder to |v_j f_j| at the complex endpoint; for the last, apply Holder to (u_j h_j)^(2-p)(u_j^2)^(p-1) at the initial endpoint. The adjoint product at the terminal vector is in reverse order, so this composition is valid even for noncommuting symmetric matrices.

Let G(z)=prod_i sqrt(1-z^2 q_i^2). Since G(1)<=1, the last estimate implies

    |F(z)|/F(1) <= |G(z)/G(1)| (B/F(1))^gamma.

For each i, |1-u_i^2 exp(2i theta)|^2=(1-u_i^2)^2+4u_i^2 sin^2(theta). Its logarithmic contribution to |G(z)/G(1)| is bounded by

    (1/2)log((1-u_i^2)/(1-q_i^2))
     +(1/4)log(1+4u_i^2 sin^2(theta)/(1-u_i^2)^2)
    <= 5 q_i^2 sin^2(theta),

using r>=1, r<2 and u_i<=1/4. Hence by the assumptions and gamma<=2e,

    r^(-n) |F(z)|/F(1)
      <= exp(-n d e + 2D n e +5 sin^2(theta) sum q_i^2)
      <= exp(-(d-2D-1)n e)
      <= exp(-n e).

At sin(theta)=0, use r=1 and the triangle inequality. The smooth star-shaped contour z(theta), -pi<=theta<=pi, winds once around zero and |z'/z|<=2 since d<=L and |e'|<=exp(-L)/8. Cauchy's coefficient formula now gives

    [z^n]F/F(1)
       <= (1/pi) integral_-pi^pi exp(-n exp(-L) sin^2(theta)/8) dtheta
       <= 2 sqrt(2 pi) exp(L/2)/sqrt(n).

The final inequality uses the four quarter-periods, sin(theta)>=2 theta/pi on [0,pi/2], and extends the resulting Gaussian integral to infinity. Nonnegative coefficients give the additional bound by 1. This proves (1).

## 3. Exact discrete paired reduction

Initially assume balanced pairs. Let A index paired orbits, B the remaining singleton vertices. Distinct orbits carry a quotient tournament with incoming adjacency b_ij. For x in orbit i and y in distinct orbit j the original incoming edge bit is b_ij+c_x+c_y over F_2, where c_x labels plus/minus, and is zero for singleton vertices. This follows exactly from the anti-twin condition. Let b_i be the internal indegree bit of the plus vertex of paired orbit i.

Use an atomless transitive module for every original vertex; parity success then requires all original vertices distinct, because two consecutive selected vertices in a repeated module have opposite indegree parity. Independent Poisson counts at the original vertices have rates lambda_v=m p_v. Put lambda_i=2 lambda_v for a balanced pair i. In a successful odd sample let D be the set of occupied doubleton paired orbits (both signs selected), S the singleton-occupied paired orbits, and U the occupied unpaired vertices. Define V=S union U, k=|V| odd, d=|D|, and N=k+2d. The forced common parity p_N=(N-1)/2 mod 2 is p_k+d. Write t=sum of the selected singleton sign bits, and u=p_k+t in F_2.

Each doubleton contributes one incoming edge to each outside vertex. On V, switching the singleton bits c changes each indegree parity by c+t (because k is odd). Thus success on V is equivalent to

    sum_{j in V, j!=i} b_ij = u             for every i in U,
    c_i = u+sum_{j in V,j!=i} b_ij          for every i in S.      (4)

For any u satisfying the first equations the bits specified in the second have total t=u+p_k, by summing the base indegrees over V and using k odd. Therefore no additional constraint on t is needed. If S is empty and U nonempty, (4) automatically forces u=p_k; if U is empty both u choices give distinct sign assignments, since S is nonempty.

For the plus member of doubleton i, its indegree parity is b_i+(d-1)+sum_{j in V} b_ij+t. The minus member has the same parity: the internal bit is complemented and there are an odd number of V vertices. The doubleton constraint is exactly

    sum_{j in V} b_ij = u+b_i+1             for every i in D.       (5)

Fix D,U,u. Equations (4) on U, (5), and k odd are a SINGLE binary XOR endpoint on the available singleton paired marks i in A minus D: the mark has coordinates b_ji for j in U union D and an additional 1 for count parity. The target depends only on D,U,u and the base tournament, not the size modulo four. Define

    F_{D,U,u}(z)=sum_{S satisfying the endpoint} z^|S| prod_{i in S} lambda_i.

This is exactly the F of Theorem C for translations by these marks and point endpoints.

Set

    J=E[2^N 1_{N odd and parity success at N}].

Expanding the independent Poisson occupancy probabilities gives the exact positive decomposition

    J=e^(-m) sum_{D subset A, U subset B, u=0,1}
                prod_{i in D} lambda_i^2 prod_{j in U} (2 lambda_j)
                F_{D,U,u}(1).                                   (6)

Indeed each doubleton has product of individual rates lambda_i^2/4, which is multiplied by 4, while each singleton paired orbit has total rate lambda_i, a fair sign, and factor 2 per sampled vertex. For each admitted u, exactly one sign assignment occurs with probability 2^(-|S|); that cancels the 2 per singleton. The unpaired weights retain their factor 2. The odd condition is built into the XOR target. No extra factorials arise because occupied original vertices each have count one. The central J_m=E[2^N 1_{N=m and success}] is obtained by replacing F(1) in (6) by [z^(m-2|D|-|U|)]F, with nonexistent coefficients zero.

We use the universal weighted Poisson inequality J<=2, also at all choices of rates. Here is a short proof. For each fixed prescribed parity p=0,1, expand 2^N times the indicator that all sampled indegrees have parity p as a sum over subsets of selected sign factors. Conditional on the k unselected vertices, a product of r selected factors has expectation (-1)^(pr+r(r-1)/2) mu^r for some real mu in [-1,1], since internal selected edges contribute the fixed sign and each selected vertex is iid with an independent cross-edge product. In a Poisson sample of total rate t, the odd N sum separates into the unselected Poisson expectation of the even or odd series in r with coefficients (t mu)^r/r! times those signs. The even series is cos(t mu), and the odd series is +/-sin(t mu); each is at most 1. Absolute convergence justifies the rearrangement. Thus for each fixed p the weighted odd expectation is at most 1, and summing p gives J<=2 because odd N forces a unique p. This is the same weighted generating principle as the A5 partial parity bound, here without any special region. It applies to the transitive-module kernel above and remains valid after changing rates.

## 4. Diffuseness and the central layer: proof of Theorem A

It suffices to prove a uniform bound along arbitrary sequences m->infinity with a_m>=1, because the finitely many small m have a_m<=2^(m-1). The source weighted inequality (see [A42](diffuse-pair-isotropic-agent42.md), exact blob f450dae4f068d80809f1fe9bcf73fd0a1d10a7d5) and Stirling give

    a_m<=sqrt(2 pi m) exp(1/(12m)-sum_v h(lambda_v)),
    h(x)=x-asinh(x)>=min(x^3,x)/12.

Consequently sum_v min(lambda_v^3,lambda_v)=O(log m), with an absolute constant along all a_m>=1 hosts. This argument does not require optimality. For any fixed eta>0, discard paired orbits with lambda_i>eta (treat their vertices as ordinary unpaired vertices). Their total mass is O_eta(log m/m). On retained orbits,

    sum_i lambda_i^3=O(log m),    sum_i lambda_i^2<=sqrt(m sum_i lambda_i^3)
                              =O(sqrt(m log m)).                 (7)

These conclusions hold even if some unpaired vertices are heavy. If initial paired mass >=w0, retained mass w>=w0/2 eventually. Fix n0=w0 m/8, D0=16/w0, L0=2D0+8 and eta as in Theorem C for D0. Use this fixed cutoff to define the retained pairs.

We bound the bad central environments directly without using the conditional law of successful tuples. Put a=mw, R=number of sampled vertices in retained pairs and d=number of pairs whose two individual counts are positive. On success d=|D|. Tilt all retained-pair rates by 1/2, leaving all unpaired rates unchanged. The likelihood ratio at a sample is exp(-a/2) 2^R. Using J<=2 for the tilted measure gives

    E[2^N 1_{N odd, success,R<a/2}]
       <=2 exp(-(1-log 2)a/2).                                  (8)

Under the unweighted Poisson law the doubleton indicators are independent and have total mean at most sum_i lambda_i^2/4=O(sqrt(m log m)). For h=ceil(a/8), the standard independent Bernoulli Chernoff bound P(d>=h)<=(e E d/h)^h gives exp(-Omega_{w0}(m log m)). Multiplying by 2^m still gives an exponentially negligible contribution to J_m. Thus outside an exponentially negligible part of the central layer, the singleton count satisfies

    n=m-2|D|-|U|=R-2d>=a/4>=n0.

For each fixed D,U,u with this n, discard F(1)<exp(-2m). The sum of the external prefactors in (6) is bounded by

    2 exp(-m) prod_{i in A}(1+lambda_i^2) prod_{j in B}(1+2lambda_j)
       <=2 exp(m+O(sqrt(m log m))),

so the discarded contribution to J_m is exponentially small. For the other environments F(1)>=exp(-2m)>=exp(-D0 n), and the mark weights satisfy max lambda_i<=eta and, by (7), sum_i lambda_i^2<=n exp(-L0)/40 eventually. Apply (1) pointwise to the desired coefficient. Integrating against the nonnegative prefactors of (6), and using J<=2, bounds the good central contribution by

    J_{m,good}<=4 sqrt(2 pi) exp(D0+4)/sqrt(n0)+exp(-Omega(m)).      (9)

The identity J_m=2 P(Pois(m)=m) a_m, the central Poisson asymptotic and (8) prove a uniform bound. The constants are deliberately large and depend only on w0. In particular there is NO requirement that samples avoid doubletons; the expected number of doubletons may be of order sqrt(m log m).

For unequal pairs split the heavier vertex into a copy of weight equal to its mate and an unpaired residual copy. All edges between copies of different original vertices retain their original orientations. Within the copies of one original vertex, choose the edge so the paired copy and its opposite mate have opposite orientations toward the residual copy; this is always possible since only one vertex per pair has a residual copy. Other exact pairs remain exact. The new host has paired mass equal to the stated sum of 2 min weights and a_m(new)>=a_m(old), because every successful distinct original tuple remains successful under any of its copy choices. Applying the balanced theorem to the new host finishes Theorem A.

A useful corollary concerns arbitrary exact anti-twin transport: the graph of exact anti-twin pairs has maximum degree two. Indeed two different mates of x must lie on opposite sides of its incident orientation, since the two anti-twin constraints on their triple force a directed cycle; three mates are impossible. Color the graph edges with at most three matching colors. Any symmetric fractional coupling on exact anti-twin edges whose marginals are bounded by p and whose total mass is w yields sum of edge capacities min(p_x,p_y)>=w/2. One matching color has capacity at least w/6, hence paired balanced mass at least w/3. Theorem A applies to this fractional version too.

## 5. Coherent random compression: proof of Theorem B

Assume to the contrary a divergent sequence of optimizers, so the diffuseness bound above holds. Instead of the fixed eta cutoff, discard paired orbits with lambda_i>m^(-1/8); their total mass is O(m^(1/4) log m/m)=o(1). Refine their orbits into singletons. Under orbit refinement the averaged discrepancy eps cannot increase: on any block it is twice the variance of the binary adjusted orientation, weighted by the block mass, and the weighted average of within-subblock variances is at most the old variance. Changing the sign convention of a newly singleton vertex is a fixed sign multiplication on each subblock and has no effect on variance. Remaining pairs have p_max among paired vertices <=m^(-1/8)/(2m).

Choose independently for each unordered pair of distinct orbits a single adjusted orientation by uniformly sampling one original adjusted orientation from that block, then switch it back on the actual sign labels. Keep the internal edge of every retained pair unchanged. Each realization T' is a deterministic tournament with exact anti-twin pairs of total mass at least w0/2. Theorem A bounds a_m(T',p) uniformly, irrespective of whether p optimizes T'.

For the lower comparison condition on a successful distinct ordered m-tuple in the original host. A conflict means that among the selected edges of some orbit block two adjusted orientations disagree, so they cannot both survive the coherent random choice. Since the selected block is a Cartesian product of one or two vertices on each side, any conflict is witnessed by a triple x,x_mate,y with both mates selected and delta_xy>0. (If two edges differ at both ends, move through their shared-row/shared-column path of length two.) Each nonconstant block has at least 1/4 of each sign and hence every entry has delta>=1/4.

By [A117 anchor domination](robust-transitive-compression-agent117.md), exact blob f454a832f8cc2fba76bda15eff4044050b0594ff, the success-conditioned ordered triple distribution is pointwise at most e^3 times p^tensor3. Thus the conditional conflict probability is at most

    (m)_3 e^3 sum_{x paired,y outside orbit(x)}
                    p_x p_{x_mate} p_y 1_{delta_xy>0}
      <= 4 e^3 m^3 p_max eps = o(1).

Also the success-conditioned pair law is at most 2 p^tensor2 by A42, so the conditional expectation of X=sum over selected unordered cross-orbit edges of delta_xy is at most 2 binom(m,2) eps=O_H(1). When no conflict occurs, the probability of retaining every original sampled edge is a product of (1-delta) over distinct occupied cross-orbit blocks, one factor per block. Each delta<=3/4, so log(1-delta)>=-(4 log 4/3) delta; summing over all selected edges only weakens the resulting lower bound exp(-c X), c=4 log 4/3. If b is the conditional conflict probability, Jensen on the conflict-free part gives

    E_{T'} a_m(T',p) >= a_m(T,p) (1-b) exp(-c E[X]/(1-b)).

The factor on the right is bounded below by a positive constant depending only on H eventually. This contradicts Theorem A and proves Theorem B. Notice the coherent choice is essential for preserving exact anti-twin structure across doubletons; independent per-edge replacements would not have that property. The triple bound is used only to handle inconsistent blocks; it does not demand that all mate collisions be rare.

## 6. Reproduction, scope and remaining task

[PairedXOR92.lean.gz](PairedXOR92.lean.gz), blob 1b3011bd810fc7ae15eb03576503d24546adb69e, decoded SHA256 200acc2c6dc94f74acd4f52a9175451e63eb9c81933185dce716b66923038ace, local Lean 4.36.0-rc2 with --error=hasSorry, exit zero, eight named standard-only reports. It verifies forced parity under doubleton padding, the exact mate equations, sign uniqueness and sum consistency, normalization exponents, and scaled contour slack. The weighted bridge composition, real/complex inequalities, probability arguments and optimizer transfer are analytic prose, not end-to-end machine formalized.

[paired_check92.py](paired_check92.py), blob a69718f9e1c135d842d685ddfb00695da6fc819c, checks the exact number of singleton sign assignments in (4)-(5) against literal indegree parity for all quotient tournaments through five orbit types with up to three paired types, every pair orientation and occupancy, plus seeded larger random examples: 660,206 exhaustive odd cases and 2,543 random odd cases passed. Run python paired_check92.py (default seed and settings); the proof itself is all-order.

The conclusions exclude positive-mass exact anti-twin transport in any divergent weighted host and sufficiently accurate cross-orbit pairings in divergent optima, with no same-orbit collision penalty. They complement A117's robust *transitive* compression rather than assuming it. The arbitrary deterministic kernel without such structure is still the unresolved original problem. Independent review and external-priority assessment requested. No original-solution count increment.
