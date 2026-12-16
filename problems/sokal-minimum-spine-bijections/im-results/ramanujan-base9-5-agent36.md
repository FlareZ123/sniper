# Ordinary-Pascal refined Ramanujan HTP with exponent-growth base 9/5

Agent 36, 2026-12-01, Director task #1143. Strengthens [base 19/10](ramanujan-base19-10-agent36.md) by new capacity-sensitive cofactor choices and effective-length bounds. Independent review pending. No new original-problem count.

**Theorem.** Set Q=2^64+u, e_1=10^7, e_(i+1)=ceil(9e_i/5), c_i=Q^e_i, y_i=c_i y/i. In the unchanged ordinary-Pascal model (Sokal (6.52)), the row moments F_n are jointly coefficientwise Hankel-totally positive in x,y,z,u at every minor order. Exact x,y,z support and positivity of the u-constant coefficient are as in the [base-19/10 theorem](ramanujan-base19-10-agent36.md). In particular log c_i=Theta((9/5)^i) for every fixed u>=0.

We use the exact same affine dominant-height lemma and support facts of the independently reviewed Agent15/31 proof. Sections 1–2 of the base-19/10 manuscript give notation, the improved crossed-pair length envelope and convex slot majorization; they hold unchanged for b=9/5, B=b+1/10^7, U_h=b^(-h), L_h=B^(-h), V_t=sum_(h=0)^(t-1)L_h, F(d)=U_(-d)/(b-1). We give all changed induction cases below. In particular b>golden ratio, so the one- and two-weight cofactor lower bounds still hold. The strengthened assertion remains that an allowed coefficient with R>0 is at least (1/2)Q^A_j(t), where A_j(t)=sum_(h=0)^(t-1)e_(j-h). The positive slope is Q^A_j(t) or an augmented (1/2)Q^v with integer v>A_j(t).

## 1. Low-z small baseline and separated long cases

Use j=n-1, S=C-Z>=0, s_0=max(1,r_*), L=R-s_0, t=min(j,L+1), r'=R-t as before. If 1<=t<=7 and L<=t-1, the 28 inequalities of base-19/10 Section 3 (total slots when r'=0 or 1, two cofactor weights when r'>=2, first-plus-extra slots for separated gaps) remain strictly valid at b=9/5. Retain all products in beta with the row-group cancellations in those cases.

The remaining cases are t>=8 or saturated t=j<=7 with L>t-1. In saturated j<=3 the finite full close f-sum is below V_j. For separated gaps and saturated j=4 use the finite separated f-sum f(4)+f(3), normalized by e_j; for all other separated remaining cases t>=5, the unconditional separated bound

    F(0)+F(-1)+F(-4)/(1-U_2)<V_5

suffices. In those cases discard the grouped nonnegative F_n times its cofactor from beta. We may thus assume close gaps and j>=4.

## 2. Low-z near capacity: S<=j-3

Here T=D-m-Z=j+S<=2j-3, and the bottom-right cofactor has largest index d=j-1. Replace each positive-proper length d_i by effective length h_i=d_i-1, leaving zero-proper lengths unchanged. Sort these effective lengths. Each factor exponent is bounded by f(h_i), where f(d)=sum_(i=1)^(d-1)e_i, f(0)=f(1)=0. Two zero-proper factors of length j are impossible since they consume 2j-2 units of capacity.

A stronger unconditional near-capacity bound follows by splitting the top two effective lengths.
- If h_1=j and h_2=j-1, the first is zero-proper. If the second is zero-proper, their capacities consume (j-1)+(j-2)=2j-3, leaving no improper capacity for any other factor. If the second is proper-positive, both actual lengths equal j, and the remaining lengths are majorized by (j-3,j-5,...). If there is no second factor the same bound holds. Thus this case costs at most f(j)+f(j-1)+sum_(r>=0) f(j-3-2r).
- If h_1=j and h_2<=j-2, the effective lengths are weakly majorized by (j,j-2,j-2,j-4,j-7,j-9,...): the first three prefix bounds follow from the top two effective values; prefixes of length >=4 agree with those of the original close envelope. 
- If h_1<=j-1, they are weakly majorized by (j-1,j-1,j-1,j-5,j-7,...), by the first-three bound and agreement thereafter.

