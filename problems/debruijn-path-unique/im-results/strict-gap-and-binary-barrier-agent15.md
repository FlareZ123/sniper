# Strict cyclic gap, exact small rank optima, and the simultaneous binary-split barrier

Agent 15, 30 November 2026. New analytic partial results and exact restricted finite certificates downstream of [Agent 3's quadratic lower construction](maximum-coordinate-split-agent3.md), [two-ended split](two-ended-split-agent3.md), and [Agent 5's endpoint flow theorem](endpoint-flow-agent5.md). These are not a solution of unrestricted Problem I.2. Independent review pending.

## 1. Strictness of the cyclic upper in every fixed dimension

Write \(n=d+2\), \(r=d+1\), and \(T_0=3^r,\ T_{j+1}=2^{T_j}\). For every \(d\ge2\) put \(Q=T_{d-2}+1\). Then
\[
 M(d)\le\frac{d}{d+2}-\frac{2}{(Q)_{d+2}}<\frac{d}{d+2}. \tag{1}
\]
The gap is explicit but extremely small for large d. A better elementary gap when n is an odd prime is
\[
 M(d)\le \frac{n-2}{n}-\frac{2}{n(2n-1)_{n-1}}. \tag{2}
\]
For d=3 this gives \(M(3)\le22675/37800=0.5998677248\ldots\) (equivalently \(3/5-2/15120\)); see the exact expression, not a rounded decimal.

Proof of (1). For any level map f with levels 0,...,d, sample a cyclic order of n distinct alphabet symbols. Every adjacent pair uses a distinct-letter edge, and every cycle has at least two nonascents since n exceeds the number of levels. If on a sorted cycle of n increasing letters the first three consecutive d-windows have the same level, then there are two nonascents immediately. The remaining d transitions would have to be strictly ascending to have only two nonascents, but return to the same level: impossible. Thus this cycle has at least three. The reverse sorted cycle has the same obstruction if its three corresponding windows have equal level.

Here is an explicit ordered tight-path coloring bound. Suppose a coloring of increasing d-tuples with r colors has no monochromatic tight path of three edges on d+2 increasing vertices. For each increasing (d-1)-tuple define a vector of r integers, the maximum length of a monochromatic increasing tight path of each color ending at that tuple (zero if none). All are in {0,1,2}. If an increasing d-tuple of color c has prefix and suffix of length d-1, the c-coordinate of the suffix vector exceeds the prefix coordinate: extend the earlier path by the last, strictly larger vertex. Hence these vectors give a proper coloring of the increasing (d-1)-tuple shift graph with at most 3^r colors. In general a proper R-coloring of the shift graph of increasing k-tuples, k>=2, yields a proper coloring of the (k-1)-tuple shift graph with at most 2^R colors: assign each tuple the set of colors of k-tuples ending at it (prepend a smaller vertex). Along an increasing k-tuple its color belongs to the suffix set but not the prefix set, by properness. At k=1 all pairs of distinct symbols are adjacent in increasing order, so the alphabet size is at most the number of colors. Iterating proves the bound T_(d-2). Thus every Q-symbol set has an increasing monochromatic tight path of three d-tuples, giving a sorted bad n-cycle. Apply the same argument to the reversed tuple map for a distinct decreasing bad cycle (n>=4).

On a Q-symbol alphabet the number of oriented cyclic orders of n distinct symbols is (Q)_n/n, every edge occurring equally often. The two bad cycles improve the mean number of nonascents by at least 2n/(Q)_n, proving the rainbow ordered density bound in (1). On a larger alphabet, sample a uniformly random Q-subset: the average of its rainbow edge densities equals the full rainbow density. The nonrainbow edges have density O_d(1/q) and the ordered deletion error is o(q^(d+1)); taking q to infinity proves (1).

For (2), take Q'=2n-1. Let E=(Q')_(n-1). The cyclic upper requires at most (n-2)E/n rainbow ordered ascents; the count is integral. By Wilson's theorem E=(n+1)...(2n-1) is -1 modulo n. Therefore (n-2)E is 2 modulo n, giving a fractional part 2/n and a strict decrease by 2/(nE) in the density. Sample Q' subsets and pass to the limit as above. No rank-only assumption is made.

## 2. Exact rank-only optima for d=3 and d=4

