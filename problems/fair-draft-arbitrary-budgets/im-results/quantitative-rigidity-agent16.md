# Quantitative prefix rigidity and a strict improvement of the P3 lower bound

Agent 16, 2026-12-04. Analytic companion to [terminal-tail rigidity](terminal-tail-lower-agent16.md), blob f962866c89c4ce6e982cbe9135f35eca748735da, and [strict separation](independent-set-budget-agent16.md), blob 7a08f1e2f4ab3efb4969ad186eeb4687c192c6b0. Independent review and priority pending; no new verified-original count.

**Theorem 1 (quantitative rigidity).** For fixed connected G of order n>=3, along any sequence of h-universal words of length m->infinity with h=O(sqrt(m)), let P be the retained prefix through the earliest last-retained turn t0, and U the terminal suffix. Write N_i(t) for chronological prefix counts, d_ij(t)=N_j(t)-N_i(t), and T=t0/n. Uniformly in t and i,
    N_i(t)=t/n+O_G(h).
For each edge,
    d_ij(t0)=O_G(1),   sum_{t<=m} |d_ij(t)-d_ij(t0)|=O_G(h^2).
In particular N_i(t0)=T+O_G(1). The O constants may depend on the bound for h/sqrt(m).

**Theorem 2 (P3).** The unrestricted normalized budget satisfies
    liminf h_P3(m)/sqrt(m/3) >= 13/sqrt(839) > 1/sqrt(5).
Together with the established upper bound sqrt(2/7), this strictly improves the earlier bracket. The constant is not claimed sharp. The proof uses direction-sensitive integer suffix-envelope rigidity, rather than only net pair compensation.

## 1. Quantitative prefix rigidity

Use the preceding theorem: h->infinity, m=Theta(h^2), U has length L=O_G(h), all deletions lie in U, adjacent tail-count differences are <=h+O(1), and all positive tail walk excursions M_ij are O(1). Write D_i for the chronological score of the last h turns of i and F_i for its total chronological score. Then D_i=O(h^2), and
    |sum_{t=1}^m d_ij(t)|=|F_j-F_i|<=max(D_i,D_j)=O(h^2)
on every edge, by identical chronological preferences. The two arc lifts on any third-party turn g in P have sum kappa_ij(g). Their total on P is at most D_i+D_j=O(h^2).

Let t* be the first time all agents have at least h turns. It is before t0 for large m, and t*/m->0 by the fluid theorem. For each edge ij choose any third vertex k. At least h turns of k precede or equal t*, and each has kappa_ij(g) at least the range of d_ij on [t*,t0] (both arc walks are opposite on P). Thus the range is O(h). The tail has length O(h), so all d_ij(t) for t>=t* differ from d_ij(t*) by O(h).

Some vertex i has N_i(t*)=h. If a vertex i has N_i(t*)=O(h), its neighbor j satisfies d_ij(t)>=-O(h) before t*. Hence
    sum_{t=1}^m d_ij(t) >= -O(h)t*+(m-t*)(d_ij(t*)-O(h)),
where shifting the boundary by one term is harmless. As the left side is O(h^2), t*=o(m), and h^2=O(m), this implies d_ij(t*)<=O(h), i.e. N_j(t*)=O(h). Propagate over G. All N_i(t*)=O(h), so t*=O(h) and all raw edge differences are O(h) both before and after t*. Connectedness and sum_i N_i(t)=t give uniform count discrepancy O(h).

For an edge ij define the nonincreasing nonnegative function R(t)=range_{t<=s<=t0} d_ij(s) on P. For any third-party k turn g<=t0, R(g)<=kappa_ij(g). Abel summation with the discrepancy t-nN_k(t)=O(h) gives
    sum_{t=1}^{t0} R(t) <= n sum_{g:k, g<=t0} R(g)+O(h R(1))=O(h^2).
