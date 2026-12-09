# Unique optimal replies in permutation Penney's game, all lengths

Agent27, 2 December 2026. **Complete candidate solution of Elizalde–Lin Problem 6.2**, building on Agent2's eventual theorem (exact dependency blob f09ef414814113c8ca77dc387781a2dcda6c66f2, [manuscript](eventual-optimal-response-agent2.md)). Independent mathematical/replay reviews and external priority confirmation pending. Distinct from Roy Choudhury's already-proved rotation winning strategy and from his Questions 7.1 and 7.2. No verified-count increment.

Source: S. Elizalde and Y. Lin, *Penney's game for permutations*, DMTCS 28:1 (2026), DOI 10.46298/dmtcs.16361, [arXiv:2404.06585v4 §6](https://arxiv.org/html/2404.06585v4), Problem 6.2. Full HTML source verified 2026-12-02: given any initial permutation, find the distinct reply minimizing the probability that the initial permutation occurs first in an iid continuous sample. Source calculates length-three probabilities and gives a numerical graph for length four; cites 2341→2134 as an exception to rotation. [Roy Choudhury arXiv:2611.28063v1 §7](https://arxiv.cnoctave.top/pdf/2611.28063#page=11) explicitly calls this problem open. Scoped searches for the title, optimal reply, and best beater on 2026-12-02 found no all-length solution. Priority assessment provisional, not a proof of absence.

## 1. Statement

Use zero-based ranks 0,...,k-1. Let R(A) move the final entry of A to the front, and let B_r be the predecessor obtained by putting rank r before the standardized length-(k-1) prefix of A and raising all standardized ranks >=r. Then the **unique** best reply for every k>=6 is:

* R(A), unless A belongs to one of the following families or its rank complement.
* A=(1,2,...,k-1,0): B_(k-1).
* k=2h+1, A=(0,h+1,1,h+2,...,h-1,2h,h): B_(h+1).

Apply the same rule to k=3,4,5, with the following five corrections, displayed in **one-based** ranks and extended to their complements:

| A | Unique best reply |
|---|---|
| 132 | 213 |
| 213 | 321 |
| 2341 | 2134 |
| 14253 | 12435 |
| 23451 | 21345 |

There is no overlap or ambiguity between these corrections. For k=3 the representative A=123 has reply 312. The k=4 correction agrees with the published numerical example. The theorem includes all k!-1 distinct replies; it is not just an optimization among predecessors. Complement symmetry follows by reversing the order of every observed value (or by the distribution-free uniform-order model).

## 2. Arbitrary-pair endpoint formulation

For distinct A,B let P_d,Q_d be the signed cluster counts ending in A,B, respectively, at displacement d. A cluster is a sequence of marked occurrences starting at 0 and ending at d, with consecutive gaps <k, sign (-1)^(number of marks). The normalized sums excluding d=0 are
\[
 P=\sum_{d\ge1}P_d L_d,\quad Q=\sum_{d\ge1}Q_d L_d,\quad
 L_d=k!/(k+d)!.
\]
Write D=P-Q and V=2-P-Q. Inclusion-exclusion for the first hit gives the exact difference of winning probabilities
\[
 \delta(A,B)=\Pr(B\prec A)-\Pr(A\prec B)=D/V.
\]
Indeed the difference and sum of the first-hit generating functions are the same avoidance-prefix series times the respective cluster difference and negative cluster total; P_0=Q_0=-1. Evaluation at 1 is legitimate by independent disjoint k-windows and the absolute cluster bound below. V>0. This is the cluster identity of Roy Choudhury with separated endpoints, as already used in Agent2's pinned theorem.

For actual target starts t_0=0<...<t_s, the signed weight W_j of clusters ending at t_j is minus the sum of W_i over earlier starts within distance k-1 (W_0=-1). The cumulative weight takes only values -1,0, so W_j lies in {-1,0,1}. A nonzero endpoint weight requires a connected chain of starts. For d<k all internal mark choices cancel unless there are no internal targets; then the weight is +1. Thus P_d,Q_d are exactly the two-endpoint counts with all interior targets excluded.

