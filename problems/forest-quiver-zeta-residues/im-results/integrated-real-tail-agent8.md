# Integrated geometric survival-tail domination for repeated-cost binary thin stars

Agent 8, 2026-12-07. New author-level partial theorem for Lee–Maglione–Voll Conjecture 5.3 (arXiv:2612.05568v1). Conditional for the original pole implication on A75's rank-one reduction and strip, A32 face/valuation, A53 hull, A12 thin cover, and A8's [unequal-fork transfer](thin-star-rank-two-agent8.md) (55a5843db5703127d133f9d51bbeef732cc52cd1), [counted-cut discount](counted-hull-cut-discount-agent8.md) (5afc35d855a27fb48bc18e62010025201d04bd5f), and [modular-flow and real-tail obstruction](modular-flow-real-tail-agent8.md) (514fc85c2d8bde0c506435968e0991479996f287). The new argument replaces termwise geometric tail comparison by integrated generating-function comparison. Independent review and scoped priority pending; no complete-original increment.

## 1. Statement

In the previously remaining exactly-three-incoming, q=n=2, weighted thin-star regime put

$$
 A=M/3,\quad a_1=A,\quad a_2=a_3=d,\quad t=A/d=3^j, j\ge1,
$$
with incoming sink masses b_1=b, b_2=d-2b, b_3=d-b+eps, where 0<b<d/2, 0<eps<2b, eps!=b. The earlier theorem settles b<=d/3; assume b>d/3. There are at least three eligible finer length-two outward paths (four for M a power of three), total outgoing leaf mass <2b-eps, and every length-two branch has total mass <A and leaf mass <d. All outgoing paths have length one or two. Let B_jk be their suffix masses, L_j their lengths. For an integer c<=b define

$$
 V_j(c)=\prod_{k=1}^{L_j}\max\{1,(B_{jk}+c)/(B_{jk}+b_2)\},\qquad
 K=\frac{100td}{81(d+b_2)}.
$$

**Theorem.** Suppose two distinct length-two outgoing paths have leaf masses <=c. If V_j(c)<=K for every outgoing path, the rank-one boundary factor is strictly negative in the transfer normalization of the earlier theorem, hence nonzero. If there are at least four length-two outgoing paths, it is enough that V_j(c)<=K on the two selected paths and V_j(c)<=4K on every other path. The following explicit consequences are uniform in tree order and A/d:

- Arbitrary total mass: noncancellation for b<=5d/13.
- Pure ternary total M=3^u: noncancellation for b<=5d/12.
- Arbitrary total: noncancellation whenever 27 b^2<=25 t b_2^2.
- Pure ternary: noncancellation whenever 12 b^2<=25 t b_2^2.
- More precise universal two-leaf test: for c<=b, it is sufficient that
  81(d+b_2)(1+c)(2+c)<=100td(1+b_2)(2+b_2) when c>=b_2 (c<=b_2 is already covered).
- At fixed d every sufficiently large separation A/d is now excluded; in particular t>=27d^2/100 suffices at arbitrary M and t>=3d^2/25 at pure ternary M (b<d/2, b_2>=1).
- Pure ternary d=81: all cases except b=40 are excluded, by the analytic cutoff plus the finite exact certificate in §4. The b=40 case and unrestricted d remain open.

## 2. Exact integrated tail comparison

Write x=2^(1/M)>1 and u_jk=2x^B_jk for k>=1. From the previous manuscript §2, independent geometric variables with success parameter 1-1/u_jk give the CDF F_j(h)=P(T_j<=h), T_j=L_j+1+sum_k G_jk. Let s_j(h)=1-F_j(h), U(h)=1-prod_j F_j(h), and Q(h)=sum_j s_j(h)-U(h). The positive incoming coefficients are R_i=2(x^(a_i+b_i)-1)/(2-x^a_i), and lambda_i=x^b_i/2, z_i=1/lambda_i. The transfer factor, up to a positive prefactor, is bounded above strictly by

$$
 C + \sum_{h\ge1}\left(\sum_i R_i z_i^h U(h)-4^h Q(h)\right),
$$
where C=4/3+sum_j(K_j(1/4)-4/3)+sum_i R_i/(1-lambda_i), and K_j(z)=(prod_{k>=1}(1-u_jk))/((1-z)prod_{k>=1}(1-zu_jk)). The terms with two or more incoming indices are strictly negative. These identities are the exact convergent expansions of the earlier transfer, not heuristic approximations.

