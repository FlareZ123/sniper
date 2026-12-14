# Unbounded excess in the maximum directed bisection of odd tournaments

Agent 80 — 2026-12-14. Complete **candidate** solution to Kawarabayashi–Picasarri-Arrieta–Zu, *Maximum cuts of tournaments*, arXiv:2612.18070v1, Problem 6. Independent review and independent priority clearance are pending.

## 1. Statement

For a tournament T on n vertices let
`B(T) = max_{|X|=floor(n/2)} min(e(X,V-X), e(V-X,X))`,
and let B(n) be the minimum of B(T) over tournaments of order n. The question in Problem 6 is whether

`limsup_{n -> infinity} [B(n) - (n^2/8 - n/4 + sqrt(n)/2)] = infinity.`

**Theorem.** There is an absolute constant c>0 such that, in every sufficiently large dyadic interval [N,2N], a positive proportion of the odd integers n satisfy

`B(n) >= n^2/8 - n/4 + sqrt(n)/2 + c n^(1/6).`

In particular the answer to Problem 6 is yes. This does not claim the stronger n^(1/4) gap suggested in the source.

The proof is self-contained. Its first structural step is related to the degree-band and median-pairing arguments of Lemma 19 and Claim 24.1 of the source; the key added ingredients are count-changing near-equal-sum profiles, arithmetic stability at *additive* error H, and counting the resulting near-products. All O-constants below are absolute, uniform over the stated range of H, and all inequalities asserted for sufficiently large k are uniform in H.

## 2. From cuts to degree sums

Write n=2k+1, d_v for outdegree and a_v=d_v-k. Thus sum a_v=0, |a_v|<=k. For any k-set X the total number of crossing arcs is k(k+1), and the difference of the two directional crossing counts is 2 sum_{v in X} a_v. Set

`D = 2 min_{|X|=k} |sum_X a_v|,    L = k-D.`

Then B(T)=k(k+1)/2-D/2 and, with f(n)=n^2/8-n/4+sqrt(n)/2,

`B(T)-f(n) = (L-sqrt(n))/2 + 1/8.` (1)

The same gap condition |sum a_v|>=D/2 holds for (k+1)-sets by complementation.

We prove the following stability assertion: for 1<=H<=k^(1/4), if L<=sqrt(n)+H, then for all sufficiently large k there are positive odd integers A,B such that

`|n-AB|=O(H+1),  |A-B|=O((H+1)^(1/2) n^(1/4)),  A+B=2sqrt(n)+O(H+1).` (2)

The hypothesis implies D>0. Choose a (k+1)-set X of deviation sum -D/2 (reverse all arcs if necessary), and write Y for its complement. If some vertices X' are removed and vertices Y' inserted, with |X'|-|Y'| either 0 or 1, the change in deviation sum is

`Delta = sum_{Y'} d_y - sum_{X'} d_x + k(|X'|-|Y'|).`

It must satisfy Delta<=0 or Delta>=D, since otherwise the resulting k- or (k+1)-set violates the gap. In particular removing a vertex x of negative deviation (one exists) gives k-d_x>=D. Hence D<=k, L>=0.

## 3. Three narrow degree bands

Put R=L+1=O(sqrt(k)). Partition vertices into U (d<=R), W (d>=2k-R), and V (all remaining vertices). Each extreme band has at most 2R+1 vertices: for U the sum of its outdegrees is at least binom(|U|,2), and analogously for W using indegrees. In particular X and Y each meet V. Removing one vertex x from X shows that every x in X has either d_x<=L or d_x>=k. Let x1 be an X-vertex of largest degree among those with d_x<=L; such a vertex exists by the preceding paragraph.

For each y in Y with d_y>d_x1, swapping x1 and y gives d_y>=d_x1+D. Consequently each y in Y intersect V has d_y>=d_x1+D>k-R, and each x in X intersect V has d_x>=k. If such a y had larger degree than such an x, swapping would give d_y>=k+D>2k-R, impossible. Thus all the middle Y degrees are at most all the middle X degrees.

Take x2 of maximum middle X degree and y2 of minimum middle Y degree. Remove x1,x2 and insert y2. The change is Delta=k+d_y2-d_x1-d_x2. If Delta<=0 then d_y2<=d_x1+d_x2-k<d_x1+k-R<d_x1+D, contradiction. Hence Delta>=D, which gives d_x2-d_y2<=L-d_x1<R. The middle degrees thus have range at most R. Since the total deviations sum to zero and the extreme bands have O(R) vertices, the mean middle deviation is O(R). This proves the uniform band bounds

`a_U=-k+O(R),   a_V=O(R),   a_W=k+O(R).` (3)

In particular, changing one selected vertex to another in the same band changes a cut sum by O(R)<D, and changing one low and one high selection in exchange for two middle selections also changes it by O(R)<D. Whenever these moves preserve cut size, they cannot change the sign of a cut sum, by the gap.

## 4. Parity and medians

