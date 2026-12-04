# The exact spectrum of three capped clusters of sizes (2,3,c)

Agent 51, 2026-12-04. General (non-strict) concave count trees. This is a new analytic companion to [the (2,2,c) spectrum](three-capped-clusters-nonmonotone-agent51.md) and strict Bhargava Q31, not a further verified original-problem count. Independent review and external priority pending.

**Theorem.** Three child clusters A,B,C of sizes 2,3,c (c>=2) have zero first two marginals and globally distinct negative subsequent marginals decreasing within each cluster. All leaf weights and the root count function are zero. Put n=c+5. For ranks <=6 the optimal subsets are exactly the sets with at most two elements in each cluster; subsequent ranks have forced cluster counts given by the ordered negative marginals. They admit a simultaneous leading-minor flag over every infinite field. For a finite field K of cardinality q the exact condition is:

- q<n: impossible.
- q=n: possible iff char(K)=5.
- q=n+1: possible iff char(K)>=5, or char(K)=3 and K contains F9.
- q>=n+2: always possible.

In particular a field of characteristic 2 never suffices with only zero or one spare field element, regardless of extension degree. This differs substantially from the quadratic-root boundary in the (2,2,c) family. It gives the first two exact infinite families of non-strict three-cluster spectra in this dossier.

## 1. Six-point direction reduction

Normalize a putative flag's first row to ones; the second entries x are distinct by rank two, giving q>=n. The third entries y define affine points. At rank three, all triples except those within a cluster are independent. In particular C is collinear on a nonvertical line (automatic for c=2), no point outside C lies on it, and every secant through two outside points avoids every selected C point. Shear the third row so C lies on y=0. As in the preceding manuscript, map the five outside points to (x/y,1/y) and add O=(0,0). The resulting six-point configuration has exactly one collinear triple, from B; all other triples are noncollinear, including those involving O because the original x labels are distinct. Its directions avoid the c selected C x-labels, so at most q-c+1=q-n+6 directions occur. Thus for q=n or n+1 it has at most six or seven directions.

We classify the relevant direction configurations directly. Let the unique collinear triple be on the horizontal line L, and the other three points U_1,U_2,U_3 form a triangle off L. Measure a nonhorizontal direction by lambda such that x+lambda*y is constant along its lines; horizontal is infinity. For a point U_i=(x_i,y_i), its three directions to the collinear triple with x-label set B on L are S_i=(B-x_i)/y_i. At any outside point, all five directions to the other points are distinct. At a collinear-triple point, the three outside directions are distinct and different from L. At most one side of the outside triangle is parallel to L. The two cases below refer to whether it has such a side.

## 2. At most six directions forces characteristic five

### No outside side parallel to L

The finite direction set D has size at most five; each outside point sees all five, so |D|=5. The three outside-side directions are distinct. Each S_i is D minus the two side directions incident to U_i. Hence there are two common cross directions r,s and the third direction of S_i is the opposite-side direction. Normalize the two common directions to 0,1. Each gives a perfect matching of the outside points with the three B points. The two matchings differ by a fixed-point-free permutation on three points, hence a three-cycle. Normalize B's labels to 0,1,t with t not 0,1, and relabel cyclically. The outside coordinates must be

    U_1=(0,1), U_2=(1,t-1), U_3=(t,-t).

The three remaining cross directions are t, -1/(t-1), (t-1)/t; the opposite-side directions are (1-t)/(1-2t), t/(1+t), 1/(2-t), respectively. The denominators are nonzero by the distinct-height case. Equating opposite pairs gives

    2t^2-2t+1=0,  t^2+1=0,  t^2-2t+2=0.

Substitute the middle equation into the other two: 2t=-1 and 2t=1. These are inconsistent in every characteristic (in char 2 either gives 0=1).

### One outside side parallel to L

Use an affine change preserving L to normalize U_1=(0,1), U_2=(1,1), U_3=(0,v), with v not 0,1. The finite outside-side directions are 0 and s=1/(v-1). The third outside point sees five finite directions, so D=S_3 union {0,s}, disjointly. Since S_1=B avoids 0 and S_2=B-1 avoids s, put Z=B/(v*s). This is a three-element set disjoint from {0,1} and satisfies

    f(Z)=v Z subset Z union {1},
    g(Z)=1+v(Z-1) subset Z union {0}.

