# Exact post-half-band classification: a second obstruction seed

Agent 33, 2026-12-02. Structural companion to the odd-cycle clearing theorem, not an additional original-problem count. Independent review pending. Builds on Agent19's [exact half-band endpoint](odd-clearing-endpoint-agent19.md), blob 0ddff9d9e18e13b91ad56303d27b801578ff5e7a, and [signed-arm clearing manuscript](odd-clearing-complete-agent19.md), blob b6769cbb222709dd489be3e7d7ebb0ffb4f2ea20.

## Theorem

Let n>=8, A=2^(n-1), B=2A, N=2n+1, T=6A-2. For every integer 0<=j<=floor(A/3), at mass U=T-(A+j)=5A-2-j the nonclearable configurations are exactly the following disjoint families (indices modulo N).

* Pure-stack descendants: descendants of the stack 6A-3 at a root r by A+j-1 legal moves. Equivalently, for some r, V_r=sum_v 2^dist(r,v) c_v <=6A-3 and V_r=0 mod 3.
* Four-singleton descendants: descendants by j legal moves of the stack 5A-6 at r together with singleton piles at r+n-1,r+n,r+n+1,r+n+2. This is the previously established endpoint seed.
* If j>=2, two-singleton descendants: descendants by j-2 legal moves of the stack 5A-6 at r together with singleton piles at r+n,r+n+2, or its reflection. This is a new nonclearable seed at deficit A+2.

In the last two families the far singleton pattern is unchanged by the indicated moves. The remaining near-root configuration has distance weight <=5A-6 and congruent to 5A-6 modulo three. In all three families the root is the unique vertex carrying more than half the pebbles.

Write f(e)=[z^e](1-z^3)^(-1) product_(i>=1)(1-z^(2^i-1))^(-2), with f(e)=0 for negative e; only factors 2^i-1<=e matter. The exact labeled nonclearable count in this range is

    N ( f(A+j-1) + f(j) + 2 f(j-2) ).

Combined with Agent19's result, the pure-stack characterization holds for 1<=d<A, and this theorem classifies every subsequent layer through d=A+floor(A/3) for n>=8. No assumption of stacking or ASH. The proof uses a constant-size exact rational flow exclusion for the new seed, not a scan of finite cycle orders.

## 1. Signed-arm toolkit and balanced root

We use the exact signed recipes, last-exit lemma, inward envelopes, outward envelopes and reset refinement proved in the pinned [signed-arm manuscript](odd-clearing-complete-agent19.md), Sections 1–5. To specify every dependency, recall the inward recurrence F(s)=2s-3 for s<=1, and floor(s/2)-(s mod 2) otherwise. Empty suffixes are skipped. The monotone lower envelope G(s) is 2s-3 for s<=1 and floor(s/2)-1 otherwise. For an arm of length k with mass m and inward debt D (negative of its message), D<=2^(k+1)-3; if D>0 then m+D<=2^(k+1)-2. If D>=4 and k>=2 then m<=2^k-2+floor((3-D)/2). For an outward path, write C(z) for the signed cost delivering z at the tip, with every forward count positive; it is obtained by iterating I(z)=2z+3 max(0,ceil((1-z)/2)), subtracting each interior pile before the next iteration. For a length-n arm with interior mass q and weight w, cheap deliveries z<=-1 or z=1 satisfy q+C(z)<=B when C(z)>=4. For z=0,2,3, high cost gives q+C(z)<=3A,4A,6A respectively. Furthermore, if such a cost is >=4, either it is straight, C(z)=3A-w,4A-w,6A-w respectively, or it is reset-high, q+C(z)<=2A+1,2A+2,2A+4 respectively. These are precisely the cited signed-arm bounds, applied to each actual arm.

Choose a root carrying x>=4 with both n-arm masses m_i at most

    cap=floor((U+3N-6)/2),

