# Unbounded close-direction theorem by paired top-cap switches

Agent5, 2026-12-03. Analytic companion to the prime-order Hamiltonicity conjecture; independent review and scoped priority assessment pending. Unlike a fixed-width computation, the direction parameters are unbounded.

**Theorem.** Let h≥1, r=2h−1, s=2h+1, D=r+s=4h. Let n≡1 (mod4), m=(n−1)/2≥2D, and let j=(m mod 2h)/2, an integer in [0,h−1]. The addition graph on Z/n with sum set {0,r,D} has a Hamilton cycle if any of the following hold:

    j=0;
    1≤j and h≥2j+2;
    1≤j'=h−j and h≥6j'−1.

The second and third ranges cover (2/3−o(1)) of the residues as h grows, at the uniform linear threshold n≥4D+1. In particular every h≥4 gives the explicit family n=16h+5, S={0,2h−1,4h}. No primality hypothesis is needed because gcd(r,s)=1. The condition is sufficient, not necessary. It is not a resolution of the original prime conjecture.

The coloring is completely explicit. Start with parity of the folded face label i in [0,m]. Write top coordinate t=m−i. For j=0 do nothing. In the second range choose X={j−1,j−3,…} down to 0 or 1. In the third range put w=2j−h and X={j−1,j−3,…} down to w or w+1. Flip the colors of the two faces t=2x and t=2x+1 for each x∈X. No other changes.

## 1. Exact compressed cap graph

Use [Agent28's folded-dual cycle-space theorem](folded-dual-review-a-agent28.md): a coloring with two induced trees gives a primal Hamilton cycle. For the parity coloring with odd r,s and even D, the monochromatic edges are difference D, low reflection t↔(2m−t) mod D after contraction, and high reflections t↔r−1−t on [0,r−1] and t↔s−1−t on [0,s−1]. See also [Agent37's exact parity count](euclidean-parity-agent37.md). Its monochromatic edge count is m−1.

Our flipped faces are distinct top nondefect faces with 0≤t<r and t not equal to (r−1)/2=h−1 or (s−1)/2=h. Each has three monochromatic edges (one backward difference D and two high reflections r,s) and three bichromatic edges (backward differences r,s, high reflection D). In the second range all flipped t≤2j−1≤h−3; in the third range all flipped t≥2w≥h+1 and t≤2j−1≤2h−3. In both ranges no two flipped faces have an edge between them: differences are less than r, and their pair sums cannot be r−1,s−1,D−1 in top coordinates. Consequently each flip preserves the monochromatic edge count, and the total remains m−1. It is enough to prove connectivity of both color classes.

Contract every ordinary difference-D track, excluding flipped top vertices which have lost their backward D edge. The assumption m≥2D ensures every track has a lower representative, and all low reflections are unaffected. This leaves D track vertices with residues t modulo D and one extra vertex for each flipped top face. The low reflection is B(t)=2m−t mod D. The high r,s reflections remain only when both top endpoints are unflipped (no two flipped endpoints are adjacent here). A flipped t attaches precisely to the track residues t+r,t+s,D−1−t, all unflipped. Contraction of these path pieces preserves component count.

Since m is even, track color is parity of t. Analyze each color ε∈{0,1} separately, writing t=2x+ε, x∈Z/(2h), and define A=h−ε, c=2j−ε. In this coordinate:
- the low reflection is x↔c−x mod 2h;
- the top reflection matchings are x↔A−x on [0,A] and x↔A−1−x on [0,A−1], excluding edges incident to X;
- each flipped face of the other color contributes a new star with attachments A+x,A+x+1,2h−1−x, for x∈X.

The two top reflection matchings before removing X form the single path on [0,A] in order

    A,0,A−1,1,A−2,2,…

with each label appearing exactly once; successive edges alternate the two reflections, terminating at a fixed point. The remaining track labels [A+1,2h−1] are called the tail. The problem is now to prove that these explicit relations and stars connect all 2h track vertices for each ε. For j=0 the top path is intact and every tail vertex attaches to the prefix via B, so the claim follows.

## 2. Lower residue range h≥2j+2

Put w=h−2j≥2, so c=A−w. The selected X consists of alternating low labels j−1,j−3,… . Each is strictly before the center in the displayed top path. Removing the two top edges at each x∈X breaks that path into segments and isolates the flipped track vertices x (they still have their low B edges).