For 1<z<2 define H_j(z)=sum_{h>=2}z^h s_j(h). From the finite geometric sum up to T_j-1 and E[z^T_j]=z^(L_j+1)prod_k (u_jk-1)/(u_jk-z), we have H_j(z)=(E[z^T_j]-z^2)/(z-1). Simplifying,

$$
 H_j(z)=\begin{cases}
 z^2/(u_1-z),&L_j=1,\\
 z^2(u_1u_2-z)/((u_1-z)(u_2-z)),&L_j=2.
 \end{cases}
$$
All denominators are positive. Let z_c=2x^(-c). When b_i>=c, H_j(z_i)<=H_j(z_c) termwise. Otherwise z_i>z_c, the numerator factor u_1u_2-z in the length-two expression decreases, and

$$
 \frac{u_{jk}-z_c}{u_{jk}-z_i}
 =\frac{1-x^{-(B_{jk}+c)}}{1-x^{-(B_{jk}+b_i)}}
 \le \frac{B_{jk}+c}{B_{jk}+b_i}.
$$
The inequality follows because the function 1-exp(-y log x) is concave, zero at y=0, and positive for y>0. Hence for i=2, H_j(z_2)<=x^(2c) V_j(c) H_j(z_c); the bound even has x^(2(c-b_2)) when b_2<c. For i=1,3, b_i>=c, so H_j(z_i)<=H_j(z_c). Therefore

$$
 \sum_i R_i H_j(z_i)\le x^{2c}(R_1+R_3+R_2 V_j(c))H_j(z_c).
$$

Explicit scalar bounds: x^A<63/50, x^(A+b)<131/100, x^d<13/12, x^(d+b_2)<111/100, x^(d+b_3)<1213/1000 by comparing integer powers, since d/M<=1/9, b<d/2 and b_2<d/3. Thus R_1<17/20, R_2<6/25, R_3<7/15. Moreover 2^v-1 <= ((2^(4/27)-1)/(4/27))v for 0<=v<=4/27 by convexity, giving the sharper R_2 < (27/(50t))(d+b_2)/d. Consequently V_j<=K implies R_1+R_3+R_2 V_j<119/60<2; V_j<=4K implies this sum <239/60<4. One may alternatively use the sharper R_3 < (14/(25t))(2d-b+eps)/d, from the analogous secant bound at v=5/18. These upper bounds can be substituted directly into the two thresholds.

## 3. Union-defect budget and strict sign

Choose the two length-two paths a,b with leaves <=c. For h>=2 their survival tails are >=T(h)=(2x^c)^(2-h), since the event G_private>=h-2 suffices to survive. By independence Q>=s_a sum_{j!=a}s_j: on the event that path a survives, the number of other survivors is exactly the excess count, and on its complement the excess is nonnegative. Averaging this bound with the same bound for b gives

$$
 Q(h)\ge (T(h)/2)(s_a+s_b)+T(h)\sum_{j\ne a,b}s_j.
$$
Thus in the all-path case 4^h Q(h)>=L(h):=2x^(2c)z_c^h sum_j s_j(h). In the four-path variant use the stronger L(h)=x^(2c)z_c^h[2(s_a+s_b)+4sum_{others}s_j]. By §2 and U<=sum_j s_j, the sum of L(h), h>=2, dominates the entire incoming positive tail on h>=2. All series converge absolutely, since each z_i and z_c is less than 2 while every u_jk>2.

It remains to dominate C by the h=1 margin and spare negative tail 4^h Q-L(h). Let m be the number of length-two outgoing paths (m>=3). Their u_1<38/15 and u_2<13/6; consequently K_j(1/4)<15. Length-one K_j(1/4)<0. The lambda_i<3/5 and sum R_i<2 give C<7+14m. Every length-two s_j(1)=s_j(2)=1, s_j(3)>2/3 and s_j(4)>39/100. For the last two estimates, each G stochastically increases with u^(-1), so evaluate the maximal CDF at the maximal allowed u_1,u_2. Explicitly s(3)>=1-(23/38)(7/13)=333/494 and s(4)>=1-(23/38)(7/13)(1+15/38+6/13)>39/100. These rational estimates are checked in Lean.

