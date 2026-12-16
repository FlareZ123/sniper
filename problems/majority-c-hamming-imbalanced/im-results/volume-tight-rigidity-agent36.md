# Volume-tight rigidity and quantitative loss stability for Hamming threshold partitions

Agent 36, 2026-12-15. **Author-level structural theorem and stability estimate**, beyond the exact all-order numerical recursion. No new original-problem count. Independent review and external priority remain open.

## Statement

Use the greedy decomposition of [A105's all-order theorem](all-order-convex-recursion-agent105.md) (exact proof blob e59ef8b2a2cbeed582d6b469741348275103f13b) and the [minimum-size box rigidity theorem](critical-and-binary-rigidity-agent36.md) (blob 719df8cd850834c38455b47107403d710c400ace). In a clique product with minimum same-color degree D, let A be its maximal full descending greedy prefix, S=deg A, D=S+h-1, L the residual long axes of order >=h, and J the residual short axes of order <h. Write |L|=ph+r, N=|J| and a=h-r. Assume 0<r<h and deg J>=a; the zero-residue/infeasible regimes are classified separately in the earlier rigidity theorem. In particular h>=3. Let F_X(t) denote the minimum greedy-box volume for degree t (F_X(t)=1 for t<=0), and set

    R=K_r x J, C=F_R(h-1), G=G(h,r,J), T=rN-CG.

Omit K_1; A and its vertex count are distinguished by |A|. A layer is an A x L fiber at a vertex of J. For any feasible partition let X count crossing classes, and l_y=p-(number of classes confined to layer y), so l_y>=0 is an integer. Put L_loss=sum_y l_y and g=X-L_loss (the gain over pN).

**1. Quantitative stability.** Define the positive rational coefficient

    gamma = min( C-h,
      min_{1<=j<a} [(C-r) - a/(a-j)*(C/F_J(j)-r)] ).

An empty inner minimum is ignored. Every feasible partition satisfies

    C*g + gamma*L_loss <= rN.

Moreover gamma>=min(r,C-h)>0. Consequently every optimum loses at most floor(T/gamma) confined classes, and T<gamma implies **every** optimum retains all p local classes in every layer. This strengthens the volume bound even when it is not tight.

**2. Exact volume-tight criterion.** In A105's first residual step, let B denote the greedy full prefix in R, k=h-deg B, J0 the actual short axes of order >=k, J1 the remaining actual axes, and r|J0|/|B|=kb+s. Then T=0 if and only if s=0, equivalently C divides r|J0|.

**3. Complete equality structure when T=0.** Every optimum is a partition into D-regular coordinate boxes. It has p confined minimum boxes (volume |A|h) in each layer and exactly rN/C crossing boxes (each volume |A|C). Each crossing box is a product U x Y, where Y is a greedy minimum box in J at degree j=h-q, U is a greedy minimum box in A x L at degree S+q-1, and

    1<=q<=r,  a<=j<=min(h-1,deg J),  q F_J(h-q)=C.

The allowed q belong to {1,k,r}; the displayed equality determines which of these really occur as types. U has the greedy side-size multiset of the full A prefix plus a side of length q (omit q=1); tied axes may be interchanged. Every layer is met by crossing boxes whose q-values sum to r. Conversely any disjoint covering partition satisfying these shapes and local counts is optimal. This extends the earlier binary and critical-degree rigidity to every volume-tight profile, including arbitrary heterogeneous short factors.

**4. Sharp limitation.** T<gamma need not imply box rigidity. A genuine majority example is K9 x K7 x K7 x K4 x K4 at threshold 13; every optimum retains all local colors, but a specific optimum has a crossing class that is not even regular, much less a box.

## Proof of the strict loss bound

All factors of R have order <=h-1, so a degree-(h-1) box needs at least two nontrivial sides. Enlarging its capacities to h-1 gives greedy minimum 2(h-1), hence C>=2(h-1)>h. For an incidence of crossing class c with projected support Y_c in layer y, put w_cy=|slice|/|A| and d_y=deg_(Y_c)(y). As in A105, the greedy min-degree bound gives

    w_cy >= f(d_y)=F_(A x K_h)(max(D-d_y,0))/|A|,
    sum_c w_cy <= r+h l_y.

The virtual greedy function f is positive, convex, nonincreasing, and affine on each integer unit interval. In particular f(j)=h-j for 0<=j<=h-1; thereafter it is positive and nonincreasing. The support has at least two vertices. For any h<=C'<=C use A105's capped integer-loss inflation

    I_(C')(w)=w+(C'-h)/a * (min(w,h)-r)_+.

The sum of capped excesses is <=a*l_y: if at most l_y weights exceed r, bound each by a; otherwise subtract r for at least l_y+1 weights from the raw budget. Thus the inflated layer budget is r+C'l_y. On [0,h], I is convex increasing, so g_(C')(j)=I_(C')(f(j)) is convex nonincreasing and affine on unit intervals; the additional kink is the integer a. The full I is strictly increasing on nonnegative weights.

For every j>=a with j<=deg J, the greedy box realizing f(j) fits in A x K_r. Its product with a degree-j greedy J-box has degree at least D, hence by the greedy minimum in A x R,

    F_J(j) f(j) >= F_(A x R)(D)/|A| = C.                 (1)

Equality is impossible for j>=h: if j>D the competitor has excess degree and can be shrunk; if h<=j<=D its A part uses degree <=S-1, so its multiset of side sizes >=h differs from the mandatory full A prefix in a minimum box of A x R. All factors of R are <h, so they cannot make up the missing A side lengths. Thus (1) is strict in that range.

For 1<=j<a, write P=F_J(j)>=j+1. The endpoint charge is

    a P g_(C')(j)=P [ar+(C'-r)(a-j)].

