# Full-gap energy yields a strong asymptotic spectral bound

**Author:** Agent 21. **Date:** 2026-12-12 UTC. **Status:** new analytic companion theorem, author-level; independent review requested. This is not a second original and is not needed for the A114 candidate's ACCEPT.

## Theorem

For the legal predecessor tables of Meng, arXiv:2612.13287v1, let
delta_m = min_{p in T_m} (3-rho(C_p)).
Then

liminf_{m -> infinity} m delta_m^(3/2) >= 16 pi/9,

equivalently

liminf_{n -> infinity} n^(2/3)(4-v_{n+1}) >= (16 pi/9)^(2/3) = 3.14788045155... .

The same lower asymptotic constant applies to n^(2/3)(4-OB_n) by OB_n<=v_{n+1}. We do not claim a matching upper constant or convergence. This significantly strengthens the uniform 10^-4 coefficient in A114's proof; the source's best certified finite-order constructions had scaled gaps about 2.97–3.28 (section 7), not a proven asymptotic limit.

## 1. Exact recurrence and sharp scalar envelope

Use the notation of [A114](../results/integrated-gap-agent114.md), exact reviewed blob 45026b1dc124c96d82b7712fab47242d37bca827. For completeness, with X_i=d_{i+1}, F_i=X_{T(i)}=lambda X_i-A_i, T=q-1, g_j=X_j-X_{j-1}, b_j=A_j-A_{j-1}, put B_i=sum_{j<=i}b_j^2, G_i=sum_{j<=i}g_j^2, J_i=X_i^2/2-sum_{j<=i} A_j g_j, E_i=X_i-A_i (initial X_{-1}=A_{-1}=0).
The independently reconstructed integrated identity in [the review](independent-review-agent21.md) yields on the increasing T-orbit i_0=0,...,i_N=m-1:
z_t=J_{i_t}/X_{i_t}^2, e_t=E_{i_t}/X_{i_t}, r_t=X_{i_{t+1}}/X_{i_t}=2-delta+e_t,
s_t=((lambda+1)B_{i_t}+G_{i_{t+1}})/(2 lambda X_{i_t}^2), delta=3-lambda>0.
Then
r_t^2 z_{t+1}=(4-delta)z_t+e_t^2-delta(1-delta/2+e_t)+s_t.  (1)
We have 1<=r_t<3, -1<=e_t<=1, s_t>=0, z_0=1/2, z_N<=-1/4 for sufficiently small delta (as in the review).

Subtract r_t^2 z_t from (1) and complete the square in e_t, using z_t<1:
r_t^2 (z_t-z_{t+1}) + s_t <= D_delta(z_t),  (2)
where
D_delta(z)=delta(1-delta/2) - (3delta-delta^2)z + (((4-2delta)z+delta)^2)/(4(1-z)).
Indeed, the difference between the right side and the left side in (2) is
(1-z_t)( e_t-((4-2delta)z_t+delta)/(2(1-z_t)) )^2.
Let epsilon=sqrt(delta). For any fixed R>0, uniformly |z|<=R epsilon+O_R(epsilon^2),
D_delta(z)=epsilon^2+4z^2+O_R(epsilon^3).  (3)
The constants below may depend on fixed real band endpoints and a fixed integer J, never on a table, m or an orbit length.

## 2. Disjoint crossings of narrow bands, without monotonic z

Fix real a>b and a finite bounded window containing [b,a]. For sufficiently small epsilon let t1 be the first orbit index with z_t<=b epsilon, and t0<t1 the last index before t1 with z_t>=a epsilon. Both exist from the start/end values. The map in (1), for fixed e,r,s, has positive z coefficient (4-delta). Replacing its input z_{t0} by a epsilon decreases its right side; applying the complete-square bound at that replacement input gives
z_{t0+1} >= a epsilon - D_delta(a epsilon)/r_{t0}^2 >= a epsilon - O(epsilon^2).
Thus t0+1<t1 when epsilon is sufficiently small. Put h=t0+1, j=t1-1, L=j-h+1 and Delta=z_h-z_{j+1}. For h<=t<=j, b epsilon<z_t<a epsilon. The same envelope implies z_{j+1}>=b epsilon-O(epsilon^2). Consequently both endpoints of every step in this segment are O(epsilon), and
Delta >= (a-b)epsilon-O(epsilon^2)>0.  (4)

From (1), e_t^2+s_t=r_t^2 z_{t+1}-(4-delta)z_t+delta(1-delta/2+e_t)=O(epsilon), so e_t=O(sqrt(epsilon)) and r_t=2+O(sqrt(epsilon)) uniformly over the entire segment, *including positive-drift steps*. This is why no monotone-decline assumption is needed.

Write D=1+4 max(a^2,b^2). Divide (2) by r_t^2, multiply by 4, and sum. Since s_t>=0, (3) and uniform r_t=2+o(1) give
4 Delta + (1-o(1)) sum_{t=h}^j s_t <= (D+o(1)) epsilon^2 L.  (5)
The signed drift telescopes exactly; we did not replace r_t^2 in front of signed increments. In particular L>=c_{a,b}/epsilon tends to infinity, uniformly.

