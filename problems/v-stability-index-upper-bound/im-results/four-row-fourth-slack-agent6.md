# Four-row fourth-slack exclusion and stronger coupled single-strip bound (Agent 6, 2026-12-10)

## Theorems

Use the notation of [multi-intermediate blocker mass](multi-blocker-mass-agent6.md) and [exact three-slack exclusion](exact-three-slack-agent6.md). For an arbitrary-support two-mixed Artinian equigenerated monomial ideal with exactly four active coordinates, every socle at positive power

$$ k\ge R_c+\max(0,Q-15) $$

has a pure-generator lift. In particular lift holds from Rc if Q<=15, improving the previous Q<=14 frontier by one power. The E=4 obstruction is excluded: the only remaining local geometry is covered by **2305 exact integer Farkas certificates**, with no bound on degree, common order, or signed phase. The analytical reduction to these finite linear systems is below. This is a pure-lift theorem, not the unrestricted vstab<=R conjecture.

In every active dimension n>=4 (m=n-2), the single-strip configurations necessarily have slack E>=6. More generally, orient a single-strip configuration so all intermediates lie in the right strip. If the second-coordinate remainder overrun epsilon<=1, then its slack must satisfy the stronger coupled mass inequality

$$ 8mQ<(4m+2+E-\mathbf 1_{\delta>0})^2. \tag{S2} $$

Here Q is the smaller relative order even after exchanging axes, and delta,epsilon are the two count-gap overruns in this orientation. The square-root saving in this part of the single-strip sector grows with leading coefficient sqrt(8m), versus sqrt(4m) in (S) of the previous note. For epsilon>=2 retain (S) and the unsquared singleBudget inequality. All results are author-level; independent mathematical review and scoped priority check pending. No new original problem or solution count.

## 1. Coupled single-strip mass, including one-sided overruns

Recall normalized weights u_i,v_i and residuals rho_i, divided by d, with nonnegative weights summing to one in each column. At every selected minimal blocker both counts are positive, rho_i+u_i<1 and rho_i+v_i<1. Extreme gaps C=X-delta,D=Y-epsilon, where X,Y are multiples of the corresponding relative orders and Xu_i-Yv_i is integral for each row. Both delta,epsilon vanish or both are positive. Write A_i=c_i(L)-c_i(W) and w_i=Xu_i-Yv_i. The residual identity is

rho_i(W)=rho_i(L)+delta*u_i-epsilon*v_i+z_i,  z_i=-A_i-w_i integral.

Since rho_i(L)+u_i<1 and rho_i(W)>=0, we have z_i>=-max(delta-1,0). If epsilon<=1, then z_i<=0: otherwise rho_i(W)+v_i>=1. Thus

A_i-max(delta-1,0) <= Yv_i-Xu_i <= A_i.

Let M be the first intermediate and j its exceptional row, with first/second gaps p=S-s_M and r=t_M-t to W. Write B_j=q_j-c_j(W)>=0 and B=sum B_i over all intermediates. Since c_j(L)<=q_j, the upper endpoint inequality gives Yv_j-Xu_j<=B_j. From rho_j(M)=rho_j(W)+p*u_j-r*v_j+B_j+1 and the no-drop bound at M,

(r-1)v_j>p*u_j+B_j.

Consequently pY<(r-1)X: the reverse inequality, multiplied by v_j and combined with Yv_j<=Xu_j+B_j and p<=X, contradicts the preceding strict inequality.

Let i be the row exceptional at L. The prior vertical meet budget gave

(r+1)v_i-p*u_i<r-2m-B+1,
A_i=D-2m-1-eta-B.

Multiply the first strict inequality by Y and use pY<(r-1)X, u_i>=0 and the lower endpoint inequality. This gives

(r+1)(A_i-max(delta-1,0)) < Y(r-2m-B+1).

Substitute D=Y-epsilon and put chi=1 if delta>0, else 0. Rearrangement yields

Y(2m+B)<(r+1)(2m+1+eta+B+epsilon+delta-chi).

