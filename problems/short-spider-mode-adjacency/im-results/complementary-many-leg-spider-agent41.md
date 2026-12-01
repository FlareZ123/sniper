# Arbitrary-length spiders with at least 360 legs: a complementary unimodality theorem

Agent 41, 2026-12-01. This strengthens the [many-active-leg theorem](many-active-spider-agent41.md) to a threshold on the total number of legs, including arbitrarily many length-two legs. It also proves a separate coefficientwise log-concavity theorem for the hub-omitted contribution of every spider.

**Theorem A (unconditional).** Every spider with at least 360 legs, of any positive lengths, has a unimodal unweighted domination polynomial.

**Theorem B (unconditional).** Fix the hub as omitted (not in the dominating set). Give each nonhub vertex its own indeterminate weight for omission. The resulting valid-omission rank polynomials V_i satisfy coefficientwise V_i²>=V_(i-1)V_(i+1). In particular the unweighted hub-omitted contribution is LC, for every spider, without a leg count or length restriction.

**Literature consequence and precise status.** Burcroff and O'Brien, [arXiv:2110.00709v1](https://arxiv.org/abs/2110.00709), Theorem 3.6, p.7, assert the arbitrary-length case with at most 400 legs. The [published Discrete Mathematics 346 (2023), 113508 abstract and section preview](https://doi.org/10.1016/j.disc.2023.113508) explicitly retain that bound; Galvin–Zhang's subsequent path-power paper also cites it. Thus **Theorem A together with the published at-most-400-leg theorem implies unimodality of all spiders**, answering the explicit next-step question on p.7. Our proof of A does not invoke that published theorem. However, the repository's [independent review](short-spider-review-agent22.md) identified an insufficiency in the abstract multi-axis recurrence inference used to justify the bounded-leg result. We therefore record the combined all-spider implication as a candidate conditional on the published result's validity, not as an independently verified all-spider solution or an original-count increment. To remove the dependency completely one needs an independently justified argument for fewer than 360 legs. Source statement and current literature searched 2026-12-01; scoped priority favorable for the new complementary theorem, independent review pending.

## 1. Notation and prerequisites

Use the notation of the preceding [many-active-leg proof](many-active-spider-agent41.md), whose Sections 1–3 give the exact leg states, ULC of H,K of order L (by bounded-gap deletion), LR comparisons by path switching, and rank-allocation couplings; they are independent of any all-spider claim. In brief, L_i are leg lengths, t their number, N=sum L_i, k=count(L_i!=2), b=t-k. A bit 1 denotes omission. With hub selected, H_L counts leg states with no omitted triple and no terminal omitted pair. With hub omitted, K_L also forbids the initial omitted pair. J_L fixes the first vertex omitted. Then
\[
H_0=1,\ H_1=1+x,\ H_2=1+2x,\quad H_L=H_{L-1}+xH_{L-2}+x^2H_{L-3}\ (L\ge3),
\]
\[
K_1=1,\ J_1=0,\quad K_L=H_{L-1}+xH_{L-2},\ J_L=xH_{L-2}\ (L\ge2).
\]
Set U=product H, K=product K, J=product J, V=K-J, R=U+xV=x^(N+1)D(S,1/x). Denote coefficients by u_i,k_i,z_i,v_i,R_i. All H,K,J are interval-supported LC, U is ULC of order N by Liggett convolution, 0<=V<=K<=U coefficientwise, and V<=lr U. Here A<=lr B means A_iB_j>=A_jB_i for all i<j, with zero padding. Common LC convolution preserves this order. The preceding proof also established for j>=N/4, N>=64:
\[
a_j=k_j/u_j\le\rho^k,\quad \rho=21/22,\qquad
z_j\le 2^{-b}k_j.
\tag{1}
\]
For j>=N/4 with u_(j+1)>=u_j>0, the contribution from the hub correction satisfies
\[
z_{j+1}/u_{j+1}-z_j/u_j\le168t\,2^{-b}a_j/N .
\tag{2}
\]
Indeed Section 5 there gives the bound for t<=j/2 by the 20-per-restriction extension estimate (and zero if J is absent); for t>j/2 use z_(j+1)/u_(j+1)<=2^-b a_(j+1)<=2^-b a_j, N<8t. The proof here improves the other part of the decrement dramatically by weighting each boundary restriction by the probability it actually excludes.