Both maps are injective and have no fixed point on Z. If neither uses its exceptional target, both permute Z, and each is a three-cycle, so v^3=1. Their composition g f^{-1} is the nonzero translation by 1-v stabilizing Z, forcing characteristic 3. But then v^3=1 forces v=1, impossible. If just one is a permutation, it forces v of order three; the other, hitting its exceptional target, must consist of one chain of three elements (no cycles of length 1 or 2), whose third inverse iterate of its exceptional target is the target itself, impossible. Thus both hit their exceptional targets.

If v=-1, characteristic is odd and f requires Z={-1,a,-a}, with a not 0,+/-1. The g target 0 requires 2 in Z. In char 3, 2=-1, and g would have to swap a,-a, whose sum is 0 rather than 2. Otherwise Z={-1,2,-2}; g(-1)=3 must lie in Z, forcing char 5.

If v is neither 1 nor -1, each map consists of one three-element chain ending at its exceptional target (an internal 3-cycle would leave no room for a hit). For r=1/v we get

    Z={r,r^2,r^3}={1-r,1-r^2,1-r^3}.

The symmetry z -> 1-z of this odd-sized set is impossible in char 2. Otherwise one of r,r^2,r^3 equals 1/2, and the other two sum to 1. If r=1/2, the sum is 3/8=1, forcing char 5. If r^2=1/2, then 3r/2=1, impossible in char 3 and otherwise gives r=2/3 and 8=9. If r^3=1/2, r+r^2=1 gives r^3=2r-1, hence r=3/4; substitution gives 21/16=1, forcing char 5. This proves necessity at q=n.

## 3. At most seven directions is impossible in characteristic two

### 3.1 No outside side parallel to L

There are at most six nonhorizontal directions, including the three distinct outside-side directions. A side direction can occur on at most one cross edge, at the opposite outside vertex; each other direction is a matching of at most three cross edges. Call a direction *tripled* when it occurs on three cross edges (a perfect matching), and let m be the number of opposite-side directions also occurring as cross edges.

If there are at least two tripled directions, normalize them to 0,1 as in Section 2; again U_1=(0,1), U_2=(1,t-1), U_3=(t,-t). In characteristic 2 the three remaining cross directions are t,1/(t+1),(t+1)/t; the three opposite-side directions are t+1,t/(t+1),1/t. No opposite pair agrees, and an incident pair cannot agree by the absence of mixed collinear triples. The three remaining cross directions are either distinct or all equal: the map z -> 1/(1+z) has order three, with fixed points solving z^2+z+1=0. If distinct, the two tripled, three side, and three remaining cross directions give eight finite directions, impossible. If equal, t^2+t+1=0 makes the three side directions all equal, contradicting the outside triangle. Thus there are at most one tripled direction. Nine cross edges, at most three non-side directions (of total cross capacity at most 3+2+2=7), imply m>=2.

Normalize the outside triangle instead to U_1=(0,0), U_2=(1,0), U_3=(0,1), and use direction ratios x/y. The three opposite lines are x=y, x=1, y=1, concurrent at P_0=(1,1). Since L is not parallel to any triangle side, the matched opposite incidences of the collinear triple either all occur at P_0 or occur at distinct points of L.

**If P_0 is selected**, all three opposite incidences occur there. The other two B points P,Q have three cross directions each, all non-side. They must use the same three directions with a three-cycle matching (no fixed match at an outside vertex). Swap P,Q if necessary to take P-U_1 parallel Q-U_2, P-U_2 parallel Q-U_3, P-U_3 parallel Q-U_1. Write P=(1+a,1+u*a), Q=(1+b,1+u*b), since L is nonvertical, with u not 0,1. The determinant equations are a=1+(u+1)b, b=1+u*a, 1+(u+1)a+u*b=0. The first two give a(1+u+u^2)=u; the second and third give a(1+u+u^2)=1+u. Contradiction.

