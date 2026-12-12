# Explicit first parallel-hub phase

Agent 12, 2026-12-11. Independent continuation of completed #4317. **Author-level effective companion; independent mathematical review and scoped external priority pending. No new original-problem count.** This makes A46's [parallel-hub phase](parallel-phase-agent46.md) (blob 69664574b80b42bcd69aa73258cbd405bbd81a37) quantitatively uniform. The new ingredients are a scalable finite hub approximation, a bounded-neighbor peeling step, and explicit signed first-order and relative second-order budgets. No new finite graph census or unspecified eventual theorem is used.

## 1. Statement

Let H range over simple r-edge deletion graphs on n vertices. Write cap(H) for the largest number of unoriented simple cycles of every length through a surviving edge in K_n-H. Set N=n-2, M=n-3, C=r-(n-2). For any integer E>=3 put B=10^30 E. If
    M>=B^100,    2<=C<=(1/2-1/E)M,
then the unique minimizing surviving graph, up to isomorphism, is K_(n-1)-F with an additional vertex x of degree two on an untouched surviving edge yz, both endpoints disjoint from F. For C=2, F is a deleted triangle; for C>=3, F is a deleted (C+1)-matching. Its exact cap is A46 formula (1) (or its exceptional triangle formula). In particular for every fixed epsilon>0 the whole A46 range 2<=C<=(1/2-epsilon)M has explicit cutoff M>=(10^30 max(3,ceil(1/epsilon)))^100. This is intentionally much larger than necessary. It extends the unified A12 effective r<n classification to this next regime; the critical layer C/M->1/2 and the higher multi-hub phases are not claimed here.

Inputs: A12 [marked-sieve estimates](effective-marked-sieve-agent12.md), [packed finite hub estimate](effective-full-submatching-agent12.md), [effective above-barrier matching threshold](effective-above-barrier-agent12.md), A43 [finite near-clique theorem](near-clique-agent43.md) and A46's exact signed counts, local signed-degree classification and finite coefficient calculations. The analytic proofs are author-level, not independently accepted yet.

## 2. Scalable finite hub lemma

We first extend the finite top-hub approximation to r<=2N, with adjustable precision. In this section the order is N+2, and the same B may be any integer >=10^30. Assume N>=B^100, t=Delta/N<=1-1/B. Let Q_N=sum_(l=0..N)(N)_l. Choose x of maximum missing degree; among its >=N/B+1 surviving nonneighbors choose y with missing degree<=4B (total missing degree<=4N). Remove those missing edges at y, changing the normalized anchored cycle count (including the empty word) by at most 4B/N: each removed edge is incident to y and forced with probability Q_(N-1)/Q_N<=1/N.

Choose K=B^20 vertices of highest remaining missing degree excluding y, including x. Write a_i=d_i/N in descending order, a_1=t, A_K=sum a_i, and rho_K for the residual missing edges avoiding these top vertices divided by N. Put
    p_K=(1-t) product_(i>=2)(1-a_i)^2.
We prove the explicit bound
    P_H(xy)=(c_H(xy)+1)/Q_N >= p_K exp(-2rho_K)-B^-19.     (1)
Also A_K+rho_K<=rho+K^2/(2N), rho=r/N, because each edge meeting the top set is counted once, and only its internal edges twice.

Here are the changes to the finite slot proof of A12 full-submatching Section 3, with L=2B, J=2B-1. The number q of omitted internal labels of a uniformly random base word has law proportional to 1/q!. Condition on q<=L. For any j<=J disjoint residual pairs S, contract them into j oriented blocks after including their endpoints and the internal top labels. The inclusion failure probability is <=(2j+K)q/N; conditional on inclusion, the forcing probability is exactly 2^j/(N-q)_j. Relative to (2/N)^j this is at most two and differs by <=2j(L+J)/N, since N>=4J(L+J). The same upper bound applies to forcing S without requiring the top labels. In the contracted random list, disallow hubs within distance two, adjacency to a block or anchor, and a hub/block at x's first slot. Their union bound is <=20(K+J+1)^2/N. The hub-neighbor slots are then distinct ordinary positions. Exposing their labels without replacement changes each forbidden fraction from a_i by <=4(L+3K+2J+1)/N even conditional on earlier successes, because at most that many labels have been excluded or exposed and the initial pool has >=N/2 labels. Telescoping the success probabilities therefore gives
    |Pr(avoid all top edges and force S | q)-(2/N)^j p_K|
       <=(2/N)^j C_h/N,
    C_h=1000(K+J+L+2)^2.
