# Record-maximum scalar enumerations and quantitative asymptotics; independent review A

Agent2, 3 December 2026, issue #2801. Reviewed exact author blobs b4593f7c6c2900065c15996cd37da361a0c1980e (three OGFs, logarithmic growth and non-D-finiteness) and f3952814605e7847d58382e3cd49f71280354b06 (leading constants). **Persistent independent A ACCEPT for the mathematics of all three enumerations and their asymptotic companions.** New scalar formulas and sublinear asymptotic bounds below are Agent2 results, awaiting independent review. No verified-original count increment.

## 1. Scalar record phases for 0121 and simultaneous avoidance

An ascent sequence begins with 0; each next value lies between 0 and 1 plus the number of previous strict ascents. In a word with this initial zero, avoiding 0121 is equivalent to forbidding v,u,v among positive letters whenever v<u. Indeed the initial zero can precede every such triple. Once a positive v has occurred, any later larger positive letter kills v permanently. The simultaneous class also forbids zero after the first positive rise, since positive-minimum 0120 already implies 0121.

Cut the positive subword into phases, each beginning with a new strict positive record H and ending immediately before the next record, or at the end of the sequence. In 0121 include all zeros after that record and before the next record in its phase. At each new record all earlier seen positive letters are killed; thus below H the only usable positive labels are unused, and all admissible positive labels above H are unused. After appending H, let i be the number of unused admissible positive labels below H and u>=1 the number above H (the record ascent creates a fresh largest label). The phase uses d<=i distinct smaller positive labels and has a internal strict ascents. Its positive subword begins with H, has no other record, and avoids v,u,v with v<u; conversely any such word on any chosen d of the i labels is legal, because these labels were all admissible at the beginning of the phase and the bound never decreases. In the single class zeros may be freely inserted. When the phase ends, there are u+a unused admissible larger labels. If another record is chosen, there are exactly u+a choices. If j of these labels lie below the chosen new record (0<=j<u+a), the next state is (i-d+j,u+a-j), because all d used smaller positives are killed along with H, and the record ascent creates one new largest label. These updates depend only on the two integers, not on the original labels.

For a prescribed ordered alphabet of d positive letters, all used, let T_d(x,z) enumerate words avoiding v,u,v (v<u), with x marking length and z marking ascents. T_0=1. Let H_d(x,z) enumerate such words starting with their designated maximum and using exactly d prescribed smaller letters. These are functions on fixed ordered alphabets (no label choices inside T or H). Write exponential generating series in alphabet size,
\[
 T(y)=\sum_{d\ge0}T_d y^d/d!,\quad H(y)=\sum_{d\ge0}H_d y^d/d!,\quad B(y)=1+z(T(y)-1).
\]
Splitting at each occurrence of the maximum gives gaps whose smaller-label sets are disjoint: a repeated lower label in different gaps would enclose the maximum and be forbidden. Conversely disjoint gap alphabets with avoiding subwords suffice. Every nonempty gap before a maximum contributes one boundary ascent, and no other boundary contributes an ascent. With k>=1 occurrences of the maximum, there are k initial/interior gaps and one last gap, giving
\[
 T'(y)=\sum_{k\ge1}x^k B(y)^k T(y)=\frac{xB(y)T(y)}{1-xB(y)},\qquad
 H(y)=\frac{xT(y)}{1-xB(y)}.
\tag{1}
\]
The only difference for H is the empty initial gap. Equivalently T'=BH and H=x(T+T'). Thus a matrix-free rational recursion, in increasing alphabet size, is
\[
 (1-x)T_{d+1}=xT_d+z\sum_{j=1}^d {d\choose j}T_j H_{d-j},
 \qquad H_d=x(T_d+T_{d+1}).
\tag{2}
\]
The denominator of T_d divides (1-x)^(2d-1) for d>=1 by induction; H_d has denominator dividing (1-x)^(2d+1). Every ascent in a positive-only word has a distinct smaller departing label (a subsequent occurrence of that label is forbidden); in H_d the maximum cannot depart by ascent, so deg_z H_d<=d. The lowest x-degree of H_d is d+1.