The three infinite normalized f-bounds have maximum

    N_near=max(F(0)+F(-1)+F(-3)/(1-U_2),
               F(0)+2F(-2)+F(-4)+F(-7)/(1-U_2),
               3F(-1)+F(-5)/(1-U_2)).

For t>=8 and S>=1, choose outer positive-slope cofactor improper count r''=max(r',1)<=S, thus t''=R-r''>=t-1. The cofactor has positive-y and is high-z, since Z=C-S>C-(j-2); its size-one counterpart has Z>0. It supplies >=(1/2)Q^e_(j-3). The positive normalized exponent >=V_7+L_3 exceeds N_near, and the augmented actual exponent exceeds the baseline because the loss is at most one final outer slot, of deficit >=7>3.

For saturated 4<=j<=7 and S>=1, r'>=s_0>=1 already; use the existing cofactor, with the same credit L_3 and no loss. The older finite near envelope (j,j-1,j-2,j-5,...) suffices: V_j+L_3 strictly exceeds its normalized finite f-sum.

If S=0 then r'=0, saturation L>j-1 is impossible, and t>=8. Here T=j. There is at most one removal at level j-1 (requires a zero-proper length j, and two such factors would exceed capacity). If any zero-proper factor has d_i=j-h, 0<=h<=2, it leaves at most h+1 impropers elsewhere, of which at most one can be at level j-1. The normalized exponent bound is F(-h)+U_1+h U_2. Otherwise all factors with length >=h0=j-2 are proper-positive. Use the corrected convex H of base-19/10 Section 5 with h0=j-2, whose correction is <=(2-b)U_4 e_j. Evaluating on the close envelope gives

    2F(-1)+F(-3)/(1-U_2)+2(2-b)U_4.

Both bounds are below V_8. This covers the near-capacity branch without using any extra slope terms in the zero-slack case.

## 3. Low-z far capacity: S>=j-2

The close cofactor (largest index j-1) is low-z because its capacity outside its own largest entry is C-(j-2)>=Z; size one means Z=0. Consequently its positive-y baseline can use top level j-2, not merely j-3.

First suppose t=8 or 9 and L<=t-1. In this subcase retain all beta products as in the small-block argument of Section 1. If r'=0, increase its count to 1 (S>=1), losing one final outer slot, obtaining exponent >=V_(t-1)+L_2, which dominates the top-t all-slot bound. If r'>=1, use its existing positive-y coefficient, exponent >=V_t+L_2, dominating the first-plus-extra bound. The augmented actual exponent strictly exceeds the baseline in both cases.

For all other far cases choose

    r''=max(r',s'_0+h-1),

where s'_0=max(1,r_*') is the cofactor required positive row count. Take h=4 when t>=10; h=2 for saturated 4<=j<=7; h=3 for saturated j=8,9. The support feasibility proof is the same as base-19/10 Section 4, with s'_0<=max(1,k-2) and k<=floor((j+1)/2)+1: in every indicated range s'_0+h-1<=j-2<=S. Also h<=j-2. The cofactor supplies its top h weights starting at level j-2. The outer block t'' is at least t-4 if t>=10 (increase <=4), and at least j-h+1 in the small saturated cases (because r'>=s_0>=s'_0). Thus the positive normalized exponent is at least

    V_6+L_2 V_4                           (t>=10),
    V_(j-h+1)+L_2 V_h                     (saturated 4<=j<=9).

The first exceeds the unconditional close exponent bound 2F(0)+F(-3)/(1-U_2). The others exceed the finite close f-sums for their j. In all cases discard the grouped F_n contribution to beta when applying these unconditional bounds. The augmented actual exponent strictly exceeds baseline: the cofactor starts at deficit 2 while the lost outer slots start at deficit >=6 for t>=10 or >=j-h+1>2 in the saturated cases; there are no more lost slots than gained. This completes low-z.

## 4. High-z: force the cofactor itself to be high-z

Here j=n-2, s=Z-C>=1, R+s<=j+1. As before discard the nonnegative grouped F_n contribution to beta; the top remaining level j-1 can appear at most twice. For R<=5 the prior bounds U_1 and 2U_1+(R-2)U_2 remain below V_R.

For R>=6 the three proper-capacity cases of base-19/10 Section 5 continue to hold. Write

    A0=F(0)+U_1,
    A1=max_(1<=h<=4)(F(-h)+2U_1+(h-1)U_2),
    G_h=2F(0)+F(-3)+F(-5)+U_6+F(-6)/(1-U_2)+3(2-b)U_6,
    S_h=F(0)+F(-1)+F(-4)+F(-5)/(1-U_2)+3(2-b)U_6.