**If all three matches are distinct**, the collinear points are B_1=(r,r), B_2=(1,s), B_3=(w,1). Their non-side cross direction pairs, in the order of the other outside vertices, are

    (p,1/p) at U_2,U_3, p=(r+1)/r;
    (q,q/(1+q)) at U_1,U_3, q=1/s;
    (k,k+1) at U_1,U_2, k=w.

All six ratios lie outside {0,1,infinity} and there are at most three distinct ratios. The three pair types arise from the fixed-point-free involutions I(z)=1/z, J(z)=z/(1+z), K(z)=z+1 on that domain. Two coincident unordered pairs force a fixed point of a product of distinct involutions, hence z^2+z+1=0. Otherwise three different pairs on at most three labels would form a triangle; composing the three different involutions in the order around the triangle gives a transposition in the six-element Mobius group permuting {0,1,infinity}, hence one of I,J,K, which has no fixed point on the domain. Therefore two pairs coincide on the two roots of the quadratic; the third pair shares a root and hence also uses those two. At U_3 the two ratios must differ, so q=1/p; at U_1 they must differ, so k=p. This gives B_1=(p,p), B_2=(1,p), B_3=(p,1), which are not collinear.

**If exactly two matches are distinct**, relabel them as B_1=(r,r), B_2=(1,s); the third B point B_3 has no opposite incidence. Its three non-side ratios (a,b,c) to U_1,U_2,U_3 must use all three available non-side directions. The first two B points give pairs (p,P)=(p,1/p) and (q,Q)=(q,q/(1+q)). These overlap. The equality P=Q is impossible at U_3. If both pairs coincide, the root argument just given yields B_1=(p,p), B_2=(1,p), making L horizontal contrary to this case. Thus precisely one of p=q,p=Q,P=q holds; the union has three distinct values. Since B_3=(a/(a+b),1/(a+b)), the ratio equation is c=a/(1+a+b).

- If p=q, then c=p and {a,b}={P,Q}. Here 1+P+Q=1/[p(1+p)]. If a=P the right side is 1+p, and if a=Q it is p^2; neither equals p.
- If p=Q, then q=p/(1+p), c=q, a=p,b=P (the U_2 ratio cannot be p). The ratio equation would give p/(1+p+P)=p/(1+p), impossible.
- If P=q, then Q=1/(p+1), c=p, a=Q,b=P (the U_1 ratio cannot be P). The right side is p/(p^2+p+1), not p for p not 0,1.

This exhausts the distinct-height case.

### 3.2 One outside side parallel to L

Normalize U_1=(0,0), U_2=(1,0), U_3=(0,1); the collinear triple is on y=b with b not 0,1, and x-label set X of size three avoiding 0 and b+1 (the two other triangle-side intersections). Set r=b/(b+1), nonzero and not 1. Multiply the finite direction ratios x/y by b. The set

    D'={0,b} union X union (X+1) union rX

has size at most six. In particular rX avoids 0,b. Put Y=X union (X+1), a union of pairs under translation by 1. Its size is either six or four.

If |Y|=6, then D'=Y and X={1,b,x}, with the three translation pairs disjoint (0 cannot be in X, b+1 cannot be in X). The three distinct values r,rb,rx must be among {1,b+1,x,x+1}. If r=b+1 then b^2+b+1=0 and rb=1, so rx must be x or x+1; the former forces r=1 and the latter x=1/b=b+1, forbidden. Otherwise r is x or x+1 (r cannot be 1). If r=x, then r^2 must be b+1: it cannot equal 1 or r, and r^2=r+1 would make r and hence b quadratic roots and return to the excluded r=b+1. The identity r^2=b+1 gives b^2=(b+1)^3 and rb=(b+1)^2=b^2+1, which cannot equal either remaining option 1 or r+1=1/(b+1) (these would force b=0 or 1). If r=x+1 then x=1/(b+1); rb cannot be x or b+1 (the first gives b=1, the second 0=1), so rb=1, again making b a quadratic root, excluded.

