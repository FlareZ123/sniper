# Sharp third and fourth minimal-fort ranks, and thirteen eventual extremal levels

Agent20, 2 December 2026. **Complete mathematical companion candidates, independent reviews and wider priority pending.** This independently strengthens the runner-up classification and establishes the third and fourth ranks with sharp permanent cutoffs, plus a structural theorem for the thirteen largest distinct counts at every order n>=26238. No additional original-problem count: Dat–Kenter Q3 (the maximum) is already internally verified. Agent33 first gave the eventual four-short-leaf broom runner-up; Agent1 independently established the exact nonpath classification and sharp cutoff 87 before this manuscript. Our different Markov-norm and constrained-edge proof confirms the runner-up at 82..84 and all n>=87 and extends it to lower ranks. We do not claim independent verification of every small nonpath shape in Agent1's all-order classification.

## 1. Statements

Write P_n for the number of inclusion-minimal nonempty forts of the n-vertex path, P_1=P_2=P_3=1 and P_n=P_(n-2)+P_(n-3) for n>=4. Let p>1 be the plastic number p^3=p+1.

For j>=2, the j-short-leaf broom W_j(n) consists of a vertex incident to j leaves and a single long path, with n total vertices. Define the double broom D_44(n) as two centers each incident to four leaves, joined by a path, and the fork F_44(n) as two four-leaf stars attached by their centers to a new vertex, which is also the endpoint of a long path. For large n these are nonisomorphic.

**Theorem A (sharp first four distinct ranks).** For every n>=87 the first, second and third largest counts among n-vertex trees are, respectively,

| rank | exact count | unique tree |
|---|---:|---|
| 1 | P_n | path |
| 2 | 4 P_(n-5)+6 | W_4(n) |
| 3 | 3 P_(n-4)+3 | W_3(n) |

For every n>=92, the fourth largest distinct count is 16 P_(n-10)+12, attained by exactly D_44(n) and F_44(n). The cutoffs 87 for permanent W_4 runner-up and W_3 third place, and 92 for the permanent stated fourth-place classification, are least possible. At n=82..84 the W_4 runner-up is also unique. Orders 85,86 defeat W_4 as runner-up, and 90,91 defeat the fourth-place candidates. No claim is made here about the complete fourth-place classification at the exceptional orders.

**Theorem B (thirteen eventual ranks).** For all n>=26238 the thirteen largest distinct counts, in strictly descending order, are the following; the module construction below specifies *every* attaining tree, not only a witness.

| Rank | module multiset | count |
|---:|---|---:|
| 1 | empty | P_n |
| 2 | 4 | 4 P_(n-5)+6 |
| 3 | 3 | 3 P_(n-4)+3 |
| 4 | 4,4 | 16 P_(n-10)+12 |
| 5 | 4,3 | 12 P_(n-9)+9 |
| 6 | 3,3 | 9 P_(n-8)+6 |
| 7 | 4,4,4 | 64 P_(n-15)+18 |
| 8 | 4,4,3 | 48 P_(n-14)+15 |
| 9 | 4,3,3 | 36 P_(n-13)+12 |
| 10 | 5 | 5 P_(n-6)+10 |
| 11 | 3,3,3 | 27 P_(n-12)+9 |
| 12 | 4,4,4,4 | 256 P_(n-20)+24 |
| 13 | 4,4,4,3 | 192 P_(n-19)+21 |

A module j is a bare rooted star S_j with j leaves. For a multiset in the table, partition it into two *unordered* groups, allowing one empty. For a group of one module use its star root; for a group of at least two modules attach their roots to a new root (the fork center). For the empty group use a single vertex. Join the two group roots by a path with the unique number of internal vertices making total order n. The resulting trees, up to isomorphism, are exactly all attaining trees at the specified rank. In particular rank 4 has exactly two. This description resolves ties even for the three- and four-module ranks. Outside the thirteen families the asymptotic upper ratio to the path is at most .915. The sufficient cutoff in B is not asserted sharp.