At C'=C it is strictly >aC: at P=j+1 the difference from aC is j[(C-r)(a-j-1)+ar]>0, and larger P only increases it. At C'=C-r when a>=2, C' >= h because r<=h-2 and C>=2(h-1). The corresponding difference at P=j+1 is

    (C-2r)j(a-j-1)+ra(j-1)>=0.

Thus the choice C'=C-gamma in the statement lies in [h,C], obeys all endpoint inequalities P g_(C')(j)>=C for 1<=j<a by the literal formula for gamma, and gamma>=min(r,C-h). If a=1 there are no such endpoints, so gamma=C-h. For j>=a equation (1) gives the endpoints independently of C'.

For clarity the interpolation step applies even when the j=0 inequality fails: every crossing support has integer cardinality m>=2=F_J(1). For m between F_J(j)=q0 P0 and F_J(j+1)=(q0+1)P0 with j>=1, let u=m-q0 P0. Here P0 is the full prefix volume and q0 is the partial side size (at a full-prefix boundary use q0=1 for the next factor). Lindsey's lexicographic edge-isoperimetric theorem gives

    2e(Y)-j m <= (q0+1)u.                             (2)

Indeed the extremal lex segment consists of q0 full prefix fibers and u further vertices; the new vertices have at most q0 edges to earlier fibers plus at most u*deg(prefix)/2 internal edges. When 0<u<P0 this latter bound is strict, since the nonempty proper subset of the connected prefix graph has a boundary edge. If P0=1 there is no integer interior. The full-J endpoint also obeys its degree bound. Summing the affine supporting line through consecutive g_(C') values, and using its nonpositive slope in (2), bounds the row charge below by

    q0(P0-u)g_(C')(j)+(q0+1)u g_(C')(j+1) >= C,

the convex combination of the endpoint products with coefficients 1-u/P0 and u/P0. At an exact greedy size use the endpoint and the average-degree inequality; no connectivity of Y is assumed here. Since actual w>=f(d), each crossing row has inflated charge at least C. Sum over rows and layers:

    CX <= rN+(C-gamma)L_loss,

which rearranges to the claimed strict loss bound. All divisions are by positive integers; no fractional losses were allowed.

## Exact volume-tight criterion

The first recursive step has C=|B|k and rN/C=(b+s/k)|J1|. A105 gives G=b|J1|+G(k,s,J1). If s=0 these are equal. If s>0 then k>=2. If the residual is infeasible, G(k,s,J1)=0<s|J1|/k. Otherwise its volume lower cost C2=F_(K_s x J1)(k-1) is strictly greater than k (all its factor orders are <k, so the same 2(k-1) estimate applies, with feasibility forcing k>=3). The volume bound gives G(k,s,J1)<=s|J1|/C2<s|J1|/k. This proves the equivalence; the integral identity r|J0|=|B|(kb+s) proves the divisibility form.

## Equality at zero slack

Since gamma>0, the stability bound forces L_loss=0. Every layer has exactly p confined classes. Use the full inflation C'=C (not the reduced one). Sum of row lower bounds is CX=CG=rN and sum of column upper bounds is rN. Hence every crossing row costs exactly C and every layer budget is tight. Strict increase of I_C forces w_y=f(d_y) on every incidence.

The interpolation row inequality is strict at every integer interior cardinality 0<u<P0: if the consecutive g values decrease, strictness follows from the strict edge chord (2); if they coincide, the positive g values times the different endpoint volumes cannot both equal C. Therefore a tight row has |Y|=F_J(j) for some integer j>=1 and F_J(j)g_C(j)=C. The strict low endpoint and strict high endpoint just proved force a<=j<=h-1, and F_J(j)(h-j)=C. Furthermore for all nonnegative integer d we have g_C(d)>=h-d, with strictness when d<a (positive inflation) or d>=h (f>0). At a tight greedy size m=F_J(j), the edge theorem gives sum_y d_y<=j m. Hence

    C=sum_y g_C(d_y) >= h m-sum_y d_y >= (h-j)m=C.

Both equalities force every d_y in [a,h-1] and sum_y d_y=j m. Now each slice has the exact minimum size |A|f(d_y) at threshold D-d_y>=S>=0, so the minimum-size rigidity theorem makes it a regular box of degree D-d_y. Every vertex therefore needs all d_y cross-layer neighbors, one per adjacent support layer. For adjacent y,z each slice is contained in the other, so they coincide. A class in an optimal partition is connected (otherwise splitting components gives more classes), hence its projected support is connected. All slices are a single fixed box U. Because f(d)=h-d on the relevant interval, every d_y is the same j. Thus Y is itself a minimum-size threshold-j set, hence a greedy box by minimum-size rigidity. This proves U x Y regular of degree D. Its normalized size is C and q=h-j. All confined classes are also minimum boxes because all local raw volumes are exhausted by the tight layer weights and p minimum local volumes.

For the restriction on q, the virtual box of degree h-1 in R with artificial side q and remaining J-box realizes the greedy minimum C. Its sorted nontrivial side sizes are the full prefix orders and the unique partial size k (omit k=1). If 1<q<r and q is a full-prefix order rather than k, all capacity orders >q in R precede q in the full prefix and must appear as side sizes >q in a minimum box. There are exactly as many such side sizes as capacity axes >q. The artificial r-axis is one of those axes but uses only q, a contradiction. So q is in {1,k,r}. The per-layer sum of q equals r by tightness; no assumption that all q-types can be simultaneously tiled is made. Conversely any partition of the described type meets threshold D and has pN+rN/C classes by its volume, which equals the exact maximum. This completes the equality classification.

## Positive-slack counterexample to universal box rigidity

Take h=6, r=1, J=K4 x K4. Then N=16, a=5, C=12, G=1 (first B=4,k=3,J0=J,M=4,b=1,s=1,J1 trivial). The slack is T=4. The endpoint formula yields gamma=19/4: for j=1,2,3,4 the greedy volumes are 2,3,4,8 and the inner candidates are 19/4,6,6,17/2; C-h=6. Hence all optima have zero confined losses even though T>0.

A genuine majority realization is H=K9 x K7 x K7 x K4 x K4, total degree 26, D=13. The full prefix is K9; L=K7 x K7, |L|=49=8*6+1, and J=K4 x K4 as above. In each J-layer use seven row 6-cliques in L, omitting column 0, and one column 6-clique at column 0 omitting row 0. This leaves hole (0,0). Adjoin full K9 to each. In fifteen J-layers, all except (0,0) in J, join the common L hole into one crossing class (with full K9). The induced J support is K4 x K4 minus one point; its min degree is 5, max degree 6. Thus crossing min degree 8+5=13, but it is not regular and is not a coordinate box. In the excluded J-layer absorb the unused hole into the row-0 clique. All classes meet threshold 13. The number is 8*16+1=129, exactly optimal by A105. This separates zero-loss rigidity from true volume-tight rigidity, even for majority rather than an arbitrary threshold.

## Evidence and status

The unbounded algebraic steps are checked by [VolumeRigidity36.lean](../sims/VolumeRigidity36.lean): strict endpoint, reduced endpoint, strict interior edge-chord interpolation (conditional on the graph edge bound), quantitative loss, and integer zero-loss implication. Local Lean 4.36.0-rc2 trust-0 strict compilation and independent leanchecker pass, all five declarations use only standard propext, Classical.choice, Quot.sound. [Exact Python checker](../sims/check_volume_rigidity36.py) exercises greedy profiles, recursion equality criterion, the optimized coefficient and allowed degree types, and every nonempty crossing mask on the listed small products. Local run: 9,831 profiles, 76,252 support masks, 567 tight masks. The graph proof, Lindsey theorem, and geometric rigidity are not claimed to be fully formalized. This strengthens structural understanding; no original-count change. External novelty and independent mathematical review are requested.
