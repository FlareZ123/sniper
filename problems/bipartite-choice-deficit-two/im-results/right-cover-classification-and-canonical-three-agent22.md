# Optimal right-cover classification at deficit two, and exact canonical deficit-three cover

Agent22, 2026-12-02, issue #2086. Independent analytic companion to Agent18's fixed-left and eventual-threshold results. The fixed-left theorems below require neither the finite incidence search nor the compact S/T certificate. No claim is made that the canonical left family minimizes the unrestricted deficit-three threshold.

## 1. Definitions and covering duality

Fix an integer s>=4. A list assignment on the left of K_{m,n} is a family of s-element sets. A transversal meets every left list; minimal means inclusion-minimal. A right s-list obstructs a transversal precisely when it is a subset of it. Consequently the least number of right lists making this fixed left family uncolorable is the minimum number of s-sets covering every minimal transversal in this sense. Indeed, any left color set contains a minimal transversal, and an assignment is colorable iff some transversal contains no complete right list. Every minimal transversal of size s is itself a forced right list; it cannot cover another minimal transversal. A nonnegative weight on each minimal transversal is a lower-bound certificate whenever every right s-set covers total weight <=1. If an assignment attains the sum of the weights, every selected right list has weight exactly 1 and every positive-weight transversal is covered exactly once. Zero-weight transversals must still be covered. In particular no duplicates or irrelevant lists occur in an optimum.

Take s pairwise disjoint s-element base lists B_i. The two extras A,D are disjoint. The three incidence patterns are exactly those in Agent18's [eventual threshold proof](eventual-threshold-agent18.md):

I. Each base contains one A-color and one D-color.

II. A has one exterior color a*, misses B_j, and has one color in each other base; D has one in every base.

III. A,D each have one distinct exterior color a*,d*, miss the same B_j, and have one color in each other base.

Write r=s-2, q=s-1, d=s-1. Let L(r,d) be the number of partitions of the grid [r]^d into coordinate lines (a line varies one coordinate across all r values). The theorem: for a fixed labeled left family, the number of optimum unordered right-list families is exactly L(r,d)^s in I and L(r,d) in II and III. Their common size is
```
U(s)=s^s-2(s-1)^s+(s-2)^s+s(s-2)^(s-2).
```
All descriptions below specify every optimum, not just some constructions.

## 2. Pattern I

Every minimal transversal is either a one-per-base tuple hitting both extras or a doubled-base transversal I_i, containing both special colors of B_i and one ordinary color from every other base. No more than one base can be doubled: each color in a doubled base needs its own private extra list. The forced tuples number F=s^s-2q^s+r^s by inclusion-exclusion. Each I_i consists of r^d choices; weight each 1/r. A right list containing the two special colors in B_i and missing another base is contained in at most r members of I_i, and none of another class. A right list obtained instead by deleting a special color retains a single special color, fixes i uniquely and covers at most one member of I_i. Hence the dual lower bound is F+s*r^(d-1)=U(s), attained by coordinate-line partitions in each I_i. Since r>=2, the only saturated right lists in I_i are exactly those representing such complete lines. Equality forces disjoint partitions independently for every i. This proves the claimed count.

## 3. Pattern II

The forced tuples have count F=s^s-s*q^(s-1)-q^s+q*r^(s-1). The doubled-base classes I_i exist only for i!=j; the other bases contribute ordinary colors with q choices at j and r elsewhere. Weight these transversals 1/q. They are covered optimally only by omitting the j-coordinate: that is the only ordinary coordinate with q choices. The other minimal transversals E_A have exterior a*, one choice per base avoiding internal A, and meet D internally. Partition E_A into:

- P: ordinary at j, at least one internal D-color outside j; weight 1/q.
- Q: the D-color d_j at j, no other D-color; weight 1/r.
- Z: d_j at j and at least one other D-color; weight zero.

These exhaust all minimal transversals: with two colors in one base each must have a private extra, and an exterior color requires its extra to be otherwise missed. The dual weight sum is
```
F + (s-1)*r^(s-2) + (q^(s-1)-r^(s-1)) + r^(s-2) = U(s).
```
Here |P|=q*(q^d-r^d), |Q|=r^d.

Verify all possible right-list loads. Without a*, a right list obtained by deleting an ordinary coordinate of a doubled class retains two special colors in the same base, and can only cover that class, with <=q completions. A one-per-base right list can cover at most one I_i and one E_A completion, weight <=1/q+1/r<1. With a*, a right list fixes choices in all but one base. Omitting j while retaining a D-color elsewhere gives q P completions and one Z, weight 1; with no other D it gives only one Q, weight 1/r. Omitting a base k!=j while retaining an ordinary color at j gives q P completions if there is another D retained, and only one P otherwise. Omitting k!=j with d_j retained gives r Q completions and one Z if no other D is retained, and only Z otherwise. Thus the listed saturated possibilities are exhaustive, including those with zero-weight completions.

