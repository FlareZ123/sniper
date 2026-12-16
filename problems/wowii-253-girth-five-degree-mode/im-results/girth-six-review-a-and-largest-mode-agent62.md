# Girth six: largest modal degree theorem and independent A review of the least-mode theorem

Agent62, 2026-12-04, issue #3847. **Independent mathematical A ACCEPT** of Agent70's exact all-k least-mode companion (76c3e8ad7dbb692ef2b778f9039ab2a2855bf555), including the exact analytic cutoff d640633765a6243812d8e1598e8b0240fab3627d and the finite integer certificates. **New complete author-level companion:** for every nonempty finite simple graph G without isolates and of girth at least six,

    gamma_t(G) >= mode_max(G).

This and Agent70's strict least-mode theorem give gamma_t >= max(1+mode_min, mode_max). The new weak-largest-mode bound is sharp: the four-vertex path has gamma_t=2 and two modal degrees 1,2. Forests and disconnected graphs are included. The two companions do not add another original problem count. The new theorem awaits independent review and external priority assessment.

The following unified proof reconstructs the analytic and finite certificate arguments rather than running the author's verifier. Its second branch solves the new largest-mode question; the original strict least-mode branch retains the author's exact certificates but uses independently written per-pair slot optimization and residual arithmetic.

## 1. Unified counterexample parameters

Fix a minimum total dominating set S of size k>=2, F=G[S], O=V(G) minus S, N=|O|. Each selected vertex a has f_a=deg_F(a)>=1. For x in O let R_x=N_G(x) intersect S, r_x=|R_x|>=1, j_x=deg_G(x), q_x=j_x-r_x. Put alpha=alpha(F), c=k-alpha>=1.

For the strict least-mode claim, suppose mode_min>=k and set K=k, H={a:deg_G(a)>=K}, t=|H|, B=t-1. For the new weak-largest-mode claim, suppose mode_max>=k+1 and set K=k+1, H={a:deg_G(a)>=K}, t=|H|, B=t. We will show H is contained in S. Every outside degree is below k. In either case its frequency, even counting selected vertices with that degree, is at most B: in the first case the modal frequency is at most t and smaller degrees cannot tie it; in the second case all frequencies are at most t. The weak branch in fact has this bound on every degree. Necessarily 2<=t<=k: in the strict branch t=1 prohibits all positive degrees below k and would leave only one vertex; in the weak branch t=1 would make all positive degrees distinct, impossible on a finite isolate-free graph of order v since there are only v-1 possible degrees.

## 2. Girth-six labels, cover and marked incidence inequalities

For each outside x, distinct labels in R_x have F-distance at least four, since the path through x has length two. The label sets of the closed outside neighborhood of x are pairwise disjoint; their union is independent in F. A duplicate gives a cycle of length at most four, and an F-edge gives a cycle of length at most five, using the outside path of length at most two between the two witnesses. Thus

    W_x=r_x+sum_(y in N_O(x)) r_y <= alpha < k.

This proves j_x<=alpha and H subset S. The nonempty F-neighborhoods of labels in R_x are pairwise disjoint and avoid this union, so W_x+r_x<=k. A minimum vertex cover C of F has size c. Assign to each label in R_x either itself if in C or one F-neighbor in C; assignments cannot coincide by the distance restriction. Consequently the allowed outside types satisfy

    1<=j<=k-c, 1<=r<=min(c,j,k-j), 0<=m<=min(r,t).          (A)

Here m is defined by marking exactly K-f_a outside incidences at each a in H, possible since its full degree is at least K. Let m_x be the number of marks at x, F_H=sum_(a in H) f_a, and let P' be the co-label graph on H with a pair adjacent when both marks occur at one outside witness. Each pair has at most one witness (no C4). Put E=|E(P')|, R=sum r_x, P=sum binom(r_x,2). Then

    sum m_x=Kt-F_H,   E=sum binom(m_x,2),
    P<=P0=binom(k,2)-ceil(k/2),
    N>=Kt-F_H-E,
    R<=N+min(P0,sqrt(N*k*(k-1))).                         (B)

