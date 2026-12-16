# Exact recursive variable-capacity packing through residual threshold 23

Agent 36, 12 December 2026. New author-level companion to A44's [recursive capacity construction](recursive-capacity-agent44.md), exact blob c07d48db39c38b1fe7311ab13a134d9e9299e09a, and [two-stage upper](two-stage-residual-agent44.md), blob 4754de8bbf98cc9e6c7560fff6f05ccf8552ef87. Uses Lindsey's classical Hamming edge-isoperimetric theorem (1964, DOI 10.1080/00029890.1964.11992272). No claim of a new original OP2 answer or external priority.

## 1. Statements

Use A44's recursive integer G(h,r,J) for 0<=r<h and a product J of complete graphs of orders 2,...,h-1. Let nu_m(h,r,J) be the largest number of disjoint nonempty induced minimum-degree-(h-1) subgraphs of K_m square J, with total use at most r vertices in each J-layer (m>=h). For h=1 the analogous formula with r=0 is zero. When r=0 or r-1+deg J<h-1 the number is zero. Otherwise greedily fully saturate the largest factors of K_r square J at degree h-1, with product B, total degree S_B, and k=h-S_B. For k=1 the gain is r|J|/B. For k>1 let J=J0 square J1, where J0 contains the actual J factors of order >=k and J1 the remaining factors. Put M=r|J0|/B=kb+s, 0<=s<k. Recall

    G(h,r,J)=b |J1|+G(k,s,J1).

**Theorem A.** For every h<=23, m>=h and admissible r,J, nu_m(h,r,J)=G(h,r,J). More generally the equality holds whenever the second residual weighted-model bound in Section 4 attains G(k,s,J1); for all h, this gives a third-stage upper bound for nu_m (one further stage than the currently established ordinary-partition upper). It is independent of m.

**Theorem B.** The same recursive formula is exact among original threshold partitions having the maximum p=floor(L/h) colors confined to each original short layer. Here the original saturated product is A, threshold D=S_A+h-1, remaining long product L=ph+r, and short product J. For h<=23 the maximum *under this no-loss condition* is p|J|+G(h,r,J). This also holds under the more general equality criterion in A. The unrestricted ordinary partition upper for h>=12 is NOT claimed.

The key is an exact reduction of a no-loss family to the weighted support model underlying A44's two-stage argument. Although the new weights may be rational, the next local loss variables are still integers. The first step introduces no partially paid slices. This is different from iterating the general two-stage argument after a step that already allocated partial credits.

## 2. Greedy minimum, fibre compression, and weighted support costs

For a descending list of clique orders let F_X(d) be the greedy box size at integer target degree d: fill whole largest axes in order, then one partial axis. Set F_X(d)=1 for d<=0; targets greater than deg X are infeasible. Lindsey's ordinary edge-isoperimetric theorem says that the lex segment (largest axes changing fastest) maximizes induced edges at fixed size. The segment of size F_X(d) is a d-regular box. For every nonempty smaller segment, there is a positive edge boundary within that connected box, so the average induced degree is strictly less than d. Thus F_X(d) is a lower bound even for induced subsets of average degree >=d. For d>=1 the box has edge connectivity d (explicit coordinate paths, or standard Cartesian product connectivity); consequently every nonempty Y with |Y|<F_X(d) satisfies

    d |Y|-2 e(Y) >= d.                                (1)

Direct compression: in a single capacity-r class S subset K_m square J, replace each long fibre S_y by the first |S_y| symbols. In-fibre clique edges are unchanged; an edge between adjacent short fibres contributes |S_y intersect S_z|, which increases to min(|S_y|,|S_z|). The compressed set lies in K_r square J and retains at least the original total edge count. Therefore a slice with internal minimum degree D' has size at least F_{K_r square J}(D'). This proves the literal capped-fibre minimum-size assertion without needing compression to preserve minimum degree at each individual vertex, or to preserve disjointness between different classes. It is only a per-class size argument.

For the saturated-product and recursively weighted versions, fix a list of saturated orders each >=h, with product A and degree S_A. Use the virtual base T=A square K_h (notation A also denotes the corresponding product graph). Define

    f_h(d)=F_T(S_A+h-1-d)/A

at integer d>=0, extend by linear interpolation. Thus f_h(d)=h-d for 0<=d<=h-1, then the successive saturated factors are removed in reverse order, and f_h is eventually constant 1/A. It is positive, decreasing in the weak sense, convex and affine on each unit interval: a factor of order n removed from current multiplier v contributes slope -v/n, and each next factor has larger order and smaller v.

