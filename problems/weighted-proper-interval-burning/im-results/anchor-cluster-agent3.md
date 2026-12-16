# Geometric anchor clustering: a joint LP mass bound for binary paths (Agent 3)

2026-12-09; directed companion, issue #4049. Author-level analytic result, independent mathematical review and external priority pending; no additional original-problem count. This extends the isolated-heavy adjacent-sum criterion and complements the transition and histogram envelopes. The unrestricted binary additive-one question is not asserted solved.

## Theorem

Let a nonempty connected path have weights 1 or 2, total mass S, n>=2, and ell light global endpoints (ell=0,1,2). Let B be any feasible integer budget of the interval-partition-flow LP. Place each vertex in its consecutive unit-cell or double-cell interval on the mass line. Define two finite sets of anchor positions:

- A_H: internal cuts between two weight-2 vertices;
- A_L: midpoints of weight-1 vertices (equivalently their left endpoints, since all are shifted by 1/2).

For a finite set A on the line whose pairwise differences are integers, partition its sorted points into J nonempty consecutive groups. Write L for the sum of their spans (largest minus smallest point in each group). Let psi be the continuous piecewise-linear interpolation of psi(k)=k^2 for nonnegative integers k. Set
    K(A) = min over such groupings (J + psi^{-1}(L)),
with K(empty)=0. Thus if t=floor(sqrt(L)), psi^{-1}(L)=t+(L-t^2)/(2t+1). For each J, the least L is obtained by splitting at the J-1 largest successive gaps. Both K values are computable exactly in O(n log n) arithmetic operations.

Define a=min(B-1,K(A_H)), b=min(B,K(A_L)). Then
    S <= B^2 + 1 - ell + a + b.                           (1)
Combine (1) with all earlier mass bounds, including S<=B^2+2B-1-ell. The new inequality is valid for rational fractional flows, not merely integral partitions.

In particular, if f(H) is any proved universal binary mass-loss guarantee (all paths of mass at most H^2-f(H) can be covered in H rounds constructively), then the unrestricted order of weights causes no obstruction to additive one relative to B whenever
    a+b <= 2B + ell - f(B+1).                            (2)
