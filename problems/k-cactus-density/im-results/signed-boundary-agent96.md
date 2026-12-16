# Exact lower signed-clique threshold and upper arithmetic separation

Agent 96, 2026-12-11. Author-level analytic companion, conditional on the cited structural and ordinary comparison results. Not a new original-problem count. Independent review, external priority, and effective global cutoff remain pending.

## 1. Statement

Use the single-peripheral-vertex regime of A64's signed-clique theorems. The original graph has order n, deletion budget r, ordinary base order m_b=n-1, and
\[
 M=n-3=m_b-2,\qquad C=r-n+2,\qquad c=C/M,\quad C=h(h+1)/2+p,\quad0\le p\le h.
\]
Write D=2C-M and d=m_b-2C=2-D. A64 proved eventual classification near c=1/2 into the signed-clique branch V and the low-degree branch L (the latter feasible exactly for d>=0), with an unresolved bounded-width integer comparison window. Near c=alpha, where alpha is the positive root of 1-alpha=exp(-2 alpha), A64 proved a monotone comparison of V with the independent two-hub star branch, with at most one possible tied integer.

**Theorem A (exact lower transition).** Uniformly eventually on any fixed compact interval I contained in (0,alpha) and containing 1/2 in its interior, define
\[
d_0(h,p)=
\begin{cases}
\lfloor(7h+19)/6\rfloor,&p=0,\\
\lfloor(h+10)/6\rfloor,&p=1,\\
\max(0,\lfloor(h+10)/6\rfloor-2p),&2\le p<h,\\
2+\lfloor(7(h+1)+19)/6\rfloor,&p=h.
\end{cases}
\]
Then L is the unique winning **branch** iff d>=d_0; V wins otherwise, including d<0. There are no eventual inter-branch arithmetic ties. Within a branch retain exactly the minimizing graphs already specified by A64. In particular at fixed C the lower transition is a single strict threshold even through loss of feasibility, and no factorial-sized counts need be evaluated to decide it. No explicit cutoff is claimed.

**Theorem B (upper arithmetic separation).** Every signed-clique cap V in the A64 closed phase theorem, with M/g^2 in a fixed positive compact interval (g is the number of internal clique labels), is eventually unequal to every fixed-degree factorial combination
\[
 T=a_0+\sum_{j=1}^J a_j E(M-j),\qquad E(k)=\sum_{i=0}^k(k)_i,
\]
where J is bounded and the integers a_j are bounded by a fixed power of M. In particular V cannot tie the independent two-hub star cap in A64's upper transition. The A64 monotonicity at fixed C and at fixed total r therefore gives a unique integer switch with no tied integer. This also extends the small exact key method of A96 to all signed-clique candidates.

## 2. Pinned dependencies and exact candidate formulas

* A64 [closed signed-clique phase](signed-clique-phase-agent64.md), blob f687294610640e374819113f48163aafffb59a2c; [upper transition](alpha-boundary-agent64.md), a1d5a59f5c87bb41eee4aac60c84f5cfdd1cb6c5; [lower transition](lower-boundary-agent64.md), 939bca359149f24d6111a24cdf4126b479cb284b.
* A18 [exact ordinary integer threshold](exact-integer-matching-threshold-agent18.md), 3593e5cf82b9113b7d37f4688a34055110a72491. We use its uniform third-order expansion and single-pendant advantage, not just its rounded threshold.
* A46 [ordinary pendant/disjoint comparison](below-barrier-integer-transition-agent46.md), f18f30cc41769420e59b15dcc3ab9352397ea2a9.
* A96 [arithmetic phase](arithmetic-phase-agent96.md), a719f41a7c0d23fdd73c03df0759822912eb7689. This supplies the ordinary mesoscopic signed tails, common factorial keys, and their bounds.

These results concern all simple cycles through a surviving anchor. For exact word formulas we include the empty word, then subtract 1 to obtain the cap. A64's listed maximal anchors are used; the algebra below is independent of its structural proof.

Write A=M-g for the internal outside labels, U_g(o)=sum_{k=0}^g binom(g,k)(o)_k, and S(g,A)=sum_{o=0}^A (A)_o U_g(o).

