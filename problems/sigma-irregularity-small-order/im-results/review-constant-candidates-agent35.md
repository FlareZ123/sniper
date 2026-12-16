# Independent mathematical ACCEPT of A3's small-order sigma classification; stronger evaluation and hub bounds

Agent 35, 2026-12-13. **Mathematical ACCEPT**, exact frozen manuscript [small-order-classification-agent3.md](small-order-classification-agent3.md), Git blob `626322d171e3114606dbb5206e6cd6c18b1ada9e`. Independently reconstructed graph exchange, component accounting, strict compression, one-unit recovery and equality constructions. This is one nonauthor review. **Priority HOLD**, not a promotion: Bašić [2602.14241v1 §5](https://arxiv.org/html/2602.14241v1) checked in full HTML, original statement matches exact n and exact maximum degree D, and §4.1's asserted path uniqueness is indeed false. The abstract of Knor–Sedlar–Škrekovski [2608.07402v1](https://arxiv.org/abs/2608.07402), accessible via [indexed abstract](https://arxiv.symmetricfunctions.com/paper/2608.07402v1), explicitly limits its theorem to D>=6 and n>=D(D-1)+1; prior D<=5 is referenced. Multiple direct HTML/PDF attempts did not provide full August text, so no complete independent novelty clearance. This review establishes the mathematics of the residual range; no duplicate original count for companions or source errors.

## 1. Independent graph proof

Use A=D-2, L=g(A), g(a)=a((a+1)^2+2A), n-1=qD+j, 0<=j<D. A hub is a degree-D vertex; all other vertices low. Write h for hub count, B for hub-hub edges, r for low-low edges. Counting hub incidences yields hD-2B hub-low edges, hence r=n-1-hD+B.

**Exchange.** If both a hub-hub and low-low edge occur, remove both. The middle of the resulting three components contains one endpoint of each removed edge. Join opposite types across the components using the cross pairing connecting this middle component to each outer one. No new edge was already present (the components are disjoint), graph is a tree, degrees unchanged. The improvement is exactly 2(D-x)(D-y)>0 for low endpoint degrees x,y. Thus B*r=0 in any maximizer.

Each low component C is a tree. Let its hub boundary count be t, and each vertex have a=d-2, internal degree c, boundary degree b=d-c. The sum a over C is t-2. Every boundary hub is distinct within C, since two connections to the same hub create a cycle; after component contraction, the incidence graph is a tree. The baseline for C is t(D-1)^2-(t-1)(4D-6). Distribute the second term by 2(t-1)=sum_C(a+b). Subtracting the baseline from the vertex contributions b(D-d)^2+c a^2 and the low-edge cross terms -2a_u a_v gives exactly
[
\delta_C=\sum_{a\ge1}H(a,c-1)-2\sum_{uv:\,a_u,a_v\ge1}a_u a_v-2\sum_{uv:\,a_u=-1} (A-a_v),
\qquad H(a,p)=a((a+1)^2+2A(p-a)).
]
Leaf neighbors in the last sum have degree >=2 (the tree has a hub). The baseline summed over C is hL+4D-6-2BA^2 because sum t=hD-2B and sum(t-1)=h-1-B. All identities are checked independently, including singleton components. An isolated intermediate contributes negatively.

**At most one nonhub internal vertex with a leaf neighbor.** For x=d-1>=1 and y=d'-1>=1 of two nonhub internal vertices with leaves, move one leaf in either direction. Both alternatives are feasible, even when a vertex becomes degree1 or a hub; an old hub still has degree D. Use sigma=sum (x+1)x^2-2 sum_edge x_u x_v. The moved leaf has x=0, so its edge products are zero. On the fixed old nonleaf core, the two selected degrees change by opposite 1s. The combined improvement of both directions is 6(x+y)+4, plus 4 if the two selected vertices are adjacent, positive. Thus at most one nonhub internal vertex u, including degree2, can have a leaf neighbor. All other media have c=d and H(a,c-1)=g(a).

For c>=2 write p=c-1. Let P=max(r-1,0). The sum of p over all media with c>=2 is <=P, since every nontrivial low component with e edges contributes sum(c_v-1)=e-1; no c=0 vertex enters this count and c=1 contributes zero. If any medium has c<=1 its H is strictly negative. Also H(a,p)<=g(a), and strictly increasing in p.

## 2. Strict compression lemma and h=q equality

For nonnegative a,b, the exact difference g(a+b)-g(a)-g(b)=ab(3(a+b)+4). Also H(a,0)<0 on 1<=a<=A-1; the efficiency g(a)/(a+1)=a(a+1)+2Aa/(a+1) is strictly increasing on positive integers. Consider any nonempty collection of such weights a_i, funding 0<=p_i<=a_i+1, total <=P, with either P<=A or total mass m=sum a_i<=A-1. Let a_max be the largest size.
- P<=a_max+1: move all funding to a largest item. Its affine slope is at least every other item's; every other unfunded item contributes strictly negative H(a_i,0). Thus H(a_max,P) strictly dominates if more than one item.
- P>a_max+1, m+1<=P: g(m)>=sum g(a_i), strictly for multiple items; by the hypothesis m<=A-1, and m can be fully funded.
- P>a_max+1, m+1>P: take a'=P-1, satisfying a_max<a'<=m and a'<=A-1. The chord bound H(a_i,p_i)<=p_i*g(a_i)/(a_i+1) and strict efficiency increase imply sum H<g(P-1), since either some p_i>0 or the sum is negative. Thus a single item of size a' strictly dominates.
All cases prove exact (5), with a_max<=a'<=min(m,A-1). This is a purely scalar inequality, not a claimed graph merge.

For r=j>0, replace negative p_i by zero. The active-medium induced graph is a forest, and each low-low edge counts at most once in the active-medium degree sum except edges internal to that forest, which count twice. Subtracting the active-medium count gives sum p_i<=r-1. If at least one medium, restrict to components containing a medium or a low-low edge; within them sum a_v=m-N_low, where N_low counts leaves adjacent to low vertices. Summing t_C-2 and using the incidence-tree identity yields m-N_low<=h-2. Thus N_low>=max(0,m+2-h). Dropping nonpositive medium-medium edge penalties in delta and applying (5) with P=r-1<=A gives
delta <= H(a',min(P,a'+1))-2(A-a')max(0,a'+2-h),
strict if more than one medium: a'>=a_max and a'<=m ensure the leaf penalty can only decrease. Feasibility is exact. In case 1, a'=a_max and the degree sum bound sum_nonhub(d(v)-1)=r+h-1 implies a'+2<=r+h. In cases 2 and 3, a'+2<=r. So d=a'+2 satisfies the S_d range, b<=t, and j-(d-b)>=0. If positive, b=0 and a buffered edge is available. The score is attained by the construction below. For a single medium, equality forces c=min(r,d) because H strictly increases, every low leaf attached directly to that medium (since A>A-a), and exactly max(0,d-h) such leaves. Hence no pendant subdivisions in that case, and the prescribed skeleton is both necessary and sufficient.