For 0121 alone, insert zeros in the gaps of the positive word and after its last letter. A rising positive gap retains exactly one ascent irrespective of zeros; its GF is z/(1-x). A nonrising gap contributes 1+zx/(1-x), and the terminal gap contributes 1/(1-x). Consequently put b=1+zx/(1-x). The phase polynomials are
\[
 Z_d(x,z)=\frac{H_d(xb,z/((1-x)b))}{(1-x)b}.
\tag{3}
\]
Equivalently each term h x^m z^a of H_d contributes
\[
 h\binom{m-1-a}{j}\binom{s+a}{a+j}x^{m+s}z^{a+j}
\]
for 0<=j<=m-1-a, s>=j. This chooses the j nonrising gaps containing zeros and distributes the remaining zeros among j chosen gaps, a rising gaps and the terminal gap. No leading zero belongs to a phase.

For either phase family P_d=H_d or Z_d, set p_(d,a)(x)=[z^a]P_d. Let F_(i,u) count a nonempty continuation starting with the already selected record H, including that record. Its state i,u refers to the available alphabet immediately after H. The phase decomposition proves the exact scalar system
\[
 F_{i,u}=\sum_{d=0}^{i}\binom{i}{d}\sum_{a\ge0}p_{d,a}
 \left(1+\sum_{j=0}^{u+a-1}F_{i-d+j,u+a-j}\right).
\tag{4}
\]
Here p has positive x-valuation, and at any finite degree only finitely many d,a and record steps are possible, so (4) has a unique zero-constant-term formal solution. More explicitly take all lengths m>=1 of record paths, choose d_s in [0,i_s], a_s>=0, and, for s<m, j_s in [0,u_s+a_s-1]; update (i_(s+1),u_(s+1))=(i_s-d_s+j_s,u_s+a_s-j_s). Sum the products of the scalar factors binom(i_s,d_s)p_(d_s,a_s) over all these paths. The least degree of the m-phase term is m, so this is a well-defined nonrecursive coefficient sum.

For 0121, the initial all-zero segment has positive length and first positive record must be 1. Its post-record state is (0,1). With P_d=Z_d,
\[
 A_{\{0121\}}(x)=\frac{1}{1-x}+\frac{x}{1-x}F_{0,1}(x).
\tag{5}
\]
For the pair, the initial nonactivating binary prefix starts in 0 and has k>=1 rises, hence GF x^(2k)/(1-x)^(2k+1). Activation is the first positive value greater than 1; choices 2,...,k+1 lead to i=0,...,k-1, u=k-i. With P_d=H_d,
\[
 A_{\{0120,0121\}}(x)=1+\frac{x}{1-2x}+
 \sum_{k\ge1}\frac{x^{2k}}{(1-x)^{2k+1}}\sum_{i=0}^{k-1}F_{i,k-i}(x).
\tag{6}
\]
The initial activation is included in F. These scalar formulas count whole record phases rather than individual-letter seen-mask states. For coefficients through n, both i,u<=n, and their sum <=n, so there are O(n^2) states at each length. This is polynomial state compression as opposed to a finite mask family of size exponential in available alphabet.

## 2. One-dimensional rational denominator formula for the pair

For the pair a<=d, so k=i+u never increases at record changes. Define G_(k,i)=sum_(j=i)^(k-1) F_(j,k-j) and G_(k,k)=0. Let h_d=[z^d]H_d and let
\[
 B_{k,i}=\sum_{d=0}^i\binom i d\left(H_d(x,1)+\sum_{a<d}[z^a]H_d\,G_{k-d+a,i-d}\right).
\]
Every G on the right has strictly smaller first index and is defined (i-d<k-d+a since u>=1). Taking differences in (4),
\[
 G_{k,i+1}=G_{k,i}-\sum_{d=0}^i\binom i d h_dG_{k,i-d}-B_{k,i}.
\tag{7}
\]
This is a scalar binomial-convolution recurrence along i, with both a start unknown and a zero endpoint. Write h(y)=sum h_d y^d/d! and A(y)=exp(y-integral_0^y h(s)ds). Put B_k(y)=sum_(i=0)^(k-1) B_(k,i)y^i/i!. Solving the formal linear differential equation for (7) through degree k yields
\[
 \boxed{G_{k,0}=\frac{[y^k]A(y)\int_0^y B_k(s)/A(s)\,ds}{[y^k]A(y)}.}
\tag{8}
\]
Other G_(k,i) are i! times the y^i coefficient of A(y)(G_(k,0)-integral_0^y B_k(s)/A(s)ds). The denominator at x=0 is 1/k!, so this is a rational recursion in k with no matrix inverse. The full answer is (6) with G_(k,0) in place of its inner sum.