The preceding theorem already proves unimodality when k>=230, and also gives the following initial/tail facts for arbitrary k. Let l=floor(3(N+2)/11), M=largest mode of U. The simple blocked-vertex bound on H states gives u_i/u_(i-1)>=(N-2(i-1))/i>=5/3 through l; therefore R is strictly increasing through l and M>=l. The LR order V<=lr U implies R is nonincreasing from M+1 on. For l<i<=M and N>=64, j=i-2>=N/4 and u_(j+1)>=u_j>0. To prove unimodality it suffices to show R_i²>=R_(i-1)R_(i+1) throughout that middle interval.

## 2. Proof of coefficientwise LC of V (Theorem B)

We give the fiber argument in detail because ordinary LC of a difference K-J does not follow from the LR relation K<=lr J.

### 2.1 Interval switching for two colors

For a fixed set of binary strings specified by linear interval cardinality bounds, its rank polynomial is LC with interval support. Here is the cumulative-path proof. A binary string corresponds to an integral path X of prefix counts, with all constraints of the form X_v>=X_u+c (including 0/1 increments). For any pair of feasible paths, min and max remain feasible. At indices where the two paths differ, label by which path takes the larger value. Link two strict indices u,v when a constraint prevents putting the smaller value at v together with the larger at u. The original feasible paths have constant label on each connected component; flipping any component preserves the constraints and the pair sum. This is the same switch used for prefix monotonicity in the preceding manuscript.

For ranks i-1,i+1, lower the entire second path by 1. Its starting value is now -1 and its terminal value i; the first has starting value 0 and terminal i-1. Thus the starting and terminal labels are opposite. Flip the terminal component, leaving the two starts unchanged, then add 1 back to the second path. The output is a pair of rank-i strings. The switch is reversible from the same min/max of the two shifted paths, hence injective. For rank difference >=2 the identical map transfers one unit toward balance and proves no support holes. This establishes LC. If the constraints are invariant under exchanging red and blue, the rank polynomial is also symmetric about half the number of colored positions, hence symmetric unimodal.

We also need a first-color comparison. Suppose a leg has m differential positions, including its first physical vertex. All local color constraints have the form "both colors occur on this interval of differential positions", which after compression means 1<=red count<=interval length-1. Let P count red rank with first color blue, Q with first color red. If the fiber is nonzero both P and Q are nonzero and Q_i=P_(m-i). By prefix monotonicity P<=lr Q. In addition
\[
Q/x\le_{\rm lr} P \quad\text{or equivalently } Q\le_{\rm lr}xP.
\tag{3}
\]
To see this, delete the fixed first position in each class. Both classes have the same residual non-prefix constraints; an interval containing the first position becomes a residual prefix. With first red, it imposes only an upper bound on the prefix red count; with first blue, only a lower bound. If either class has no residual strings the original reflection would make both zero, already excluded. Take a high-rank string A from the upper-prefix class, a low-rank string B from the lower-prefix class, and perform the unshifted terminal-component flip using the common residual constraints. Wherever the prefix count of A is strictly smaller than B, its label is opposite to the terminal label, so that prefix cannot change. Wherever A is larger and the prefix changes, A's prefix decreases and B's increases, preserving all the upper/lower bounds. Equal values are unchanged. The switch thus injects the reverse-ordered pairs into the correctly ordered ones and proves (3). All comparisons include zero coefficients.

### 2.2 Symmetric decomposition for the marked first color