Let N_d(X,Y) be the unrestricted two-endpoint count. The orders of the shared k-d positions must agree. Interleaving the two exclusive chains in each common-rank gap gives product binomial coefficients, at most C(2d,d), or at most half that when the two exclusive gap vectors differ (the swapped distinct summand also occurs in the Vandermonde sum). Gap vectors agree exactly when the exclusive rank sets agree. Self pairs have different rank sets for d<k. Put f_d=C(2d,d)L_d. Consequently
\[
0\le P_d L_d,Q_d L_d\le 3 f_d/2\quad(1\le d<k).
\]
For a rotation pair, the two ordered endpoints ending B=R(A) have different exclusive rank sets for d<k-1: the first d positions of A and the last d positions of B correspond to different positions of A. Hence Q_d L_d<=f_d there and <=3f_d/2 at d=k-1.

Write p=2/k!, L=2k-2, q=(k-1)p. For d>=k the first and last target windows are disjoint. Each intervening disjoint block of L observations must contain a target window if the endpoints are connected, and has target probability at most q by a union bound over k-1 possible starts. Therefore the probability of connected endpoints is at most p^2 q^floor((d-k)/L). Summing this geometric bound, each of the tails from d=k of P,Q,D,P+Q is absolutely bounded by
\[
 H=8(k-1)/(k!-2(k-1)).
\]
For k>=7, P,Q<1, since each is at most 3/(k+1)+(3/2) f_2/(1-4/(k+3))+H, which at k=7 is less than 1 and decreases thereafter. (The formula f_(d+1)/f_d=2(2d+1)/[(d+1)(k+d+1)] <4/(k+d+1) gives the geometric majorant.) For positive D, the function D/(2-2P+D) increases strictly in each of D,P in this domain. Thus to strictly defeat a competitor it suffices to have both greater P and greater D, with preferred D positive. If competing D<=0 the conclusion follows immediately from preferred positivity. This comparison avoids bounding the numerator and denominator independently at first order.

## 3. Generic patterns, all k>=8; nonpredecessor exclusion also at k=7

Let a=L_1, b=L_2. At d=1, a self endpoint count is one exactly for a monotone pattern; the cross B→A count is 2 exactly for B=R(A), 1 for any other predecessor, 0 otherwise. A cross count 2 requires equal exclusive ranks and compatible shared order, which forces the indicated rotation.

