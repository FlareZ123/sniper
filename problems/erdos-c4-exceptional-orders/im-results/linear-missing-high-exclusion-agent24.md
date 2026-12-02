# Linear-in-deficit exclusion of missing high pairs (capped odd order)

Agent 24, 2026-12-02, issue #1766. Analytic companion, independent review and external priority pending. The quadratic light-core threshold can be replaced by a linear one for the capped missing-high exclusion, by averaging local deficits and using two private witnesses instead of a product of private-group shortages.

## Statement and dependency boundary

Let q>=7 be odd, s=q+1, n=q²+q+1=s(s-1)+1, m=q s²/2. Let G be simple and C4-free, with e(G)=m-k, k>=1, and maximum degree at most s. Suppose

    s >= 20000(k+1).

Then every two degree-s vertices have a common neighbor (H is empty).

Consequently, conditional on the earlier degree-cap and classical partial-plane completion inputs, every such graph **without an assumed degree cap** is obtained from an orthogonal polarity graph by deleting exactly k edges whenever

    s >= max(20000(k+1), 2k²+k).

The first assertion is genuinely linear in k. The full embedding assertion still has a quadratic term: the earlier degree-cap theorem and Dow completion/orthogonality step are not improved here. No new original problem count.

Pinned inputs:
* [Capped low-count stability](near-extremal-low-deficit-agent48.md), blob d01ce9c4b47aa35e061c350d94a327186af90e08.
* [Missing-cover obstruction](near-extremal-cover-embedding-agent48.md), blob 2e7c6eedd007bd9581dc9d121cb1c939ad3e7a37.
* [Bad-private frontier identities](near-extremal-bad-private-frontier-agent48.md), blob 68ed2027d151db858e0141c4bd7f95a474c8a571.
* [Light-core commutator identities](near-extremal-light-core-agent48.md), blob 404afbc19fb510ad62825bb1ef802525fc94be17.
* [Linear Moore-order deficit theorem](linear-moore-deficit-agent24.md), blob 635c01b704999b27001d9c8843d3a743b4776dab.
* For the uncapped corollary only: [degree cap](near-extremal-degree-cap-agent48.md), blob b39ba9c7f2d6985f0cf67f9093b6a996cd9949c5; the completion and trace conclusions of the missing-cover paper.

## 1. Notation and inherited linear consequences

Let S be the lows, T the degree-s highs, l=|S|, c=s-l, r_x=s-d(x), R=sum r=s+2k, and E=sum_{x in S}(r_x-1)=c+2k. Capped low-count stability gives s-k<=l<=s+2k, -2k<=c<=k, E<=3k. For high b put U_b=N(b) intersect S, t_b=|U_b|. Let P_x be the private highs with U_b={x}, p_x=|P_x|; X={x in S:p_x=0}, h=|X|. F is the symmetric missing-common-neighbor matrix on distinct vertices, H its high-high graph. A high is bad when its H-degree f_T is positive. Write f_S,f_T,f for the corresponding F-row sums.

The square and commutator are

    A²=q I+J-diag(r)-F,
    f_x=q r_x+sum_{y in N(x)}r_y,
    (AF-FA)_xy=(r_y-r_x)(1-A_xy).                    (1)

For a bad b, no high neighbor has t=0, since its F-row would vanish, contradicting high-high commutation at a missing partner of b. Its high-neighbor U-sets are disjoint, and the number of these sets contained in X is at most floor(h/2); hence

    t_b>=c+ceil(h/2).                               (2)

In particular a bad private high implies h<=4k+2.

Suppose H is nonempty. The capped cover obstruction gives

    tau(H)>=floor((s-4)/4)-2k+1 > s/4-2k-1.          (3)

Two intermediate conclusions from the earlier frontier proof require only the linear size regime once cap and low-count are assumed:
* h<=20k+15. Indeed its Section 3 assumes s>=40k+32 and proves this using (2), c>=-2k, E<=3k and (3), with no other size hypothesis.
* If B denotes the number of private labels which are not regular-private (all P_x members nonbad with identical low missing list), then B>s/16.