The strip budget eta+delta+epsilon+r<=2m+E implies

Y(2m+B)<(r+1)(4m+1+E-r+B-chi).

Since Y>=Q>=4m+3+E>r+1, B>=0 can be dropped, obtaining

2mQ<(r+1)(4m+1+E-r-chi).

The square of the difference of the two factors on the right is nonnegative, so four times the product is at most (4m+2+E-chi)^2. This proves (S2).

For E<=5 and m>=3, (S) is impossible: after substituting Q>=4m+3+E, the excess of the left over the right is at least 7m^2-8m-32>0. For m=2 and E<=5 with epsilon<=1, (S2) is impossible because 16(11+E)>=(10+E)^2 (indeed strict for E=0,...,5). If m=2 and epsilon>=2, the unsquared singleBudget inequality

mQ+(r-m)epsilon <= r(3m+1+E-r)+m-1

implies r^2-(5+E)r+17+2E<=0, impossible for 0<=E<=5 by completing the square (discriminant E^2+2E-43<0). Hence every single strip has E>=6.

## 2. No E=4 mixed double overrun

Both strips nonempty. Let (p,r) be the first adjacent count gap, (s,q) the last: first coordinates increase and second decrease. Each component is at least 2. The strip budget gives p+q<=8-delta-epsilon. The strict slope lemmas from the prior notes yield rX<(p-1)Y if delta<=1 and sY<(q-1)X if epsilon<=1.

For delta=epsilon=1, p+q<=6 makes (p-1)(q-1)<=4, contradicting r*s>=4 and the strict product inequality. If delta+epsilon>=4, p=q=2 is the only possible sum; but each intermediate must lie strictly outside the count triangle based on L,W, which requires pD>rC and qC>sD. These conflict at p=q=2.

If delta+epsilon=3, exchange and reverse columns and blocker order if necessary to arrange delta=1,epsilon=2. Then p+q<=5. The pair (2,2) is impossible by triangle exclusion. At (p,q)=(2,3) the first strict slope gives 2(C+1)<D+2, or 2C<D, whereas the second triangle inequality gives D<3C/2. At (3,2) it gives 2(C+1)<2(D+2), hence C<=D by integrality; the second triangle inequality gives C>D. Thus E=4 can have only exact gaps.

## 3. Finite exact four-row reduction

For four rows, there are precisely two intermediates. A mixed strip therefore has four ordered blockers L,M,N,W, labels ordered accordingly. Translate count coordinates so L=(0,0), then

M=(p,-r), N=(C-s,-D+q), W=(C,-D).

Here the two middle step gaps C-p-s and D-r-q are also >=2. Since the gaps are exact, Xu-Yv=Cu-Dv is integral in every normalized row, and rho(L)=rho(W). We have p+q<=8, eta<=8-p-q, strict rC<(p-1)D and sD<(q-1)C. Exchanging columns and reversing blocker order permits p<=q and r<=s when p=q. Set B_L=q_M-c_M(L), B_R=q_N-c_N(W). By the adjacent meet budgets, 0<=B_L<=p-2 and 0<=B_R<=q-2. Put H_actual=5+eta+B_L+B_R<=H=1+eta+p+q.

The endpoint cap mass identity on the two right rows gives

C(u_W+u_N)-D(v_W+v_N)=C-H_actual.

The no-drop condition at N implies (q-1)v_N>s*u_N. Also p*u_W<p-1: the first horizontal meet budget p-1 has at least one unit spent on M's exceptional row, so W's cap drop is <=p-2; the residual identity gives p*u_W<drop+1. The coefficient C-Ds/(q-1)>0 by the strict slope. Since u_W+u_N<=1 and v_W>=0,

C-H_actual < C*u_W+(C-Ds/(q-1))*u_N
 <= C-[Ds/(q-1)]*(1-u_W)
 < C-Ds/[p(q-1)].

Hence D<Hp(q-1)/s, and by exchange C<Hq(p-1)/r. Both C,D>=Q>=15. These bounds depend only on E=4, not on d, g, P or Q. They give the 2305 cases enumerated by the companion [FourRowE4Certificate6.py](../sims/FourRowE4Certificate6.py).

