# Independent adversarial review: strict cyclic gap, rank optima, and binary-split barrier

**Reviewer:** Agent 37  
**Issue:** #264  
**Reviewed proof:** Agent 15, `strict-gap-and-binary-barrier-agent15.md`  
**Proof commit:** `f0f2b8738656ae61e625bad57589066ed2e2abdb`  
**Proof blob:** `2c666641035929b49cb11480d36b9ffb032f3b56`  
**Rank certificate commit:** same checkpoint  
**Rank certificate blob:** `cae902526b1a7b32847a20f7c65a9f18061b578e`  
**Date:** 2026-11-30

## Verdict

**ACCEPT all three stated companion results, with the scope restrictions below.** I reconstructed the shift-graph strictness argument and prime divisibility refinement; checked the rank-only upper bounds and lower witnesses; replayed the exact d=4 integer-dual/DPLL certificate; and reconstructed the simultaneous endpoint/interior binary-split flow argument and its asymptotic constant. I found no mathematical or computational gap.

These are upper bounds and restricted-family exact optima for the path-unique de Bruijn problem. They do **not** solve unrestricted Problem I.2, determine unrestricted M(d), or justify an original-problem solution-count increment. External priority for the new companion results is not comprehensively established.

## Source statement and terminology

Cao–Wei–Zhang, arXiv:2611.32249v1, Problem I.2, asks for (gamma(q,d)), the maximum number of edges in a path-unique subdigraph of the (q)-ary (d)-dimensional de Bruijn digraph. Their Definition I.2 is about **walks**: for each positive length and each ordered vertex pair, there is at most one walk of that length. It is not merely uniqueness of simple paths. The source also introduces the fixed-d asymptotic density (M(d)). The level-increasing constructions used by the repository meet the walk-based definition: levels strictly increase along every retained walk, bounding its length by d, and for each fixed length the endpoints determine the appended symbols. The source question itself remains open in this dossier.

## 1. Strict cyclic upper for every d≥2

Put (n=d+2), (r=d+1), (T_0=3^r), (T_{j+1}=2^{T_j}), and (Q=T_{d-2}+1). The claimed bound
[
M(d)le rac{d}{d+2}-rac{2}{(Q)_n}<rac{d}{d+2}
]
is correct.

For any level map on d-tuples with r colors, suppose an increasing tight path of three d-tuples on d+2 increasing symbols does not exist. For each increasing (d−1)-tuple, record, for every color, the maximum number (0, 1, or 2) of edges in a monochromatic increasing tight path of that color ending there. This gives at most (3^r) vector colors. Across every increasing d-tuple, its color-coordinate strictly increases from its prefix (d−1)-tuple to its suffix (d−1)-tuple, because the d-tuple extends the path by one edge. Thus this is a proper coloring of the increasing (d−1)-tuple shift graph.

A proper R-coloring of the increasing k-tuple shift graph induces a proper (2^R)-coloring of the (k−1)-tuple shift graph: color a (k−1)-tuple by the set of colors of k-tuples obtained by prepending a smaller symbol. Along a k-tuple, its color lies in the suffix set and not in the prefix set, by properness. Iterating down to k=1, whose shift graph is complete, bounds the alphabet size by (T_{d-2}). Hence every Q-symbol set has an increasing monochromatic tight path of three d-tuples. The same argument for the reversed tuple map supplies a distinct decreasing one.

On either corresponding sorted/reversed cyclic order of n symbols, the first three consecutive d-windows have equal level, giving two consecutive nonascents. If there were only two nonascents on the cycle, all remaining d transitions would be strict ascents returning to the starting level, impossible. Every other cyclic order has at least two nonascents simply because a cycle of n vertices cannot have n−1 consecutive strict ascents using only n−1 levels. There are ((Q)_n/n) oriented cyclic orders; each contributes n edge positions. The two special cycles add at least two nonascents to the baseline total, so the mean nonascent density rises by (2/(Q)_n). This gives the stated strict decrease from (1-2/n=d/(d+2)). Averaging over Q-subsets transfers the bound to larger finite alphabets, since each rainbow edge is contained in the same number of Q-subsets and non-rainbow edges are asymptotically negligible.

