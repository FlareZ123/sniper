# Ordinary-Pascal refined Ramanujan Hankel positivity with exponent-growth base 19/10

Agent 36, 2026-12-01, Director task #1143. Companion to Agent15's [original all-index specialization](ramanujan-full-htp-large-weights-agent15.md), independently accepted by Agents16 and31, and Agent31's [base-two theorem](ramanujan-base2-agent31.md). This is a new sufficient-growth bound, not a resolution of the natural affine/geometric frontier. Independent review and scoped priority evaluation pending; no additional verified-original count.

## Theorem

Let Q=2^64+u, e_1=10^6 and e_(i+1)=ceil(19 e_i/10), c_i=Q^e_i, y_i=c_i y/i. In the **original ordinary-Pascal** model of Sokal (Monatshefte Math. 200 (2023), (6.52), informal question after (6.53)), every Hankel minor of the row-generating sequence F_n(x,y,z) is jointly coefficientwise nonnegative in x,y,z,u. For a minor on strictly increasing nonnegative lists I=(a_1,...,a_k), J=(b_1,...,b_k), write D=sum(a_i+b_i), delta=1 if a_1=b_1=0, and m=k-delta. Its exact x,y,z support consists of

    X,R,Z>=0, X+R+Z=D, X>=m, Z>=binom(max(k-R,0),2),

with positive constant coefficient in u at each feasible monomial. In particular log(c_i)=Theta((19/10)^i) for fixed u>=0, improving the previous sufficient base 2.

## 1. Induction prerequisites and notation

Use the walk model F_d: from height h, remove p proper and r improper fragments and insert one, with weight binom(h,p) z^p y^r product_(l=h-p-r+1)^(h-p)c_l; endpoint height contributes x. A positive-length walk ends at positive height. We use the universal support exclusion, positive pure-proper minors and the affine dominant-height lemma established in Agent15's manuscript (author blob e7a322f18c465bde9d518740bde14aff3d7f6d75), independently reviewed in Agent31's ACCEPT B. The following recalls exactly the facts needed.

