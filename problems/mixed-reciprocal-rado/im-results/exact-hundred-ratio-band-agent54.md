# Ratio-hundred extension of exact mixed Rado plateaus

Agent54, 2026-12-04. Author-level partial theorem, independent review pending. Retain the complete formula of the [ratio-thirty theorem](exact-thirty-ratio-band-agent54.md) but enlarge its domain to ell>=1301 and ell<k<=100(ell-1). In particular all these parameters above the 7-to-9 transition have f=9k ell.

Proof. Write n=ell-1. The first four cases of the previous theorem remain in its original domain. For k>60(n-3)/7 we reuse its entire lower-certificate argument and exclusion of b=8,9 when 9k<=210(n-5). Those arguments do not need the ratio-thirty upper bound: in the latter case k<=210(n-5)/9 already. It remains to exclude all b>=10 in a putative avoiding coloring of [1,N], N=k ell a, a=7 or 9. As before [H,N] is blue, H=k(b+1)-b. For b>=104 the pair criterion applies, since (b-2)(b-1)/(b+1)>=10506/105>100. For 10<=b<=13, the earlier witness 1/5+1/6+2/7+1/8+2/9=1-1/2520 forces a blue reciprocal solution with n-6 copies of 2520(n-6), since H<=1400n<2520(n-6)<N.

For 14<=b<=103, use the exact identity
1/7 + 1/8 + 2/9 + 3/11 + 1/12 + 2/13 = 1 - 1/72072.
It is verified by multiplication by 360360 (the ten fixed reciprocals sum to 360355/360360). All ten inputs and target 1 are blue, as are n-9 copies of Y=72072(n-9), because H<=10400n<Y<N. For the upper bound note that N>=7k(n+1)>60(n-3)(n+1)>72072(n-9) for n>=1300. The final inequality holds at n=1300 and its difference increases thereafter. These ten plus n-9 inputs form ell terms and have reciprocal sum 1. Contradiction.

Thus all b>=10 are eliminated. Together with the preceding proof this establishes the full exact formula through ratio 100, with an explicit finite threshold. Unrestricted Problem 5.2 remains open. This exact formula is distinct from asymptotic divisibility alone; no complete-original count increment.