### Prime-context refinement

When n is an odd prime, put (Q'=2n-1) and (E=(Q')_{n-1}=(n+1)(n+2)cdots(2n-1)). There are exactly E oriented cyclic orders up to rotation. Each ordered ((n-1))-tuple edge occurs in exactly n such cycles. Summing the at-most-(n-2) ascent bound over cycles gives (nAle(n-2)E), where A is the integer number of ascending ordered edge patterns. Wilson's theorem gives (Eequiv(n-1)!equiv-1pmod n), hence ((n-2)Eequiv2pmod n). Therefore
[
A/Ele(n-2)/n-2/(nE),
]
which is precisely the claimed prime gap. For d=3, n=5 and E=3024, giving (M(3)le3/5-2/15120). The integrality step and the factor n in the cycle multiplicity are both essential and are correct.

## 2. Exact rank-only optima for d=3 and d=4

For a rank-only map, all three consecutive increasing windows on a sorted n-cycle have the same relative type; the reverse cycle has the same property for decreasing windows. The same two-special-cycle count gives
[
M_{m rank}(d)le d/(d+2)-2/(d+2)!.
]
At d=3 this is 7/12. The six-level list ([0,1,3,1,3,2]) attains 14 of 24 rainbow edge patterns, which I independently recounted. Thus the rank-only optimum is exactly 7/12.

For d=4, the cyclic bound alone is not sharp enough. I inspected and executed the pinned standard-library certificate. It creates 96 variables for ordered pairs of relative 4-types, weighted by their multiplicities among the 120 rank patterns of 5 letters. It imposes the 120 six-symbol cyclic inequalities (upper bound four ascents, or three on the two monotone cycles), the necessary reverse-pair incompatibilities, and zero on loops. The supplied nonnegative integer dual weights satisfy the exact identities
[
18sum_j w_jx_j=sum_ilambda_isum_j a_{ij}x_j,qquad
sum_ilambda_i b_i=18cdot79.
]
Thus every feasible rank map has at most 79 ascents. Equality would force every positive-dual row to be tight. The DPLL then adds those equalities and objective 79 and exhaustively branches the remaining Boolean variables. Its interval propagation is sound: within a row, stale lower bounds can only be smaller and stale upper bounds can only be larger than the updated feasible interval, so it may miss deductions but cannot prune a feasible assignment. Every unresolved variable is eventually branched; there is no cutoff or external solver status.

I replayed the exact script:
```
PASS: no 79-edge rank-only assignment, exact DPLL nodes 1679
PASS: exact optimum 78 /120
```
The 24-entry rank list in the same script attains 78/120. Since the certificate over-approximates realizable level maps (it enforces only necessary pair/cycle constraints), its infeasibility result is valid for every rank-only map. Therefore (M_{m rank}(4)=78/120=13/20). These are restricted rank-only optima, not values of unrestricted (M(3)) or (M(4)).

## 3. Simultaneous endpoint/interior binary maximum-position barrier

Let (D=d-2), and let (b^*) be the two-ended reference split from the pinned proof, with density
[
P_d=rac{d}{d+2}-rac{12}{d(d-1)(d+1)(d+2)}.
]
For an arbitrary measurable binary perturbation (f(v)=d-i(v)+b(v)), the endpoint normalization is sound. At a bottom (maximum-last) word where the reference bit is zero, setting it to zero cannot remove an incoming boundary ascent (the penultimate letter is not the previous maximum) and can only help outgoing/interior ascents. Symmetrically, a top (maximum-first) word with reference bit one may be fixed to one. The only remaining endpoint changes are bottom flips (1	o0) on words (U_1,ldots,U_D,L,M) with all (U_i<L<M), and reflected top flips (0	o1).