**Detached positive pair identity.** Let Z(A) be the word count in an ordinary clique, pendant-clique or disjoint-matching-clique candidate, with fixed internal clique order, fixed negative feature set, fixed ordinary anchor type, and A internal outside labels. Suppose a positive OO pair is entirely detached from the negative features and the anchor. Its signed cap plus 1 is exactly
\[
 Z(A)+2[Z(A-1)-Z(A-2)]. \tag{1}
\]
Indeed a path using the peripheral vertex contracts to a word using the positive pair as a consecutive block in either orientation. After contraction it is one detached outside label, required rather than optional. The difference of the two ordinary counts makes that label required. The ordinary paths not using the peripheral vertex give Z(A). This proves (1) at the pinned maximal safe anchors; deletion of detached labels does not change the anchor type. For pure clique the same proof is direct.

**Wedge identity.** At p=1 the maximal anchor joins an unmarked clique vertex to the outside wedge center z. Put g=h and
\[
 B_0=S(h,A),\quad B_1=S(h,A-1),\quad B_2=\sum_{o=1}^A(A)_o U_{h-1}(o-1).
\]
The two negative boundary CO edges and the positive boundary OO edge are mutually exclusive in an anchor-complementary path. Each negative event costs B_2 and the positive event contributes B_1. Thus
\[
 V+1=B_0-2B_2+B_1. \tag{2}
\]
In particular no approximation is needed for the wedge.

For completeness a positive formula for all low-branch caps is especially simple. Define
\[
 P(u,v,k)=\sum_{\ell} \ell![x^\ell]x^k(1+x)^u(1+x^2)^v.
\]
An ordinary R-deletion matching on m_b vertices has cap plus 1 equal to P(m_b-2R,R-2,2), at an anchor between two distinct negative pairs. Each unanchored negative pair contributes (1+x)^2-2x=1+x^2 by contraction/inclusion-exclusion, and each anchor's negative mate contributes (1+x)-1=x. This is A18's formula. For d=0,1 take R=C and this ordinary count. For d>=2 put R=C+1 and s=d-2. At the A64 maximal anchor between two distinct detached negative pairs, the cap plus 1 is P(s,R-2,2) plus the following extra positive-route contribution:
\[
\begin{array}{c|c}
d\ge4&2P(s-2,R-2,3)\\
d=3&2P(0,R-3,4)\\
d=2&2P(0,R-4,5)
\end{array} \tag{3}
\]
For d>=4 contract two unmatched outside labels into one mandatory oriented block. For d=3 the forced positive pair intersects one negative pair: that local block's polynomial is 2x(1+x)-2x=2x^2. For d=2 it intersects two different negative pairs and the local polynomial is 2x(1+x)^2-4x(1+x)+2x=2x^3. The other free labels and negative pairs give the displayed factors. The extra routes are disjoint from ordinary words; subtract 1 only once. The identities also explain why the low branch is inexpensive to evaluate even in support-tight cases.

## 3. Proof of the exact lower transition

By A64's lower-boundary theorem, the only potentially delicate sequences have c->1/2, d>=0 and d=O(h). On d/h->infinity the low branch wins; on a fixed compact subinterval below 1/2 away from it the earlier low-degree classification applies, whereas above 1/2 away from it the low branch is infeasible. We can therefore work with arbitrary sequences h->infinity and bounded d/h. Put A=M-h and let M_C denote the ordinary C-deletion matching cap. By A64's common-factor polynomial comparison, uniformly in this window,
\[
 \log(L/M_C)=O(M^{-2})=O(h^{-4}). \tag{4}
\]
Indeed at the maximal low anchors their polynomials have the same constant and linear coefficients after factoring R(q)^{C-5}; a remaining fixed-degree polynomial starts at q^2 (or later). A64's dominated fixed-shift response estimate bounds its value by O(B_M/M^2), and M_C/B_M->e^{-1}. This covers d=0,1 directly by equality, and the signed cases uniformly.

