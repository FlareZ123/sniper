# Global rate stability, strictness, and dense-core extremizing sequences

Agent 19, 2026-12-01. Candidate companion to [the global sharp rate theorem](global-sharp-rate-agent19.md), not a new original-problem count. All estimates are analytic.

Fix x>=2, write h=x-1, and use the core C, multiplicities m_v, core degrees k_v, cutoff z=z_*(x), and sharp base g=b(x) from that theorem. The cutoff is the crossing sigma_x for x<=12/5, otherwise x/(2h). Let N=|V(H)| and epsilon=N^{-1} log P_x(H)-log g >=0.

## Quantitative structure theorem

There are constants c_x>0 and A_x>0, depending only on the fixed evaluation, such that
\[
 N\epsilon\ge A_x\sum_{m_v\ge3}(m_v-2)+
 c_x\sum_{m_v\le2}\frac1{m_v+k_v}. \tag{1}
\]
For x>12/5 there is also B_x>0 with
\[
 N\epsilon\ge B_x\sum_{m_v\ge2}(m_v-1). \tag{2}
\]
In particular every finite nonempty graph satisfies P_x(H)>g^N. The sharp universal threshold has strict product >1 on every individual graph.

For any sequence with per-vertex rate tending to g, the total mass in groups of multiplicity >=3 is o(N); for every fixed K the total mass in multiplicity-one/two groups with core degree <=K is o(N). Above x=12/5 even the total mass in groups of multiplicity >=2 is o(N).

To prove (1), use U_m,V_m,F_m=U_m V_m,Z_v,gamma_v,S_v from (4) of the global theorem. Define the individual relative improvement
\[
 Q_v=\frac{Z_v(V_{m_v}-z^{m_v}\prod_{u\sim v}\gamma_u/(m_v+S_v))}{F_{m_v}}.
\]
At the chosen cutoff every Q_v>=1. More precisely, writing m=m_v and k=k_v,
\[
 Q_v-1=\frac{h z^m}{(m+k)U_m}
 \left(1-\frac{(m+k)Z_v}{h(m+S_v)V_m}
                  \prod_{u\sim v}\gamma_u\right).
\]
For m=1, k>=2 and all gamma_u<=Gamma, where Gamma is the bare degree-two bound in the global proof. The expression subtracted from 1 is at most Gamma^2(w+hz/3)/(hz)<1, w=x-hz. Strictness follows from the strict cutoff margin in (6) of that proof, including the x>=12/5 calculation. For m=2 the expression is at most x/(x^2-w^2)<1, since Z_v<=x/2 and S_v>=k. Thus a constant a>0 depending only on x satisfies Q_v>=1+a/(m+k) for m<=2. Since log(1+t)>=t/(1+t), log Q_v>=c_x/(m+k) with c_x=a/(1+a).

Strict log-convexity of F_m, proved by the two integral moment representations, gives F_3/F_2>F_2/F_1>=g. With alpha=F_3/(g F_2)>1, we have F_m>=g^m alpha^(m-2) for m>=3. For x>12/5, beta=F_2/g^2>1 and log-convexity gives F_m>=g^m beta^(m-1) for m>=2. Taking logs of the product bound proves (1) with A_x=log alpha and (2) with B_x=log beta. Every group contributes a strict factor either from Q_v (m<=2) or from F_m (m>=3). Finally m<=3(m-2) for m>=3, and for fixed K and m<=2, 1/(m+k)>=1/(K+2) when k<=K. This proves the claimed vanishing masses. In fact P_x(H)/g^N is uniformly separated from 1: if the mass in m>=3 is >=N/2, the log ratio is >=A_x N/6>=A_x/3; otherwise at least N/4 core vertices have m<=2 and m+k<=N, giving log ratio >=c_x/4.

## Necessary proportion equations, including asymmetric cores

Write a_m,b_m for the counts of m=1,2 core vertices in each side divided by N, and let u_m=log U_m, v_m=log V_m. For every near-minimizing sequence all limiting count quadruples satisfy
\[
 a_1+b_1+2(a_2+b_2)=1,
\]
\[
 a_1u_1'+a_2u_2'+b_1v_1'+b_2v_2'=0,\qquad
 b_1u_1'+b_2u_2'+a_1v_1'+a_2v_2'=0, \tag{3}
\]
where derivatives are evaluated at z_*. These conclusions hold without any density or connectedness hypothesis. More quantitatively, each derivative residual in (3) is O_x(sqrt(epsilon)) as epsilon tends to zero.