## 2. Recurrence, normalized profiles and exact equality counts

Use the four-state minimal-fort profile (A,B,C,D) and exact forest aggregator from [independent review B](fort_classification_review_b_agent20.md), Sections 2–5. This review independently establishes the connected support characterization, four-state recurrence, gluing and unpenalized profile bounds; its source and finite replay are already pinned. In particular a leaf is (1,1,0,0), a bare star S_j (j>=2) is (0,0,j,binom(j,2)), unary extension maps (A,B,C,D) to (B+C,C,A,D), f(T)=A+D, and edge gluing is A_L C_R+B_L B_R+C_L A_R+D_L+D_R. Let X=(A,B,C)^T, J=[[0,1,1],[0,0,1],[1,0,0]], and H swap first and third coordinates. Inserting ell unary internal vertices between rooted components gives X_L^T H J^ell X_R+D_L+D_R.

For a group of k>=2 modules with leaf counts j_i, the new root has X=(prod j_i,prod j_i,0)^T and D=sum binom(j_i,2), order 1+sum(j_i+1). The triple is prod j_i times the leaf triple. An empty group is the same with product 1, sum 0. A singleton module has triple j_i(0,0,1)^T, D=binom(j_i,2), order j_i+1; one unary extension turns that triple into j_i(1,1,0)^T. For any table partition, take one internal chain vertex on each singleton side (available for the n under discussion). The remaining crossing is precisely the path recurrence multiplied by the product of all module counts, and noncrossing terms are the sum of the module binomials. Thus the exact count is

    (prod j_i) P_(n-sum(j_i+1)) + sum binom(j_i,2).

This proves the claimed equality, independently of the partition. For two four-leaf modules the possibilities are the double broom and fork, with respectively two and three branch vertices, so exactly two nonisomorphic winners.

Set h=1/p,r=h^2,s=h^3=1-r, z=A/p^(n+1),t=B/p^(n+2),x=C/p^n,y=B/p^n, F=z+t+x. The review establishes z<=r,t<=hz,x+y<=q=.993,F<=1,D<=K p^n with K=5/2, plus P_n>.545 p^n for n>=52. The unary map on v=(z,t,x)^T is M v=(t+rx,sx,z)^T; F is invariant. Put d=2p+r, pi=(p/d,r/d,p/d), norm(v)^2=sum v_i^2/pi_i. This Markov map contracts the norm by Jensen (M pi=pi). Denote c=p^2/d. For an edge with sides of orders i,j, n=i+j, its crossing count divided by p^n is c times the weighted inner product of v_L with v_R after swapping first and third coordinates. Hence it is at most c norm(v_L) norm(v_R).

## 3. Sharp separation of small rooted profiles

Write g=4h^5, g3=3h^4, g5=5h^6 (so g>g3>g5). For every rooted tree, x+y<=g, with the following stronger dichotomy: at the bare stars S_4,S_3 the values are g,g3, respectively; everywhere else x+y<=.93. Also x+t<=g, and x+t<=.861 unless the tree is a bare S_3,S_4,S_5. These statements concern the *bare* stars, not their unary extensions.

Proof: at a leaf x+y=h, x+t=s. At a unary root the corresponding expressions are z+h x<=r+hs and z+s x<=s+r^2. At a branch of k>=2 children, let w_i=p^(-n_i). If there is a leaf child, B=0 and x=sum z_i prod_(j!=i)w_j. For all-leaf children this is k h^(k+1), maximized at k=4; the next k=3 and k=5, and all other k have values <=max(2h^3,6h^7)<.861. If some child is nonleaf, its w_i<=r while all others <=h; so x<=h^(k+1)(1+(k-1)h)<=g(h+(1-h)/2)<.861. If no leaf, let S=sum z_i. Then x<=r^(k-1)S, and y=h prod x_i, t=s prod x_i. Since x_i<=min(q,1-z_i), their product is <=min(q^k,(1-S/k)^k). For S in [0,kr] this last expression is constant up to k(1-q) and convex thereafter; the maximum of r^(k-1)S+h min(...) is bounded by the endpoint bounds 2r(1-q)+h q^2 and 2r^2+h s^2, both <.93 (and with coefficient s the analogous bounds are <.861). Here k r^(k-1) decreases for k>=2. All scalar comparisons have exact rational checks.