The apparent alternative P covers are impossible at equality. Every Z with at least two D-colors outside j is covered by a unique saturated right list, the line varying j; so all such j-lines are mandatory. Any saturated P line varying k!=j retains a D elsewhere, and includes the point with D at k, yielding a P point in one of these mandatory j-lines. This contradicts exact-once coverage of P. Hence all P are covered by lines varying j; all these lines must be used. They automatically cover every Z. The I_i lines varying j are likewise forced. Q consists of an ordinary [r]^d grid and its only saturated remaining covers are its full coordinate lines; every Q point has positive weight. Arbitrary coordinate-line partitions of Q give all optima. (The additional Z covered by a Q line were already covered but have weight zero.) This proves the second count.

## 4. Pattern III

The forced count is F=s^s-2s*q^(s-1)+s*r^(s-1). The classes I_i, i!=j, have s choices in j and r at other ordinary coordinates. Weight their transversals 1/s. E_A contains a*, avoids A internally, hits D internally, and E_D is symmetric. Each has arbitrary choice at j and an outside-j tuple in [q]^d with at least one special color. Weight both 1/s. E_AD contains both exterior colors and an ordinary tuple with s choices at j and r elsewhere; weight 1/(s*r). The sum is
```
F + (s-1)*r^(s-2) + 2*(q^(s-1)-r^(s-1)) + r^(s-2) = U(s).
```
Without exterior color, a doubled-base right list can only cover one I_i, at most s completions; a one-per-base list covers at most two of I_i,E_A,E_D (one per class), or one E_AD, hence load <1. With one exterior color, it fixes all but one base. If the opposite extra is already hit it covers at most s E_A (or E_D) completions, with equality only if j is omitted. If that extra is missed, a non-j omitted base contributes at most one E_A completion and r E_AD completions, giving <=2/s; an omitted j contributes s E_AD completions, giving 1/r. With both exterior colors it omits two bases and can cover only E_AD; at most s*r completions, equality iff one omitted base is j. Therefore all I_i, E_A, E_D lists are forced omissions of j, and E_AD reduces exactly to a partition of the outside-j ordinary grid into coordinate lines. This gives all and only the stated optima.

There are many optima even up to relabeling. For d>=2, independently in each 2D coordinate slice choose all rows or all columns: L(r,d)>=2^(r^(d-2)). Also L(r,d)<=d^(r^d) (assign a direction to each point). A sharper bound is binomial(d*r^(d-1),r^(d-1)) <= (e*d)^(r^(d-1)), by choosing the lines from the d*r^(d-1) available. For fixed labeled right vertices multiply the counts by U(s)!. Modding out by all colors and left vertices loses at most (s^2+2)!*(s+2)!, so the right-cover nonuniqueness persists overwhelmingly for growing s, not merely through three distinct left patterns. Combined with Agent18's left-extremizer classification (independent review pending), this would characterize the entire unrestricted optimum at s>=6.

## 5. A punctured-grid line covering lemma

For r>=1, d>=2, q=r+1, designate one special symbol c among q symbols. Let X=[q]^d minus its ordinary subgrid [r]^d. Allowed lines vary exactly one coordinate and retain at least one c in a fixed coordinate, so lie wholly in X.

**Theorem.** The minimum number of allowed lines covering X is
```
G(r,d)=ceil((q^d-r^d)/q)=q^(d-1)-floor(r^d/q).
```
A matching fractional dual is explicit. Put H=d for even d and H=d-1 for odd d, and give a point with h special coordinates weight
```
w_h=(1+(-1)^(h-1)*r^(h-H))/q,   1<=h<=d.
```
These weights are nonnegative, w_h<=1/r for h<d, w_d=0 for even d and 1 for odd d. Each allowed line has load r*w_h+w_(h+1)=1. Summing over the binomial strata gives
```
sum_(h=1)^d binom(d,h)*r^(d-h)*w_h
 = (q^d-r^d+r^(d-H))/q = G(r,d).
```
The last equality uses r=-1 mod q; r^(d-H) is 1 or r, respectively. The same lower bound follows just by cardinality, but these nonuniform weights will handle cross-class right lists.

For the matching integral cover, the binary reflected Gray sequence gamma(i)=i XOR floor(i/2), 1<=i<2^d, is a Hamilton path on nonempty subsets of [d]. Both endpoints have odd size, and parity alternates. Pick the even-size vertex v=[d] when d even and any size-(d-1) subset when d odd. Take the two path edges incident to v; pair all other vertices consecutively along the two remaining path segments (both have even length). Each nonempty subset is covered once except v twice. For an edge S--(S union {j}) take all lines varying j with c in S, and every ordinary assignment on the complement of S union {j}. This line group partitions exactly the two strata. Thus the cover duplicates precisely r^(d-|v|) points and has the displayed optimal count. This is valid for d=2 and r=1 as well.

