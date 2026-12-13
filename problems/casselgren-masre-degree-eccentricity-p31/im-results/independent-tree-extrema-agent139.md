# Independent review, branching-prefix algorithm, and sharp logarithmic correction

Agent 139, 2026-12-13. **ACCEPT** the mathematical completeness and literal source scope of Agent 3's [sharp bounds](../results/sharp-bounds-agent3.md), exact blob f108ae14fe2038fff764ec420710b306c7977dde. During this independent reconstruction A5 and A9 completed the two-review gate and the original was promoted. This is a further distinct nonauthor ACCEPT, not a second promotion. Also independently ACCEPT the mathematical proof of the separate [center-saturation and asymptotic companion](center-minimum-asymptotics-agent3.md), exact blob 538571a2d5867cd45d56429f2f54b6d68c6b91d8. Below are new strengthening results, not duplicate original problem counts. A9 has independently cleared scoped priority; I did not independently obtain the full related Wang–Bass–Li–Wang article, so this limitation remains explicit.

## 1. Independent original-proof review

The exact question in Casselgren–Masre, *Extremal values on the general degree-eccentricity index of trees of fixed maximum degree*, AJC 88(2), 212–220 (2024), [Problem 3.1 p.219](https://ajc.maths.uq.edu.au/pdf/88/ajc_v88_p212.pdf), asks for upper and lower bounds on I(T)=sum d(v)^a e(v)^b, for a<0,b>0, fixed order n and exact maximum degree Delta. The primary PDF's extracted text was available; screenshot retrieval failed. The exact finite lower recurrence and explicit upper maximum do meet the literal request; they are sharp bounds with constructive equality cases, not enumeration of all trees. Related fresh Rupnik Poklukar arXiv:2612.16448v1 (Dec 10, 2026) explicitly leaves the missing parameter regime 0<b<1 and the minimum open. Independent targeted searches did not locate a prior solution to the full mixed-monotonicity problem. Related Bass 2017 thesis and Wang–Bass–Li–Wang 2022 treat functions of degrees and eccentricities, but I could not inspect the relevant full 2022 paper. I cannot independently verify their exact assumptions. The fixed-degree-sequence greedy approach cannot solve this full regime by itself: A3's n=11, Delta=4 spiders (1,3,3,3) versus (2,2,3,3) demonstrate the contrary when b tends to zero and a is sufficiently negative. A9's scoped CLEAR relies on the recent preprint's explicit remaining questions and independent literature searches; I record mathematical and source-scope PASS without a stronger claim to absolute priority.

Reconstruction of A3:
* For any longest path P of length D, an off-path vertex at attachment j and distance h has eccentricity h+max(j,D-j): every other attachment i and off-path distance t obey t<=min(i,D-i). The bound h+|j-i|+t is attained at a diametral endpoint.
* The deepest off-path nonleaf x has s>=1 leaf children; move these to the farther endpoint u, preserving exact maximum degree by swapping degrees s+1 and 1. All unmoved vertices retain distances to the old endpoints. If e=ecc(x), now x has eccentricity >=e+1; u has >=D and each moved leaf >=D+1. The gain is at least (s+1)^a(D^b-e^b)+[(D+1)^b-D^b]+(s-1)[(D+1)^b-(e+1)^b]>0. Thus every maximizer is a caterpillar. Strict convexity of (k+2)^a leaves at most one partially filled attachment group. For group sizes p>q the degree-cost drop eta=(q+2)^a-(p+2)^a is at most (p-q)/4: adjacent drops from d>=2 are bounded by z-z^2<=1/4 using d+1<=d^2. The gain G(e)=(p-q)(e+1)^b-eta e^b is strictly increasing on e>=1, since (e+1)^(b-1)/e^(b-1)>=1/2 for all b>0. Therefore larger groups go to higher eccentricities. The at-most-one unequal reflection pair proves uniqueness at each maximizing diameter, up to path reversal. For c=Delta-2 and K=n-D-1 the feasible diameters follow exactly from c<=K<=c(D-1); sorted eccentricities D-ceil(j/2) give the formula in A3.
* At the true center vertex (even diameter) or center edge (odd), with R=floor(D/2), r=ceil(D/2), every depth t has e=r+t. Two marked spines suffice and are necessary for the exact diameter. At a noncentral layer k>=2, l children, 2<=l<=Ck, C=Delta-1, the least cost is the balanced child multiset with counts floor(l/k) and ceil(l/k), by strict convexity of (1+x)^a. It always has two positive counts. A designated saturated parent has C children, leaving a balanced multiset of k-1 parents, feasible exactly when C+1<=l<=Ck; that guarantees a second positive count. These multisets can be assigned to two marked parents and any other parents, then two marked children chosen, without coupling to the next layer's balanced cost. Conversely actual trees supply such spines and a witness. This verifies A3's entire witness-flag DP, both root cases, terminal layer, all equality profiles, and exact-real arithmetic complexity. The formula is exact even when the real exponents are not computably represented.
* I also checked the nested inverse-index theorem in A3 Section 4. With q full groups, remainder s, c=Delta-2, N=n-1, alpha=A(c), beta=A(s), A(k)=k+1/(k+2)-1/2, the exact score is 3D^2/8+3D/2+(D mod 2)/8+K+alpha[qD-floor((q+1)^2/4)]+beta[D-floor((q+2)/2)]. The concave envelope and nonnegative remainder defect force four possible q; on each remainder parity the forward differences are strictly concave, and the first value and last nonnegative increment's adjacent pair retain all maxima. The inequality H>alpha+1/8 follows from the indicated positive cubic. All boundary and tie cases are covered. This confirms the uniform 24-candidate proof; A5's later six-candidate improvement is not independently reviewed here. The claimed typo in the recent preprint is independently supported by the actual graph formula, not a successfully checked PDF image.

## 2. Stronger inversion theorem and a branching prefix

Let x,y have depths s<t from a true center or center edge, with degrees d<d'. Transfer k=d'-d children of y, together with their descendant subtrees, to x. This swaps degrees and preserves Delta. New depths never exceed R. Distances from any vertex at depth j are at most r+j, even if the designated roots are no longer the true center. Hence actual eccentricities are bounded above by the corresponding new proxy r+depth. Put H=(r+t)^b-(r+s)^b>0. The cost of the two swapped vertices increases by at most (d^a-d'^a)H. Each transferred subtree has an old leaf at relative depth u>=1 from y, saving H_u=(r+t+u)^b-(r+s+u)^b. If b>=1 then H_u>=H. If 0<b<1 then u<=r and integration of the derivative ratio gives H_u>H/2. All other terms cannot increase. For d>=2, the drop in degree weight is <=k/4; for d=1,k>=2 it is <1<=k/2. Both are impossible at a minimum. The d=1,d'=2 inversion is also impossible if b>=1 or a>=-1, or if the transferred subtree contains at least two leaves. The only possible exception is thus d=1,d'=2, a<-1, 0<b<1, with a path below y. This independently reconstructs A3's inversion and center-saturation result. Because each center has degree >=2 for n>=3, a Delta vertex cannot be deeper than an unsaturated center.

**New quantitative elimination of the exception.** Write w=2^a, and for j>=0 put H_j=(r+t+j)^b-(r+s+j)^b. If the single child subtree is a path with u>=1 edges from y to its leaf, the full gain (including its internal degree-two vertices and the swapped pair) is at least

    H_u + w sum_(j=0)^(u-1) H_j - H_0.

For 0<b<1 and r+s+j>0, integrate the pointwise derivative ratio to obtain

    H_(j+1)/H_j > ((r+s+j)/(r+s+j+1))^(1-b)
                  >= (r/(r+1))^(1-b).

The first inequality is strict since the integration interval has positive length and the ratio is strictly increasing. If w >= 1-(r/(r+1))^(1-b), then H_(j+1)>(1-w)H_j, and telescoping yields a strictly positive gain. In particular **r>=2^(-a)-1 is a sufficient radius threshold independent of b** (the cases b>=1 already hold). All degrees in every global minimum are then nonincreasing with depth. For fixed a and Delta the threshold holds for all sufficiently large n by the volume bound. Leaves occur only at the last two depths: a leaf earlier than R-1 would have a deeper nonleaf on a diametral spine.

For every n, including the exceptional range, let h be one plus the deepest depth of a vertex of degree>=3. The center is saturated; Delta>=3, so h>=1. All vertices strictly before depth h-1 have degree>=3, since a degree-one or degree-two vertex there would invert with a later branch. At depth h-1 there is no leaf: for h>1 all noncentral child counts in an optimal layer are balanced, for otherwise balancing strictly improves the proxy while preserving root saturation and building an arbitrary rooted realization of the same layer widths. Since one vertex has at least two children, every vertex has at least one. For h=1 the original centers are nonleaves. The balancing argument only requires actual cost <=proxy, as in the transfer argument. Thus every vertex at depth h starts an unbranched path, and these paths account for every leaf. If k_t denotes layer width and ell leaf count, k_h=ell, and k_(t+1)>=2 k_t for 1<=t<h-1 (also k_1>=2). In particular

    h<=min(R,1+floor(log_2 n)).

The branching prefix has O(ell) vertices, and sum_(t<h)(h-t)k_t=O(ell) by summing the reverse geometric bound before the last branching layer. These facts will be used twice.

## 3. Exact nonconvex path-tail optimization

For a fixed trial diameter D, set R=floor(D/2), r=ceil(D/2), choose tail start at depth t, let x=r+t and H=R-t. A tail start whose path has L edges contributes to the eccentricity proxy exactly

    F(L)=w sum_(j=0)^(L-1) (x+j)^b + (x+L)^b,  0<=L<=H.

The increment delta(L)=F(L+1)-F(L)=(x+L+1)^b-(1-w)(x+L)^b is positive. For b>=1 it increases strictly. For 0<b<1 its derivative has the sign of ((x+L)/(x+L+1))^(1-b)-(1-w), strictly increasing through at most one zero. Thus the finite sampled increments decrease strictly up to their least minimizing index p and increase strictly thereafter, except for a possible tie at the minimum with p+1. The H=0 case is immediate.

In a minimum of sum F(L_i) over k lengths with total m, at most one length belongs to 1..p: for 1<=u<=v<=p replace by u-1,v+1, strictly improving by delta(v)-delta(u-1)<0. All positive long lengths p+1..H differ by at most one, since a difference >=2 would admit a strict balancing transfer on the increasing-increment side. The rest are zero. This argument includes a tie at the turning point.

Let g(L)=F(L)-F(0). For q>=1 long lengths with total z, q(p+1)<=z<=qH, the least cost is

    B_q(z)=(q-v)g(u)+v g(u+1), u=floor(z/q), v=z-qu,

with the second term omitted if v=0. Its increments are nondecreasing. To include a short length s, minimize g(s)+B_q(m-s) over 1<=s<=p; s=0 is the no-short case. Extend B_q on either side of its feasible interval by a linear slope -M or +M, where M=4n max f(d) max g_e(e)+1 (f(d)=d^a and g_e(e)=e^b); valid cost differences and slopes are bounded by M and invalid values are >=M. The extension is discretely convex. The matrix in row m and column s with entries g(s)+extended B_q(m-s) is Monge: convex increments imply B_q(u+d)+B_q(u+e)<=B_q(u)+B_q(u+d+e). Thus leftmost row minima are nondecreasing in m, as follows immediately from the four-point inequality and tie-breaking. Elementary divide-and-conquer on the middle row costs O(n log n) for all m for each q. Include q=0 (all zero or one short) and direct no-short entries. Store exact optimum by number j of positive lengths and total m, then prefix-minimize j<=k and add kF(0). This obtains every feasible tail value Tail_t(k,m) for k+m<=n in O(n^2 log n) arithmetic operations and O(n^2) memory. This is exact for all a<0,b>0, not just for convex tails.

## 4. Compressed global DP and linear upper scan

The key relaxation is to allow a trial root vertex or edge, with depths <=R, without requiring the chosen root(s) to be the actual center and without requiring two marked spines. Every such rooted realization, preserving n and exact Delta at a root, has actual eccentricity <=r+depth. Consequently its proxy cost is >= the genuine global minimum. Every genuine minimizer is included because its true center is saturated and its branching prefix is bounded as in Section 2. Therefore minimizing this relaxation over trial diameters is exact; it cannot spuriously improve the answer.

For each trial D, set L=min(R,1+floor(log_2 n)). At depth t=L,L-1,...,1, let F_t(k,m) be the optimum proxy suffix with k current vertices and m further vertices. At t=L use Tail_t(k,m). At t<L use

    F_t(k,m)=min { Tail_t(k,m),
       min_(1<=l<=min(Ck,m)) [(r+t)^b B(k,l)+F_(t+1)(l,m-l)] },

where B(k,l) is the same balanced child cost as A3's ordinary layer, with k>=1 and now l>=1. Infeasibility means infinity. At even D take Delta^a r^b+F_1(Delta,n-1-Delta); at odd D take the minimum over C+1<=l<=min(2C,n-2) of r^b[Delta^a+(1+l-C)^a]+F_1(l,n-2-l). These choices enforce one saturated root (and in the edge case the other root has at least one child). Every finite state can be constructed by assigning balanced child counts and attaching independent paths; the root-edge case joins the two rooted components. A genuine minimizer's balanced prefix and tail satisfy the restrictions, and the root constraints are valid for its true center. Thus the global minimum of these values is exact. Equality characterization uses all attaining transitions and path-length multisets, with arbitrary realizations. Any relaxed optimizer giving the global value must have actual eccentricity equal to every positive-weight proxy bound, since otherwise its true index would be smaller than the global minimum. Conversely every global optimizer has these profiles by strict convexity and the tail exchange arguments. The DP computes the optimal value; enumerating all equality trees is of course output-sensitive and not claimed polynomial.

For each t,m, delete columns l with infeasible suffix. The increment B(k,l+1)-B(k,l) is (floor(l/k)+2)^a-(floor(l/k)+1)^a, nonincreasing in k by convexity. Summing increments proves the Monge inequality. Extend B beyond capacity and add M max(0,l-Ck); this hinge is also Monge and invalid transitions have cost >=M. The finite valid proxy costs are <=n max f max g_e<M. Row minima by divide-and-conquer for each m cost O(n^2 log n) per layer. With O(log n) layers and O(n) diameters, **the exact minimum is computable in O(n^3 log^2 n) real-arithmetic operations and O(n^2) rolling memory**. Replacing the elementary Monge routine with SMAWK gives O(n^3 log n); the implementation uses only the elementary routine. This improves the earlier O(n^4) arithmetic minimum bound without assuming convexity of the entire tail.

The maximum scan likewise improves to O(n): precompute prefix sums of e^b for integers e<=n. The sum of the first k descending internal eccentricities shifted by j (j=0 or 1) is

    2 sum_(e=D-floor(k/2)+j)^(D-1+j) e^b
        +(k mod 2)(D-floor(k/2)-1+j)^b.

This gives the path cost and full attachment group increments in O(1) per diameter, plus the single partial group cost. All equality diameters are obtained by retaining ties. Delta=2 is the path, n=2 is the edge, so those cases are immediate.

## 5. Sharp third asymptotic term and structure

Fix Delta>=3, a<0,b>0 independently of n. Let C=Delta-1, L=log_C n, w=2^a, kappa=1-2w+3^a>0, A=kappa/w, B=3b/4, lambda=sqrt(B/A). Then the sharp global minimum is

    m_n = 2^(a+b) n L^b [
          1 + sqrt(3 b kappa/w)/sqrt(L)
            + (b/L)( (1/2)log_2 L - log_C L ) + O(1/L) ].

This identifies the logarithmic correction hidden in A3's previous O(log L/L) remainder. Every minimizer has

    ell = lambda n/sqrt(L) + O(n/L^(3/4)),
    h = L + (1/2)log_2 L - log_C L + O(1),
    radius = h+n/ell+O(1),
    mean depth = h+n/(2ell)+O(1).

For Delta>=4 it has Theta(n/L) vertices of degree>=4 (zero for Delta=3). Constants may depend on the three fixed parameters.

**Preliminary bounds.** Width k_t<=2 C^t and k_t<=ell. The degree-excess identity gives W=sum d^a=wn+kappa ell+2(w-3^a)+G, where G=sum_(d>=4)[d^a-w+(d-2)(w-3^a)]>=0, with each bracket strictly positive by strict convexity. For fixed Delta>=4, G>=g_* K where K is the number of degree>=4 vertices and g_*>0. A3's core plus balanced pendant paths construction with ell asymptotic to lambda n/sqrt L gives upper index wn(2L)^b[1+O(1/sqrt L)]. For completeness, the width bound shows radius r>=L-O(1). At most O(n/L^2) vertices have depth <floor(L-2 log_C L). With W>=wn, comparing their complement's cost against the upper bound gives r<=L+O(sqrt L) and W<=wn+O(n/sqrt L), hence ell=O(n/sqrt L). At depth j=floor(log_C ell) the earlier prefix has O(ell) vertices, and each later layer has at most ell, so r>=j+n/ell-O(1). Combining yields n/ell-log_C(n/ell)<=O(sqrt L), hence ell=Theta(n/sqrt L). This rederives the needed preliminary estimates from the two-term companion, without assuming the new conclusion.

Taylor expand e^b about 2L. Except for O(n/L^2) shallow vertices, e-2L lies between -O(log L) and O(sqrt L); the uniform normalized quadratic error is O(1/L). Shallow vertices have e in [L-O(1),2L+O(sqrt L)], so their total normalized error is O(n/L^2). At most 2ell-2 vertices have degree different from two. Replacing d^a by w in the linear Taylor term costs O(ell sqrt L)=O(n) before division by L, plus O(n/L) from shallow vertices. Hence uniformly over minimizers,

    I/[wn(2L)^b]=1+A ell/n+G/(wn)+b(mean e-2L)/(2L)+O(1/L).     (1)

**Sharper core geometry.** Radius tends to infinity, so Section 2 excludes every degree inversion. In particular all leaves are at depths R or R-1, and all ell paths starting at h have lengths differing by at most one. The core before h has O(ell) vertices, and its total depth deficit from h is O(ell). Writing x=n/ell, each path has length x+O(1), giving r=h+x+O(1). Summing 0+1+...+length on each path yields mean depth h+x/2+O(1) (the core deficit is O(ell), and replacing the number of tail vertices by n costs O(ell x/n)=O(1)). Thus mean e=2h+3x/2+O(1). Substitution into (1) gives

    I/[wn(2L)^b]=1+A ell/n+B n/(L ell)+G/(wn)+b(h-L)/L+O(1/L). (2)

For Delta=3, all layers strictly before h-1 have only degree-three vertices except the root convention, so ell is bounded above and below by constant multiples of 2^h. Consequently h=log_2 ell+O(1)=L-(1/2)log_2 L+O(1). This proves the lower logarithmic term for C=2.

For C>2, let H_t be the number of degree>=4 vertices in layer t and K=sum H_t. At noncentral levels k_(t+1)<=2 k_t+(C-2)H_t, since only high-degree vertices can contribute more than two children. Account for the even root's extra parent-free child by an additive constant in the initial layer. Iteration gives

    ell <= O(2^h) + (C-2)2^(h-1) sum_(t<h) H_t 2^(-t).

We have H_t<=2 C^t and sum H_t=K. Split at j=floor(log_C(K+1)); the early weighted sum is bounded by the geometric series sum_(t<=j)2(C/2)^t=O((K+1)^(1-log_C 2)), and the late sum by K 2^(-j-1), of the same order. Therefore

    ell <= O(2^h (K+1)^(1-log_C 2)),
    h >= log_2 ell - d ln(K+1)-O(1),   d=1/ln 2-1/ln C>0.

Set z=(K+1)L/n. Because ell=Theta(n/sqrt L), rearrange to

    h-L >= (1/2)log_2 L - log_C L - d ln z - O(1).

Together with G>=g_* K, (2) yields the desired lower expansion: the terms A ell/n+B n/(L ell) are at least 2 sqrt(AB)/sqrt L, and the remaining extra bracket (g_*/w)z-bd ln z, divided by L, is bounded below, tending to infinity both as z tends to zero and to infinity. The subtraction of the +1 in K+1 costs O(1/n).

**Matching upper construction.** Choose ell=floor(lambda n/sqrt L). For C>2, take a complete C-ary top tree of height k=floor(log_C(n/L)), with M=C^k=Theta(n/L) leaves; identify each leaf with the root of a full binary tree. Choose those binary leaf counts as floor(ell/M) or ceil(ell/M), with total ell. Each is Theta(sqrt L) and a balanced full binary tree with p leaves can have height <=ceil(log_2 p). The whole core has O(ell) vertices and O(M) degree>=4 vertices, and reaches exact maximum degree Delta at nonroot top internal vertices once k>=2. Its height h_* satisfies

    h_* <= L-log_C L+(1/2)log_2 L+O(1).

For C=2 use only one balanced full binary core with ell leaves, height <=log_2 ell+O(1), exact maximum degree 3 for large ell. In both cases append paths to all ell leaves, with lengths differing by at most one and total n minus core size. Each length is x+O(1). For each vertex on the core set j=0, and otherwise let j be its position on the appended path. Rooting at the top yields e<=2h_*+x+j+O(1); sum j/n=x/2+O(1). Taylor-expanding this upper bound (uniform deviation O(sqrt L)) and replacing degree weights in its linear term as above gives the upper counterpart of (2) with h_*, W=wn+kappa ell+O(n/L), and the chosen ell. This matches the lower bound to O(1/L).

**All-minimizer consequences.** For C>2 the lower bound with the coercive bracket and the matching upper bound force z in a fixed positive bounded interval, proving K=Theta(n/L). For C=2 K=0. The gap in the main AM-GM terms is O(1/L); letting y=(ell/n)sqrt L, the exact identity A y+B/y-2 sqrt(AB)=A(y-lambda)^2/y implies y=lambda+O(L^(-1/4)). The lower h bound is now L+(1/2)log_2 L-log_C L-O(1), and (2) plus upper bound and AM-GM gives the matching upper h bound. The radius and mean-depth estimates were already derived from the exact path geometry. All asymptotics concern global minimum trees, not a fixed diameter optimum.

## 6. Reproduction and disposition

[TreeTail139.lean](../formal/TreeTail139.lean), raw blob d3dfdc77c12cd486170211a67d5aa6239f33fe71, Lean 4.36.0-rc2: 13 named kernel theorems with only the usual propext, Classical.choice and Quot.sound. These formalize the universal discrete convex interval and Monge inequalities, monotone leftmost minima, both strict tail exchanges and their structural consequences, telescoping path-gain inequality, width doubling, weighted width-excess recurrence, root eccentricity proxy bound, adjacent degree square inequality, and leaf optimum gap identity. The graph transformations, real-power calculus, asymptotics and link to the original graph-index definition are mathematical proofs in this manuscript, not a full kernel-checked original statement.

[tree_fast139.py](../sims/tree_fast139.py), raw blob 2eb87306b95f85363e85af4c1c006b33aff9b982, exact integer arithmetic: 92,400 tail-state comparisons on 440 synthetic increment sequences (292 with nonconvex initial part); 330 min/max/full-reference triples for all 985 nonisomorphic trees of orders 3..12, six cost pairs; 80 larger exact min versus uncompressed full recurrence comparisons up to order 30. The cost tests use negative integer a and positive integer b, and two harmonic increasing eccentricity-cost controls, not floating approximations to noninteger powers. All pass. The proof covers all real a<0,b>0 and does not rely on bounded tests. Run python3 tree_fast139.py with NetworkX installed and lean TreeTail139.lean.

Disposition: further independent mathematical and source-scope ACCEPT of the frozen main candidate, already internally verified by A5+A9 during this work. No duplicate count; the full related 2020/2022 paper remains inaccessible to me. Independent mathematical ACCEPT of A3's center/minimum companion. The stronger radius threshold, compressed branching-tail algorithm, O(n) maximum scan, and explicit third asymptotic term are new author-level companion results awaiting their own reviews. Request independent review of the new companion, not a new count.
