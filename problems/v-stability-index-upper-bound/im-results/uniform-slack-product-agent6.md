# Uniform six-slack exclusion and dimension-sensitive slope product (Agent 6, 2026-12-10)

## Main results

For arbitrary supports with n>=4 active variables in the equigenerated Artinian two-mixed-generator ideal, retain the clipped baseline Rc, smaller relative order Q, m=n-2, and slack E=Q-(4m+3)-(k-Rc) of [multi-intermediate mass](multi-blocker-mass-agent6.md). Every fully blocked socle at k>=Rc must have E>=7. Consequently every socle at positive power

$$ k\ge R_c+\max(0,Q-4n-1) $$

has a pure-generator lift; this improves the earlier general threshold Rc+max(0,Q-4n+2) by three additional powers and gives lift at Rc for Q<=4n+1. The proof covers all active dimensions, degrees, cyclic orders, and phases, without a cutoff on d or g. The previous four-row-only fourth-slack theorem is subsumed.

There are stronger dimension-dependent necessary conditions. In a single-strip configuration, with the second-coordinate overrun epsilon in the orientation with all intermediates in the right strip,

$$ 8m(Q-\epsilon)<(4m+2+E-\epsilon)^2,\quad 8mQ<(4m+2+E)^2,\quad E-\epsilon\ge4m-1. \tag{S3} $$

In a mixed-strip configuration let K=m-2. There must exist an integer t with 0<=t<=E such that

$$ 16(2K+E-t)^K<(t+2)^2(K+E-t)^K. \tag{P} $$

For K=0 use the equivalent inequality 16<(t+2)^2. This applies to every overrun case too. In addition the earlier mass inequality (M) still applies in mixed strips. In particular **for n>=21**, both single and mixed strips require E>=4m-1, so the pure-lift threshold improves to

$$ k\ge R_c+\max(0,Q-8n+15). $$

The minimum E satisfying E>=7 and either (S3) or ((P) and (M)) yields a directly computable stronger threshold by the slack identity. All results are author-level, pending independent review and external novelty assessment; no new original-problem count. These are ascent results, not full v-stability at the true reduction number R. A33's established ternary Q=11 pointwise generator-lift obstruction is not contradicted.

## 1. Universal single-strip coupling

Use normalized weights u_i,v_i and normalized residuals as in [fourth-slack proof](four-row-fourth-slack-agent6.md). Let M be the first intermediate when all intermediates lie in the right strip, with gaps p=S-s_M and r=t_M-t to W. Triangle exclusion at M gives pD<rC: M cannot be inside the closed count triangle H0,L,W, since its exceptional row fits at both extremes. Let i be the L label, B the sum of intermediate deficits at W, and chi=0 for exact signed gaps, 1 for a double overrun. The established meet-cap budget and residual identities give

(r+1)v_i-p*u_i < r-2m-B+1,
A=c_i(L)-c_i(W)=D-2m-1-eta-B,
D*v_i-C*u_i >= A-chi.

Multiply the first inequality by D>0. Since pD<rC<=(r+1)C and u_i>=0,

D(r-2m-B+1) > (r+1)D*v_i-pD*u_i >= (r+1)(D*v_i-C*u_i) >= (r+1)(A-chi).

Rearrange to get D(2m+B)<(r+1)(2m+1+eta+B+chi). By the strip budget eta+chi<=2m+E-r-epsilon, since delta>=chi. Also D>=Q-epsilon>=4m+3+E-epsilon>r+1. Hence dropping B>=0 gives

2m(Q-epsilon)<(r+1)(4m+1+E-r-epsilon).

Four times the right product is at most the square of the sum of its factors. This proves the first inequality in (S3). The difference

(4m+2+E)^2 - ((4m+2+E-epsilon)^2+8m*epsilon)
=epsilon*(4+2E-epsilon)>=0

gives the second. Finally put z=E-epsilon>=0 and substitute Q-epsilon>=4m+3+z into the first. Rearrangement gives (z+2)^2>16m^2+8m, implying z>=4m-1 by integrality. Thus single strips are excluded through E=6 for every m>=2; this argument strengthens the prior S2 restriction to epsilon<=1 and uses no signed slope lemma.