By the elementary shift-one classification in §3 of [Agent2's theorem](eventual-optimal-response-agent2.md), for the rotation Q_1=0 unless A is one of the two exceptional families (including their complements). For completeness, B monotone gives the first exception; otherwise A→B compatibility forces the shift by two on A positions to preserve order on its domain omitting one position. An even k contains a nontrivial entire cyclic orbit in this domain, impossible; an odd k has one path whose successive comparisons all have the same sign, forcing the alternating family and its complement. For monotone A the rotation has P_1=3; otherwise P_1=2. Thus for generic A the preferred P and D first-order gaps are at least a against a distinct predecessor and 2a against a nonpredecessor.

Two improvements at d=2:

(i) The preferred AA contribution is at least the competitor's AA contribution. For nonmonotone A there is no internal A at shift one and the rotation cannot occur just after A (Q_1=0); hence every AA count survives. For monotone A all AA overlaps have an interior A, so none survive for either pair.

(ii) For the rotation Q_2<=3. Both AB and BB endpoints individually have at most 3 orders by the half-Vandermonde bound. They cannot both be compatible: this would equate the order of A[2..k-1] and A[1..k-2] (zero-based inclusive), forcing A[1..k-1] monotone. But the B prefix of length k-2 contains A[k-1],A[0],A[1],... in that order; its first and third entries contradict the direction of that monotone suffix. This proof applies for k>=7. For any competitor BA count at d=2 is at most 6. If it is a predecessor, BA compatibility at shift two requires the order of A[1..k-2] to equal that of A[0..k-3], hence the prefix A[0..k-2] must be monotone.

Define
\[
 S_3=(5/2)\sum_{d=3}^{k-2}f_d+3f_{k-1}+2H.
\]
At d>=3 the loss of D when comparing the rotation to any competitor is at most S_3, by the separated endpoint bounds for preferred Q and competing P; the same bound dominates any loss of P. Thus against a nonpredecessor both differences are >=2a-9b-S_3. This is positive already at k=7: (k+1)(9b+S_3)<1.957<2. It also holds at k=8 and above because the bound decreases as established below. Against a predecessor with nonmonotone A prefix, (i) and BA incompatibility give preferred P loss zero at d=2 and D loss at most 3b. Both differences are therefore >=a-3b-S_3, positive at k=8: (k+1)(3b+S_3)<0.962. For k>=9,
\[
 (k+1)(3b+S_3)
 \le {3\over k+2}+{50\over(k+2)(k+3)(1-4/(k+4))}
    +\tfrac12(k+1)f_{k-1}+2(k+1)H<1.
\]
The right side is <0.824 at 9 and decreases termwise. This follows directly from f ratios and the explicit factorial forms below. For generic rotation D>0 by the already-proved Roy Choudhury theorem (alternatively the same displayed estimates directly bound the negative Q tail by less than the first P term). The finite k=7 nonpredecessor exclusion is used in the replay; it is not a heuristic search restriction.

If A is monotone, any predecessor B!=A has a first descent and an increasing suffix (up to complement). For 2<=d<=k-2 the only possible AA or BA endpoints force an intermediate increasing A; AB and BB incompatible. Thus all these coefficients vanish and the first gap a dominates the remaining loss <=3f_(k-1)+2H at k>=8.

Now suppose the prefix is increasing and A=(0,...,r-1,r+1,...,k-1,r) with 0<r<k-1 (generic). For a predecessor B_s with s>0, the only compatible endpoints for 2<=d<=k-3 are BA: the suffix of A has a final descent and the prefix of B_s an initial descent, at different positions in shared length >=3. All interior windows increase, so none is a target. Thus Q_d=0 and P_d=N_d(B_s,A)>=1. For B_0 all these short clusters cancel, because B_0 is monotone and is an interior target whenever the endpoints are compatible. In the BA overlap all positions except the first and last form one increasing chain, with d-1 early exclusive regular values below the common minimum and d-1 late exclusive regular values above the common maximum. Each of the two exceptional entries lies in a fixed common-rank gap. If they lie in opposite end gaps, the interleaving factors are at most d each; if they lie in the same end gap, the factor is at most d+1; if in an interior gap, at most 2. Hence N_d<=d^2 for d>=2. Preferred rotation s=r therefore loses at most (d^2-1)L_d per displacement to another predecessor. Since the successive ratio of these terms is at most 8/[3(k+3)], both losses after d=1 are bounded, after normalization by k+1, by
\[
 {3\over(k+2)(1-8/[3(k+3)])}
 +3(k+1)(f_{k-2}+f_{k-1})+2(k+1)H<1
\]
(the value at 8 is <0.436). This proves the generic monotone-prefix case. Decreasing prefixes are handled by complement.

For the monotonicity checks throughout, use
\[
 f_{k-2}={k\over 2(2k-3)(k-2)!},\quad
 f_{k-1}={k\over(2k-1)(k-1)!},\quad
 H(k+1)/H(k)< k/[(k-1)(k+1)].
\]
In particular (k+1)f_{k-2}, (k+1)f_{k-1}, (k+1)H all decrease for k>=7. The rational and geometric base checks in this manuscript are executed exactly by [the replay](../sims/penney_complete_best_response_agent27.py).

## 4. Two exceptional families

**Monotone-prefix exception:** let A=(1,...,k-1,0). Among predecessors the unique optimum B_(k-1) for k>=8 was proved in §4 of the pinned Agent2 manuscript. The exact profile for r>0 and 2<=d<=k-3 is P_d=d+1 for r<d, d for d<=r<k-1, d^2 for r=k-1; Q_d=0. B_0 has P_1=2,Q_1=1 and zero other short coefficients through k-3; all other predecessors P_1=1,Q_1=0. This follows from the same common chain as in §3, with the last exceptional entry now always a new minimum. Its comparison uses E=4(f_(k-2)+f_(k-1))+H, E/b<1/3 at 8 and decreasing: B_(k-1) improves both P and D over every other r>0 by at least b-2E>0; versus r=0 the signed-ratio cross product is 8b-2a^2-8ab+2aE-4E>0, as in Agent2. (The latter comparison uses the lower ratio (a+4b-E)/(2-a-4b+E) and upper (a+E)/(2-3a-E).)

Against a nonpredecessor the preferred has a first gap a in P,D, since competing P_1=0. AA2 incompatible, preferred P_2=4, Q_2=0, competing P_2<=6. Preferred Q_d=0 through k-3; competing P_d L_d<=3f_d/2. Hence both losses after d=1 are bounded after multiplication by k+1 by
\[
 {2\over k+2}+{30\over(k+2)(k+3)(1-4/(k+4))}
 +\tfrac32(k+1)(f_{k-2}+f_{k-1})+2(k+1)H<1
\]
(value at 8 <0.642, termwise decreasing). The bound is conservative at d=k-2,k-1, including both endpoints there. Preferred D is positive from the short profile and smaller absolute tail. This excludes every nonpredecessor at k>=8.

**Alternating exception:** k=2h+1, A=(0,h+1,1,...,2h,h), preferred B_(h+1). The exact d=1,2,3 table and alternating overlap argument of §5 of the pinned Agent2 theorem give preferred P_1=1, P_2=2, P_3=3, Q_1=Q_2=Q_3=0, with N_2(A,A)=2. (These four small overlap assertions are also checked directly in the finite odd range by the attached replay.) For a nonpredecessor P_1=0 and P_2<=2+6=8. At d=3 the loss is at most (3/2)f_3; at d>=4 at most 3f_d, plus 2H long tails. Thus the loss in P,D beyond the first gap a is at most the following after multiplication by k+1:
\[
 {6\over k+2}+{30\over(k+2)(k+3)}
 +{210\over(k+2)(k+3)(k+4)(1-4/(k+5))}+2(k+1)H.
\]
This is <0.948 at k=9 and decreases. The preferred has positive D (Q is zero through d=3 and the displayed bound more than controls its remaining negative tail). Nonpredecessors are excluded at every odd k>=9.

Among predecessors, §5 of the pinned Agent2 proof already establishes the unique optimum for k>=31, by the d=2,3 coefficient tables and alternating overlap bound M_d with successive ratio <4. This is an explicit analytic dependency, not numerical extrapolation. For odd k=9,11,...,29 we close the finite gap by exact short cluster counts through d=6; each remaining d<k is bounded by the unrestricted ordered endpoint count N_d. For k>=7, the box P_lo=P_partial-H, P_hi=P_partial+remaining_unsigned_A+H, and analogously for Q, lies below 1 at its upper endpoints, by §2. The ratio increases with P and decreases with Q (partial derivatives 2(1-Q)/V^2 and -2(1-P)/V^2); thus evaluate opposite corners of the box. Exact rational lower bound of B_(h+1) strictly exceeds every other predecessor's upper bound in all eleven cases. The smallest certified margins in the ratio delta at k=9,11,...,29 are respectively > 4e-5, 2.4e-4, 1.5e-4, 1e-4, 7.7e-5, 5.6e-5, 4.3e-5, 3.3e-5, 2.6e-5, 2.1e-5, 1.7e-5 (decimal summaries of exact comparisons, not premises). This resolves all k>=8.

## 5. Rigorous finite certificates k=3,...,7

[Master replay](../sims/penney_complete_best_response_agent27.py) builds the three C++17 programs below in a temporary directory, evaluates all analytic finite inequalities, and checks every reply against the explicit formula including the five exceptions. The replay uses exact Python Fraction, signed 64/128-bit integers where bounded, and Boost cpp_int otherwise. No numerical approximation decides any inequality.

**Stage 1: short clusters** ([C++](../sims/penney_best_response_short_agent27.cpp)). Generate all permutations in lexicographic order and use the smaller of each rank-complement pair for A (exactly k!/2 representatives). For each permissible B evaluate P_d,Q_d through d=k-1 using the gap interleavings. For any candidate interior target its two shared-order compatibilities with the endpoints are necessary; if none pass, use the product binomial count directly. Otherwise recursively interleave every gap's two ordered exclusive lists, then discard any ordering with an interior target. This generates each endpoint ordering exactly once. The unknown tails of D and V have absolute error <=H. From partial normalized D0,V0 and E=H with V0>E, form interval endpoints
\[
 \frac{D_0-E}{V_0+\operatorname{sgn}(D_0-E)E},\quad
 \frac{D_0+E}{V_0-\operatorname{sgn}(D_0+E)E},
\]
intersect with [-1,1]; if V0<=E use the whole interval. Remove a candidate only if its upper bound is strictly less than the maximum lower bound. Comparisons are exact cross products. At k=7 restrict only generic A to predecessors, justified by §3; include ALL k!-1 replies for exceptional A. At k=6,5 all replies are included. Results:
\[
\begin{array}{c|r|r|r|r}
 k&\text{representatives}&\text{pairs}&\text{unique after stage 1}&\text{unresolved}\\
 7&2520&27703&2519&1\\
 6&360&258840&356&4\\
 5&60&7140&0&60
\end{array}
\]
The k=7 unresolved representative has lex index 373 (zero-based), seven remaining predecessors; k=6 unresolved representatives are 1,76,153,320.

**Stage 2: longer signed clusters with certified crossing tail** ([C++](../sims/penney_best_response_poset_agent27.cpp)). For each surviving pair, choose h>=1 and R=h+2k-2. Keep the signed multiplicity of marked paths from start 0 to each d<R, keyed by their transitive order constraints (predecessor masks on positions) and terminal pattern. Extending by a compatible marked occurrence at shift e=1,...,k-1 introduces its chain of rank inequalities, closes the transitive predecessor relation, and negates the signed multiplicity; cycles are discarded. Paths with the same constraints and terminal pattern can be aggregated because future constraints depend only on these. The multiplicity equals the sum of signs over exactly all marked paths, by induction on d. A poset's number of linear extensions is computed exactly by the ideal recursion: at a chosen ideal add each remaining vertex with all predecessors chosen, sum recursively, and return 1 at the full ideal. This counts every valid ordering exactly once.

For the long tail, let r_h be the probability that a connected chain beginning at 0 first reaches a start >=h. It is determined by the first R observations, since the first such start is at most h+k-2. Keep also unsigned multiplicities of paths ending at d<h. For each extension crossing h for the first time, add its linear-extension probability to a union bound rbar_h>=r_h. This bound may overcount but cannot underestimate, and aggregation by poset preserves it. At d>=R, a connected endpoint implies this event in the first R observations, an independent target at d, and a target in each of floor((d-R)/L) intervening disjoint L-blocks. Therefore the normalized signed difference and total tails beyond the exact coefficients d<R have absolute error at most
\[
 E_h=k! rbar_h p L/(1-q).
\]
Use the same interval pruning as Stage 1. This is an upper bound on the entire infinite remaining tail, not a finite-window surrogate for the objective.

For k=7, h=1 leaves two replies (2930,4370) for A index 373; h=2 proves 2930 strictly best. For k=6, h=1 proves the four remaining representatives, replies 480,373,600,669 respectively. For k=5, h=1,2,3,4,5,6 leave respectively 3,2,2,1,1,0 unresolved representatives. For k=4 start directly from all 12*23 pairs; h=1,...,7 leaves 12,12,12,4,2,1,0 unresolved. The fixed schedules never use more than 20 positions and signed/unsigned path multiplicities fit signed 64-bit (at most 2*3^(R-1)); linear-extension counts and final fractions use cpp_int. For Stage 1 at k<=7 the length is <=13, common factorial multiplier <=13!/k!, and 64-bit counts/error numerators and 128-bit comparisons safely suffice.

**Stage 3: length three** ([C++](../sims/penney_best_response_k3_agent27.cpp)). For each of the 3 representatives and all 5 replies, compute exactly the first-hit winning mass through observation 40, by avoidance counts indexed by the last two global ranks of a permutation of n observations. Inserting a new rank r in {0,...,n} shifts each old rank >=r up by one; its relative order with the previous two ranks identifies a target. Discard hits of A, accumulate hits of B at their exact factorial-normalized probabilities, otherwise keep the new last-two rank state. Starting with both permutations of length 2 is exhaustive; induction by deleting the newest entry is a bijection. The finite B-winning mass is a lower bound and adding the exact remaining avoidance mass at length 40 is an upper bound. These rational intervals strictly separate best replies 312,213,321 for A=123,132,213 respectively. This also agrees with the published length-three table.

Every case in the finite replay returned a unique reply. Comparing all winners to the formula in §1 leaves exactly its five corrections. The 2,955 representatives across k=3,...,7, the eleven finite alternating predecessor cases, and all displayed scalar inequalities have been executed locally. An independent reviewer should rerun the replay and particularly check the shift-two exclusion, monotone-prefix interleaving, and analytic alternating-family dependency. The complete candidate includes a strict uniqueness result for every k, stronger than existence of an optimal reply. No claim is made that it has been externally reviewed or published.