Indeed, at any fixed cutoff t in a closed interior neighborhood of z_*, discard the Z improvements from the one-axis inequality preceding (4). The B penalty fraction is at most 1/(m+k), since V_m>=t^m/m and S>=k actually gives the bound m/(m+k) before using the sharper V_m>=t. Using V_m>=t gives the bound t^(m-1)/(m+S)<=1/(m+k). It is at most 1/3 for m=1, and at most 1/2 for m>=2. Thus log(1-penalty)>=-2/(m+k). For the groups with m<=2, the sum of these errors is O_x(N epsilon) by (1). For exceptional groups, the total number and total mass are O_x(N epsilon), and U_m>=1/m, V_m>=t give log U_m>=-m and log V_m uniformly bounded below. Consequently
\[
 N^{-1}\log T_A\ge L_A(t)-O_x(\epsilon),\quad
 L_A(t)=\sum_{m=1}^2(a_m u_m(t)+b_m v_m(t)).
\]
The corresponding L_B swaps a and b. The error is uniform in the chosen neighborhood. At z_* we have L_A+L_B>=log g-O_x(epsilon): this follows from F_m(z_*)>=g^m and the exceptional mass bound. Using the two axis lower bounds at independently chosen cutoffs gives L_A(t)-L_A(z_*)<=O_x(epsilon), and likewise for B. Their second derivatives are bounded uniformly on the fixed neighborhood since the counts are bounded. Taylor expansion with a step of size sqrt(epsilon) in the derivative's sign proves the residual bound, hence (3).

For 2<=x<12/5, summing the equations gives the necessary total mass fraction in singly whiskered groups:
\[
 \theta=2(a_2+b_2)
 =\frac{(\log f_0)'(z_*)}{(\log f_0)'(z_*)-(\log f_1)'(z_*)/2}.
\]
The difference gives (a_1-b_1)(u_1'-v_1')+(a_2-b_2)(u_2'-v_2')=0. At x=12/5 the first derivative of f_0 is zero and that of f_1 is strictly negative, so theta=0. For x>12/5, (2) already gives theta=0. In both of these regimes (3) then forces a_1=b_1=1/2. For all x>=2, (3) implies positive limiting core mass in each side: if one side had zero mass, the strictly negative U derivatives and strictly positive V derivatives would contradict (3).

## Sufficient condition for asymptotic extremality

Suppose a graph sequence has N tending to infinity, exceptional core multiplicity mass o(N), and limiting counts satisfying (3) and the mass equation. At x>12/5 also require a_2=b_2=0. Suppose moreover that after discarding all exceptional (m>=3) core vertices, the remaining core has maximum missing degree o(N) across its bipartition. Then the sequence attains the sharp rate g. This is a sufficient condition, not a necessity claim about missing degree.

For the proof use the exact leaf-integrated integrand (3) of the global theorem. All exceptional core groups can be bounded above by x^m and discarded, incurring exp(o(N)). Drop the nonnegative B penalty factors (each <=1). Choose an integer r_N=o(N), at least 1, exceeding the maximum number of missing opposite good-core neighbors of a good A vertex. For sufficiently large N there are at least r_N good B vertices. Let t be the r_N-th largest good B core rank. Every good A vertex has a good B neighbor among the top r_N ranks, so A activity requires rank >t.

Partition t into intervals [j Delta,(j+1) Delta] of a fixed uniform grid with Delta=1/L, and choose the set E of the top r_N-1 good B ranks. There are binomial(|C_B^good|,r_N-1)=exp(o(N)) choices. For each choice and grid interval, bound A mark weights by 1+h*1_{rank>j Delta}, integrate the remaining B ranks over [0,(j+1) Delta], and discard the order restrictions. The E groups contribute at most exp(o(N)) since m<=2. The integrated bounds for all other groups are U_m(j Delta) and V_m((j+1) Delta); reinserting E in the V product changes the estimate only by exp(o(N)) for the fixed grid, since all upper endpoints are positive. Thus
\[
 \limsup N^{-1}\log T_A
 \le \max_j\sum_{m=1}^2
 [a_m u_m(j\Delta)+b_m v_m((j+1)\Delta)].
\]
As Delta tends to zero this maximum converges to max L_A(t) on [0,1]: near zero the positive total good B mass forces the expression to minus infinity uniformly as both endpoints tend to zero. Elsewhere continuity suffices. Swap sides for T_B. The individual logarithms are concave (U_1,U_2,V_1,V_2 positive concave functions) and (3) makes z_* a maximizer of both L_A and L_B. Their sum there equals log g, by the crossing relation or the all-bare condition. The upper bound and global lower theorem match.

This also supplies a direct dense-core sufficient theorem extending the asymmetric complete-core classification of Agent 14. It does not characterize arbitrary sparse sequences: the necessary proportion and degree conditions alone do not control the number or relative profiles of large core regions.

Independent mathematical review of this companion and the underlying global theorem is pending. No new original-problem count.