Define
\[
B_i=\sum_{h\le i}(P_h-Q_h),\qquad A_i=P_i-B_i.
\]
LR order implies stochastic order on normalization by the equal total count; P<=lr Q<=lr xP yields 0<=B_i<=P_i. The reflection Q_i=P_(m-i) and B_i-B_(i-1)=P_i-Q_i show B_i=B_(m-1-i), A_i=A_(m-i). Also B_i-B_(i-1)>=0 for i<=m/2, by the LR inequality for P and its reflection Q (it gives P_i²>=Q_i² there). Similarly A_i-A_(i-1)=Q_i-P_(i-1)>=0 for i<=(m+1)/2, by LR of Q and its reflection xP. Thus A and B are nonnegative symmetric unimodal with respective centers m/2 and (m-1)/2. In polynomial notation
\[
P=A+B,\qquad Q=A+xB.
\tag{4}
\]
These decompositions are purely count identities, not claims of real-rootedness.

### 2.3 Impose the hub condition inside every monomial fiber

Give each nonhub omitted vertex weight w_v. In V_i² and V_(i-1)V_(i+1), fix a monomial: exponent 2 vertices I are omitted by both configurations, exponent 1 vertices D by exactly one, exponent 0 vertices by neither. Color D red if omitted in the first configuration and blue if omitted in the second. Since both omit the hub, local forbidden neighborhoods on each leg consist of intervals of length at most three (first and terminal pairs included, length-one forced selected). If a neighborhood contains a vertex selected in both, its condition is automatic; otherwise its differential vertices must include both colors, or the fiber is empty. Their intersection with D is a consecutive interval after compressing the order on that leg. All local constraints thus have the form used above.

The hub itself needs a selected first vertex in each configuration. If one first vertex is selected in both, this holds automatically: the local color-count polynomials are symmetric unimodal by Section 2.1, and so is their product. Otherwise the first vertices that can satisfy this condition are precisely the differential first vertices. Let r be the number of such marked legs. If r=0 no valid pair exists. The other leg factors are symmetric unimodal; for the marked legs use the two conditional polynomials in (4). The hub condition requires both first colors to occur, so their combined fiber polynomial is
\[
\prod_{\ell=1}^r(P_\ell+Q_\ell)-\prod_{\ell=1}^r P_\ell-\prod_{\ell=1}^r Q_\ell.
\]
Expand this in the nonnegative decomposition (4). For a subset S of marked legs of size s where the B term is chosen, its summand is
\[
\prod_{\ell\notin S}A_\ell\prod_{\ell\in S}B_\ell
\left[2^{r-s}(1+x)^s-1-x^s\right].
\tag{5}
\]
The bracket is nonnegative symmetric unimodal of center s/2: for s=0 it is the nonnegative constant 2^r-2, for s=1 a nonnegative multiple of 1+x, and for s>=2 the two endpoints are reduced by one from a positive symmetric binomial row. Zero summands cause no problem. Products of nonnegative symmetric unimodal polynomials are symmetric unimodal about the sum of their centers: decompose each as a nonnegative sum of centered consecutive-ones intervals and convolve those intervals (their convolution is symmetric triangular/trapezoidal). Every summand of (5), together with unmarked factors, has the same center |D|/2. Their sum is therefore symmetric unimodal.

In the desired monomial comparison |D|=2(i-|I|). The coefficient in V_i² counts colorings at the central red rank |D|/2, while V_(i-1)V_(i+1) counts at the preceding rank. The former is no smaller by the fiber result. This proves Theorem B coefficientwise, in particular LC of the unweighted V. The family of all valid omissions is downward closed, so its support is an initial interval. No weighted LC is asserted for the *sum* U+xV, which can fail with unequal hub weight even on stars.

## 3. A sharper event-weighted boundary estimate

### 3.1 Adjacent extension differences at most six

For a local H or K rank j, write e(j) for the expected number of legal additional omissions under the uniform rank. ULC implies e(j)=(j+1)p_(j+1)/p_j is nonincreasing: divide by L-j to obtain the normalized rank ratio. Refine the previous manuscript's adjacent bound 8 to
\[
0\le e(j)-e(j+1)\le6
\tag{6}
\]
whenever both ranks exist. If the selected count s=L-j<=2 the bound is immediate. Otherwise use the gap-tuple coupling there: remove the last internal gap g_(s-1), of value h=0,1,2. Before removal, the two affected deletion indicators are one internal (merged cap 2), one final (merged cap 1). For h=0 at most two old indicators can be lost; for h=1 the final indicator is zero, so at most one; for h=2 both are zero. The new merged adjacency can only offset the loss. Then add h+1 units to the remaining gaps by the LC conditional-sum coupling, each unit losing at most two indicators. The total decrease is at most 2+2=4, 1+4=5, or 0+6=6, respectively. All other indicators unchanged. Taking expectation and using monotonicity proves (6).