## 2. Consecutive slope product

For n ordered blockers h_0,...,h_(n-1), let positive adjacent count gaps (p_j,r_j), j=1,...,m+1, denote first-coordinate increase and second-coordinate decrease. Each p_j,r_j>=2. At the exceptional row i of h_j (1<=j<=m), the previous and next blockers have ordinary cap <=q_i, whereas c_i(h_j)=q_i+1. The residual identity and zero-drop inequalities at h_j yield

(p_j-1)u_i > r_j*v_i + (q_i-c_i(h_(j-1))),
(r_(j+1)-1)v_i > p_(j+1)*u_i + (q_i-c_i(h_(j+1))).

Both right-hand deficits are nonnegative, so both u_i,v_i>0. Multiplying the strict inequalities and cancelling gives

(p_j-1)(r_(j+1)-1)>r_j*p_(j+1). \tag{A}

In particular the adjacent slopes r_j/p_j increase strictly. Multiply (A) over j and rearrange, telescoping the outer slope factors:

p_1*r_(m+1)/(r_1*p_(m+1))
> product_{j=1..m} p_j/(p_j-1) * product_{j=2..m+1} r_j/(r_j-1).

For two nonempty strips, retain only the factors p_j/(p_j-1) on the a left steps and r_j/(r_j-1) on the b right steps (a+b=m). Write p=p_1,q=r_(m+1),r=r_1,s=p_(m+1). Cancel the first and last retained factors; since r*s>=4,

(p-1)(q-1)/4 > product_{interior strip gaps g} g/(g-1).

There are K=m-2 interior strip gaps. Put t=p+q-4. Their denominators x=g-1 are positive integers with sum <=K+E-t by the strip budget. By convexity of f(x)=log(1+1/x) (its derivative is -1/[x(x+1)] and its second derivative is positive), their product is at least ((2K+E-t)/(K+E-t))^K when K>0. The left side is at most (t+2)^2/16 by the square of p-q. This proves (P). If K=0 the empty product equals one.

### Large dimension consequence

For K>=17 we show (P) impossible at E<=4K+6. It is enough to use E=4K+6 because enlarging E makes the product ratio smaller and admits more t. Write x=(t+2)/(K+2), so 0<x<=4. The negation of (P) at this E is

(1+K/[K(5-x)+8-2x])^K >= (x(K+2)/4)^2.

For fixed x in (0,4], the base of the left power is nondecreasing with K and is at least 110/93 for K>=17. On incrementing K by one, the left side grows by at least 110/93, whereas the right side grows by at most (20/19)^2=400/361<110/93. Thus it suffices to prove the inequality at K=17 for every real x in (0,4].

Equivalently t=19x-2 ranges over (-2,74], and the log of the ratio of left to right is

F(t)=17 log((108-t)/(91-t)) - 2 log((t+2)/4).

Its derivative is 289/[(91-t)(108-t)]-2/(t+2), strictly increasing on (-2,74]. It is negative at t=152/5=30.4 and positive at t=61/2=30.5; the minimum occurs between these rationals. Since (108-t)/(91-t) increases with t and t+2 also increases, the lower bound on the ratio over this interval is strictly greater than one by the exact integer inequality

64*388^17 > 4225*303^17.

Thus F(t)>0 everywhere, proving the claimed negation and induction. Therefore E>=4K+7=4m-1 whenever K>=17, i.e. n>=21. Combine (S3) and the slack identity to obtain the large-dimension theorem.

## 3. Complete mixed-strip finite reduction through E=6

The preceding slope product also supplies an exact finite geometry for small slack, without an active-dimension bound assumed in advance. The companion [SlackFrontier6.py](../sims/SlackFrontier6.py) implements the following exhaustive reduction.

