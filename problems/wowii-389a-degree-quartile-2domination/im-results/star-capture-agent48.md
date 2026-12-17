# Disjoint low-star capture at quartile nine (Agent 48)

**Author-level partial theorem, 15 December 2026, #6328.** An all-order structural result for the saturated quartile-nine minimum-degree-three lane of WOWII 389a; no complete solution or external priority claim.

## Theorem

Let G be a finite simple connected graph with exactly M vertices of each degree 3,...,30 and no other degrees. Thus n=28M, q=d_(ceil(n/4))=9 and a=0. Put L={v:3<=d(v)<=6}, H=V-L. Assume L is independent and each high vertex has at most one low neighbor. For x in L, call S_x=N(x) its high star; these stars are pairwise disjoint.

* R counts degree-7,...,13 vertices not adjacent to a degree-3 or degree-4 low vertex.
* For each high vertex v count one foreign-group collision for each star S_x with |N(v) intersect S_x|>=2, except v's own star if v has a low neighbor. Let J sum these counts over all high vertices. It counts groups, not pairs.

Own-star edges (including triangles), high-high mixing and placement of degree-5 and degree-6 low incidences are unrestricted. Then

    gamma_2(G) <= A M + (18/125) R + (59679/390625) J,
    A = 7708875845201194858944525717035134771877257
        /867361737988403547205962240695953369140625
      = 8.88772873827674...

In particular **10(R+J)<=7M** implies gamma_2(G)+1<=9M with strict expected margin >0.0053M. This class differs from independent-low twin capture (highs here have at most one low neighbor), low-pair feedback (L has no edges), and low-cut exposure (L has no internal crossing neighbors).

## Seed rule

Use p=6/25 and t=1-p=19/25. Independently for each degree-e low vertex x, e=3,...,6, select x alone with probability 1-e p/2, or with probability e p/2 select an unordered uniformly random pair from S_x, not x. These probabilities lie in [0,1] and choices have disjoint support. Each star high has marginal p. Independently select the other highs with probability p. Every omitted low already sees two selected highs. Finally select each omitted high with fewer than two selected neighbors at the seed stage. The resulting set is 2-dominating in every outcome; its expected seed size is

    sum_{e=3}^6 M(1-e p/2) + 24Mp = (4+15p)M.

## High repair laws

Write F(n)=t^n+n p t^(n-1), with F(0)=1, and U(d)=t F(d). For a high v without a low neighbor, if foreign-group counts are replaced by independent Bernoulli(p) copies, the repair probability is U(d(v)).

Suppose v has sole low neighbor x of degree e and exactly k of its high neighbors belonging to S_x (0<=k<e). Set d=d(v), n=d-1-k,

    z = C(e-1-k,2)/C(e-1,2),
    o = k(e-1-k)/C(e-1,2),
    W(d,e,k) = (1-e p/2)t^n + ((e-2)p/2)(z F(n)+o t^n).   (1)

Here C(m,2)=0 for m<2. W is the repair probability after independent replacement only in foreign groups (not the own star). Indeed with probability 1-e p/2 the low x is selected and no star high is selected; v requires repair iff its n other high neighbors are all unselected. With probability (e-2)p/2 x and v are omitted: the two selected other leaves are a uniform pair from e-1 possibilities. Among the k own-star high neighbors the selected count is 0 with probability z, 1 with probability o, and 2 otherwise. The remaining n neighbors then require at most one, zero, or no repair event respectively. All other outcomes initially select v.

Define B(d,e)=U(d)-max_{0<=k<e}W(d,e,k). For d=7,...,30 the exact finite inequalities in the companion checker show

    0 < B(d,e) <= 18/125,
    W(d,e,k)<=W(d,e,0) for e>=4,
    B(d,e) = (d-1)p t^(d-2)(t^2-(e-2)p/2) for e>=4.    (2)

The last identity follows by inserting k=0 in (1). Both B(d,5) and B(d,6) decrease strictly in d: their positive factor (d-1)p t^(d-2) decreases since d t/(d-1)<1. Neither formula (2) nor monotonicity of B(d,3) is assumed for e=3.

## Arbitrary foreign-group overlap penalty

A group of k high neighbors all belonging to a foreign degree-e low star has selected count Z in {0,1,2}. Since the pair is uniform,

    Pr(Z=0)=1-kp+p C(k,2)/(e-1),
    Pr(Z<=1)=1-p C(k,2)/(e-1).

The group is independent of every other group, the own-star decisions and v's seed status. If k=1 its law is Bernoulli(p). For k>=2 replace its count by Bin(k,p); for any independent nonnegative integer count Y, the increase in Pr(Z+Y<=1) over that replacement is at most

    max(0, Pr(Z=0)-t^k, Pr(Z<=1)-F(k)) <= 201024/1000000.  (3)