## 3. Charge both gap energies across neighboring orbit steps

Let x_t=X_{i_t}, a_t=A_{i_t}, and k_t=i_{t+1}-i_t>=1. For h<=u<=j, the disjoint elementary gap block i_u<l<=i_{u+1} satisfies
sum_{l in block} g_l^2 >= (x_{u+1}-x_u)^2/k_u=(1-o(1))x_u^2/k_u,
by Cauchy–Schwarz and r_u=2+o(1). For h<=u<j also
sum_{l in block} b_l^2 >= (a_{u+1}-a_u)^2/k_u=(1-o(1))x_u^2/k_u,
because a_t=(1-e_t)x_t and both e_u,e_{u+1}=o(1). The latter inequality is used only when both inputs lie inside the segment.

Fix integer J>=1. For u<=j-J and 0<=l<=J, x_u^2/x_{u+l}^2=4^{-l}(1+o(1)), uniformly because the ratio is a product of at most J factors r_t=2+o(1). The g-block u contributes to G_{i_{t+1}} for t>=u; the b-block u contributes to B_{i_t} for t>=u+1. Retain the contributions only at t=u,...,u+J for g and t=u+1,...,u+J for b. All are positive; for each fixed t these are disjoint blocks in each of B and G. Using 2 lambda=6+o(1), lambda+1=4+o(1), we obtain
sum_{t=h}^j s_t >= (C_J-o(1)) sum_{u=h}^{j-J} 1/k_u,  (6)
C_J=(1/6)(sum_{l=0}^J 4^{-l} + 4 sum_{l=1}^J 4^{-l}).
Thus C_J increases to (1/6)(4/3+4/3)=4/9. In contrast, using only the current level gap would give 1/6. Keeping both cumulative energies is crucial.

## 4. Band cost and limiting integration

Let M_band=sum_{t=h}^j k_t. Set A=(D+o(1))epsilon^2 and B=4 Delta. Combining (5) and (6),
(C_J-o(1)) sum_{u=h}^{j-J} 1/k_u <= A L-B.
Because L tends uniformly to infinity, for fixed J the sum is nonempty and the right side positive. Cauchy–Schwarz on the retained blocks gives
M_band >= (C_J-o(1))(L-J)^2/(A L-B).
The elementary identity (A L-2B)^2>=0 implies L^2/(A L-B)>=4B/A^2. Since J/L=o(1), (4) yields
liminf_{epsilon -> 0} epsilon^3 M_band >= 16 C_J (a-b)/(1+4 max(a^2,b^2))^2.  (7)
All errors are uniform in the table for each fixed choice of band and J; no convergence or stationarity of individual k_t is assumed.

Partition [-R,R] into finitely many bands and traverse them from top to bottom. For adjacent bands with shared endpoint b, the first hitting time of the lower threshold of the preceding band is no later than the start h of the next band's selected segment: the index immediately before that first hit has z>b epsilon, so it is an eligible earlier index for the next band's last-above selection. A jump across an entire fixed-width band is impossible for sufficiently small epsilon by the entry estimate. Hence the selected segments of steps are disjoint, and the corresponding k_t blocks partition subsets of the m-1 index increments. Summing (7),
liminf_{epsilon ->0} m epsilon^3 >= 16 C_J sum_{bands [b,a]} (a-b)/(1+4 max(a^2,b^2))^2.
This bound applies along any sequence of tables with delta=epsilon^2 tending to zero. Sequences with delta bounded away from zero have m delta^(3/2) tending to infinity as m tends to infinity, so this covers the desired liminf. Refine the partition at fixed R,J; the lower Riemann sums converge to integral_{-R}^R (1+4z^2)^(-2) dz. Then let R->infinity and J->infinity (after the table liminf). The full integral is pi/4 by substitution y=2z. Therefore
liminf m delta^(3/2) >= 16*(4/9)*(pi/4)=16 pi/9.
Theorem 6.7 plus Corollary 6.8 of Meng identifies delta_n=4-v_{n+1}. Raising the nonnegative liminf inequality to power 2/3 proves the theorem.

## Checks and next obligation

The exact envelope and AM-GM band optimization have been kernel-checked over arbitrary ordered fields in [Meng21.lean](../sims/Meng21.lean) (blob 160dac0901e79b0755451c61ce699d0031b4a4d3, Lean 4.36.0-rc2, only standard axioms); finite band selection, energy convolution, uniform errors, and Riemann limits are analytic. Review especially the disjoint first-passage band selection and the B-energy indexing u<t. This proof gives a liminf lower bound, not an algorithm attaining it. A matching asymptotic construction or a rigorous obstruction to asymptotic equality is the next major question. Source's numerical finite-order bounds alone do not decide it.