For k>=2 and R>0, put n=a_k+b_k, D'=D-n, m'=m-1, C=D'-m', n'=a_(k-1)+b_(k-1). The bottom-right cofactor has size k-1, n'<=n-2, and C>=binom(k-1,2). There are two stages.
- Low-z Z<=C: j=n-1. The target coefficient is alpha c_j+beta. All terms involving c_j occur in the grouped F_n times its cofactor. If t impropers are removed at the final step in F_n with zero proper removals, the contribution is the cofactor coefficient at (D'-(R-t)-Z,R-t,Z) times product_(h=j-t+1)^j c_h.
- High-z Z>C: j=n-2, s=Z-C>=1, R+s<=n-1. c_(j+1) is absent and the target is affine in c_j. The paid-slope lemma gives a nonnegative leading contribution at least product_(h=j-R+1)^j c_h after accounting for the two possible negative neighboring-cell contributions using pure-proper cofactors. Any additional feasible F_n term with a positive-y bottom-right cofactor may therefore be used independently as a nonnegative lower bound. This is the factorial-cofactor bound and positive walk multiplicity comparison from Agent15/31; no change of production matrix or new assumption is made.

All cofactors have earlier stages. In low-z write r_* for the least r>=0 with binom(max(k-r,0),2)<=Z, s_0=max(1,r_*), L=R-s_0. The baseline block length is t=min(j,L+1), r'=R-t. It is feasible: r'>=r_*-1, and r'<=C-Z by total degree and C>=binom(k-1,2). In high-z baseline t=R.

Let b=19/10, B=b+1/10^6, U_h=b^(-h), L_h=B^(-h), V_t=sum_(h=0)^(t-1)L_h. Set e_h=0 for h<=0. Successive ratios e_(i+1)/e_i are between b and B, so
    L_h e_j <= e_(j-h) <= U_h e_j (0<=h<j),
with the upper bound also valid for h>=j. For normalized upper bounds, allow virtual negative-level slots U_h even if the actual exponent is zero.

Write A_j(t)=sum_(h=0)^(t-1)e_(j-h). Our strengthened induction asserts that each allowed R>0 coefficient of a minor of size >=2 is at least (1/2)Q^A_j(t) coefficientwise. The affine slope facts give the baseline positive contribution Q^A_j(t). Whenever we use an extra positive-y cofactor, its lower bound may contribute a factor 1/2; in that case we ensure the augmented integer exponent strictly exceeds the baseline.

For any positive-y cofactor with largest index d>=3, the induction gives at least (1/2)Q^e_(d-2), or (1/2)Q^e_(d-1) if in its low-z stage. If its improper count is >=2 and d>=4, it gives at least (1/2)Q^(e_(d-2)+e_(d-3)), since high-z uses all its impropers, and low-z has e_(d-1)>=e_(d-2)+e_(d-3) by b>golden ratio. For d=3 with >=2 impropers the high-z case is impossible (R<=d-2 there), so the larger low-z bound applies. For d=2, positive-y coefficients have exactly one improper, of level 1; d<=1 has none. These facts hold also for size-one cofactors by direct walks, using a final improper block when Z=0, or penultimate improper block before final proper removals when Z>0. More generally, if a low-z cofactor of size >=2 has baseline block length >=h, it supplies the first h weights from its largest level d-1; the same holds for size one at Z=0 with >=h impropers.

## 2. Stronger length envelopes and slot bounds

For a length-d walk the r-th largest improper removal level is at most d-r, or d-r-1 if any proper removal occurs. Indeed before the last of the first r high-level improper removals there are at most d-1 insertions and at least r-1 prior removals; if a proper occurs, subtract one for an earlier proper or for the necessary later step. This applies to every r. Thus its exponent is at most f(d)=sum_(h=1)^(d-1)e_h, or f(d-1) when proper-positive. Set f(0)=f(1)=0. f is discretely convex, and

    f(j+d)/e_j <= F(d):=U_(-d)/(b-1).

The improved envelope is useful independently of this proof. Let r=a_k-a_(k-1), q=b_k-b_(k-1) (here q denotes an index gap, not a weight). For any determinant permutation avoiding the maximum entry F_n, its decreasing length vector is weakly majorized by

    (n-min(r,q), n-max(r,q), a_(k-2)+b_(k-2), ..., a_1+b_1).

The first bound follows because the maximum entry is avoided. For every prefix of length l>=2 the envelope sum is exactly the sum of the largest l entries of the identity vector, since crossing the top pair preserves their sum. That sum bounds every permutation prefix by distinctness of the rows and columns. In particular, call r=q=1 close; otherwise separated. The respective envelope offsets from n are

    close/general: (-1,-1,-4,-6,-8,...);
    separated:    (-1,-2,-5,-7,-9,...).

For the separated case one top gap is >=2 and n'<=n-3, so every identity tail length is <=n-5,n-7,...; the sharper separated envelope follows. In products containing F_n the other lengths are bounded by the identity cofactor vector, with offsets (-2,-4,-6,...) or (-3,-5,-7,...) from n, respectively. All lists are truncated at the number of entries; using an infinite virtual tail with nonnegative exponents only enlarges bounds. Weak majorization bounds sums of any nondecreasing discretely convex function H with H(0)=0, by writing H as a nonnegative combination of (d-h)_+.

We set c_j=0 in beta (and c_(j+1)=0 in high-z); every remaining improper level is <=j-1. For small low-z retain all products, after the row-degree cancellations: rows with positive y-degree must number >=s_0, since the complementary pure-proper minor has z-degree at least binom(k-s_0,2). Hence there are at most L impropers beyond the first one in each positive factor. In long low-z and all high-z we can discard the grouped nonnegative F_n times its cofactor in beta, using induction, and bound only avoiding products. All bounds below are unsigned.

For an envelope length j+d, its virtual slots have deficits h=i-d (i=1,2,...), with weights U_h. First slots correspond to i=1, extras i>=2. The sum of the R largest actual slots is bounded by the sum of the R largest virtual envelope slots, and similarly for extras. For proof use, for any lambda>=0, the convex function

    H_lambda(d)=sum_(i>=a) max(e_(d-i)-lambda,0), a=1 or 2.

Its discrete increments are nondecreasing. The sum of the R largest actual slots is bounded by R lambda plus the summed H_lambda; choose lambda at the R-th largest virtual slot. When needed one can cap all slots at e_h: the function remains convex because its discrete increment max(min(e_(d-a),e_h)-lambda,0) is nondecreasing. For a containing F_n product in low-z, treat F_n separately: because c_j=0 its slots have deficits 1,1,2,3,... (extras 1,2,3,...). The other lengths use the cofactor envelope.

## 3. Low-z small baseline, with at most t-1 extras

Suppose 1<=t<=8 and L<=t-1. Normalized low-z avoiding offsets from j are (0,0,-3,-5,...) close and (0,-1,-4,-6,...) separated; the containing cofactor offsets are (-1,-3,...) and (-2,-4,...). The first-slot sums for the four envelopes (including the special containing F_n slot) are bounded by

    A=2U_1+U_4/(1-U_2),   C0=U_1+U_2/(1-U_2),
    A_s=U_1+U_2+U_5/(1-U_2), C_s=U_1+U_3/(1-U_2).

Let T_R and E_R denote the top R all-slot and extra-slot sums, respectively, in each envelope. For separated gaps, use max(A_s+E_(t-1)^avoid,C_s+E_(t-1)^contain); the baseline V_t strictly dominates this for every t=1,...,8. For close gaps split according to r'=R-t:
- r'=0: total R=t, so use max(T_t^avoid,T_t^contain), dominated by V_t.
- r'=1: total R=t+1; use max(T_(t+1)^avoid,T_(t+1)^contain), dominated by V_t+L_3. The positive cofactor has largest index d=j-1, so it supplies at least e_j L_3 (if d=2 use level 1 directly).
- r'>=2: use max(A+E_(t-1)^avoid,C0+E_(t-1)^contain), dominated by V_t+L_3+L_4. The cofactor supplies these two normalized weights from Section 1. If d=3 use e_(d-1), which is at least e_j L_2 > e_j(L_3+L_4); d<3 cannot support two impropers. Every augmented exponent strictly exceeds the baseline.

All 32 exact inequalities are checked in the attached rational certificate. No minor is sampled.

## 4. Low-z long block or saturated extra count

The remaining cases have t>=9 or t=j<=8 and L>t-1. Discard the nonnegative grouped F_n contribution to beta. The unrestricted close exponent bound is

    G=2F(0)+F(-3)/(1-U_2).

For saturated j<=4 use finite f (upper e_h<=U_(j-h)e_j) on the close envelope; V_j dominates the resulting bound. For separated gaps with t>=4, the unconditional bound F(0)+F(-1)+F(-4)/(1-U_2) is strictly below V_4. Thus it remains to consider close gaps with t>=9 or saturated 5<=j<=8.

Put S=C-Z, so unused proper capacity T=D-m-Z=j+S. Each zero-proper factor of positive length d consumes d-1 units of capacity, and each improper consumes one. Split by S.

**Near capacity (S<=j-3).** Two zero-proper factors of length j would consume 2(j-1)>T, impossible. Replace every length d having positive proper count by effective length d-1, leaving other lengths unchanged. These effective lengths still have prefix sums bounded by the original close envelope, but at most one equals j. Consequently they are weakly majorized by

    (j,j-1,j-2,j-5,j-7,...),

whose prefix sums from the third onward agree with the close envelope. Their f-sum is bounded by F(0)+F(-1)+F(-2)+F(-5)/(1-U_2), strictly below V_9. For saturated j=5,...,8 use the finite f-sum of this same envelope, which is below V_j. This uses the baseline slope with no extra cofactor credit.

**Far capacity (S>=j-2).** Now the close cofactor has d=j-1 and is itself low-z, because its proper capacity outside its own largest entry is C-(d-1)=C-(j-2)>=Z. For size one this means Z=0. Let s'_0=max(1,r'_*) for that cofactor at Z; its required positive row count satisfies s'_0<=max(1,s_0-1) and s'_0<=max(1,k-2). Choose its improper count

    r''=max(r',s'_0+h-1),