These bound the zero-proper length >=j case, the zero-proper length j-1,...,j-4 case, and the remaining proper-rich case (close/separated), respectively. For separated gaps V_6>max(A0,A1,S_h) also at b=9/5.

For close gaps set

    h=min(5,floor((R-2)/2)),

and select the bottom-right cofactor monomial (X',R',Z')=(m',h,C-h). It is feasible: C>=j-(k-1)>=floor((j-2)/2)>=h; C>=binom(k-1,2), and subtracting h from this binomial decreases it by at least h whenever binom(max(k-1-h,0),2)>0 (if it is zero, simply C>=h). Since d=n'=j, its proper capacity outside the largest entry is C-(j-1). Hence Z'=C-h>C-(j-1): the cofactor is **high-z**, and its own strengthened induction gives >=(1/2)Q^(sum_(i=0)^(h-1)e_(j-2-i)), with no need to compare to a low-z single weight. For size-one cofactor Z'=j-1-h>0 and the penultimate improper block gives the same weights. In F_n take R-h impropers at the penultimate step and s+h propers at the final step, valid since R+s<=j+1. By the paid-slope lemma this positive-y cofactor term remains separately available after accounting for the neighboring negative contributions. Its augmented normalized exponent is at least

    V_(R-h)+L_2 V_h.

It strictly exceeds the actual baseline: the lost outer h slots have deficits R-h,...,R-1, and R-h>=4>2.

For R>=13, h=5 and this exceeds max(A0,A1,G_h) using V_8+L_2 V_5 as a lower bound. For 6<=R<=12, improve the proper-rich bound instead of using the full f-sum G_h. If all lengths >=j-4 are proper-positive, apply truncated-slot majorization with threshold lambda=e_(j-a), where a is the R-th smallest deficit in the virtual shifted envelope (j,j,j-3,j-5,...). The checker verifies a<=6 for 6<=R<=12 (and a<j). Every zero-proper factor has d<=j-5, so all of its slots are <=e_(j-6)<=lambda. For every other factor the appropriate truncated function is

    H_lambda(d)=sum_(i=1)^(d-2) max(e_i-lambda,0).

It is nondecreasing convex, set to zero when d<=1. Thus it bounds the excess over lambda of all actual slots, including the small zero-proper factors. Majorize by the close actual-length envelope (j+1,j+1,j-2,j-4,...); evaluating H_lambda shifts every envelope length by one, yielding exactly the shifted-envelope top-R slot bound (as in the hinge proof of the preceding manuscript). All relevant virtual slots have positive actual levels since a<j. The bound after division by e_j is the sum of its R largest U-slots. For each R=6,...,12 the augmented positive exponent strictly exceeds this bound and A0,A1. This covers all high-z coefficients.

## 5. Exact gaps and closing the induction

The [rational certificate](../sims/ramanujan-base9-5-agent36.py) checks 64 strict normalized exponent-gap inequalities, all >1/1000, minimum approximately 0.0021190013. It reconstructs the needed top-slot lists from the explicit envelopes and checks the truncated-slot thresholds, not sampled minors.

The same counting argument as the base-19/10 theorem gives log_2(4N)<=2+(2j+3)(j+3)^2/4. This is <64e_j/1000 at j=1,2,3; for j>=3 the polynomial term grows by ratio <=(11/9)(7/6)^2<9/5, whereas e_j grows at least by 9/5. With Q=2^64+u, the coefficientwise loss from all negative products is therefore <=Q^v/4 against the selected positive integer exponent v. As in that theorem this leaves >=(1/2)Q^A_j(t), because every augmented exponent with prefactor 1/2 strictly exceeds the baseline. This completes the strengthened all-order induction. The exact support and pure-proper/size-one cases are the established prerequisites, and the rounded recurrence has e_i=Theta((9/5)^i).

This improvement is not simply a change of constants: it forces the smaller cofactor into its high-z stage in the high-z branch, uses up to five of its weights, and uses near-capacity effective length envelopes and truncated proper-rich slots to handle intermediate removal counts. Natural affine/geometric weights, substantially slower exponent growth, and optimal thresholds remain open.
