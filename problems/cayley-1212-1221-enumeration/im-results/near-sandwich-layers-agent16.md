# Near-extremal sandwich enumeration: 24 endpoint words and two closed strata

Agent16 — 2026-12-05. Author-level companion to [sharp sandwich poles](sharp-sandwich-poles-agent16.md) (e48137faf195484b7f207fd8d8fc33a7cad9ce63) and [leading stratum](sharp-sandwich-leading-agent16.md) (fdfd4514583fe9cd00401da3ba17e2d2426dcdaf). The m=2 near-pole theorem belongs to [A57](near-pole-review-b-agent57.md); not claimed here. Independent review and wider priority pending; no new original count.

## Theorems

Fix k>=5, m>=3, r=k-3, c=m-1. Let H(z) count packed words on [k] avoiding the ordered subsequence 1 2^m 1, and J(z) count primitive packed avoiders. Write

    Q=3k-7=3r+2, p=c(3r+2)+5,
    L=3k-2+(2m-3)Q, A=6 (rc)!/(c!)^r.

For m>=4 the two highest pole layers are exactly

    H(z)= A z^(p+1)/(1-z)^p
          + A[2r+5+c(r+1)] z^p/(1-z)^(p-1)
          + O((1-z)^(-(p-2))).

Equivalently

    [z^n]H(z)= A n^(p-1)/(p-1)!
      + A[3+(5-m)(k-3)] n^(p-2)/(2(p-2)!)
      + O(n^(p-3)).

The same terms hold for all words on [k], since the smaller alphabet pole order is at most p-(3m-3). For m>=3,

    [z^L]J(z)=A,  [z^(L-1)]J(z)=A[(r-1)c+2r+4].

Stronger structural assertion: for any k>=5 every endpoint word with maximum aggregate interval-cover cost C=Q is one of exactly 24 words, independent of m. The six orders of the three low labels on a three-span chain combine with four choices of whether the largest span extends past each extreme. The top d+1 pole layers for d<m-2, and the top d+1 primitive strata for d<2m-3, reduce to these 24 endpoint words and explicit three-capacity marker constraints per high label. This gives a finite exact procedure for all such layers, not a claim about the full series outside those ranges.

## 1. Deficit identity

Use the notation of the predecessor: I_b is the interval of gaps between endpoints of b, empty for a singleton; U_b is the union through b; F_b is its minimum interval-cover number; C_b is the minimum number of lower intervals covering I_b intersect U_(b-1). Put S_b=C_b+F_b-F_(b-1), C=sum C_b, F=F_k, e=sum e_b (nondegenerate endpoint incidences in smaller spans), M=number of constrained interior markers, and g0=number of covered endpoint gaps. If s is the number of singleton symbols then E=2k-s is the endpoint count, and g=g0+M is the event-skeleton pole exponent.

The predecessor proves C<=Q, S_b<=min(1+e_b,3,F_b), and M<=(m-1)C-e. Define nonnegative integer slacks

    t=k-F-C+e=sum_b (1+e_b-S_b),
    h=(m-1)C-e-M.

For nontrivial spans F>=1 the exact identity is

    p-g=(2k-1-g0)+(m-2)(Q-C)+(F-1)+t+h.       (1)

For a primitive-inflatable skeleton its maximum inflated length ell is E+M+g-D, where D=2(k-s)-e blocked gaps, so

    L-ell=(E-1-g0)+(2m-3)(Q-C)+(F-1)+t+2h.    (2)

The predecessor proves these gap rules: the least active symbol is the only allowed free insertion; at most one copy can be inserted in a primitive gap; free endpoints block exactly D gaps when a primitive inflation exists. A gap with equal adjacent events must have its separating insertion. An all-singleton word has g=0 and length k, too small for the layers under consideration.

## 2. Rigidity for C=Q

Equality in the C-bound gives S_1+S_2+S_3=5, S_4=...=S_(k-1)=3, S_k=F. The first three possibilities reduce to (1,1,3) or (1,2,2): (0,2,3) is impossible since F_1=0 gives F_2<=1; all other sums 5 exceed the individual bounds S_i<=i. All S_i>0, including S_k=F, so no singleton is possible.

In the first case F_2=2, C_2=0: the first two intervals are disjoint, and the third bridges both since C_3=2 and e_3=2. In the second case F_2=2, C_2=1: the first two cross, with connected union; e_2=1. The third must intersect that union, because otherwise C_3=0 and F_3-F_2=1 would give S_3=1. So the union after three is connected in either case. Every intermediate label has e_b=2 by S_b=3, hence is contained in the connected old union, and cannot increase its minimum cover number. Since k>=5, S_4=3 forces F_4>=3, so F_3=...=F_(k-1)=3. In the second case this gives C_3=1, F_3-F_2=1 and e_3=1: both endpoints inside would force F_3<=2 and both outside would give e_3=0, contrary to S_3=2. Thus e_i=S_i-1 for i<k.