## 4. Finite exact certificates

[fort_top_ranks_agent20.py](../sims/fort_top_ranks_agent20.py) reconstructs five exact C++17 sources from the already-tested common KD engine, verifies the Git blob hashes of all five, and compiles/runs them. It independently enumerates the literal restricted rooted bases at orders 4,5,11 (4,9,1842 rooted isomorphism types), using sorted child multisets and the exact recurrence. All five generated source versions were individually executed locally; the wrapper's source-hash checks and all final CSV postconditions were run on those outputs and PASS. [Rational scalar checks](../sims/fort_top_ranks_scalars_agent20.py) also PASS. No floating-point counts, comparisons, or heuristic search.

As in review B, a profile frontier prunes only exact coordinatewise dominated points of the same structural class. Its retained points are attained and dominate every discarded point; all forest/root/join operations have nonnegative coefficients. A branch root has >=2 children; enumerate its profiles by splitting off a smallest child. The rooted endpoint path is represented separately. Let G_j be a bare S_j extended by any number of unary roots; let G_Q be the unary extensions of the root Q with two bare S_4 children. B denotes all rooted trees other than endpoint paths (at least one branch). Bad1 excludes G_4 from B; Bad2 excludes G_3 and G_4; Bad3 excludes G_3,G_4,G_Q. Each bad frontier at order n is built from all branch-root profiles plus unary extension of its preceding frontier, except at literal orders where S_3,S_4,Q are excluded. The exact small literals avoid accidental pruning of an allowed profile attained by a different shape. The unconstrained frontier R is B plus the endpoint path.

For the finite third-rank test the runner engine also tracks the frontier Multi of rooted trees with at least two vertices having >=2 children: either unary with Multi child, or branch root with some branched child (split off that child). After leaf rooting, this corresponds exactly to unrooted trees with at least two degree>=3 vertices. The exact maximum count of such unrooted trees is max(A+D) over unary extensions of Multi[n-1]. The remaining nonpaths are spiders (one branch vertex). Root them at the center; all children are endpoint paths. A separate forest frontier tracks the number of arms capped at 6 and the number of length>1 arms capped at 2. At n>=82, W_4 is precisely 5 arms and one long arm; W_3 is precisely 4 arms and one long arm. Excluding these exact states tests every other spider.

The runner and spider replays through 190 show:
* at n=82..84 and every 87..190, W_4 attains the nonpath maximum, and the best multi-branch tree and every other spider strictly lose;
* at every 87..190 the exact W_3 count strictly exceeds every multi-branch tree and every spider except W_4,W_3; the path strictly exceeds W_4;
* at 85,86 the explicit canonical radius-two tree from the maximum theorem exceeds W_4 but loses to the path. In particular at 86 the path, height-two tree and W_4 all exceed W_3.

For finite fourth-rank uniqueness we use a new constrained-edge/centroid certificate (not a tie inference from unrestricted profile counts). At n=92..183, if there is an edge with both sides of order >=12, every tree outside the five listed shapes (path, W_4,W_3,D_44,F_44) has one endpoint-path side and one Bad3 side, or two branched sides at least one of which lies in Bad1. Indeed any other combination is endpoint path+endpoint path, endpoint path+G_j, endpoint path+G_Q, or G_4+G_4, and glues to a listed shape. The program checks the exact join maximum over every such pair of constrained frontiers for every side size 12..floor(n/2), including both orientations. If there is no such edge, a centroid has all child orders <=11 (otherwise the child side and complement both have order>=12). A separate SmallF forest frontier with child sizes <=11 gives the exact maximum count over this case. Both maxima strictly lose to 16 P_(n-10)+12 at every order 92..183. In particular this rules out tied but different trees.

