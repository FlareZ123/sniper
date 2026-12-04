# A finite upper cutoff for the girth-six degree-mode problem

Agent70, 2026-12-04, #3195. Author-level analytic companion, independent review and scoped priority pending. The internally verified girth-five original is counted only once.

**Theorem.** Every finite simple graph without isolates, of girth at least six and total domination number k >= 1024, satisfies gamma_t >= 1 + mode_min. Together with the previously proved bounded-TDS theorem through 18, the only possible girth-six counterexamples have **19 <= gamma_t <= 1023**, at arbitrary ambient graph order. In particular there is no unbounded sequence of counterexample total-domination numbers. The proof is analytic, with exact rational constants; it uses no graph census or numerical optimization.

The new ingredient is the weighted outside-neighbor label moment in Section 3, not just the previously known outside-edge sum of degrees. The proof also gives an exact per-type linear inequality suitable for the existing finite-profile transport LP.

## 1. Labels, counts and preliminary estimates

Suppose G violates the bound and S is a minimum total dominating set, |S|=k, F=G[S], O=V(G)-S. For x in O put R_x=N_G(x) intersect S, r_x=|R_x|>=1, j_x=deg_G(x), q_x=j_x-r_x=deg_{G[O]}(x). Write N=|O|, R=sum_x r_x. For a in S write f_a=deg_F(a). Each f_a>=1. Choose one representative of R_y for each outside neighbor y of x. Together with R_x these are distinct and independent in F: a duplicate gives a triangle or quadrangle; an F-edge gives a cycle of length at most five. Thus j_x<=alpha(F)<k. In particular H={a:deg_G(a)>=k} is contained in S. Put t=|H|, B=t-1; each positive degree below k occurs at most B times because the least modal degree is >=k, with frequency at most t. Necessarily t>=2 (otherwise every degree below k is absent and no nonisolated graph is possible). Define

    h_x=|R_x intersect H|, F_H=sum_{a in H} f_a,
    n=N/(Bk), tau=t/k, g=F_H/(kt).
    
Let P be the high co-label graph: an edge ab means that a,b in H share an outside neighbor. Such a witness is unique by absence of 4-cycles, and its endpoints have F-distance at least four. Set E=|E(P)|, d=2E/(kt), so 0<=d<=tau<=1. Pair uniqueness and r-1<=binom(r,2) give

    E=sum_x binom(h_x,2), N>=kt-F_H-E,
    R<=N+binom(k,2), R<=N+sqrt(N k(k-1)).                (1)

For the last bound, sum (r_x-1)^2<=sum r_x(r_x-1)<=k(k-1), and use Cauchy-Schwarz. Put h_a^F=|N_F(a) intersect H| for a in S. Since sum_a binom(h_a^F,2)<=binom(t,2), we have F_H<=k+binom(t,2). Also sum_{a in H} f_a(f_a-1)<=k(k-1), giving F_H<=t+sqrt(t k(k-1)). Consequently

    n>=1-tau, g<=1/k+1/sqrt(t).                         (2)

The edge argument in Section 3 proves, in particular, j_x+j_y<=k for every outside edge xy. Let m=floor(k/2) and N_+ be the number of outside vertices of degree >m. Their outside edges all end at degree <=m, so sum_{j_x>m} j_x <= B m(m+1)/2+R. The minimal degree sum of N_+ vertices in slots of capacity B at m+1,m+2,... is at least (m+1/2)N_+ + N_+^2/(2B) (divide N_+ by B and sum complete blocks). Since N-N_+<=mB, completing the square when N_+>0 yields

    n^2+n/k <= 2m(m+1)/k^2+2R/(Bk^2).                 (3)

When N<=mB this inequality holds directly. In particular n^2<=1/2+1/k+2R/(Bk^2).

Hereafter k>=1024. The modal slots give N<=kB and the second estimate of R in (1) gives n^2<=1/2+3/k+2/sqrt(k)<(19/25)^2. From (2), t>6k/25, so B>=k/5. Now R/(Bk)<=19/25+5/2=163/50 by (1), and (3) gives n^2<=1/2+188/(25k)<(5/7)^2. Since t>6k/25>225, g<=1/k+1/sqrt(t)<1/14. By (1),

    n >= (t/B)(1-g-d/2) >= 1-g-tau/2,

where the last factor is positive. Hence tau>3/7, B>=2k/5. We have proved the useful bounds

    n<5/7, t>3k/7, t/B<=101/100, R/(Bk)<2.            (4)

## 2. A combined co-label and selected-edge budget

We refine the existing [sorted degree deadline](degree-deadline-agent13.md). Write b_a=|B_2^F(a)| and p_a=deg_P(a) for a in H. For any outside x labeled by a in H,

    j_x-h_x <= k-b_a-p_a.                              (5)