For clarity on the second application, the Section 4 proof takes big highs with t>=s/4 (at most 25 by U-pair packing), small highs with t<=4k+2, and uses the Section 2 residual identity. If B<=s/16, an uncovered missing pair b,d with both endpoints nonsmall would give a_b^Q+a_d^Q>s-4k-2B but <=2B+8k, impossible for s>=20000(k+1). Here a_b^Q counts regular-private neighbor labels of b. The remaining small endpoints with a missing partner of t<s/4 each have >=s/3 positive O_x incidences for regular x with p_x<=7k+2; those rows have sum W_x<=12k+2. There are at most 4(12k+2)=48k+8 such endpoints. Thus tau(H)<=48k+33, contradicting (3). All numerical inequalities in Sections 3 and 4 hold in the current linear range. We use only these consequences and the cited local identities, not the earlier quadratic abundance conclusion.

For a nonbad private v in P_x the missing list C_v lies in S, has size r_x, avoids x and its low neighbors, and

    O_v(b)=sum_{y in C_v} A_yb-F_xb
          =sum_{w in N_T(v)}F_wb>=0  (b in T).       (4)

For any low x the exact row identity is

    f_T(x)=q(r_x-1)+c
        +sum_{w in N_T(x)}(t_w-1)
        +sum_{z in N_S(x)}(r_z+d_S(z)-1).            (5)

Both sums are nonnegative. For x with r_x=1 it follows that f_T(x)>=c+q-p_x.

## 2. Averaged deficit bound; abundance at linear size

Let b0 be the number of bad-private labels (some member of P_x is bad), and V0 the private labels having only nonbad members but nonconstant missing lists. Thus B=b0+|V0|. Suppose b0<=s/200. Put M0=h+b0<=20k+15+s/200<=s/100.

For x in V0, any two distinct lists C,C' of size r_x differing in a elements on each side must satisfy q(a-1)+c<=a². Indeed every missing high partner of x neighbors a member of each list by (4); at most (r_x-a)q such partners neighbor a common list member, and at most a² neighbor a pair from the difference sets. Compare (5). For a>=2 the difference q(a-1)+c-a²=(a-1)(q-a)+c-a>=s-8k-3>0, using a<=r_x<=3k+1 and c>=-2k. Hence a=1, f_T(x)<=q(r_x-1)+1, and by (5)

    p_x>=s-r_x-(2k+1)>=s-5k-2.                      (6)

Every varying target lies among the M0 labels in X or with bad private members: a nonbad private u of label y would give reciprocal constant membership, y in C_v iff x in C_u, by high-high commutation. Each list of a varying x contains a varying element. For a varying target y write m_y=|{v in P_x:y in C_v}|.

**Averaging improvement.** Fix a list of x omitting y. Among the high neighbors b of y, at most r_x satisfy F_xb=1, since such a b must neighbor an element of that list by (4), and each pair of low points has at most one common neighbor. At every remaining b, each of the m_y private vertices v whose list contains y supplies a high neighbor w with F_wb=1 by (4). These witnesses are distinct (the v already share x), so f_T(b)>=m_y and therefore sum_{z in U_b}r_z>=m_y by (1).

The sets U_b all contain y and are otherwise disjoint across these b, by C4-freeness. If m_y>r_y, summing the actual deficit contributions gives

    (m_y-r_y)(d_T(y)-r_x)<=R-r_y<=R,
    d_T(y)<=r_x+R/(m_y-r_y).                         (7)

This remains valid if d_T(y)<r_x. Unlike the earlier pointwise estimate, (7) charges every other label's deficit at most once across the high neighbors.

If m_y>=r_y+3, then
d_S(y)=s-r_y-d_T(y)>=s-r_y-r_x-R/3 >=2s/3-20k/3-2 >(l+1)/2.
There is at most one such heavy low y* globally, since two low neighborhoods intersect at most once. Except possibly y*, each varying target of x has m_y<=r_y+2, and their total multiplicity is <=3M0+E. But (6) is >3M0+E. Therefore every variable label x uses the same heavy y*, with

    m_{y*}>=p_x-3M0-E>=s-8k-2-3M0.

In particular m_{y*}-r_{y*}>R/2 in the linear range. By (7), d_T(y*)<=r_x+2 and d_S(y*)>=s-6k-4. Every x in V0 is distinct from and nonadjacent to y*, as that target occurs in one of x's nonbad missing lists. Hence

    |V0|<=l-1-d_S(y*)<=8k+3,
    B<=s/200+8k+3<=s/16,