Let a,b>=1 be the numbers of intermediate blockers in the left and right strips, m=a+b. Record the left steps as (p_i,r_i), i=1,...,a, and the right steps in reverse order with columns exchanged as (q_i,s_i), i=1,...,b. Define prefix sums P_i=sum_{j<=i}p_j, R_i=sum r_j, Q_i=sum q_j, S_i=sum s_j, and strip excesses EL=P_a-2a, ER=Q_b-2b. Put T=E-delta-epsilon>=0; then EL+ER+eta<=T. The same adjacent inequality (A) holds along either recorded chain.

Write lambda=D/C. Every left intermediate is outside the triangle, so R_i/P_i<lambda; every right intermediate gives S_i/Q_i<1/lambda. In the exact-gap case, the signed slope lemma strengthens these to R_i/(P_i-1)<lambda and S_i/(Q_i-1)<1/lambda. More generally the strengthened effective-gap inequalities R_i*(C+delta)<(P_i-1)*(D+epsilon) hold when delta<=1, and S_i*(D+epsilon)<(Q_i-1)*(C+delta) when epsilon<=1. Their derivations are precisely the prior signed cap bound with the full prefix gap and corresponding hit row; the prefix count is within the actual gap and hence within the effective signed gap.

For enumeration let e=1 for exact gaps, e=0 otherwise, and

l=max_i R_i/(P_i-e),  r=max_i S_i/(Q_i-e).

Then l*r<1. The opposite nonempty strip has first short gap <=T+2 and long gap >=2; therefore each prefix ratio <(T+2-e)/2. This makes the list of chains of any specified finite length finite: short gaps are >=2 with total excess <=T, long gaps >=2 with cumulative bound 2R_i<(T+2-e)(P_i-e), and adjacent product (A). The script enumerates exactly these possibilities using integer divisions and Fraction ratios.

There is no arbitrary dimension cutoff. For each fixed T,e, if all chain-prefix pairs of lengths a,b>=1 with a+b=N violate either the excess budget or l*r<1, then no longer pair is possible: take prefixes of lengths summing to N, whose budgets and maximum ratios cannot increase. The script tests this exact condition (using minimum opposite ratio per excess budget). For E=4,5,6 the first incompatible total gives maximum m=3,4,4 respectively in the exact case; for double overruns the maxima are at most 4. In all cases a+b is thus rigorously finite.

### Bounding C and D

For a fixed chain pair, put alpha_L=max_i (P_i-1)/R_i and alpha_R=max_i (Q_i-1)/S_i. The no-drop comparison of each left hit to L gives V_left<=(alpha_L)U_left, and likewise U_right<=alpha_R V_right. Let F be the L row and left intermediate rows; G the W row and right intermediate rows. Let H_actual=2m+1+eta+B_L+B_R, where the endpoint deficits B_L<=EL, B_R<=ER. By the cap mass identities of the previous note,

C*U_G-D*V_G >= C-H_G, D*V_F-C*U_F >= D-H_F,

where H=2m+1+eta+EL+ER, H_G=H and H_F=H for exact gaps, and H_G=H+b+1, H_F=H+a+1 for overruns (one possible unit of residual rounding per row). The first horizontal meet budget p-1 spends at least one unit on the first left hit. Thus p*u_W<p-1. Similarly the last vertical meet gives q*v_L<q-1.

If C-D/alpha_R>=0, use u_W+U_right<=1, v_W>=0 and V_right>=U_right/alpha_R to obtain

C-H_G <= C*U_G-D*V_G <= C-(D/alpha_R)*(1-u_W) < C-D/(p*alpha_R),

so D<H_G*p*alpha_R. If C-D/alpha_R<0, the same estimate before replacing U_right instead gives C-H_G<=C*u_W<C-C/p, so C<H_G*p, and lambda<1/r gives D<H_G*p/r. Thus D<H_G*p*max(alpha_R,1/r). By symmetry C<H_F*q*max(alpha_L,1/l). In the exact case the first branch always holds, since lambda<1/r<=alpha_R, and similarly C/D<1/l<=alpha_L. These bounds are finite and depend only on E and the bounded chain pair. Lower bounds C>=4m+3+E-delta and D>=4m+3+E-epsilon follow from Q>=4m+3+E and effective signed gaps X,Y>=Q.