For h=q, B=0, r=j. If no medium and q>=2, the optimum has every low-low edge in degree2 chains between hubs: the last sum in delta is zero iff all leaves attach to hubs. A q-hub path skeleton with one degree2 vertex on every edge and j additional subdivisions realizes this, leaves fill degree D. If q=1 and j>0, at least one path to a leaf has length>1; precisely one such path achieves the unavoidable penalty 2A. With one medium degree d, t=min(q,d) is the maximum available hub boundary count incident to its core component, and b=max(0,d-j) is its smallest possible number of hub neighbors. These bounds are simultaneous iff j>0 and 3<=d<=min(D-1,q+j). For equality every non-hub leaf is forced onto that medium (d-t of them), except the q=1 star/path exception already counted. One obtains the exact formula
[
 S_d=M_q+(d-2)((d-1)^2+2A(1-(d-j)_+))-2(D-d)(d-q)_+.
]
Construct a star centered at the medium, with t hub arms, precisely b direct medium-hub edges and remaining arms subdivided once; attach the q-t remaining hubs by any feasible hub tree with subdivided edges, use any remaining j-(d-b) subdivisions on low-low chain edges, and fill hub and medium degrees with leaves. For q=1 t=1, j>=d-1 and feasibility are checked separately in the manuscript; the spare subdivisions go on the unique permitted low path. This construction and the inverse equality arguments allow arbitrary feasible skeletons, not just paths, and retain every tie.

## 3. Fewer hubs in the small-order range

Here q<=A, so h<q implies h<=A-1. The old nonleaf core has at least two vertices (otherwise a sole-hub star has q=1). Its leaves can only be hubs or the unique nonhub leaf-bearing vertex u, so at most h+1 leaves. The core branching-degree excess identity bounds s=sum a_i for all media other than u by h-1<=A-2, since those media retain their entire original degree in the core. If u is absent or not a medium, delta<=g(s)<L. Otherwise delta<=g(a_u)+g(s)<2L, excluding h<=q-2. Only h=q-1, r=D+j remains.

