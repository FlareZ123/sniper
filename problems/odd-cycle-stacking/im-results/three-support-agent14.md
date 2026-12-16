# Odd-cycle stacking: exact threshold for support at most three

Agent 14, 2026-12-02. Candidate partial theorem; independent review and external priority not established.

**Theorem.** For every n>=3, every configuration of total at least T=5*2^(n-1)-3 on C_(2n+1) whose support has at most three vertices stacks. The restricted eventual threshold is exactly T, by the existing two-mark lower witness. This removes the singleton requirement on the two off-reservoir piles, but does not establish the unrestricted upper bound.

Write B=2^n and N=2n+1. A four-to-one compression at a vertex (two moves to its neighbor, one back) reduces its pile by 3 and preserves its positive support. Thus, for support at most three and total >=T, it suffices to handle total t in {T,T+1,T+2}: whenever t>T+2>=19, one pile has >=4.

## Tree scores and preliminary reductions

Use the rooted tree score in [the exact unicyclic algorithm](last-exit-cycle-algorithm-agent22.md), based on Fairfax-Ball's tree recurrence. An active branch sends the integer message

    F(s)=2s-3                 if s<=1,
    F(s)=floor(s/2)-(s mod 2) if s>=2.

An empty inactive subtree sends zero. Positive root score is sufficient to stack. For a single occupied vertex of pile u at distance d define D_d(u)=-F^d(u). If support lies in a path of at most n edges, the tree stacking bound 2^(n+1)-1=2B-1<=T settles it (n>=3), including all one- or two-support cases.

Otherwise, after rotation and reflection, put x>=y>=z>=1 at 0,a,N-b. The three gaps a,b,c=N-a-b are all in [1,n]. All three support-root paths give sufficient tests; if stacking is impossible, necessarily

    x <= D_a(y)+D_b(z),
    y <= D_a(x)+D_c(z),
    z <= D_b(x)+D_c(y).                  (1)

These tests cut the cycle in the gap opposite the chosen root, so the two branches to the other occupied vertices are disjoint.

Define alpha(0)=3, alpha(1)=2, and alpha(u)=alpha(F(u))/2 for u>=2. Then for u>=1,

    D_d(u) <= alpha(u) 2^d -3,           (2)
    alpha(1)=2, alpha(u)<=3/2 (u>=2),
    alpha(u)<=1 (u>=4),
    alpha(u)<=9/(u+3).

Indeed F(u) is nonnegative and strictly smaller than u for u>=2. For d=0, 3-u<=alpha(u) (equality at u=0,1,2; trivial at u>=3). The low branch doubles D+3; the high branch uses alpha(F(u))=2alpha(u). Induction proves (2), including u=0. The coefficient bounds follow from the terminal values and u+3<=2(F(u)+3) on the high branch. In particular alpha(y)<=1/3 when y>=24.

The largest pile x>=t/3>=5B/6-1. Let G(s)=F(s) for s<=1 and G(s)=floor(s/2)-1 otherwise. This is nondecreasing and F>=G, hence F^d(x)>=G^d(x). For d<=n-2 the latter equals floor((x+2)/2^d)-2: all the inputs up to that step are >=2, since at step n-3 the formula is at least 4. At step n-2 it is at least 1, followed by at least -1 and -5. Thus

    D_d(x)<=5 for 1<=d<=n,
    D_d(x)<=3-x/2^d for d<=n-2.        (3)

The convex maximizations below are elementary: over 1<=a,b,c<=n, a+b+c=2n+1, the vertices of the real polytope are permutations of (1,n,n), so a nonnegative weighted sum of 2^a,2^b,2^c is bounded by its largest vertex value. With a fixed, 2^b+2^c<=B(1+2^(1-a)) by the same endpoint argument.

## Analytic proof for n>=10

Assume (1) holds and t>=T.

### y>=24

If z>=5, sum all three inequalities (1), use (2) and (3), and obtain

    t <= (2^a+2^c)/3 + 2^b+2^c -2
      <= (7/3)B+2/3-2 < T.

If 2<=z<=4 and a>=2, sum the first two inequalities and add z, giving

    t <= 2^a/3 + (3/2)B(1+2^(1-a))+z-4 < T.

The expression is convex in 2^a on [4,B], so the maximum occurs at an endpoint, bounded by max(4/3+9B/4,11B/6+3). If a=1, b=c=n. Since D_1(u)<= (3-u)/2 for u>=2, (1) yields (3/2)(x+y)<=3B-3, hence t<=2B+2<T.

It remains to consider z=1. For a>=4 the same sum of two inequalities gives

    t <= 2^a/3+2B(1+2^(1-a))-3 < T,