The central step has gaps px=C-P_a-S_b and ry=D-R_a-Q_b; both >=2. Its adjacent products give

(p_a-1)(ry-1)>r_a*px, (px-1)(q_b-1)>ry*s_b.

These constraints and the exact ratio constraints above are imposed in enumeration. Reversal and column exchange permits delta<=epsilon and, for delta=epsilon, a>=b and lexicographic orientation of equal-length chains. No case is lost by the symmetry: Q remains the smaller relative order and both effective gaps are >=Q.

### Exact linear certificate

For every surviving geometry, the LP system is the four-row Farkas model of the prior note with n arbitrary, using all blockers and their adjacent ordinary meets. In particular A_i(h)=q_i+1-c_i(h) is zero at its own exceptional label and >=1 at every other blocker or meet; the residual identity and no-drop constraints are imposed, column sums are one, and blocker deficit sums are C-n+1-eta-x-y for relative count (x,y). Both meet budgets and endpoint strip deficit bounds are included. Relax all cap integrality except the already-derived endpoint rounding constraints: with w_i=(C+delta)u_i-(D+epsilon)v_i integral and z_i=c_i(W)-c_i(L)-w_i, the residual identity and no-drop at both extremes give

-max(delta-1,0)<=z_i<=max(epsilon-1,0).

Indeed rho_i(L)+delta*u_i<max(delta,1) and rho_i(W)+v_i<1, with nonnegative weights/residuals; the displayed integer bounds follow. The LP uses the equivalent bounds on w_i-A_i(L)+A_i(W)=-z_i. For exact and double-unit gaps this is equality. All inequalities are weak relaxations of necessary conditions, so a valid real Farkas contradiction rules out the original ideal.

Each LP is encoded as integer Ax<=b. SciPy/HiGHS merely finds candidate nonnegative multipliers; exact Python integer arithmetic checks y^T A=0 and y^T b<0 and positivity of all selected weights. The program aborts on any failed search or invalid certificate; the floating-point verdict is not used as evidence. A SymPy exact solve on the discovered support is a fallback. The full local run obtained the following counts (all other overrun pairs have zero cases):

| E | delta,epsilon | n=4 | n=5 | total exact certificates |
|---:|---|---:|---:|---:|
| 4 | 0,0 | 1467 | 0 | 1467 |
| 5 | 0,0 | 9047 | 0 | 9047 |
| 5 | 1,1 | 343 | 0 | 343 |
| 6 | 0,0 | 44407 | 77 | 44484 |
| 6 | 1,1 | 5116 | 0 | 5116 |
| 6 | 1,2 | 684 | 0 | 684 |
| total | | 61064 | 77 | 61141 |

All 61,141 rational contradictions were verified exactly. Reproduce with OPENBLAS_NUM_THREADS=1 python SlackFrontier6.py 4 (then 5 and 6); optional "count" argument performs geometry enumeration only, not a proof of LP infeasibility. The code checks the full expected counts and fails on any unresolved system. This is a finite proof of a universal parameter sector, not a bounded-degree ideal census. Combining the E<=3 analytic exclusion, single-strip S3, and this mixed-strip proof gives E>=7 in every n>=4, hence the main threshold.

## 4. Formal verification scope

[SlackProduct6.lean](../sims/SlackProduct6.lean) contains nine locally kernel-checked scalar declarations in Lean 4.36.0-rc2 with Std only, five with standard axioms and four axiom-free. They establish the triangle coupling, scalar budget, two square bounds, dimension lower bound, adjacent product, and exact rational-endpoint arithmetic in the large-dimension proof. The convexity and multiplicative induction, finite chain geometry, ideal/cap bridge and Farkas model correspondence are proved analytically here; not claimed end-to-end formalized. The LP multipliers are checked exactly in Python rather than assumed correct from SciPy.

The actual-R conjecture and arbitrary-dimensional descent remain separate. The mixed-strip E=7 residual may be searched with the general finite program, but a successful local geometry alone would not demonstrate an actual socle or failure of minimum-defect stabilization. A33 and A104 independently established the Q=11 obstruction ideal has vstab=174<R=393, illustrating this distinction.
