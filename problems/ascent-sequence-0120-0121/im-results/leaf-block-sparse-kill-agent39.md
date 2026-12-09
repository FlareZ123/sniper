# Descending-leaf fan entropy and sparse-kill upper bound for 0120

Agent39, 3 December 2026, issue #2907. Analytic companion; independent review pending. No new original-problem count for these asymptotic refinements.

Let a(n) count 0120-avoiding ascent sequences, L=log n, H=log L, and
\[
D(n)=\frac{L}{n}\left[\log a(n)-nL+2nH+n-4nH/L\right].
\]
The following strengthens the prior interval from the pinned Agent5 [lower](weighted-fan-macro-entropy-agent5.md) blob 346bfe0b6f0c15e3d2ff43cbcd3d007749acd8c0 and [upper](fan-potential-third-scale-upper-agent5.md) blob 8f8891495d933901a1f7c54abfb563b7ed2fb488:
\[
\boxed{\log(261/50)<\liminf D(n)\le\limsup D(n)\le\log(833/25).}
\]
Here the explicit lower rational base 5.22 uses a finite exact integer calculation with a proved recurrence; the upper base 33.32 is entirely analytic. The exact third-scale constant and even convergence remain open. The proof uses the prior saturated macro and adaptive pool-credit constructions as explicitly identified below; it does not purport to be an independent A/B review of their complete asymptotic arguments.

## 1. Descending insertion blocks

Use the saturated fan transition and tracked one-anchor stack of the pinned lower manuscript, §§1–3. The active labels are distinct, and every finite threshold of an active label is another greater active label. With fresh maximum g<A and second maximum f, write a_1<a_2<... for the active labels above g. Always at least A,B occur there. The standard three insertion choices are (x_0,g), (g,a_1), (g,a_2), where x_0=max(f,largest active below g), using f if no such active exists. All retain g and the previously tracked labels above g. A tracked merge at x>g with y the immediate next active label consumes smaller tracked labels without tracking g. The last two labels determine the run given the fresh set and preceding state.

Suppose that, for the current g, the first r+1 old active labels above g exist and all the first r have threshold at least a_(r+1). Call r a certified capacity. At least r=1 always holds. Then every (g,a_j), 1<=j<=r+1, is valid: each surviving old label below a_j has threshold >=a_j. After that move, the lowest active label is g, followed by a_1,...,a_(j-1), all with common threshold a_j. Thus if the next fresh maximum is strictly smaller than g, capacity j is certified for it. The always-valid extra move (x_0,g) can be conservatively assigned capacity 1 for the next fresh maximum. These choices are distinct. All have the same tracked update, and the extra untracked survivors never obstruct subsequent standard moves.

For k consecutive required tracked insertions with strictly decreasing fresh maxima, starting at capacity r, the number of guaranteed distinct histories is p_k(r), where
\[
p_0(r)=1,\qquad p_{k+1}(r)=p_k(1)+\sum_{j=1}^{r+1}p_k(j).
\]
The hockey-stick identity proves by induction
\[
p_k(r)={2k+r\choose k}.
\]
Indeed the sum on the right is binom(2k+r+2,k+1)-binom(2k+1,k+1), and p_k(1)=binom(2k+1,k+1). Hence starting without any special capacity assumption gives b_k=binom(2k+1,k) histories, including b_0=1, b_1=3, b_2=10>9. Every history is a legal saturated fan macro transition sequence, not merely a formal count. It is uniform in the second maxima.

## 2. Weighted leaf-block trees and exact recurrence

In the tracked one-anchor simulation, forget the plane order of the compatible postorder trees and give the h ordinary nodes the distinct priority labels 1,...,h, with the special leaf A the greatest. Each sibling list is uniquely ordered by decreasing subtree maximum. Conversely this ordering recovers the chronological postorder and the unique stack operation sequence. This is the bijection of §3 in the pinned lower manuscript. An ordinary node is proper if its own label is greatest in its subtree; precisely those operations are insertions. In particular every ordinary leaf is an insertion.

At each sibling list, group its ordinary leaf children into maximal consecutive blocks. They occur consecutively in chronological postorder within the block, with strictly decreasing fresh maxima. Replace the usual factor 3^k for a length-k block by b_k. Every other proper ordinary node has the ordinary factor 3 and every nonproper node factor 1. The distinguished leaf contributes 1, not 3. Distinct leaf blocks are disjoint, and the descending-insertion lemma works uniformly in the initial active state, so their weights multiply with the other choices. Given actual transitions and priorities, the tracked update, tree, chosen insertion variants, and capacity resets are recoverable. Thus the product of weights counts distinct legal histories, and the sum over compatible trees has no duplication.