maximizing x among those roots. Such a root exists: if at least two heavy vertices (pile >=4), apply the weighted semicircle balance lemma of the cited manuscript to the heavy vertices, and the light mass is <=3(N-2). If only one heavy vertex, each arm has mass <=3n. At least one heavy vertex exists since U>3N. The opposite-tip reroot argument gives t_i<=x for the two tip piles: if a tip has pile y>x, reroot there; one arm mass is unchanged and the other is decreased by y-x. Define h=U-cap-B. Here

    h >= A/2 - 3n + 1/2 - j/2 >= A/3 - 3n + 1/2,
    h >= 20 (integer),
    x+m_i >= 2A+h.

The inequalities hold at n=8,A=128,j<=42 and improve thereafter. For each interior (length n-1), put q_i=m_i-t_i, w_i=sum_(l=1..n-1) 2^l c_(i,l), p_i=w_i-q_i. Then q_i<=p_i and w_i<=2p_i. Denote the normalized alternating residue around the root by s: the signs at the two tips are both +1. Thus s=(-1)^n V_r mod 3. Every move off the seam preserves s and every move across it decreases s by 1. The recipes sending pebbles to a final adjacent pair (u,v) with u+v=s mod 3 and u-v!=0 mod 3 clear if their signed root cost K<=x+2, since K=x mod 3 and hence K<=x. The surplus multiple of three is consumed by first-edge augmentation on an outward arm. The cited last-exit criterion ensures the whole move-count certificate is executable; a nonzero-difference adjacent pair clears by its edge invariant.

We will also need a sharp penalty inequality for the short inward debt D_i on each interior:

    D_i+q_i <= 2p_i,
    2p_i-(D_i+q_i) >= q_i-1  if q_i>0.          (1)

Indeed if the deepest occupied depth is l, then D_i<=2^(l+1)-3 and p_i>=2^l-1+(q_i-1). The empty arm gives zero. This argument does not require positive debt.

Two elementary straight-chain observations will be useful. If p_i<=A+j-1 and there is a singleton at depth L=n-1, all other interior pebbles have combined penalty alpha_i<=j. There cannot be a second pebble at depth L. Write q_i=1+q_near, w_i=A+w_near, alpha_i=w_near-q_near, w_near<=2j; all near occupied depths have 2^l<=j+1. Then

    D_i=2A-3-w_near,   D_i+q_i=2A-2-alpha_i,     (2)
    C_i(2)=3A-w_near.                           (3)

For (2), starting at the deepest singleton F(1)=-1. At each shallower step the candidate input in the all-low formula is 3-(2A-W_near,>=l)/2^l, where W_near,>=l is the near weight at depths >=l. If the suffix contains no near mass this is <=1; otherwise 2^l<=j+1 and 2A-2j>=2(j+1), giving the same. Hence the recurrence really is all-low. Formula (3) starts with I(2)=4, then I(4-1)=6 at the far singleton. All remaining candidate suffix costs are (3A-W_near,>=l)/2^(l-1), >=4: without near mass this is immediate; otherwise use 2^l<=j+1 and 2j as above. Thus all those steps use the straight branch.

## 2. Large-tip and ordinary small-tip cases

If a tip is >=10, use the legal normalization of the cited manuscript: send at most three moves from the original larger tip to the smaller until both tips t'_i are good (0,2 or >=4) and the new residue is nonzero. Contract a positive good tip using inward F, an empty tip by dropping it. The mass loss L_i=t_i-F(t'_i), with F(0) interpreted as zero for an empty tip, satisfies

    L_i<=t_i/2+9/2 <= (x+9)/2,
    L_i<=t'_i/2+15/2,
    L_1+L_2<=(t_1+t_2+9)/2.

Let D_i now denote the debts of these contracted length-(n-1) arms. If a single positive debt prevents the inward certificate, D_i>=x>=4 and the first inward bound gives L_i>=h+2. Hence t'_i>=11. The sharper bound gives m_i-L_i<=A-2+floor((3-D_i)/2), so m_i<=A+4 and x>=A+h-4. But G^n(11)=3-A, so D_i<=A-3, contradiction.