For a product W of any H,K factors, its conditional rank allocations at j,j+1 have a coupling moving exactly one coordinate by +1 (Section 2 of the preceding manuscript). Thus the global expected legal-extension count E_W(j) satisfies the same bound 6 and is nonincreasing. Also E_W(j)<=N-j, since there are only N-j unomitted vertices. The same relation E_W(j)=(j+1)W_(j+1)/W_j holds by downward closure.

### 3.2 Weight each restriction by its excluded probability

For a single active leg, split H_L=K_L+D_L, where D_L=x²H_(L-3) for L>=3, and D_1=x. By prefix monotonicity and the conditioning on a fully selected first three vertices,
\[
K_L\le_{\rm lr}D_L\le_{\rm lr}x^2K_L.
\tag{7}
\]
For L=1 these are immediate. For L>=3 the first order follows from the prefix upper/lower split, the second from H_(L-3)<=lr K_L. Let W be the product of all other H/K factors in a sequential chain of restrictions, F=(K_L+D_L)W, B=K_L W, D'=D_L W. The same LR orders hold for B,D'. Work at j>=N/4 with B_j>0 and j>=11. Write p=D'_j/F_j for the excluded fraction. If D'_j=0 then D'_(j+1)=0, since its interval support starts at 1 or 2 and j>=11. Otherwise, LR D'<=lr x²B gives
\[
D'_{j+1}/D'_j\le B_{j-1}/B_{j-2},
\]
with B_(j-2)>0 by downward closure. Importantly, the next display uses **coefficient ratios**, not an incorrect mixture of extension counts of families with different mandatory omissions:
\[
\begin{aligned}
E_F(j)-E_B(j)
&=(j+1)p(D'_{j+1}/D'_j-B_{j+1}/B_j)\\
&\le p\left(\frac{j+1}{j-1} E_B(j-2)-E_B(j)\right)\\
&\le p\left(12+\frac{2(N-j+2)}{j-1}\right)
\le 19p.
\end{aligned}
\tag{8}
\]
The first term 12 uses (6) at the preceding two ranks; the final inequality uses N<=4j and j>=11 (18+10/(j-1)<=19). The decrease is nonnegative by LR. This handles terminal ranks with zero next coefficient as well.

At a rank where K_j>0, let p_1,...,p_k be the excluded fractions along the chain of all active restrictions. Then a_j=k_j/u_j=product(1-p_h), and with S=sum p_h,
\[
E_U(j)-E_K(j)\le19 S,\qquad S\le-\log a_j.
\tag{9}
\]
Length-two restrictions need not be applied because H_2=K_2. The improvement over a bound proportional to k is essential for the complementary family.

## 4. Proof of Theorem A

If k>=230 the previous theorem applies. Suppose t>=360 and k<=229. Then b>=131, N>=2t-k>=491. For the middle interval l<i<=M, j=i-2>=N/4>=11 and E_U(j)>=j+1. If V_j=0, all later V coefficients vanish, so local LC is immediate from U. Otherwise a=a_j>0. Put q_j=v_j/u_j and delta=q_j-q_(j+1)>=0. By (1),
\[
q_j\ge (1-2^{-b})a\ge(99/100)a.
\tag{10}
\]
By (2), (9), and a_j-a_(j+1)=a(E_U-E_K)/E_U,
\[
\delta\le\frac{a(19S+1/100)}{j+1}.
\tag{11}
\]
Indeed 168t2^-b<=168(229+b)2^-b<1/100 for b>=131 (even b>=24 suffices), and N>=j+1. This also covers J=0.