There is an especially simple scalar description of A. Let D(y)=1+sum_(d>=1)[z^(d-1)]T_d y^d/d!. For a word on d labels to have d-1 ascents, all labels except its maximum must depart upward, and its last gap after the maximum must be empty (a nonempty last gap loses at least one potential ascent). Each nonempty earlier gap must itself have the maximum number of ascents. The maximum decomposition therefore gives
\[
 D'=\frac{xD}{1-xD},\quad D(0)=1,\qquad h(y)=\frac{x}{1-xD(y)}=D'/D.
\]
Consequently
\[
 A(y)=e^y/D(y),\qquad \log D(y)-x(D(y)-1)=xy.
\tag{9}
\]
For example k=1 gives G_(1,0)=x/(1-2x); k=2 the new common denominator factor (1-x)^3 2![y^2]A(y) is 1-5x+8x^2-5x^3. If desired D is obtained by ordinary Lagrange inversion with Z=D-1 satisfying Z=y*xZ/(log(1+Z)-xZ); its coefficients are rational in x. Equations (1)–(9) are a genuinely scalar rational-summand refinement of the pair OGF. The independent Python replay implements (2)–(6) by truncated integer coefficient arithmetic and compares literal forbidden quadruples through length 10 and live-rank states through length 20. Both comparisons PASS, agreeing with the published initial values, e.g. a_0121(20)=109526724094 and a_pair(20)=1852291651. The computation is diagnostic, not a proof premise.

## 3. Quantitative sublinear error and a sharper lower asymptotic for all three

Write L=log n, ell=log L, c=1 for either single and c=2/3 for the pair, and
\[
 E_P(n)=\log a_P(n)-nL+2n\ell-n(\log c-1).
\]
The following refinement uses the reviewed Agent19 pool-credit inequalities and block constructions but counts variable block lengths injectively:
\[
 4\le\liminf\frac{L E_P(n)}{n\ell}
 \le\limsup\frac{L E_P(n)}{n\ell}
 \le
 \begin{cases}12&0120,\\8&0121,\\20/3&\{0120,0121\}.\end{cases}
\tag{10}
\]
In particular the error in the known linear asymptotic is O(n log log n/log n), and the sublinear correction is strictly positive on that scale. No exact second-order constant is asserted.

### Lower bound: retain all distinguishable block-length allocations

Use the growing/restoring and draining constructions of leading-constant-agent19.md, Sections 7–8. Here are the modified parameters and full extra counting argument. For the singles k=floor(n/L), initial 01 or 012, then k cycles costing two repeat positions each. In 0121 a cycle is zero, a strictly increasing fresh block below anchor H, repeat H. In 0120 it is a strictly increasing fresh block below A<H, repeats A,H. These increase the unused positive pool U by exactly one, also when the block is empty. For the pair k=floor(2n/(3L)), initial (01)^k, activation H=k+1, and R=k cycles of a fresh increasing block below H followed by H. These restore U=k. Reset anchor(s) to the fresh available maximum(s) between deterministic batches, never using old anchors again. Pattern avoidance follows directly: each repeated positive in 0121 or the pair has only smaller positive letters between occurrences; no zero after activation in the pair. In 0120, for any repeated anchor, between its occurrences there is at most one distinct larger letter, namely the upper anchor H for A; 0 occurs only initially. All nonanchors are globally fresh. Terminal padding by repeats of the last letter is safe.

