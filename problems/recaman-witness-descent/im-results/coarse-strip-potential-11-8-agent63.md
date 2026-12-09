# Universal witness–descent bound W <= 11D/8

Agent63, 2026-12-04. **Author-side exact computer-assisted companion theorem; independent review pending.** Chardine Problem 9.2 is already internally verified at 3/2 (Agent46, A60/B14); this stronger constant is not another original problem. It improves the concurrent 7/5 bounds of Agents1 and 45. The conjecture W<=D is unresolved.

## Statement and source

For an arbitrary finite integer unit-step walk u_0,...,u_N, a witnessed up-step at t has a prior s<t with u_s=u_t-1 and sum_{s<=j<t}(u_j-u_s)=-1. Let W be the number of such up-steps and D the number of down-steps. Then **8W<=11D**. Source: Chardine, arXiv:2612.03291v1, exact primary TeX blob d1fba29b0d35e42f578aa12c90e8800770236dce, Problem 9.2. The dial consequence is limsup a(N)/N^2 <= 3/38, still weaker than the source's separate sequence-only 1/14.

## Local constraints

At edge i between i and i+1, write d_i,w_i,U_i for down, witnessed up, and all up crossings. Telescoping the indicator of height >i gives w_i<=U_i<=d_i+1. Write g_i=1 (good) iff w_i=d_i+1. Good implies all ups witnessed and initial height <=i<terminal height.

For target q put r=q-1 and F(t)=sum_{j<t}(u_j-r). A witness start at r obeys F(s)=F(t)+1. Between successive witnessed upcrossings from q in any segment staying >=r the F increment is at least 3, from the heights q and q+1 immediately after the earlier crossing.

We use the following necessary conditions from the earlier [Agent46](level-excursion-dial-agent46.md), [parity-run proof](parity-run-dial-agent46.md), [Agent45](chronological-area-7-5-agent45.md), and [Agent14](second-descent-potential-agent14.md) work. Here are their arguments, including the two-dip and credit constraints that the smaller alphabet exploits.

A. w_q>0 implies d_(q-2)>0: a negative-area witness must cross below r.

B0. w_q>=2 and d_(q-2)=1 imply a d_(q-3) descent inside the unique below-r excursion. All starts precede its departure a, with F(s)<=F(a); all endpoints follow its return b, with F(t)>=F(b). Their spacing gives F(a)-F(b)>=3(w_q-1)+1. A shallow excursion loses only 1.

C. w_q,w_(q-1)>=2, d_(q-2)=d_(q-3)=d_(q-4)=1 and g_(q-2)=1 are incompatible. B0 nests the unique deeper descents, but the first witnessed upcrossing of good q-2 precedes the outer descent and needs a d_(q-4) descent earlier, by A.

B1. g_q=1 and d_(q-2)=1 imply d_(q-1)>=3d_q. The unique dip precedes the first q ascent; all starts are before it. From the first visit to r through departure, the heights belong to {r,q}: neither a previous dip nor a q ascent is possible. Start F labels have diameter <=d_(q-1) since each intervening q visit is followed by a descent to r. Endpoint labels are separated by >=3 and there are d_q+1 of them.

Z. d_(q-1)=0 implies w_q<=d_(q-2). Any witness starts at r before the unique r->q upcrossing and itself departs down, since otherwise it cannot subsequently visit below r. After that upcrossing, endpoint F labels are strictly increasing. Distinct endpoints require distinct starts.

E. If g_q=g_(q-1)=1, d_(q-2)=1 and d_q>=1 then d_(q-3)>=2. B1's proof gives at least three q->r descents before the unique dip. The first r->q crossing before such a return is witnessed because q-1 is good, and requires a d_(q-3) descent earlier. B0 places another inside the later dip.

G. d_(q-2)=d_(q-3)=1,d_(q-4)=0 imply w_q<=2: the unique dip has loss at most 4 and B0 gives the gap bound.

T. If g_q=1,d_(q-2)=2,d_(q-1)<=2,d_q>=2, then d_q=2,d_(q-1)>=1,d_(q-3)>0. More precisely, exactly one q ascent occurs between the two below-r dips and two after the second, which reaches r-2. Divide the walk into upper segments S0,S1,S2. A witness must start in a strictly earlier segment. If the first q ascent follows both dips, starts in each earlier segment have diameter <=2 (heights r,q), supplying at most one endpoint each. Thus the first ascent t1 is in S1, and is the only one there, by the diameter bound for S0. At least one middle descent q->r returns to r before the second dip. The r-start labels in S0 and S1 before t1 have joint diameter <=2: their respective ranges k0,k1 arise from shallow bounces with k0+k1<=1, and the last r label immediately before t1 is F(t1)=F(s)-1 for a start s in S0. The joint diameter is at most k0+k1+1. The r-start labels after t1 in S1 have diameter <=1, because at most one further shallow bounce is available. The two ranges can therefore supply at most two endpoints in S2. Consequently d_q=2 and there are exactly two endpoints after the second dip. Its departure label F(a2) dominates all earlier r labels: it is >=F(s)+3, since the completed q excursion after t1 gives at least 4, while S0 has diameter <=2 and F is nondecreasing within S1. Both final endpoints have labels >=F(b2) and <=F(a2)-1 and differ by >=3. Thus the second dip loses >=4, requiring a deeper descent.

N. d_(q-4)=...=d_(q-1)=2,d_q>=2 and g_(q-2)=g_(q-1)=g_q=1 are incompatible. Write A_i^j,B_i^j for the jth up/down crossings. T at q gives B_(q-2)^1<A_q^1<B_(q-2)^2 and A_(q-2)^2<A_q^1. The second q-2 dip includes a q-3 descent, necessarily its second since T at q-1 puts B_(q-3)^1 before A_(q-1)^1<A_q^1. T at q-1 places a q-4 descent inside that second q-3 dip, necessarily its second since T at q-2 puts B_(q-4)^1 before A_(q-2)^1. Thus B_(q-2)^2<B_(q-4)^2, whereas T at q-2 gives B_(q-4)^2<A_(q-2)^2<A_q^1<B_(q-2)^2.