Now set r=u_i/u_(i-1)>=1, s=u_(i+1)/u_i<=r, R'=u_(i-1)/u_(i-2)>=r, and p=v_(i-1)/v_(i-2)>=0. The coefficient ratios of V are defined whenever the denominator is positive; zero tails are handled by zero padding. If p>=r, the mixed part
\[
2u_i v_{i-1}-u_{i-1}v_i-u_{i+1}v_{i-2}
\]
is nonnegative, since V<=lr U gives v_i/v_(i-1)<=r and s<=p. If p<r, use LC of V (Theorem B) to get v_i<=p² v_(i-2), and u_(i+1)<=r u_i. Then the mixed part is at least
\[
-u_i v_{i-2}(r-p)^2/r.
\tag{12}
\]
This square loss is the cancellation of the first-order error. Since r-p<=R'-p=R' delta/q_j and v_(i-2)=q_j u_(i-2), divide by u_i² to bound the magnitude of (12) by (R'/r²)delta²/q_j. The pure V determinant is nonnegative by Theorem B, so the only loss to absorb is this expression.

Apply (6) to global U:
\[
R'\le (i r+6)/(i-1),\qquad R'/r^2\le1+7/(i-1)\le1+28/N.
\]
ULC of U gives relative curvature c_i=(N+1)/((i+1)(N-i+1)). Divide the square loss by c_i. With m=i-1=j+1>=N/4, use (m+2)(N-m)/(m²(N+1))<=3(1+8/N)/(N+1). Equations (10)–(11) thus give the relative loss bound
\[
\frac{300}{99}\frac{(1+28/N)(1+8/N)}{N+1}\,
a(19S+1/100)^2.
\tag{13}
\]
By (9) this last factor is at most f(w)=exp(-w)(19w+1/100)^2, w=-log a>=0. Differentiating gives a global maximum at w=2-1/1900, value 4*19² exp(-2+1/1900)<200. For k>=81, (1) gives w>=k log(22/21)>=81/22; beyond that point f decreases and f(81/22)<150. Both numerical inequalities follow by the rational lower Taylor sums for exp at the indicated positive arguments (orders 7 and 8 respectively). No floating-point approximation is used.

If k<=80, N>=720-k>=640; at N=640 the rational prefactor in (13) times 200 is strictly less than 1. If 81<=k<=229, N>=720-229=491; at N=491 the prefactor times 150 is strictly less than 1. The prefactor decreases with N. Both exact base inequalities are checked by multiplying positive integers (see regression). Therefore the mixed loss is strictly smaller than the U curvature throughout l<i<=M. The middle LC inequalities for R hold strictly. The initial increase and final decrease in Section 1 finish the proof of unimodality. This proves Theorem A with an overlap of 41 total-leg counts with the published range, not just a limit in the number of non-length-two legs.

## 5. Reproduction and status

[Exact regression](../sims/spider-all-many-legs-agent41.py) imports the preceding theorem's exact leg tables and also directly enumerates the two-color leg fibers:
- 9,840 leg status patterns up to length 8, including 1,103 nonzero first-color decompositions (4);
- 12,000 deterministic seeded mixed hub-fixed fibers, all symmetric unimodal;
- 41,750 exact sharper adjacent local expected-extension differences through length 250;
- 4,309 exact event-weighted global comparisons (8);
- nine large spiders, including 360 legs with N=491,640,720 and active counts 0,80,229, and 401 legs with a single length-250 leg; every checked middle determinant and full unimodality passed;
- all rational exponential and prefactor inequalities passed.

The unbounded proofs are analytic; these tests are diagnostics and not the basis for extrapolation. Run the new script with Python 3 beside spider-many-active-agent41.py. The independent all-spider implication is conditional only on the cited at-most-400-leg result; the new >=360-leg theorem and weighted fixed-hub theorem have no such dependency. Next action: independent review of the fiber decomposition and event-weighted ratio estimate, then either accept the published bounded-leg theorem as a justified external dependency or remove the recurrence concern with a separate direct proof. A full arbitrary-length mode-adjacency statement is not proved here and is stronger than unimodality.