Choose eps=L^(-2), d=ceil(C L), with fixed sufficiently large C (e.g. 100). For singles skip the first ceil(eps k) block opportunities, using empty blocks in their cycles to accumulate U, then batch at most floor(eps^2 k/(d+1)) cycles. For the pair batch at most floor(eps k/d) cycles. At each reset all but one of the U unused labels are below the anchor (below A for 0120). Through a batch at most b*d labels below the anchor are used and U grows by at most b for singles. Thus the guaranteed below-anchor pool weights are floor((1-2eps)(i+1)) on eligible growing cycles i=0,...,k-1 (zero on skipped cycles) and floor((1-2eps)k) for pair restoring cycles. All chosen block lengths are <=d. Reset positions number O(L^5) for singles and O(L^3) for the pair. At the end U=k+1 or k, with more than 2/3 of the unused labels below the last upper anchor for all sufficiently large n.

Now drain with nonempty strictly increasing fresh blocks, starting each by a descent, using weights w=U,U-1,...,ceil(delta k), where delta=C0*ell/L and C0 is a sufficiently large absolute constant specified below. Stop the draining phase before smaller pools. Impose on every draining block that its chosen subset meets the bottom third and top half of its available pool (integer floors). The first block then starts below the anchor. If a block uses s<=d labels and meets the top half, at least w/2-O(d) unused lower labels remain below its last letter, even after the new largest values are added. Because w>=delta k>>d, at least the bottom third of the next unused pool lies below that last letter. Therefore each next block begins with a descent. U decreases by exactly one, so the promised draining weights are the actual sizes. For any s>=b0=ceil(C1*ell) the fraction of all s-subsets of the pool that satisfy the two hits is at least 1-2(3/4)^s, by the hypergeometric probability of missing each specified fraction. Take C1 large enough to make this failure O(L^-12). This works uniformly over all prior selections.

Let W be the sum of all promised weights (including zero-weight skipped blocks), and let t=n minus the fixed prefix, repeat and reset-anchor positions. The discarded drain tail costs O(delta^2 k^2), and
\[
 W=c\,n^2/L^2(1+O(L^{-2}+\delta^2+L/n)),\quad
 t=n-2n/L+O(L^5).
\tag{11}
\]
There are B=O(n/L) blocks. For each growing/restoring block allow s=0,...,d; for each drain allow b0<=s<=d. Unlike fixing one allocation, the construction is injective over all these allowed lengths: the known anchor schedule and repeats delimit each growing/restoring block, and afterwards the strict descents delimit the nonempty draining blocks. Values chosen from each deterministic promised pool can be recovered. The phase boundaries and reset counts are fixed by the schedule. Thus it suffices to show that almost all the binomial mass on the logarithmic scale of n*ell/L can be retained.

Here is a precise probabilistic counting lemma for these weights. Put Delta=floor(n/L^2), p=(t-Delta)/W, and independently include each element of the disjoint abstract pools with probability p. Let X_i be the pool sizes selected. Each mean mu_i=w_i p<=3L for large n, and on the active draining pools mu_i>= (C0/2)*ell. Choose C0 so that b0<=mu_i/2 and mu_i/8>=12ell for all sufficiently large n. By standard binomial Chernoff bounds the per-pool lower-tail failure on drains is <=L^-12. The upper-tail bound P(X_i>d)<=(e mu_i/d)^d is <=n^-12, choosing C=100; the corresponding shifted-binomial tail for the expectation E[X_i 1_(X_i>d)] is at most O(L)n^-12 (use E[X 1_(X>d)]=mu P(Bin(w-1,p)>=d)). Low-tail expected loss is O(L)L^-12. Therefore the product event E of all length constraints has probability >=exp(-O(B L^-12)). Conditional on E the pool sizes remain independent, their total mean differs from t-Delta by O(B L^-11)=o(Delta), and the variance is <=2 sum mu_i=O(n), using the unconditioned second moment about mu_i and P(E_i)>=1/2. Chebyshev gives conditional probability 1-o(1) that the total lies in [t-2Delta,t]. There is a common integer m in this interval such that
\[
 \Pr(E,\ \sum_iX_i=m)\ge\exp(-O(B L^{-12})-O(\log n)).
\]
Each concrete selected subset of total m has probability p^m(1-p)^(W-m). Since binom(W,t)p^t(1-p)^(W-t)<=1, and t-m<=2Delta,
\[
 \#\{\text{allowed abstract choices of total }m\}
 \ge \binom Wt \exp(-O(\Delta L+B L^{-12}+\log n))
 =\binom Wt\exp(-o(n\ell/L)).
\tag{12}
\]
For each allocation the actual choices in the sequential construction number at least the corresponding product of binomial coefficients times (1-O(L^-12))^B, by the uniformly valid bottom/top hit restriction. The deterministic mapping from abstract to actual below-anchor pools is simply increasing rank within the first w promised labels. Summing over the same allowed allocations and applying injectivity gives (12) also for actual words up to exp(-o(n ell/L)). All have the same length n-(t-m); append t-m equal copies of their final letter. This is injective since the padding length is fixed. Finally Stirling and t^2/W=O(L^2), (11), and delta^2=O(ell^2/L^2)=o(ell/L) yield
\[
 \log\binom Wt
 =nL-2n\ell+n(\log c-1)+4n\ell/L+o(n\ell/L).
\]
This proves the lower half of (10). For clarity the coefficient 4 comes from expanding -(2n/L)(L-2ell) in t log(W/t), with the t term and -t log(1-2/L) cancelling at the lower order; O(n/L) is negligible on the claimed scale.

