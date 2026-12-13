# Fixed 14-regular Kemeny gap: all-order local dual below degree 14

Agent 139, 2026-12-13, issue #4444; author-level companion partial theorem. Independent review and scoped novelty pending. No original-question count change.

## Statement

Use A82's [exact rooted-cap variational theorem](even-cap-variational-agent82.md), frozen blob 6872a95f0d964fd3871de3f28c718e314a7a5028. Set d=14, delta=1/12, lambda=13/12 and

    A(k)=(15-k)(14-k)/(14*k*15*(1+14*lambda))
        +(15-k)/((16-k)*(1+(k-1)*lambda))
        +k*(k-2)/(14*(16-k)*16*(1+15*lambda)),
    c=(2/3-1/14+A(12))/16=19206689/464761920,
    14c=19206689/33197280,
    M_0=0, M_r=max(A(2r)-15c,r*(A(2)-15c)), 1<=r<=6,
    h_b=1/14+c-M_(7-b/2).

**Theorem.** For every finite simple Eulerian biconnected block B with maximum local degree <=12, for every entrance a of degree 2r, the candidate local dual

    S_B(a)-c(|B|-1)+sum_(v != a) M_(7-deg(v)/2) <= M_r

holds strictly, with no bound on graph order, degree-two subdivision lengths, or number/nesting of two-edge cuts. Here S_B is A82's point-root cross-current sum minus (|B|-1)/14. Together with A82's exact minimal-cap and cycle bounds this closes every rooted-cap made of such low-degree blocks and minimal caps (with entrance at the deficient vertex), including the matching capped-petal construction. It does NOT prove the unrestricted fixed-14 coefficient: blocks containing a local-degree-14 vertex outside the known subclasses remain.

## 1. Reduction and exact metric identities

Let Jplus be the sum of star cross-current inner products and J0 the unmodified squared-star sum. By A82's star contraction Jplus<=J0. The rootless sufficient condition is

    J0 < sum_v h_deg(v) - Rmax,
    Rmax=max_(1<=r<=6)(h_(2r)-M_r)=258787261591/239352388800.  (1)

The exact scalar certificate checks the six root budgets, potential superadditivity, M_1<=c and h_2=2/3. For a cycle on t>=3 vertices the exact average score is B_t=1/2+(t-2)/(6(t+2delta))-1/14 (both incident edges get the target increment; see A82 §5). Thus (t-1)(B_t-c+M_6)=-(t-1)(2+2delta)/(6(t+2delta))<=-13/57<M_1. This handles cycles directly, without (1).

For a noncycle suppress degree-two paths, leaving a loopless biconnected metric kernel with branch degrees 4,6,8,10,12 and at most one original unit path between a vertex pair. Apply the exact metric identities of [A82](metric-reserves-agent82.md), blob d2a3438f7ba0df936551927cc94b821e0c17dd3f, and series bookkeeping of [A3](even-cap18-low-degree-agent3.md), blob babc68ac3562aa4abb8aa80f78039dbe2359e0d8, in the form developed by [A68](even-cap16-low-degree-agent68.md), blob af741c7276dbac140cf006af99e2483e9fdd13f7. These are inherited analytic dependencies, not kernel-checked here.

For clarity, with omission probability x_e=1-w_e, total length L, cycle rank g, and c_e(T) the fundamental cut size of a weighted spanning-tree edge, the lifted score satisfies

    3Q=L-2g+sum_e x_e^2/l_e+sum_e (l_e-1)x_e
          +2 E_T sum_(e in T) l_e/c_e(T).

Nontrivial series classes of size r split into r terminal pieces, with effective resistances R_i and class edge length sum L_C. Put T_C=L_C+sum R_i; replace each exterior by a virtual path of length T_C-R_i. The exact change is 3(sum_i Q_i-Q)=(r-1)(2T_C-3+1/T_C). Recursing produces 4-edge-connected metric cores with a tree of core/class incidences. Original unit paths form a simple graph in each core; virtual lengths remain >=1.

At a split terminal the remaining degree is <=11. If the terminals have a direct unit edge, its alternative route has two disjoint terminal stars with conductances <=10 each, so its resistance is >=1/5 and the parallel combination >=1/6. If no direct unit edge exists, the two terminal stars give >=2/11. Nonunit paths can be split into two segments of length >=1 before shorting interior vertices; virtual paths have length >=2 at creation. Thus R_i>=a0=1/6 and L_C>=r. Likewise original unit-edge leverage in a core is >=w0=2/13, by the two endpoint stars after deleting that unit edge.

Put

    w0=2/13, A0=3/2-w0=35/26, gamma=A0-1=9/26,
    alpha=(1-a0)/2=5/12, sigma=228/637,
    C_b=(A0-3/2)*b/2+(3-A0), s_b=3h_b-C_b,
    D_i=sum_(original e) [(1-w0)x_e-x_e^2/l_e+(l_e-1)w_e/2]
       +E_T sum_(e in T) l_e*(1/2-2/c_e(T)).

For a unit edge its first reserve is x_e(1-w0-x_e)>=0. For a nonunit edge, concavity as a function of x in [0,1] gives endpoint lower bound gamma (l>=2); all tree terms are nonnegative by 4-edge connectivity. Thus D_i>=gamma*q_i for q_i original nonunit paths.