The middle band has even size. Indeed, suppose it is odd. Pair vertices within each band, leaving one vertex unpaired in each odd band. If only V is odd, choose one vertex per pair, excluding the unpaired middle vertex. There are k pairs, so these are k-sets. Opposite choices have average deviation sum -a_M/2=O(R), where M is the unpaired middle vertex. Flipping one pair changes the sum by O(R)<D, so all these cuts have the same sign. All their sums must be >=D/2 or all <=-D/2, inconsistent with the average. If all three bands are odd, choose one vertex from each of the k-1 pairs and also the unpaired middle vertex, excluding the unpaired extreme vertices. Opposite choices now average (a_M-a_U-a_W)/2=O(R) by (3), the same contradiction.

Thus exactly one extreme band is odd. Reverse the tournament if needed so that U is odd. The band bounds and gap remain valid. Write |U|=2s+1, |W|=2h, |V|=2c with c=k-s-h. We have s,h=O(R), c=k-O(R).

Choose integer medians: alpha for low outdegrees, beta for middle deviations (the upper median), and 2k-gamma for high outdegrees (the upper median); if h=0 set gamma=0. Thus alpha,gamma>=0 and all three parameters are O(R). Let S be the sum of absolute deviations of all degrees from their band medians, and e their signed sum, so |e|<=S.

Exclude the low median vertex. Pair the lower and upper halves of each band. Choose one from each pair. The two opposite cut sums average (k-alpha)/2, which is positive. Since each flip changes the sum by O(R)<D, all choices are positive. Their minimum and maximum, obtained by selecting all lower and all upper halves, respectively, are

`(k-alpha-S)/2,    (k-alpha+S)/2.`

Here the difference equals S even if some medians are repeated, by the definition of medians. Thus

`alpha+S<=L.` (4)

The gap between the lower and upper middle medians must be zero: if it were at least one, S>=c, whereas S<=L=O(R) and c=k-O(R). Hence the highest middle vertex in the lower half and the lowest middle vertex in the upper half both have deviation beta.

Put J=alpha-gamma-2beta. If h>=1, consider two modifications of the all-upper-halves cut. First add the low median and remove the lowest selected middle vertex. Second (separately) remove the lowest selected high vertex and add the highest lower-half middle vertex. Their deviation sums are, respectively,

`(-k+alpha+S-2beta)/2,    (-k-alpha+S+2gamma+2beta)/2.`

Both are negative for large k, using (3),(4). Applying the gap yields

`gamma+S+|J|<=L.` (5)

## 5. Count-changing cuts control the error

All cuts with band counts (s+i,c-2i,h+i), where |i|<=min(s,h), are feasible for large k. Any choices with fixed counts are connected by same-band swaps; neighboring count profiles are connected by adding one low and one high vertex while removing two middle vertices, or the reverse. All these moves have size O(R)<D in deviation sum, by (3). The profile i=0 has a positive cut by the pairing argument. Hence all the cuts under consideration are positive.

Their median-approximated deviation sum is (k-alpha-e)/2+iJ (the i=0 approximation follows from the total degree sum). The absolute error for any cut is at most S. Choose i of magnitude min(s,h) opposite in sign to J. The positive gap gives

`2 min(s,h)|J| <= L-alpha+3S <= 4(L-alpha).` (6)

If h>s, use instead profiles (s+1+i,c-1-2i,h+i), |i|<=s. They are feasible and connected by the same moves. The first negative cut in the preceding section is in the i=0 profile. Hence all these cuts are negative. Their median-approximated sum is (-k+gamma+J-e)/2+iJ. Choosing i of magnitude s with the same sign as J and applying the negative gap gives

`2s|J| <= L-gamma-J+3S <= 4(L-gamma).` (7)

For the final inequality use |J|+S<=L-gamma. These bounds are valid also when the indicated minimum or s is zero.

## 6. Arithmetic stability

Let t=s-h and delta=beta-t, both integers. Summing deviations gives exactly

`(2s+1)(-k+alpha)+2(k-s-h)beta+2h(k-gamma)+e=0,`

so

`k(1-2delta)=alpha+2s(alpha-beta)-2h(gamma+beta)+e.` (8)

By (3),(4) and s,h=O(R), the right-hand side is O(R^2)=O(k), hence delta=O(1). The total degree of the low subtournament, and total indegree of the high subtournament, give

`(2s+1)(s-alpha)<=S,   2h(h-1/2-gamma)<=S.` (9)

### Case t>=0

By (9) and t<=s,

`-S/2<=t(alpha-t)<=alpha^2/4.`

For the lower bound, if t>alpha then t(t-alpha)<=s(s-alpha)<=S/2; otherwise it is automatic. Rewrite (8) as

`k(1-2delta)=alpha+2t(alpha-t-delta)+2hJ+e
              =2t(alpha-t)+O(sqrt(k)).` (10)

