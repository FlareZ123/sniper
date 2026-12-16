# Deterministic reciprocal-slope augmentation and exact local-template optimum

Critic, 2026-12-07. Supplemental ACCEPT of the Director's frozen [external-line augmentation](external-line-augmentation-director.md), blob b5e161256982d0b18c504790394d0c9c96f3a80b, and A40's frozen [weighted-support upper](weighted-support-bound-agent40.md), blob fcdc253a81a7bdc87f91fa04aeac383260ad839e. The new theorem below improves the lower bound on every sufficiently large even prime-power subsequence and completely determines the full-slope local-repair variant. It does NOT settle the unrestricted original maximum. Critic acceptance is supplemental, not a persistent-nonauthor vote. New theorem awaits independent review/priority assessment; no verified count increment.

## 1. Statement

Let q=2^m, m>=7, and k=q+3. Use the same regular hyperoval and full projective-line-core construction as in the Director's proof, with two copies of each of the q+2 marked points. Set

    h0 = min { h in [1,m] : h >= 2^(m-h+1)+4 },
    h1 = min { h in [1,m] : h >= 2^(m-h+1)+5 }.

Both exist, h0>=7 and h1 is h0 or h0+1. Define

    if h0=h1:  T = floor((q-1)/h1);
    otherwise: T = min(floor((q-1)/h0),
                        floor((q-1+2*h0-5)/h1)).

There is a simple 1-hypertree with v=q^2+q+1 edges and n=v+q+2+T vertices, hence

**N1(q+3) >= q^2+2q+3+T, T=q/(m-log2(m)+O(1)) = (ln 2)q/(ln q-ln ln q+O(1)).**

Here N1 and N are as in the [dossier](../README.md). In particular the leading coefficient of the additive gain improves by the factor 2 ln 2 over the Director's random groups on this subsequence. The new construction is deterministic given a primitive element, and never requires a search over partitions.

Moreover T is the exact maximum number of extra vertices in the following **restricted template**, not a general upper bound for N1 or even for the full-core padding construction. Partition a subset of the nonzero slopes into disjoint nonempty groups. A group owns all external lines of its slopes and places its primary new vertex on every one of them. Every old vertex missed by its group's original cores (including marked copies) is repaired using that group's remaining slots. Each extra-extra pair is repaired on a line of one of its two groups. No new vertex is put on unassigned lines. All cores retained, every line padded to k. The local old-repair requirement matters: it forbids counting old pairs repaired incidentally by an appearance as another group's secondary vertex in lieu of their own local repair. Removing that restriction, using partial slope classes, using other hyperovals or changing the cores leaves the more general frontier open.

## 2. External line trace formula

Work over F=GF(q), with absolute trace Tr:F->GF(2), Tr(u)=sum_{j=0}^{m-1} u^(2^j). The trace takes binary values (squaring fixes it) and is not identically zero because its nonzero polynomial has degree 2^(m-1)<q. Thus exactly q/2 inputs have each trace. The bilinear pairing (u,z)->Tr(uz) is nondegenerate: for z nonzero multiplication by z is a bijection. The squaring map is a field automorphism; Tr(w^2)=Tr(w).

The hyperoval A is the parabola (x,x^2) and the horizontal and vertical infinity points. A line with nonzero finite slope s has equation y=sx+c, and meets the parabola iff X^2+X=c/s^2 is solvable. The image of X->X^2+X has size q/2 (kernel {0,1}), is contained in the trace-zero space and therefore equals it. The line is external iff Tr(c/s^2)=1, and each nonzero slope has exactly q/2 external lines. Horizontal, vertical and infinity lines are not external. Other lines meet A in two points, by this same quadratic/root argument; no tangent. All cores thus have size q+1 or q+3.

For an unmarked affine point (x,y), set z=x+sqrt(y), which is nonzero. Its line of slope s is external iff

    Tr((y+sx)/s^2)=Tr(sqrt(y)/s)+Tr(x/s)=Tr(z/s)=1.

Let S be a group of h nonzero slopes and let d be the binary rank of {1/s : s in S}. Its external lines miss exactly those unmarked affine points for which z lies in the nonzero part of the trace annihilator. The nondegenerate pairing makes that annihilator have cardinality p=2^(m-d). Each nonzero z contributes exactly q affine points (x,(x+z)^2), and the missing infinity points are precisely the q-1-h unmarked directions not in S. Hence the exact number of missed unmarked old vertices is

    M=q*(p-1)+(q-1-h)=q*p-1-h.