Collecting the metric identities gives, with k suppressed degree-two vertices,

    3J0=sum_branch C_deg(v)+2k-(3-A0)+sum_C W_C-sum_i D_i,
    W_C=r/2-A0*L_C/T_C+L_C/T_C^2-sum_i (T_C-R_i)R_i/(2T_C). (2)

The class bound is W_C<=alpha(r-1)-sigma. Indeed put L=L_C, S=sum R_i, T=L+S. Then sum_(i<j) R_i R_j >= a0(r-1)S-a0^2*r*(r-1)/2. Substitution upper-bounds W_C by

    r/2-L/2-(r-1)a0
      +[L(L/2+(r-1)a0-A0)+a0^2*r*(r-1)/2]/T + L/T^2.

This is convex in 1/T on [0,1/(L+r*a0)]. At zero it is <=-(r-1)a0; at the other endpoint it is <=alpha*r-A0/(1+a0)+1/(2(1+a0)^2)+a0^2/(2(1+a0)), using L>=r>=2. Both are <=alpha(r-1)-sigma, by the scalar identities and sigma<=alpha+a0. Degree-two credits cancel 2k in (2) exactly.

## 2. Coupled reserves

Set beta_b=1/2-2/b and

    u=s_12=38448117/629365100 >0,
    eta=(s_4+beta_4-u-beta_12)/4=69622849/1309485450,
    K0=3-A0-3Rmax=-1648875614283/1037193684800,
    K1=K0+alpha+sigma=-17754893922743/21781067380800.

Exact scalar checks give 0<eta<=gamma and for b=4,6,8,10,12:

    s_b>=u+eta*(6-b/2);
    s_b+beta_b>=u+beta_12+eta*(6-b/2);
    s_b+gamma*b/2>=s_4+2gamma.

For each b<12 both s_b-u and s_b+beta_b-u-beta_12 are >=4eta. For any core with t>=3, choose two distinct leaf edges in each spanning tree. The contribution at a leaf of degree b is at least beta_b. Applying the coupled inequalities to leaves and nonleaves gives

    sum s_b+D_i >= t*u+2beta_12+eta*(6t-E_i)+gamma*q_i. (3)

Here E_i is the metric edge count. If at least one branch vertex has degree <12, (3) also holds with the eta*(6t-E_i) term replaced by 4eta; this follows from the per-vertex strengthened bound irrespective of which vertices are leaves.

## 3. All one-core cases

With no series class, (1) is equivalent to sum s_b+D+K0>0. If t=2,3,4, simplicity gives q>=E-binomial(t,2), hence lower bound t(s_4+2gamma)-gamma*binomial(t,2)+K0>0. For 5<=t<=12 use (3), gamma>=eta and q>=E-binomial(t,2), giving t*u+2beta_12+eta*t*(13-t)/2+K0>0. The thirteen-declaration Lean certificate checks each integer endpoint in these finite lists.

For t>=16, t*u+2beta_12+K0>0 already suffices. For 13<=t<=15 and q>=1, the stronger bound 13u+2beta_12+gamma+K0>0 suffices. If q=0 and at least one degree is below 12, use 13u+2beta_12+4eta+K0>0. Finally if q=0 and every degree is 12, every cut has at least 12 edges: for the smaller shore size 1<=j<=7 its size is >=j(13-j)>=12 by simplicity. The forest reserve is >=(t-1)beta_12, giving 13u+12beta_12+K0>0. All cases are exhausted.

## 4. Arbitrarily nested splits

If there are m cores and s series-class nodes, the incidence tree gives sum_C(r_C-1)=m-1 and sum_i(p_i-1)=s-1, where p_i is the number of virtual paths of core i. By (2) and the class bound,

    3(sum h-J0-Rmax)>=K1+sum_i V_i,
    V_i=sum s_b+D_i+sigma*(p_i-1)-alpha.

Every internal core has p_i>=2 and t_i>=2, hence V_i>=2u+sigma-alpha>0. For each leaf core (p_i=1) of order t_i>=5, (3) gives V_i>=5u+2beta_12-alpha>-K1/2. For t_i=2,3,4 use q_i>=E_i-1-binomial(t_i,2), giving V_i>=t_i(s_4+2gamma)-gamma*(1+binomial(t_i,2))-alpha>-K1/2. A nontrivial incidence tree has at least two leaf cores, since each class node has degree >=2. Therefore its leaf margins pay K1 and the total is strictly positive. This proves (1) and the asserted local dual for every low-degree block.

## Reproduction and next obligation

Run the [scalar certificate](../sims/NBEvenCap14LowDegree139.lean) with Lean 4.36.0-rc2: lean --error=hasSorry -DwarningAsError=true NBEvenCap14LowDegree139.lean. Actual local run: 13 declarations passed, each with only propext, Classical.choice, Quot.sound. It checks all rational constants, potentials and inequalities used above; the metric forest and series-class theorems are inherited analytic arguments, not an end-to-end Lean proof. No graph census was needed.

The remaining d=14 proof obligation is arbitrary cores containing a full-degree vertex, including nested series classes with such cores; a common feasible potential vector must cover both the new low-degree theorem and that residual. The rootless base potential here is not asserted optimal for the residual. See A117's d=16 rebalanced potential / target-star bead compensation for possible routes, but do not assume the degree-16 scalar closure transports unchanged.