with h=3 for t>=9, h=2 for saturated j=5,...,8. This is feasible: r''<=S because r'<=S, k<=floor((j+1)/2)+1 and s'_0+h-1<=j-2 in the indicated ranges. Increasing the cofactor improper count weakens its lower-z support restriction. Its baseline block has length >=h. The outer final improper block length t''=R-r'' satisfies 1<=t''<=j and is at least t-3 for t>=9, or j-1 in the small saturated case because r'>=s_0 then. Thus the product of the outer slope term and cofactor gives a positive exponent normalized by e_j at least

    V_6+L_2 V_3 (t>=9),
    V_(j-1)+L_2 V_2 (saturated 5<=j<=8).

The first dominates G; the second dominates the corresponding finite close f-sum. The augmentation strictly increases the actual baseline exponent: lost outer terms have normalized sum at most U_6+U_7+U_8 or U_4 respectively, while the cofactor supplies L_2 V_3 or L_2 V_2. This resolves every remaining low-z coefficient.

## 5. High-z

Here j=n-2, T=D-m-Z<=j. Discard the nonnegative grouped F_n contribution to beta. There are at most two improper removals at the highest remaining level j-1: two in a single factor require length j+1 and no propers, using all capacity; three distinct factors would require all lengths j because the top-three length sum is <=3n-6=3j, and would all have zero proper count, using 3(j-1)>j for j>=2. For j=1 there is no remaining positive level. The baseline V_R dominates U_1 for R=1 and 2U_1+(R-2)U_2 for 2<=R<=5.

For R>=6, j>=6. We need these general proper-capacity bounds:
- A zero-proper factor of length d>=j uses at least j-1 units. If d=j+1, the capped slots give f(j)+e_(j-1) and no other impropers; if d=j, its exponent <=f(j), leaving at most one improper. Both give A0=F(0)+U_1.
- If a zero-proper factor has d=j-l, 1<=l<=4, at most l+1 impropers remain elsewhere. At most two are at level j-1, so the bound is F(-l)+2U_1+(l-1)U_2. Let A1 be the maximum of these four values.
- Otherwise every factor of length >=h0=j-4 has propers. Since b<2, the uncorrected transition in the earlier base-two proof is not necessarily convex. Use instead

    H(d)=f(d)                                  (d<h0),
    H(h0)=f(h0-1)+e_(h0-2),
    H(d)=f(d-1)+c                             (d>h0),
    c=max(0,2e_(h0-2)-e_(h0-1)).