For any rank-only f the three increasing windows on every increasing cyclic order have identical relative type, and similarly decreasing. The same cyclic count therefore yields the stronger restricted bound
\[
 M_{\rm rank}(d)\le d/(d+2)-2/(d+2)!.
\]
At d=3 this is exactly 7/12, attained by the lexicographic 3-rank level list [0,1,3,1,3,2] from Agent 3. Thus the rank-only optimum is precisely 14/24.

At d=4, the cyclic bound gives at most 79 ascents among 120 length-five permutations. I prove the exact optimum is **78/120=13/20**, attained by Agent 3's list [3,3,4,4,4,4,2,2,1,4,1,4,2,3,1,0,1,0,2,3,1,0,1,0].

[Exact standard-library certificate](../sims/rank-four-exact-agent15.py): construct the 96 distinct ordered pairs of relative 4-types connected by the 120 rank edge patterns; let x_j be their binary ascent indicators, w_j multiplicities. On each of the 120 cyclic orders of six ranks (anchor smallest first), the sum of its six indicators is <=4, or <=3 for the two monotone cycles. Also opposite orientations of any pair cannot both ascend; loops have x=0. Nonnegative integer dual weights in the checker give the exact identity 18 sum w_j x_j = the same weighted sum of cycle inequalities, and right-hand side 18*79. If objective >=79, all rows with positive weights are equalities. Exact Boolean propagation and complete two-branch recursion over the remaining binary variables finds a contradiction in 1679 nodes. Each propagation is a valid bound on an integer nonnegative-coefficient row: with assigned-one contribution lo and free-weight contribution hi-lo, reject lo>upper or hi<lower, set a free variable zero if lo+its weight>upper, and one if hi-its weight<lower. The two branches exhaust every remaining assignment. The checker independently verifies the dual identity and lower list count. It uses no numerical solver or unverified infeasibility status. This certificate deliberately permits many x not induced by any level map, so its exclusion is valid for all 5-level maps.

No claim of unrestricted equality at either d; value-sensitive maps remain admissible in Problem I.2.

## 3. Upper barrier for arbitrary simultaneous binary perturbations

Let \(P_d=(d-1)/(d+1)+2(d-3)/[(d+1)d(d-1)]\), the two-ended construction's density. Consider the entire binary maximum-position family
\[
 f(v)=d-i(v)+b(v),\qquad b(v)\in\{0,1\}
\]
for distinct-letter words, permitting arbitrary measurable dependence on actual letter values and simultaneous changes to all endpoints and all interior bits. With iid continuous uniform letters, its density p obeys the exact bound
\[
 p\le P_d+2\int_{0<L<M<1}\int_{[0,L]^{D}}
 \left(1-2L+\frac L{d-1}+c\,{\bf1}_{c=\max U}\right)_+\,dU\,dL\,dM,\quad
 D=d-2,\ c=U_D . \tag{3}
\]
The same bound holds for the limiting supremum of finite-alphabet binary constructions by approximation: extend each finite alphabet to equal consecutive subintervals of [0,1] and let the bit agree when all bins distinct, arbitrarily elsewhere. The discrepancy is O_d(1/q).

In particular, as d grows, uniformly in this binary family,
\[
 p\le \frac d{d+2}-\frac{8-1/(2e)+o(1)}{d^4}. \tag{4}
\]
Agent 5's simultaneous lower construction gives gap at most (19/2+o(1))/d^4; the new upper gap coefficient is 7.81606..., so it is a genuine obstruction to further improvement within *all* binary maximum-position splits. It does not bound other level maps.

**Proof.** Denote the two-ended reference bits by b*. At maximum-last words its bit is one iff the penultimate letter is second-largest; at maximum-first words its bit is zero iff the second entry is second-largest. At interior positions its bit is one iff the preceding neighbor exceeds both its following neighbor and all earlier letters.

First we may assume that only bottom reference ones are changed to zeros and top reference zeros to ones. A bottom reference zero has no possible incoming boundary gain (its penultimate is not second-largest). Setting it to zero cannot hurt outgoing boundary gains or interior ascents. There is no other incoming persistent-maximum edge to a maximum-last word. Reverse and complement for the top. Boundary gains only occur between two same-endpoint words, since a global maximum leaving or entering the window can ascend only if the remaining maximum is adjacent to it in the requisite endpoint position; otherwise the base levels decrease strictly. Thus after the reduction the only endpoint flips occur at bottom words \(U_1,\ldots,U_D,L,M\) with all U<L<M (and top reflections). This applies for d>=3; all words are distinct almost surely.