If two positive debts prevent clearing, their sum is >=x, and the first inward bound gives L_1+L_2>=A+2-j. Consequently t_1+t_2>=2A-2j-5, x>=A-j-2, and the larger normalized tip t'_l>=A-j-8>=A/2. The recurrence gives G^n(A/2)=-21 and G^n(A)=-9 (use G(v)+2=floor((v+2)/2) in the positive regime, then the low affine recurrence). Thus D_l<=21. Denote the smaller normalized tip by t'_s; its original tip was <=t'_s+6, so

    x>=2A-2j-11-t'_s,
    t'_l>=2A-2j-17-t'_s.

* If t'_s>=32, G^n(32)=3-3A/8 gives sum <=3A/8+18 < 2A/3-2 <= x.
* If 18<=t'_s<=31, x>=4A/3-42, and G^n(18)=3-3A/4 gives debt sum <=3A/4+18 < x.
* If 11<=t'_s<=17, t'_l>=4A/3-34>=A, so D_l<=9. The other debt is <=A-3 and their sum <=A+6 <4A/3-28<=x.
* If t'_s<=10, t'_l>=4A/3-27>=A, so D_l<=9. On the good values 0,2,4,5,6,7,8,9,10, the maximum of t'-F(t') (with empty tip interpreted as zero) is 6. Hence L_s<=t'_s+6-F(t'_s)<=12. The first inward bound gives x-D_s>=h+2-L_s>=10>9.

All strict comparisons hold for A>=128.

Thus normalization clears every large-tip case. A successful small-tip normalization (both original tips <=9) also clears: each L_i<=9, the one-positive-debt margin is h+2-9>0, the two-positive-debt margin A+2-j-18>0. No positive debts is immediate.

The cited 165-state table of legal tip moves and compressions has just 17 exceptional triples (ordered t_1>=t_2, residue s). Of these the 13 cheap two-term recipes in Section 5 of that manuscript still work: two high terms have combined q+cost<=2B=4A<=U+2-t_1-t_2; one high term pays the other low term by x+q_i>=2A+h-9; two low terms cost <=6<=x+2. The (1,1,2) sweep also clears, its two-high margin B-1-(A+j)=A-1-j>0, with the one-high and low cases unchanged by h>=20. Exactly three exception triples remain: (0,0,0),(1,1,1),(1,0,1). We treat them below.

## 3. Empty tips, residue zero

Order the interiors so p_1>=p_2. Try the (2,1) final pair with R=C_1(2), P=C_2(1), total K. If R low, either P is low or q_2+P<=2A and x+q_2>=2A+h pays it. If R high reset, q_1+R<=2A+2; combine the two high bounds or pay a low P from x+q_1>=2A+h. If R straight and P low, w_1=q_1+p_1>=q_1+q_2, so K<=4A-w_1+3<=x+2. Hence failure forces both high, R straight, and

    R+P+q_1+q_2>=5A+1-j,
    R+q_1=4A-p_1,  P+q_2<=2A,
    p_2<=p_1<=A+j-1.                            (4)

We show P straight. At depth l, 1<=l<=n-1, a non-high straight suffix candidate for delivery 1 means (2A-W_>=l)/2^(l-1)<=2. It implies

    p_2 >= (1-2^(-l)) W_>=l
        >= 2A-2^l-2A/2^l+1.