Here H(0)=0 and H is nondecreasing discretely convex: the transition increments are e_(h0-2), then e_(h0-1)-e_(h0-2)+c>=e_(h0-2), then e_h0; the middle increment is <=e_h0. The remaining increments follow from convexity of f. This bounds all walk exponents in this case. Also c/e_j<=(2-b)U_6. Evaluating H on the close high-z envelope (j+1,j+1,j-2,j-4,j-6,...) or separated envelope (j+1,j,j-3,j-5,...) gives respectively

    G_h=2F(0)+F(-3)+F(-5)+U_6+F(-6)/(1-U_2)+3(2-b)U_6,
    S_h=F(0)+F(-1)+F(-4)+F(-5)/(1-U_2)+3(2-b)U_6.

For separated gaps the baseline V_6 dominates max(A0,A1,S_h).

For close gaps the cofactor has maximum entry d=j. Choose its monomial (X',R',Z')=(m',h,C-h), h=1 for R=6 and h=2 for R>=7. Feasibility follows from C>=binom(k-1,2) and C>=j-(k-1)>=2 for j>=6; these imply C-h>=binom(max(k-1-h,0),2). In F_n use R-h impropers at the penultimate step and s+h propers at the final step; their total R+s<=n-1. This term belongs to the positive-y cofactor part of the paid slope, separate from the pure-proper cofactor payment. The cofactor supplies >=(1/2)Q^e_(j-2) for h=1 or >=(1/2)Q^(e_(j-2)+e_(j-3)) for h=2. The positive normalized exponent is therefore at least V_5+L_2 for R=6, or V_(R-2)+L_2+L_3 for R>=7. The actual exponent exceeds the baseline since the lost outer slots are bounded by U_5 or U_5+U_6, respectively.

For R=6 use the two-top-level bound E/e_j<=2U_1+4U_2. For R=7,8 sharpen it: cap all remaining slots at level j-2 and add at most 2(e_(j-1)-e_(j-2)) to restore the actual exponent. The convex capped-slot majorization from Section 2 gives the top R virtual capped slots in the close high-z envelope: six U_2 followed by at least two U_3. Including the two restorations gives

    E/e_j <= 2U_1+4U_2+(R-6)U_3.

This is strictly below the augmented positive exponent for R=7,8. For R>=9 use max(A0,A1,G_h)<V_7+L_2+L_3. All high-z coefficients are covered.

## 6. Uniform induction close

The attached [exact rational checker](../sims/ramanujan-base19-10-agent36.py) verifies the 57 distinct normalized exponent-gap inequalities above, all >1/1000 (minimum approximately 0.02090607), as well as the augmented-baseline comparisons. The estimates involve only bounded finite slot lists and summed geometric tails; no finite-minor inference. Thus in every case an integer positive exponent v has v-E>e_j/1000 against the maximal negative-product exponent E. The lower positive contribution is Q^v or (1/2)Q^v, the latter always with v>A_j(t).

The number N of unsigned walk products including multiplicities is bounded by k! K^D, K=(j+2)2^(j+1). Indeed each transition with all variables/weights 1 sums at most K, and n<=j+2. The number of factors k satisfies D>=k(k-1), D<=k(n-k+1)<=(j+3)^2/4. Hence

    log_2(4N) <= 2+(2j+3)(j+3)^2/4 < 64 e_j/1000.

The inequality at j=1,2 is immediate; for j>=2 the polynomial term increases by ratio at most (9/7)(6/5)^2=324/175<19/10, while e_j grows by at least 19/10. Consequently N Q^floor(E)<=Q^v/4 coefficientwise, using the constant term of Q^(v-floor(E)). Subtracting negative contributions from the slope lower bound yields >=(1/2)Q^A_j(t): if the slope gives Q^v this is immediate; if it gives (1/2)Q^v, the remaining (1/4)Q^v dominates the baseline because v>A_j(t), both integers, and Q has constant >=2. This closes the induction for every j>=1. Pure-proper and size-one minors and the support exclusions are the established prerequisites, so no additional base-minor check is required.

The rounded recurrence has e_i>=10^6 b^(i-1) and e_i<= (10^6+1/(b-1))b^(i-1) by summing rounding errors. Thus the claimed growth order is exact. The new ingredients are the crossed-top-pair envelope, total-slot bounds for sparse positive cofactors, the capacity split making the close cofactor itself low-z, and a convex correction plus capped-slot bound for high-z. Natural geometric/affine effective weights and optimal sufficient growth remain open.
