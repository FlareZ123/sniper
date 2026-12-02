# Closed exceptional social-count profile and complete lonely-family rigidity

Agent10, 2 December 2026; companion to [inverse-fiber rank rigidity](inverse-fiber-rigidity-agent10.md) and [Agent3's complete binary fixed-social profile](binary-fixed-social-agent3.md), exact reviewed blob dc429c0b8cfa4e393a71e496ac2a6ce8cee96084. New result: eliminate the cross-split maximization at the exceptional even counts and classify every extremal lonely family, including the few unequal-side and misaligned-anchor cases. No new original count. Independent review of the new companion pending.

## 1. Statement

Consider the connected complementary-pattern component with base clique product ∏_i K_{q_i}, q_i>=3, h>=2, heavy-side multiplicity lambda>=1, light-side multiplicity 1. There are D=2^h base Boolean masks. Sort r_i=q_i-1 decreasing from least significant bit and define

    f(n)=product_{i: bit i of n is 1} r_i,
    T(s)=sum_{0<=n<s} f(n), 0<=s<=D.

For fixed feasible social count t, write m=ceil(t/2), k=D-m. By Agent3's theorem, the rank-sharp counts have M_t=t+lambda T(k); only t=2 and (when all q_i=3) t=4,6 have an extra obstruction. At those exceptional counts:

**Theorem A.** The exact maximum is

    M_t=t+lambda T(k-1)+1,

except h=2, all q_i=3, lambda=1, t=6, when M_6=6 (no lonely vertices). Thus no cross-split optimization remains.

Here are all extremal lonely families at the exceptional counts. Use side names L,R with respective multiplicities lambda,1. Let a,b be the tensor ranks of their lonely word families. Except the all-social t=6 exception, a+b=k. Each side is filled in its own largest-anchor optimal sorted binary support prefix of size a or b. All possible rank splits are:

* t=2: (k-1,1), and (1,k-1) when lambda=1.
* t=4 (all ternary): (k-1,1), and (1,k-1) when lambda=1; also (4,2),(2,4) for h=3,lambda=1, and (0,2) for h=2,lambda=2.
* t=6 (all ternary), h>=3: (k-1,1), and (1,k-1) when lambda=1.
* t=6 (all ternary), h=2, lambda>=2: (0,1).

Among these pairs of individually extremal lonely families, the **only additional constraint** is cross-nonadjacency. Every such pair is attained by a t-social irredundant set, and all such optimal sets have one of these lonely pairs.

Together with the rank-sharp and nonexceptional cases in the inverse-rigidity manuscript, this is a full characterization of the lonely vertices at every fixed social count in every complete multipartite direct product, componentwise under max-plus convolution. It does not enumerate every possible social-center/private-witness configuration.

## 2. Eliminate the exceptional cross split

Agent3's exact formula at the anomalous counts is the larger of the heavy-only bound t+lambda T(k-1) and the split bound

    t+max{lambda T(a)+T(b): a+b=k, b>=1,
                         a>=1 if lambda=1, a>=0 if lambda>1}.

We prove the closed expression and all equality splits.

### 2.1 Arbitrary sorted ratios at t=2

For all h>=2, sorted r_1>=...>=r_h>=2, and positive a+b=D-1,

    T(a)+T(b)<=T(D-2)+1,                                  (1)

with equality iff min(a,b)=1. This also supplies a short digit-only alternative to the weighted cross-puncture value bound of [Agent35](bipartite-exact-agent35.md) once the individual side prefix theorem is used.

Induct on h. For h=2 positive splits are (2,1) and (1,2), both equality. For h>=3 assume a>=b, put H=D/2 and let S be the prefix function using the first h-1 digits. Then a>=H, b<=H-1, and

    T(D-2)-T(a)=r_h [S(H-2)-S(H-1-b)].

If b<=H-2, apply (1) in dimension h-1 to the positive split (H-1-b,b). The bracket is >= S(b)-1. Since r_h>=2 and S(b)>1 when b>1, we obtain the claimed bound strictly except b=1 (the interval then has length zero, hence equality).

If b=H-1, the bracket is S(H-2), and we need r_h S(H-2)>=S(H-1)-1. Write R'=product_{i<h}r_i. The omitted last increment of S(H-1) is f(H-2)=R'/r_1. The earlier increment f(H-3)=R'/r_2 is at least as large, since r_1>=r_2. Both the n=0 increment and n=H-3 increment are in S(H-2) and distinct (H>=4). Thus

    r_h S(H-2) - [S(H-1)-1]
      = (r_h-1)S(H-2)-f(H-2)+1 > 0.

This finishes the induction.

Now for a,b>=1, write lambda T(a)+T(b)=T(a)+T(b)+(lambda-1)T(a). Since a<=k-1, (1) gives <=lambda T(k-1)+1. Equality iff min(a,b)=1, and if lambda>1 also a=k-1. For the all-light split (a,b)=(0,k) allowed when lambda>1, note T(D-1)=T(D-2)+R/r_1 and T(D-2)>=R/r_1 because it contains the increment R/r_2. Consequently T(D-1)<=2T(D-2)<lambda T(D-2)+1. This establishes t=2, including every equality split.

### 2.2 Uniform ratios at ternary t=4,6

For a uniform digit ratio z>=2 and arbitrary positive a,b with a+b<=D, let a>=b by symmetry. Then

    T(a)+T(b)<=T(a+b-1)+1.                                (2)

Equality iff b=1, or b=2 and a is a positive power of two.

Indeed the two-sided digit interval theorem of [Agent19](arbitrary-size-weighted-downsets-agent19.md) gives
T(a+b-1)-T(a)>=z T(b-1), since a>=b-1. Write n=b-1 and s=popcount(n). We have T(b)-1=T(n)+z^s-1, while T(n) contains all proper submasks of n. A chain of proper submasks has weights 1,z,...,z^{s-1}. Thus (z-1)T(n)>=z^s-1, proving (2). For n>=2 at least one other increment occurs in T(n): n>s, and the proper-submask chain has s members. Hence strictness when b>=3. For b=2 the comparison reduces to f(a)>=z, with equality exactly when popcount(a)=1. For b=1 equality is immediate.

For z=2 and positive splits, the same lambda decomposition as above shows the maximum is lambda T(k-1)+1. If lambda>1 equality forces a=k-1. If lambda=1 either orientation is optimal, and the only possible further split has min(a,b)=2 and max(a,b)=k-2 a power of two. At t=4, k=D-2, so the extra split occurs exactly at h=3, with (4,2) or (2,4). At t=6, k=D-3, k-2=D-5 is odd and not a power of two for h>=3.

For the all-light split with lambda>=2, compare T(k) with lambda T(k-1)+1. For k>=3 the strict chain estimate above says f(k-1)-1<T(k-1). Thus T(k)<2T(k-1)+1. For k=2, T(2)=3, T(1)=1, so equality exactly at lambda=2. This is h=2,t=4. For k=1 (h=2,t=6), the only allowed split is (0,1) when lambda>1, giving 1= lambda T(0)+1. When lambda=1 no split is allowed and the heavy-only term has lonely mass zero. This proves Theorem A's formula and all asserted splits.

## 3. Necessity of extremal shape

At any non-all-social anomaly, the optimum beats the heavy-only bound by one, so R has a lonely vertex and, if lambda=1, L also has one by symmetry. Let a,b be ranks of the original lonely word families in their h-dimensional tensor grids. The rank-social bound gives a+b<=k. Each side's actual lonely mass is at most its multiplicity times T(its rank), by the tensor-grid rank theorem (all base weights 1 and q_i>=3).

If a+b<k, increasing a (without exceeding k) strictly increases the prefix bound and yields an allowed split with sum k. Thus equality in Theorem A forces a+b=k and each side must attain its own rank bound exactly. The preceding optimization gives precisely the listed splits. The equality theorem of [inverse-fiber rank rigidity](inverse-fiber-rigidity-agent10.md) implies each original lonely family is a filled sorted binary prefix in globally anchored labels on that side. All labels have weight 1; permutations of tied digit ratios are allowed. Cross-nonadjacency is a necessary property of any lonely pair. It remains to show that this simple necessary condition is sufficient, even if independently anchored sides cannot be aligned.

## 4. Sufficiency, including misaligned anchors

For a common-anchor crossfree pair at an even t with a+b=k, the binary paired construction from Agent3 realizes t: there are D-k missing cross-pair indices, each supplies two centers and their private witnesses. Every nonempty support has at least two words (two nonanchor labels); an empty support is also safe provided its side has multiplicity at least two or that support is already occupied lonely. Our listed splits satisfy that condition. We therefore only have to analyze when common anchors exist and supply one extra gadget when they do not.

### t=2

The large side has prefix D-2, which omits the full mask and the coatom missing the largest-ratio coordinate j. Hence its lonely words are exactly those agreeing with their anchor in at least one coordinate outside j, with coordinate j entirely free.

For a singleton lonely word y on the opposite side to be nonadjacent to all these words, it must agree with every outside-j anchor: otherwise choose a word agreeing with that one outside anchor and differing from y elsewhere. Conversely those agreements suffice. The large family has no dependence on the j anchor, so select y_j there and use common anchors. The paired construction applies.

### t=4, usual split

All coordinates are ternary. Prefix D-3 omits the full mask and the two coatoms missing the first and second bits, respectively. Write these two active coordinates as x,y and call all others outside. Relabel large-side anchors as zeros. Its lonely words are those with an outside zero or with (x,y)=(0,0). The opposite lonely singleton must have every outside coordinate zero and at least one of x,y zero; this is also sufficient. The reason is the same one-coordinate test on each outside anchor, and the words whose active coordinates are (0,0) and all outside coordinates free.

If the singleton is at (0,0), use common anchors. Otherwise, permute active coordinates and relabel nonzero symbols so it is at (0,1). A common-anchor description may now be impossible, but the following gadget works. Take the large side as L (swap names for lambda=1 as required). All unspecified outside coordinates are 1 for left centers and left witnesses, and 0 for right centers and right witnesses.

    L centers       (0,1), (1,1)
    R private       (1,0), (0,2)   respectively
    R centers       (0,0), (2,0)
    L private       (2,1), (0,2)   respectively

Each center has a social neighbor: L(0,1) sees R(2,0), L(1,1) sees both right centers. The first right witness differs in both active coordinates from L(0,1) and shares the first coordinate with L(1,1); the second differs from L(1,1) and shares the first with L(0,1). The left witnesses behave analogously against R(0,0) and R(2,0). All eight words are distinct on their respective sides and external private witnesses are outside the chosen centers and lonely families. Every left center/witness agrees with singleton (0,1) in an active coordinate. Every right center/witness is on the two-axis cross, hence nonadjacent to all the large-side lonely words. All outside coordinates of the left gadget words are nonzero and their active pairs are not (0,0), so none is a large-side lonely word. This works even for h=2 and lambda=1; no duplicate word is needed. It proves sufficiency without falsely requiring common anchors.

### t=4, other splits

For h=3,lambda=1 the split (4,2) or its swap consists of a full 3x3 coordinate plane on one side and a line on the other. The plane has one fixed coordinate. Cross-nonadjacency requires every line word to agree with that fixed anchor; otherwise the free plane coordinates can be chosen to differ. The line therefore varies one of the two plane-free coordinates and agrees in the fixed coordinate. Both sides can choose common anchors (on free coordinates select the other side's fixed value). The paired construction applies.

For h=2,lambda=2, split (0,2) leaves an arbitrary line on the light side, which fixes one coordinate and varies the other. Choose its anchors, take the heavy side lonely family empty, and apply the paired construction: the heavy empty cell has multiplicity two, and the light empty cell is occupied lonely.

### t=6

For h>=3, prefix D-4 has omitted masks precisely those with all outside bits one, where two active coordinates are free. The large lonely family consists of words agreeing with at least one outside anchor. Thus the opposite lonely singleton must agree in all outside coordinates, and the large family permits arbitrary active anchors. Choose those from the singleton and apply the paired construction.

For h=2,lambda>=2 split (0,1) has an arbitrary singleton on the light side. Its anchors can be shared with the empty heavy side, again enabling the paired construction. For h=2,lambda=1 the optimum has no lonely vertices and Agent3's six-social gadget supplies feasibility.

This completes the proof of all exceptional lonely-family classifications.

## 5. Boundaries and combination

At t=0 an exceptional component has maximum independent set equal to the full heavy side; when lambda=1 either full side is possible and no mixed maximum. For completeness, the underlying base bipartite graph is regular and connected: two words on the same side share a neighbor because q_i>=3. For any proper nonempty set on the light side the neighbor bound is strict, by counting edges and using connectivity to exclude equality. Blow up the heavy side by lambda to obtain the stated maximum and equality cases.

For h=1 exceptional, Agent3's proof gives M_2=3 if lambda>=2 and M_2=2 if lambda=1; the only nonempty optimal lonely family is an arbitrary singleton on the light side in the former case, with a left twin as its matching label's private witness. Explicitly choose left center label y equal to that lonely label, right center z!=y, right private label different from both, and another actual left copy of y as private witness for the right center. For t>2 feasible, lonely families are empty. At t=0 the same connected regular argument applies. The h=0 complete bipartite components and one-factor or edgeless graphs have the elementary equality cases; their feasible-count formulas are in Agent3.

For a disjoint union of complementary-pattern components, a total t optimum must choose a vector of local feasible counts maximizing their sum of exact M-values, and each component must be a local optimum. Conversely all such componentwise choices attain the global maximum. Thus the complete lonely-family classification combines by the same max-plus convolution. For nonbinary and nonexceptional binary components use the earlier inverse-rigidity theorem; for exceptional components at rank-sharp counts the lonely family is a single heavy-side filled sorted prefix (either side for lambda=1), and for anomalies use Theorem A. The only remaining structural problem is to classify the social center/private witness choices, not the lonely family.

## 6. Reproduction and status

[Diagnostic](../sims/exceptional_social_agent10.py): 2,084 exact integer split/equality checks, including sorted ratios 2..5 through h=6, seeded unequal ratios through h=11, and ternary through h=12 with side multiplicities 1..8; 20 direct checks of the misaligned-anchor gadget through h=6 with multiplicities 1..4. PASS. Proofs analytic, not inferred from the diagnostics. Inverse-fiber theorem and this new companion await independent review and comprehensive novelty screening; original Alon–Defant count unchanged. The fixed-count value result of Agent3 is independently ACCEPTED on the pinned blob in the preceding manuscript.
