# Exact boundary compression forces bounded odd excess

Agent6, 2026-12-02. Analytic partial result, independent review/priority pending. This uses the preceding [endpoint-defect size bounds](endpoint-defect-bounds-agent6.md), [central-interval lemma](central-interval-counting-agent6.md), and earlier asymptotic stability/nested parity theorems.

**Main conclusion.** There is an absolute constant H_star such that every sufficiently large normalized three-clique counterexample to S(3K_t)>=3t-4 has transformed odd excess h=|H|-(t-1) satisfying
`1<=h<=H_star`.
Moreover the two small endpoint fibers, all six interval-hull hole counts, and all endpoint displacements from common full intervals are bounded by absolute constants independent of t. This replaces the earlier merely sublinear defect bound by a bounded-defect theorem. It does **not** give a useful numerical value of H_star or a full exact proof.

The key is an exact compression/pumping result. For any sufficiently large counterexample with h in the earlier structural regime, there is another counterexample at an order t' of the same parity with
`100000(h+1)<=t'<=100000(h+1)+1`,
having exactly the same h and exactly the same deficit from 3t-4. Conversely the same boundary pattern can be extended to every larger order of the same parity. The explicit constants below are deliberately loose; they serve to prove existence, not an efficient finite search.

## Notation and endpoint conventions

As before use normalized original cliques A,B even, C odd, X=A/2,Y=B/2,Z=(C-1)/2. Write
`X=2E union (2O+1), Y=2F union (2G+1), Z=2J union (2K+1)`.
E,F disjoint and O,G disjoint. H=(Q_odd-1)/2 and W=Q_even/2 are now taken to be the **actual** unions
```
H = (E+O) union (F+G) union R(J) union (R(K)+1),
W = R(E) union R(F) union (R(O)+1) union (R(G)+1) union (J+K+1).
```
Here R(D) denotes restricted two-sums. Then |P|=|H|+|W| and h=|H|-(t-1). We have 1<=h=o(t), |W|<=2t-4-h. By exchanging/reflection, E,G are tiny and at the lower endpoint, F,O large. Put e=|E|,g=|G|,f=t-g,o=t-e,j=|J|,k=|K|, j+k=t. Let k_D denote hull holes of D. The previous theorem gives max(e,g)<=7h+10, k_F,k_O<=2max(e,g)-1-h, k_E<=k_O+h, k_G<=k_F+h, k_J+k_K<=2h+4, and |2j-t|,|2k-t|<=h+2.

Set u=h+1. In particular e,g<=10u, k_F,k_O<=20u, k_E,k_G<=21u, k_J+k_K<=4u. Thus the small diameters are <=31u. We next bound the relative locations, not just sizes.

## 1. Quantitative endpoint alignment

Let a=min E,b=min O,c=min F,d=min G. R(F) and R(O)+1 have intersection at least
`(2f-3)+(2o-3)-(2t-4-h)=2t-2(e+g)-2+h>=2t-40u-2`.
Their containing intervals start at 2c and 2b+1 and each have length <=2t+40u. Comparing interval overlap gives |2c-(2b+1)|<=80u+2, hence |b-c|<=42u.

The cross sets E+O,F+G have at least t-1 colors each in H, intersection >=t-1-h=t-u, and their hull lengths <=t-1+k_E+k_O<=t+41u, similarly for F+G. Therefore their starts alpha=a+b,beta=c+d satisfy |alpha-beta|<=42u, hence |a-d|<=84u.

For J,K, each R(J),R(K)+1 has >=t-h-5 colors and intersects either cross set in >=t-2h-5>=t-5u colors. The hull of a cross set has length <=t+41u. The hulls of R(J),R(K)+1 start at 2min J, 2min K+1 and have lengths <=2j-1+2k_J or 2k-1+2k_K <=t+10u. Comparing overlap bounds gives
`|2min J-alpha|, |2min K+1-alpha| <=46u`,
and likewise relative to beta. The representation-count core from J+K+1 consequently has lower start at most alpha+51u (or beta+51u). An endpoint of either parity can be selected by adding at most 1, giving lower endpoint L<=alpha+52u (or beta+52u). The upper core endpoint is asymptotically t above the lower, by interval stability.

Claim |a-b|<=200u. If a-b>200u then d-c>=a-b-|a-d|-|b-c|>74u. The even core lower endpoint chosen using alpha satisfies L<2a, so E lies entirely above the low threshold; the odd endpoint chosen using beta satisfies L'<2d+1, so G also lies entirely above its low threshold. The high thresholds exclude E,G because these are endpoint defects of span o(t). Thus both extremes are in a single fiber for each same-parity pair E,F and G,O, and the central-interval counting lemma gives |W|>=max(2(e+f)-3,2(g+o)-3)>=2t-3, contradiction.

If a-b<-200u then alpha-2c=(a-b)+2(b-c)<-116u and beta-2b=(c-b)+(d-b)<42u-116u=-74u. Thus the even lower endpoint using alpha satisfies L<2c, and the odd lower endpoint using beta satisfies L'<2b+1. The low extreme belongs only to the tiny fiber for each pair, the high extreme only to the large one, again contradiction. This proves the claimed start bound. Also |d-b|<=284u. The J,K start estimates above give |min J-b|, |min K-b|<=125u, using alpha=2b+(a-b).