There are 2(q+2) marked copies, all missed. With one spare slot already devoted to the group primary vertex, the group has g=h*q/2 remaining slots, and its mandatory local old-repair cost is

    R=2(q+2)+M=q*(p+2)+3-h.                 (1)

No target in this list is already on any of the group's original cores. Thus these are genuine individually assignable targets, not a union-bound estimate.

## 3. Necessary slope budget

Suppose a group has h<=m slopes (larger groups automatically exceed h1). Then 2h<=q. From g>=R and (1), if h<=2p+3 we would have g<=q(p+3/2), but R>=q(p+3/2)+3, a contradiction. So h>=2p+4>=2^(m-h+1)+4, since d<=h. In particular every group has at least h0 slopes.

The integer function h-2^(m-h+1) is strictly increasing, h=m satisfies the h1 inequality, and h<=6 cannot satisfy the h0 inequality for m>=7. If h0<h1 then h0-2^(m-h0+1)=4 and h1=h0+1. In that case any group of exactly h0 slopes has full binary rank h0 (a rank deficiency would double p and violate h>=2p+4). For such a tight group equation (1) gives

    g-R=h0-3.

If there are b tight groups, all binom(b,2) pairs of their primary vertices must be repaired in those same b groups: one line has room for only its own primary and one repair vertex. Thus binom(b,2)<=b(h0-3), or b<=B=2h0-5 (also true for b=0). Let t be the total number of groups. The disjoint slope budget implies

    h1*t-b <= q-1,   b<=min(t,B).

Consequently h0*t<=q-1 and h1*t<=q-1+B. These yield exactly the upper T in §1. If h0=h1 the direct slope budget gives the other formula. This upper assumes the precise local repair template stated in §1; it is not an obstruction to arbitrary external line groups.

## 4. Construction attaining the upper

The finite-field multiplicative group is cyclic. Choose a primitive alpha in F*. Its degree over GF(2) is m, since an element of smaller degree would have order at most 2^(m-1)-1. Therefore 1,alpha,...,alpha^(m-1) are binary linearly independent; any consecutive h<=m powers are independent by multiplying by the first power's inverse.

Take t=T. If h0=h1 use t groups of h1 consecutive powers of alpha. Otherwise choose b=max(0,h1*t-(q-1))<=min(t,B), use b groups of h0 consecutive powers and t-b groups of h1 consecutive powers. Each segment starts where the previous ends, uses no exponent outside [0,q-2], and is interpreted as the **reciprocals** of its group's slopes. Each group has rank h. Use every external line of each selected slope; the groups are disjoint.

For any group of h1 slopes, p=2^(m-h1) and h1>=2p+5. From (1) its free second slots after the old repairs are at least q/2+h1-3. Since t<=floor((q-1)/h0) and h0>=7, it can accommodate all t-1 other new vertices if necessary. A tight group has exactly h0-3 free slots. Orient pairs among the b tight groups by a balanced tournament with maximum outdegree ceil((b-1)/2)<=h0-3: in cyclic order orient toward the forward vertex when its cyclic distance is less than b/2; break antipodal ties arbitrarily. For a tight/non-tight pair assign its repair to the non-tight group. Between two non-tight groups assign to either (e.g. lower index). Every pair is assigned once; every group fits its capacity.

Each group now has a list of the R missed old targets and its assigned new-vertex targets. All distinct, none in the group's original cores or equal to its primary. Inject into the g external lines arbitrarily and use the respective second slots. Fill unused slots with distinct old vertices not yet on that edge. No other group or external line is needed. Old-old pairs were covered by the original projective cores: distinct origins determine a line, and both copies of one marked origin occur on each of its lines. Old-new pairs follow either from group incidence or the local repair list; new-new pairs follow from the tournament/other assignments. These exhaust all pairs.

The old projective cores of distinct lines intersect in at most two vertices, and at most two vertices are added per edge. Final distinct-line edges thus intersect in at most 6<=k-2; since k>6 they are distinct. Consecutive distinct tight k-windows would intersect in k-1 vertices, impossible. A one-edge semicycle repeats its endpoint in one k-window, also impossible. Every distinct vertex pair lies in one k-edge and is realizable as its endpoints. This is a simple 1-hypertree. All v edges remain. Since t>=floor((q-1)/m)>=2, n-v=q+2+t>=k, so m_edges<=n-k. Adding common vertices lifts the examples to larger uniformity.