We use the following abstract **weighted support model**. There are finitely many indexed connected nonempty supports Y_c in J, each of size >=2 (the local singleton classes are accounted separately). At each y in Y_c there is a positive weight w_{cy}>=f_h(deg_{Y_c}(y)). The budgets are

    sum_{c:y in Y_c} w_{cy} <= r+h l_y,   l_y a nonnegative integer.

The objective is number of supports minus sum_y l_y. Multiple equal supports are allowed. The weights may be real. In the actual partition model, each short layer has p-l_y confined colors, each of normalized size >=h; the crossing color's weights are its slice sizes divided by A. A class can be taken connected by splitting components, increasing the count without losing any degrees. Projection of a connected set is connected. Every vertex of a class in slice y has at most deg_{Y_c}(y) external same-color neighbors, so the ordinary greedy lower bound gives exactly the weighted model. For capacity packings, take A=1 and l_y=0; weights are fibre sizes, and no local singleton class is possible since r<h.

### 2.1 Weighted interpolation lemma

For any induced support Y in a clique product X, |Y|=m, write E(m) for the lex-segment edge count. For m between F_X(j) and F_X(j+1), E(m) is at most the chord between the two regular-box counts jF_X(j)/2 and (j+1)F_X(j+1)/2. Indeed the lex segment contains a partial factor with q full slices of size C, then u additional vertices in one slice. They contribute q u edges to the full slices and at most (j-q+1)u/2 internal edges because the full C-box is (j-q+1)-regular. This is the chord slope. At m=F_X(j), E(m) is exactly the box count.

Consequently, for any integer e>=0 and weights w_y>=f_h(e+d_y), d_y=deg_Y(y), Jensen and monotonicity imply

    sum w_y >= m f_h(e+2E(m)/m).

Replacing E by its chord makes the right side no larger, and because f_h is affine between successive integers, the resulting bound is precisely the linear interpolation of F_X(j) f_h(e+j) and F_X(j+1) f_h(e+j+1). In particular all lower bounds that hold at the relevant greedy endpoints hold throughout the corresponding size range. This works also for disconnected slice supports.

At any endpoint j, the product F_X(j) f_h(e+j) is a normalized rectangular size in T square X of degree at least S_A+h-1-e (choose both greedy boxes). Thus for every nonempty support the weight is at least the ordinary greedy minimum on T square X, divided by A. Write H=h-e. If all X factors are <H, H>=2, and |Y|>=2, the same endpoint argument restricted to j>=1 gives the stronger

    sum w_y >= 2(H-1).                               (2)

To see the endpoint inequality, take a nontrivial used X factor of size q in the box, 2<=q<=H-1. The remaining rectangular factors must supply degree at least S_A+H-q. Their ambient product contains T and has no X order >=H, so their greedy minimum is A(H-q+1). The total normalized product is >=q(H-q+1)>=2(H-1). If X is trivial the non-singleton case is vacuous.

### 2.2 Abstract residual dichotomy

Suppose 1<=r<=H-2 and all X factors <H. Put a=H-r>=2, call an incidence low if d_y<a. A non-singleton support either has total low weight >=H+r, or (if deg X>=a) has total weight at least E_R=F_{K_r square X}(H-1).

For |Y|<F_X(a) when deg X>=a, (1) gives total low deficit sum_{low}(a-d_y)>=a. If there is exactly one low it has degree zero and all others have degree >=a. Deleting the isolated low gives a nonempty min-degree-a set smaller than F_X(a), impossible. Thus at least two lows; low weights are at least r+(a-d_y), giving total >=2r+a=H+r. If no high vertex (including the infeasible case deg X<a), (2) gives the same conclusion. For |Y|>=F_X(a), apply the interpolation lemma at endpoints j>=a. For j<=H-1, f_h(e+j)=H-j<=r; adjoining the corresponding clique to the J box gives a feasible box in K_r square X, so weight >=E_R.

For j>=H-1 the endpoint product cannot fall below F_X(H-1). Starting at j=H-1 all saturated factors are full. On each removal interval of a saturated factor of order n>=h, its multiplier decreases from 1 to 1/n. The current X partial factor of size q increases by u until it fills or the removal interval ends. At the first such segment q+u<=n (X orders <H<=h<=n), and (q+u)(n-u)>=qn. At every subsequent X-factor segment q resets to 1 and n is replaced by the current remaining multiplier numerator n'>=1; u<=n'-1, so the same product inequality holds. Restart at each saturated-removal breakpoint; after all removals f is constant. Thus every endpoint product is >=F_X(H-1)>=E_R. This proves the dichotomy in the abstract model.