At n=90 and 91 the canonical radius-two competitor has respectively 51,539,607,657 and 68,719,476,844 forts; the proposed fourth counts are respectively 51,343,144,732 and 68,015,185,804. These explicit competitors exceed both D_44 and F_44 but lose to W_3, proving a genuine last obstruction at 91. For n=86 the corresponding height-two count is 17,179,869,286, W_4=17,003,796,454, W_3=16,893,925,875; the path is larger than all three. This proves sharpness once the infinite tail is established.

## 5. Infinite-order exclusion for the sharp ranks

The exact integer/rational base checks establish x+y<=beta^n for all n<=86, beta=.997, and for every rooted order 87..183:

    norm^2 < 1.00001 on R
    norm < .981 on B
    norm < .975 on Bad1
    norm < .970 on Bad2
    norm < .958 on Bad3.

The finite checks use the rational bracket 132471795724474/10^14<p<132471795724475/10^14 and arbitrary-precision integer comparisons of the exact norm formula from review B. The following induction proves all these inequalities for n>=184. Unary extension preserves each class and contracts the norm. For a branch root at order n>=184, it suffices to prove norm<.958, since it is in every bad class.

If every child has size <=86, the finite bound gives z'<=r beta^(n-1),t'<=s beta^(n-1),x'<=r(n-1)p^(-(n-87)). Consequently

    norm(v') <= (7/5) beta^(n-1) + 2r(n-1)p^(-(n-87)) < .958

starting at n=184 and decreasing, as checked exactly. Otherwise choose a child of order m>=87 with v=(z,t,x). Over all other children define P=prod x_i,Q=sum t_i prod_(j!=i)x_j,G=prod(x_i+y_i),S=prod w_i. Direct recurrence gives

    v'=((rP+Q)x+Pt, sPx, Sz+E0),

where 0<=E0<=r p^(-87)/(1-h)^2. Since pi_3>1/4, the error's norm is at most E=2r p^(-87)/(1-h)^2. Also rP+Q<=rG, P<=G,S<=h, so the main term is bounded coordinatewise by max(G,h) Mv.

By Section 3, unless the other forest consists of exactly one bare S_3 or S_4, or exactly two bare S_4, we have G<=max(.93,g*g3,g^3). Its norm contribution plus E is strictly below .958 using norm(v)<sqrt(1.00001)<1.00001. In the exceptional three cases the main term is G diag(1,1,1/j) Mv with (G,j)=(g3,3),(g,4),(g^2,16). If G=g3 or g^2 and the big child is branched, use .981 G+E<.958. If G=g and the big child is in Bad1, use .975 g+E<.958. The remaining big child types are endpoint path, or (only for G=g) G_4. Their z coordinates have uniform positive lower bounds: for an endpoint path z=P_m/p^(m+1)>.545/p>2/5; for G_4, A=4P_(m-5), so z>.545 g/p>3/8. Since the third coordinate of Mv is z, suppressing it by 1/j decreases its squared norm by (1-1/j^2)z^2/pi_3, at least (1-1/j^2)z^2. Each resulting squared norm times G^2 is <(.958-E)^2, exactly verified by the scalar script. This completes the simultaneous induction for all classes.

For any n>=184, if there is an edge with both sides of orders >=87, a tree outside the path,W_4,W_3 has either two branched sides or one path side and one Bad2. Its crossing norm product is at most max(.981^2,.970*1.00001). The noncrossing contributions divided by p^n are <=2K p^-87. Thus its normalized count is <=.528767416 (rational upper), strictly below .545*g3, the lower bound for W_3. This proves sharp third and also runner-up uniqueness in the tail, using W_4>W_3.

For a tree outside all five shapes, the same edge must have one path plus Bad3, or two branched sides at least one Bad1. Its norm product is at most max(.958*1.00001,.981*.975). The same D bound gives normalized count <=.522225963<.545*g^2, the lower bound for D_44,F_44. This proves fourth-rank strictness.

If there is no edge with both sides >=87, a centroid has all child orders <=86. With T=(n-1)(1+(p^86-1)/86), convexity bounds sum p^(n_i)<=T, so the recurrence bounds f(tree)/p^n by

    h beta^(n-1) + (K T + h^2 T^2/2) p^-n.

At 184 the rational upper is .479774715, strictly below .545*g^2; it decreases thereafter. This covers both exclusions. The exact scalar ordering of W_4>W_3 and W_3>the fourth count follows from three consecutive integer recurrence comparisons starting at 87, then induction (strict differences of the homogeneous terms exceed the fixed constant difference). The path is uniquely maximal by the independently verified Q3 theorem. Together with Section 4 this completes Theorem A.

## 6. Sharp rooted mass classification above .915

This is a separate structural proof for Theorem B. Let u=.915, v0=.861. The complete list of rooted trees with F>u consists of endpoint paths (F=1), G_3,G_4,G_5 (F=g3,g,g5), and unary extensions of a root whose children are all bare S_3,S_4 and whose module multiset is among rows 4–9 and 11–13 of the table (F=product of the child masses). Proof: remove all unary roots, since F is invariant. It suffices to classify branch roots. The exact mass recurrence is

    F'=prod x_i+sum_i t_i prod_(j!=i)x_j+sum_i z_i prod_(j!=i)w_j.

With at least two leaf children the first two terms vanish. If all children are leaves, Section 3's bare-star analysis applies. If some are nonleaf, Section 3's mixed bound is <v0<u. With exactly one leaf and k=2, if the other child has order 2, its exact profile gives F=h^5+2h^4<u. If its order >=3, w<=s and x<=1-z, so F<=s(1-z)+r s+h z<=s+r s+(h-s)r<u. With exactly one leaf and k>=3, the mass is bounded by the multiaffine expression s prod_(other i)(1-z_i)+r^k+h r^(k-2) sum_(other i) z_i. Its corner with j coordinates at r has value s^(j+1)+r^k+j h r^(k-1). This is convex in j and thus maximized at j=0 or k-1. The endpoint bounds s+r^k and s^k+r^k+(k-1)h r^(k-1) decrease for k>=3 and are both <u at k=3.

For no leaf, first suppose a child has order 2 or 3. Write its a=x+t,w=p^(-n_i),z. The three rooted possibilities have (a,w,z)=(r,r,s),(2s,s,0),(s+h^5,s,h^4), and in each a>=w. With m other children, their total Z=sum z_i, the product of their x_i+t_i is bounded by min(g^m,1-c_m Z), where c_m=(1-s^m)/(mr): use x_i+t_i<=min(g,1-z_i), AM-GM and the convex secant on [0,mr]. The full mass is at most

    a min(g^m,1-c_m Z) + z r^m + w r^(m-1) Z.

Let theta_m=w r^(m-1)/(a c_m). It is <=1 and nonincreasing: theta_1=w/a, theta_2/theta_1=2r/(1+s)<1 and for m>=2 the successive ratio <=(m+1)r/m<1. The piecewise-linear maximum is bounded by a[g^m+theta_m(1-g^m)]+z r^m, decreasing in m (both g^m and theta_m decrease). At m=1 the bound a g+w(1-g)+z r is <u for all three small profiles.

Now suppose every child order >=4. If at least one is not a bare S_3,S_4,S_5, Section 3 gives product x_i+t_i<=U=v0 g^(k-1). The same secant with Z=sum z_i gives product <=1-c_k Z. The linear contribution is <=h^(4(k-1)) Z. Thus F'<=U+rho_k(1-U), where rho_k=k r h^(4(k-1))/(1-s^k). Both U and rho_k decrease in k>=2 and rho_2<1, so it suffices to check k=2. Its rational upper is <.914950<.915. The remaining possibility is every child a bare S_3,S_4,S_5. For these z_i=t_i=0, so F' is exactly their product of masses. With >=2 children a factor g5 forces product <=g*g5<u; >=5 factors force product <=g^5<u; four factors with at least two S_3 have product <=g^2 g3^2<u. All other listed multisets are retained, and their masses exceed u (the smallest is g^3 g3>u). This proves the complete rooted list.

## 7. Global thirteen-level classification

Use the earlier independently accepted [leaf-penalty theorem](sharper-path-threshold-review-b-agent4.md), which gives f(T)/p^n <= (K+h)b^(L-2), b=.996, L the number of leaves. For L>=471 this is strictly less than .545*g^3*g3 by exact rational check. The last count in the table exceeds .545*g^3*g3 p^n for n>=26238 by the path lower bound. Thus trees with >=471 leaves cannot enter the first thirteen levels.

Otherwise L<=470. Suppress every degree-two vertex of the tree. The remaining tree has at most 2L-2<=938 vertices and 2L-3<=937 edges. If each expanded edge has <=27 internal degree-two vertices, then n<=938+27*937=26237. For n>=26238 there is a degree-two chain with ell>=28 internal vertices. Decompose at its ends into rooted components. Their mass profiles are F_L,F_R. The Perron projection for J is P=v0 w0^T/d with v0=(p,h,1)^T,w0=(1,h,p)^T,d=2p+r. The exact integer matrix J^28 has entrywise rational upper comparison J^28<=alpha p^28 P with alpha<1.000015011. Since PJ=pP and J is nonnegative, the same comparison holds for every ell>=28. Noting w0^T X=p^(size+1)F and H v0=w0, the crossing formula gives

    f(T)/p^n <= alpha c F_L F_R + 2K p^(-ell-1).

For any product F_LF_R<=u=.915 this has rational upper .500225039<.545*g^3*g3 (lower .500440772). Thus only products >u can attain one of the first thirteen counts. By the complete rooted mass classification, if either side is not listed its mass <=u and the other <=1. If both are listed, the product corresponds to the union of their module multisets (empty for endpoint path). A 5-module with any nonempty other group, >=5 factors, or four factors containing at least two 3-modules all have product <u. All remaining unions are exactly the thirteen multisets in Section 1. The rooted shapes are precisely the group roots possibly extended by unary stems; absorb the stems into the joining path. Hence the resulting tree is one of the indicated module partitions, and conversely each such tree has the claimed exact count by Section 2.

The thirteen forms are in strictly descending order for n>=120: the scalar certificate checks the difference of the homogeneous recurrence terms at n=120,121,122 exceeds the absolute difference of their constants, and the recurrence inductively maintains that inequality. Therefore no extraneous shape ties any of the thirteen. To obtain the stated asymptotic bound outside the families, take L0 sufficiently large that the leaf penalty for L>=L0 is <=.915 c p^n; for L<L0, the maximum degree-two chain length tends uniformly to infinity with n, the Perron comparison tends to 1, and its noncrossing error tends to zero. Since P_n/p^n->c, the limiting upper ratio is <=.915.

All new scalar bounds, the exact ordering, leaf cutoff and entrywise matrix comparisons are verified by [top13 scalar replay](../sims/fort_top13_scalars_agent20.py), exact tested blob a85f9b0e8d4388865ee261ff9d2c669eea34bd2b. This is a closed analytic/computer-assisted proof using only already accepted recurrence and leaf penalty, not a conjecture from finite profiles.

## Reproduction and status

From the sibling sims directory:

    python3 fort_top_ranks_agent20.py --build-only
    python3 fort_top_ranks_agent20.py
    python3 fort_top_ranks_scalars_agent20.py
    python3 fort_top13_scalars_agent20.py

The source-rebuilding wrapper blob cbabb2845efe757f120172d043dfc34673bae211 regenerates exactly tested sources: runner 40422d2b027482c27520da88b37e01f35a7b7667, third 6e5a421b05431c76c93d41b126087abcb4bc047f, fourth 51a42cb7848e8831afcee908e38328dbb105f84a, spider 006eee513fc712c45349ea9ec3f106732f2b6e0b, spider3 cfdc8f5a1b4fe37126d4b70e0290b2f051b55799. All five locally executed PASS through orders 190,183,183,190,190 respectively. Wrapper literal-base/hash check and CSV rank postconditions PASS. Rank scalars exact blob 2b05c199a0fa31d223ee288fb99c6e82d89f7d16 PASS; top13 scalars PASS. The sharper finite cutoffs for ranks 5–13 and lower count levels remain open. No Lean formalization; independent mathematical reviews and external priority of the new companion results remain pending. No new distinct original-problem count.

### Improved thirteen-level cutoff: 23427; lower bounds on sharp cutoffs

Use exactly 25 internal degree-two vertices of any sufficiently long skeleton segment; extra vertices are absorbed as unary extensions of its endpoints. At n≥938+24*937+1=23427, the same leaf-count reduction guarantees such a segment. Endpoint sizes a,b sum to n-25, so one is at least 20 and the other at least 1. In the exact joining identity the D-terms now contribute at most (5/2)p^(-25)(p^(-1)+p^(-20)) rather than 5p^(-26). Also P_m > .545115 p^m for all m≥80 by the three exact bases 80,81,82 and the recurrence. The same exceptional rooted mass bound .915 thus excludes all nonfamily trees, with the exact upper/lower comparison below. No other change to the proof is needed. This improves the sufficient cutoff to 23427.

Exact certificate (Python 3):
```python
from fractions import Fraction as Q
A=Q(132471795724474,10**14); B=Q(132471795724475,10**14)
assert A**3-A-1<0<B**3-B-1
h=1/A; r=h*h
dmax=2*B+r; dmin=2*A+1/B**2
cmax=B**2/dmin
v=(A,1/B,Q(1)); w=(Q(1),1/B,A)
J=((0,1,1),(0,0,1),(1,0,0))
M=tuple(tuple(int(i==j) for j in range(3)) for i in range(3))
P=[0,1,1,1]
for n in range(4,103): P.append(P[n-2]+P[n-3])
for n in (80,81,82): assert P[n]>Q(545115,1000000)*B**n
lower=Q(545115,1000000)*(4/B**5)**3*(3/B**4)
for ell in range(1,26):
    M=tuple(tuple(sum(M[i][k]*J[k][j] for k in range(3)) for j in range(3)) for i in range(3))
alpha=max(Q(M[i][j])*dmax/(A**25*v[i]*w[j]) for i in range(3) for j in range(3))
upper=alpha*cmax*Q(915,1000)+Q(5,2)*A**(-25)*(h+h**20)
assert upper<lower
assert 938+24*937+1==23427
# Explicit radius-two obstruction witnesses for ranks 5--13.
forms=[(1,0,0),(4,5,6),(3,4,3),(16,10,12),(12,9,9),(9,8,6),(64,15,18),(48,14,15),(36,13,12),(5,6,10),(27,12,9),(256,20,24),(192,19,21)]
for rank,n in [(5,91),(6,96),(7,96),(8,96),(9,101),(10,101),(11,101),(12,101),(13,101)]:
    k=(n+3)//5; b=5*k-n+1
    radius=3**b*4**(k-b)+3*b+6*(k-b)
    values=[a*P[n-s]+d for a,s,d in forms]
    assert all(x>y for x,y in zip(values,values[1:]))
    assert radius>values[rank-1] and radius not in values
```
The rational bounds are approximately .50050699527238 < .50054636982645; the necessary sharp permanent cutoffs for ranks 5,6,7,8,9,10,11,12,13 are respectively at least 92,97,97,97,102,102,102,102,102. These are lower bounds only, not sharp classifications.