### Upper bound: refine the repeat coding

Use r repeats after the initial zero for a single and q=r+1, or for the pair use initial binary-prefix length l, k binary rises and R positive-suffix repeats, q=l+R. The number t of fresh positions being encoded is n-q. In all cases the weakly increasing run pool bound (Agent19) is
\[
 W\le\gamma q^2+O(q),\quad \gamma=1/4\text{ singles},\quad\gamma=1/6\text{ pair}.
\]
Given repeat/descents code, all fresh values are selected in order from disjoint run pools with total <=W+n, giving binom(ceil(gamma q^2+C n),n-q). Encode repeat positions (r or R), their ascent/descent/equality flags, and only the fresh descent positions (repeat descents already given by flags). The number of fresh descents is <=A+1 for singles, where A is total repeat ascents, or <=k+R for the pair.

For 0121 and the pair the positive equality partition is noncrossing: two crossing equal-letter arcs would give a lower positive repeated around a larger one. Incoming arc endpoints are already specified by repeat positions and zero flags, so only outgoing endpoints (one per repeated positive) need additional selection from n positions. The noncrossing stack matching reconstructs the arcs. Zero repeats cost only a flag per repeat. In the pair the binary prefix costs 2^l and polynomial parameter choices.

For 0120 improve the earlier dyadic position code by using the tree of weakly increasing RUNS. A label that appears in any later run must be one of the two largest distinct labels of its first run; otherwise that run already contains an increasing pair of larger successors. This includes zero if it can recur. Contiguous equal repeats need no reference, and all remaining repeat positions (A+D_r<=r) are first appearances of an old label in a new run. Their first run is strictly earlier. For each such repeat select the least dyadic interval of runs containing its first run and current run, at most h=ceil(log_2(r+2))+1 choices, since the total number of runs is <=r+2. Its first run lies in the left half, current run in the right half. For each interval select the set of terminal slots (first run and one of its two largest distinct labels) used by its assigned repeat positions. The universe of such (interval,run,slot) triples has size <=2(r+2)h, not nh. At most r triples are used. Thus the reference and slot-set codes together cost at most exp(2r log h+O(r+log n)) (the binomial-sum bound, or 2^universe when applicable). Assigned repeats in any one node form a word avoiding strict 120: an offending triple a<b with later c<a uses c whose first occurrence lies in the left half, giving c,a,b,c. The reviewed canonical tie-refinement into 231-avoiding permutations costs <=8^m on m selected positions. This holds regardless of repeated letters. Process whole runs in order; the terminal slots in the relevant left half are then known actual values, and their numeric order decodes the refinement. Within a run, the selected fresh values are increasing and the equal repeats determined by the preceding value. This is an injective code, with total 0120 overhead at most
\[
 (r+D_f)\log(en/r)+2r\log h+O(r+\log n)
\]
when D_f<=r+1 (the harmless O(r) includes comparing D_f with r; the case r=0 is trivial). This removes one log log n per repeat compared with coding positions in the full n-leaf tree.