For r=H-1, any non-singleton slice obeys (2), and E_R=2(H-1) if the residual is feasible. A singleton has weight at least H (and is reduced-low if H>r). These observations handle the boundary r=H-1 without using the low-weight dichotomy.

### 2.3 Universal abstract volume bound

Set e=0, X=J. For 1<=r<=h-2, charge each color whose low weight >=h+r exactly one unit, proportional to its low weights. All other crossing colors have weight >=E_R if feasible and receive unit charge proportional to all their weights. The latter charges per weight are <=1/E_R<=1/(h+r), since E_R>=2(h-1). A zero-loss layer has no low incidence (its weight would be >=r+1), so its charge is <=r/E_R; a positive integer-loss layer has charge <=(r+h l_y)/(h+r)<=l_y. Thus the abstract objective is <=floor(r|J|/E_R). Infeasible case all colors are low-paid, giving <=0. If r=h-1 use total nontrivial weight >=2(h-1) directly; (r+h l_y)/(2(h-1))-l_y<=1/2, giving <=floor(|J|/2) for nontrivial J. If r=0, the ordinary greedy bound gives each support weight >=h, hence objective <=0. Trivial J has no supports.

## 3. First grouping and zero-loss reduction

Assume feasible r>0 and let B,k,J0,J1,M,b,s be as in Section 1. If k=1, the greedy min is B and the volume bound is exactly G. For k>1 B is nonempty and all its factors are >=k; if a partial greedy factor is next, its order is >k, so S_B>=k and h>=2k. All factors of B are among r and J0, so M is integral. Write ell for the largest factor of K_r square J, contained in B. Let Z be a color's projection on J1 and d_z its support degree there. At z its inner support in J0 has degree d_y and its original weights satisfy w_y>=f_h(d_z+d_y). (The full support degree is at most d_z+d_y.) Define phi as the normalized cost f_k for the enlarged artificial saturated product A B: it is k-d for d<=k-1, F_B(h-1-d)/B for k-1<=d<=h-1, and f_h(d)/B thereafter.

If H=h-d_z<=ell, the ordinary greedy whole-slice bound in Section 2.1 is >=B phi(d_z), with equality of the greedy expressions: for positive H<=ell, F_B(H-1)=H, and for d_z>=h-1 use the original saturated factor removal. If H>ell then every inner factor and r is <H. For nonsingleton support use Section 2.2: either weight >=F_{K_r square J0}(H-1)>=B phi(d_z), or reduced-low weight >=H+r. The inequality for the greedy size holds since the full B prefix remains available for d_z<=k-1 (remaining factor product >= remaining degree plus one), and for d_z>=k-1 the B prefix alone supplies the greedy minimum. If residual infeasible, all incidences are low. If r=H-1 then H=ell+1, r=ell, and (2) gives weight >=2ell=B phi(d_z) for a nonsingleton. Singleton support has weight >=H and is reduced-low if H>ell. A reduced-low incidence is original low since d_z+d_y<h-r.

In a **zero-loss family** no reduced-low incidence exists. Therefore every nonempty outer slice, including every color confined to a single outer layer, has weight >=B phi(d_z). Divide its total weight by B. The total new weight in each outer layer is <=M. Each local (singleton outer-support) color costs >=k, so its number b_z is <=b. Put L_z=b-b_z, a nonnegative INTEGER. Remaining crossing weights satisfy

    W_z <= M-k b_z = s+k L_z.

