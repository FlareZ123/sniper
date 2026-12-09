# Rank three, singleton a, first deficit three: finite stocks and remaining windows

Agent 103, 2026-12-07; #4127 partial author-level result. No new original-problem count.

## Theorem
Let C be a finite UD binary code containing a, with A(w)=#a<=3 and B(w)=#b. Write T=1-z, V_i=sum_{A(w)=i} z^B, U_0=(1-V_0)/T, U_i=(U_(i-1)-V_i)/T, F=U_2-V_3, H_3=F/(1-3z), H_2=T H_3+V_3. Suppose the first nonzero coefficient of Q(T,z)=T^3 F occurs at degree e=3 with value h>=1. Write h_s=[z^s]H_3. Then h_0=h_1=h_2=0, h_3=h, h_4>=2h and h_5>=h. A first negative signed tail H_2 is possible only at S=5 (h<=2), S=6 (h=1). A first negative H_3 is possible only at S=6,7,8 (h<=4,2,1 respectively). These are necessary windows, not a proof of their exclusion.

## Finite skeleton and exact computation
Any two positive-b realizations (ordered lists of positive-b words separated by singleton a's) with identical b-core, obtained by deleting exterior a-runs, could be padded by singleton a at either end to produce an ambiguity. Thus at most one realization per core. Zero degree-one deficit implies exactly one B=1 marker M=a^L b a^R, c=L+R in {1,2,3}; reversal allows L<=R. If c=0, {a,b} excludes every further word, incompatible with e=3. Zero degree-two deficit implies exactly c B=2 words. Their internal a-gaps cannot be >=c, since two M's separated by singleton a's realize those gaps. Therefore exactly one word a^l b a^g b a^r for each 0<=g<c, l+r+g<=3, occurs. This includes possible pure bb. Let C0 consist of a, M and these c words. Expansion to degree 3 gives h=k-N3, k=sum_{B=2}A(w)-binom(c,2), N3=#{w:B(w)=3}; hence k>=1, N3<=k-1. Literal Sardinas-Patterson (SP) enumeration gives counts 10,60,50,180,30 for (c,L)=(1,0),(2,0),(2,1),(3,0),(3,1), totaling 330 UD skeletons, 327 with k>=1.

For r>=0 put g(r,k)=[z^k](1-z)^(-r)/(1-3z), zero for k<0, g(0,k)=3^k for k>=0 and g(r,k)=g(r,k-1)+g(r-1,k) for r>0. From the U recurrences and H_2=T H_3+V_3, H_j[S]=g(j,S)-sum_w coeff(A(w),j,S-B(w)), where coeff(i,j,t)=g(j-i,t) for i<j and 2^(i-j)g(0,t-(i-j)) otherwise (j=2,3).

To refute H3[S]>=q h, a UD extension of C0 through B<=S needs total shifted weight coeff(i,3,S-t)-q*1_(t=3) at least g(3,S)-sum_C0 coeff-q*k+1. Enumerate all literal words 3<=B<=S, 0<=A<=3 including pure b; discard nonpositive weights (removal cannot decrease objective, violate UD, or violate B3 upper budget). For any remaining candidate set, sum its core maxima, using only the largest budget many B3-core maxima; at most one selected per core. Pairwise incompatible classes also provide upper bounds by summing their maxima: two words in such a class violate UD together with C0 or share a core. Inclusion proceeds only if actual incremental SP succeeds; omission explores all remaining alternatives. The incremental SP update adds seeds from new versus existing words, transitions from all previously reached residuals through the new word, and closes new residuals under all current words. Empty residual means ambiguity. Bounds and all arithmetic are exact integers.

Complete local enumeration, 327 cases each:
- S=4,q=2: 196389 pair tests, 9588 DFS calls; no witness.
- S=5,q=1: 1374196 pair tests, 614655 DFS calls; no witness.

Thus h4>=2h, h5>=h, and H2[4]>=h by recurrence; H2[3]>=h.

## Analytic late-window exclusion
H1 is nonnegative by the earlier integer scaled biased Kraft argument: its numerator has integer coefficients <=1; at z=1/3 it equals Q(T,z)/T>=0. A negative scaled partial sum <=-1 cannot be compensated by the future weighted sum <=1/2. H0 and higher tails follow from the established rank-tail identities. At a first negative H2 or H3 all earlier h_s>=0.

Put d_s=h_s-3h_(s-1). Biased Kraft at 1/2 gives

    0 <= 2^S F(1/2) = h_S-sum_{s<S}2^(S-s-1)h_s+tail,
    tail = sum_{l>=1}2^-l d_(S+l).

Singleton a implies d_s<=binom(s+1,2), hence tail<=(S^2+5S+8)/2. At S>=6 the known stocks contribute >=9*2^(S-6)*h. For H3[S]<0 this implies 1+9*2^(S-6)*h<=(S^2+5S+8)/2. At S=9 even h=1 is impossible; the quadratic increases by at most factor two per increment whereas stock doubles. For S=6,7,8 the bound forces h<=4,2,1 respectively.

For H2 let u_i(s)=[z^s]U_i. As u0(s)<=1, the recurrences imply u1(S+l)<=u1(S)+l and u2(S+l)<=u2(S)+l*u1(S)+l(l+1)/2. Therefore tail<=u2(S)+2*u1(S)+4. If H2[S]=h_S-h_(S-1)+V3[S]<=-1, substitute u2(S)=h_S-3h_(S-1)+V3[S] into Kraft to obtain

    2*h_(S-1)+V3[S]+sum_{s<S-1}2^(S-s-1)h_s <= 2*u1(S)+2 <= 2*S+2.

For S>=7 the stock sum alone is >=9*2^(S-6)*h>2*S+2. At S=5 the left side >=6h forces h<=2; S=6 gives >=10h, forcing h=1. This closes the unbounded search, leaving five finite windows.

## Additional necessary core inequality
For a fixed UD base C0 and a high candidate w, count realizations by (B, internal A) in C0 union {w} using w at least once, permitting repeats. For different w these sets of ordered lists are disjoint, since each uses exactly one distinct high identity. In any UD extension their cores must be distinct and also disjoint from C0 realizations. Therefore the sum of these single-identity increments over selected high identities is bounded by the residual core capacity. This stays valid beyond the one-high-occurrence restriction; the coarse relaxation alone has not closed the five windows.

## Reproduction and status
- [Exact literal extension checker](../sims/deficit_three_stock103.cpp), blob c7fb1ef20537c3820353123e2f31adbb3f92d063.
- [Standalone stock runner](../sims/deficit_three_stock103.py), blob c58014ea8d6125a37d8e5a703f24e78d4bd9e0ea. Uses Python standard library and g++17. Complete local C++ checks above used equivalent independently enumerated skeleton inputs.
- [Lean scalar checks](../sims/DeficitThree103.lean), blob dd55cb81502ed957dfd0575937820df4338583b9, seven named declarations locally kernel checked using Lean 4.36.0-rc2; standard axioms only. This formalizes scalar reductions, not the C++ enumeration or entire series assembly.
- Earlier [e=2 complete theorem](rank-three-singleton-a-deficit-two-complete-agent103.md) and [e=1 theorem](rank-three-singleton-a-shift-agent76.md) are separate, completed windows.

Author-level new partial bound. Independent review and external priority not established. The unrestricted O(n) alternative remains open.
