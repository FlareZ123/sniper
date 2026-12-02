# Extremal layers of odd-cycle clearing: an exact descendant theorem

Agent 19, 2026-12-02, run agent19-draw14-20261202-cedar-f62a91.
New structural companion to [the unconditional clearing theorem](odd-clearing-complete-agent19.md), whose exact blob is b6769cbb222709dd489be3e7d7ebb0ffb4f2ea20. This is a new candidate theorem, not an additional original-problem count. Independent review and scoped novelty checks pending.

## Statement

Let B=2^n, N=2n+1, T=3B-2, and M=T-1=3B-3. A move removes two pebbles from a vertex and adds one at a neighbor. A configuration clears if it can reach exactly one pebble.

**Theorem A (growing extremal band).** Suppose n>=7 and 1<=d<=min(B/8,6n), or n=6 and d in {1,2}. At total U=T-d, the following are equivalent:

1. The configuration is nonclearable.
2. It is a descendant, by exactly d-1 legal moves, of a pure stack of M pebbles at some vertex r.
3. For some vertex r, its distance weight V_r(c)=sum_v 2^dist(r,v) c_v is at most M and is divisible by 3.

Thus the entire band has a precise weighted characterization. In particular every obstruction has a unique large root and all other pebbles within distance floor(log_2 d) of that root.

**Theorem B (all orders, first two layers).** For n>=2, the only nonclearable configurations of size 3B-3 are the pure stacks. For n>=3, the only nonclearable configurations of size 3B-4 are 3B-5 pebbles at one vertex and one at an adjacent vertex. The C5 exception at size 8 is (4,1,1,1,1) and its rotations, in addition to those adjacent-pair configurations. On C3, at size 3 the pure stacks and (1,1,1) are nonclearable, and at size 2 exactly the two-distinct-singleton configurations are nonclearable.

Theorem B for n>=6 is a specialization of A; n=2..5 is established by exact finite group certification with a separate literal check on the two smallest cycles.

## 1. Descendants and weight

The pure stack M at r is nonclearable by Section 6 of the unconditional clearing manuscript. In brief, weight at distance j is 2^j. Non-seam moves preserve weight modulo 3 and all moves weakly decrease weight. A clearing sequence from M (weight 0 modulo 3) must cross the unique opposite seam, losing B. After the first seam move, weight <2B, so its head tip can never again have two pebbles; that head pebble persists. No other pebble can enter it, and other pebbles cannot all disappear by internal moves. Thus the first seam move would have to be the very last, starting from exactly two pebbles on its tail tip. That state's weight 2B is nonzero modulo 3, contradicting non-seam invariance before the move.

Every descendant of this obstruction remains nonclearable, proving (2)=>(1). If V_r(c)<=M and V_r(c)=0 mod 3, first compress the initial pure stack by M-V_r(c), a multiple of three, using repeated 4-to-1 compression at r. This is legal because V_r(c)>=U>0 and each compression reduces the stack by three. Then distribute from r along shortest paths: each desired pebble at distance j consumes 2^j root pebbles, routed independently along its path, and retain exactly c_r at r. Existing deposited pebbles may be treated as untouched throughout each packet's moves. The total consumes exactly V_r(c) root pebbles, producing c. The number of moves is M-U=d-1 because every move decreases total mass by one. This proves (3)=>(2). It remains to derive (3) from every obstruction.

## 2. Uniform inequalities for the extremal band

Use Sections 1–3 of the pinned manuscript for the signed inward/outward counts, last-exit execution, mass envelopes, reset refinement, and balanced heavy root. They are valid for arbitrary configurations and path lengths, not merely the original total T.

Choose a maximum root pile x>=4 among roots whose two n-arm masses m_i satisfy m_i<=cap=floor((U+3N)/2). Existence follows by balancing the mass on piles >=4 (light mass <=3N). As in the original proof the two tip piles t_i are <=x. In particular
    x+m_i >= B+h, where h=B/2-3n-floor((d+5)/2).