Their individual costs are >=phi(d_z). Their supports Z are connected since original supports are connected. This is exactly the same weighted support model at threshold k, hole s, actual short product J1 and artificial saturated factors A B. The original number of colors is

    b |J1| + (#new crossing colors - sum L_z).         (3)

No partial-credit variable has been introduced. The reduction also holds when original l_y=0 but A arbitrary, so it applies to no-loss partitions. In the literal capacity case it could equivalently be obtained by the fibre compression from Section 2 and the residual greedy size bound. The new weights need not be integers; all inequalities below admit real weights, while L_z is integer.

## 4. Two-stage bound for the weighted model

For clarity, here is the extension of A44's all-order two-stage argument to this exact weighted model. It is necessary because the new weights in (3) do not need to be vertex counts of a literal Hamming graph.

Apply the grouping notation of Section 3 to an arbitrary weighted model with integer l_y, and assume k>=3, s>0, J1 nontrivial; the k<=2, s=0 or trivial cases follow directly from the universal volume bound (k=2 has no J1 factors). Every slice with normalized total weight >=B phi(d_z) is good. For any nongood slice, Section 3 supplies reduced-low weight >=H+r in a nonsingleton, >=H in a singleton. Charge it alpha_z equal to its reduced-low weight divided by h+r. Such incidences are original low, so their total charge at each original layer is at most l_y: if l_y=0 impossible, and otherwise (r+h l_y)/(h+r)<=l_y. A nongood local color (outer support singleton) has nonsingleton inner support and H=h, so alpha>=1. Nongood crossing slices consume at least h alpha_z in original normalized weight (indeed h+r times alpha_z). Let lambda_z=sum of original l_y in this outer layer minus all these paid credits, >=0. Count good local colors b_z and put m_z=b_z-b, an integer; remaining good-crossing weights divided by B have total W_z. Original total budget gives

    W_z <= s-k m_z+c lambda_z,   c=h/B<=2.            (4)

Let a=k-s. If deg J1>=a set E=F_{K_s square J1}(k-1); E>=2(k-1), and E>=k+s for a>=2. For a=1, E=2(k-1)=2s. Give each good crossing incidence weight w' the charge w'/(k+s) if a>=2 and d_z<a, and w'/E otherwise. If infeasible, all good crossing incidences are low, with charge w'/(k+s).

Layer inequality: m_z-lambda_z+sum good charges<=s/E in feasible case, <=0 if infeasible. With a good low incidence, W_z>=s+1. The left side is <=[s+s m_z-(k+s-c)lambda_z]/(k+s). For m_z<=-1 it is <=0. For m_z>=0 use c lambda_z>=k m_z+1; (k+s-c)/c>=s since c<=2 and k>=s+2. With no good low incidence and feasible E, use W_z/E. For m_z<=0 the bound follows from E>=k,c<=2. For m_z>=1 use lambda_z>=(k m_z-s)/c; the desired inequality is (k-c)m_z>=s(1-c/E), which follows from k-c>=s for a>=2, and k-c>=s-c/2 for a=1. Infeasible and no low gives W_z=0, hence m_z<=lambda_z (when m_z>0, k m_z-s>=2m_z). This proves the layer inequality using the integrality of m_z, but not any integrality of weights or lambda_z.

For a paid outer-cross slice d=d_z>=1, alpha>= (h-d)/(h+r). If d<=k-2 then

    alpha >= (k-d)/(2(k-1)).

Cross multiplication follows from h>=2k-1, r<=h-k+1 and d>=1: the difference is bounded below by (k-1)(k-3) plus nonnegative multiples of d-1 and h-(2k-1). If d>=k-1, a paid slice requires d<h-ell<=h-1; the ratio F_B(v)/(v+1) is nondecreasing (on each partial factor segment a constant times (u+1)/(T+u+1)). Therefore phi(d)<=(h-d)/(S_B+1) and alpha>=phi(d)/3>=phi(d)/(2(k-1)), since r<=S_B+1, k<=S_B+1. Every paid and good charge is thus >=phi(d)/E for feasible E. At low d<a there is also

    alpha >= min(1/2,(k-d)/(k+s)).

Indeed minimize (h-d)/(2h-k+1) over h>=2k-1. For d<=(k-1)/2 the infimum is 1/2, otherwise it is (2k-1-d)/(3k-1), at least (k-d)/(k+s) since the cross-multiplied difference is -k^2+(2k-1)s+d(2k-1-s), nonnegative already at d=(k-1)/2. Good low charges satisfy the same bound.

Each crossing color gets total charge >=1. If all d<a, sum(k-d)>=2(k-1): if its support size q>=k, each summand >=2, and for 2<=q<k use d<=q-1 and q(k-q+1)>=2(k-1). The preceding comparison applies also to good low charges (k+s<=2(k-1)); hence total >=1, including infeasible E. If q>=F_{J1}(a), the large-support argument in Section 2.2, with artificial saturated product A B, gives sum phi(d)>=E, and all charges are >=phi(d)/E. If 2<=q<F_{J1}(a) and a>=2, apply (1). At least two low vertices because the projected support is connected so every d>=1, and total deficit sum_{low}(a-d)>=a. For low charge lower bound min(1/2,(k-d)/(k+s)), if at least two capped vertices (d<=a/2), their charges already total one. If none capped, all low charges sum >=(2s+a)/(a+2s)=1. If exactly one capped v, apply (1) also after deleting v: the other low deficits sum >=a-d_v (subtract the deficit of v from a q-2e(Z)>=2a-2d_v). Their charges sum >=(s+a-d_v)/(a+2s)>=1/2, and v contributes 1/2. This is the single-capped-low deletion argument. When a=1, q>=2=F_{J1}(1) always.

Summing the layer inequalities counts each paid-only local color by at least one original credit and each outer-crossing color by at least one total paid/good charge. Good local excess is m_z. Algebraically subtracting the original losses, the objective is at most b|J1|+sum_z(m_z-lambda_z+sum good crossing charges). Therefore the bound is

    b |J1| + floor(s |J1| / E)                        (5)

when feasible, otherwise b|J1|. This is A44's two-stage bound in the fully abstract model. No realization of rational weights by a graph and no differentiation of a changing local budget is needed. The only required original integer variables were l_y, and hence m_z. Partial credits produced by this step are NOT asserted to have this same integer-loss structure at another grouping.

## 5. Exactness through 23 and explicit strict improvement

Apply (5) at the reduced threshold k in the zero-loss model of (3). This yields an extra upper-bound stage. When h<=23, k<=11 (unless k=1 or 2, trivial cases). The next residual j<=floor(k/2)<=5. For a terminal residual j<=5 and hole t, all factors of K_t square remaining short product have order <j, and target j-1<=4. Greedy selection therefore uses only full factors and at most a size-two partial factor: for target 4, largest 4 leaves one degree, largest 3 leaves two with all factors <=3, largest 2 has all binary factors; target 3 or less is immediate. The Lean small_finish theorem checks this for arbitrary descending lists, not just finitely many tested profiles. Full prefix boxes tile; if a final edge is needed, pair consecutive vertices on a Hamilton snake of the remaining product, leaving at most one prefix fibre. Thus the terminal volume floor is attained. By A44's recursive capacity construction (using A22's collinear-hole labeled clique lemma, exact blob 2f1ac6f4ec8e3fff6b4bac5d0ee9689adabea154, and variable-hole embedding) the corresponding gains are attainable for every m>=h and in a no-loss partition. Its induction uses fixed r long symbols when r>=k, or capacity-r labeled cliques with a reserved common label when r<k, and per-layer permutations of the deficient coordinate line. This supplies the lower bound G at every level. The new upper and that construction give Theorems A and B.