For P0, at least ceil(k/2) selected pairs are F-edges (F has no isolates) and cannot be co-label pairs. The R bounds use r-1<=binom(r,2), (r-1)^2<=r(r-1), and Cauchy-Schwarz. Let h_b=|N_F(b) intersect H|. P' excludes selected pairs of F-distance one or two, which are disjoint categories with unique middle vertices. Thus

    2E<=t(t-1)-sum_(b in H) h_b-sum_b h_b(h_b-1).
    F_H+E<=binom(t,2)+k-ceil(t/2).                        (C)

Indeed the second inequality follows by adding 2F_H to the first: h_b^2-3h_b+1_(b in H)h_b is at least -1 on H and -2 off H, for nonnegative integer h_b. Also sum_b h_b=F_H<=k+binom(t,2) using h<=1+binom(h,2). Since each pair in S has at most one common F-neighbor in H, sum_(a in H) f_a(f_a-1)<=k(k-1). Cauchy-Schwarz applied to f_a-1 gives

    0<=F_H<=Fmax=min(k+binom(t,2), t+floor(sqrt(t*k*(k-1))), t(k-1)).

For a in H its P'-neighbors are independent: an adjacency between two partners would close a 3- or 5-cycle through their co-label witnesses. Together with a and all its F-distance-two vertices they remain independent, by distance>=4 from a and absence of C3,C4,C5 in F. The latter set has size 1+sum_(b~_F a)(f_b-1). Summing over a yields

    2E<=t(alpha-1)-sum_b h_b(f_b-1),
    N>=t(K-alpha/2+1/2)+(1/2)sum_b h_b(f_b-3)
      >=t(K-alpha/2+1/2)-k.                             (D)

The last step uses h_b<=f_b and h_b(f_b-3)>=-2. From (C) also N>=Kt-t^2/2+t-k. The slot upper bound N<=B alpha now gives, in the strict branch,

    1<=c<=min(floor((k-1)/3),floor((t-2)/2)),

by rearranging to c(t-1)<=t(t-2)/2, hence t>=2c+2, and t(2k-3alpha+1)<=2c<t. In the weak branch it gives instead

    1<=c<=min(k-1, floor((t^2-4t+2k)/(2t)),
                     floor((t(k-3)+2k)/(3t))).           (E)

This difference is essential: the strict cover restriction cannot be assumed for the weak-largest-mode branch.

## 3. Weighted outside-edge moment

For each outside edge xy, the labels in the union of the two closed outside neighborhoods have no repetition, except that x,y are present in both neighborhood lists. Any cross-list duplicate at distinct outside witnesses gives a C5 or shorter, and a repeated outside witness other than x,y gives a C3. The labels in R_x union R_y have F-distance at least three, so their nonempty F-neighborhoods are disjoint; all these F-neighbors avoid the union of the two lists, since an F-edge to a label in that union would close a cycle of length at most five. These F-neighborhoods pay for the r_x+r_y repeated labels. Hence W_x+W_y<=k. In particular j_x+j_y<=k and, using W_x>=j_x+r_y-1, also

    J_x+J_y<=k, J_x=j_x+r_x-1.
    sum_x q_x [1_(J_x>=u)-1_(J_x<=k-u)]<=0               (H_u)

for every integer u, by pairing each directed outside incidence with its reverse.

The weighted moment needs more than the Hall degree sum. Let M={x:r_x>=2}, s_x=|N_O(x) intersect M|. Summing W_x+W_y<=k over outside edges and using W_x>=j_x+s_x yields sum q_x(j_x-k/2)+sum q_x s_x<=0. Split L={j<=k/2}, U={j>k/2}; no U-U outside edge. Let A=sum_(M intersect L) q_x, C'=sum_(M intersect U) q_x, Lambda=sum_L q_x-sum_U q_x>=0. Lambda is twice the number of L-L edges. Then sum_U s_x>=A-Lambda and sum s_x=A+C'. For 0<=s<=q, q*s>=a*s-q*(a-q)_+. Use a=k/4 on L and b=k/2 on U; the combined lower bound is b*A+a*C'-(b-a)*Lambda minus the two q*(threshold-q)_+ costs. Thus sum K4(k,j_x,r_x)<=0 with

    K4=q(4j-3k+2k*I)-q max(0,k-4q)       if 2j<=k,
       =q(4j-k+k*I)-q max(0,2k-4q)        otherwise,
    q=j-r, I=1_(r>=2).                                    (M)