No lower bound on 1-t was used in this slot estimate. The same proof works for a fixed arbitrary omitted set after conditioning on inclusion; no independent omitted-label approximation is being made.

For an overlapping residual j-set, forcing probability is at most 2(2/N)^j by path contraction (a cycle cannot be part of the long path). The residual maximum degree is <=4N/K by the total missing degree. Thus the number of overlapping j-sets is <=(2/K)(2N)^j/(j-2)! for j>=2, by choosing an intersecting pair and then other labels. Their total error over all j is at most
    (6/K) sum_(j>=2)4^j/(j-2)! =96 exp(4)/K <10000/K.
The disjoint-set errors sum to <=exp(4) C_h/N. Replacing binom(r_K,j)(2/N)^j by (2r_K/N)^j/j!, where r_K=N rho_K, costs at most sum binom(j,2)4^j/(2N j!)<=4 exp(4)/N. Apply odd Bonferroni through J conditional on q<=L; the exponential tail is <=4^(2B)/(2B)!, and omitted-count probability <=2/(2B+1)!. Including the removed edges at y, the total additive error is at most
    [100(C_h+10)+4B]/N+10000/K+4^(2B)/(2B)!+2/(2B+1)!.
Since K>=4B+1, C_h<=4000 B^40<=B^41, the numerator in the first term is <=B^42. By j!>=(j/e)^j and e<3, both factorial tails are <=B^-100 for B>=10^30. The remaining bound B^-58+10000 B^-20+2B^-100<B^-19 proves (1).

Two consequences suffice. First, for t<=1-1/B and 0<=a<=t, concavity of log(1-a) gives log(1-a)>=-2a log B. The residual exponential factor is at least B^(-4rho_K), since log B>=1/2. Hence p_K exp(-2rho_K)>=B^(-4(A_K+rho_K))>=B^-12, using A_K+rho_K<=3. Therefore
    P_H(xy)>=B^-12-B^-19 >1/N.                           (2)
Second, if rho<=1/2 and t>=1/B, the chord bound using t itself gives
    log(p_K exp(-2rho_K)) >= (2rho/t-1)log(1-t)-2K^2/N.
For the residual exponential use log(1-t)<=-t; for the finite excess use -log(1-t)/t<=2. As in A12 full-submatching, H_0(t)=2rho*t+(2rho-t)log(1-t) has derivative log(1+w)-(2rho-1)w, w=t/(1-t). For 0<=t<=rho<=1/2 this derivative is >=t/2 (use log(1+w)>=2w/(2+w)), so H_0(t)/t>=t/4. The excess term 2K^2/N<=2B^-60<t/8. Exponentiating and using exp(-2rho)>1/3, equation (1) yields
    P_H(xy)>exp(-2rho)+1/(100B)                         (3)
because 1/(24B)-B^-19>1/(100B). This is an effective macroscopic gap at every ratio<=1/2.

## 3. Finite first-hub peeling

Return to the parameters of Section 1. The pendant extension of K_(n-1) minus a C-matching is feasible and has cap<=B_M=Q_M-1, so a minimizer H has max normalized P_H<=(B_M+1)/Q_N<=1/N. Since r=N+C<=2N, (2) forces Delta>(1-1/B)N. Take a vertex x of maximum deleted degree d, write a=N-d, and F=H-x, a residual deletion graph with l=C+a edges on M+2 vertices. Here -1<=a<N/B, and x has surviving degree a+1. As B=10^30 E, l/M<=1/2-1/(2E). We next make the neighbor deficit bounded before doing the residual hub exclusion.