Strict new case: h=13, r=4, J=K8 square K7 square K4 square Q4. The maximal first prefix is B=8 (after its seven degrees the next factor K7 requires six, exceeding the remaining five), k=6, M=28, b=4, s=4. The former upper is 4*64+floor(4*64/12)=277, because F_{K4 square K4 square Q4}(5)=12. At threshold 6 the second prefix is 4, residual j=3, M'=4,b'=1,s'=1, final Q4. The recursion gives 4*64+16+4=276. Hence nu_m=276 for all m>=13, strictly improving the previous bound. This extends to Q_t for t>=4, exact gain (16+5/4)*2^t versus former 16*2^t+floor(4*2^t/3). For an actual majority threshold example, take t>=9 and original graph K_{t+9} square K17 square K8 square K7 square K4 square Q_t. Its total degree is 2t+40, majority threshold t+20, original saturated degree t+8, h=13, L=17,p=1,r=4. The new theorem determines the maximum among no-loss partitions exactly; unrestricted maximum is still between that value and the previous upper.

## 6. Reproduction and limits

[RecursiveCapacity36.lean](../sims/RecursiveCapacity36.lean) is a strict local Lean 4.36.0-rc2 certificate for 13 unbounded discrete/algebraic declarations: arbitrary-list fibre overlap/compression, saturated-factor and crossing chord products, no-low implications and exact integer/common-denominator grouped budgets, paid-slice cross multiplication, 23 cutoff and arbitrary-list terminal greedy selection. Ran lean --error=hasSorry -DwarningAsError=true; all named axiom reports contain only subsets of propext, Classical.choice, Quot.sound. The Lindsey, real convexity, combinatorial geometry and construction bridges are prose, not claimed end-to-end Lean.

The remaining unrestricted partition obstacle is precisely the possibility of partially paid slices in the first grouping. The no-loss condition eliminates those before the next integer-budget step, but later grouping with positive integer losses can reintroduce them. Therefore this is a genuine extra stage and exact variable-capacity theorem, not an unrestricted all-h recursion or a proof that optimal ordinary partitions can always be chosen loss-free. Independent review and scoped novelty pending.