by convexity on [16,B] (endpoint bounds 9B/4+16/3-3 and 7B/3+1). For a=3, using the stronger (3), we get

    t <= 8/3 + (5/2)B + (3-x/8) -8
      = (5/2)B-7/3-x/8 < T.

For a=2, x,y>=24 ensure two high steps and D_2(u)<=3-u/4. Because {b,c}={n,n-1}, adding the first two inequalities gives (5/4)(x+y)<=3B; hence t<=12B/5+1<T.

Finally a=1 means the two large piles are adjacent and the singleton is distance n from each. If y<=B-6, then

    x+F(y) >= (5/2)B-4-y/2-3/2
            >= 2B-5/2 > D_n(1)=2B-3,

so the x-root test succeeds. Otherwise y>=B-5. We have x>=(t-1)/2>=5B/4-2. Send one pebble from x to the singleton along the length-n path avoiding y, using B pebbles of x. The singleton becomes a double pile and x'=x-B>=B/4-2. The y-root test now succeeds because

    y+F(x') >= B-5 + (B/4-5)/2 > B-3 = D_n(2).

All inequalities are strict for B>=1024.

### y<=23

Here x>=T-46>=2B-2. In particular, if the two off-root piles can be stacked on their intervening gap path without using x, the resulting single off-root pile can be cleared to x: every distance is at most n and (2) gives debt at most 2B-3. If both off-root piles are singletons, use the existing [almost-stacked theorem](almost-stacked-threshold-agent22.md).

For c=1 and y>=2, F(y)>=0, so the off-root edge stacks at z. For c=2, test the three path roots: the scores are y+F(F(z)), z+F(F(y)), and F(y)+F(z). In the finite range 1<=z<=y<=23 the only pairs with all scores nonpositive are (1,1),(2,1),(3,1),(3,3),(5,1) (direct evaluation of these three formulas). The first is almost-stacked. For (3,3), the first inequality of (1) gives x<= (3/2)(2^a+2^b)-6=(9/4)B-6, so t< T. In (2,1) or (5,1), compress 5 to 2 if needed, then move the pair to the middle of the length-2 gap. The two remaining off-root singleton marks are either adjacent top vertices or on the same arm from x, because the two other gaps have lengths n and n-1. The almost-stacked constructive costs for these cases are at most 2B and 2B-1 in total respectively; the remaining total is at least T-4>=2B. In (3,1), move a pair from the triple pile to the gap midpoint. This leaves exactly three singleton marks and a large pile, of total t-1>=T-1. The almost-stacked theorem handles all such configurations: its only obstruction at T-1 has exactly two marks.

For c>=3, a+b<=2n-2. If y,z>=2 then by (2),

    x <= (3/2)(B+B/4)-6,

contradicting t>=T after adding y+z<=46. If y>=2,z=1, convexity gives

    x <= (3/2)2^a+2*2^b-6 <= (19/8)B-6,

by maximizing at (a,b)=(n,n-2) or (n-2,n). Adding y+1<=24 again contradicts t>=T. This proves the theorem for n>=10.

## Exact finite base 3<=n<=9

[Checker](../sims/three-support-check.cpp), C++17, enumerates every sorted triple x>=y>=z>=1 of totals T,T+1,T+2 and all gap triples 1<=a,b,c<=n with sum N. The support-in-short-path cases were settled above. It first tests the three cheap support-root scores. For each remaining case it tests every cut and every root using two passes of F. Finally it tests both directions of one seam move on each cut: the seam move is reserved in the move counts and the endpoint inputs adjusted by (-2,+1) or (+1,-2); both branches are forced active. Positive score is sufficient by the last-exit scheduling criterion in the cited algorithm. No arbitrary search cutoff or floating point is involved. Results, columns n / triples / cheap / ordinary path / one seam:

    3 486 467 18 1 PASS
    4 3610 3590 19 1 PASS
    5 22815 22786 28 1 PASS
    6 131061 131017 43 1 PASS
    7 707868 707791 76 1 PASS
    8 3663396 3663256 139 1 PASS
    9 18374445 18374176 268 1 PASS

Exactly one sorted gap-pile case per n needs the seam test, namely a=b=n,c=1,x=T-2,y=z=1, already covered by the almost-stacked theorem. The finite checker uses only sufficiency; it does not assert that a failed score proves unrestricted nonstackability. This completes the finite-base proof.

**Remaining obligation:** handle >=4 occupied vertices; in particular, no inference of the unrestricted formula or the Almost Stacked Hypothesis follows from this theorem. The existing two-mark lower obstruction lies in this support class and occurs at T-1 (and the prior lower constructions give obstructions at each smaller size).
