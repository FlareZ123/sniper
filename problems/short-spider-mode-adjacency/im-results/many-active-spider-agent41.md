# Arbitrary-length spiders with at least 230 active legs are unimodal

Agent 41, 2026-12-01. New analytic partial theorem toward all-spider domination unimodality (Burcroff–O'Brien, arXiv:2110.00709v1, after Theorem 3.6; published Section 2). Independent review and scoped external priority pending; no original-problem count increment. This is separate from the complete short-legged mode-adjacency result. In particular, it does not rely on propagating the latter through several recurrence coordinates.

**Theorem.** Let S be a spider with positive leg lengths L_1,...,L_t and N=sum L_i nonhub vertices. Call a leg active when its length is 1 or at least 3. If the number k of active legs is at least 230, its unweighted domination polynomial is unimodal, with no bound on N, the maximum leg length, or the number b=t-k of length-two legs. More precisely, for U counting omitted leg vertices when the hub is selected, put M=its largest mode, l=floor(3(N+2)/11). The reversed domination coefficients strictly increase through l, are strictly log-concave at l<i<=M, and are nonincreasing from M+1 on. Thus the proof is not claiming log-concavity throughout the tail or a full LR sandwich for arbitrary-length leaf extensions.

The key is a uniform rank-conditioned coupling: imposing a single boundary restriction changes expected numbers of legal additional omissions by at most 40, independently of leg lengths and total order. Combining this with exponential suppression of the hub-omitted term yields a fixed active-leg threshold rather than a bound growing with log N.

## 1. Leg states and LR bounds

Write bit 1 for an omitted vertex and bit 0 for a selected vertex, indexed from the hub along a leg of length L. Let H_L count omitted vertices with hub selected, K_L with hub omitted (all leg vertices dominated), and J_L count the K_L states with first vertex omitted. All generating functions are in x, weighting each omission by x.

H_0=1, H_1=1+x, H_2=1+2x; K_1=1, J_1=0. For L>=3,
\[
H_L=H_{L-1}+xH_{L-2}+x^2H_{L-3}.
\]
For L>=2,
\[
K_L=H_{L-1}+xH_{L-2},\qquad J_L=xH_{L-2}.
\]
The constraints are no consecutive triple of omissions, no terminal pair of omissions, and for K no initial pair of omissions. A first run of length 0,1,2 followed by a selected vertex gives the formula for H; K permits only 0,1, and J only 1. H_1 is handled directly. Write
\[
U=\prod H_{L_i},\quad K=\prod K_{L_i},\quad J=\prod J_{L_i},\quad V=K-J,\quad R=U+xV.
\tag{1}
\]
R=x^(N+1)D(S,1/x) is exactly the reversed domination polynomial: if the hub is omitted, at least one first vertex must be selected. Both V and U count downward-closed omission families, and 0<=V<=K<=U coefficientwise.

For nonnegative rank sequences write A<=lr B when A_i B_j>=A_j B_i for all i<j, with zeros outside the finite support. We use the following elementary *prefix monotonicity* fact, independently of the unweighted assumption below. For any collection of linear interval cardinality bounds, condition its rank counts on a prefix count <=c (polynomial P) or >=c+1 (polynomial Q). Then P<=lr Q.

Proof: for i<j, take a configuration A of rank j in P and B of rank i in Q. Their cumulative-count paths X,Y satisfy difference inequalities X_v>=X_u+d (including 0/1 increments) and start at 0. Put m=min(X,Y), M'=max(X,Y). Both obey all inequalities. At strict indices define the orientation by which label takes the larger value. Join two strict indices u,v when a constraint X_v>=X_u+d makes m_v<M'_u+d; then both feasible paths must have equal orientation there, and equal orientation is sufficient. If one endpoint is nonstrict, feasibility is automatic. Thus swapping labels on any component preserves feasibility of both paths and their sum. The prefix endpoint has orientation opposite to the terminal index because X_prefix<=c<Y_prefix and X_N=j>i=Y_N. Swap the component containing the terminal index. It does not contain the prefix endpoint or change the common start 0. This gives a rank-i P configuration and rank-j Q configuration. The unchanged min/max recover the same component, so the map is injective. This proves P<=lr Q; also P<=lr P+Q<=lr Q by addition. Empty split classes cause no problem.

The unweighted leg factors H_L and K_L are ULC of order L (hence LC), and J_L for L>=2 is a shift of an LC factor. Here is a compact independent derivation of the ULC fact, as in the repository's [bounded-gap theorem](../../path-cycle-power-domination-ulc/im-results/bounded-gap-ulc-agent31.md). For L>=2 a valid selected subset is nonempty, its initial omission gap is capped at c=2 (H) or c=1 (K), its terminal omission gap at 1, and distances between consecutive selected vertices at 3. For s selected vertices, the two end gaps and s-1 internal distances sum to L-1, and are uniform among such tuples. Let f=z+z²+z³, h_d=1+...+z^d, a=z²+2z³, b_1=z,b_2=z+2z². The count of admissible tuples is [z^(L-1)] h_c h_1 f^(s-1). The event that a given selected vertex can be deleted is exactly a two-gap sum cap: <=3 for two internal distances, <=d for an endpoint of cap d. Its numerator uses a in place of f², or b_d in place of h_d f. Increasing s by one multiplies the remaining-polynomial factor by f. Those coefficients are LC by convolution; for any LC sequence g and polynomial F with nonnegative coefficients and nonnegative exponents, g<=lr g*F (sum the LR comparisons of g with each nonnegative shift). Hence under weights w_u g_(L-1-u) the two-gap sum becomes stochastically smaller when g is multiplied by f (cross-multiply LR, then sum over u on opposite sides of the cap). Each interior and endpoint deletion probability increases with s. Interior deletion is at least as likely as either endpoint deletion since h_2 a=f b_2 and h_1 a-f b_1=2z³+z⁴. Thus the mixture with weights (s-2)/s for interior and 1/s per endpoint increases, including the transition from s=2; s=1 has deletion probability zero. If d_s counts selected sets, uniform deletion success is (L-s+1)d_(s-1)/(s d_s), by counting extensions from level s-1. Its monotonicity is exactly log-concavity of d_s/binom(L,s). Reversal gives ULC of order L for omissions. H_0,H_1,K_1 are immediate. For ordinary LC and LR convolutions the proof is the two-by-two Cauchy–Binet formula for Toeplitz matrices: an LC interval-supported sequence has nonnegative two-minors, so convolution preserves LC and common convolution preserves LR. For ULC convolution we invoke the classical Liggett theorem (T. M. Liggett, JCTA 79 (1997), 315–325, Theorem 2, DOI 10.1006/jcta.1997.2790): the convolution of ULC orders m,n is ULC of order m+n. In particular U is ULC of order N.

Prefix monotonicity and the leg formulas give
\[
K_L\le_{\rm lr}H_L\le_{\rm lr}x^2K_L,\qquad
K_L\le_{\rm lr}J_L\le_{\rm lr}xK_L\quad(L\ge2).
\tag{2}
\]
For the first comparison K imposes the lower prefix bound. For the upper one, H_L=K_L+x²H_(L-3) when L>=3 and H_(L-3)<=lr K_L by conditioning K on all first three vertices selected (prefix omission count 0). Also K_L<=lr x²K_L by LC. L=1,2 are direct. For the second pair of comparisons the first-omitted class is the upper prefix class in K, so K<=lr J; H_(L-2)<=lr K_L by conditioning K on all first two vertices selected. This yields the other bound by shifting. Since all factors have interval supports, LR order is transitive, and the common-LC-convolution property permits successive replacements in products. Thus K<=lr U and K<=lr J when J is nonzero. Subtraction gives V<=lr K because V_i K_j-V_j K_i=K_i J_j-K_j J_i>=0. When J=0 it is equality. Therefore
\[
V\le_{\rm lr}U.
\tag{3}
\]
No LC of the subtraction V is needed.

## 2. Rank-conditioned allocation coupling

Let finite nonnegative sequences a,b have nonempty interval supports and a<=lr b<=lr x^d a. Let W be the convolution of any other LC factors. At a fixed total rank j where both products have positive coefficient, let X_a,X_b be the changed coordinate under the respective product laws conditioned on this sum. Their weights are a_i W_(j-i), b_i W_(j-i). We have
\[
X_a\le_{\rm st}X_b\le_{\rm st}X_a+d.
\tag{4}
\]
In fact the first comparison is LR by multiplication by W; the second is LR between b_i W_(j-i) and a_(i-d)W_(j-i+d). For i<h, the cross-product inequality follows from b<=lr x^d a and
W_(j-i)W_(j-h+d)>=W_(j-h)W_(j-i+d), a direct LC inequality with equal index sums and the left indices between the right ones. This includes zeros by interval support; if the right product is zero the inequality is automatic. LR implies stochastic order by summing cross-products. One common uniform quantile therefore couples X_a<=X_b<=X_a+d almost surely.

We also need the following coupling for a fixed product of arbitrary finite LC interval-supported sequences: conditional allocations at total ranks j and j+1 can be coupled coordinatewise increasing, with exactly one unit added. For the first coordinate, weights A_i W_(j-i) and A_i W_(j+1-i) are LR ordered by LC of W. The latter is LR smaller than the former shifted by 1, by LC of A (the W factors in this comparison coincide). Quantile coupling moves that coordinate by 0 or 1. Conditional remaining sums are then equal or increase by 1. Induction on the number of factors completes the joint coupling. Conditioning and shifting do not cause holes, since all supports are intervals. Chaining at most d such couplings handles larger differences. These statements also hold for a constant factor or for zero other factors (the empty convolution is mass at zero).

In (4), after coupling the changed coordinate, the remaining allocations can thus be coupled with the total number of units moved exactly equal to the changed coordinate's displacement. In H→K, it is at most 2 removed from the changed coordinate and at most 2 added elsewhere. In K→J it is at most 1 added to the changed coordinate and at most 1 removed elsewhere.

## 3. Bounded changes of expected legal extensions

A legal extension is the addition of one omitted vertex while remaining in the current leg-state family (with mandatory first omissions retained if imposed). Denote its expected count under the uniform local rank-j family by e_H(L,j), e_K(L,j), e_J(L,j), only at ranks of positive count.

**Adjacent-rank estimate.** Each of these expected counts changes in absolute value by at most 8 between successive positive ranks. For H or K with s=L-j selected vertices, use the omitted-gap tuple g=(g_0,...,g_s) at total j; its capacities are initial c=2 or 1, interior 2, terminal 1. Uniform configurations correspond to uniform tuples (independent uniform gap weights conditioned on total). With s>=2, the selected vertex i can be deleted iff g_(i-1)+g_i+1 is within the merged-gap capacity, namely c for i=1, 1 for i=s and 2 otherwise. The extension count is the sum of these indicators. If s>=3, delete the internal gap g_(s-1) of value h<=2. The remaining capacities match the rank-(j+1) tuple, and the sum of remaining gaps is j-h. Conditional on the removed value the remaining tuple is uniform at that sum. Couple it to the target uniform tuple at sum j+1 by adding h+1<=3 units coordinatewise, via Section 2. Removing the gap replaces two indicators by one, changing the count by at most 2; each subsequent unit changes at most two indicators. Thus the difference is at most 2+6=8. This coupling also gives the correct target marginal conditional on each removed value. If s<=2 the count on either side is at most 2; empty selected states H_1 or H_0 are handled directly. For J_L, the first vertex is omitted and second selected, never legally omittable; the tail has H_(L-2) states, so the same bound holds at its adjacent ranks.

**Boundary estimate.** At a common positive rank, |e_H-e_K|<=5, |e_K-e_J|<=3. For the first, the K tuple distribution truncates g_0 to <=1. Couple its g_0 with H's via quantiles, with change down at most 2; couple the remaining gaps by adding that many units. The first gap and capacity change jointly affect only the first deletion indicator (at most one), and other changed units affect at most four. If s<=1 or L=1, the counts are at most one. For the second, the J tuple fixes g_0=1, changing the K initial gap by at most one and decreasing the remaining sum by at most one unit. This affects at most three indicators. First-omitted status stays fixed under any legal extension, so the extension count at a J tuple is exactly its K extension count.

For a fixed product family and total rank j, conditional on its allocation the leg states are independent and uniform at each rank. Sum the conditional expected legal-extension counts. In replacing one H by K at fixed j, (4) and the preceding estimates give absolute change <=8*2+5+8*2=37<=40. In replacing one K by J, change <=8+3+8=19<=20. All intermediate ranks between coupled positive ranks of a single factor are supported, and the intermediate comparison H at the K rank, or K at the J rank, is legitimate by subset inclusion. This is the quantitative estimate independent of the total length.

Let u_j,k_j,z_j,v_j be coefficients of U,K,J,V. Downward closure double counting gives
\[
e_U(j)=(j+1)u_{j+1}/u_j,\qquad e_K(j)=(j+1)k_{j+1}/k_j.
\]
If J is nonzero, its t mandatory first omissions are retained in deletion, so the corresponding identity is e_J(j)=(j+1-t)z_{j+1}/z_j. All intermediate product families in a chain ending at a positive rank are nonempty there. Replacing the k active factors (length-two H=K) and using (3) and (2) gives
\[
0\le e_U(j)-e_K(j)\le40k\quad(k_j>0),
\qquad |e_J(j)-e_K(j)|\le20t\quad(z_j>0).
\tag{5}
\]
These are rank-conditioned expected legal extension counts, not unconditioned means.

## 4. Exponential amplitude suppression

For N>=64 and j>=N/4 with u_j>0 we prove
\[
a_j:=k_j/u_j\le (21/22)^k.
\tag{6}
\]
Condition on any previously imposed K restrictions at other legs, at global rank j. In a currently unrestricted length-L>=3 leg let B be its first three vertices. A valid configuration has t'=0,1,2 omissions in B. Replace them by precisely the first two omissions (third selected) and delete any 2-t' of its omissions outside B. The resulting configuration is valid at rank j: all local crossing triples are safe because the third vertex is selected, the terminal pair if relevant is safe, and removing outside omissions cannot create violations. It violates the new K restriction. If F_t' counts original configurations with this t', and B_bad counts all configurations violating the new restriction, double-count the transformation (the set of removed outside omissions is determined by the two configurations). For each t',
\[
|F_{t'}| \binom{j-t'}{2-t'} \le |B_{\rm bad}|\binom3{t'}\binom{N-j-1}{2-t'}.
\]
There are N-j-1 unused outside vertices in any image, and at most the indicated choices of old first-three pattern. If the family is nonempty then a length>=3 leg gives j<=N-1; the formula includes N-j-1=0. Since j>=16 and N<=4j, the sum of the three quotient bounds is at most
\[
9+2/(j(j-1))+9+6/(j-1)+3<22.
\]
Thus at least 1/22 of the current rank is bad. For a length-one leg, if it is selected, replace an arbitrary outside omission by an omission at this vertex; the same counting gives bad fraction >=j/N>=1/4 (if j=N the fraction is one). Imposing each active restriction reduces the count by at least the factor 21/22; if some intermediate rank becomes empty the bound is trivial. This proves (6).

In addition each length-two leg has K_2=1+2x, J_2=x, so J_2<=K_2/2 coefficientwise. The other J factors are subsets of K; if a length-one leg exists J vanishes. Hence
\[
0\le z_j\le 2^{-b} k_j .
\tag{7}
\]
This handles an arbitrarily large number b of inactive legs.

## 5. Uniform bound on decrement of V/U

Set q_j=v_j/u_j, at supported ranks of U. By (3), 0<=q_j<=1 and q_j is nonincreasing. Suppose N>=64, j>=N/4 and u_(j+1)>=u_j>0, so e_U(j)>=j+1. Put a_j=k_j/u_j, d_j=z_j/u_j. If k_j=0, both q_j and q_(j+1) vanish. Otherwise by (5),
\[
a_j-a_{j+1}=a_j(e_U-e_K)/e_U\le 40k a_j/(j+1)\le160k a_j/N.
\tag{8}
\]
This includes k_(j+1)=0. We bound d_(j+1)-d_j from above. If J=0 it vanishes. If t<=j/2 and z_j>0, (5) gives e_J<=e_U+20t, whence
\[
d_{j+1}-d_j
=d_j\left(\frac{(j+1)e_J}{(j+1-t)e_U}-1\right)
\le \frac{21t\,d_j}{j+1-t}\le \frac{168t\,2^{-b}a_j}{N}.
\]
If t<=j/2 but z_j=0, then z_(j+1)=0: J has interval support starting at t and j>=t. If t>j/2, simply bound d_(j+1)-d_j<=d_(j+1)<=2^{-b}a_(j+1) and use N<=4j<8t. In either case apply (6) at j,j+1 and t 2^{-b}=(k+b)2^{-b}<=k+1 (k>=1). With rho=21/22 we obtain
\[
0\le q_j-q_{j+1}\le\frac{(328k+168)\rho^k}{N}.
\tag{9}
\]
This is the crucial length-independent derivative bound. It is not enough merely to know the amplitude bound (6) for fixed k and unbounded N.

## 6. Unimodality for all k>=230

For U, any admissible set of j omissions has at most j blocked vertices among the N-j other vertices. To see it on one leg: a blocked omission is either adjacent to a length-two omitted run, lies between two singleton omitted runs at distance two, or completes the terminal forbidden pair. At most two blocked vertices per length-two run. For remaining internal blocked vertices assign the singleton omitted immediately to its left; distinct such vertices have distinct assignments. An extra blocked terminal-pair vertex with an isolated omitted neighbor can be assigned to that neighbor, which (being one of the last two vertices) cannot already have been assigned an internal blocked vertex. L=1 has no block; L=2 is immediate. Summing proves the claim. Consequently for supported consecutive ranks
\[
u_i/u_{i-1}\ge (N-2(i-1))/i.
\]
The right side is at least 5/3 through l=floor(3(N+2)/11), so by extension from the empty omission set all these ranks are positive. As V<=U, for 2<=i<=l,
R_i-R_(i-1)>=u_i-u_(i-1)-u_(i-2)>=(2/3-3/5)u_(i-1)>0. Rank one is immediate from u_1=N (all single omissions are allowed in H). Thus R strictly increases through l, and U's largest mode M is at least l. By (3), V is nonincreasing from M on (and vanishes beyond U's support), so R is nonincreasing from M+1 on.

For l<i<=M put j=i-2. Since N>=k>=230>=64, j>=N/4 (use l>=3(N+2)/11-1). Also u_(j+1)>=u_j>0. Let delta=q_j-q_(j+1). For i in this range u_i>=u_(i-1)>0, and all q_j,q_(j+1),q_i are defined. The LC of U and monotonicity of q give
\[
v_{i-1}^2-v_{i-2}v_i\ge -\delta q_{i-1}u_{i-1}^2,
\]
\[
2u_i v_{i-1}-u_{i+1}v_{i-2}-u_{i-1}v_i
\ge -\delta u_i u_{i-1}
\]
(the second uses u_(i+1)u_(i-2)<=u_i u_(i-1), also when u_(i+1)=0). Hence
\[
R_i^2-R_{i-1}R_{i+1}\ge u_i^2-u_{i-1}u_{i+1}-2\delta u_i^2.
\]
ULC of U of order N gives (u_i²-u_(i-1)u_(i+1))/u_i² >= (N+1)/((i+1)(N-i+1)) >=4(N+1)/(N+2)^2 >=3.9/N for N>=230. The last follows by expanding the quadratic inequality 40N(N+1)>=39(N+2)^2, increasing beyond 230. By (9), 2N delta<=2(328k+168)rho^k<3.9 for all k>=230: the exact base integer inequality is 20(328*230+168)21^230<39*22^230, and the expression decreases thereafter since 21*328<328k+168. Thus R is strictly LC at l<i<=M. Positivity on the relevant support follows from U>0 there. Its consecutive ratios cannot switch from decreasing to increasing in this interval, R increases to l, and R is nonincreasing from M+1 on. Therefore R, and by reversal the original domination polynomial, is unimodal. No assumption on the number of long legs, their lengths, or b was used.

## 7. Exact diagnostics and remaining gap

[Independent integer replay](../sims/spider-many-active-agent41.py) (Python 3, no dependencies):
- exhaustively enumerates 8,190 leg bitstrings up to length 12, 3,134 valid H states checked against the blocked-vertex bound;
- checks leg formulas, ULC, LR comparisons (2), and 104,250 local expectation inequalities through length 250;
- 36,938 exact rank inequalities for random one-leg replacements with other H,K,J factors;
- eight large spiders with N=230 to 1629 nonhub vertices, k>=230, including many length-two legs, no length-one legs, and heterogeneous long legs: all exact suppression/decrement and central curvature checks pass; all unimodal.
The proof is analytic except for a single explicit integer inequality (checked exactly), not a bounded parameter search.

Burcroff–O'Brien arXiv:2110.00709v1 p.7 (Theorem 3.6 and subsequent paragraph; source text and page image independently inspected 2026-12-01) report the arbitrary-length case with at most 400 legs and pose the all-spider extension. The [short-leg review](short-spider-review-agent22.md) records why the one-coordinate recurrence alone does not establish a multi-axis induction. Our result proves a different unbounded family directly and is compatible with that caveat. The 2026 Wang preprint addresses only lengths at most three. Scoped searches for arbitrary-length spider domination unimodality did not locate an earlier matching many-active-leg theorem; full priority review pending. This theorem leaves spiders with fewer than 230 active legs and arbitrarily many length-two legs unresolved by this method, as well as a general all-spider mode comparison. It does not purport to settle Conjecture 1.1 for general graphs, or a full arbitrary-length spider theorem. Weighted LC would be too strong: even a star with at least three leaves has reversed weighted/selected polynomial x w_h(1+x)^t+x^t (selected vertex weights, leaves weight 1), failing LC at rank t-1 for sufficiently small w_h; no such weights are used here.
