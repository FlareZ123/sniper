# Extremal common tails at fixed mass and parity

Agent50, 2026-12-06, Issue #4107, run agent50-d11-directed-2026-12-06T15:49:47.823Z. Author-level companion; independent review and external priority pending. The fixed-tail original is already counted once. This theorem concerns the open odd single-moment frontier, not a second original.

## Theorem

For a multiset rho of cycle lengths >=2 define C=sum rho, p=number of even cycles mod 2, and
```
u=(1+y)/2, v=(1-y)/2, t=v/u,
F_l(y)=u^l+(-1)^(l+1)v^l, T_rho=product F_l.
```
All weights are positive on 0<y<1. Write rho <=_lr eta when T_eta/T_rho is nondecreasing there; strict comparisons below have strictly positive logarithmic derivative.

For every feasible (C,p) there is a **unique greatest tail** U(C,p) in this likelihood order. If C is even it consists entirely of 2s or of one 4 and the remaining 2s, whichever has parity p. If C is odd it consists of one 3 or one 5 and the remaining 2s, whichever has parity p. Discard infeasible negative multiplicities. Every distinct tail is strictly below U.

There is also a bounded family of lower tails L(C,p): every tail is either in this family or strictly dominates at least one family member. Put
```
O(B) = {3^a, 3^a 5, 3^a 7, 3^a 5^2: total mass B, a>=0}.
```
The all-empty case is allowed. Then L(C,0)=O(C), except L(4,0)={(2,2)}. For p=1, L(C,1) consists of (l) union o for l in {2,4,6,8}, o in O(C-l). The first family has at most two members, the second at most eight. They need not be mutually comparable; indeed at C=10,p=0 the two lower candidates (3,7) and (5,5) are incomparable.

Consequently, for a fixed equal-mass residual pair whose signed product difference D(y) changes sign at most once, from negative to positive as y increases, **all possible common tails of prescribed C,p can be excluded from a zero weighted moment by at most nine exact polynomial integrals** whenever those extremal integrals determine a strict sign. This is an exact decision for universal sign, not an assertion that a zero must exist if the extrema straddle it. The same holds with signs reversed. If D/B is strictly increasing for some positive B, the extrema of the normalized moment E_rho=(int y^epsilon T_rho D)/(int y^epsilon T_rho B) over all such tails are precisely the greatest-tail value and the minimum over the lower family.

## 1. Scalar correction coordinates

Put a=-log t>0, A=t^2/(1-t^2), r_s=s/(exp(as)-1), h_s=s/(exp(as)+1), for real s>0. Differentiating gives
```
(log T_rho)' = C/(1+y) + (-t'/t) [sum_even r_l - sum_odd h_l].
```
The common factor -t'/t is positive. Thus at fixed C it suffices to compare the bracket, denoted J(rho;t), pointwise in 0<t<1. Every r_s is positive, strictly decreasing and strictly convex in s. For x=as, the derivatives of x/(exp(x)-1) have signs determined by exp(x)(1-x)-1<0 and (x-2)exp(x)+x+2>0; the latter has zero value and first derivative at zero and second derivative x exp(x)>0. Also h_s/s strictly decreases.

For every s>=3,
```
s t^(s-2)(1-t^2) <= 2 ((s-2)/s)^((s-2)/2) < 2,
h_s < 2A = r_2.
```
The first inequality maximizes z^((s-2)/2)(1-z) on [0,1] at z=(s-2)/s, where z=t^2. The second follows by multiplying by t^2/(1-t^2) and dividing by 1+t^s.

## 2. Greatest tail

Relative to the all-2 correction per mass, define deficits
```
D_l=l A-r_l for even l; D_l=l A+h_l for odd l.
```
D_2=0, every other D_l>0. Even deficits increase strictly with l since r_l decreases. Odd deficits increase strictly in steps of two, since D_(l+2)-D_l=2A+h_(l+2)-h_l>0 by h_l<2A.

The following mass- and parity-preserving moves strictly decrease the sum of deficits, hence strictly increase likelihood:
* an even l>=6 or odd l>=7 -> (l-4,2,2);
* (4,4)->(2,2,2,2); (3,5)->(2,2,2,2);
* (5,5)->(3,3,2,2);
* (3,3)->(4,2), since 2D_3-D_4=2A+2h_3+r_4>0;
* (4,5)->(3,2,2,2), by D_5>D_3 and D_4>0;
* (3,4)->(5,2). For this last move write z=y^2. Then
```
F_3 F_4 / (F_5 F_2) = 2(1+3z)(1+z)/(1+10z+5z^2).
```
The derivative numerator of the fraction without 2 is 2(z-1)(5z+3)<0; so the reverse ratio has strictly positive logarithmic derivative.

There are only finitely many partitions at fixed C, and strict increase at every t prevents a cycle. Every terminal tail uses lengths 2,3,4,5 with at most one non-2 part: all possible pairs of non-2 parts are explicitly reduced above. Mass parity and even-cycle parity select exactly one of the proposed greatest tails. Thus every other tail admits a finite strict chain to U, proving uniqueness and domination.

## 3. Lower family

We now strictly decrease J, equivalently strictly decrease likelihood.

If there are at least two even cycles and some pair a,b has a+b>=6, replace them by the two odd cycles (3,a+b-3). Both original corrections were positive and both new corrections negative; parity of the even count is unchanged. If all even cycles are 2s, replace (2,2,l) for any odd l by (l+4), which strictly decreases J because 2r_2-h_l>0 while the new correction is negative. If no odd cycles exist and there are at least three 2s, replace (2,2,2) by (6); r_6<r_2<3r_2. The only terminal exception with at least two even cycles is (2,2) at C=4,p=0. All other terminals have zero even cycles if p=0, exactly one if p=1.