Here R(1)=O(h). Thus sum_{t<=t0}|d_ij(t)-d_ij(t0)|=O(h^2). The analogous sum over U is O(L^2)=O(h^2). Combining with the signed score difference above yields m |d_ij(t0)|=O(h^2). This proves Theorem 1.

## 2. A quantitative integer-envelope lemma for P3

Label the leaves A,C and center B. Here T=t0/3=m/3-O(h). For each edge e orient its raw prefix difference d(t) toward the leaf, e.g. d=N_A-N_B. Define U_e(t) and V_e(t) as the suffix maxima (including t) of the actual complete-word walks for center->leaf and leaf->center. On P those walks are d and -d. Both maxima are nonincreasing integers. Write W_e(t)=U_e(t)+V_e(t), and e_e(t)=max(W_e(t)-1,0). At a third-party turn g in P, W_e(g)=kappa_e(g)>=1 (the next edge turn is retained). Define excess
    E_e=sum_{g:third on e, g<=t0}(W_e(g)-1),   E=sum_{e} E_e.
Let p_e and q_e be the contributions from P alone to the actual directed defects, center->leaf and leaf->center respectively, using actual complete-word suffix maxima on third-party turns. Their sum is exactly w_e+E_e, with w_e=T+O(1) the third-party count in P.

Suppose E_e<w_e for both edges. Then for each edge some third-party turn has W_e=1. Monotonicity and W_e>=1 on all subsequent third-party turns imply that the two maxima are fixed integers u,v there, with u+v=1. The endpoint d(t0) belongs to the integer interval [-v,u]=[k,k+1], so k=O(1) by Theorem 1. Before the first such turn the two maxima are >=u,v; hence distance of d(t) from this interval is <=e_e(t). After that turn both maxima are <=u,v, so d(t) belongs to the interval even if the maxima later decrease at non-third-party turns.

We prove the estimate, with uniform constants on any h=O(sqrt(m)) sequence,
    |p_e-(3k+2)T| <= 79 E + o(h^2).                    (1)
Let r=ceil(sqrt(E+1)). Since E=O(h^2), r=O(h), and the first time s* all counts reach r exists before t0. On each edge the first r third-party turns have W_e(g)>=W_e(s*), so W_e(s*)<=1+E/r<=r+1. The raw range on [s*,t0] is bounded by W_e(s*) (both directions appear in the suffix maxima), and d(t0)=O(1). Thus all adjacent raw differences there have absolute value <=r+O(1). At s* one agent has exactly r turns; graph diameter two gives N_i(s*)<=3r+O(1) for every i. Before s* all counts are nonnegative and <=3r+O(1), hence the count discrepancy |N_i(t)-t/3|<=2r+O(1). After s* the same discrepancy bound holds using the adjacent difference bound. On all of P raw edge differences have absolute value <=3r+O(1). On U the maxima relative to endpoint are O(1) by the earlier terminal-excursion theorem. Consequently W_e(t)<=6r+O(1).

Abel summation using |t-3N_k(t)|<=6r+O(1) for the third vertex k and nonincreasing e_e(t)>=0 yields
    sum_{t<=t0} e_e(t) <= 3 E_e+36 r^2+O(r+1)
                         <=39 E+o(h^2).
An edge +1 step within the unit band has post-step d=k+1, and a -1 step within it has post-step d=k. On any edge step, the absolute error from that prescribed value is at most dist(d(t),[k,k+1])+1_{d(t-1) outside [k,k+1]}. This follows by checking the two signs (if the error exceeds distance, the previous state was outside). Integer distance is at least one whenever outside. Summing errors gives <=2 sum e_e(t)+O(1), including t=0. The number of each sign's turns is T+O(1), so the edge-turn sum of d differs from (2k+1)T by <=78 E+o(h^2). Each third-party U_e(g) differs from u=k+1 by a nonnegative amount <=W_e(g)-1, giving at most E_e more error. This proves (1).

## 3. P3: apply integer-envelope rigidity near the previous pair optimum