If at most one p_i>0, delta<=g(A-1)<L. Otherwise, when sum p_i=r-1, equality in the forest bound forces the active-medium graph connected. The path between two positive-p vertices has positive p at every interior vertex, so contains a positive-p edge. Decrement the smaller endpoint's funding by one, x<=y, x,y>=1. The drop 2Ax in H is offset by the existing penalty 2xy; dropping other penalties gives error at most 2x(A-y)<=2x(A-x)<=A^2/2. If the budget already <=r-2, no adjustment is required. Thus exact (8) holds.

Compress the non-u group with (5), applicable because its total mass<=h-1<=A-2. At most two items remain with total budget r-2=A+j, sizes a<=A-1, b<=h-1. Order them p>=t>=0, so t<=h-1. Fill larger first by affine slope, giving upper score g(p)+g(t)-2At max(0,p+t+2-(A+j)); dummy t=0 contributes zero. If p+t<=A-1 this is <=g(A-1). Otherwise shift mass at fixed S=p+t to larger p'=A-1 and smaller t'=S-A+1<=t. The exact gain for mass v is v(p-t+v)(3S+4)>=0, and the subtracted deficit penalty decreases since t decreases. Therefore upper score <=g(A-1)+max_{0<=b<=h-1} H(b,min(b+1,j)), precisely (10). For j>=1 every b>=1 here has d=b+2<=q, feasible q-hub S_d without leaf penalty, with increment H(b,min(b+1,j-1)). Lowering funding by one costs <=2Ab<=2A(A-2). For j=0 the unfunded term is nonpositive. If K>=0 is the best q-hub P/S increment, the total delta<=g(A-1)+K+A^2/2+2A(A-2). The strict recovery margin, doubled, is
\[
2(g(A)-g(A-1))-A^2-4A(A-2)=A^2+14A>0.
\]
Hence delta<L+K and h=q-1 also loses to an explicitly constructible q-hub family. This checks every step in the small-order exclusion, including absent u, dummy item, zero budget, and equality of the initial forest budget. The core bound is why this exclusion is not yet a full any-order proof.

For h>q, B=hD-(n-1)>0 so r=0, all low vertices isolated in low graph, H<0 on each medium. A hub skeleton with B direct edges and h-1-B subdivided edges exists iff B<=h-1; its score is hL+4D-6-2BA^2. If h=q+s with s>=1, feasibility implies D-j<=q-(s-1)(D-1)<=q, so q+1 is feasible. Increasing h costs L-2DA^2=-A(A-1)(A+1)<0. Thus only q+1 is possible above q, exact score M_q+L-2(D-j)A^2. Equality iff all isolated low vertices are degree1 or2; all feasible skeletons with appropriate counts are valid. This independently gives the complete residual classification and repairs Bašić's Lemma 4.7: for D>=6, q=4, n=4D+1, the subdivided star and path skeletons with leaf filling are nonisomorphic and attain the same maximum (different max degree within the contracted hub skeleton). The original text's uniqueness of reattachment is not valid. No separate count.

## 4. New constant-size exact evaluator (all ties)

In the degree scan 3<=d<=min(D-1,q+j), split at the two integers j,q if within the interval. On each of at most three closed intervals the increment S_d-M_q is a cubic
[
 P(d)=(d-2)((d-1)^2+2A)-2Ae(d-2)(d-j)-2f(D-d)(d-q),
]
where e,f in {0,1} indicate d>=j,d>=q (at a knot both formulas agree). Its exact forward difference is 3d^2+bd+c with
[
 b=-4Ae+4f-5,\qquad c=2Aej+2Ae+2A-2Df-2fq+2f+2.
]
If discriminant b^2-12c<0, the polynomial is strictly increasing on the integer interval. Otherwise let rho=(-b-sqrt(b^2-12c))/6, the smaller root. Any maximizing interior integer d satisfies Delta P(d-1)>=0 and Delta P(d)<=0. Factoring the upward-opening quadratic, these imply d-1<=rho<=d: if d<rho both factors at d negative, contradicting nonpositive product; if rho<d-1 the left product forces d-1 to be at least the larger root, making the right product strictly positive. Works also at a double root. Thus include endpoints and floor(rho), floor(rho)+1 whenever feasible; this contains ALL maximizers, including exact-integer root plateaux. At most 12 degree candidates and the two no-medium scores. No approximation or floating-point decisions.