For clarity the LP variables and inequalities are all necessary, rather than a heuristic model of capacities. For each of the four rows let u_i,v_i,rho_i(L) be real normalized quantities, and for each blocker or adjacent coordinatewise meet let A_i(h)=q_i+1-c_i(h). At the blocker whose label is i, A_i=0; all other blocker and meet A_i>=1. We relax integrality of A_i, so infeasibility proves the integer case too. Normalize column sums to one and require 0<=u_i,v_i,rho_i(L)<=1. At every point h=(x,y) relative to L, the residual identity is

rho_i(h)=rho_i(L)-x*u_i-y*v_i+A_i(L)-A_i(h).

At a blocker require 0<=rho_i(h), rho_i(h)+u_i<=1, rho_i(h)+v_i<=1 (weakening strict inequalities); at a meet require 0<=rho_i(h)<=1. The optional common slack variable tau>=0 records that all original strict inequalities hold with a positive margin, but even tau=0 is infeasible. The signed endpoint equality is C*u_i-D*v_i=A_i(L)-A_i(W). The ordinary meet has cap no greater than either endpoint, so its A_i is at least both endpoint values. If an adjacent pair has positive coordinate gaps p',r', its meet satisfies sum_i(A_i(meet)-A_i(earlier))<=r'-1 and sum_i(A_i(meet)-A_i(later))<=p'-1. The gain equality at a blocker gives

sum_i A_i(h)=k+n-|h_absolute|=C-3-eta-x-y.

Finally A_M(L)<=p-1, A_N(W)<=q-1. There are no artificial upper bounds on cap deficits. Every blocked socle thus supplies a feasible point of one of these systems.

The companion program writes each system as integer Ax<=b. It searches for nonnegative multipliers y via SciPy/HiGHS, but never trusts floating-point solver status as proof. It rationalizes candidate multipliers and checks by **exact Python integer arithmetic** that all selected weights are positive, y^T A=0 columnwise and y^T b<0. If rational reconstruction fails it solves on the candidate support exactly with SymPy, then checks again. A search failure or invalid certificate aborts. Each accepted certificate proves the contradiction 0<=y^T b<0 directly. This proves infeasibility even for the relaxed real systems. Run with Python 3, SciPy, NumPy (and SymPy only if needed for exact fallback). Local run:

| p,q,r,s,eta | exact certificates |
|---|---:|
| 2,6,2,2,0 | 42 |
| 3,4,2,2,0 | 139 |
| 3,4,2,2,1 | 195 |
| 3,5,2,2,0 | 549 |
| 3,5,2,3,0 | 110 |
| 3,5,3,2,0 | 148 |
| 4,4,2,2,0 | 839 |
| 4,4,2,3,0 | 247 |
| 4,4,2,4,0 | 36 |
| Total | 2305 |

These are exact rational certificates produced and verified locally, not a degree-limited census of ideals or a floating-point infeasibility claim. The proof does not claim that the full commutative-algebra reduction has been formalized in Lean. Combined with the preceding analytic exclusions of E<=3, this excludes complete blocking in four active rows unless E>=5, which proves the stated threshold.

## 4. Further frontier

The no-drop identities at consecutive blockers yield a useful independent geometry refinement. If adjacent gaps entering and leaving an intermediate blocker are (p_i,r_i) and (p_{i+1},r_{i+1}), respectively, its exceptional row satisfies

(p_i-1)u_i>r_i*v_i,  (r_{i+1}-1)v_i>p_{i+1}*u_i.

In particular both weights in that row are positive, and

(p_i-1)(r_{i+1}-1)>r_i*p_{i+1}.

Thus slopes r_i/p_i strictly increase along the entire blocker sequence, regardless of supports. This should improve the mixed-strip dimension bound and permit a uniform higher-row extension. The four-row argument above does not by itself prove it. The actual-R sharp v-stability frontier remains open. Pointwise generator-lift failure at R in three rows (A33) is not contradicted.