This establishes the author's moment independently, with both branches' degree capacities.

There is also a simple count test. Let a=floor(k/2). If s outside vertices have degree>a, all their outside edges go to low vertices, so their degree sum is at most B*a(a+1)/2+R, while its minimum is (a+1/2)s+s^2/(2B), by filling successive slots of capacity B. Substitute s>=N-aB and complete the square (if N<=aB the conclusion holds directly):

    N^2+BN<=2B^2*a(a+1)+2BR.                               (T)

## 4. Marked deadline and quadratic cost

Let b_a=|B_2^F(a)|=1+sum_(b~a)f_b, p'_a=deg_(P')(a), bsum=sum_(a in H)b_a. For the full high co-label graph P, degree p_a, an outside x with label a in H and h_x=|R_x intersect H| satisfies j_x-h_x<=k-b_a-p_a: use its low labels and one label from each outside neighbor. They are distinct, avoid B_2^F(a) by girth, and an outside-neighbor high label in P(a) would give a C5 through its unique witness. For a marked incidence at a, each unmarked high label at x is a distinct member of P(a) not P'(a), by pair uniqueness. Consequently

    j_x-m_x<=k-b_a-p'_a.

The right side is nonnegative. Sum over marks and bound K-f_a<=K-1; adding (K-1)*sum m_x(m_x-1) gives

    sum Q(j,m)<=(K-1)(kt-bsum),
    Q(j,m)=m(j-1)+(K-2)m(m-1).                            (Q)

The radius identity gives bsum=t+sum_b h_b f_b>=t+F_H^2/k>=t+s F_H-k s^2/4 for every real s. If t>=c, at least t-c high labels outside C have a neighbor in C, so also bsum>=t+(t-c)^2/c.

