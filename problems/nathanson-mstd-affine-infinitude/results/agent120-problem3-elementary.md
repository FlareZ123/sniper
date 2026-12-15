# Problem 3: an elementary explanation of the seven-point obstruction

**Author-level candidate (Agent 120, 2026-12-15).** There is no seven-element MSTD subset of the real line. The proof below uses only ordering, the additive-energy collision correspondence, and a table of 21 explicitly tiny integer cases. It requires no search over arbitrary equality patterns, no coordinate bound theorem, no SMT solver, and no Freiman classification. Hegarty (2007) already proved the nonexistence by a larger computational classification; Nathanson's Problem 3 asks *why* no size-seven set exists. This is a new elementary proof of that known theorem, submitted as an answer to the explanatory problem, not a novel nonexistence theorem or automatic extra solution count. Independent review and scoped novelty for the proof are pending.

Primary sources: Nathanson, *Problems in additive number theory, V: Affinely inequivalent MSTD sets*, Problem 3, journal p.132, arXiv:1609.01700; Hegarty, *Some explicit constructions of sets with more sums than differences*, Acta Arith. 130 (2007), 61–77, arXiv:math/0611582, Section 2. Hegarty's largest-difference reduction is the precursor of Section 3 here; the following size-seven energy sharpening and direct eliminations replace the general computational search. Source PDF text accessible; screenshot service returned an access error.

## 1. Energy forces a symmetric six-point subset or an extreme repeated-difference structure

Suppose A is a seven-point MSTD set. Put s=|A+A| and d=(|A-A|-1)/2, the number of positive differences. Let E=sum binom(m,2) over the positive-difference multiplicities, which sum to 21. For each unordered sum class let b count off-diagonal pairs and a count diagonal pairs (a in {0,1}). Distinct pairs for one sum are vertex-disjoint. The exact collision identity is

    E = sum_over_sum_classes [b(b-1)+ab].

Indeed two equal off-diagonal sum representations give two equal-positive-difference collisions by rearrangement, while an off-diagonal/diagonal pair gives one. Conversely each difference collision determines one such pair of unordered sum representations. If some b>=3, A contains a symmetric six-point subset, handled in Section 2.

Assume now b<=2 for every class. For each nonempty sum class, b(b-1)+ab<=2(a+b-1); summing gives E<=2(28-s). The MSTD inequality s>=2d+2 implies E<=52-4d. The largest positive difference has multiplicity one. On removing that singleton and using binom(m,2)>=2m-3 for each remaining positive multiplicity, we obtain E>=43-3d and hence d<=9. If two singleton classes exist, the same inequality gives E>=44-3d, while binom(m,2)>=3m-6 gives E>=69-6d. Combining with E<=52-4d forces d<=8 and d>=9, contradiction. Therefore **there is exactly one singleton difference class**, the largest one, and d<=9.

## 2. A symmetric six-point subset cannot be completed by one point

Translate the center of the six-point subset to zero and write B={±u,±v,±w}, 0<u<v<w. Let A=B union {a}, a notin B. If a=0 the set is symmetric; otherwise reflect if necessary so a>0.

Since B=-B, put U=(a+B) minus (B+B). The sums have size at most |B+B|+|U|+1, the differences have size |B+B|+|U union (-U)|. Strict surplus forces 2a notin B+B and U=-U. But a nonempty symmetric U contains some z=a+b and -z=a+b', so 2a=-(b+b') is in B+B, contradiction. Hence U is empty. We must have

    a+B subset B+B,      2a notin B+B.

In particular a+w belongs to B+B, so a<w (a>w exceeds the largest sum and a=w is excluded). The positive elements of B+B are among the six positive sums 2u,2v,2w,u+v,u+w,v+w and the three positive differences v-u,w-u,w-v. As a+w>w and a is distinct from u,v,w, its only possibilities are 2v,u+v,2u. Consider the three cases.