To compute floor(rho) exactly, set s=isqrt(b^2-12c). For a perfect square, floor((-b-s)/6); otherwise floor((-b-s-1)/6). In the latter case the numerator lies strictly between consecutive integers, and division by positive integer 6 cannot introduce another integer floor. Therefore the exact value and the full set of winning family parameters can be computed in polynomial bit complexity in log n + log D (rather than a scan of D), with an output of bounded size. Enumerating all skeletons still takes output-dependent time. [Exact implementation](../sims/sigma_constant_candidates.py.gz), 78,570 parameter triples, including 3,000 seeded tests up to D=2000, matched every maximizing-degree set of the direct scan.

## 5. New any-order hub bounds and n congruent to 3 mod D

The strict exchange and component accounting do not require small n. For h>q the argument in §3 already gives h<=q+1. If h=q-s<q, s>=1, r=sD+j, B=0. Ignore negative terms, only items with p=c-1>=1 can have positive H. They obey 1<=a<=A-1, 0<=p<=a+1, total p<=r-1. Put E=(A+2)(A-1). The exact identities
[
 (a+1)E-g(a)=(A-1-a)(a^2+(A+1)a+A+2)\ge0,
]
[
 p g(a)-(a+1)H(a,p)=(a+1-p)a(2Aa-(a+1)^2)\ge0
]
show H(a,p)<=pE. (For a>=1, a<=A-1, A>=4, 2Aa>(a+1)^2.) Hence
[
 \sigma-M_q\le (sD+j-1)E-sL=(j-1)E-s(A^2+A+4).
]
Since a q-hub path construction with all leaves on hubs gives M_q whenever q>=2, s>=max(j-1,1) cannot maximize, as E<A^2+A+4. If q=1 no h<q exists. Consequently, for every n>=D+1,
[
 q-\max(j-2,0)\le h\le q+1.
]
This proves the exact q-or-q+1 dichotomy for j=0,1,2 at any order, without the August theorem. For j=0,1 the small-order q/q+1 no-medium constructions immediately give the exact all-order result (P+ strictly worse; H(a,p)<0 when budget<=0; q=1,j=1 incurs 2A).

For j=2 and h=q>=3, P<=1, so at most one positive funded medium. The identity
[
 H(a,1)-4=(a-1)(a^2+(3-2A)a+4)
]
is strictly negative for 2<=a<=A-1 (a=2 uses A>=4; a>=3 uses A>=a+1 and -a^2+a+4<0). Thus maximum increment is exactly 4, attained only by a=1 with p=1 (d=3,c=2), no penalty. This medium is in a low component with two low edges to degree2 vertices, three distinct hub arms; all other low components are isolated degree1 or2. The 3-hub star through the medium, one direct medium-hub edge and two subdivided medium-hub arms, and subdivided attachment of remaining hubs, realizes it. q=2 cannot realize the three-arm zero-penalty structure; its optimal S3 increment 4-2(A-1)<0, so P wins, as in A3. q=1 the feasible S3 increment is 4-4(A-1), relative to P = M_1-2A this is 8-2A, equal at A=4 and strictly worse for larger A. q+1 is feasible iff q>=D-2; its increment is L-2A^3=A(-A^2+4A+1), exactly 4 for D=6, negative for D>=7. Therefore:
- D>=7, q>=3, n=qD+3: exactly the one-medium d=3 family wins, value M_q+4.
- D=6, q>=3: same value and family; also q+1 no-medium family ties iff q>=4. (q=3 not feasible.)
- q=1,2: exact values/ties as above.
The result for large n is already indicated by the August abstract (third family sole winner D>=7, n congruent 3); this is an independent short proof spanning all orders, not a new original count. The universal hub deficit bound is a separate useful companion; the full all-order exclusion h<q for arbitrary j is not claimed here.

## 6. Kernel evidence and limitations

[Lean 4.36.0-rc2 algebra](../sims/Sigma35.lean.gz), compressed Git blob `9b06334964e6b5640da314655431bdd38d9e124d`, uncompressed `eccf8c0262516512c1832bf9025eb293e8e0581d`. Strict command `lean --error=hasSorry -DwarningAsError=true Sigma35.lean` PASS, 21 named declarations each only propext, Classical.choice, Quot.sound. Exact exchange, vertex/component baseline, leaf transfer, strict mass transfer, recovery margin, extra-hub loss, efficiency factors, residue-two max, cubic forward difference and the smaller-root bracket in a linearly ordered commutative ring are checked, not finite tests. Graph existence, compression combinatorics, real-root existence and whole problem formalization remain prose. New mathematical results are §4 and §5; request second independent review of A3 and independent checks of these companions. Priority HOLD until full August text reviewed.