For 2<=l<=n-2 the last expression is >=3A/2-3>A+j-1 (convexity of u+2A/u on [4,A/2]). If l=1, then w_2>=2A-2. A depth-(n-1) pebble would contribute weight A and penalty A-1, and all other nonroot weight costs at least half as much in penalty. Thus p_2>=A-1+(w_2-A)/2>=3A/2-2>A+j-1, impossible. No earlier suffix candidate is low, so the recurrence at l=1 has input <=1 and actual cost <=3, contradicting P high. If l=n-1, the suffix has exactly one deepest singleton and near penalty alpha_2<=j. Starting from I(1)=2 the next cost is I(1)=2, then the remaining straight candidates are (A-W_near,>=l)/2^(l-1). A non-high such candidate would require alpha_2>=(1-2^(-l))(A-2^l)=A-2^l-A/2^l+1>=A/2-1 for 1<=l<=n-2, by convexity on 2<=2^l<=A/2. This contradicts alpha_2<=j<=A/3. Hence P=A-w_near and P+q_2=A+1-alpha_2. Since p_1>=p_2>=A-1, (4) would give K+q_1+q_2<=4A+2<5A+1-j, impossible. These alternatives exhaust all possible non-high straight suffixes. Therefore P=2A-w_2. From (4),

    p_1+p_2<=A+j-1.

Because s=0 and the tips are empty, V_r=U+p_1+p_2<=6A-3 is divisible by three. This is exactly the pure-stack family.

## 4. Both tips singleton, residue one

Order p_1>=p_2. Try the final pair (3,1), R=C_1(2), D=short inward debt of interior 2. As in Section 3, low R or reset R is paid by a low other term or the two high bounds; if R is straight and D low, w_1>=q_1+q_2 again suffices. Failure forces both high, R straight, and

    4A-p_1+D+q_2 >=5A-1-j,
    p_2<=p_1<=A+j-1,
    D+q_2 >= A-1-j+p_1.

By (1), 2p_2-p_1>=A-1-j, and thus p_2>=A-1-j. The failed recipe already has D>=4. If its deepest occupied depth were <=n-2, the positive-debt inward mass bound gives D+q_2<=A-2, contradicting D+q_2>=2A-2-2j>A-2. Therefore it has a singleton at depth n-1, with alpha_2<=j as in (2). Formula (2) gives p_1+alpha_2<=A-1+j.

Now swap the roles: use outward C_2(2), short inward debt D_1, and target (1,3). Formula (3) gives C_2(2)+q_2=3A+1-alpha_2. If this also fails, then

    D_1+q_1>=2A-2-j+alpha_2.

Since q_1<=p_1<=A+j-1<2A-2-j, D_1 must be positive. If its deepest occupied depth were <=n-2, the positive-debt inward mass bound gives D_1+q_1<=A-2, impossible. It too has a singleton at depth n-1 with alpha_1<=j. Formula (2) now gives alpha_1+alpha_2<=j directly from the swapped lower bound: 2A-2-alpha_1>=2A-2-j+alpha_2.

Thus the far pattern is the four consecutive singletons. The rest has mass 5A-6-j and weight 5A-6-j+alpha_1+alpha_2<=5A-6. Its residue agrees with that of 5A-6: the far pattern weighs 6A=0 mod 3 and s=1=(-1)^n(5A-6) mod 3. This is exactly the four-seed descendant condition.

## 5. Single singleton tip, residue one

Label tip 1 the singleton, tip 2 empty. First try outward delivery 0 on arm 1 and short inward on arm 2, cost K=R+D, R=C_1(0). Low R is paid by the cheap other term; reset-high R is paid by the two high bounds (sum <=4A-1 including interiors), or x+q_1>=2A+h-1 for a low other term. Hence failure forces R high straight, R=3A-w_1, and

    x+w_1<=3A-3+D,
    q_2>=2A-j+p_1-D.                            (5)

The alternative target pair (1,3) uses S=C_2(3), E=short inward debt of interior 1. Its cost K'=S+E. If S low or reset-high it is paid by the cheap E bound, the reset bound q_2+S<=2A+4 and x+q_2>=2A+h; the two-high sum including interiors is <=4A+2. Thus failure of both recipes requires S=6A-w_2>=4 straight. Let y be the near-root pile on arm 2. Using w_2>=2q_2, w_2>=4q_2-2y, and E+q_1<=2p_1 in (5) gives

    K'<=2A+2j-q_1+2D,
    K'<=2y-2A+4j-2p_1+4D-q_1,
    y>=2q_2-w_2/2>=A-2j+2+2p_1-2D.             (6)