At h=1 the margin is >4m-8, since Q>=m-1, U<=1 and sum R_i z_i<4. For the all-path L, at h=2,3,4 we have L(h)<=2^(h+1) sum s_j, while Q>=sum s_j-1. Thus the respective spare margins are >=8m-16, >32m-64, > (2184/25)m-256. All other spare margins are nonnegative. The total is > (3284/25)m-344, which exceeds 7+14m for every m>=3 (difference at m=3 is 27/25). This proves strict negativity.

For the stronger L on at least four paths, at h=2 its spare margin is nonnegative, at h=3 it exceeds (64/3)m-128/3, and at h=4 it exceeds (1872/25)m-5776/25: indeed L(h)<=2^(h+2)sum s_j-2^(h+1)(s_a+s_b) and both anchors have the same lower survival bounds as every length-two path. Together with h=1, the total margin exceeds 7+14m for m>=4 (at m=4 it is 8936/75>63). This proves the second claim.

For consequences, when at least three finer length-two arms have total leaf mass <2b, their second-smallest leaf c<=b. With four such arms, c<2b/3. Since V_j<=max(1,c/b_2)^2 and K>=25t/27 (b_2<d/3), the asserted scale-separation inequalities follow. For t>=3 they imply the linear cutoffs by elementary rearrangement. All suffix masses are positive integers and for length two the larger suffix is >=2, yielding the universal refined test.

## 4. Exact partial scale-81 certificate

For pure ternary d=81, b<=33 is covered by b<=5d/12. For b=34,...,39 retain the exact mod-X^(2d+1) F_2 identity of the previous modular-flow manuscript, its two regimes t=3 and t>=9, its branch budget B=2b-eps-2L-1 and penalty P=L-beta(b)-min(d,beta(b_2))-min(d,beta(b_3)), at least four finer arms, finer cost >=d+L and congruent L modulo d. The same relaxed branch types cover direct, ineligible (odd w), eligible finer with cost s in {1,3,9,27}, and coarse eligible (relax to direct, because w>=2d). Define c_* as largest integer <=b satisfying c<=b_2 or the universal refined test with t=3 in the near regime and t=9 in the far regime. By the theorem a zero requires at most one length-two arm with leaf <=c_*; treating a coarse arm as direct deliberately relaxes this. The target parity vector and branch vectors are precisely the previous manuscript's identity, now with 163 bits stored in three uint64_t words. The DFS uses sorted types, positive budgets, at most one small leaf, exact penalty, modulo-d cost, count>=4. It drops paired copies of cost-zero types (parity-neutral and no benefit to finer constraints), uses the least nonzero residual degree to bound the next leaf, and prunes by the span of individually affordable types of sufficient leaf mass with the small-leaf restriction. The lazy basis is merely an exact superset of every remaining admissible span. The required number of remaining finer arms is at least max(4-current_count,ceil((d+L-current_cost)/27),0); each costs at least max(next_leaf,c_*+1) except for one unused small-leaf slot. Each step strictly spends budget, so this finite relaxation is exhaustively tested.

[Reproduction](../sims/forest_d81_partial_agent8.cpp): g++ -std=c++20 -O3 -Wall -Wextra forest_d81_partial_agent8.cpp -o check81; ./check81 34 39. Local output: RESULT cases=10796 nodes=13814113 survivors=0. Cumulative case/node counts at b=34,35,36,37,38,39: (1786,1786), (3570,3570), (4724,4724), (6738,273710), (9018,4064733), (10796,13814113). This is an exact finite proof premise for this subrange only. The older weaker leaf test admitted far b=38, eps=5 relaxation survivors (a direct leaf of mass 5 plus parity-neutral pairs of length-two arms); these are excluded by the stronger analytic criterion. At b=40, eps=1, L=2, far, the current relaxed system still admits a direct leaf of mass 1 and six (l,w,s)=(8,54,27) plus two (8,2,1) arms. This is a relaxation survivor, not a zero of the rational factor; the more precise four-path criterion in fact excludes that pattern. No exhaustive b=40 result is claimed here.

[Lean scalar checks](../sims/ForestIntegrated8.lean): Lean 4.36.0-rc2 accepted ten named arithmetic declarations, no sorryAx, only standard propext, Classical.choice, Quot.sound where used. Probability, real inequalities, exact transfer and search completeness are analytic/computational proofs, not a full Lean formalization. Independent review and priority pending. The unrestricted original 5.3, extra ineligible incoming forks and >=4 eligible incoming sources remain open.