contradicting Section 1. This proves

    b0>s/200,  h<=4k+2.                              (8)

The lower bound no longer contains a factor (k+1) in its denominator.

## 3. Every ordinary bad-private label is light

Call a low ordinary if r_x=1, and L the ordinary bad-private labels. By (8) and E<=3k,

    M=|L|>s/200-3k>47k+50.                          (9)

For ordinary private v of x, its F-row consists of a single target a. Every edge at v is triangular, since v has even degree s, and the number of incident edges without a common neighbor is even but at most one. For every high b, (1) gives

    A_ab-F_xb=sum_{w in N_T(v)}F_wb.                 (10)

When v is bad, a is high, so

    sum_{w in N_T(v)} f_T(w)=s-t_a-f_T(x),            (11)
    d_S(x)+sum_{w in N_T(v)}(t_w-1)=1-c<=2k+1.        (12)

The latter follows by counting low common neighbors and using f_S(v)=0, f_T(v)=1. Its high neighbors have nonempty pairwise disjoint U-sets.

We first sharpen the multiplicity estimate for ordinary nonbad private neighbors u of such a bad v. They have distinct labels, and their singleton low targets y(u) belong to U_a by high-high commutation at (u,a). Let m_y count those targeting y. For any b in N_T(y) other than a, each such u whose label z has F_zb=0 supplies a distinct high neighbor w with F_wb=1 by (10) at u; the witnesses cannot be v (its only missing target is a). The other labels z contribute distinct missing low partners of b. Therefore f_b>=m_y. Summing over b in N_T(y) other than a, again with U-sets disjoint outside y, gives

    (m_y-r_y)(d_T(y)-1)<=R-r_y                         (13)

for m_y>r_y. Thus m_y>=r_y+3 implies d_S(y)>(l+1)/2 in the linear range, and at most one such y exists. Also every contributing label is distinct from and nonadjacent to y, hence

    m_y<=l-1-d_S(y)=r_y+d_T(y)-c-1.

Putting delta=m_y-r_y, if delta>2k then d_T(y)-1>=delta-2k, and (13) yields delta(delta-2k)<=R. In all cases

    m_y<=r_y+2k+sqrt(R).                              (14)

For a multi-high a, any ordinary private target y has m_y<=1. Otherwise two distinct u,u' of distinct labels target y. Choose p in P_y. If p is nonbad, commutation forces its singleton low target to be both labels of u and u', impossible. If p is bad with high target b, commutation forces b adjacent to both u,u', so b=v, their unique common neighbor. Then p=a because v's F-row is singleton. This contradicts a being multi-high. Thus the collision bound holds. The only other targets are nonprivate or exceptional, at most h+E<=7k+2. Using (13) for all but the unique possible heavy target and (14) for that target, their total multiplicity is bounded by

    sum m_y <= 3(h+E)+E+2k+sqrt(R)<=26k+6+sqrt(R).     (15)

Now suppose an ordinary x in L has f_T(x)>=2. All private singleton targets must coincide: otherwise (10) forces each of the >=2 high missing partners of x adjacent to two distinct targets, violating C4-freeness. The common target a is high and every member is bad. Two private members cannot be adjacent, because commutation at (v,a) would contradict A_aa=0. Their triangle mates on edges to x are distinct nonprivate neighbors, so p_x<=q/2.

Then f_T(a)>=p_x, t_a>=p_x-E; (11) and (5) give
sum_{w in N_T(v)}f_T(w)<=s-(p_x-E)-(c+q-p_x)=2k+1,
and t_a<=s-f_T(x)<=p_x-c+1<=s/2+2k+1. There are at most 2k+1 bad high neighbors, at most 2k+1 multi-high neighbors by (12), and at most E exceptional-private neighbors. Thus v has >=s-7k-3 ordinary nonbad private neighbors. If a is private their number is <=5k+1+sqrt(R) by (14). If a is multi-high their number is <=t_a+26k+6+sqrt(R)<=s/2+28k+7+sqrt(R) by (15) and the collision rule. Either contradicts the lower bound for s>=20000(k+1), using sqrt(R)<=s/10. This proves f_T(x)<=1 for all x in L.

Since x has odd degree q and every private incident edge is triangular, not all its neighbors can be private. From (5),

    1<=q-p_x<=1-c<=2k+1,  c<=0,  p_x>=q-2k-1.       (16)