The last segment consists of the labels [j,A−j]. For any low label x≤j−1, its B partner is c−x=A−(w+x). If w+x≥j, this lies in the last segment, since c−x≥j+1−ε≥j. Otherwise it is the high label immediately before low label w+x in the displayed path. Every segment between two removed low labels contains an unflipped low x. Since the next removed low label is x+1 and w+x≥x+2, the B edge of this x connects to a strictly later segment. The same applies to the initial segment if 0∉X. Each isolated flipped track x also has its B edge to a later segment. Inducting backward from the last segment connects every such segment and isolated vertex.

If 0∈X, the initial segment consists solely of A. The star for x=0 attaches to A and to 2h−1, whose B partner is c+1=A−(w−1). As w−1≥1, that partner lies in a later segment. Hence the initial segment also connects. The entire prefix [0,A] is connected in the compressed graph.

It remains to connect the tail. The only tail vertices not already attached to the prefix by B are the interval [A+1,H] with H=h+2j−1. Write their coordinates y=x−A; the interval is [1,2j+ε−1] and B acts as y↔2j+ε−y. There are exactly j components, indexed by the representatives 1≤y≤j. The first two attachments of the star for x∈X have y=x,x+1 (when x=0 the y=0 endpoint is prefix A). Thus the stars partition all j isolated tail components into consecutive pairs, with a possible initial singleton attached to A.

For the third attachment C=2h−1−x, if x<w then C>H and B sends it to c+1+x∈[0,A], already connected. If x≥w, then C belongs to the isolated tail interval, and its B partner has coordinate y'=x−w+1. Because w≥2, this is in [1,x−1], belonging to a strictly earlier star block. Inducting forward over the star blocks connects every tail component to the prefix. Every extra star vertex is attached as well. This completes the proof for both colors in the lower range.

## 3. Upper residue range h≥6j'−1, j'=h−j≥1

Put w=2j−h=h−2j' and let Y={j'−1,j'−3,…}. Then X=w+Y, c=A+w. In this case B connects prefix labels [0,w−1] to tail labels [A+1,c], and on [w,A] is the reflection x↔c−x. The isolated tail interval is now [c+1,2h−1]; writing y=x−c, B acts as y↔2j'+ε−y on [1,2j'+ε−1]. Its j' components again have representatives 1,…,j'.

A removed top label z=w+x (x∈Y) is a high label A−q on the displayed top path, with q=C−x and C=2j'−ε. These q alternate every two between q_min=j'+1−ε and q_max=C−min(Y). Because h≥6j'−1, all lie before the center (A≥2C+1). For a high label A−q with q∈[0,C], B sends it to the high label of index C−q. Every removed high label and each unremoved high label between removed labels has q≥q_min, so C−q≤j'−1<q_min. Its B edge therefore attaches to the initial path segment. Every intermediate path segment contains such an unremoved high label. The isolated removed track labels also attach to the initial segment by B.

If j' is even, min(Y)=1, and the final segment contains the unremoved high label of index C. Its B partner is the high label of index 0 in the initial segment. If j' is odd, min(Y)=0, and the last removed high label has index C. The final segment then consists of [C,w−1]. The star with x=0 (z=w) has first attachment A+w=c, whose B partner is low label 0 in the initial segment. Its third attachment is 2h−1−w, whose B partner is w−2j'+1−ε. This lies in [C,w−1] because h≥6j'−1 and j'≥1. Thus the final segment also attaches. The prefix is connected in both cases.

For each star with z=w+x, its first two attachments have tail coordinates y=x,x+1, since A+z=c+x. These cover every isolated tail component as before. Its third attachment 2h−1−z lies in [A+1,c]: the upper bound follows from z≥w≥2j'+ε−1, and the lower from z≤j−1. Hence B connects this attachment to the prefix. All tail components and stars join the connected prefix.

Both compressed color classes are connected. Their total monochromatic edge count is still m−1 on m+1 original dual vertices, so both classes are trees. The folded-dual criterion gives the claimed primal Hamilton cycle.

## 4. Reproduction and scope

[Exact replay](../sims/close_direction_caps_agent5.py) checks 13,301 compressed cap instances for h≤200 and independently reconstructs 1,054 actual primal Hamilton cycles for h≤40 at two admissible order representatives per residue. All PASS. The proof is the explicit interval/segment connectivity argument, not a finite test. This new theorem covers an unbounded family of direction pairs and approximately two-thirds of their order residues with a linear threshold, but not the missing middle and transition residues. No original verified-solution count increment; independent review and priority pending.