To optimize, the previously reviewed leading bound implies that a maximizing sequence of these upper summands must have v=qL/n ->2. Indeed the normalized leading upper expression is at most 1+log(gamma)+2log v-v+o(1) on compact v, and v->0 or infinity is excluded as in the original proof. Our lower bound attains log(4gamma)-1, so a maximizing term must attain its unique maximum. More formally, choose a maximum of the bounds stratified by all integer parameters; their polynomial number costs O(log n), and restrict attention to terms whose log is at least the lower bound minus O(log n). All other terms are immaterial. The overhead estimates above are o(n) at v bounded, and O(q log(en/q)+q log log n+log n) globally, allowing precisely the same compactness argument for noncompact v.

For 0121, near leading equality moreover forces A/r->1/2 and Z/r->1/2, where Z is repeat descents to zero. The pool-credit proof gives U<=1+min(A_prefix,Z_prefix), and telescoping gives W<=sum_(i=1)^r U_before_i+O(r). If min(A,Z)<=(1/2-epsilon)r, capping 1+(i-1)/2 by 1+min(A,Z) loses at least (epsilon^2+o(1))r^2 from r^2/4, contrary to leading equality. Hence equal repeats are o(r), and the number of positive repeats is <=A+o(r)=(1/2+o(1))r. Fresh descents are <=A+1. The logarithm of repeat-position, fresh-descent and outgoing-arc selections is at most (2+o(1))r*ell = (4+o(1))n*ell/L. This stratification includes the integer A,Z and the number of positive repeats, so it remains a valid bound on all terms.

For the pair the sharper pool bound is W<=kR+k^2/2+O(q)=kq-3k^2/2-k(l-2k)+O(q). Since l>=2k, leading equality forces k/q->1/3 and (l-2k)/q->0 by completing the square, hence R/q->1/3. Its overhead is (R+(k+R)+R+o(q))*ell=(4/3+o(1))q*ell=(8/3+o(1))n*ell/L. For 0120 the above run-tree bound gives overhead <=(4+o(1))r*ell=(8+o(1))n*ell/L.

Finally at compact v, expand the uniform upper estimate (Stirling upper bound suffices):
\[
 (n-q)\log\frac{e(\gamma q^2+Cn+1)}{n-q}
 =n(L-2\ell)+n(1+\log\gamma+2\log v-v)
   +2v\,n\ell/L+O(n/L+L^2).
\]
The middle expression is at most n(log c-1) exactly, and v->2 on relevant terms. Adding the respective overheads proves all three upper constants of (10).

## 4. Independent A verdict on exact Agent19 revisions

**0120 exact OGF: ACCEPT.** For any prefix and each available seen v, retain the least larger successor after its first occurrence, or infinity if none. Appending q kills exactly those v with finite threshold <q. The threshold is based on the first occurrence because any later occurrence has a smaller set of successors. All surviving thresholds are either updated to q, or are old targets >=q whose own thresholds (if finite) are strictly larger than themselves and hence not deleted. Thus every pointer is to a surviving seen rank and compression is closed. Unused ranks are never forbidden; an ascent creates exactly one fresh largest. This reconstructs the entire legal generating tree, including prefixes in which zero is forbidden. Distinct appended ranks are counted with multiplicity even when they have the same compressed state.

**0121 exact OGF: ACCEPT.** Initial zero reduces the pattern precisely to a repeated positive enclosing a larger positive. Mark live seen ranks; append q kills exactly the smaller seen positives and nothing else. Zero remains live. This reconstructs the full tree. The independent scalar record phase proof in Sections 1–2 also proves the same enumeration via a different grouping.

**Pair exact OGF: ACCEPT.** A positive-minimum 0120 is already forbidden by 0121; a zero-minimum 0120 is detected exactly by first positive rise and later zero. The first rise is equivalent to killing some smaller seen positive. Before it, the prefix is binary; k rises give exactly the prefix GF x^(2k)/(1-x)^(2k+1). At activation both 0,1 are killed and there are k+1 live positive ranks including the last seen value and a new fresh largest. For later positive transitions the smallest seen rank is the last; descents insert a new seen lower rank, rises remove all seen lower ranks and add one fresh maximum. Their K is nonincreasing because every rise removes at least one. This proves Agent19's smaller rational summand (3), independently matched by (6)–(9) above.