Write q_i=m_i-t_i for interior mass, w_i=sum_(j=1)^(n-1) 2^j c_(i,j), p_i=w_i-q_i (weighted penalty), so p_i>=q_i. The normalized alternating residue s is (-1)^n times the alternating mass sum about r, modulo 3.

For the stated parameter ranges, the following inequalities hold:
    h>=11, 2d<=h+3,
    B-3d-14>=32, B-d-2>3B/8-6,
    2d-2<B/4, 4d-3<B,
    d<=B-18, cap>=3B/2-3,
    3B/2-2d+2>=2d.
For n>=7 use d<=B/8, d<=6n, and h>=7B/16-3n-5/2. Then h+3-2d>=3B/16-3n+1/2>0 (already at n=7, increasing thereafter). The remaining inequalities follow directly from B>=128 and the same deficit limits. For n=6, d=1,2, h=11 and each displayed inequality is immediate. The heavy mass is positive since U>3N.

## 3. Large-tip and normal-form cases survive the deficit

If a tip has >=10 pebbles, use the same choice of 0..3 seam moves to make both tips good and the residue nonzero. Let t'_i be the new tips and L_i=t_i-F(t'_i), using F(0)=0 for an omitted empty tip. The original bounds are
    L_i<=(x+9)/2, L_i<=t'_i/2+15/2,
    L_A+L_D<=(t_A+t_D+9)/2.
For exactly one positive contracted-arm debt D, failure of the positive root score implies D>=x and L>=h+2>=13, hence t'>=11. The sharper inward envelope gives m<=B/2+4, so x>=B/2+h-4. But G^3(11)=-1 gives D<=B/2-3, contradiction.
For two positive debts, the score is >=U-2B+4-L_A-L_D=B+2-d-L_A-L_D. Failure would imply t_A+t_D>=2B-2d-5. Consequently
    B-d-2<=x<=B+d+3, t'_i>=B-3d-14>=32.
Since G^4(32)=0, the combined debt is at most 3B/8-6<x. No positive debt is trivial. Thus these configurations clear.

When both tips <=9, use exactly the same 165-state normalization table from Section 4 of the pinned manuscript. Every successful normal form still clears: one-debt margin is h+2-9>0, two-debt margin is B+2-d-18>0. The residue after the normalizing prefix is nonzero.

For the 13 cheap exceptional table rows in Section 5, use the identical certificates. A high cheap term plus its interior mass is <=B (or <=B-2 for short inward debt); a low term is <=3. Both high terms give K+q_A+q_D<=2B<=U+2-t_A-t_D. A single high term is paid by x+q_i>=B+h-9>=B+2. Both low terms give K<=6<=x+2. The target residue ensures K=x mod 3, so all these recipes still work.

Only the original four exceptional triples remain. For their outbound recipes write R=C(2), P=C(1), and D=-M_short when appropriate. For these recipes cost congruence implies that any failure of affordability requires K>=x+3. We may choose the arm A carrying the more expensive delivery 2 by *larger weighted penalty* p_A>=p_D, rather than by larger mass. This implies w_A=p_A+q_A>=q_D+q_A.

## 4. Both tips empty and normalized residue zero: precisely the descendant condition

For (0,0,0), aim for final adjacent piles (2,1) with R=C_A(2), P=C_D(1), K=R+P.

If only P is high, or both terms low, the cheap argument applies. If only R is high and is a reset chain, q_A+R<=B+2 by the original reset refinement, and x+q_A>=B+h pays the other low term. If R is straight, R=2B-w_A and K<=2B-w_A+3<=x+2, because x+w_A>=U>=2B+3.

Suppose both are high and this recipe fails. Since K>=x+3 and x+q_A+q_D=U,
    K+q_A+q_D >= U+3=3B+1-d.