For any pair y,z of distinct base vertices, the number P_F(y,z) of surviving simple paths between them is at least
    Q_M(1-2l/M)>=Q_M/E.
Indeed the complete-base internal words include the empty word (direct path). A missing edge internal to the word is forced with probability <=2Q_(M-1)/Q_M<=2/M, an incident edge with <=1/M, and a missing direct endpoint edge with 1/Q_M<=1/M. Union bound proves the assertion, including when yz itself is missing. For a>=0, fix a surviving x-y; the a other neighbors z yield disjoint cycle classes, each counted by P_F(y,z), through x-y. Since cap<=B_M<Q_M, it follows that a<=E (also true for a=-1).

Now compare to the feasible matching pendant candidate more precisely. By the first-order A12 marked-sieve estimate (2), its (cap+1)/Q_M<=exp(-2C/M)+10/M: at every matching anchor s<=2, c=0, universal alpha<=5, T=(1-2/M)^C<=exp(-2C/M), and the quadratic error <=9 C1/M^2, C1=10^12. If Delta(F)>=M/B, apply (3) on the base, with rho=l/M<=1/2, to get some base anchor with P_F>exp(-2l/M)+1/(100B). Since |l-C|<=E+1, the exponential difference is <=2(E+1)/M, contradicting the candidate upper bound. All base cycles survive also in the full graph. Thus Delta(F)<M/B.

This makes the path comparison uniform. For a pair y,z, if yz is missing remove that deletion temporarily and subtract the one empty-word path from the count. The first-order A12 sieve (2) then applies to the surviving anchor. For the residual graph, with Delta<M/B, D=max(s,Delta)<=2Delta, c<=l Delta, we have 2c/M^2<=1/B and C1(D+1)^2/M^2<=9 C1/B^2<=1/B. The universal correction alpha and s are nonnegative. Also (1-2/M)^l>=exp(-2l/M)-4/M from log(1-2/M)>=-2/M-4/M^2. Consequently
    P_F(y,z)/Q_M >= exp(-2l/M)(1-2/B)-5/M
                   >= .99 exp(-2C/M).
For the last inequality use |l-C|<=E+1, exp(-2C/M)>1/3, and M>=B^100. If a>=2 the cap at x-y is therefore >=1.98 exp(-2C/M)Q_M, strictly exceeding the matching pendant candidate. Hence a<=1.

If a=-1, x is isolated and the base has C-1 missing edges. The optimal base cap strictly decreases upon adding one deletion: any two distinct surviving edges of this base lie on a common cycle. For intersecting edges connect their other ends by a fresh common neighbor; for disjoint edges connect the appropriate pairs of ends through two distinct fresh common neighbors. At most 2(C-1)+4 base vertices are forbidden in each such choice, leaving more than two by the gap assumption. Thus adding any further deletion lowers every remaining anchored count by at least one, producing a better feasible pendant candidate. This excludes a=-1. For a=0, the base has C missing edges and x is pendant. For a=1 with yz missing from the base, suppressing x gives an ordinary subdivision of a graph with C missing edges; cap is exactly preserved under edge subdivision. Both cases have cap at least the optimum base C-deletion cap. The only other case is a=1 and yz survives, the signed parallel family with l=C+1 negative features F and one positive feature p=yz.

## 4. Explicit signed first-order comparison

Let R be the fully detached reference: F a (C+1)-matching, p disjoint from it. It is feasible since 2(C+1)+2<=M+2. At any base surviving anchor e=uv, put a_e=d_F(u)+d_F(v), b_e=|{u,v} intersect {y,z}|, s'_e=a_e-b_e, signed degree d'(v)=d_F(v)-1_(v in {y,z}), S'=max s'_e and Gamma=sum binom(d_F(v),2). Define T_l=(1-2/M)^l. The signed count is exactly the base count plus the normalized augmentation A_F(e): cycles through e and p can use the additional route y-x-z. At e=p the augmentation is the sole triangle (1/Q_M), and the hub edges have this same total count. For e!=p, A_F(e)=sum_(S subset F)(-1)^|S| T_e(S union {p})/Q_M, using the complete-base forced forest counts.