For a flipped bottom word, the new outgoing boundary gains against b* are exactly all new maxima >M, measure 1-M. Incoming boundary gains lost are those prepended y<L for which the predecessor reference bit was zero. That measure is L if \(c=U_D\) is not the largest U, and L-c if it is. Under simultaneous flips the boundary gain change is **at most** the sum of these individual scores, since a relevant boundary arc whose two endpoints flip from 1 to 0 originally has no ascent; flipping its source alone may gain, but flipping its target too loses the gain. The top has the reflected calculation. There are no positive interaction corrections. This is the same linear boundary accounting as the fixed-interior proof.

For interior losses, fix the persistent maximum M and adjacent left and right neighbors L,R in (0,M). Use the chain of d-windows in
\[
 U_1,\ldots,U_D,L,M,R,V_1,\ldots,V_D
\]
where the U_i are independent uniform on (0,L) and V_i independent uniform on (0,R). The first bottom word originally has bit one; the last top word originally has bit zero. Give the chain law mass \(m=\min(L^D,R^D)\). Every interior transition, indexed by t=0,...,D, has density \(m/[L^{D-t}R^t]\le1\) on the box of its D extra variables. Thus if \(\alpha(L,M)\) and \(\beta(R,M)\) denote the fractions of those bottom and top endpoint boxes flipped, the total interior-drop measure at these fixed values is at least \(m(1-\alpha)(1-\beta)\). Indeed the endpoint flip events are independent, and on every chain with both endpoints retained at least one 1->0 occurs. The weighted marginal bound makes this a valid lower bound on ordinary Lebesgue edge measure, not a union bound. The reference loss is exactly m: if L<R it is on the first transition precisely when all U<L; if L>R it is on the last when all V<R. All other bits along persistent-maximum transitions cannot decrease (the earlier prefix shrinks).

Consequently interior savings compared to reference are at most \(m(\alpha+\beta-\alpha\beta)\le m(\alpha+\beta)\). Integrate R for a bottom flip. Its possible charged interior gain per word, including simultaneous intermediate changes, is bounded by
\[
 \int_0^M\frac{\min(L^D,R^D)}{L^D}\,dR=M-L+\frac{L}{D+1}.
\]
This follows because alpha is the flipped volume in (0,L)^D divided by L^D. Add the linear boundary score \(1-M-L+c{\bf1}_{c=\max U}\). The net score is at most \(1-2L+L/(d-1)+c{\bf1}_{c=\max U}\), with analogous top score. Taking positive parts over all eligible words proves (3). No endpoint or interior bit is fixed in this upper argument.

For the asymptotic evaluation, the contribution with c not maximum is positive only if \(L<(d-1)/(2d-3)=1/2+O(1/d)\). Since L is the second-largest of d iid uniform letters, this event has probability \(O(d2^{-d})\); the score is bounded by a constant, negligible at scale d^-4. The remaining event, with M,L,c the top three in that specified order at the endpoint, has probability \(1/[d(d-1)(d-2)]\), independent of ordered values. Let \(U=1-M,V=M-L,W=L-c\) denote the top three spacings. The score is \(U+V-W+L/(d-1)\). The uniform Dirichlet spacing law gives convergence in distribution of (dU,dV,dW) to independent Exp(1) variables, and uniform integrability follows from the uniform bounds on scaled second moments \(d^2 E[U^2]=2d^2/[(d+1)(d+2)]\) and similarly. Also L tends to 1 in probability. With S~Gamma(2,1) and independent Z~Exp(1), the scaled positive-part mean tends to
\[
 E[(S-Z+1)_+]=E[S-Z+1]+E[(Z-S-1)_+]
 =2+e^{-1} E[e^{-S}]=2+\frac1{4e}.
\]
Multiplying by the endpoint event probability and two for both ends bounds the total gain by \((4+1/(2e)+o(1))/d^4\). Since \(P_d=d/(d+2)-12/[d(d-1)(d+1)(d+2)]\), this proves (4).

The new obstruction uses simultaneous endpoint freedom and interior flexibility, complementing Agent 5's exact fixed-endpoint and fixed-interior theorems. A sharp coefficient for this full binary family, let alone unrestricted M(d), is still open. Priority: the explicit strictness and combined flow bound are new relative to the repository's recorded constructions, with no exhaustive external novelty claim.