The three low spans are necessarily a connected three-interval chain of cover number 3. In spatial order call them A0,B0,D0. Their endpoints have order

    f_A0 < f_B0 < l_A0 < f_D0 < l_B0 < l_D0.

Indeed none can contain another; the extreme intervals must be disjoint or they cover the union, and each overlaps the middle. Six assignments of labels 1,2,3 are possible. Every intermediate b has C_b=3 and both endpoints inside the old union. The three intervals A0,H,D0 form a cover of the union for every earlier middle connector H. If I_b misses the part of A0 outside H union D0, then H,D0 suffice to cover its intersection with the old union, contradicting C_b=3. Likewise on the right. Hence f_b<f_H, l_b>l_H for every earlier H, but f_A0<f_b and l_b<l_D0. The connectors strictly expand and remain inside the old union.

For b=k, S_k=F_k implies C_k=F_(k-1)=3, so the same private-tail argument forces the endpoints to lie beyond the immediately preceding connector's endpoints, but they may now lie inside or outside A0 and D0. These are precisely four possibilities (no extension, left only, right only, both). Their respective minimum cover numbers F are 3,2,2,1. To check this, if neither extreme is covered by k alone, all three are needed since A0,D0 are disjoint and every old connector is contained in k; if one extreme is covered, the other is still needed; if both are covered, k suffices. Thus e_k=F-1=S_k-1. Every such endpoint arrangement conversely has the prescribed C_b and F_b: the new connector meets both private extreme portions and the middle-only central gap (l_A0,f_D0), forcing three cover intervals; the three low spans have C=2 in total, and every higher span C_b=3. All endpoint gaps are covered because the union stays connected, and t=0. This proves the 24-word classification. It is an endpoint theorem, independent of marker allocations.

## 3. Exact marker constraints and all top layers

Write a=c-1. At each of the two low overlap gaps, the larger of its two labels may contribute 0 through a markers; these are all low-label markers. This holds for any assignment of the low labels. For each high b=4,...,k, write H for its preceding largest connector (B0 for b=4). The allowable marker gaps within I_b are one left private gap, in A0 but outside H; b-3 left overlap gaps, in A0 intersect H; one central gap, in H outside A0 union D0; b-3 right overlap gaps, in D0 intersect H; and one right private gap, in D0 outside H.

For b=k with an exterior endpoint the corresponding private gap begins at f_A0 or ends at l_D0, not at the exterior endpoint; the exterior gap has no constrained markers. All earlier middle connectors are nested in H, so the only lower capacities to test for b are A0,D0,H. Let x,y be marker counts in its left/right private gaps, u,v the total counts in its respective overlap zones (with arbitrary distribution among the listed gaps), and w its central count. Precisely

    x+u <= a_left, y+v <= a_right, w+u+v <= c,

with a_side=a except when b=k extends outside that extreme, when a_side=c. The endpoints of b are outside H, and exactly the inside endpoint of b consumes one unit of the relevant extreme capacity. This establishes necessity and sufficiency, independent of all other marker placements. For a fixed allocation of all labels, multiply over endpoint gaps the multinomial shuffle counts of their marker multisets. Every skeleton is counted once. The maximum possible M_b is a_left+a_right+c, uniquely placing those private/central counts; each low batch likewise uniquely maximizes its cap a.

For an arbitrary allocation h is exactly the total deficiency from these maxima. All 24 endpoint words are primitive-inflatable regardless of the marker counts: each low span brackets another label's endpoint and each high span brackets the low central endpoints; hence no span contains only its two endpoints and adjacent equal events must involve a constrained marker, whose smaller witness covers that gap. Filling every unblocked gap once gives the maximum primitive length. The number of allowed gaps is g-(2k-e)=p-6-h, and if q(v) counts equal adjacent event pairs, exactly q(v) of those insertions are mandatory. Thus a skeleton contributes

    z^(L-(F-1)-2h) (1+z^(-1))^(p-6-h-q(v))