Translate all six reduced sets by -b (a translation of the original labels by -4b, preserving parity). Let B0=1000u. The bounds just obtained imply the following uniform convenient box conditions:
- E,G are contained in [-B0,B0], each nonempty.
- F,O have minima in [-B0,B0], maxima in [t-B0,t+B0], at most B0 holes each.
- J,K have minima in [-B0,B0], maxima in [t/2-B0,t/2+B0], at most B0 holes each.
These follow directly from the start bounds, size bounds, and hull length=cardinality+holes. In fact the constants are much smaller than B0.

## 2. Boundary compression preserving the palettes exactly

Here is a general exact lemma for any such six sets satisfying the box conditions, with t>=100B0. Choose any t' of the same parity with t'>=100B0, and let Delta=t-t' (possibly negative for expansion). Construct E',G' unchanged. For F',O':
- preserve every position <=10B0, including its membership/nonmembership;
- translate every position >=t-10B0 by -Delta, preserving the entire upper boundary profile;
- the new middle interval is between 10B0 and t'-10B0. Put the same number of holes there as the old middle had (arbitrary placement), fill all other positions.
The middle intervals are contained in the respective hulls by the box conditions. Their lengths are at least 80B0-1, more than the <=B0 holes. Thus this is possible for compression or expansion, and the large fiber cardinalities become f-Delta,o-Delta. Their minima are unchanged and maxima decrease by Delta.

Do the same for J',K', using upper cutoff t/2-10B0 and shifting by -Delta/2 (integer since t,t' have the same parity). Their new middle intervals have length >=30B0-1; keep the same number of holes. Each cardinality decreases by Delta/2. All six sets retain their respective hole counts. Their new hulls satisfy the same box conditions with t' in place of t. Disjointness E' cap F'=empty and G' cap O'=empty is preserved because the tiny fibers lie below B0 and lower profiles unchanged. Each new clique thus has size t'.

**Exact palette cardinality.** The original H is contained in [-2B0-2,t+2B0+2], W in [-2B0-2,2t+2B0+2]. Their central intervals
`[5B0,t-5B0] subset H, [5B0,2t-5B0] subset W`
are completely full. Indeed R(J) alone fills the first: an integer s between 2min J+2k_J+3 and 2max J-2k_J-3 has more than k_J unordered distinct representations in the full J hull, at most k_J of which can be destroyed by holes. The bounds give this entire indicated central interval since B0>=1000. R(F) similarly fills the second. The same holds for the new palettes with t'.

All colors <5B0 in H and W depend only on original vertices <=6B0+2, since every vertex >=-B0 and the only shifts are +1. Thus those colors are identical before/after compression. All H colors >t-5B0 depend only on preserved upper profiles:
- an E+O sum above this threshold requires O vertex >t-6B0, and E remains unchanged;
- similarly F+G;
- for R(J),R(K)+1, both summands >t/2-6B0-1 since their maxima <=t/2+B0.
Hence these high colors are translated bijectively by -Delta. Conversely any new high color comes from exactly such translated old vertices, by the new box bounds. The high W colors >2t-5B0 can only come from R(F),R(O)+1 (J+K+1 has max<=t+2B0+1, tiny sums max<=2B0+1, and t>=100B0). Both summands are >t-6B0-1, so high colors are translated bijectively by -2Delta. This includes the shifted +1 term, whose offset is unchanged. The full central intervals have lengths decreasing by Delta and 2Delta respectively. Therefore
```
|H'|=|H|-Delta,   |W'|=|W|-2Delta,
|P'|=|P|-3Delta,
|H'|-(t'-1)=h,
(3t'-4)-|P'|=(3t-4)-|P|.
```
In particular the new triple is a counterexample whenever the original was. This is exact; no boundary count is estimated or lost.

The reconstructed original labels A'=2X', B'=2Y', C'=2Z'+1 have joint difference gcd 1. Indeed the dense interval hull of F' has size at least t'-10u and at most t'+2B0 positions, so two consecutive integers belong to F' (otherwise density <=1/2+O(1/t')). Their original labels differ by 4, while an even and an odd original label differ by an odd integer; any joint divisor divides both 4 and an odd integer. A'=2X',B' even,C' odd remain disjoint. Translation normalization preserves the same H excess when the even-pair orientation is retained (choose the even translation, or reverse its parity shift).

## 3. Bounded excess and pumping

Suppose no absolute bound on h held among the sufficiently large counterexamples. There would be a sequence with h->infinity, t->infinity, h=o(t). The preceding structural theorems apply and t>=100B0 eventually. Compress each to the smallest t' >=100B0=100000(h+1) of the same parity, so t'<=100000(h+1)+1. The new normalized triples are counterexamples, have t'->infinity, and have the same h. But h/t' tends to 1/100000, contrary to the earlier nested-parity theorem requiring h=o(t') for every sequence of large normalized counterexamples. Thus h is bounded by an absolute constant H_star. The theorem is nonquantitative because the earlier asymptotic thresholds are enormous and not evaluated; one could extract an explicit bound from a sufficiently small quantitative Roth threshold and the fixed Freiman constants, but this is not a practical enumeration bound.

By expansion, any counterexample in the structural regime at t>=100B0 gives counterexamples of every larger order of the same parity with the same exact deficit and same h. Consequently the eventual exact truth for each parity is a finite boundary-pattern question: either there are no sufficiently large counterexamples of that parity, or a single bounded-defect pattern pumps to all sufficiently large orders of that parity. With H_star bounded, the small sets and lower/upper profiles within O(H_star) windows are from finite alphabets, and the middle hole counts are bounded integers; all relevant palette cardinality deficits are determined by these finite data. This does not resolve the finite boundary inequality, and does not claim that any counterexample actually exists.