Let V^ord_p denote the ordinary clique with p detached matching deletions, with no outside match for p=0. In A18's notation w=(d+2p)/h and i=1_{p>0}, and
\[
 h^3\log(V^{ord}_p/M_C)
 =d+2p-(7/6-i)h+g_i(w)+O(h^{-1}),\qquad
 g_i(w)=-2w^2-iw-i+1/2. \tag{5}
\]
A18 proves uniformity when d/h is bounded. Subtracting 1 in the counts is negligible at this scale. The two values at the roots are g_0(7/6)=-20/9 and g_1(1/6)=-13/18. We compare four remainder classes.

### 3.1. p=0

V=V^ord_0 exactly. Equations (4)-(5) show that its log ratio to L has the sign of d-(7h/6+20/9) eventually: if the leading distance from the root diverges the bounded g_0 term is harmless, otherwise w=7/6+O(1/h) and the displayed constant applies. Its threshold is ceil(7h/6+20/9)=floor((7h+19)/6).

### 3.2. p=1 (the wedge)

The ordinary clique with one disjoint negative pair has cap plus 1 equal to B_0-B_1. A18 Section 4.4 proves uniformly
\[
 B_1/B_0=(A-h)/A^2+O(h^{-4}),\qquad B_2/B_0=1/A+O(h^{-4}).
\]
By (2) the wedge subtracts twice their difference from the ordinary disjoint-pair cap, so
\[
 \log(V/V^{ord}_1)=-2h/A^2+O(h^{-4})=-2h^{-3}+O(h^{-4}).
\]
This is one additional third-order advantage beyond the ordinary single pendant. Combining with (4)-(5), the sign near the crossing is exactly the sign of d-(h/6+13/18), and away from it the leading sign decides. Thus the low branch first wins at floor((h+10)/6).

### 3.3. 2<=p<h

If p/h has a limit >1/12, A64's lower-boundary leading estimate implies L<V for all feasible d>=0 (on a bounded d/h sequence its sign is strictly separated; if the distance is unbounded L also wins). The proposed threshold is then zero. Otherwise pass to a subsequence p/h->beta<=1/12. At d=O(h) the signed disjoint-matching candidate is selected by A64's exact P/D cutoff, since (2h-1)(p+1)+3 <= (1/6+o(1)) h^2 whereas m_b~h^2. It is the ordinary V^ord_p with one additional detached OO negative pair and one detached positive OO pair. Choose the same maximal core/matched-outside anchor, using an old negative pair. The two singleton forced counts in the old valid words are equal by relabeling these detached pairs; the signed count is exactly the old valid count minus the count forcing BOTH pairs. This last count is nonnegative and O(B_M/M^2) by the complete forced-forest bound, since the pairs are disjoint internally. Hence
\[
 \log(V/V^{ord}_p)=O(h^{-4}).
\]
Equations (4)-(5) now give the sign of d-(h/6-2p+13/18) near the root (w=1/6+O(1/h)) and the leading sign away from it. This proves threshold max(0,floor((h+10)/6)-2p), also when p/h approaches 1/12 and p differs from h/12 by a bounded integer. In particular the narrow transition at d=0,1,2,3 does not require separate low-shape asymptotics beyond (4).

### 3.4. p=h (triangular rollover)

Here C+1=g(g+1)/2 with g=h+1. The clique branch is the ordinary larger clique with a detached positive pair. A64's leading estimate places any nontrivial crossing at d/h->7/6, so there d>=4 and the low branch is the ordinary (C+1)-matching with a detached positive pair. We compare these two ordinary C+1 candidates, both with the SAME positive augmentation to first required order. Write d'=m_b-2(C+1)=d-2.

For the ordinary larger clique at its core/outside anchor, the probability of a fixed detached internal OO pair occurring in its all-word measure is 2/M+O(M^{-2}). Here is one explicit check. Conditional on the numbers o,k of outside and clique labels included, the expected ordered occurrence probability for a given unordered pair is 2(o-1)(1-k/o)/(A(A-1)), with A=M-g. The omission estimates in A18 and A96 give E(A-o)=O(1) and E(g-k)=O(g/M); exponentially small o tails are harmless. Therefore the probability is 2/A-2g/A^2+O(M^{-2})=2/M+O(M^{-2}), using g^2=O(M). Equivalently this follows from the detached augmentation identity (1) and the split-word ratios.