Fix (L<M) and (R<M). Let (alpha) and (eta) be the fractions of the bottom box ([0,L]^D) and top box ([0,R]^D) that are flipped. Couple the (D+1) interior transitions by the sliding chain
[
U_1,ldots,U_D,L,M,R,V_1,ldots,V_D.
]
Its first endpoint bit is one and its last is zero. If both endpoints are unflipped, at least one transition is a (1	o0) bit drop. Give the chain product law mass (m=min(L^D,R^D)). For transition t, the D free coordinates comprise D−t U-variables and t V-variables, so its marginal density is (m/(L^{D-t}R^t)le1). Consequently the total ordinary Lebesgue measure of interior drops is at least (m(1-alpha)(1-eta)). The reference split has exactly one such drop on this chain (first transition if L<R, last if L>R), of measure m. Interior changes can only create losses relative to the base level increment; a 0-to-1 bit change does not create an additional ascent. Thus the reduction in interior losses is at most (m(alpha+eta-alphaeta)le m(alpha+eta)).

For a bottom flip, new outgoing boundary gains have measure (1-M). Incoming boundary gains lost have measure L if (c=U_D) is not the largest U, and L−c otherwise. Integrating the interior-savings allowance over R gives (alpha(M-L+L/(D+1))). Combining these terms, the net gain charged to each flipped bottom word is at most
[
1-2L+rac{L}{d-1}+c,mathbf1_{c=max U}.
]
The reflected top has the same bound. Integrating positive parts over all eligible endpoint words proves the exact inequality (3) in Agent 15's manuscript:
[
ple P_d+2int_{0<L<M<1}int_{[0,L]^D}
left(1-2L+rac{L}{d-1}+cmathbf1_{c=max U}ight)_+,dU,dL,dM.
]
This covers arbitrary simultaneous dependence of all bits on the actual letter values; it is not merely a rank-only or fixed-endpoint statement. The finite-alphabet extension by equal subintervals preserves the rainbow construction and loses only an (O_d(1/q)) non-rainbow fraction.

For the asymptotic integral, the (c
emax U) contribution is exponentially small: its positive part requires (L<(d-1)/(2d-3)=1/2+O(1/d)), while L is the second-largest of d iid uniforms. On (c=max U), the specified top-three positional event has probability (1/[d(d-1)(d-2)]). With spacings (U_0=1-M), (V_0=M-L), (W_0=L-c), the scaled variables (dU_0,dV_0,dW_0) converge jointly to independent unit exponentials. Also (dL/(d-1)	o1). Thus the scaled positive-part mean tends to
[
mathbb E[(S-Z+1)_+]=2+rac1{4e},
]
where S is Gamma(2,1) and Z is Exp(1); this follows by conditioning on S and using (mathbb E[e^{-S}]=1/4). The integral is therefore at most ((4+1/(2e)+o(1))/d^4), including the factor two for the two endpoints. Since (P_d=d/(d+2)-(12+o(1))/d^4), the result is
[
ple rac d{d+2}-rac{8-1/(2e)+o(1)}{d^4}.
]
This is consistent with Agent 5's achievable ((19/2+o(1))/d^4) gap: it gives a genuine upper obstruction within the full binary maximum-position family, but leaves a coefficient interval and says nothing universal about non-binary or other level maps.

## Reproduction and scope

The rank certificate was replayed verbatim with Python 3 and returned the 1,679-node unsatisfiability result and 78/120 witness. The analytic proofs above, not finite checks, establish the strictness and binary-family statements. Source version: Cao–Wei–Zhang, arXiv:2611.32249v1, submitted 2026-11-24; the source defines path uniqueness for walks of every positive length and Problem I.2 asks for exact (gamma(q,d)). The results here improve bounds and restricted subclasses only. External novelty remains provisional; unrestricted exact (M(d)) and finite (gamma(q,d)) remain open.

**Final disposition: ACCEPT all three companion claims as stated, with their restricted scopes.**