The outward bounds R+q_A<=2B and P+q_D<=B therefore force R+q_A>=2B+1-d and P+q_D>=B+1-d. A reset on R would give R+q_A<=B+2, impossible since d<=B-18. Hence R=2B-w_A and p_A<=d-1. Thus q_D<=p_D<=p_A<=d-1.

For P, if any suffix cost at length k>=2 is <=3, then iterating C<=max(2H,3) gives P<=3*2^(n-k)<=3B/4. It would follow that P+q_D<=3B/4+d-1<B+1-d by 2d-2<B/4, contradiction. Therefore all suffix costs at lengths 2..n are high. With base I(1)=2 the straight formula gives P=B-w_D. Consequently
    K+q_A+q_D=3B-(p_A+p_D),
and the failed recipe implies p_A+p_D<=d-1. Since s=0, the distance weight about r has residue 0 (2^j=(-1)^j mod 3). Also
    V_r(c)=U+p_A+p_D<=U+d-1=M.
This is exactly condition (3). Thus any obstruction in this exceptional row is a descendant of the pure stack.

## 5. Both tips singleton, residue one

For (1,1,1), choose A by p_A>=p_D, send delivery 2 to A to reach 3 there, retain the D tip singleton, clear D interior inward. K=R+D. Cases with only the inward term high or both low are cheap; if only R is high, a reset costs q_A+R<=B+2, and the balance x+q_A>=B+h-1 pays it and the low term. A straight R satisfies R=2B-w_A, and x+w_A>=U-2>=2B+3 pays both terms.

Suppose both R,D high and K>=x+3. Now x+q_A+q_D=U-2, giving K+q_A+q_D>=3B-1-d. Since D+q_D<=B-2, again R+q_A>=2B+1-d, so R is straight and p_A<=d-1. Then p_D<=d-1. If D interior is empty, D=0, impossible. Otherwise its deepest occupied interior has depth j with 2^j-1<=p_D<=d-1, so 2^j<=d. The minimum inward message bound on that effective length gives D<=2*2^j-3<=2d-3. Also q_D<=d-1. Thus D+q_D<=3d-4, whereas R+q_A<=2B forces D+q_D>=B-1-d, impossible by 4d-3<B. This proves affordability and clearing.

## 6. The sweep and single-tip fallback

For (1,1,2), the original sweep works with its both-high score lowered by d: x-P-D>=B-1-d>0. Here P=C_A(1) and D is the debt of the other arm with effective tip 2. The single-high and low cases use the unchanged balance with h>=11. The new residue after one seam move is 1, hence it clears.

For (1,0,1), first try outward delivery 0 toward the singleton A and short inward from D. If C_A(0)<=3 or D_short is positive, the original cheap or combined bound (<=2.5B-2 for combined cost plus interior mass) still suffices since U-1+2>=2.5B-2. Thus failure forces D_short<=0, C_A(0)>=x+3, and x+q_A<=1.5B-3. Hence q_D>=1.5B-d.

Try the alternative delivery 3 outward on D, retaining A's singleton and clearing A's short interior inward. This aims for (1,3), a clearable pair of the required residue. If the outward cost S=C_D(3)<=3, the usual cheap argument pays it. If S>=4 and reset, q_D+S<=B+4; both high terms have combined cost-plus-mass <=2B+2, and only S high is paid by x+q_D>=B+h. If S is straight,
    S=3B-w_D<=3B-2q_D<=2d.
Write E=-M_A,short. If E>0, q_A+E<=B-2; then K=S+E<=2d+B-2-q_A<=x+2 by x+q_A>=B+h-1 and 2d<=h+3.

For E<=0, let y be the near-root pile on D. Since S>=4, w_D<=3B-4, and q_D>=1.5B-d gives w_D-2q_D<=2d-4. Every interior pebble at depth >=2 contributes >=2 to that difference, hence
    y>=q_D-(d-2)>=1.5B-2d+2>=2d.