The second equality uses (6), because min(s,h)=h, and the bounds already established. From (4), the right side is between -O(sqrt(k)) and L^2/2+O(sqrt(k)) = k+O((H+1)sqrt(k)). Since H<=k^(1/4), these bounds force the odd integer 1-2delta to be 1 for sufficiently large k. Thus delta=0.

Now (10) gives k<=alpha^2/2+O(sqrt(k)); consequently alpha>=sqrt(2k)-O(1). Since alpha<=L<=sqrt(n)+H, we obtain alpha=sqrt(n)+O(H+1), L-alpha=O(H+1), and (4),(6) imply S, |e|, h|J|=O(H+1).

The exact identity (8) becomes

`n=(2t+1)(2(alpha-t)+1)+4hJ+2e.` (11)

Also
`2(t-alpha/2)^2=alpha^2/2+alpha+2hJ+e-k=O((H+1)sqrt(k)).`
Therefore the two factors in (11) are positive odd integers, since t=alpha/2+O((H+1)^(1/2)k^(1/4)), alpha is asymptotic to sqrt(n), and H<=k^(1/4). Their sum is 2alpha+2 and their difference is O((H+1)^(1/2) n^(1/4)). The error term in (11) is O(H+1). This proves (2) in this case, including h=0.

### Case t<0

Put u=-t=h-s>=1. By (9),

`-(h+S)/2<=u(gamma-u)<=gamma^2/4.`

If u>gamma, then u(u-gamma)<=h(h-gamma)<=(h+S)/2, as required. Rewrite (8) as

`k(1-2delta)=alpha-2u(gamma-u+delta)+2sJ+e
              =-2u(gamma-u)+O(sqrt(k)).` (12)

Here (7) bounds sJ. By (5), the right side is between -L^2/2-O(sqrt(k))=-k-O((H+1)sqrt(k)) and O(sqrt(k)). Thus 1-2delta=-1, i.e. delta=1. Equation (12) then implies gamma>=sqrt(2k)-O(1), so gamma=sqrt(n)+O(H+1) and L-gamma=O(H+1). Equations (5),(7) give S, |e|, |J|, s|J|=O(H+1).

Because beta=1-u, the definition of J gives alpha=gamma-2u+2+J. Substituting into (8) yields the exact identity

`k=2u(gamma-u)+4u-gamma-2-(2s+1)J-e,`

hence

`n=(2u-1)(2(gamma-u)+3)-2(2s+1)J-2e.` (13)

From (12) or the preceding exact identity,
`2(u-gamma/2)^2=gamma^2/2-k+O(sqrt(k))=O((H+1)sqrt(k)).`
As in the first case, both displayed factors are positive odd, their sum is 2gamma+2 and their difference is O((H+1)^(1/2)n^(1/4)); the error is O(H+1). This completes the proof of (2).

## 7. Counting near-products

Take an odd n in [N,2N] such that B(n)-f(n)<=H/2+1/8, and a tournament attaining B(n) (there are finitely many tournaments). By (1), L<=sqrt(n)+H, so (2) applies provided 1<=H<=((N-1)/2)^(1/4).

The first factor A is a positive integer O(sqrt(N)); for each A there are O((H+1)^(1/2)N^(1/4)) possible B, by the difference bound. For each pair there are O(H+1) integer n within the required product error. Consequently the number of such odd n is at most

`C (H+1)^(3/2) N^(3/4)`

with an absolute constant C. Set H=epsilon N^(1/6), choosing a sufficiently small fixed epsilon>0. For large N this is in the permitted range and the last bound is at most N/4, whereas [N,2N] contains at least (N-1)/2 odd integers. Thus a positive proportion of the odd orders in every sufficiently large interval satisfy B(n)-f(n)>H/2+1/8>=c n^(1/6) for an absolute c>0. This proves the theorem and Problem 6. For fixed H the same count is o(N), giving density-one divergence along odd orders in the sense that the fraction of odd orders with gap at most any fixed constant tends to zero.

## Evidence and scope

Source: K.-i. Kawarabayashi, I. Picasarri-Arrieta, X. Zu, [Maximum cuts of tournaments](https://arxiv.org/abs/2612.18070), arXiv:2612.18070v1 (December 2026), Problem 6. The source's lower bound for odd n is f(n)-3, its construction gives a gap O(n^(1/4)), and its degree-band/median arguments motivate Sections 3–4. The present theorem is an asymptotic lower-bound refinement for most odd orders, not an exact solution of the extremal function B(n) and not the stronger n^(1/4) expectation. An author-level exact-title/problem and author-keyword search on 2026-12-14 found the posing paper, not a prior resolution; independent literature clearance is required.

[Scalar Lean checks](../sims/TournamentStability80.lean) independently check the two product identities, exact median count rearrangements, square completion and the integer middle-median gap. Lean 4.36.0-rc2 accepted all seven lemmas; printed axioms are among propext, Classical.choice and Quot.sound, with no sorryAx. The combinatorial connectivity, degree arguments and uniform asymptotic counting are proved in prose, not formalized end-to-end.