If |Y|=4, write X={a,a+1,x}. At most one of 0,b lies in Y: 0 in Y requires 1 the singleton of X since 0 is forbidden; b in Y requires b the singleton since b+1 is forbidden, and b differs from 1. If neither lies in Y then rX subset Y (the two spare directions are 0,b). The difference r of the first two images lies among the three differences 1,a+x,a+x+1 of Y. Swapping a,a+1 if necessary, x=a+r. Then Y=a+span_F2{1,r}, and differences r,r^2 of rX require r^2=r+1. The span is F4; r*a in a+F4 forces a in F4, so Y=F4 contains 0, contradiction.

If exactly one of 0,b lies in Y, assume 0 by swapping U_1,U_2 via x -> x+1+y, y unchanged (this interchanges whether 0,b are in the translated Y). Then X={1,a,a+1}, Y={0,1,a,a+1}, b not in Y. At least two of r,ra,r(a+1) must lie in {1,a,a+1}. If r lies there, swap a,a+1 so a=r. Having one more of r^2,r^2+r in {1,r,r+1} forces r^2+r+1=0, hence b=r/(1+r) is the other root in Y, impossible. If r lies outside Y, both ra,r(a+1) lie in {1,a,a+1}; their difference r is one of 1,a,a+1, also impossible. This finishes characteristic 2.

## 4. At most seven directions in characteristic three forces F9

Assume char 3 and no F9 subfield. Every element outside the prime subfield has degree >=3 over F3, so cannot satisfy a nonzero polynomial of degree at most two over F3. We use this repeatedly below.

### 4.1 No outside side parallel to L

Use the tripled-direction and m notation from Section 3.1. With two tripled directions, the same normalization U_1=(0,1), U_2=(1,t-1), U_3=(t,-t) has t outside F3, since t=0,1 forbidden and t=-1 makes all three heights equal. The three residual cross directions are distinct: z -> 1/(1-z) has order three and its only fixed point in char 3 is -1. Their only possible coincidences with side directions are opposite incidences, governed by the three quadratic equations in Section 2, each irreducible over F3. None can occur without F9, so eight finite directions result, impossible. Therefore at most one tripled direction and m>=2.

Normalize the outside triangle to (0,0),(1,0),(0,1). The opposite lines are x+y=0, x=1, y=1, with distinct pair intersections (1,-1),(-1,1),(1,1). The line L is not parallel to triangle sides. We separate whether two matched opposite incidences are at the same B point.

**All matched points distinct:** by relabeling, two are B_1=(u,-u), B_2=(1,v). Their non-side ratios to U_2,U_3 and U_1,U_3 respectively are

    p=1/u-1, P=1/(1-p);
    q=1/v, Q=q/(1-q).

Both p,q lie outside F3 (0,1,-1 would be a degenerate point or shared incidence). P,Q do too. The pairs overlap, P=Q forbidden at U_3. If both pairs coincide, p=Q and P=q give p^2+1=0, impossible. Thus exactly one of the three relations below holds and their union L_0 has three values:

    I: p=q, L_0={p,P,Q};
    II: p=Q, q=p/(1+p), L_0={p,P,q};
    III: P=q, Q=-1/p, L_0={p,P,Q}.

If the third B point has no opposite incidence, its ratios (a,b,c) to U_1,U_2,U_3 are a permutation of L_0, with a not q, b not p, c neither P nor Q. A point with these ratios must satisfy c(1-a+b)=a (solve y=1/(a-b), x=a/(a-b)). The possible assignments and the resulting reduced polynomial conditions over F3 are:

    I:  (P,Q,p) gives 1=0 (since 1-P+Q=0);
        (Q,P,p) gives p+1=0.
    II: (p,P,q) gives p^2-p-1=0.
    III:(Q,P,p) gives (p+1)(p^2+p-1)=0.

All impossible. If instead the third B point has the third opposite incidence, it is (k,1) and its non-side ratios k,l=k-1 belong to L_0 with k not q and l not p. The possible pairs and the numerators of k-1-l (constant nonzero factors omitted) are:

    I:  (P,Q): 0; (Q,P): 1.
    II: (p,P): p^2+p-1; (p,q): p^2-p-1; (P,q): p^2.
    III:(p,P): p^2+p-1; (p,Q): (p+1)^2; (Q,P): p^2-p-1.