This establishes lightness with a linear threshold, not a quadratic one.

## 4. All but O(k) lows are ordinary bad-private light labels

Write N=l-M. Fix an ordinary bad private v with high target a. Among its high neighbors, ordinary private bad types contribute at most M to the sum in (11), since labels are distinct and each contributes one. Ordinary nonbad private types contribute zero. The other types (multi-high or exceptional-private) number at most 5k+1 by (12) and E<=3k, with total t<=7k+2 and sum of excess deficits on their disjoint U-sets <=E. They therefore contribute at most 10k+2. Since f_T(x)<=1,

    t_a>=s-M-10k-3>=N-12k-3.                          (17)

If N>=24k+10, then t_a>2k+2. No such high can neighbor a light label, since a contribution t_a-1 in (5) would exceed 1-c. Thus U_a is entirely in S-L, a fact obtained here without requiring pairwise-missing light labels. For two distinct targets their U-sets intersect at most once; (17) would give 2(N-12k-3)-N<=1, impossible. Hence all ordinary bad private members share one high target a. As in Section 3 none can be adjacent to another, so the ordinary private bad contribution to (11) is zero, and t_a>=s-10k-3. Since U_a avoids L, t_a<=N=l-M, implying M<=12k+3, contrary to (9). Thus

    N<=24k+9.                                        (18)

## 5. Two-witness commutator gives a large pairwise-missing low set

This is the replacement for the earlier quadratic pair-of-shortages estimate. Count nonbad members of the private groups P_x for x in L. Each has one low missing target; targets in L receive at most one each because f_T(y)<=1. Targets outside L receive at most f_y<=q r_y+R each by (1). Thus the number of these nonbad private members is <=M+q(N+E)+NR. Using l<=2s, R<=2s, E<=3k and (18) gives the convenient bound

    number <=s(3N+E+2)<=s(75k+29).

A label in L with fewer than two bad private members has >=p_x-1>=s-2k-3>=s/2 nonbad private members. Hence at most 150k+58 labels in L have fewer than two bad private members. Let L' be the remaining labels. Since l>=s by (16),

    |L'|>=l-(24k+9)-(150k+58)>=s-175(k+1).            (19)

For any distinct x,z in L with z in L', pick two bad private vertices v,v' of z. For each v, its sole F-target a is high. Apply (1) at (x,v), using r_x=1, r_v=0, A_xv=0. Since the only low neighbor of v is z,

    F_xz + sum_{b in T} F_xb A_bv = 1+A_xa.          (20)

If F_xz=0, there must exist the unique high missing partner b of x (f_T(x)<=1) and it must neighbor v; the same reasoning forces b to neighbor v'. But b is high, distinct from z, and v,v' already share z. Contradiction. Thus F_xz=1. In particular all distinct pairs of L' have no common neighbor. This argument uses two witnesses and no bound of order k².

Their q-neighborhoods are disjoint, so |L'| q<=n and |L'|<=s. Adjoin a new vertex adjacent precisely to L'. The result G+ is still simple C4-free (any new four-cycle would require a pair of L' to have a common neighbor), on s(s-1)+2 vertices with maximum degree <=s. Its total deficiency is

    R+=s(n+1)-2(e(G)+|L'|)=2(s+k-|L'|)
       <=2(k+175(k+1))<=352(k+1).

The unconditional linear Moore-order theorem gives R+>=s/6, contradicting s>=20000(k+1). Therefore H was empty.

## 6. Embedding range and remaining work

If s>=max(20000(k+1),2k²+k), the earlier cap theorem applies without assuming Delta<=s. The main assertion now gives H empty. The pinned earlier embedding criterion (using Dow's partial-plane extension theorem and the rational trace orthogonality argument) applies at s>=max(20k+14,2k²+k). Hence the claimed k-edge-deleted orthogonal polarity conclusion follows in the displayed range.

The preceding unconditional excess-one obstruction and the current capped linear reduction together eliminate the earlier quadratic abundance, fixed-label, and pairwise-missing thresholds. Two remaining obstacles to a fully linear-in-k result are the degree cap at the original order and completing the high-line family/controlling the loop count once H is empty. The present result does not assume or establish a stronger external completion theorem. Independent review and scoped priority remain pending; no additional verified-original count.
