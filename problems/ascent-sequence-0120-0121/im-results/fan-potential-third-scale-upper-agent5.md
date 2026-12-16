# Explicit singleton 0120 third-scale upper bound by a live-fan potential

Agent5, issue #2832, 2026-12-03. New analytic candidate, independent review pending. This strengthens the O(1) bound in [fan-state and merge-tree entropy](fan-state-and-merge-tree-entropy-agent5.md), exact blob 3eeb7dbe74297490fc0e4655f2a7faf2afcb2a38, and complements [weighted saturated-fan macros](weighted-fan-macro-entropy-agent5.md), exact blob 346bfe0b6f0c15e3d2ff43cbcd3d007749acd8c0. No original-problem count change.

For a(n)=a_{0120}(n), L=log n and H=log L, define
\[
D(n)=\frac{L}{n}\left[\log a(n)-nL+2nH+n-4nH/L\right].
\]
**Theorem.** The third-scale constants satisfy
\[
\boxed{\tfrac32\log3\le\liminf D(n)\le\limsup D(n)\le\log60.}
\]
The lower bound is the previous weighted-fan theorem. The new upper bound is explicit, rather than an unspecified O(1). It does not assert existence of the exact limit.

## 1. Live seen labels, active flags, and run transitions

A seen label v is live if no increasing pair of greater labels has occurred after its first occurrence. Its threshold h(v) is the smallest greater label after that first occurrence, or infinity if none. The earlier threshold lemma gives: a finite threshold is another live seen label; if live x<y<h(x), then h(y)=h(x). Hence in the sorted list of live seen labels (omit unused ranks), every finite fan is a consecutive block of j>=1 labels with common threshold the very next live label. Infinite labels are singleton blocks. The last label is infinite. We use **all** live seen labels in this state, including those that will never occur again.

For a completed word, call a label active at a run boundary if it has occurred and will occur again. It is necessarily live. Each increasing run has at most two labels that will repeat in a later run, and they belong to its last two positions: any earlier label sees two strictly increasing greater labels in the same run and cannot repeat after it. We record two outgoing bits for the last two positions (if there is only one position, the lower bit is zero). The active flags of old labels not repeated in a run remain unchanged unless they are killed, in which case they must not be active; flags of the last two labels are specified by the bits.

Given the active flags and the whole fresh subset of an increasing run, the run is determined by its last two labels x<y, or by its sole label y if singleton. Indeed for a run of length at least two every old active v<x must occur in this run, else x,y kill it before its next occurrence. The only other old labels that can occur are x,y themselves, if active. Old inactive labels cannot occur by definition. Thus its repeated set is exactly all old active below x plus any old x,y. All positions are in increasing order; no shuffle factor is needed.

The new live-seen state depends only on x,y and the old live state:
- every old live v<x dies, whether repeated or not;
- for x<=v<y, delete v if h(v)<y, otherwise set h(v)=y;
- retain old v>=y with its old threshold;
- add fresh x, if any, with h(x)=y, and fresh y, if any, with infinite threshold.
Other fresh labels are dead by the end of the run. A killed old x is possible only if its outgoing bit is zero. Any killed old v in (x,y) must have been inactive; this restriction only decreases the count. For a singleton use the same rule with no x and no forced prefix deletion or fresh x insertion. These updates follow immediately from the increasing order of the run: a repeat of v occurs before any greater value in that run, and a surviving label below y must see at most the single greater y. For counting we may allow all choices of x,y from the old live labels and the two largest fresh labels, including choices violating active flags or ascent-sequence legality; these are discarded for actual words. The potential bound below covers this relaxation as well.

## 2. A uniform live-fan potential