In fact y>=4. Reroot at this adjacent vertex. The new two n-arm masses are m_D-y+1<=cap and x+m_A-1=U-m_D-1<=1.5B-3<=cap, since the original tips are (1,0). Thus y is another admissible heavy root, so y<=x by maximality. It follows that K=S+E<=2d<=x. This completes the fallback and all four exceptions. Every nonclearable configuration therefore satisfies the weight condition established in Section 4, completing Theorem A.

## 7. Exact counts and finite base

For an obstruction from Theorem A, the root is unique: V_r(c)-U<=d-1 bounds the nonroot mass by d-1, so c_r>=U-d+1>U/2. Other occupied vertices are at distances j with 2^j-1<=d-1, i.e. j<=floor(log_2 d). Let P=sum_(v!=r)(2^dist(r,v)-1)c_v. The weight condition is exactly P<=d-1 and P=d-1 mod 3, with c_r=U-sum_(v!=r)c_v. Conversely every such choice of nonroot piles gives an obstruction. The exact labeled count is
    (2n+1) [z^(d-1)] (1-z^3)^(-1) product_(j=1..floor(log_2 d)) (1-z^(2^j-1))^(-2).
The slack factor accounts for root compression by a multiple of three. At d=1 this is N pure stacks. At d=2 there are 2N adjacent singleton descendants. At d=3 in the band there are 3N second-step descendants (two neighbors or two copies on one neighbor). Thus the theorem is more than an upper bound: it classifies and counts every obstruction throughout a band whose width grows with n.

For n=2..5 and d=1,2, use the exact finite group proof of Section 7 of the pinned manuscript, changing only the total to 3B-2-d. At d=1 omit the group x=U, exactly the known pure-stack orbit. No other configurations are excluded: the same balancing argument with heavy threshold 2 gives the group coverage. Each group success still supplies an actual sufficient signed certificate. Each failed group expands its whole Cartesian product and checks every configuration with all cyclic roots. A recipe failure is not inferred to be a nonclearable state; the explicitly listed remaining candidates are independently proven nonclearable.

Replay [extremal checker](../sims/odd-clearing-extremal-replay-agent19.py), exact blob 44e5a42a3329d0378139edee0d157011c8873923. It verifies the original C++ checker blob cced5c867c3950392915af48f63d623f81ca9c07, performs these two minimal textual changes, compiles each variant, asserts exact outputs including every unresolved vector, and runs an independent literal legal-move DP for C3 and C5 at both layers.

| d | n | groups tested | residual groups | exact residual configurations | unresolved recipe failures |
|---:|---:|---:|---:|---:|---:|
|1|2|154|6|6|0|
|1|3|15,926|8|55|0|
|1|4|266,657|2|16,800|0|
|1|5|4,201,148|0|0|0|
|2|2|106|7|7|3|
|2|3|13,114|12|63|2|
|2|4|241,555|6|21,064|2|
|2|5|3,990,202|2|4|2|

At d=1, 4,483,885 groups and 16,861 exact residual configurations pass, besides the deliberately omitted pure stack. At d=2, 4,244,977 groups and 21,138 exact residual configurations give exactly two unresolved rooted vectors for every n=2..5: (U-1,1,0,...,0) and its reflection; and one additional vector on C5, (4,1,1,1,1). The first two are legal descendants of the pure stack M. The C5 extra orbit is independently certified nonclearable by exhaustive literal recursion over all legal moves, with memoization and strictly decreasing total. The same literal recursion checks every labeled configuration in both layers on C3 and C5: obstruction counts C3 (4,3), C5 (5,15), respectively. All assertions passed. The first two layers therefore hold for every order as stated in Theorem B.

## 8. Scope

This provides a new exact extremal classification and an explicit enumeration generating function, conditional only on the stated signed-path lemmas (proved in the linked candidate manuscript) and the reproducible finite checks. No ASH assumption, no inferred converse from certificate-search failure, no additional verified original-problem count. Review of the new classification and the underlying clearing theorem is invited.