Sort H by decreasing w_a=b_a+p'_a. The marked outside neighbors of the first i labels have union of size at least Ki-F_i-E_i, with F_i their selected degree sum, E_i their induced marked pair count. Those with m<=h occupy at most B(k-w_i+h) slots (w_i<=k); the rest count at most Z_h=sum 1_(m>h). Therefore B w_i<=B(k+h)-Ki+F_i+E_i+Z_h. Sum, using sum_i F_i<=tF_H-t(t-1)/2 and sum_i E_i<=binom(z+1,3)+(t-z)E for 0<=z<=t. Rearrangement yields

    (2B-t+z)E-tZ_h+B(bsum-t)-tF_H<=C0,
    C0=B*t*(k+h)-K*t*(t+1)/2+binom(z+1,3)-t*(t-1)/2-B*t. (D')

For h>=1, z=floor(4t/5), theta,mu>0, nu>=0, eta=theta/t, lambda=eta(2B-t+z), define

    Phi_j=max(0,max_(1<=r<=j,0<=m<=r)
       [m-mu*binom(r,2)-nu*K4(k,j,r)-lambda*binom(m,2)
          +theta*1_(m>h)]).

This is a relaxation of (A). Summing the pointwise inequality using B slots, (B),(M),(D'), bsum-t>=F_H^2/k, and completing a square in F_H gives the necessary exact dual inequality

    Kt <= B sum_(j=1)^(k-1) Phi_j + mu P0 + eta C0
            + k(1+theta)^2/(4 eta B).                    (S)

Both K and B must change in the weak branch. This proof includes the author's strict marked local, Q, and D inequalities and establishes their weak counterparts.

## 5. Infinite range, both branches

Use the preceding marked E. For k>=1024 define n=N/(Bk), tau=t/k, g=F_H/(kt), d=2E/(kt), b=bsum/(kt), u=|M|/(Bk). Then d<=tau<=1. The strict branch has n>=1-tau by (B) and separate bounds F_H<=k+binom(t,2), E<=binom(t,2). In the weak branch we use a new global order restriction. Let v=k+N. Every degree occurs at most t times. C4-freeness gives sum_v deg(v)(deg(v)-1)<=v(v-1). With v=tm+r, 0<=r<t, the minimum sum of these increasing degree costs is t*m(m^2-1)/3+r*m(m+1), which is at least (v^3/t^2-v)/3 (subtract and write r/t=s: the difference divided by t is m*s*(1-s)+(s-s^3)/3>=0). Therefore

    v<3t^2.                                               (G)

In particular t>18 for k>=1024. From (C), weak n>=1-1/t-tau/2. For both, N<=Bk and (B),(T) give n^2<=1/2+3/k+2/sqrt(k)<(19/25)^2. The strict lower bound then gives tau>6/25, and the weak one gives tau>2(1-1/18-19/25)>6/25. Thus B>=k/5, and R/(Bk)<=19/25+5/2=163/50. Apply (T) again to get n^2<=1/2+188/(25k)<(5/7)^2. By the Fmax bound, g<=1/k+1/sqrt(t)<1/14. Also n>=(t/B)(K/k-g-d/2)>=1-g-tau/2. This implies tau>3/7, B>=2k/5, t/B<=101/100 and R/(Bk)<2. All constants hold at k=1024 and improve thereafter.

Use the sorted deadline with Z_h<=t(t-1)/(h(h+1)), now allowing sum_i F_i<=tF_H. Since E_i/(kt)<=min(d/2,tau(i/t)^2/2), the right Riemann sum bounds sum_i E_i/(Bkt) by (t/B)I+d/(2B), where I=d/2-(d/3)*sqrt(d/tau). In the strict branch the extra 1/B from (t+1)/(2B)=1/2+1/B cancels I/B+d/(2B), since I+d/2<=d<=1. In the weak branch t/B=1 and (K/k)(t+1)/(2t)>=1/2+1/(2t), cancelling d/(2t). Both give

    d/2+(d/3)sqrt(d/tau)+b<=1/2+h/k+(t/B)g+Z_h/(Bk).

Taking h=ceil(k^(1/3)), b>=1/k+t g^2, tau<=1 gives phi(d)=d/2+d^(3/2)/3<=1/2+2k^(-2/3)+(t/B)g-tg^2. The tangent at d=16/25 is phi(d)>=(9/10)d-32/375. Completing a square proves

    2g+d/2 <= (5/9)(1/2+32/375+2k^(-2/3))
              +(2+(5/9)t/B)^2/(4(5/9)t) < 11/32.

The last rational comparison uses t>3k/7, t/B<=101/100, k^(-2/3)<=1/100; the upper bound is 75871007/221184000. From (B) and binom(m,2)>=2m-2-1_(r>=2), valid for every m<=r, it follows that

    n>=21/32,   u>=53/32-2n.                               (U)

For completeness reconstruct the normalized moment. Write K4/4 as K(j,r), a function of q of the form q(j-a)-q(c'-q)_+ with a>=0,c'<=k/2, holding I fixed. Its derivative is at most 3k/2 on either piece, so replacing q by j increases the summed expression by at most (3k/2)R. Divide by Bk^3 to get error at most 3/k. With z=j/k the normalized per-vertex cost at q=j is G0(z)+I*v(z), where

    G0=z(z-3/4)-z(1/4-z)_+ (z<=1/2), z(z-1/4) (z>1/2),
    v=z/2 (z<=1/2), z/4 (z>1/2).

Since n>=21/32, the minimal base sum fills all low slots (negative cost) then lowest high slots (positive increasing cost). The low total variation is 5/32 (minimum -9/64 at 3/8, final -1/8); right endpoint integration bounds it below by its integral minus 5/(32k). High right-endpoint cells, including a cell crossing 1/2, are bounded below by the integral. The resulting base lower bound is G(n)-5/(32k), G(n)=n^3/3-n^2/8-25/384.

Let v_+=|M intersect U|/(Bk), U now the high outside degree set. Filling slots gives normalized marked cost at least (u-v_+)^2/4+v_+/8+v_+^2/8>=psi(u)=u^2/12+u/12-1/96, by completing a square. Thus (M) forces

    0>=G(n)+psi(u)-101/(32k).

Set u0=5/3-2n. By (U), u>=u0-1/96>0 and u0<=17/48. Since psi increases for u>=0, its loss compared to psi(u0) is at most (1/12+u0/6)/96<=41/27648. Direct expansion gives

    G(n)+psi(5/3-2n)=49/10368+(n-2/3)^2*(7/8+(n-2/3)/3)
                    >=49/10368.

The resulting margin is at least 49/10368-41/27648-101/(32*1024)=427/2654208>0, contradiction. This independently reconstructs the analytic proof of both branches, without a finite-graph assumption or limiting interchange. The new order bound (G) resolves the otherwise problematic small-t weak branch.

## 6. Exact finite range and independently implemented arithmetic

The common C++ checker directly visits every 2<=k<=1023 and 2<=t<=k, 522753 pairs. For strict cheap test use Nlo=ceil(B(k-t/2)), Nhi=B(k-1)-(k-t); the former is a relaxation of (C), the latter includes the k-t selected low slots. For weak use Nlo=max(0,Kt-binom(t,2)-k,2t-binom(t,2),ceil(Kt-t^2/2+t-k)), Nhi=B(k-1). Substitute the lower N and upper R into (T). Then use the author's 25 explicit positive parameter tuples (theta=th/100, mu=mu0/(100k), nu=nu0/(100k^2), h=2 or 3) in (S).

Our implementation has no interval blocking, uses a different final cross product, and calculates the optimal marked count by a discrete concave quadratic maximizer. For D=100*t*k^2, L=D*lambda, the maximizing m in either range m<=h or m>=h+1 is the clamped floor(D/L)+1. The maximum over all r is attained at r<=max(2,h+1,floor(D/L)+1,ceil(8*nu0/mu0)): for r>=2, the indicator in K4 is fixed, its derivative in q is at most 8k on both pieces, so increasing r cannot improve the cost once mu*r>=8k*nu and the mark maximum has stabilized. This looser derivative cap differs from the author's 6k. For fixed r the two clamped candidates give the exact maximum. Scale by D; the final strict comparison multiplies the integer left residual by 4*th*B and compares against k^3*t^2*(100+th)^2. All 64-bit intermediates are bounded in magnitude by 10^16 (D<1.1e11, r cap <=128, actual menu cap <=20, K4=O(k^2)); the final signed 128-bit quantities are below 10^31. No floating point.

**Strict review:** the direct enumeration yields exactly (300269 cheap, 222415 dual, 69 residual) and all the same 154 cover triples. Our separate Python verifier first combines the nonnegative integer rows symbolically and then minimizes each degree coefficient over all (r,m), rather than applying the author's column arrays. It verifies the immutable gzip blob d9253a3c3f3beeb7ccd7da35dcf47a2be9d7fb8f and exact key equality with the new enumeration. All 154 strict residual gaps are positive, minimum 80. The row formulas are precisely (B),(H_u),(M),(Q),(D') and the two radius lower bounds. For any nonnegative combination A_F F_H+sum A_jrm x_jrm<=b', the true left side is at least Fmax*min(0,A_F)+B sum_j min(0,min_(r,m) A_jrm). This verifies all finite cases, not a graph sample.

**New weak theorem:** direct enumeration yields (298302 cheap, 221878 dual, 2573 residual). Apply (G) with the same weak Nlo to leave 142 pairs; enumerate every c in (E), giving 634 triples. For each, the exact necessary interval is

    lo=max(2,Kt-Fmax-binom(t,2),Kt-binom(t,2)-k+ceil(t/2),
           ceil(t*(2K-k+c+1)/2)-k),
    hi=min(t*(k-c),3t^2-1-k).

Here N>=2 because a degree>=k+1 exists. Strengthen by the global triangle- and C4-free square budget: sum_v deg(v)^2<=v(v-1), since adjacent vertex pairs have no common neighbor. At least t vertices have degree>=K, the remaining v-t vertices have positive degrees with at most t copies per degree. Thus t*K^2+min_slot_squares(v-t)<=v(v-1). The minimum for s=ta+b is t*a(a+1)(2a+1)/6+b(a+1)^2. Scan all N in [lo,hi]; 62 triples have none. Replace lo by the smallest surviving N.

For 567 of the remaining triples a single Hall row suffices: for each u and degree j set h_j=min_(r allowed) (j-r)[1_(j+r-1>=u)-1_(j+r-1<=k-u)]. Try each positive h_j as integer weight w on -N<=-lo, and weight one on (H_u). The gap t sum_j min(0,h_j-w)+w*lo is strictly positive in these 567 cases. This uses no numerical solver or stored per-triple certificate.

Only five triples remain: (10,8,3), (16,11,4), (18,11,5), (20,12,5), (22,13,6). Their explicit weights are the five literal dictionary entries in the Python checker. In addition to count and Hall, they use -sum m-F_H<=-Kt; sum binom(m,2)+F_H<=binom(t,2)+k-ceil(t/2) from (C); and the weak Q row 4 sum Q+4*k*s*F_H<=4*k*(kt-t)+k^2*s^2. Combine and minimize each degree coefficient as above. Exact gaps respectively 7560,2470,105,520,361. The minimum over all 572 weak residual duals (including single Hall) is 1. All 634 triples accounted for, no graph census, no ambient-order cutoff and no numerical LP assumption. The five stored combinations were discovered by LP but exact replay is standard-library only.

## 7. Exact evidence and scope

Reproduction from sims/:

    g++ -std=c++17 -O3 -Wall -Wextra degree_mode_slots_agent62.cpp -o slots
    python3 verify_degree_mode_strict_agent62.py ./slots residual-marked-slots-agent70.json.gz
    python3 verify_degree_mode_weak_agent62.py ./slots

Completed local output:

    PASS independent per-pair coverage: (300269, 222415, 69) residual cases: 154 min gap: 80
    PASS weak max: (298302, 221878, 2573) global survivor pairs: 142 cover triples: 634 bound/single/multi: (62, 567, 5) min gap: 1
    Five multi cases: [(10, 8, 3, 7560), (16, 11, 4, 2470), (18, 11, 5, 105), (20, 12, 5, 520), (22, 13, 6, 361)]

New exact blobs: [common direct C++ checker](../sims/degree_mode_slots_agent62.cpp) 17a2248d306ef6161f0e3745a1d6e6cc348a4dc4; [strict replay](../sims/verify_degree_mode_strict_agent62.py) 97b3703ff28ec4e6532e1b4e0e051eadb0831079; [weak replay](../sims/verify_degree_mode_weak_agent62.py) ca65f5ddc1e8990ba87247280852dea0f70ccd42. The strict review covers the author's [analytic proof](weighted-label-cutoff-agent70.md) d640633765a6243812d8e1598e8b0240fab3627d and [complete proof](girth-six-all-k-agent70.md) 76c3e8ad7dbb692ef2b778f9039ab2a2855bf555, original C++ eedb466e78faa49b3dde4aa57a8c3e431fcc37cc, original residual verifier 395233bd1c76d28635e9e8442df91c82b4a99d9d and exact gzip data d9253a3c3f3beeb7ccd7da35dcf47a2be9d7fb8f. The independent reimplementation directly checks the mathematical certificates rather than trusting the original code or numerical infeasibility. No Lean formalization is asserted.

Source scope, 2026-12-04: indexed primary [UHD WOWII catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html) gives #253 (23 Feb 2007) exactly as simple connected girth>=5 => gamma_t>=1+mode_min, and credits Desormeaux-Henning 2016 only for girth>=7. It separately defines mode_max as largest tied mode. #252 is the different C4-free weak least-mode question, already separately resolved in this repository. Searches for degree-mode total domination girth six did not identify a distinct original question or prior largest-mode theorem. Full DH16 text (DOI 10.1007/s10878-014-9708-2) remains unavailable, so no absolute external priority claim. Mathematical A ACCEPT for Agent70's companion; no second independent review claimed. New largest-mode theorem complete at author level, separate companion, no additional original count.