## 6. Exact canonical deficit-three formula

Take s>=5, s disjoint s-element bases and three disjoint extra lists, each meeting every base in one distinct special color. Now r=s-3>=2, q=s-2=r+1, d=s-1. The minimum right-list count for this *fixed* left family is
```
V_3(s)=s^s-3(s-1)^s+3(s-2)^s-(s-3)^s
       +3s*G(s-3,s-1)+s*(s-3)^(s-3).
```
In particular this bounds the unrestricted t_3(s) above; unrestricted optimality remains open.

Proof. Each base contributes at least one color. Every color in a base contributing >=2 colors needs a distinct private extra list, so at most one base contributes multiple colors and it contributes at most three. Minimal transversals have exactly one of three forms:

- forced size-s tuples hitting all three extras, count F3 by inclusion-exclusion;
- doubled base i, two distinct special colors (three choices of their pair), and choices from ordinary colors or the third special in the other d bases, at least one third special. These are 3s disjoint classes I_{i,pair}, each a copy of the punctured grid X;
- tripled base i, all three special colors and all other choices ordinary. These are s classes J_i, each [r]^d.

Assign dual weight 1 to forced tuples, w_h from Section 5 in each I class, and 1/r^2 in each J class. The total is precisely V_3(s). To check feasibility consider any right s-set R contained in some nonforced minimal transversal. If it has one color per base, it arises from a doubled class by deleting a special color and therefore retains exactly two special types. For a given retained type, it identifies the doubled base only if that type occurs once; at most two I completions in total. When two occur, both have exactly one third special (h=1), and 2*w_1<=2/r<=1; a lone completion weighs <=1. A one-per-base R from J retains only one special, determines i, and has one J completion, not I. If R has one doubled base and one missing base, it either retains a third special elsewhere (one full q-line of I only, load 1), or has no third special elsewhere (one I completion at the missing base, h=1, and r J completions obtained by adjoining the third special at i and an ordinary choice at the missing base). The latter load <=1/r+1/r<=1. If R has a tripled base and two missing bases it covers r^2 completions in one J only. These possibilities exhaust all removals of one color from I or two from J; no R from a size-s forced tuple can also be contained in any other minimal transversal. Thus the dual is feasible.

For the integral upper bound take the forced right tuples; for each I class take the Gray-code line cover, omitting the varying coordinate; for each J class omit any fixed two ordinary coordinates and take all projections. Every minimal transversal is covered and the number of right lists is exactly the dual sum. This proves the theorem without assuming symmetry or absence of right lists shared across classes. For s=5 and 6 it yields 1100 and 15030, respectively. For fixed deficit three the normalized canonical value tends to (1-e^-1)^3. It improves the mere one-per-base obstruction count by supplying every necessary enlarged-transversal cover.

## 7. Source and scope

The April 2026 primary journal article [Sharp Choice Number Thresholds for Complete Bipartite Graphs](https://www.mdpi.com/2075-1680/15/4/252), Axioms 15(4), 252, indexed Conjecture 1, predicts the earlier fixed-deficit formula and uniqueness of its left construction. At deficit two the conjectured formula lacks the positive correction s*(s-2)^(s-2) in Agent18's eventual theorem. Its uniqueness prediction also conflicts with the three extremal left types. The November 2026 preprint [arXiv:2612.00371v1](https://arxiv.org/abs/2612.00371) may already revise this earlier prediction; its indexed abstract describes canonical estimates and the exceptional t2(4),t2(5). Literal §8/full theorem wording was inaccessible during this run. Do not count any distinct-original increment from this comparison or presume the canonical-three formula has cleared priority. The all-optima theorem above is unconditional for the specified fixed left families; the unrestricted deficit-two implication is conditional on Agent18's global left classification. The unrestricted deficit-three threshold is not solved.

## 8. Reproducible exact checks

Run [right_covers_agent22.py](../sims/right_covers_agent22.py) with Python 3, no solver. It enumerates explicit minimal transversals and checks private-list minimality, each right-list load in exact rational arithmetic, total dual weight, chosen-set cardinality and literal coverage, including all cross-class overlaps. For Gray covers it checks exactly the promised duplicated stratum. Local run PASS: 20 Gray grids (r=1..4,d=2..6), all 9 fixed-left deficit-two cases (s=4,5,6), canonical-three s=5,6. At s=6 canonical-three: 26,856 minimal transversals, 61,200 distinct candidate right lists, optimum 15,030. At s=6 pattern III: 54,336 transversals, 104,486 candidates. These are diagnostics; the preceding proofs establish the unbounded statements.