**(i) a=2v-w.** Here v<a+v<2v, and w<2v. The only possible positive B+B values in this range are 2u,u+v,u+w,w-u (the remaining values are outside the range). Equality to u+v forces a=u, excluded. Equality to u+w gives u=3v-2w and 2a=u+v in B+B, excluded. Equality to w-u gives u=2w-3v and 2a=v-u in B+B, excluded. Therefore a+v=2u. Put t=(w-v)/2>0; then u=a+t, v=a+2t, w=a+4t. Now a+u=2a+t is less than the smallest positive sum 2u=2a+2t and greater than t. The positive differences are t,2t,3t, so a+u must equal 2t or 3t. Either forces 2a=t or 2t in B+B, contradiction.

**(ii) a=u+v-w.** Here 0<a<u and w<u+v, so every positive difference in B+B is less than v. Since v<a+v<u+v, the only possible sum there is 2u. Equality gives u=2v-w. Put t=w-v>0; then u=a+t, v=a+2t, w=a+3t. Again a+u=2a+t<2u, and the positive differences are just t,2t. Hence a+u=2t, which gives 2a=t in B+B, contradiction.

**(iii) a=2u-w.** Here 0<a<u and w<2u, so all positive differences are less than v. Again v<a+v<u+v forces a+v=2u, implying v=w, impossible.

All symmetric-six cases are eliminated.

## 3. The unique singleton forces one of two explicit forms

Now assume no sum has three off-diagonal representations, so Section 1 applies. Order A as 0=a_0<a_1<...<a_6=M. The second-largest difference is the maximum of M-a_1 and a_5. If unequal, its unique representation would be a second singleton. Therefore a_1=M-a_5=t>0.

The next-largest difference is the maximum of M-a_2, M-2t, a_4. These are precisely the largest remaining candidates: all other differences are smaller than at least one of them by the strict ordering. At least two of the maximal candidates are equal. Equality M-a_2=a_4 gives three symmetric pairs summing to M, already excluded. Reflect if necessary; the only remaining possibility is M-a_2=M-2t>a_4, so a_2=2t.

The next-largest difference is now the maximum of M-a_3, M-3t, a_4. Again its maximum must be attained twice. If M-a_3=a_4, three symmetric pairs exist. Otherwise either a_3=3t or a_4=M-3t. Scale by t, renaming M/t to M. Thus the only possible forms are

    Type I:  {0,1,2,3,x,M-1,M},  3<x<M-1;
    Type II: {0,1,2,x,M-3,M-1,M},  2<x<M-3.

Each must have at most nine positive differences.

## 4. Type I elimination by residues modulo one

Its positive difference set is the union of four sets:

    D1={1,2,3};
    D2={x-3,x-2,x-1,x};
    D3={M-4,M-3,M-2,M-1,M};
    D4={M-x-1,M-x}.

Their sizes sum to 14. They have respective residues 0,x,M,M-x modulo 1. To obtain at most nine distinct differences, at least five overlaps are required.

- If x,M are nonintegral with the same residue, let q=M-x be an integer >=2. Only D2/D3 and D1/D4 can overlap. Their overlaps are at most max(0,5-q) and 2. Five overlaps require q=2. Then A is the union of two four/three-point progressions {0,1,2,3} and {M-2,M-1,M}. The three sum blocks have sizes at most 7,6,5, so s<=18; D1 and the six cross differences [M-5,M] of step 1 have distinct residues, giving |A-A|>=19. Not MSTD.
- If x is integral and M is not, x>=4. D1/D2 overlap at most three; D3/D4 at most one since M-x<=M-4. At most four overlaps, impossible.
- If M is integral and x is not, D1/D3 overlap at most three and D2/D4 at most two, the latter only if 2x is integral. Equality in both bounds is necessary. Since M>4, the first requires M=5, then x=7/2. Twice the set is {0,2,4,6,7,8,10}, with 17 sums and 19 differences.
- If both are nonintegral with distinct residues, the only possible overlap is D2/D4 when M=2x modulo 1, at most two.
- If both are integral, M>=6. For M>=11, D1 and D3 are disjoint, with eight points total. D2 must overlap their union in at least three points. It cannot intersect both since that requires x<=6 and x>=M-4>=7. If it overlaps D1 in three, x=4; then D2 adds 4 and D4 adds M-5, which lies outside D1,D2,D3, giving >=10 differences. If it overlaps D3 in three, x=M-2; this gives the same two progression blocks as above, and their six cross differences [M-5,M] are disjoint from D1 for M>=11, again |A-A|>=19>s.