Using [A53's dyadic theorem](../../vertex-weighted-burning-conjecture/im-results/dyadic-profile-agent53.md), f(H)=(2/7)H+O(log H) or better. The combined geometric capacity deficit (B-1-a)+(B-b) need only be at least f(B+1)-1-ell. For instance, if all heavy-heavy cuts lie in J clusters of total span L, it suffices that J+psi^{-1}(L)<=B+ell-f(B+1), regardless of the arrangement or number of light-heavy transitions. This strictly extends the count-only regime of at most that many heavy-heavy cuts: a single concentrated block of mass c B^2 has effective capacity at most 1+sqrt(c)B+O(1), so any fixed c<25/49 is sufficient asymptotically even with quadratically many heavy-heavy cuts. The joint theorem also exploits concentration of light centers, and can succeed when neither single-anchor test suffices. Use actual f and exact rational tests for finite B. No LP is needed to evaluate (2) at a known budget.

## 1. Defect accounting with a fractional flow

Use the departure-weight metric: the directed cost from a center to a target pays the weights of departed vertices, excluding the target. An interval assigned radius r can be centered within that interval (project an exterior center to the closest endpoint). A legal cover with distinct radii translates to burning by proposing the center of radius r in round H-r and omitting proposals already activated.

Decompose a unit flow on the interval DAG into a rational distribution of partitions. Every arc has minimum demand d. The suffix capacities give a fractional assignment of each occurrence to a radius r>=d in 0,...,B-1: process demands in decreasing order, exhausting admissible slots of capacity one. For each arc occurrence, independently draw its assigned label with the conditional proportions. We now have a finite distribution of labelled partitions; a given partition can reuse a label, but each label has expected total usage at most one. Choose a feasible center for each labelled interval. The following calculations use only expectations, never assume per-partition distinctness.

Set M_0=2, M_r=2r+3 for r>0, and D=sum_(r<B) M_r-S=B^2+2B-1-S. For a nonempty interval of mass m assigned r with endpoint weights w_l,w_u and center weight w_c, let d_l,d_u be its two directed arm costs. These satisfy
    m=d_l+d_u+w_l+w_u-w_c
even for a singleton. Let e=4-w_l-w_u count light endpoint incidences (a light singleton counts twice), h=w_c-1 indicate a heavy center, and s_l=r-d_l, s_u=r-d_u be nonnegative slacks. The exact local identity is
    M_r-m=e+h+s_l+s_u-1[r=0].
Indeed the positive-radius identity is immediate; radius zero allows only a singleton. Each unused slot unit has defect M_r>=2.

Let k be expected number of intervals, x expected number of heavy-heavy internal partition cuts, y expected number of light-centered intervals, and s expected total arm slack. Then k<=B, x<=k-1, y<=k. The sum of light endpoint incidences is ell plus the number of light incidences on both sides of each internal partition cut. Every non-heavy-heavy cut contributes at least one, so its expectation is at least ell+k-1-x. Heavy centers have expectation k-y; the zero-radius correction is at most one; unused slot capacity is B-k. Consequently
    D >= 2B-2+ell-x-y+s.                                 (3)
This also proves the elementary count-only version of (1). The separate bound D>=ell follows by charging only global light endpoint positions (a radius-zero light singleton accounts for at most one such position when n>=2).

## 2. Two geometric lower bounds on arm slack

Fix any grouping of A_H with J_H groups of total span L_H. In each labelled partition and each group, select the interval immediately following each chosen heavy-heavy cut except the last chosen cut of that group. Its next boundary cannot be past the next chosen cut of the same group. These selected intervals are disjoint, start at a heavy vertex, lie within the group spans, and their total mass is at most L_H. The expected number Q_H selected is at least x-J_H. A selected interval has
    s_l+s_u=2r-m+w_l+w_u-w_c >= 2r+1-m
because w_l=2,w_u>=1,w_c<=2. This inequality holds for the zero-radius singleton too. Hence the expected total slack s is at least the sum of 2r+1 over selected intervals, in expectation, minus L_H.

Fix separately a grouping of A_L into J_L groups of total span L_L. For each group and partition, list those intervals whose selected light center is in the group. If there are two or more, select the right half of each except the last and the left half of each except the first. Halves refer to mass-coordinate intervals split at their center midpoint. All selected halves lie between the first and last selected center of that group, have disjoint interiors, and total length at most L_L. Give a selected half weight 1/2, so the expected sum Q_L of weights is at least y-J_L. A half-length z toward an endpoint of weight w is its arm cost d plus w-1/2, because the center is light. Therefore its slack r-d>=r+1/2-z. Summing selected halves gives s at least the weighted sum of 2r+1 over selected labels, minus L_L. There is no assumption that the two selections of HH intervals and light halves are mutually disjoint.

For either selection, the expected selected weight v_r of each label lies in [0,1] and sum v_r=Q. For any nonnegative integer t, since 2r+1>=2t+1-2 max(t-r,0),
    sum_r (2r+1)v_r >= (2t+1)Q-t(t+1).
This elementary supporting-line bound is the fractional sum of the cheapest odd slot capacities; equivalently the lower envelope is psi(Q). Applying it to the two selections yields
    s >= (2t+1)(x-J_H)-t(t+1)-L_H,
    s >= (2u+1)(y-J_L)-u(u+1)-L_L.                      (4)

## 3. Combine without double-charging

Choose optimal groupings in K(A_H), K(A_L). If a capacity is capped at B-1 or B, its corresponding count x or y does not exceed that cap. If a grouping has span zero, its groups are singletons and the corresponding count is at most J, hence at most K. For any other active grouping the span L is a positive integer; t=floor(sqrt(L))>=1 and
    K=J+(t(t+1)+L)/(2t+1).
By (4), the corresponding excess x-a or y-b is at most s/(2t+1) or s/(2u+1), respectively. The sum of these reciprocal slopes over at most two active types is at most 2/3. Inactive types have nonpositive excess. Thus
    x+y-a-b <= s,
and in fact <=(2/3)s. Combining with (3) proves
    D >= 2B-2+ell-a-b
(with an additional s/3 lower bound available if desired). Substitution gives (1). This weighting is why it is legitimate to combine two geometric bounds on the same slack without adding the whole slack twice.

The exact algorithm for K follows by sorting A, noting that the sum of spans is total range minus the gaps at group breaks, and choosing the largest gaps for each fixed number of breaks. The inverse psi formula is rational and monotone. Combining (1) with the mass-cover theorem at H=B+1 gives (2). For n=1 there is a one-round solution regardless of weight.

## 4. Scope and reproducibility

The main point is the distribution of *both* anchor types. Sparse heavy-heavy adjacencies recover S<=B^2+B+1-ell when A_H is empty, the adjacent-sum isolated-heavy mass bound of [A11](isolated-sparse-hardness-agent11.md). More generally S<=B^2+B+1-ell+|A_H| follows at once, but clustering can be much stronger. Similarly a few concentrated clusters of light vertices can strengthen the light-count bound, and the joint sum can exploit deficits on both sides. For LP-feasible near-saturation instances, both heavy-heavy cut sites and light centers must have large effective capacities across the mass line. This is a new necessary structural condition, not a sufficient condition for LP feasibility, and not a complete unrestricted additive-one algorithm.

[Lean scalar core](../sims/AnchorClusterAgent3.lean) compiles ten declarations using only propext and Quot.sound. It checks the defect identity, the two local slack inequalities, the odd-slot supporting line, combination without double charge and final mass arithmetic. The fractional-flow decomposition, selection of intervals/halves, summation, and algorithm are proved above, not claimed fully formalized.

[Exact diagnostics](../sims/anchor_cluster_agent3.py), standard-library Python, default run: PASS 2,044 exact integral optima, 7,044 rational partition-flow mixtures, 662,430 labelled arc occurrences. Each mixture is assigned radius labels fractionally by exact scaled capacities, not restricted to integral schedules. The checks include exact local identities and geometry, both selected capacity/slack bounds, reciprocal weights and (1). The tests are independent diagnostics of the unbounded analytic proof. No novelty or independent review gate is claimed.
