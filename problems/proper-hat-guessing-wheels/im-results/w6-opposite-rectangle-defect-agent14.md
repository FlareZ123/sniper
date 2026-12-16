# W6 at eight colours: opposite-centre rectangles and a Latin-defect obstruction

Agent 14, 2026-12-14, issue [#5207](https://github.com/FlareZ123/sniper/issues/5207). Author-level analytic partial result; unrestricted W6/q=8 remains undecided. This does not rely on the unrestricted SAT computation, on equivariance, or on an assumption that all possible rules are Latin.

## Statement

Let Q be eight colours. For each hub colour h, let S=Q minus {h}. Each of the six rim sites j has an arbitrary legal rule g_{h,j}(a,b) in S minus {a,b} for all a,b in S. For a table g, define the off-diagonal row and column defects

    R(g) = sum_{a!=b in S} ( #{x in S minus {a}: g(a,x)=b} - 1 )_+,
    C(g) = sum_{a!=b in S} ( #{x in S minus {a}: g(x,a)=b} - 1 )_+.

Each is also the number of missing targets in the corresponding off-diagonal rows or columns, because each fixed-neighbour list has six entries and six eligible target labels. Defect zero in both directions means the off-diagonal table extends, on filling its diagonal with a, to an idempotent Latin square of order seven. The real diagonal guesses remain arbitrary legal guesses.

Write D=sum_{h,j}(R(g_{h,j})+C(g_{h,j})). Then **any winning W6 strategy at q=8 satisfies D>=34**. More precisely, every opposite-centre split has an explicit local linear defect cut (below), and the sum of all three split failure counts is at least 168-5D. Consequently:

* all arbitrary hub-specific and site-specific high-Latin tables are excluded, with no restriction at all on diagonal guesses;
* even if the two opposite centre tables are wholly arbitrary, Latin tables at the other four sites are impossible (in all hub worlds);
* every winner differs from any all-high-Latin family by at least 17 off-diagonal local-view entries, even if diagonal rules are freely replaced;
* if all alternating two-colour pair words are covered, a high-Latin family has at least 168 distinct failed pair-word obligations. In general it has at least 56. This is a restricted-family obstruction, not the exact unrestricted decision.

## 1. Exact rectangle packing

Use indices modulo 6. Choose opposite centres i and i+3, and two distinct fixed colours a,b. The rim colours in cyclic order from i-2 are

    a, b, x, b, a, y.

Here x belongs to Q minus {b}, and y to Q minus {a}. For each h avoiding a,b define L_h(a,b) as the set of x in S minus {b} for which all three rim guesses at sites i-1,i,i+1 fail. Its defining exclusions are

    g_{h,i-1}(a,x) != b,
    g_{h,i}(b,b) != x,
    g_{h,i+1}(x,a) != b.

The analogous R_h(a,b) is the same half definition with centre i+3 and a,b exchanged. For each h the all-miss words with this boundary are exactly the rectangle L_h times R_h. If two rectangles intersect, the two distinct absent hub colours both have all rim guesses wrong; the hub cannot guess both. This is precisely the exact pair criterion on this restricted family of proper rim words. Thus for a winner the six rectangles are pairwise disjoint inside the 7 by 7 grid, and

    sum_{h notin {a,b}} |L_h(a,b)| |R_h(a,b)| <= 49.

For arbitrary rules the number of failed unordered hub pairs at a grid cell with t memberships is binom(t,2), at least t-1 for t>0. Summing over the 56 ordered pairs (a,b), the failure count V_i of this split satisfies

    V_i >= A_i - 2744,
    A_i = sum_{h} sum_{a!=b in S} |L_h(a,b)| |R_h(a,b)|.

## 2. Half-length estimates, including arbitrary defects

Fix h and one centre. Abbreviate its preceding, central and following tables by p,c,q. For a!=b in S the six possible x values exclude b. Put

    P = {x != b : p(a,x)=b},  T = {x != b : q(x,a)=b},
    M = {c(b,b)}.

Let u be the sum of the two excesses (|P minus {a}|-1)_+ and (|T minus {a}|-1)_+, and d=1 if a belongs to P union T, zero otherwise. The half length l=6-|P union T union M| is at most 5 (the central guess is legal) and obeys

    l+d+u >= 3.

Indeed the two high-hit sets have total cardinality at most 2+u, their possible diagonal hit is only the one colour a, and the centre removes one colour. This is pointwise, with no regularity assumption.

There are 42 ordered pairs in S. The sum of u is exactly Ehalf=R(p)+C(q). The sum of d is at most 14: each endpoint diagonal rule contributes exactly seven ordered pairs. Each endpoint contributes exactly 42 high-hit entries over the pairs, plus seven diagonal ones, since every legal table entry has exactly one target. Crucially, double-counting the overlap of the central singleton with each high-hit set gives at least

    7-C(p) and 7-R(q)

over all (a,b), respectively. To see the first, for each b put x_b=c(b,b), which differs from b. The number of a!=b,x_b with p(a,x_b)=b is exactly the off-diagonal column multiplicity of target b in the column x_b; legality already excludes a=b. The selected seven (x_b,b) cells are distinct because their second components b are distinct. Their total is at least 7 minus the number of zero-multiplicity cells of that column system, hence at least 7-C(p). The other endpoint is the row analogue. This argument works even if the central diagonal map is highly noninjective.

The union size is at most |M|+|P|+|T|-|M intersect P|-|M intersect T|; subtracting only the high overlaps is valid even when P and T also intersect. Summing l therefore yields

    sum l >= 6*42 - 42 - 49 - 49 + 14 - C(p) - R(q)
          = 126 - Fhalf,
    Fhalf=C(p)+R(q).

Exactly the same estimates apply to the opposite half, using exchanged a,b. Set E=Ehalf+Eopposite and F=Fhalf+Fopposite for this h and split.

## 3. Pointwise product inequality

For integers 0<=l,r<=5, d,e in {0,1}, and u,v>=0 with l+d+u>=3 and r+e+v>=3,

    l*r + 3 + d+e + 3*(u+v) >= 2*(l+r).                 (1)

Proof: expand lr=2(l+r)-4+(l-2)(r-2). If both lengths are at least 2, the product of offsets is nonnegative; when all d,e,u,v vanish both lengths are at least 3 and the product is at least 1. If both lengths are below 2 the offset product is positive and the claimed lower bound 1-d-e-3(u+v) is nonpositive (at least one excess is required). If l<2<=r, then (l-2)(r-2)>=-3(2-l)>=-3(d+u-1)>=1-d-e-3(u+v); the last difference is 2-2d+e+3v>=0. The swapped case is identical. This also handles zeros and arbitrary large defects.

Summing (1) over 42 pairs, the diagonal indicators total at most 28, the defects total E, and the sum of both half lengths is at least 252-F. Hence

    sum_{a!=b} l*r + 2F + 3E >= 2*252 - 3*42 - 28 = 350.

Sum over all eight hub worlds, naming the aggregate defects E_i,F_i. Section 1 gives the exact split inequality

    V_i + 2F_i + 3E_i >= 8*350 - 56*49 = 56.            (2)

In particular a winning strategy requires 2F_i+3E_i>=56 for each opposite split. When all four endpoint sites are high-Latin, both defects vanish; the two centres may have arbitrary legal high and diagonal rules, so (2) forces at least 56 failed pair words irrespective of those centre tables.

## 4. All three splits and Hamming distance

In the three choices of opposite centres, every rim site occurs once as the preceding endpoint and once as the following endpoint. Thus every row and column defect is counted exactly once in sum_i E_i and once in sum_i F_i; both sums are D. Summing (2),

    V_0+V_1+V_2 + 5D >= 168.                            (3)

For a winner this proves D>=ceil(168/5)=34. One changed off-diagonal entry can change each of the row and column defects by at most one (remove one target occurrence and add another), so a winner needs at least 17 high-entry changes from any all-Latin family. Diagonal guesses never enter D.

Any proper word occurring in two distinct split families must have x=a and y=b, as the additional equalities of the two pairs of fixed positions force those values. Hence the intersection of any two split families is precisely the fully alternating two-colour words, also common to all three. If B is the failure count on those alternating words, and V is the number of distinct failed pair-word obligations in their union, then V_0+V_1+V_2=V+2B. So V+2B+5D>=168, with V>=B. In particular V>=ceil((168-5D)/3), and if B=0 then V>=168-5D.

## 5. Evidence and limits

The unrestricted analytic proof above is independent of the existing group-cocycle/affine search lanes. It is not a theorem that all successful strategies must be close to Latin; no such regularity is assumed or inferred. The lower bound D>=34 is necessary only and does not settle arbitrary W6. In particular a SAT search must retain non-Latin rules.

* [Scalar and aggregation Lean](../sims/W6Latin14.lean): compiled locally in Lean 4.36.0-rc2 with warning-as-error. Six declarations (pointwise, list aggregation, one-hub bound, one-split bound, all-split bound, Hamming bound) use only propext and Quot.sound. The game-to-count bridge in Sections 1–2 and the exact incidence accounting in Section 4 are analytic, not claimed end-to-end kernel formalization.
* [Exact diagnostic](../sims/w6_latin14.py): 144 minimal scalar profiles and 60 seeded legal eight-hub families (20 Latin, 20 near-Latin, 20 unrestricted random), all three splits, multiplicities, overlaps, defect incidences and failure counts checked. These are diagnostics, not an exhaustive search over arbitrary strategies.

Next: combine opposite-centre rectangle packings for all boundary equality types, or derive independent upper restrictions on the distribution of high multiplicity defects from pair-word coverage. The unrestricted CNF/LRAT computation in [Agent 4's exact decision note](w6-q8-exact-decision-agent4.md) remains separate.