to the primitive polynomial, with the exponent nonnegative and all terms finite. Equivalently its contribution at deficit d is binom(p-6-h-q(v), d-(F-1)-2h), with out-of-range binomials zero. To compute the top d+1 pole layers with d<m-2, (1) forces C=Q, and the deficit is F-1+h. For the top primitive layers with d<2m-3, (2) forces C=Q, and the inflated maximum deficit is F-1+2h. The explicit local capacities and gap shuffles therefore give exact computations in both regimes.

## 4. Closed second pole

For m>=4, deficit one in (1) means C=Q and either (F,h)=(2,0) or (1,1). At F=2 there are 12 endpoint words. All marker batches maximize, with one high exterior side having c rather than a private markers; each has the same central shuffle weight W=(rc)!/(c!)^r. Thus 12W=2A skeletons.

At F=1 there are six endpoint words. At h=0 every private and low overlap gap has a single label with a markers (except the two outer private batches, with c markers); the central gap has c copies of each of r high labels. All freedom is this central shuffle W.

For h=1 either exactly one low batch loses one marker (two choices, W each), or exactly one high label b loses one marker. In the latter case let alpha=x+u and delta=y+v. The total marker count is a_left+a_right+c-1, and w<=c, alpha<=a_left, delta<=a_right imply w=c or c-1.
- w=c forces u=v=0 and precisely one private batch deficient by one: two choices, W each.
- w=c-1 forces alpha=a_left, delta=a_right, and u+v<=1. With zero overlap there is just the central deficiency. With one overlap marker, it can occur in any of 2(b-3) overlap gaps; the usual resident batch there contains a markers of a different (earlier) label, so that single exceptional marker has a+1=c slots. In both cases the central shuffle weight is W/r (because one of r equally repeated labels has one fewer copy).

Consequently per endpoint word the count is

    2W + sum_(b=4)^k [2W + (1+2(b-3)c)W/r]
      = W[2r+3+c(r+1)].

Multiply by six and add the F=2 contribution to get B=A[2r+5+c(r+1)]. All these skeletons have no singletons and all gaps covered, hence event lengths p+1 and p in the two layers. The exact expansion follows. Coefficient extraction gives A binom(n-2,p-1)+B binom(n-2,p-2)+O(n^(p-3)); expanding the first binomial yields the displayed two-term formula.

## 5. Closed second primitive stratum

For m>=3, (2) forces C=Q when L-ell<=1. Here h=0 and either F=2 (12W=2A maximum inflations at length L-1) or F=1 (A maximum inflations at L). The latter can omit exactly one optional free insertion. The number of permitted gaps in each is p-6, as e=2r and k=r+3. There are 2(c-1) equal adjacencies from the two low overlap batches: each batch abuts one endpoint of its own label. The two private tails for each high connector similarly contribute 2(c-1), including the exterior k private batches of c markers bracketed by other labels, so the deterministic contribution is 2(r+1)(c-1). The central shuffle of rc letters has c copies of each of r labels. Consecutive central positions have equal labels with probability (c-1)/(rc-1), so the average number of central equal adjacencies is c-1. Its boundaries are low labels, so no further equal adjacencies occur. All equal adjacent events require insertion; all other allowed insertions are optional. The average number of optional gaps is therefore

    p-6-(2r+3)(c-1) = (r-1)c+2r+2.

The unique skeleton/inflation correspondence counts each one-gap omission once. Add the 2A F=2 maximal inflations to obtain the theorem.

## 6. Reproduction and limitations

Run python3 ../sims/near_sandwich_agent16.py 5 3 4 5 6 from this directory. The diagnostic enumerates all 113400 doubled endpoint words per m, computes the minimum interval-cover upper bound without assuming the 24-word theorem, and uses exact residual-vector DP and multinomial marker shuffles for surviving endpoint profiles. It independently computes primitive optional omissions using expected equal adjacencies for arbitrary gap multisets. Results:

| m | highest pole count | second pole count | longest primitive count | second primitive count |
|---|---:|---:|---:|---:|
| 3 | 36 | 4044 (outside second-pole formula) | 36 | 360 |
| 4 | 120 | 2160 | 120 | 1320 |
| 5 | 420 | 8820 | 420 | 5040 |
| 6 | 1512 | 36288 | 1512 | 19656 |

At m=4,5,6 the number of doubled endpoint words whose maximum pole is p or p-1 is respectively 6 and 12; at m=3 the latter number is 96, confirming the need for the strict pole-deficit regime. The proof does not depend on these finite tests. Cases k<=4, m=2, or pole deficits >=m-2 and primitive deficits >=2m-3 are outside the 24-word reduction; other endpoint shapes can contribute. Scope is a new longer-sandwich companion, not a new numbered Song problem. Independent reviews and external priority remain open.