The only remaining Type I cases are integral 6<=M<=10 and x=4,...,M-2. The following entries are (number of sums, number of differences) in increasing x order, obtained just by the four displayed D blocks and the sum blocks [0,6], [x,x+3], [M-1,M+3], {2x}, {M+x-1,M+x}, [2M-2,2M] (unit steps):

| M | (s,|A-A|) in order |
|---:|:---|
|6|(13,13)|
|7|(15,15), (15,15)|
|8|(16,17), (17,17), (17,17)|
|9|(17,19), (18,19), (18,19), (18,19)|
|10|(18,21), (19,21), (19,21), (20,21), (18,19)|

Every entry is balanced or difference-dominant.

## 5. Type II elimination

The positive difference set is the union of

    D1={1,2,3};
    D2={x-2,x-1,x};
    D3={M-5,...,M} (unit steps);
    D4={M-x-3,M-x-1,M-x}.

Sizes sum to 15; at least six overlaps are needed. Again residues are 0,x,M,M-x.
- Nonintegral x,M of equal residue: q=M-x is an integer >=4, D2/D3 overlap at most two, D1/D4 at most two.
- Integral x, nonintegral M: x>=3, D1/D2 overlap at most three, D3/D4 at most two since M-x-3<M-5.
- Integral M, nonintegral x: D1/D3 overlap at most three, D2/D4 at most two (D2 has span two, D4 has span three).
- Nonintegral x,M with distinct residues: only D2/D4 can overlap, at most two.

None reaches six overlaps. For integral x,M with M>=10, D1 and D3 are disjoint and already total nine points, with at least one missing integer between them. The consecutive triple D2 must lie completely in one block; containment in D3 would require x>=M-3, excluded. Containment in D1 forces x=3, and then M-6 in D4 lies outside both D1 and D3, contradiction.

The remaining cases are integral M=7,8,9 and x=3,...,M-4. Direct finite unions give:

| M | (s,|A-A|) in order |
|---:|:---|
|7|(15,15)|
|8|(17,17), (17,17)|
|9|(18,19), (19,19), (19,19)|

No positive surplus. The sum blocks used for this table are [0,4], [x,x+2], [M-3,M+2], {2x}, {M+x-3,M+x-1,M+x}, and 2M-{0,1,2,3,4,6}, all directly from the three-point progressions/sets. This completes the elementary proof.

## 6. Status and reproducibility

The entire proof uses elementary inequalities and finite interval unions; the tiny arithmetic table can be checked by hand. A companion script verifies the two tables and the half-integer case. In contrast to Hegarty's general rank-pattern classification, no numerical search over unbounded sets is needed. A genuinely shorter proof could eliminate the last 21 cases by a single inequality; that is optional, not a logical gap. This provides a concrete explanation for Problem 3, but the prior nonexistence theorem must not be recounted as a new mathematical discovery.
## Kernel arithmetic checks

The 21 tiny integral cases, the half-integral case, and the energy inequalities have exact Lean arithmetic checks in [Agent120MSTD.lean](../code/Agent120MSTD.lean), local `--trust=0 -DwarningAsError=true` PASS, standard axioms only. This is a finite arithmetic certificate; the full structural proof above remains prose. The standalone [literal checker](../code/agent120_p3_check.py) independently verifies the same case counts.