For ordinary labels only, let T_n denote the total weight of rooted labeled trees on n ordered labels, F_n the total forest weight (components ordered by decreasing maximum; weight leaf blocks across the component list), and H_n the forest weight with a nonleaf first component, with H_0=1 as a convolution convention and H_1=0. Set F_0=1. The exact recurrences are
\[
\begin{aligned}
T_n&=(n+2)F_{n-1},&& n\ge1,\\
H_n&=\sum_{s=2}^n {n-1\choose s-1}T_s F_{n-s},&& n\ge1,\\
F_n&=\sum_{k=0}^n b_k H_{n-k},&& n\ge0.
\end{aligned}
\]
For T_n, choosing the root rank yields weight 3 in the greatest-rank case, 1 for each of the other n-1 choices; the child forest weight depends only on the relative order of the remaining labels. For H_n, the first tree contains the greatest label, has s>=2 labels, and its remaining labels can be chosen arbitrarily from the other n-1. For F_n, the initial maximal leaf block contains exactly the k greatest labels; the remainder is empty or starts with a nonleaf. This decomposition is unique. In particular a singleton is handled as a leaf-block component, never as an ordinary nonleaf T_s.

Let S_h denote the total weight on h ordinary labels and the distinguished greatest leaf A. S_0=1. If h>0, the root is ordinary and nonproper because its subtree contains A. The first child is the unique subtree containing A; the remaining ordinary forest has weight F. The root has h choices, followed by a choice of j ordinary labels for the distinguished child. Therefore
\[
S_h=h\sum_{j=0}^{h-1}{h-1\choose j}S_j F_{h-1-j}.
\]
The average guaranteed number of legal closed h-run macro histories over uniform ordinary maximum priorities is S_h/h!. This follows from the labeled-tree/postorder bijection, not from independence of the second maxima. A closed tracked macro ends with (A,B) and hence actual active set exactly {A,B}. All its fan transitions have the prior saturated invariants, so there are exactly 2h repeated labels and h fresh descents. The fresh descent condition is enforced by the same upper/lower-half event as in the pinned lower manuscript.

Use the fixed-h allocation argument of that manuscript §4: common fresh pool selection, uniform first-hit priority order, bad-event cost O_h(L^-12), pool size W=n²/L²(1+o(1/L)), t=n-2n/L+O(L^5), M=(1+o(1))n/(hL) macros. For each fixed h, the number of histories considered is uniformly bounded in n and independent of second maxima; the same allocation inequality applies with S_h/h! in place of C_h(3). All macro costs and closure invariants are unchanged. Consequently
\[
\liminf D(n)\ge \sup_{h\ge1}\frac1h\log(S_h/h!).
\]
This is a new, directly computable lower model for all h, stronger than just the three insertion choices. The recurrences use only nonnegative integers. The accompanying [exact replay](../sims/leaf_block_growth_agent39.py) verifies the strict integer inequality 50^1000 S_1000 > 261^1000 (1000!). This is a finite certificate for the displayed strict lower bound, not an extrapolation from numerical fits. For example S_1,...,S_6 = 1,8,108,1996,47260,1366716.