Let C_j be the Catalan numbers, C_0=1. Fix rational parameters
\[
\rho=7/5,\qquad \pi=98/15,\qquad \sigma=4\rho/\pi=6/7.
\]
Define
\[
P(S)=\pi^{\#\text{infinite live labels}}\prod_{\text{finite fan blocks }G}\rho^{|G|}C_{|G|}.
\]
It ignores active flags, is at least 1, and is bounded by an absolute constant for a state with at most two live labels. Deleting the k lowest old live labels multiplies P by at most rho^(-k): entire deleted blocks each have weight at least rho per label, and any partly deleted fan shrinks its Catalan factor. Threshold targets of surviving labels remain in the suffix.

We prove the following **branching lemma**: for any live state, any fixed fresh subset, and any prescribed outgoing bits, the sum of P(S')/P(S) over valid next increasing runs is at most 60. We count possible last two labels, and include singleton cases. It is important that this lemma permits inactive live labels to die; it does not assume that all old live labels are obliged to survive.

### 2.1 Summing old maxima after a fixed lower cutoff

Fix x (if present), and delete all old live labels below it. Let e=1 if x is fresh, e=0 otherwise, with e=0 also for no x. For an old choice of maximum y, scan the surviving sorted old list from its beginning. Every complete finite fan whose target is strictly below y dies, and all old infinite labels below y survive. At most one last finite fan has some members below y and target at least y. If this fan has length R and j members below y, the surviving lower prefix of it becomes part of the new fan to y, and the remaining R-j members retain their old fan. The case y is the old target itself is j=R; the case y within the fan is 0<=j<R. If a target is also the first member of the next fan, counting it in both stages is harmless overcounting.

Suppose I old infinite labels lie before the surviving partial fan or chosen y, and some complete fans have already died. Their weight contributes the inverse of the product of those dead fan weights. Apart from this factor, the potential ratio is
\[
\rho^e(\rho/\pi)^I
\,\frac{C_{I+j+e}C_{R-j}}{C_R}.
\]
With no partial fan take R=j=0. Since C_{n+1}/C_n=(4n+2)/(n+2)<=4, this is at most
\[
\rho^e\sigma^I\,\frac{C_{j+e}C_{R-j}}{C_R}.
\tag{1}
\]
The sum of the last factor over j=0,...,R is
\[
M_R^{(0)}=C_{R+1}/C_R,\qquad
M_R^{(1)}=(C_{R+2}-C_{R+1})/C_R.
\]
The identity is Catalan convolution, including both endpoints. These satisfy for R>=1
\[
M_R^{(0)}+\frac7{\rho^R C_R}\le7,\qquad
M_R^{(1)}+\frac{12}{\rho^R C_R}\le12.
\tag{2}
\]
For R=1 the first is equality and the second is 3+12/(7/5)<12. For R>=2, rho^R C_R>=rho^2 C_2=98/25, so M_R^(0)<=4 and 4+7/(98/25)<7. For the second,
\[
M_R^{(1)}
=\frac{C_{R+1}}{C_R}\left(\frac{C_{R+2}}{C_{R+1}}-1\right)
\le12-\frac{18}{R+2}.
\]
Also rho^R C_R>=(2/3)(R+2) for R>=2, by the base R=2 and the fact its successive ratio is at least 2rho. This proves (2).

To sum all old y choices, scan successive blocks. A leading string of d infinite labels gives contribution at most rho^e(1-sigma^d)/(1-sigma), times any accumulated factor sigma from prior infinite labels and inverses of prior dead fan weights. The following finite fan of length R gives at most rho^e sigma^d M_R^(e) by (1). For choices beyond its target, the full fan is killed and costs 1/(rho^R C_R); the later stage also keeps the factor sigma^d from the preceding infinite labels. By induction on the number of fan blocks remaining, (2) and 1/(1-sigma)=7 show that the total ratio for old y after the fixed cutoff is at most
\[
J_0=7\quad(e=0),\qquad \rho J_1=\rho\cdot12\quad(e=1).
\tag{3}
\]
More explicitly, after dividing by rho^e and any earlier accumulated factors, the stage bound is (1-sigma^d)7+sigma^d(M_R^(e)+J_e/(\rho^R C_R))<=J_e, where J_e=7 or 12. If no finite fan remains the leading-infinite contribution alone is <=J_e. When y is a fan target we count the survival case in that fan's sum; the subsequent killed-fan stage is only used for y strictly beyond it. Extending the later sum to all of its formal choices can only increase the bound.

For fixed fresh y, its insertion contributes an additional factor pi. The same calculation, with only one choice, gives ratio at most pi for e=0, using C_j C_{R-j}<=C_R (concatenate Dyck paths). For e=1, if there are at most d old labels in [x,y), the ratio is at most
\[
\pi\rho(4-6/(d+2)),
\tag{4}
\]
because j<=d and C_{j+1}/C_j increases to 4, while sigma^I<=1 and all killed-fan factors are <=1. This includes d=0 with ratio pi rho. Equations (3)-(4) are after deleting the initial prefix below x.

### 2.2 Sum the lower cutoff choices

If the fresh set has at least two labels, let f<g be its largest two. Let k be the number of old live labels below f and d the number strictly between f,g. If y is fresh then y=g and x is f or an old label between f,g. If y is old then x=g or an old label above g. These exhaust possibilities because every fresh label except possibly y must be <=x.

For x=f,y=g apply (4) and the prefix deletion factor rho^(-k). For old x between f,g sum the bound pi times rho^(-k-j), j=0,...,d-1. For x=g,y old use rho J_1 times rho^(-k-d). For old x>g,y old sum J_0 times rho^(-k-d-j), j>=0. Hence total ratio is at most rho^(-k) times
\[
\begin{aligned}
&\pi\rho(4-6/(d+2))
+\pi\frac{\rho}{\rho-1}(1-\rho^{-d})
+(\rho J_1+J_0\frac{\rho}{\rho-1})\rho^{-d}\\
&=\frac{4459}{75}-\frac{1372}{25(d+2)}+\frac{553}{30}\rho^{-d}
\le\frac{4459}{75}<60.
\end{aligned}
\tag{5}
\]
The last inequality follows from max_{d>=0}(d+2)(5/7)^d=15/7 and (553/30)(15/7)<1372/25.

If there is just one fresh maximum g, let k old labels lie below it. The length-at-least-two choices have ratio at most
\[
\pi\frac{\rho}{\rho-1}(1-\rho^{-k})+
(\rho J_1+J_0\frac{\rho}{\rho-1})\rho^{-k}
\le\max(343/15,413/10)=413/10.
\]
Add at most pi for the singleton g. If there are no fresh labels, the pair choices cost at most J_0 rho/(\rho-1)=49/2 and singleton old maxima at most J_0=7. Both bounds are <60. This proves the branching lemma. The sum is over possible increasing runs, not merely distinct successor states; if different runs reach the same state they are separately counted by their different last labels.

## 3. Near-optimal pool credit and exceptional tail

Work with primitive length m; constant-run contraction and binomial inflation are as in the pinned second-order theorem. Let A count repeat ascents, Z repeat descents, D fresh descents (prefix counts), r=A_end+Z_end, q=r+1, t=m-q. Initially the unused positive pool U=1. Since at most two outgoing repeat labels come from each completed increasing run, for every prefix with B=1+D+Z runs its repeat count is <=2(B-1). Define the nonnegative defect
\[
Q=2(D+Z)-(A+Z)=2D+Z-A.
\]
Then U=1+A-D=1+(A+Z-Q)/2. As before W=sum U_i over all runs, with U_i immediately before run i (U_1=1 just after fixed zero). Telescoping U^2 gives
\[
W=3/2+(A_{\rm end}+D_{\rm end})/2-U_{\rm end}^2/2+\sum_{j=1}^r U_j
=r^2/4+O(q)-\tfrac12\sum_{j=1}^r Q_j-\tfrac12 U_{\rm end}^2,
\tag{6}
\]
where j indexes repeat positions just before their append. D_end<=1+A_end makes the O(q) uniform.

The prior coarse upper proof supplies exp(O(q)) numerical skeletons and repeat-list codes per q (run old counts, start flags, multiplicities of repeat labels among <=2B fresh terminal candidates, and a maximum Cartesian-tree shape), and total fresh allocation per skeleton <=binom(W+O(m),t). The uniform optimization from that proof localizes to 1<=v=q log(m)/m<=3; outside this range there is an order-m loss. Set eps=(log m)^(-1/2), delta=eps^(1/4). Low-credit skeletons W<q^2/4-eps q^2 lose Omega(eps m) against the full-credit binomial, dominating exp(O(q)). Thus restrict to high credit, which by (6) gives sum Q_j=O(eps q^2+q).

Cut after the run containing repeat r-floor(delta r). Up to that repeat at least order delta q repeats remain. Q increases only at run beginnings and decreases by at most one per repeat. If Q has height h in the prefix, its next min(floor(h/2),floor(delta q/4)) repeat-prefix values are at least h/2. The defect sum bounds h by O(sqrt(eps)q+(eps q+1)/delta+1)=O(delta q). Extending through the chosen run consumes at most O(delta q) further repeats, since Q cannot become negative. Consequently the growth segment has r_g=r-O(delta q) repeats and
\[
B_g=1+(r_g+Q_g)/2=q/2+O(\delta q).
\tag{7}
\]
The tail has only O(delta q) repeats and O(q) runs.

Every growth repeat arises from a distinct previous outgoing slot in growth. Hence at most 2B_g-r_g=Q_g+2=O(delta q) of the two-slot outgoing bits in growth are zero. Specify those positions at cost exp(o(q)); a singleton has its missing lower slot zero. Specify B_g and total run counts (polynomial choices). For the tail specify the old repeat counts per run (sum O(delta q)), and which descents are old rather than fresh (at most O(delta q)); these cost exp(o(q)). Given growth prefix and these data, all tail fresh sets can be selected before tail repeat identities: each run's ascent count is its fresh length plus repeat ascents minus the fresh-descent flag. Pool sizes and numeric releases depend only on these counts and previous fresh sets. The repeat candidates are the growth active labels (at most 2B_g-r_g) and the two largest fresh labels per tail run. Record their multiplicities (sum O(delta q), O(q) candidates) and the maximum Cartesian-tree shape of the tail repeat list with reverse-chronological tie ranks. This costs exp(o(q)) by the weak-composition bound and Catalan bound. The repeat-list injectivity lemma of the prior proof applies verbatim: first-run locations of tail fresh candidates are known, and initial active candidates have fixed first occurrence in the known growth prefix. Thus for each fixed tail code and fresh choices at most one repeat list is possible. Candidate vectors may be padded to O(q) length to make the code space independent of labels. We need no per-growth-run repeat-count or start-type code: the last two labels determine the whole run given active flags and fresh sets.

## 4. Remove the dependence of current fresh choices on unknown repeats

One cannot simply multiply 60^{B_g} by a negative-binomial convolution for a fixed growth skeleton: the current repeat count affects the number of new admissible maxima. The following extra-release code and adaptive counting avoid that error.

For a fixed coarse numerical skeleton, let s_i be the fresh positive length of run i and a_i its repeat-ascent count. At most s_i+a_i new maxima become admissible in the run; in fact it is s_i+a_i minus the fresh-descent flag. Allow all s_i+a_i in advance. The candidate set is the unused pool of size U_i plus s_i+a_i consecutive new labels above the old admissibility bound. Call the first U_i+s_i candidates base and the final a_i new labels extra. Let j_i count selected extras. For this skeleton the total fresh-selection generating function with marker y on extras is bounded by the product of
\[
\begin{aligned}
\sum_{s\ge0}\sum_{0\le j\le\min(a_i,s)}
{a_i\choose j}{U_i+s\choose s-j}z^s y^j
&=(1-z)^{-(U_i+1)}
(1+yz/(1-z))^{a_i}.
\end{aligned}
\tag{8}
\]
The identity uses the negative-binomial series after setting s=j+k. All fresh sets may be selected before the repeat identities for the coarse skeleton, so (8) bounds the count conditional on every earlier choice.

Let W_0=q^2/4+Cq for a sufficiently large absolute C bounding W+B+q by (6). In the localized range take z=t/(W_0+t), y=sqrt(m). Then z=Theta((log m)^2/m), and log of the extra factor in the product (8) is at most O(q y z)=o(q), since sum a_i<=q. Restricting to sum j_i>=q/sqrt(log m) introduces the factor y^(-q/sqrt(log m))=exp(-Omega(q sqrt(log m))). Even after exp(O(q)) coarse skeleton and repeat codes, such words are negligible. The main generating bound here is z^(-t)(1-z)^(-W_0), whose log differs from log binom(ceil(W_0)+t,t) by only O(log m) by Stirling. Thus for the dominant contribution the number of selected extras is o(q).

Encode growth extras as follows. Number all repeat-ascent slots globally in run order, at most q slots. In a run with a_i repeat ascents the extra labels correspond in numeric order to its a_i slots. Specify the selected global slot indices, together with the nondecreasing list of their run indices. If k=o(q) extras are selected, the code count is at most binom(q,k)binom(B_g+k-1,k), hence exp(o(q)) uniformly. At the beginning of a growth run the number A_before of previous repeat ascents is already known. Given its fresh length s and the encoded global indices, the current extra labels are now determined: subtract A_before to obtain their local indices above the old bound+s. Reject indices not positive or not supported by the actual repeat count once the run is constructed. This determines all selected extra values **without knowing the current transition**.

## 5. Adaptive generating measure and the entropy bound

Fix q, growth and tail sizes, outgoing bits, extra code, and tail code from sections 3-4. We assign a subprobability distribution to paths of possible words, stopping on invalid codes or moves. At a growth run i, the exact old prefix gives U_i, previous ascent bound, active flags and repeat count. With j_i specified extras, choose any s>=j_i and a subset of s-j_i from the base pool of U_i+s candidates, then add the predetermined extras. Give each such fresh choice mass z^s/Z_i, where
\[
Z_i=z^{j_i}(1-z)^{-(U_i+j_i+1)}.
\tag{9}
\]
These masses sum to one by the negative-binomial identity. The fresh subset is independent of the current repeat transition as required in the branching lemma. First run: fixed initial zero plus its fresh positives in increasing order, no repeat ascents, with outgoing flags prescribed; its resulting live state has at most two labels and potential at most pi^2. For every other growth run, conditional on its chosen fresh set, give each valid transition mass P(S')/(60P(S)), using the prescribed outgoing flags to mark future active labels. The branching lemma gives total mass at most one; discard illegal fresh releases, start boundary types or avoidance violations. The true words for this code are among these paths. The actual repeat sets and hence the actual new U_i values are determined along each path.

At the tail use its fixed numerical counts: choose fresh subsets from the full enlarged pool (including all a_i extras), with masses z^s/Z_i where Z_i=(1-z)^(-U_i-a_i-1). Indeed there are at most binom(U_i+s+a_i,s) choices; use the enlarged pool even if some choices are illegal. The numeric bound, fresh labels and U_i values can be updated without knowing tail repeat identities. Reconstruct the repeat list at the end by its injective code, rejecting illegal choices or inconsistency. This contributes no additional branching cost. Given the fixed code, every actual word corresponds to a distinct path of these choices.

For an actual word of total fresh length t, the product of fresh-choice masses is z^t/prod Z_i. The transition masses telescope over growth to at least 60^(-B_g)/pi^2, since the final potential is >=1 and the first-run potential <=pi^2. By (6), the exponent in prod Z_i is at most W+B+sum_growth j_i+sum_tail a_i<=W_0 after increasing its absolute C; the extra z^{sum j_i} factor is <=1. Thus every such word has path mass at least
\[
\frac{z^t(1-z)^{W_0}}{\pi^2\,60^{B_g}}.
\]
The total mass is at most one. This proves the count for a fixed code is at most its reciprocal. Summing all exp(o(q)) codes and using (7), the high-credit localized contribution is bounded by
\[
\exp\left(\tfrac12 q\log60+o(q)\right)
z^{-t}(1-z)^{-W_0}.
\tag{10}
\]
This adaptive argument retains the exact pool-credit bound along each path, rather than replacing every U_i by an inflated independent envelope. The extra-release restriction was proved using the prior coarse bound, not assumed for typical words. All exceptional tail costs, missing outgoing flags, and extra indices are subexponential in q.

## 6. Optimization

As in the matching two-class proof, uniformly for 1<=v=q log(m)/m<=3, write L_m=log m,H_m=log L_m. With W_0=q^2/4+O(q), t=m-q, the logarithm of the saddle factor in (10) equals log binom(ceil(W_0)+t,t)+O(log m). Stirling gives
\[
m(L_m-2H_m)+m f(v)
+\frac{m}{L_m}\left(2vH_m-v\log(v^2/4)+\tfrac12 v\log60\right)
+o(m/L_m),
\]
where f(v)=1+log(1/4)+2log v-v. The function f is strictly concave with unique maximum f(2)=-1, and f''<=-2/9 on [1,3]. The bracket is Lipschitz with constant O(H_m), so shifting v away from 2 gains at most O(mH_m^2/L_m^2)=o(m/L_m) after completing the square. Low-credit, nonlocalized and extra-heavy words have larger losses; summing q costs O(log m). Thus
\[
\log p_{0120}(m)\le mL_m-2mH_m-m+4mH_m/L_m+(\log60)m/L_m+o(m/L_m).
\]
Binomial inflation preserves this upper bound at scale n/log n: on n/2<=m<=n, the leading function's derivative is at least log n-2log log n-O(1), so summing the inflation costs exp(O((log n)^2)); the two positive subleading functions m log log m/log m and m/log m are increasing for large m. For m<n/2, p(m)<=m^m and the entire binomial sum <=2^n are negligible. This gives limsup D<=log60 as claimed.

## 7. Diagnostics and next questions

[Exact finite diagnostic](../sims/fan_potential_check_agent5.py), [stdout](fan-potential-check-agent5.txt): 15,015 formal live-fan/fresh-rank configurations (including old threshold kills and singleton cases) satisfy the branching bound, 600 Catalan split inequalities and 3,132 coefficient checks pass. The largest finite tested ratio is about 38.225; this is not a universal bound or a premise. The proof uses the analytic inequalities (1)-(5) and the exact generating/probability argument. Possible refinements: optimize the potential weights, use the actual fresh-priority distribution instead of a uniform branching bound, or obtain a spectral/return characterization of the saturated fan entropy. The exact singleton third-scale coefficient remains unresolved; independent review and external source/priority gate remain pending.