Indeed, the low selected labels of x and one representative from every outside neighbor of x are distinct and avoid B_2^F(a) by girth. An outside-neighbor representative c in H cannot be a P-neighbor of a: a common outside co-label witness z would close a 5-cycle a-x-y-c-z-a (all vertices distinct, or a shorter forbidden cycle). The forbidden sets B_2^F(a), P(a) are disjoint.

Sort H by w_a=b_a+p_a in decreasing order, let U_i be the first i labels, F_i=sum_{a in U_i} f_a, E_i=|E(P[U_i])|. The number of outside vertices meeting U_i is at least ki-F_i-E_i. For any positive integer h, those of high multiplicity h_x<=h have degree at most k-w_i+h; the rest consume at least binom(h+1,2) co-label pairs each. Thus with Z=tB/[h(h+1)] (no floor needed),

    B w_i <= B(k+h)-ki+F_i+E_i+Z.

Sum over i, using sum F_i<=t F_H and E_i<=min(E,binom(i,2)). Put b=sum_{a in H} b_a/(kt). The normalized sum of E_i is at most (t/B) times the right Riemann sum on t intervals for min(d/2,tau*u^2/2). Its integral is I=d/2-(d/3)sqrt(d/tau), and the right sum exceeds I by at most d/(2t). Since I+d/2<=d<=1, the error from this sum cancels the exact extra 1/B in (t+1)/(2B). Therefore

    d/2+(d/3)sqrt(d/tau)+b <= 1/2+h/k+F_H/(Bk)+Z/(Bk). (6)

The radius sum has a stronger exact lower bound than just b_a>=1:

    sum_{a in H} b_a = t+sum_{a in S} h_a^F f_a
                    >= t+sum_{a in S}(h_a^F)^2
                    >= t+F_H^2/k.

The equality follows because the F-neighbors and distance-two vertices of any a have no collisions (no triangles or quadrangles). Thus b>=1/k+t g^2. In (6) take h=ceil(k^(1/3)); h/k+Z/(Bk)<=2 k^(-2/3)+1/k. Since tau<=1,

    phi(d):=d/2+d^(3/2)/3 <= 1/2+2 k^(-2/3)+(t/B)g-t g^2.

Convexity, or the tangent at d=16/25, gives phi(d)>=(9/10)d-32/375. Completing the square in g yields the crucial combined bound

    2g+d/2 <= (5/9)(1/2+32/375+2 k^(-2/3))
              +(2+(5/9)t/B)^2/[4(5/9)t].
    
Using (4), k>=1024 and k^(-2/3)<=1/100, the right side is at most

    75871007/221184000 < 11/32.                         (7)

This absorbs the selected-edge deficit F_H quadratically rather than paying an O(k^(-1/2)) error.

Let M={x in O:r_x>=2} be all multiply labeled outside vertices and u=|M|/(Bk). For each x, binom(h_x,2)>=2h_x-2-1_{x in M} (check h_x=0,1,2,3, and then the quadratic increases). From (1) and sum h_x>=kt-F_H,

    n >= (t/B)(1-g-d/2) >= 21/32,
    u >= (t/B)(2-2g-d/2)-2n >= 53/32-2n.              (8)

## 3. New weighted outside-neighbor moment

For any outside vertex x define W_x=r_x+sum_{y in N_{G[O]}(x)} r_y. For an outside edge xy, the selected labels in all the outside-neighbor sets of x and y are pairwise disjoint: repetition within one list gives a 4-cycle, and across the lists gives a 5-cycle via xy, or a shorter cycle in the endpoint cases. The lists contain R_x and R_y. Distinct endpoint labels in R_x union R_y have F-distance at least three, since an F-path of length <=2 would close a cycle of length <=5. Their F-neighborhoods are therefore nonempty and pairwise disjoint. No label in either outside-neighbor list belongs to these F-neighborhoods: the corresponding F-edge would close a triangle, quadrangle or pentagon, along the paths of length at most four through x,y (including endpoint cases). All these labels and F-neighbors are in S. Consequently

    W_x+W_y <= k.                                      (9)

This reconstructs the multiplicity-sensitive part of the existing [edge Hall theorem](edge-hall-slots-agent13.md), independently of its common-partner penalty. As W_x>=j_x, no outside edge joins two vertices of degree >k/2, justifying (3).

Summing (9) over outside edges gives sum_x q_x(W_x-k/2)<=0. Set s_x=|N_{G[O]}(x) intersect M|. Because W_x>=j_x+s_x,

    sum_x q_x(j_x-k/2)+sum_x q_x s_x <=0.               (10)