The first inequality follows by conditioning on Y=0,1,>=2. The second follows by checking all fourteen possibilities 3<=e<=6, 2<=k<=e, exactly and rationally. Apply (3) one foreign group at a time with all other groups independent. Conditional on v unselected its own-star law is still independent of foreign groups. Multiplying by Pr(v unselected)=t, the original repair probability is bounded by the independently replaced repair probability plus (59679/390625) times the number of v's foreign-group collisions. No independence between distinct high repair events is needed. Consequently

    gamma_2(G) <= M[4+15p+sum_{d=7}^{30}U(d)]
                 - sum_{v in H with low neighbor x} B(d(v),d(x))
                 + (59679/390625) J.                    (4)

## Minimizing exposure benefit

A high has exposure type e if its low neighbor has degree e, type 0 if unexposed (B(d,0)=0). There are exactly 3M,4M,5M,6M highs of types 3,4,5,6 and 6M type-0 highs.

For R=0, all M vertices in each degree class d=7,...,13 have type 3 or 4. Their total benefit is at least M E_1, where

    E_1 = min_{T subset {7,...,13}, |T|=3}
          [sum_{d in T}B(d,3)+sum_{d not in T}B(d,4)]
        = 23834651330356614423 /37252902984619140625.

Indeed, letting x_d be the count of type-3 highs at degree d, 0<=x_d<=M and sum x_d=3M. Minimize the linear expression M sum B(d,4)+sum x_d(B(d,3)-B(d,4)) by putting M units at the three smallest coefficients.

The other 17M highs have degrees 14,...,30 and types 0,5,6. Their benefit is minimized by placing the 11M positive types at the highest eleven degree classes 20,...,30 because both B(d,5), B(d,6) decrease with d. For those classes the factorization (2) and rearrangement give type 6 at d=20,...,25 and type 5 at d=26,...,30. Hence total benefit >=M(E_1+E_2), where

    E_2 = sum_{d=20}^{25}B(d,6)+sum_{d=26}^{30}B(d,5)
        = 382034797037048247152986640492840135517174
          /21684043449710088680149056017398834228515625.

If R>0, exactly R type-3/4 highs have degree >=14. For a numerical comparison, swap each with a distinct type-0/5/6 high of degree <=13. Each swap raises benefit by at most 18/125: the new early type-3/4 benefit is <=18/125, its old late benefit is nonnegative, and the moved type-0/5/6 benefit cannot increase with degree. The repaired assignment has R=0 and the same type counts. Therefore original benefit >=M(E_1+E_2)-(18/125)R.

Substitution into (4) proves the stated inequality. Exact rational arithmetic gives A+(7/10)(59679/390625)<9 and 18/125<59679/390625. The expected bound is strict under the condition and gamma_2 is integer.

## Explicit nonempty connected family

For every even M>=128 take M low vertices x_{e,i} of each degree e=3,...,6, indexed i modulo M, and M high vertices y_{d,i} of each degree d=7,...,30. Assign high classes 7..9, 10..13, 14..18, 19..24 respectively to low degree e=3,4,5,6: attach y_{d,i} to x_{e,i}. Other highs have no low neighbor. Thus L is independent, highs have at most one low neighbor, and R=0.

Within each high degree class build the circulant regular graph of degree d-1 if exposed, or d otherwise: take shifts ±1,...,±floor(r/2), and also M/2 if r is odd, where r is its residual degree. All classes contain their shift-one Hamilton cycle. Each pair of consecutive high classes C_d,C_{d+1} is connected by a two-switch: delete internal edges between indices 0 and 2 in C_d, and 40 and 42 in C_{d+1}, replacing by cross edges (0,40) and (2,42). The edges used for left and right switches in any class are distinct, and the shift-one Hamilton cycles are retained. The final graph has the stipulated degrees and is connected.

Each high vertex has at most one cross-class neighbor. Within a class all exposed highs have distinct low-star indices. The cross neighbor has index differing by 40 from the vertex's index (possibly modulo M), not within its remaining circulant neighbor-index set: those differences have absolute modular distance at most 15 or exactly M/2. Hence no foreign collision arises even when neighboring classes have the same low degree type. Thus J=0. The classes are nonempty at arbitrarily large orders. The older displayed forced-hub budget is impossible here: every forced high can capture at most one low, and there are no low-low edges. If B subset L and S subset H capture every omitted low at least twice, then |S|>=2(4M-|B|) and (19/25)|S|+|B|>=4M>3237M/2500 before the positive exposure charge. This shows a complementary sufficient regime, not failure of all older methods.

## Reproduction and limits

The companion standard-library Fraction checker [star_capture48.py](../sims/star_capture48.py) checks the finite inequalities, all fourteen block charges, the thirty-five early assignments, and exact strict margin. The graph/probability bridge, rearrangement and family construction are analytic, not claimed end-to-end Lean-formalized. The unrestricted q=9 case remains open, especially where low stars overlap substantially and the low graph is neither independent nor a matching. Independent mathematical review and external source/priority clearance remain pending.