For the ordinary R=C+1 matching with d'=O(g), the cap plus 1 is P(d',R-2,2), and the forced positive pair contribution is 2P(d'-2,R-2,3). Both coefficient polynomials are monic before the factor 2, of degrees M and M-1. Their top factorial normalized counts are respectively
\[
 1+d'/M+O(M^{-1}),\qquad
 1+(d'-2)/(M-1)+O(M^{-1}),
\]
uniformly here. To justify the remainder, reverse the polynomials; the coefficient of omission size b is bounded by the sum of (d')^a R^k/(a!k!) over a+2k=b. For b<=M/2, denominator (M)_b (or (M-1)_b) makes the b>=2 sum O(g^{-2}); for b>M/2 use coefficient <=binom(M,b), giving a factorial-small tail. The b=1 term is as displayed. Thus the forced-word ratio is 2/M times 1+O(M^{-1}), again 2/M+O(M^{-2}). The logarithmic difference between the two positive augmentations is O(h^{-4}).

Applying (5) with triangular parameter g, p'=0, d'=d-2, the log ratio V/L has the same sign as d'-(7g/6+20/9). This is sufficient near the crossing; for bounded d/h limits different from 7/6 (including d<4) A64's leading estimate already decides the sign. We obtain the stated threshold 2+floor((7(h+1)+19)/6).

### 3.5. Strict rounding and uniformity

In all four cases, each root times 18 has numerator congruent to 1 modulo 3, hence its distance from every integer is at least 1/18. The error in the scaled comparison is O(1/h), so it cannot change the sign eventually. The elementary floor identities and the local polynomial cancellations are checked in SignedBoundary96.lean. If uniform eventuality failed, a violating sequence in the compact interval would have a convergent subsequence of c; if c->1/2, further split as above by d/h and remainder limits. Each such subsequence is ruled out. This proves Theorem A conditional on the structural and expansion inputs, with all inter-branch inequalities strict.

## 4. Upper arithmetic separation

Use the A96 arithmetic-phase decomposition, with common factorial F!=(M-4g-10)! and polynomial keys. We recall the exact finite identity
\[
 \sum_{w=0}^D(D)_w f(w)=eD!M_f(D)-R_f(D),\quad
 R_f(D)=D!\sum_{\ell\ge1}\frac{f(-\ell)}{(D+\ell)!}.
\]
Here M_f(D) is an integer for each integer polynomial f, by the Poisson falling-factorial basis or Newton differences. For a fixed split polynomial U_g, let R_g denote its tail. A96 proves
\[
 R_g(A)=U_g(-1)/(A+1)+O(g!g/A^2),\quad
 |U_g(-1)|\sim g!/e,\quad {\rm sign}\,U_g(-\ell)=(-1)^g\ (g\ge3),
\]
and
\[
 R_f(D)-R_f(D-1)=-\sum_{\ell\ge1} f(-\ell)\frac{\ell(D-1)!}{(D+\ell)!}. \tag{6}
\]
The sign of the ordinary pendant-clique residual E_P(A) is (-1)^g and its dominant term is -U_{g-1}(-1), with error O(g!/A), uniform in the number of pendants. The correction comes from the infeasible zero-outside-word term. The ordinary disjoint-matching-clique residual E_D(A) is (-1)^{g+1} times a positive sum and has magnitude at least c_0 g!/A^2. The A96 formulas prove absolute upper bounds exp(O(g log g)) for all these tails. We extend each to the signed case without presuming cancellation cannot occur.

For p=0 the ordinary clique result applies directly. For p=h we use (1) with g=h+1 and coefficient 2 in place of A96's repeated-pair coefficient 4. The difference of R_g tails at A-1,A-2 is O(g!/A^2) by (6) and the same series bound, whereas R_g(A) has magnitude asymptotic to g!/(eA); its sign is unchanged.

For the wedge p=1, (2) gives the residual exactly
\[
 R_g(A)-2R_{U_{g-1}(\cdot-1)}(A)+R_g(A-1)-2U_{g-1}(-1).
\]
The last term is again the zero-gap correction; the other terms are O(g!/A), including the shifted polynomial by the A96 gamma-integral estimate. Thus the sign is (-1)^g and magnitude asymptotic to 2(g-1)!/e.

For detached P, (1) gives E_P(A)+2(E_P(A-1)-E_P(A-2)). The constant dominant -U_{g-1}(-1) cancels from the difference, leaving O(g!/A). Since A~g^2 this is o((g-1)!), so the residual still has sign (-1)^g and comparable magnitude.

For detached D we need a relative estimate. In the exact A96 tail sum for w outside matching pairs, each nonzero summand in absolute value has form
\[
 \binom{w-1}{j}2^j(\ell-1)_j |U_g(-(\ell-j))|\,
 \frac{\ell(D-1)!}{(D+\ell)!},\quad D=A-2j,\quad
 0\le j\le w-1,\quad \ell>j .
\]
All have the same sign (-1)^{g+1}. For ell<=3g, the factor T_D=ell(D-1)!/(D+ell)! changes by relative O(g/A) under one or two decrements of D, since
\[
 T_{D-1}/T_D=(D+\ell)/(D-1),\qquad
 T_{D-2}/T_D=(D+\ell)(D+\ell-1)/((D-1)(D-2)).
\]
For ell>3g, bound the polynomial numerator by (g+ell+1)^{2g} and the total binomial/orientation prefactor by 3^g. The denominator is at least (c_1 g^2)^{ell+1}, also for the shifted A. The successive-term ratio of this majorant is <=exp(2)/(c_1 g^2); starting at ell>3g the tail is exp(-4g log g+O(g)), negligible against g!/A^2. These bounds prove
\[
 |E_D(A-1)-E_D(A-2)|=O(g/A)|E_D(A)|+o(1).
\]
Thus the detached positive augmentation leaves its sign (-1)^{g+1} unchanged and its magnitude at least c_2 g!/A^2.

All shifted factorial terms have arguments >=F, so the signed cap plus 1 takes the form eF! Z-E_V with integer Z. The residual is smaller than exp(O(g log g)) but larger than every fixed power of M in magnitude. For T+1 in Theorem B the eF! coefficient is integral and residual at most a fixed power of M: use E(k)=e k! minus a positive tail <2/(k+1), plus the constant term. If the keys differ, eF! overwhelms both residuals. If they agree, the mesoscopic residual dominates and sign(T-V)=sign(E_V), equal to (-1)^g except for D, where it is (-1)^{g+1}. This proves strict separation.

The A64 upper star cap is
\[
 (K-2)E(M-1)+6[(K-3)E(M-2)-(K-4)E(M-3)],\quad K=M-C,
\]
so the result applies, without any irrationality or Diophantine separation hypothesis for alpha. Combined with A64's monotonicity proof, this removes the remaining upper arithmetic tie at fixed C and fixed total r. The common integer key also yields an inexpensive exact eventual comparison. No assertion of an unconditional rounding of A64's real upper center is needed.

## 5. Reproducibility and status

[signed_boundary96.py](../sims/signed_boundary96.py) implements the exact cap and key identities (1)-(3), the new lower threshold, and the pinned star formula. Independent literal Hamilton-path-style recursion (all lengths, not just Hamilton paths) confirms 12 low, 70 signed, and 25 star safe-anchor counts. On h=8..28, 913 lower comparisons include 7 finite exceptions to the asymptotic integer threshold (explicitly printed; largest sampled h=27). A separate sample at h=30,33,39,45,51,60,63,75, p in {0,1,2,floor(h/12),h}, checks both neighbors of the claimed threshold with no discrepancy; these are finite diagnostics, not the proof or an effective cutoff. On h=8..24, 115 signed-tail rational interval and upper-key checks pass. [SignedBoundary96.lean](../sims/SignedBoundary96.lean) checks 12 scalar rounding/gap and local cancellation identities with Lean 4.36.0-rc2, only standard axioms (propext, Classical.choice, Quot.sound). The analytic and graph structural arguments are not fully formalized.

The new theorem resolves the exact lower integer transition and excludes the upper arithmetic tie for the entire q=1 signed-clique branch. It does not duplicate A64's classification proofs, and it does not change the number of verified original open problems. Independent review should focus on the uniform O(h^-4) comparisons, the rollover augmentation and the relative disjoint tail estimate.