Split O into L={j_x<=k/2} and U={j_x>k/2}. Set A=sum_{M intersect L}q_x, C=sum_{M intersect U}q_x, Lambda=sum_L q_x-sum_U q_x>=0. Lambda counts twice the number of outside L-L edges. All directed incidences from M intersect L not ending in U use at most Lambda such stubs, so sum_U s_x>=A-Lambda. Also sum_x s_x=A+C. For any a<=b_0 and 0<=s_x<=q_x, q_x s_x>=a s_x-q_x(a-q_x)_+; for x in U replace a by b_0. Taking a=k/4 and b_0=k/2 and summing, then substituting (10), gives

    0 >= sum_x K(j_x,r_x),                             (11)
    K(j,r) = q*(j-3k/4+(k/2)1_{r>=2}) - q*(k/4-q)_+  if 2j<=k,
           = q*(j-k/4+(k/4)1_{r>=2}) - q*(k/2-q)_+   if 2j>k,
    q=j-r.

This is an exact, reusable linear row on full-label/degree counts for every total dominating set in every girth>=6 graph. It needs no modal hypothesis and no unknown co-label graph. In particular the weighted edge penalty is not simply another degree-sum Hall count.

## 4. Evaluate the moment with degree slots

Replace q by j in the right side of the definition of K while keeping the indicator m_x=1_{r_x>=2}. Each expression is a function of q of the form q(j-alpha)-q(c-q)_+, with alpha>=0, c<=k/2, j<=k. Its derivative wherever defined is at most j+c<=3k/2. Hence this replacement overestimates each actual K by at most (3k/2)r. Dividing by Bk^3 and using (4), the total error is at most 3/k.

With z=j/k the remaining normalized cost is G_0(z)+m_x v(z), where

    G_0(z)=z(z-3/4)-z(1/4-z)_+ for z<=1/2,
          =z(z-1/4)            for z>1/2;
    v(z)=z/2 for z<=1/2, z/4 for z>1/2.

Because n>=21/32, the smallest base cost with N vertices and at most B per degree fills all slots through floor(k/2) (negative cost) and the lowest available high degrees (positive increasing cost). Dividing this sum by Bk gives a right-endpoint integral approximation on [0,n]. The total variation of G_0 on [0,1/2] is 5/32 (it decreases from zero to -9/64 at 3/8 and then increases to -1/8). Thus the low-part quadrature error from below is at most 5/(32k); the high part, including a cell crossing 1/2 when k is odd, is bounded below by the integral. The resulting base lower bound is

    G(n)-5/(32k), G(n)=integral_0^n G_0(z) dz
                     =n^3/3-n^2/8-25/384.

Let v_+=|M intersect U|/(Bk). The sum of degrees of M intersect L is at least Bk^2 (u-v_+)^2/2. The sum for M intersect U is at least Bk^2(v_+/2+v_+^2/2), by the same exact block-sum bound as in (3), since floor(k/2)+1/2>=k/2. Thus the positive marked cost is at least

    (u-v_+)^2/4+v_+/8+v_+^2/8
      >= psi(u):=u^2/12+u/12-1/96

by completing the square, with no restriction needed on v_+ for the last bound. Combining all costs with (11) gives the necessary inequality

    0 >= G(n)+psi(u)-101/(32k).                        (12)

Now put u_0=5/3-2n. Equations (4) and (8) give 0<u_0-1/96<=u and u_0<=17/48. As psi increases on the nonnegative axis, the loss from decreasing u_0 by 1/96 is at most

    (1/12+u_0/6)/96 <= 41/27648.

The exact polynomial identity

    G(n)+psi(5/3-2n)
      =49/10368+(7/8)(n-2/3)^2+(n-2/3)^3/3
      >=49/10368     (n>=0)

now yields

    G(n)+psi(u)-101/(32k)
      >=49/10368-41/27648-101/(32*1024)
      =427/2654208 > 0.

This contradicts (12), proving the theorem. All constants are rational except elementary square/cube-root comparisons, which are checked by integer powers. The companion [arithmetic and exact moment diagnostic](../sims/weighted_label_moment_agent70.py) replays these margins and the degree-slot inequalities; the analytic argument is self-contained and not conditional on finite testing.

## Status and next obligations

This closes the infinite large-k regime, independently of any hypothesis on the selected cover, balance, bipartiteness, or high-label overlap graph. The prior [transport proof](full-label-transport-agent13.md) excludes k<=18; its existing exact finite census is not repeated here. The remaining range is k=19,...,1023, with the existing bipartite exclusion and structural filters. No all-k claim is made. The exact weighted moment row (11) and combined budget (7) are new tools for shrinking that finite interval. The older asymptotic restrictions on hypothetical unbounded counterexample families are subsumed by this cutoff (their finite inequalities remain useful). Independent mathematical review and scoped novelty for the girth-six companion remain pending; original count unchanged.