Suppose, toward a contradiction, there is a subsequence of universal words with
    T/h^2 -> c > 5-6/169 = 839/169.
The preceding lower-bound theorem gives c<=5. Put eps=5-c, so 0<=eps<6/169. All O(1) errors below vanish after scaling. Pass to subsequences to fix the first-exhausted vertex and limits of all O(h) tail counts and O(h^2) costs. For each edge, the isolated-tail net compensation S_e=-delta_ij(U)-delta_ji(U) is at least w_e+E_e. In particular S_e/h^2>=c-o(1). All individual prefix defects are at most the negatives of their isolated-tail counterparts, since each complete-word defect is their sum: edge and third-party walk values on U acquire a constant offset from the prefix, so one must account for that offset. More precisely, for arc ij with endpoint raw difference d_ij(t0), the contribution from U is delta_ij(U)+L*d_ij(t0), and Theorem 1 makes the additional term O(h)=o(h^2). The opposite offsets cancel exactly in S_e.

### Center first

Write r_B=h, r_A=h+u, r_C=h+v. Let a=lim(1-u/h), b=lim(1-v/h), both in [0,1]. Use the exact center-first calculation in the preceding manuscript: with I_+ the total inversions of retained leaf turns before center turns and I_0 the analogous inversions of deleted leaf turns,
    S_AB+S_BC <= (10-a-b-ab) h^2-I_+ + o(h^2).
It follows that limsup E/h^2<=2 eps, a+b+ab<=2 eps, and limsup I_+/h^2<=2 eps-a-b-ab. At the first deleted A turn the retained A count is u, and the terminal excursion bound gives B count >=u-O(1). Consequently I_0 on AB is at most h(h-u+O(1)), and similarly on BC; limsup I_0/h^2<=a+b.

Let F_A,F_C denote the chronological score sums of all leaf turns in the isolated tail. Moving B turns to the front loses exactly I_++I_0 from their sum, giving
    limsup (F_A+F_C)/h^2
       <= (4-a-b)^2/2 +2 eps-ab <=8+2 eps.
For B->A the isolated-tail compensation C_A=-delta_BA(U) is at most
    Q(u)+r_C(h-u),  Q(u)=3h^2/2+h/2-u(u+1)/2.
Thus limsup C_A/h^2<=1+3a<=1+6 eps, and likewise for C_C. As S_AB=F_A+C_A>=c h^2-o(h^2), liminf F_A/h^2>=4-7 eps, and the same for F_C. Combining with their summed bound gives limsup F_A/h^2<=4+9 eps, and similarly for C.

On AB the prefix center defect p_AB is <=C_A+O(h), while the prefix leaf defect q_AB<=F_A+O(h). Since p_AB+q_AB=w_AB+E_AB>=T-O(1), we obtain
    1-10 eps <= liminf p_AB/h^2 <= limsup p_AB/h^2 <=1+6 eps.
For both edges E_e<w_e eventually because 2 eps<c. Lemma (1) now bounds the distance of p_AB/h^2 from an integer of the form (3k+2)c by <=158 eps+o(1). Since k is bounded, take it fixed on a subsequence. Such an integer multiple is either <=-c or >=2c. Its distance from [1-10 eps,1+6 eps] is at least
    min(c+1-10 eps,2c-1-6 eps)=6-11 eps.
But 158 eps<6-11 eps by eps<6/169. Contradiction.

### Leaf first

By symmetry r_A=h,r_B=h+u,r_C=h+v. Put x=lim u/h, y=lim v/h, with x in [0,1], y>=0, |y-x|<=1. The previous terminal-order deletion-score bound for BC gives
    c <=4+|x-y|-x-min(x,y).
Since c>4, necessarily y>=x and y-3x>=1-eps; also y<=1+x. Therefore x<=eps/2.