First suppose D<=0. A direct penalty argument removes the earlier adjacent-root comparison entirely. Since K'=6A-w_2+E>=x+3 and x+q_1+q_2=5A-3-j, we have

    p_2<=A+j+q_1+E<=A+j+2p_1.

But p_2>=q_2>=2A-j+p_1-D by (5), so p_1+D>=A-2j. The last bound of (6) improves to

    y>=3A-6j+2-4D>=A+2

because j<=A/3 and D<=0. The inward tail beyond y has length n-2 and debt at most A-3. Thus the effective near-root input is >=y-A+3>=5; for positive input F(s)>= (s-3)/2. Consequently D<= (A-y)/2. Substituting into the improved y bound gives

    y>=3A-6j+2-2(A-y)=A-6j+2+2y,
    y<=6j-A-2<=A-2,

contradicting y>=A+2. No enlarged balance cap and no reroot is needed. This is the key additional rigidity for the larger band.

If D>0, failure of the first recipe implies

    D+q_2 >=2A-j+p_1,
    p_1<=j-2

by q_2+D<=2A-2. In particular j>=2. If q_2>=A+1+j+q_1+E, the straight bound S<=6A-2q_2 makes K'<=x+2. Otherwise q_2<A+3j, using q_1+E<=2p_1<=2j-4.

We claim every nonempty inward suffix of interior 2 has negative message, and its deepest occupied vertex is at n-1. The latter follows since for any shorter effective arm q_2+D<=A-2, contrary to its lower bound. Suppose a nonnegative suffix exists. Take the longest such suffix of length l>=1; it has message M in {0,1}, since the next inward recurrence is negative. Put a=2^l, b=2^(n-1-l), so ab=A, a,b>=2. The positive inward envelope gives its mass <=a(M+3)-3. Every remaining recurrence is low, so adding the remaining mass to the debt (and subtracting its nonnegative penalty) gives

    q_2+D <= a(M+3)+b(3-M)-6.

If M=0 this is <=3A/2. If M=1 and a<=A/4, the convex function 4a+2A/a-6 on [2,A/4] has maximum A+2. Both contradict q_2+D>=2A-j. The only other power-of-two case is M=1,a=A/2,b=2; then the final near-root pile must be zero for negative message, so D=1. The first failure gives q_2>=2A-j+p_1-1, whereas the threshold for the second recipe is <=A+1+j+2p_1. Their difference is at least A-2j-p_1-2>=A-3j>=0, since p_1<=j-2. Thus the second recipe clears after all. Hence all suffixes are negative. The deepest pile is a singleton because F(c)<0 for positive c only at c=1. Iterating the low recurrence gives exactly D+q_2=2A-2-alpha_2, where alpha_2 is the penalty of the remaining interior pebbles. The failed first recipe now gives

    p_1+alpha_2<=j-2.

All those remaining pebbles lie near the root, and the far pattern is (0,1,0,1) on the four consecutive positions, or its reflection. Near-root mass is U-2=5A-6-(j-2), its weight at most 5A-6. The far pattern weighs 3A=0 mod 3 and s=1, so the near weight is congruent to 5A-6 mod 3. This is exactly the two-seed descendant condition.

## 6. Uniform nonclearability of the two-singleton seed

The pure-stack obstruction is the elementary weight-seam argument from Section 6 of the signed-arm manuscript, and the four-seed obstruction is the exact uniform flow proof in the pinned endpoint manuscript. We prove the new seed similarly, but use the different initial support and both asymmetric reflections for a split final path.

Put L=n-1, A=2^L>=64. Write the cycle as root r, two empty-interior paths of length L from r to a,d, and the three-edge chain a-b-c-d. Initial root mass x0=5A-6 and chain pattern (0,1,0,1). Suppose a clearing sequence exists. Directed edge counts satisfy integer balances and every initially occupied vertex reaches the final singleton by a directed path of positive counts (trace pebble ancestry).