We claim the uniform explicit bound
    |A_F(e)/T_l-(2-b_e)/M| <= C3(Delta(F)+1)/M^2,
    C3=10^9.                                            (4)
For e!=p, call S unmarked if its edges are disjoint from both e and p and pairwise disjoint. Its leading forced count is (2-b_e)2^j/M^(j+1) for j=|S|. A marked set contains a singleton incident to either e or p (<=4Delta choices), or an intersecting pair (Gamma<=l Delta choices). The A12 forced-count lemma (1) gives absolute normalized error for unmarked S at most 20(j+2)^2(8/M)^(j+1)/M; all sets have normalized forced count <=(8/M)^(j+1) because l+1<=.7M, including sole cycles. The ideal count is also bounded by that quantity. Summing the marked absolute discrepancy <=2(8/M)^(j+1) using the union over marks gives at most
    2[4Delta*64/M^2 + Gamma*512/M^3] exp(8l/M)
       <= (512+512)exp(6) Delta/M^2.
The unmarked errors sum to at most
    160 exp(6)[(6+2)^2+6]/M^2.
These exponential-moment identities follow by summing j,j(j-1) against a^j/j!, with a<=6. Divide by T_l>1/9 and sum the exact ideal coefficients over all S to get (2-b_e)/M. Since exp(6)<729, the asserted C3 dominates both budgets. For e=p, (4) follows from b_e=2 and Q_M>=M^2, T_l>1/9. This proves the claimed finite signed augmentation rather than a fixed-j limit.

For any F, compare its base normalized count to a cross-pair anchor of the reference matching with l edges (two incident negative labels). The ordinary first-order sieve gives
    (P_F(e)-P_match(cross))/T_l
       = (a_e-2)/M -2Gamma/M^2+err,
    |err|<=C1[(max(Delta,a_e)+1)^2+9]/M^2.