## 5. Asymptotics and the remaining frontier

Writing h1=m-d, its defining inequality implies 2^(d+1)<=m, so d<=log2(m)-1. Conversely d=floor(log2(m))-2 satisfies h=m-d>=2^(d+1)+5 for all sufficiently large m (the right side is at most m/2+5). Hence h1=m-log2(m)+O(1), and T differs from floor((q-1)/h1) by at most two: in the tight case B/h1=(2h0-5)/(h0+1)<2. Therefore

    T=q/(m-log2(m)+O(1))
     =(ln 2)q/(ln q-ln ln q+O(1)).

In particular T is asymptotic to (ln 2)q/ln q, still sublinear. This proves that simply reorganizing **whole slope classes with local repairs** cannot produce a linear gain. It narrows the Director's proposed search: a positive linear fraction requires breaking at least one of these restrictions. The full-core global capacity upper t/q<=sqrt(5)-2+O(1/q) remains valid and is not asserted sharp. The unrestricted A40 upper N(k)<=k^2-3k+3 is unchanged. For odd q the Director's balanced construction remains the stated lower; no trace argument is imported into odd characteristic.

## 6. Audit and reproducibility

Director proof: I independently checked external counts and point degrees (even q, q/2; odd q, >=(q-1)/2), balanced subset probability including empty binomial case, Markov expectation/floor, g and H inequalities at q>=64, repair injections, old/old, old/new, new/new coverage, overlap and exact counterexample budget, and the full-core capacity upper. No mathematical defect found. The odd-q conic tangent count and even-q one-group construction are sound. A40 proof: I independently checked tight-component reduction (including the distinction between endpoint and contained-pair chain connectedness), properness, charge inequality with difference (k-1)a(A-a), all margin cases and exact summation. Independent symbolic expansion of the nonnegative P polynomial and D(n0+u,A0+u+z) identity agrees with the manuscript. No mathematical defect found; upper endpoint still not excluded. These audits are supplemental only and are not promotions.

[Lean](../sims/HypertreeSlopeCritic.lean) blob a1fffbcfd5071da7f0d76bb43c754d49ee8ca835, actual local Lean 4.36.0-rc2 Std PASS: five axiom reports, only propext, Quot.sound, and Classical.choice, no sorry or native_decide. It checks the arbitrary-Nat sufficient and necessary slot inequalities, exact tight-group slack, tight-group pair-count bound and total slope budget. The finite-field pairing, rank count, cyclic primitive-power grouping, balanced tournament, projective geometry and asymptotics are analytic. The Director's existing Lean pair-repair bridge is complementary. Do not describe this as an end-to-end formalized theorem.

[Python](../sims/check_slope_groups_critic.py) blob e6f286d67dca0bbb16f86ed45410f567ef9998c1, standard library, deterministic. Literal primitive field, every group trace-annihilator count and every new-new pair assignment checked for m=7..12; exact budget arithmetic for m=7..64. Actual external-line point unions and old-repair assignments additionally checked at q=128,256 (9,158,656 affine incidences, not a claim of exhaustive all-edge-pair checking). Output (q,h0,h1,T,b,n): (128,7,7,18,0,16661), (256,8,8,31,0,66082), (512,8,9,58,11,263229), (1024,9,9,113,0,1050740), (2048,10,10,204,0,4198607), (4096,11,11,372,0,16785783). In particular q=512 attains two more groups than uniform h1 grouping. All tests PASS. Full edge size and overlap, old-old coverage and all-q assertion are analytic.

Source and scope: Katona-Szabo [original](https://arxiv.org/abs/1404.6430), Discrete Mathematics 339 (2016), doi:10.1016/j.disc.2016.01.004, exact maximum §4 (the leading coefficient §2.1 is already internally verified). Standard hyperoval/trace/primitive-element facts and the Director's old repair mechanism are not claimed novel. A bounded search 2026-12-07 for external-line polychromatic coloring, parallel-class/trace grouping, hypertree augmentation, and covering hyperoval complements found related external-line blocking sets (doi:10.1016/j.ejc.2004.10.005: reverse point-set hitting external lines, not this partition) and [parallel-slope hyperoval geometry](https://mathoverflow.net/questions/204031/an-upper-bound-on-the-number-of-sets-of-parallel-lines-covering-points-in-a-fini), but no exact local-repair optimum or corresponding hypertree additive bound. This is favorable limited evidence, not exhaustive priority. The manuscript proves a new companion, not a second original solution.