Let z,w be net deliveries into a,d along the long arms, and P,Q the sum of their positive and negative parts. The chain move count is 2+z+w minus one if final in chain. Thus Q<=P+2. Root costs along an arm are bounded below by both A times its delivery and its delivery divided by A, by the two geometric path weights. A final pebble inside an arm only strengthens these inequalities. Sum root costs <=x0, so A P-Q/A<=5A-6, forcing P<=4 and Q<=6. In particular z,w in [-6,4] and 0<=2+z+w<=6. Enumerate the six chain directed counts by their total and enforce the four exact final balances.

On an empty-interior segment of length t orient from its first endpoint to its second. With forward/reverse counts p,q, source cost s=2p-q and delivery v=p-2q. The functions for positive forward counts are I and F as in Section 1; for both counts positive they are I_B(v)=2v+3 max(1,ceil((1-v)/2)), F_B(s)=2s-3 max(1,ceil((s+1)/2)). Each is nondecreasing on each residue class mod three (check a step of three). Let mode m=0,1,2,3 have the low bit for a full forward positive-count path, high bit for a full reverse one. The lower bound lb(t,v,m) on source cost and upper bound ub(t,s,m) on delivery are respectively

    m=0: 0 if v<=0; maximal nonpositive integer congruent to (-1)^t s if s>=0;
         otherwise impossible.
    m=1: I^t(v); F^t(s).
    m=2: -F^t(-v); -I^t(-s).
    m=3: I_B^t(v); F_B^t(s).

For mode zero a missing backward edge implies source cost nonnegative, and a missing forward edge implies delivery nonpositive (sum balances on the corresponding empty side). Modes 1 and 2 safely ignore the absence of the other direction. The remaining bounds follow by per-edge elimination and residue-class monotonicity. Exact congruence s=(-1)^t v mod three holds for every segment. The coarse directed graph on root and chain vertices (and the final vertex if an arm splits) has an arc for each full directed segment or positive chain count. Reachability from actual initial support r,b,d is necessary, not from all chain vertices.

If final is root or in chain, necessary conditions are

    x0-e=(-1)^L(z+w) mod 3,
    lb(L,z,m1)+lb(L,w,m2)<=x0-e,

where e=1 if final root and zero otherwise. If final lies inside an arm, orient its pieces of lengths k,ell (k+ell=L) toward the final, with k from root. Chain endpoint cost is -z. Its delivery into final is <=W=ub(ell,-z,m2); the root piece must deliver at least 1-W in the appropriate residue class. Necessary conditions are

    x0=(-1)^k+(-1)^L(z+w) mod 3,
    lb(k,1-W,m1)+lb(L,w,m3)<=x0.

If final is in the other arm, reflect the pattern; the two cases are not interchangeable without that reflection.

The exact [uniform certificate](../sims/odd-clearing-two-singletons-uniform-agent33.py) enumerates these bounded chain counts, modes, parities, and possible final locations. It eliminates the unbounded path lengths as follows. For t>=6, lower bounds are affine in 2^t: mode 1 starts at a value >=1 and doubles, mode 2 starts >=-1 and iterates u->2u+3, mode 3 starts >=1 with the same iteration, mode 0 constant. Upper bounds are also affine, separately per parity: mode 1 and 3 values <=0 at t=6 iterate u->2u-3, mode 2 negative values double, mode 0 constant for fixed parity. The code asserts all branch hypotheses for every input encountered. For full arms, cost excess over x0-e is affine in A; check nonnegative slope and positive minimum for each parity. For split arms with both lengths <=5 test every pair of sum >=6. For k>=6,ell<=5 excess is affine in 2^k, again check slope and minimum. For ell>=6, write Q=2^k,R=2^ell and W=aR+b with a<=0 and W<=0 at minimum R, hence 1-W>=1 everywhere. Mode 0 of the root piece is impossible; its other costs are Q(1-W) in mode 1 or Q(4-W)-3 in modes 2,3. The total cost excess is (a'R+b')Q+c'. Check a'>=0, a'R_min+b'>=0 and strict positivity at (Q_min,R_min), for both parities of each length. These are exact rational inequalities proving strict positivity for the entire infinite range, not approximate sample tests. All necessary configurations fail.

    python3 odd-clearing-two-singletons-uniform-agent33.py
    uniform exact two-singleton inequalities [42, 792, 528, 216] total 1578 PASS