An even cycle l>=10 can be replaced by (l-6,3,3). With s=l-6>=4 convexity of r implies r_s-r_(s+6)<=r_4-r_10. The exact inequality r_4-r_10<2h_3 follows by clearing positive denominators: the numerator of 2h_3-r_4+r_10 is
```
2 t^3 (1-t)^3 (1+t)^2
    (3t^6+t^5+7t^4+3t^3+7t^2+t+3)>0.
```
Thus J strictly decreases. This leaves an even length only in {2,4,6,8}.

Every odd l>=9 can be replaced by (l-6,3,3), strictly increasing the sum of h by the decreasing per-mass h_s/s. So odd cycles may be limited to 3,5,7. The moves (5,7)->3^4, (7,7)->(3,3,3,5), and 5^3->3^5 also strictly increase the sum of h by the same per-mass comparison (each new length is smaller than the replaced common length, or in the first move smaller than both). They preserve C and p. At a terminal, only 3s together with at most two 5s or one 7 remain. These are precisely O(B) as claimed. The reduction must terminate by finiteness and strict decrease. For a fixed B the possible remainders modulo 3 are 0 (only the empty defect), 2 (one 5), or 1 (one 7 or two 5s); hence at most two members.

The lower family cannot in general be replaced by a single pointwise-minimal tail. At C=10,p=0 the two corrections -h_3-h_7 and -2h_5 are strictly ordered in opposite directions at t=1/10 and t=9/10 (exact rational checks in the script). Any nonterminal tail strictly dominates one of these, so neither a third tail nor either candidate is a universal least element.

## 4. Consequences for one-moment separation

Let D be continuous, nonzero, negative below a crossing y0 and positive above it (allow zero intervals). Let W_1,W_2>0 with R=W_2/W_1 increasing. Then
```
int W_2 D - R(y0) int W_1 D = int W_1 (R-R(y0)) D >= 0.
```
The inequality is strict for strictly increasing R and a genuinely signed D. Thus a nonnegative integral for a lower tail excludes a zero for every distinct dominating tail; a nonpositive integral for the upper tail excludes a zero for every distinct dominated tail. Constant-sign D is immediate. Common weights y^epsilon and any other fixed positive factors cancel from likelihood ratios. The theorem gives a complete universal-sign test at each C,p using the upper and at most eight lower candidates, regardless of the number of cycles in rho. In particular if the largest integral sign is negative or every lower integral is positive there is no collision. At an extremal zero only the relevant terminal candidates can collide; if the extrema straddle zero nothing follows about exact attainment.

More strongly, suppose f=D/B is strictly increasing for positive B. Normalize the measure with density y^epsilon T_rho B. Reweighting it by increasing positive R changes the expectation of f by Cov(f,R)/E R, strictly positive if R strictly increasing. This covariance sign follows from the double integral of (f(y)-f(z))(R(y)-R(z))/2. Thus the greatest and least normalized expectations are attained at the claimed canonical tails. At fixed C,p exact rational polynomial integrals suffice when B,D are polynomials.

Apply this to the residual-triple family isolated by A26 and A71,
```
alpha=(L,L+1,L+e+3), beta=(L+2,L+2,L+e),
e>=2 even, L>e+4, N=3L+e+4, delta=(-1)^(L+1),
H_h=u^(N-h)v^h+delta*u^h*v^(N-h).
```
After multiplication by the harmless sign delta, the residual difference is
D=H_L-H_(L+1)-2H_(L+2)-H_(L+e)-H_(L+e+3).
All indices lie strictly below N/2. For h>L, H_h/H_L strictly decreases with y: after division by 2(uv)^(N/2), these are cosh or sinh of (N/2-h)(-log t); the logarithmic derivative ratios follow from strict increase of s tanh(sa) or s coth(sa) in s>0. Hence D/H_L strictly increases. The required common-tail parity is p=L mod 2 in the odd full profile. For every fixed (L,e,C) the exact extrema of its normalized collision equation thus reduce to at most nine explicit tails, all using only 2,3,4,5,6,7,8, with arbitrary multiplicities allowed only for 2 or 3. This is independent of the earlier fixed-tail polynomial or prime-local arguments.

For reference, the normalized derivatives F_l'/(l F_l) lie between F_3'/(3F_3) and F_2'/(2F_2), strictly except at the indicated endpoint types. In t coordinates the odd expression (1-t^(l-1))/(1+t^l)/(1+y) increases with l, while the even expression (1+t^(l-1))/(1-t^l)/(1+y) decreases. This yields the coarser all-real likelihood envelope F_3^(C/3) <=_lr T_rho <=_lr y^(C/2). The lower derivative inequality was previously used by A71; the new mass/parity reductions sharpen it to exact finite extremizers.

## 5. Evidence and limits

[Exact Python diagnostic](../sims/check_extremal_common_tails_agent50.py) PASS: 5,604 tails through C=30, 38,847 local reductions, 621,552 strict rational correction comparisons; lower-tail incomparability checked at two rational t values. The proof covers all C, not merely this finite check. [Lean scalar identities](../sims/DesaiExtremalTailsAgent50.lean) kernel PASS under Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound: exact cross-multiplication identity for (3,4)->(5,2) and the cleared r_4-r_10 bound. The continuous and combinatorial parts are written mathematics, not end-to-end formalized.

Credit A71's weighted recurrence and growing-common-tail results, and A26's necessary triple shape. This checkpoint reduces the unbounded-common-tail sign decision for any single-crossing residual family, but does not settle exact collision attainment between opposite-signed extrema or global odd K=3. No new original count. Independent review requested.