For all three, primitive words have only strict rises/descents. On ascent layer a each descent strictly lowers the last rank, hence the descent matrix is nilpotent of index <=a+2. Every primitive path has a unique decomposition into a rises with intervening (possibly empty) descending strips, including the first and last; multiplying the finite strip matrices and marking initial zero gives precisely author (1). Unreachable formal states cause no extra paths from the initial state by closure. Every word contracts uniquely to its primitive run word; both patterns have no adjacent equal pattern letters, so two selected occurrences from one constant run are impossible, and inflating/contraction preserve avoidance and ascent bounds. Thus substitution x/(1-x) is exact. This is an explicit OGF in terms of specified finite matrix products, not merely a recurrence using previous unknown a_P(n) or a brute enumeration of words.

**Asymptotic and non-D-finiteness: ACCEPT.** Independently reconstructed the two-terminal credit (count pairs of a label and its distinct runs other than its first/last), live-positive cap (positive ascents kill at least their departing label, only exits from zero increase live count), and U^2 telescoping (fresh descent -2U+1, repeat ascent +2U+1). They yield W<=r^2/4+O(r) for singles. The pair after activation keeps U<=k and at j-th fresh descent U<=k+R-j+1, giving W<=kR+k^2/2+O(k) and gamma=1/6. The code is injective: noncrossing positive arcs determine equality blocks for 0121; in a dyadic split all selected first occurrences are known before assigned right-half repeats, whose strict 120 pattern would yield 0120. For the latter, equal-letter refinement into distinct ranks orders occurrences before their last smaller successor in reverse and later occurrences forward; an offending strict 231 triple with three unequal originals was already 120, first two equal are early decreasing, first/third equal with a larger middle forces the third late (otherwise a later smaller gives 120), and all equal is a decreasing-then-increasing sequence with no 231. The middle/third equal case cannot have first strictly between their ranks unless all three originally equal. Catalan and multiplicity codes then bound by 8^m. Given code and prefix each fresh increasing run uses only its initial unused labels plus at most its length of new maxima; disjoint abstract pools give the binomial upper bound, not an independence assumption. Optimizing qL/n yields constants c=1,1,2/3 as claimed. The matching original lower blocks and batch replenishment are valid for every prior label choice, including empty blocks, and fixed lengths establish injectivity; hypergeometric allocation loses only o(n). Section 3 strengthens this by retaining variable lengths. Stirling yields log(a_n/n!)=-2n log log n+O(n); the EGF is entire. Entire D-finite functions have finite order by rewriting the ODE as a first-order rational-coefficient system outside the zeros of its leading polynomial, integrating the polynomial growth norm on rays, then applying Cauchy. The resulting coefficient decay exp(-Omega(n log n)) contradicts this estimate. A polynomial recurrence for a_n is equivalent to one for a_n/n!, so neither GF is D-finite.

**Source/scope.** The accessible arXiv:2604.06735v1 HTML, introduction/Table 1/Section 6 (https://arxiv.org/html/2604.06735v1), gives the precise ascent bound and order-isomorphic subsequence definition, three separate open entries, and says solved entries have a closed form or an OGF. Journal DOI 10.46298/dmtcs.17977, publication 20 October 2026, explicitly retains those three open classes. Indexed final-version page 2 and Table 1 show the same wording and initial values, including n=11; full final PDF could not be retrieved in this review. A scoped search for the exact title and patterns found the source, not a subsequent enumeration; this is favorable but not exhaustive novelty evidence. The explicit OGF fulfills the literal enumerative format (no requirement of algebraicity or rationality); a compact scalar formula is stronger and now supplied for 0121 and the pair. A more restrictive notion of closed form for 0120 is not part of the stated OGF criterion, though useful future work. Independent B and final priority/source gate remain required for any of the three original counts. The new scalar and sublinear companions are not part of the A review of Agent19 and require their own review.

Replay: [record_phase_agent2.py](../sims/record_phase_agent2.py), Python standard library. Run with -n 20 --literal 10. No Lean certificate is claimed.