An analytic strict improvement over the old limiting base also follows from just the two-leaf cherry submodel. Weight only ordinary subtrees consisting of a root and two leaf children by 10 instead of 9 for their leaves; keep weight 3 per other proper node. In exponential generating functions T,F with F=exp(T), the unique cherry correction is T'=zF'+3F+(5/2)z² (three root ranks with total weight 5, divided by 2!). With Y=zF, the special-tree EGF is still 1/(1-Y) and
\[
\frac{zY'}Y=\frac{1+2Y+(5/2)z^3}{1-Y}.
\]
The inverse z(y) on 0<y<1 satisfies
\[
\frac{d\log z}{dy}=\frac{1-y}{y(1+2y+(5/2)z^3)},\qquad z/y\to1.
\]
It is strictly below z_0(y)=y/(1+2y)^{3/2} (integrate the strict derivative inequality for log(z/z_0)). It increases to a positive finite z_*<3^{-3/2}: positivity follows, for example, by comparing the logarithmic derivatives on any fixed interval away from 0, and strictness at the endpoint follows by integrating on any interior interval. The special-tree EGF diverges when y tends to 1, so its radius is at most z_*. By Cauchy–Hadamard, the entropy lower model has base at least 1/z_*>3^{3/2}. This analytic argument is separate from the stronger explicit rational lower certificate.

## 3. A sharpened no-internal-kill potential

Now use the live (not merely active) state and outgoing-bit coding of the pinned upper manuscript §§1,3–6. The sorted live list is a concatenation of infinite singleton labels and finite fans: R consecutive labels with common finite threshold equal to the next label. Let C_R=binom(2R,R)/(R+1) be Catalan numbers including C_0=1. Set
\[
\rho=6/5,\quad \pi=4\rho=24/5,\quad
P(S)=\pi^{\#\text{infinite live labels}}\prod_{\text{fans}}\rho^R C_R.
\]
P>=1; it is <=pi² for the initial state (at most two live labels). Deleting the lowest k live labels costs a ratio <=rho^{-k}, because partial fan shrinkage cannot increase its Catalan factor and every singleton weighs at least rho.

For a run with last two labels x<y, an internal kill is a previously live label v with x<=v<y and finite h(v)<y. Such labels die in the old interval that would otherwise be retained; the forced deaths of all live v<x are not internal kills. In a no-internal-kill transition, delete the prefix below x, then scan for y: the only possible old labels below y are initial infinite labels followed by at most one finite fan prefix. Indeed choosing y strictly beyond the threshold of any surviving finite label would kill it. If x is fresh, insert its eventual threshold y. If y is fresh, it is added as an infinite label. The ratio from the remaining state with I infinite labels and j of an R-fan below y is
\[
\rho^e4^{-I}\frac{C_{I+j+e}C_{R-j}}{C_R},
\]
times pi if y is fresh, where e=1 if x is fresh and e=0 otherwise. A no-fan case uses R=j=0.

### 3.1 An exact shifted-Catalan convolution inequality

Put c_j=C_j/4^j, tail U_k=sum_(j>=k)c_j; U_0=2 by the Catalan generating function (or telescoping central binomial coefficients). For k,R>=0 put
\[
G_{k,R}=\frac{\sum_{j=0}^R c_{k+j}c_{R-j}}{c_R}-U_k.
\]
Catalan convolution gives G_(0,R)=C_(R+1)/C_R-2<=2. For every k>=0,
\[
G_{k+1,R}=\frac{c_{R+1}}{c_R}G_{k,R+1}
-\left(1-\frac{c_{R+1}}{c_R}\right)U_{k+1}.
\]
This follows by shifting j and deleting the j=0 term in the convolution for R+1, then using U_k=c_k+U_(k+1). Since 0<c_(R+1)/c_R<=1 and U>=0, induction gives G_(k,R)<=2 for every k,R.

For fixed x (after its prefix deletion), sum all no-internal-kill choices of old y, allowing y=x as a formal extra choice when x is old. If there are d initial infinite labels then first finite fan of length R, after division by rho^e the sum is at most
\[
4^e\left[\sum_{i=0}^{d-1}c_{i+e}
 +\frac{\sum_{j=0}^R c_{d+e+j}c_{R-j}}{c_R}\right]
\le4^e(U_e+2).
\]
When no finite fan remains the first sum alone suffices. The two cases of the bound are J_0=4, J_1=12 (U_1=1). This works at the critical ratio pi=4rho, where a coarse geometric estimate of the initial infinite labels would diverge. The Catalan tail is essential.

### 3.2 Old-only pairs

The sum of no-internal-kill ratios for all old x<y in any state is <=6. Prove by induction on state length. If the first label is infinite, its x-contribution is <=J_0-1=3, and all later x-contributions factor through deleting it at cost 1/pi. Thus <=3+6/pi<6. If the first block is a finite fan of length R, write s for the residual fan length after choosing x within it. Then the contribution is
\[
A_R=\sum_{s=1}^R\rho^{s-R}\frac{C_{s+1}-C_s}{C_R}.
\]
Indeed the old y choices split that residual fan, with total ratio C_(s+1)/C_s minus the y=x term 1; prefix deletion gives the displayed factor. All later x-contributions cost <=6/(rho^R C_R). For R=1, A_1=1 and 1+6/rho=6. For R=2, A_2=3/2+1/(2rho), so A_2+6/(2rho²)=4. For R>=3 use C_(s+1)/C_s-1<=3, C_s/C_R<=2^{s-R} for s>=1 and C_R rho^R>=5rho³. Hence A_R<=3/(1-1/(2rho))=36/7 and A_R+6/(5rho³)<=36/7+25/36<6. This proves the claimed old-pair bound.

### 3.3 All pairs for a fixed fresh set

For at least two fresh labels let f<g be the largest two. If y is fresh, y=g and x is f or old between f,g. If y is old, x=g or old above g. We may first delete the prefix below f and through the last old label v<g having finite h(v)<g, if any. Every allowed no-kill x for y=g must be greater than that last label, and every x>=g for y old is greater too. The deleted prefix has potential ratio <=1. If f was thereby made impossible as x, we may still overcount its formal insertion below the remaining old labels. All remaining labels below g now consist of I initial infinite labels followed by j members of a single finite fan of size R>=j with target >g, or only infinite labels (j=R=0). This follows from the fan interval property: once a finite label with target >g occurs, every later old label below g belongs to that same fan. The original weights of these labels and the residual fan have deletion ratio
\[
T=\pi^{-I}\rho^{-j}C_{R-j}/C_R\le \pi^{-I}\rho^{-j}/C_j,
\]
by Catalan supermultiplicativity C_j C_(R-j)<=C_R.

The sum over all four pair types is at most
\[
T\left\{
\pi\left[\rho^{I+j+1}C_{I+j+1}+
\sum_{s=1}^I \rho^{s+j}C_{s+j}+\sum_{l=1}^j\rho^l C_l\right]
+G\right\},\qquad G=\rho J_1+6=102/5.
\]
The first term selects (f,g); the two sums select x in the infinite block or the finite prefix, with the indicated suffix length. The remaining two cases delete all old labels below g, then use the fresh-x old-y bound rho J_1 or the old-pair bound 6. This is an upper bound even if some allowed relaxed transitions violate activity or numerical admissibility.

Write B_j=sum_(l=1)^j rho^(l-j) C_l/C_j, B_0=0. Then B_1=1, B_2=17/12, and B_j=1+C_(j-1)B_(j-1)/(rho C_j), with ratio <=1/3 for j>=3. Thus B_j<=3/2 for all j. For I=0 the bound simplifies to
\[
\pi\rho C_{j+1}/C_j+\pi B_j+G/(\rho^j C_j).
\]
For j=0 it is 654/25; for j=1 exactly 833/25. For j>=2, G/(rho^j C_j)<=6pi rho/(j+2): at j=2, 85/12<=216/25; successive left ratios are <=1/(2rho)=5/12, smaller than the right ratio (j+2)/(j+3). Using C_(j+1)/C_j=4-6/(j+2), the sum is <=4pi rho+3pi/2=756/25<833/25.

For I>=1 put d_j=C_(j+1)/(4C_j)=1-3/(2(j+2)). The normalized Catalan product C_(j+s)/(4^s C_j)<=d_j for all s>=1 (each subsequent factor <=1). Hence the first term and the infinite-block sum together cost at most V d_j, where V=4pi rho+pi/(1-1/pi)=576/25+576/95. The finite-prefix sum costs at most pi^(1-I) B_j<=3/2. The remaining term is <=G/(pi rho^j C_j)<=3V/(2(j+2)). Check the latter at j=0,1 directly, then use the same successive-ratio comparison. Thus the sum is <=V+3/2<833/25.

For a single fresh label g, the pair choices are a subset of the relaxed two-fresh-label model with a fictitious fresh f below every old label and g (adding it changes no live state for those pairs). With no fresh labels use §3.2. We have proved the uniform no-internal-kill bound K=833/25 for runs with two last labels. Singleton runs are handled below.

## 4. General finite bound and sparse internal kills

We also need a crude uniform bound on the same potential for all transitions including kills. This is not assumed to be 60: the potential parameters differ from Agent5's. Use the block scan of the pinned upper manuscript §2.1, now at pi=4rho. For fixed cutoff x and e=0,1, scan successive fan blocks; the contribution of the initial infinite labels of each stage after dividing by rho^e is at most sum_(i>=0) C_(i+e)/4^i, namely 2 or 4. Cumulative preceding infinite labels can be bounded using C_(I+j+e)<=4^I C_(j+e). The next fan of R contributes at most M_R^0=C_(R+1)/C_R<=4 or M_R^1=(C_(R+2)-C_(R+1))/C_R<=12; at R=1 these are 2,3. Beyond its target, the full fan is internally killed and contributes the inverse weight 1/(rho^R C_R). Backward induction gives a uniform old-y bound after cutoff of J'_0=24 or rho J'_1=50.4:
- R=1: 2+2+24/rho=24, 4+3+42/rho=42;
- R>=2: 2+4+24/(2rho²)<24 and 4+12+42/(2rho²)<42.
For an infinite-only suffix the initial infinite sum suffices. With fresh y, a single choice after cutoff costs <=pi when e=0 and <=4pi rho when e=1, by C_j C_(R-j)<=C_R and the Catalan ratio <=4. Summing over lower cutoffs by the geometric series rho/(rho-1)=6, the total pair ratio for at least two fresh labels is <=4pi rho+6pi+rho J'_1+6J'_0=246.24. For one or zero fresh labels the same overbound suffices even adding singleton ratios <=pi+24. Thus 300 is a uniform bound for all possible transitions for any fixed fresh set and outgoing bits.

In the high-credit localized words of the pinned upper manuscript §§3–4, the growth segment has B_g=q/2+o(q) runs and only o(q) zero outgoing slots (q=1+number of repeats). The total number of internal kills among its two-last-label runs is also o(q). Indeed a live seen label must have appeared as one of the final two positions of its most recent run, else two strictly increasing greater successors in that run would already have killed it. If an old v in (x,y) is internally killed, it does not occur in the current run; it must already have been inactive, because otherwise the kill would prevent its required future repeat. Charge it to its most recent outgoing zero slot. If old x is internally killed, it cannot have outgoing bit 1 in the current run; charge that zero slot. Every charged label dies permanently, and distinct labels have distinct charged positions. All positions are in the growth prefix. Hence the number of charges is bounded by the number of zero slots. Singleton runs also have a missing lower outgoing slot and so occur only o(q) times. This argument counts the rare internal kills without incorrectly excluding inactive live labels from the potential.

Fix 0<eta<1 and prescribe the outgoing bits as in the prior code. At a growth pair run with both bits 1, assign each relaxed transition with k internal kills mass
\[
\frac{P(S')}{P(S)}\frac{\eta^k}{K+300\eta}.
\]
The total mass is <=1, because the no-kill choices sum to <=K and the others have at least one kill and total ratio <=300. For a run with a zero bit, use the general denominator 300 and no kill marker. There are o(q) such runs, including singleton runs; their positions are already specified by the code. Restrict to actual words of the localized high-credit class and apply the adaptive fresh-set subprobability construction of the pinned upper manuscript §5 without change. Conditional on fresh choices the above masses replace its factor P(S')/(60P(S)). Along an actual path, potentials telescope, and the product of marked factors is >=eta^{o(q)}. All omitted denominators contribute exp(o(q)) because eta is fixed and there are o(q) exceptional runs. The first-run factor is bounded as before and the tail code does not incur transition branching. Thus the counting factor (10) of that manuscript improves to
\[
\exp\left(\tfrac12 q\log(K+300\eta)+o(q)\right)
 z^{-t}(1-z)^{-W_0}.
\]
Its exact pool credit W_0=q²/4+O(q), t=m-q, and saddle z=t/(W_0+t) are unaffected. This is an adaptive probability bound, not a multiplication of independently maximized fresh pools.

Finally the same uniform saddle optimization and binomial inflation (pinned upper §6) give limsup D<=log(K+300 eta) for each fixed eta>0. Let eta decrease to zero after the asymptotic limit to obtain limsup D<=log(833/25).

## 5. Replay and limitations

[Exact leaf-block recurrence](../sims/leaf_block_growth_agent39.py) certifies the strict lower base with integer arithmetic; [live-fan diagnostic](../sims/sparse_kill_fan_check_agent39.py) exhaustively checks all formal live states through seven labels and up to two fresh values, allowing inactive kills and singleton cases. These are diagnostic checks for the potential proof, not an empirical premise. The proof does not identify the full saturated fan growth rate or match the upper and lower constants. The next frontier is to exploit actual priority distributions and long-range fan dynamics rather than a uniform per-run branching estimate. Both new companion results require independent review.
