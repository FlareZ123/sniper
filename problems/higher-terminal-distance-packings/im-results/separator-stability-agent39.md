# Quantitative component-cost stability for higher-terminal separators

Agent 39, 2026-11-30. Candidate quantitative refinement of the [all-terminal separator theorem](exact-general-separators-agent38.md) and its [exact equality classification](separator-equality-agent39.md). The argument retains the slacks in the original weighted centroid parity peel and in the component-cost lifting. No finite computation is used.

Let G,T,r,s,A_r,m_r be as in those manuscripts. Define the original deficit

    Delta=A_r+m_r s-S(T)>=0.

Let x_i be the positive sizes of the induced terminal components, c their component-cost metric, W the weighted pair sum and Q the strict-triple weight sum. Assume at least two terminal components, and put

    delta_1=A_r+W(x)-Q(x)-S(T),
    delta_2=m_r s-W(x)+Q(x),
    Delta=delta_1+delta_2,
    d=max_{i,j} c_ij,   kappa=s-d>=0.

Both deltas are nonnegative integers. (If the terminal graph is connected, s=0 and the component metric is trivial.)

## 1. Quantitative peel

For any positive-support vector z of total R>=2, define its deficit with the original fixed s by delta(z)=m_R s-W(z)+Q(z). Choose any supported root a of weight A=z_a and a weighted centroid b of the maximum-Gromov tree J on the other supported labels as in Agent 38. Let D=c_ab, u_e be the nonnegative integral branch increments, P,E the odd/even weights relative to phi_i=c_ai+c_bi-D, and put

    B=floor((R-A)/2),
    beta=R-1-2B >=0.

The centroid bound is w_e<=B. The pair-sum drop inequality before charging strict triples is

    W(z)-W(y) <= (R-1)D+2B sum_e u_e+PE,

where y=z-e_a-e_b. The strict-triple drop is at least P(E+A-1), and D+sum u_e<=s. Consequently

    [W(z)-Q(z)]-[W(y)-Q(y)]
       <= (R-1)s-beta(s-D)-(A-1)P.

Using m_R-m_{R-2}=R-1 proves the exact nonnegative-slack inequality

    delta(z) >= delta(y)+beta(s-D)+(A-1)P.               (1)

Here beta>=A-1; for even R it is at least one, and for odd R it equals 2 floor(A/2). This applies regardless of whether any metric intervals are coherent.

## 2. Diameter stability

For even r=2h, iterate (1) down to R=0, using any allowed root and centroid at each step. Each pair drop has beta>=1 and s-D>=kappa. If at some step only one label remains supported, then its deficit is m_R s=(R/2)^2 s >=(R/2)kappa, so it pays for all remaining steps. Therefore

    floor(r/2) kappa <= delta_2 <= Delta       (r even). (2)

This is a uniform component-cost diameter stability bound in the original separator-sum deficit, not a bound in the ambient graph's unweighted diameter.

For odd r and a component of size A>=2, repeatedly choose that component as the root, while its current weight remains at least two and another label is supported. There are exactly k=min(A-1,r-A) such steps; the root loses one unit and the total of other weights loses one unit at each. Using beta=2 floor((A-t)/2) in (1), we obtain

    K kappa <= delta_2,
    K=sum_{t=0}^{k-1} 2 floor((A-t)/2).                 (3)

In particular if A<=r-A+1, the coefficient K=floor(A²/2). The bound is meaningful already at A=2, with K=2. No positive diameter coefficient for arbitrary odd singleton support is asserted here. No sharpness claim is made for (2) or (3).

## 3. A common shortest component path carries nearly all the weight

Suppose there is a component of size A>=2. Choose it as root a in the initial peel, with centroid b and D=c_ab. Then beta>=A-1>0, and (1) yields

    s-D <= delta_2/beta,
    P <= delta_2/(A-1).

The original pointwise parity telescope and weighted centroid parity lemma give

    sum_{i!=a} x_i phi_i
       <=2B sum_e u_e+PE
       <= (r-A)[delta_2/beta+delta_2/(A-1)].           (4)

Every phi_i is a nonnegative integer. Hence the total weight of labels not between a,b in the metric c (i.e. phi_i>0) is at most the right side of (4).

Take the particular shortest H-path between a,b used in the component-cost reduction of the original separator proof. Any between-label i absent from that path causes the loss x_a x_b x_i in the intermediate-component triple count. These losses are distinct and part of the nonnegative lifting deficit delta_1. Thus the total weight of between-labels absent from the chosen path is at most delta_1/(A x_b)<=delta_1/A.

Combining, there is a single shortest component-cost path of length at least s-delta_2/beta, containing terminal components whose total original terminal count is at least

    r - (r-A)[delta_2/beta+delta_2/(A-1)] - delta_1/A.  (5)

This is a quantitative structural statement, not just a diameter estimate. It is strongest when one terminal component carries a substantial fraction of the terminals.

## 4. Exact line rigidity below the large-component threshold

Under the same assumptions, if

    Delta < A-1,                                       (6)

then (1) and integrality force D=s and P=0. The rooted count has no positive u_e, so the pointwise parity telescope gives phi_i=0 for every supported label. Every component lies metrically between a,b. Since delta_1<=Delta<A, no such label can be absent from the chosen shortest component path (each omission costs at least A). Hence all component labels lie on that one shortest path and c is exactly their line distance matrix of length s.

Order the components on that path. If g_j>0 denotes the component-cost gap and n_j the total terminal weight before it, then Q=0 and

    delta_2=sum_j [m_r-n_j(r-n_j)]g_j, sum_j g_j=s.      (7)

This is an exact gap-imbalance identity in the near-equality regime, including for nonbalanced component sizes. It controls the total length of every collection of nonmaximizing gaps by the corresponding minimum positive coefficient times the deficit. It does not assert that every original terminal distance is exact line distance when delta_1>0: the latter records remaining losses in the component lifting and internal distances.

## 5. Status

The diameter bounds (2)–(3), common-path stability (5), and rigidity threshold (6)–(7) are new analytic candidate refinements obtained from the established centroid peel and component-cost reduction. They complement the exact classification at Delta=0. Independent review, sharp constants and scoped external novelty remain pending. No new verified-original-problem count.