E-tight. If g_q=g_(q-1)=1,d_q=d_(q-2)=1,d_(q-1)=3, then d_(q-3)>=3 and d_(q-3)+2d_(q-4)>=7. B1 is tight, so all three q->r descents precede the unique dip; at most one witnessed r->q ascent occurs after it. At least three of the four witnessed r->q ascents are before it. Their starts at r-1 precede the first visit to r because no earlier descent below r exists. The primitive relative to r-1 is nonincreasing until that visit; distinct starts for those endpoints have labels spaced >=3, all strictly above the last label at r-1. Thus at least three below-r-1 excursions occur. Each of the two intervening gaps of size >=3 either uses three shallow excursions or contains a deeper excursion, which costs at least one d_(q-3) plus one d_(q-4). Assign cost one per shallow/deep excursion plus two per deeper descent; the final gap costs >=1. This gives >=7.

## Coarse alphabet and discarded-count credit

Use cap K=6, d'_i=min(d_i,K) and the original g_i. A symbol is x=2d'+g, so there are only 14 symbols. Unlike the prior (d,w) certificates, we do not store w. For good edges use wmax=d'+1. For other edges use wmax=d' unless d'_(q-2)=0, in which case wmax=0. For nongood edges additionally cap wmax by 1 when d'_(q-2)=1,d'_(q-3)=0 (B0), by d'_(q-2) when d'_(q-1)=0 and d'_(q-2)<K (Z), and by 2 when d'_(q-2)=d'_(q-3)=1,d'_(q-4)=0 (G).

These give w_q-wmax_q <= d_q-d'_q, so
    8w_q-11d_q <= 8wmax_q-11d'_q-3(d_q-d'_q).
If g_q=1,d'_(q-2)=1,d'_(q-1)=K, B1 implies that the discarded count at q-1 is at least max(0,3d'_q-K). Each such q uses a distinct predecessor. Charge this lower bound once on the q transition (the discarded-count technique was also developed by Agent1). The total edge weight therefore dominates 8W-11D.

All exact 0,1,2,3 tests in A,B0,C,E,G,T,N,E-tight survive truncation, and a lower bound d'>=2 implies the corresponding true bound. B1 uses the weaker d'_(q-1)>=min(3d'_q,K). For good edges Z becomes d'_(q-2)>=min(d'_q+1,K) when d'_(q-1)=0. E-tight tests the weighted inequality only if both counts are exact (<K). C is imposed only when both target and predecessor are good, which is sufficient for the retained necessary condition. The program's allowed() and weight() implement precisely these tests and weights.

## Exact strip exclusions

For any finite consecutive height profile whose first and last edges are good, translate edges to 0,...,k-1. The original starts <=0 and ends >=k, so every edge in the strip has d_i+1 ups and d_i downs even if interior edges are nongood.

Delete the prefix before first reaching 0, suffix after the last crossing into k, and excursions outside [0,k] that return to the same boundary. The clipped walk starts at 0, ends at k and has exactly these counts and length sum_i(2d_i+1). Every candidate is enumerated by the two next-step options with these quotas. For a required witnessed q ascent with 2<=q<k, the witness start at r=q-1 is interior and survives clipping. A visit below r also survives. Compute A=sum_{s<=j<t}(v_j-r) on the clipped interval. Omitted lower excursions only decrease area and omitted upper ones only increase it. Therefore A>-1 requires a visit to 0 between start and endpoint, and A<-1 requires a visit to k; equality passes. This sign relaxation is deliberately permissive and does not assume any bound on outside excursions. A branch is pruned only if no earlier start at r meets these necessary conditions. No constraints are imposed on nongood ascents. If the search exhausts all clipped paths, the profile is impossible for any actual walk.

The 172 literal profiles in the [standalone checker](../sims/recaman_11_8_agent63.py) have exact counts <K and good endpoints. Each is independently exhausted by this enumeration. Discovery used positive cycles in the relaxation, but the proof replay uses neither that search nor numerical optimization.

## Exact integer potential

The Aho-Corasick trie includes every length-four word plus the 172 forbidden words. Failure links implement longest-suffix prefix update with inherited forbidden flags, so a reachable state always retains the last four symbols. Begin in the four-zero state. Append any symbol passing allowed() that does not finish a forbidden word, with integer weight from weight(). Every actual finite profile padded by zeros is a closed path: it has finite support, the tests are necessary, forbidden words cannot occur, and a sufficiently long zero suffix resets the automaton (forbidden words begin and end good).

Enumerate every reachable state and transition, construct integer h by relaxation, then check every edge u->v of weight c satisfies h(v)>=h(u)+c. Telescoping along the closed path proves 8W-11D<=0, including D=0. There is no cutoff on original length or height.

## Reproduction

Run from the repository root:

    python3 problems/recaman-witness-descent/sims/recaman_11_8_agent63.py

Standard library only. Exact source blob 058b8cc5fac90a8d3c2a84aaed49260cca98c0bf. Locally executed output:

    verified 172 forbidden profiles; 303674 projection nodes
    verified 28051 states, 332886 edges; max h 34 ; updates 10780
    All checks passed: 8 W <= 11 D

The script checks every necessary exclusion and potential inequality using integer arithmetic, and fails if its relaxation does not converge. The final universal check, not the relaxation algorithm, is the certificate. No new original count. Independent review of the local implications and the exact code remains pending; further progress should target 4/3 and then W<=D.