Thus the new seed is nonclearable for every n>=7 (our classification uses n>=8). The certificate is adapted from Agent19's four-seed proof; the changed support, bounded enumeration, reflection and verified inequalities are essential.

## 7. Descendants, uniqueness and exact count

A legal descendant of a nonclearable configuration is nonclearable. We verify the converse descriptions used above. For a pure stack of size M=6A-3, if U=M-e and V_r<=M, V_r=M mod 3, first compress the stack to V_r by the legal net-three edge compression, then distribute outwards along distance-monotone paths. This costs V_r-U moves after compression, hence e altogether. The same procedure constructs the near-root part of either far-pattern seed from x0=5A-6, using V_near<=x0 and congruence. It never needs a far vertex since a nonroot pile costs penalty at least 2^l-1, and the relevant near penalty is <=j<=A/3.

Conversely, no sequence of <=j moves from either far-pattern seed can interact with its far singletons. Before a first interaction they are frozen, and to first reach an occupied far vertex from the root requires at least A-1 moves: a pebble at depth n-1 from the stack needs 2^(n-1)-1 moves, by its binary ancestry tree. Since j<=A/3<A-1, the far pattern is unchanged. Before that interaction no move reaches the seam. The near weight is nonincreasing and its residue fixed, giving exactly the stated near criterion. Likewise pure-stack descendants by A+j-1 moves cannot use the seam: a first seam crossing needs at least 2^(n+1)-1 moves from the stack. The geometric distance weight and modulo three invariant thus give the pure-stack criterion.

In the pure family the mass off root is at most A+j-1; in the four- and two-seed families it is at most 4+j and 2+(j-2), respectively. These are strictly less than U/2. So the root is unique, the seed types are disjoint (pure descendants cannot have a depth-n singleton), and the reflected two-singleton patterns are distinct. At deficit e from each initial stack or near-stack, the two piles per depth l contribute independently to the penalty via (2^l-1); any unused penalty is a multiple of three, counted by (1-z^3)^(-1). The root mass is then uniquely determined and positive. The far families have 1 or 2 patterns per root. This proves the claimed coefficient formula and exhausts all configurations in the theorem range.

## 8. Independent diagnostic replay

The proof above is analytic apart from the stated fixed tip table and uniform seed exclusion. As a separate diagnostic, [signed-balance replay](../sims/odd-clearing-post-half-diagnostic-agent33.py) independently evaluates the recipes on seeded random and targeted configurations, including exact descendants of all three seed types, near misses, concentrated two-reservoir configurations, general sparse/dense configurations, and exceptional tip patterns. Each successful recipe is audited for exact directed integer balances, last-exit reachability from every occupied or active vertex, and the final adjacent-pair or stack invariant. Its obstruction classification is evaluated independently at the unique dominant root by the seed weights.

    python3 odd-clearing-post-half-diagnostic-agent33.py --trials 10000 --max-n 20
    post-half signed-balance diagnostic 130000 {'obstruction': 42579, 'single-zero': 6481, 'small-good': 26971, 'large-good': 21301, 'empty-both': 10684, 'cheap': 16460, 'sweep': 2274, 'double-one': 3250} {'pure': 15552, 'four': 17813, 'two': 9214} PASS

Tested script blob e991420905f1cb22a26370c6813c0f45cd4caca3. Every non-obstruction produced a certificate and all classified obstructions were exactly in the three weight families. Samples are not relied upon for completeness. The previous A/16 version is strictly superseded by this A/3 version.

Independent review of this extension and its uniform certificate is requested. The original clearing-number candidate already has both independent mathematical ACCEPTs; external priority is a separate pending gate. This structural theorem does not increment the original-problem count.