Adding (4) for each signed shape, with reference b_e=0 and Delta=1, yields
    (P_G(e)-P_R(cross))/T_l
       = (s'_e-2)/M -2Gamma/M^2+err,
    |err|<= [C1((max(Delta,a_e)+1)^2+9)+C3(Delta+3)]/M^2.   (5)
Here normalized counts P include the harmless +1. For R itself s'_e<=2 and equality only at cross-pair anchors, all isomorphic. Every other anchor has integer gap >=1 and error O(1/M^2) with the explicit constant in (5); thus R's cap is attained exactly at its cross-pair anchors.

There are at least two ordinary isolates (outside y,z, of F-degree zero), since 2l+2<=M by our assumptions for sufficiently large M (indeed 2l+2<=M-2M/E+4). Pairing any vertex with one shows Delta<=S'+1. Suppose S'>=3 and choose e attaining it. Write d=S'-2>=1, so max(Delta,a_e)+1<=d+5<=6d and Delta+3<=d+6<=7d. Since d<=2Delta<2M/B, the error in (5) is at most
    (90C1/B+7C3/M) d/M < d/(4EM).                       (6)
The coefficient bound uses (6d)^2+9<=45d^2.

We give a quantitative sharp overlap bound valid also for bounded C. If d>=100E, Gamma<=l(Delta-1)<=l(d+2), and 2l/M<=1-1/E. Hence
    d/M-2Gamma/M^2 >= d/(2EM),
since (1-1/E)(1+2/d)<=1-1/(2E).
If d<100E, Delta<=103E. When there are more than Delta+1 ordinary positive-degree vertices, each has another ordinary positive-degree nonneighbor, so each ordinary degree<=S'-1=d+1. Summing ordinary pair-stub contributions gives Gamma<=ld+Delta^2 (at the two special vertices the combined contribution is at most Delta^2). Otherwise at most Delta+3 vertices have positive degree, giving l<6000 E^2 and Gamma<=l Delta<10^7 E^3. In either case
    Gamma<=ld+10^7 E^3.
Since M>=4*10^7 E^4, again d/M-2Gamma/M^2>=d/(2EM). Together with (5),(6) this proves a strict positive difference to the feasible R. Thus no minimizer in the parallel family has S'>=3.

## 5. Explicit signed detachment and the C=2 exception

We use A46 Section 5's exact, finite shape argument: from S'<=2, every d'<=2. A signed-degree-two ordinary vertex forces all other positive vertices to be its missing neighbors; a signed-degree-two special vertex forces all others to lie among its at most three missing neighbors. Counting the sum 2C and checking the equality cases at C=3,4 gives d'<=1 for C>=3. For C=2 the additional possibilities are exactly the three-edge star centered at a special vertex, the three-edge path with both special vertices as its endpoints, and the triangle disjoint from or meeting one special vertex (the latter cannot meet both since p survives). This is the explicit finite argument of A46 Sections 5,6, not an eventual inference. For d'<=1, F consists of the two stars at y,z (each degree p_0 in {0,1,2}, with distinct ordinary leaves) and other disjoint matching edges. An ordinary surviving anchor joining two positive-degree vertices exists as in A46 (at least three ordinary positive-degree vertices for C=2, at least 2C-2 otherwise).

Fix such an ordinary anchor e and align its two incident negative labels with R's cross-pair anchor, and the positive label with p. Every forced-label subset containing no overlapping pair has exactly identical forest count in both graphs. There are at most six overlapping pairs, involving only p and the at most four negative center edges. Distinguish all these labels and the at most two anchor incident negative labels: at most seven labels altogether. For a center of degree p_0 and t_0 of its leaves among the two anchor endpoints, the signed leading difference from its overlapping pairs, in units M^-2, is exactly A46's finite coefficient
    K(p_0,t_0)=2p_0-t_0-1_(p_0=2)(2 if t_0=0 else 1).
For completeness, each positive-negative pair gains 2 if disjoint from the anchor and 1 if its negative label is incident; the negative-negative pair at a degree-two center loses 2 if disjoint, 1 otherwise (including the sole-cycle case when both leaves are anchor endpoints). Hence K=0 for p_0=0 and K>=1 otherwise.

Quantify the relative sum as follows. A bad subset contains an overlapping pair and another distinguished label, hence contains one of at most 6*7 marked triples; the total normalized absolute difference is at most
    2*6*7*512 exp(6)/M^3.
All other subsets causing a difference consist of exactly one overlapping pair and k additional ordinary disjoint negative labels, disjoint also from the anchor and marked components. Their leading coefficient difference equals the pair coefficient times (2/M)^k with sign (-1)^k. If a marked pair gives a sole cycle, its leading coefficient is zero, and actual normalized count 1/Q_M at k=0 costs at most 1/M^3. Otherwise use the first-order A12 forced-forest error bound 20(j+1)^2(8/M)^j/M on each of the two graphs with j=k+2. Summing over pairs and ordinary labels gives error at most
    6*40*64 exp(6)[(6+3)^2+6]/M^3 +12/M^3.
The last term also covers all sole cycles at k=0. Summing the signed ideal coefficients exactly, with L_f=l+1 and D_f the number of distinguished labels, proves
    P_G(e)-P_R(cross)
      =[K(p_y,t_y)+K(p_z,t_z)](1-2/M)^(L_f-D_f)/M^2+err,
    |err|<2*10^9/M^3.                                   (7)
Because the exponential factor exceeds 1/9, the gain is strictly positive whenever p_y+p_z>0. This gives effective detachment without an unquantified dominated-convergence step. For C>=3 only the fully detached R can minimize.

For C=2, use the exact finite leading coefficient calculations of A46 Section 6 (also its already checked graph signatures). Write Q_j=Q_(M-j). For all possible d'<=1 types, (7) gives cap>=R, whose leading coefficients are Q_0-2Q_1-3Q_2. The special-centered star and the path have anchors with Q_2 coefficient >=-2; the triangle meeting a special vertex has one with coefficient -3; the detached triangle has exact cap
    Q_0-2Q_1-6Q_2+16Q_3-8Q_4-1.
Its maximum is attained at a triangle vertex to an ordinary isolate: any other anchor has smaller signed degree sum, so (4) and the ordinary first-order comparison within the same F give a strict integer coefficient gap in units T_l/M, with error bounded by 100 C1/M^2 since Delta=2. All maximal-sum anchors are isomorphic. To make the Q_2 comparison finite, every signed expression with at most five features has coefficient l1 norm (including its constant term) <=2*5^5+1, since a j-label forced forest contributes coefficients of absolute sum <=4^j, and a sole cycle contributes only 1. The same bound holds for ordinary counts. Thus any difference has norm <20000. From Q_j=1+(M-j)Q_(j+1), the entire contribution below a nonzero Q_2 coefficient is bounded by 20000 Q_3<Q_2 at our cutoff. The detached triangle strictly wins every exceptional competitor. This argument also applies to the bounded-C comparisons in the next section; it adds no new graph census.

## 6. Strict comparison with pendant and subdivision

It remains to show these signed winners strictly improve on the optimum base C-deletion cap. For C=2 and C=3 use A43's exact n>=7 theorem: the base wedge cap is Q_0-2Q_1, and the base triangle cap Q_0-4Q_1+4Q_2-1. The C=2 detached triangle coefficient -6 is strictly lower; the C=3 fully detached signed matching coefficient at Q_2 is 2C^2-4C-3=3 rather than 4. The finite coefficient norm bound of Section 5 makes both signs strict.

For every C>=4 the optimum base is the matching. Indeed if C<=M/16 use the A43 finite linear theorem at base order M+2>=16C+1. If C>M/16, then C>=10^100 and A12's effective exact above-barrier threshold applies. Its offset T(C)-2C is <=2h_C+4 with h_C(h_C+1)/2<=C. The base gap M+2-2C>=2M/E+2 exceeds this offset since M>=B^100. Thus the base matching classification is effective throughout the asserted interval.

For C>=4 the strict signed improvement is the exact cancellation of A46 Section 7. At a cross-pair anchor distinguish the C old deleted pairs (including both incident ones), the extra disjoint missing pair f, and the disjoint positive pair p. In the complete-base cycles avoiding all old pairs, the signed weight is
    (1-I_f)(1+I_p)=1+I_p-I_f-I_f I_p.
A permutation swapping f,p and fixing the old labels and the anchor makes the I_f and I_p sums exactly equal. Some allowed cycle contains both f,p: use the two anchor endpoints and then the two endpoints of each f,p, closing the six-cycle. So the signed cap at its maximal anchor is strictly smaller than the base C-matching count. The other cases from Section 3 (pendant and ordinary subdivision) are therefore strictly suboptimal. This completes the global finite proof.

## 7. Reproduction and limits

Run Python 3 standard library ../sims/parallel_effective12.py for exact scalar budgets: the scalable error bound uses monotonic powers from B>=10^30; signed augmentation, detachment, coefficient norm and overlap constants checked exactly, no graph census. Run Lean 4.36.0-rc2 ../sims/ParallelEffective12.lean: eight declarations compile, four axiom-free and four standard-only, including general cleared-denominator overlap gaps, hub neighbor bound and exact sign cancellation. The slot counting, graph reduction and real-analytic inequalities are mathematical proofs in prose, not fully kernel formalized.

This gives an explicit effective cutoff for the first parallel-hub phase with a fixed positive gap from C/M=1/2, including r=n. The next mesoscopic residual-clique and higher multi-hub intervals require distinct arguments; smaller n and the shrinking gap layer are not covered unless the displayed cutoff holds. Independent review and external priority remain open; no new original-problem count.