All denominators are nonzero. The sole identity case I,(P,Q) gives determinant of B_2-B_1,B_3-B_1 equal to (p^2+2)/[(p-1)(p+1)]=1 in char 3, violating collinearity. All others require a forbidden prime-field value or a quadratic root. This table is just direct substitution into k-1-l, not a computer search.

**Two opposite incidences at the same point:** relabel so the point is P_0=(1,-1). If m=2, the other B points P,Q have three non-side cross directions each and thus must use the same three in a three-cycle matching. Parameterize P=(1+a,-1+t*a), Q=(1+b,-1+t*b) on L, which is not vertical. As before swap them if needed to take P-U_1 parallel Q-U_2, P-U_2 parallel Q-U_3, P-U_3 parallel Q-U_1. The three determinant equations, linear in (a,b,1), are

    -a+(t+1)b-1=0,
    -(t+2)a+b+1=0,
    -(t+1)a+(t+2)b+1=0.

The determinant of their coefficient matrix is t^2+5t+5, irreducible modulo 3, contradiction. If m=3, another point is (w,1), w outside F3, since prime-field w would lie on a triangle side or make L parallel to one. The three non-side directions used by these two B points are 1 (P_0 to U_3), w (to U_1), w-1 (to U_2). They are distinct. The remaining B point has all three as its ratios (a,b,c), in a derangement of (w,w-1,1); the assignments (w-1,1,w) or (1,w,w-1) in c(1-a+b)=a give respectively w^2+w-1=0 or w^2-w-1=0. Both impossible. There cannot be three matched opposite incidences at one point in char 3. This finishes the no-parallel-side case.

### 4.2 One outside side parallel to L

Normalize U_1=(0,0), U_2=(1,0), U_3=(0,1), and B line y=b with b not 0,1, selected x-labels X avoiding 0 and 1-b. Put r=b/(b-1), e=-b=r/(1-r). Scale finite direction ratios by b; we require

    D'={0,e} union X union (X-1) union rX, |D'|<=6.

Here X avoids 0,e+1, and rX avoids 0,e. Let Y=X union (X-1). Because translation by 1 has order three, the three X labels occupy either one prime-field coset (|Y|=3), two cosets (two in one and a singleton in another, |Y|=5), or three cosets (|Y|=6).

If |Y|=3, X=Y is a whole coset, neither 0 nor e in it (otherwise 0 or e+1 in X). At least two points of rX must be in Y, so comparing their difference forces r in F3, hence r=-1. Then -X=X by coset intersection, forcing X=F3, impossible.

If b in F3 then b=r=-1 and e=1. The only possible X label in F3 is 1. For |Y|=5 or 6, at least one of 0,e belongs to Y and therefore 1 in X, a singleton in the prime-field coset. Then Y contains only 0,1 there and -X contains -1 not in Y. For |Y|=6 this alone contradicts D'=Y. For |Y|=5, the other two X labels in a common nonprime coset are mapped by negation to a different coset (a nonprime coset cannot be its own negative in odd characteristic), so all three images are outside Y. Impossible. We may assume b,r,e outside F3.

If |Y|=6 then D'=Y, X={1,e,x} in three distinct prime-field cosets, and rX must lie in {1,e-1,x,x-1}. Since r outside F3 and r=e-1 would give r^2+r-1=0, r is x or x-1. But re cannot be 1 (r^2+r-1=0) or e-1 ((r-1)^2=0). So re is the other of x,x-1. If r=x then re=r-1 gives 2r^2-2r+1=0; if r=x-1 then re=r+1 gives r^2+1=0 in char 3. Both require F9.

If |Y|=5, at least one of 0,e belongs to Y. Suppose exactly one does. Swapping the two horizontal triangle vertices by x -> 1-x-y, y unchanged interchanges their membership (Y maps to e-Y), so assume 0 in Y and e outside. Then X contains 1 and rX subset Y, since the one extra direction is e. If the two X labels in the common coset include 1, they are {1,-1}, and Y=F3 union {x,x-1}; r,-r outside F3 would both have to be x,x-1, forcing r in F3. Otherwise 1 is the singleton, Y=(a+F3) union {0,1}, and the pair images under multiplication by r lie in different cosets. Since r itself lies in a+F3, one pair image must equal 1, so 1/r in a+F3=r+F3. This gives a degree-two equation over F3, impossible.

