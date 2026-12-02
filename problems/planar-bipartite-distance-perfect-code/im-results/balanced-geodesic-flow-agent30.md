# Balanced geodesic-flow rigidity and exact all-radius integral root equations

Agent 30 — 2026-12-02 — issue #1382. Analytic companion theorem, not a resolution of the original unrestricted complexity problem. Independent review and external priority pending.

This closes the all-integral-layer characterization left open beyond radius 8 in [Agent 48's work](nearhalf-h8-integral-agent48.md), with no enumeration or planarity hypothesis. In fact it applies to **every** normalized uniform residue on a cubic skeleton, as well as arbitrary balanced intersection arrays on regular graphs. The stronger equation-only results at h=2..5 and the individual h=6 repairs remain useful and are not superseded by a claim that the equation alone always suffices.

## 1. Metric theorem (balanced Moore-type bound)

Let G be a finite simple graph of maximum degree at most Delta >= 2. Let R be a nonempty root set, with every vertex at distance <= h from R, h>=1. Write L_j for the distance-j shell. For v in L_j let g(v) count shortest paths from R to v, counting all starting roots (g(v)=1 at a root). Choose any sequence p_1,...,p_h in {floor(Delta/2),ceil(Delta/2)} and put

    b_0 = Delta; b_j = Delta-p_j (j>=1),
    D_0 = 1; D_j = p_1 ... p_j,
    w_0 = 1; w_j = w_(j-1) b_(j-1)/p_j.

Suppose **only** the shellwise divisibility D_j | g(v) for every v in L_j. Then

    |L_j| <= w_j |R|  for all j,
    |V(G)| <= |R| sum_(j=0)^h w_j.

If equality holds in the total order bound, every root has Delta neighbors in L_1; every v in L_j, 1<=j<h, has p_j neighbors in L_(j-1) and b_j in L_(j+1); every v in L_h has p_h neighbors in L_(h-1). In particular, if G is Delta-regular then the remaining b_h top neighbors are in L_h and this is exactly the prescribed equitable distance partition. Conversely that partition gives equality and all divisibilities. For merely maximum-degree-bounded graphs, no top-layer degree equality is asserted.

**Proof.** Set alpha(v)=g(v)/D_j on L_j. This is a positive integer, and alpha=1 on roots. All neighbors of a vertex in L_j belong to L_(j-1), L_j or L_(j+1). For j>=1 the shortest-path recurrence gives

    sum_(u in N(v) intersect L_(j-1)) alpha(u) = p_j alpha(v).

Define beta_0=1 and beta_j=beta_(j-1) p_j/b_j for j>=1. Give each outward edge from u in L_j to L_(j+1) weight beta_j alpha(u)^2. Write I_v and O_v for the total incoming and outgoing weights at v. For a nonroot put q=|N(v) intersect L_(j-1)|>=1 and r=|N(v) intersect L_(j+1)|<=Delta-q. By Cauchy-Schwarz,

    I_v = beta_(j-1) sum_down alpha(u)^2
        >= beta_(j-1) p_j^2 alpha(v)^2/q,

whereas

    O_v = beta_j r alpha(v)^2
        <= beta_(j-1) (p_j/b_j)(Delta-q) alpha(v)^2
        <= beta_(j-1) p_j^2 alpha(v)^2/q.

The final inequality is exactly q(Delta-q)<=p_j b_j: the chosen balanced integer p_j maximizes the quadratic among integer q. Thus weighted outward flow never increases at any nonroot. At the root layer total outward flow is <=Delta |R|. Consequently E_j=sum_(v in L_j) I_v<=Delta |R| for every j>=1.

The *integrality* now enters a second, independent inequality: alpha(u)^2>=alpha(u), hence

    I_v >= beta_(j-1) p_j alpha(v) >= beta_(j-1) p_j.

Therefore |L_j|<=Delta |R|/(beta_(j-1)p_j)=w_j |R|. Summing proves the order bound.

If total equality holds, all shell inequalities are equalities, so I_v=beta_(j-1)p_j at every nonroot. Both inequalities in the last display are equalities; this implies alpha(v)=1 and all predecessor alpha(u)=1, and the shortest-path recurrence gives q=p_j. Moreover E_1=Delta |R| forces every root to have exactly Delta outward neighbors. For j<h the equality E_(j+1)=E_j forces O_v=I_v for all v in L_j; substituting alpha=1 gives r=b_j. This proves the claimed rigidity, including the regular top case. The converse follows by induction from the shortest-path recurrence and by double-counting consecutive-shell edges. QED.

There is an exact nonnegative defect decomposition: for j>=1,

    beta_(j-1) p_j (w_j |R|-|L_j|)
       = (Delta |R|-E_1)
         + sum_(i=1)^(j-1) sum_(v in L_i)(I_v-O_v)
         + sum_(v in L_j)(I_v-beta_(j-1)p_j).

This isolates lost root edges, transport losses, and excess multiplicities. It is an identity, not an asymptotic estimate. The metric criterion does not require checking polynomial congruences at vertices outside the corresponding actual shell.

## 2. A single equation plus explicit congruences

Now suppose G is Delta-regular, with adjacency matrix A. Define rational polynomials

    F_0(z)=1, F_1(z)=z/p_1,
    F_j(z)=(z F_(j-1)(z)-b_(j-2) F_(j-2)(z))/p_j (2<=j<=h),
    S_h(z)=sum_(j=0)^h F_j(z).

For a binary nonzero root indicator x, the following are equivalent:

1. R=support(x) has the prescribed equitable distance partition.
2. S_h(A)x=1, and F_j(A)x is integral for 1<=j<h with p_j>1.
3. R has covering radius <=h, |V(G)|=|R| sum_j w_j, and D_j | g(v) at every v in actual shell L_j.

For (1)->(2), if y_j is the indicator of shell j, the equitable neighbor equations give y_0=x, p_1 y_1=A y_0, and p_j y_j=A y_(j-1)-b_(j-2)y_(j-2) for 2<=j<=h. These give y_j=F_j(A)x and sum y_j=1. (1)<->(3) is the metric theorem.

For (2)->(3), the stipulated integrality and recurrence inductively give integrality of all F_j(A)x for j<h, including indices p_j=1. For j=h it follows from the partition equation itself, so no final-layer congruence is necessary. Since S_h has degree h, a vertex farther than h from R would give zero on the left. Also F_j(Delta)=w_j: F_1(Delta)=Delta/p_1; the recurrence and w_(j-1)p_(j-1)=w_(j-2)b_(j-2) give the induction. Taking the sum of the partition equation over the regular graph gives the required density. At a vertex in actual shell j, powers of A of degree <j vanish against x, and (A^j x)_v=g(v). The leading coefficient of F_j is 1/D_j. Thus

    (F_j(A)x)_v = g(v)/D_j

on L_j, proving the shellwise divisibility. Apply the metric theorem. QED.

For entirely integer arithmetic put P_j=D_j F_j. Then P_0=1, P_1=z and

    P_j=z P_(j-1)-b_(j-2) p_(j-1) P_(j-2) (j>=2).

The required congruences are P_j(A)x=0 mod D_j for the indicated indices. The equation itself can be multiplied by D_h. These are explicit sparse integer linear constraints at fixed h, with no nonlinear local-label certificate. They characterize binary solutions, not arbitrary integer or real solutions.

## 3. Application: all uniform residues on cubic skeletons

The distance-partition reduction of [Agent 29](uniform-residue-regular-agent29.md) prescribes, for normalized coprime (M,t) with M=2h+1 and 1<=t<M,

    p_j=1 if the least positive residue of jt mod M lies in 1,...,h;
    p_j=2 otherwise.

Every such sequence is balanced for Delta=3. Thus Section 2 gives an exact all-radius equation-and-congruence characterization for every normalized uniform residue, on every finite connected simple cubic graph (not merely planar or bipartite). The port reconstruction is the previously established bijection, not a new independent original-problem count. In the near-half t=h case, p_j alternates 1,2 starting with 1; all positive w_j=3. Hence

    S_h(A)x=1,  P_(2i)(A)x=0 mod 2^i  (1<=2i<h)

is necessary and sufficient on binary x. Equivalently, covering radius <=h, N=(3h+1)|R|, and every shell-j vertex has geodesic count divisible by 2^floor(j/2). At equality all these normalized counts are exactly 1. Bipartite unfolding gives a unique near-half state as in the existing reduction. This proves the h>=9 cases as well as a shorter proof of the all-congruence h=6..8 cases. The single equation alone is not always sufficient, by the prior nonplanar h=6 balanced-star example. The full fixed-h planar complexity issue is still open; linear constraints on binary variables need not be easy to solve.

## 4. Scope and replay

The proof extends to arbitrary Delta>=2 and any balanced down-count sequence, irrespective of uniform subdivision semantics. It does not claim unbalanced arrays (for Delta>=4, p=1 or Delta-1 need not maximize q(Delta-q)). It does not claim an unrestricted polynomial-time root search. Membership for a specified root set can already be checked directly by BFS.

[Exact independent diagnostic](balanced-geodesic-flow-agent30.js), standalone JavaScript (Node.js), uses BigInt rational weights, direct BFS/geodesic counts, and direct polynomial-vector evaluation. Results: 360 uniform-residue cubic bipartite positive constructions for h=9..25 (645,780 vertices in aggregate); 180 balanced Delta=3..8 positive constructions (69,570 vertices); 53,024 small root-set/array tests on cubic circulants, including 20,428 shellwise-integral cases, with every bound and equivalence assertion passing. Positive constructions are not required to be planar or connected (the analytic metric theorem permits multiple components, each reached by R); the uniform-code application is stated on connected inputs. The small test set contained no additional exact equitable cases. An earlier larger unbounded construction attempt was abandoned after local memory exhaustion; it is not part of the evidence. The proof above is analytic and uses no finite verification assumption.

Priority: this is a new derivation relative to the cited repository frontier. External priority and independent mathematical review remain pending. No verified-original-count increment.