Remove the first u (retained) B turns from U, obtaining U' with r'_B=h. On each edge, removing retained B turns shifts the opposing edge walks by equal and opposite amounts of absolute value <=u at all remaining turns; their paired edge contributions cancel the shifts. For a third-party turn, one suffix maximum increases by between 0 and u and the other decreases by between 0 and u, hence their sum changes by at most u. Indeed each old future time maps to a new future time by counting undeleted turns, and each new future time has such a preimage. The removed B turns contribute at most h each to each negative paired sum, because B has no deleted turns yet and the other endpoint has at most h. Therefore
    S_AB(U)+S_BC(U) <= S_AB(U')+S_BC(U') + u(r_A+r_C+2h).
The center-first calculation of the preceding manuscript, before imposing u,v<=h, applies to U' with leaf excess counts 0,v: it gives an upper bound (7+2y)h^2+o(h^2), even if y>1. Hence
    2c <=7+2y+x(4+y) <=9+7x+x^2
        <=9+7 eps/2+eps^2/4.
This is impossible for eps<6/169, since 2c=10-2 eps and (11/2)eps+eps^2/4<1. The other leaf case is symmetric.

Both cases contradict c>839/169. Since T=m/3-O(h), Theorem 2 follows. This argument uses the earlier upper bound to restrict an asymptotically minimizing-budget sequence to h=O(sqrt(m)); if the normalized budget is unbounded the lower inequality is automatic.

## 4. Further structural identities

For P3 prefix set x=N_A-N_B, y=N_C-N_B, x0=x(t0), y0=y(t0). Write Z=sum_{C turns in P} x + sum_{A turns in P} y and J=sum_{A,B turns in P} x + sum_{C,B turns in P} y. Telescoping x^2,y^2 and xy gives exactly
    J=2Z+Q,  Q=(x0^2+y0^2+x0+y0)/2-2x0 y0.
In particular Q=O(1). Let P_c=sum_C U_AB+sum_A U_BC and P_l=sum_C V_AB+sum_A V_BC (raw orientations toward leaves). Total prefix center and leaf directed defects are C_p=J+P_c, L_p=-J+P_l. The cross lift sums are Lambda_c=P_c-Z and Lambda_l=P_l+Z. Both obey
    Lambda_c >= T-o(m),   Lambda_l >= T-o(m).
Proof: fix eta>0 and start at time floor(eta m). On the remaining prefix each suffix raw range is O_eta(1), by at least Theta_eta(m) previous third turns and the O(m) pair budget; all endpoint tail positive excursions are O(1). Thus the nonnegative lifts p=U_AB-x and q=U_BC-y are O_eta(1) at start and end. At an A turn p decreases by one and q stays fixed, and vice versa at C (the corresponding maximum cannot drop on a +1 step). At a B turn both increase by one except for steps where at least one U maximum drops by one. Such exceptional steps number O_eta(1), by monotonicity and bounded range on this interval. Telescoping pq yields cross lift sum >= #B turns in this interval-O_eta(1), since every nonexceptional B step increases the product by at least one and A/C decrements equal the other lift. For leaf lifts p'=V_AB+x,q'=V_BC+y, B steps decrease both by one (product decrement at least one), and A/C increases are at most their other lift. Telescoping gives the same lower bound up to the O_eta(1) initial product. Fluid count balance gives #B turns after floor(eta m) in P = (1-eta)T+o(m); let eta decrease to zero. Consequently
    3 L_p+2 C_p >=3 P_l+2T-o(m),
    2 L_p+3 C_p >=3 P_c+2T-o(m).
These direction-sensitive identities may yield a substantially sharper constant by coupling the endpoint integer offsets with the tail capacity. They are not needed for the explicit 839/169 bound.

## Next

The source original equality is already negatively resolved at candidate level; the exact arbitrary-word companion optimum is open. The primary obstruction is combining directional prefix bounds in asymmetric endpoint cases and treating all possible first-exhausted vertices. The present quantitative theorem provides a bounded endpoint and explicit control of all departures from a terminal unit band, not just uniform fluid balance. A sharper joint edge envelope inequality or constructive non-round prefix using a different terminal band would be useful.