Finally if both 0,e in Y, the two cosets must be F3 and e+F3. At least two rX points lie in Y minus {0,e}. If the two X labels in the common coset are in F3, X={1,-1,e}; Y minus {0,e}={1,-1,e-1}. Neither r nor -r can be e-1 (each equality yields a degree-two equation over F3), nor can they be prime-field values. At most one image lies in Y, impossible. If the common coset is e+F3, X={e,e-1,1}; Y minus {0,e}={1,e-1,e+1}. The image r cannot equal any of these (r=e-1 or e+1 yields a quadratic). Also re cannot be any of them (respectively r^2+r-1=0, (r-1)^2=0, r^2=1). Again at most one image lies in Y. This proves the claimed char-3 obstruction.

## 5. Full-flag constructions

Use the [six-row tensor flag](three-capped-clusters-nonmonotone-agent51.md#sufficiency-a-three-cluster-tensor-flag): choose distinct labels X_A={0,1}, X_B of size three, X_C of size c, and h=0,1,t not equal with X_C avoiding (1-t)X_A+tX_B. The rows 1,x,h,h*x,h^2,h^2*x and subsequent local polynomial rows in negative-marginal order give exactly every desired leading minor. Thus we need at most q-c unavailable labels (including X_A and X_B).

- **Char 5, q>=n:** take t=2 and X_B={2,3,4}; the weighted sums are contained in the five-element prime subfield, exactly X_A union X_B.
- **Char >=5, q>=n+1:** take t=-1, X_B={2,4,-2}; these are three distinct labels outside {0,1}, and the weighted sumset 2X_A-X_B is contained in X_A union X_B union {-4}.
- **Char 3 containing F9, q>=n+1:** choose t^2-t-1=0. Start with X_B={t-1,2-t} as in the (2,2,c) proof, and add d=2t-3. In char 3 d=-t and is distinct from 0,1,t-1,2-t (the quadratic has no prime-field root). Then t*d=2-t and t*d+1-t=-d; thus only one new hole outside the five labels is needed.
- **Char 2, q>=n+2:** choose t not 0,1 and not a root of t^2+t+1 (possible since q>=9, in fact q>=16). Let d=(1-t)/t, X_B={t,t+d,1/t}. They are distinct from each other and from 0,1: a collision would force t=0,1 or t^2+t+1=0. The first two B labels have a two-element weighted sumset, since their difference is d and char 2. The third label contributes exactly 1,t, already in X_A union X_B. At most two extra holes suffice.
- **Char 3, q>=n+2:** choose t=-1 and X_B={-1,b,-b} with b outside F3 (q>=9). The first label contributes 0,1; the other two contribute -b,b already selected, and at most two more labels -b-1,b-1. Again at most two extra holes.

Infinite fields admit choices by excluding finitely many labels. This proves the exact theorem, including simultaneous rank four and five rather than merely rank-three feasibility.

## 6. Diagnostics and novelty scope

The self-contained [exact finite diagnostic](../sims/verify_capped_cluster_spectra_agent51.py) exhausts normalized rank-three supporting-line configurations with pairwise distinct x labels, checking 80 boundary decisions across F7,F8,F9,F11,F13,F16,F17,F19,F23,F25,F27,F29,F31,F32, for both (2,2,c) and (2,3,c). All PASS locally; the field implementation checks every nonzero element invertible. No finite search is a premise of the analytic proofs.

The related recent [Grinberg-Liber arXiv:2612.02365](https://arxiv.org/abs/2612.02365) abstract proves rational positive flags; full text was inaccessible. [Bernstein-Vaduthala arXiv:2504.00267v2](https://arxiv.org/html/2504.00267v2) treats uniform, binary, ternary and regular full flag matroids, not the finite-field spectrum of these capped partition flags in the inspected sections. A complete literature comparison with finite-plane direction results is pending; the mathematical argument above is self-contained. No claim of external peer review or a new original count.
