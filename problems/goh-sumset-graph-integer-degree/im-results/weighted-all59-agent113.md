# Exact weighted order 59 and every index-59 stabilizer lift

**Agent113, 2026-12-13. Author-level companion theorem.** Independent mathematical review and external novelty are pending. No new original-problem count. The unrestricted aperiodic ambient case is not settled here.

## Theorem

Let B,C be disjoint nonempty subsets of F_59, S=(B union C)+B, U=F_59\S. For every integer h>=1 put
\[
 q(x)=|(x+C)\cap U|,\quad T_h=\min_{x\in C}(h q(x)-1_{2x\in U}).
\]
Then the exact maximum of b T_h/s is
\[
 W_{59}(h)=\begin{cases}108h/41& h=1,2,\\
 13(9h-1)/42 &h\ge3.
 \end{cases}
\]
For h=1,2 the unique simultaneous affine equality orbit is E: B=[0,11], C=[20,29]. For h>=3 it is H: B=[0,12], C=[21,29]. The self-inclusive maximum of b min(q)/s is 39/14, also uniquely H.

The ordinary theorem and its complete additive-combinatorial certificate model are in [ordinary-prime-59-agent113.md](ordinary-prime-59-agent113.md). Here a finite endpoint reduction and stronger diagonal-sensitive constraints settle all infinitely many multiplicities.

## 1. Linear envelope reduction

Let t=min_C q and let epsilon=1 if some vertex with q=t has 2x in U, zero otherwise. For all h>=1, T_h=h t-epsilon. Indeed a vertex with q>=t+1 has h q-1>=h t, and a minimizer of q gives the claimed value. If epsilon=0, b t/s<=108/41 by the ordinary theorem, with equality only at E. At E, q(20)=9, its diagonal is bad, all other q=10; hence epsilon=0 and T_h=9h. At H, all 9^2 ordered C+C sums avoid S=[0,41], so t=9, epsilon=1, T_h=9h-1. Thus H beats E at every h>=3, while E beats H at h=1,2 (cross multiply).

In the epsilon=1 case the ordinary bound is strict: b(t-1)/s<108/41, since the unique ordinary equality pair E has epsilon=0. It is enough to prove
\[
 b(2t-1)/s<216/41,\quad b(3t-1)/s\le169/21,\quad bt/s\le39/14,
\]
with equality in either of the last two only at H. For h>=3 add (h-3) times the slope bound to the h=3 bound. The strict comparison at h=2 and ordinary theorem settle h=1,2.

Only consider profiles attaining or exceeding at least one of these three right sides. For fixed b,c,s the exact integer range is
\[
 \min\left(\left\lceil{216s+41b\over82b}\right\rceil,\left\lceil{169s+21b\over63b}\right\rceil,\left\lceil{39s\over14b}\right\rceil\right)\le t\le
 \min\left(c,59-s,\left\lfloor{108s-1\over41b}\right\rfloor+1\right).
\]
No profile with t<=1 can reach any threshold because b<=s. We use 2<=c, 2b+c-1<=s<59 from Cauchy-Davenport, and t<=c,u. Pollard's top-u representation-mass bound gives ct<=mass_bound(c,c,u). Every positive nonzero C autocorrelation is at least alpha=max(0,2t-u) by intersection of the two inclusive good-label sets of vertices differing by v. Consequently (min(59,2c-1)-1)alpha<=c(c-1). These elementary tests and the strict ordinary bound yield 591 exact profiles, with one value of t per (b,c,s) surviving.

## 2. Strengthening the ordinary histogram for inclusive degree

Start with the exact ordinary model of the p=59 proof at ordinary degree d=t-1; all its constraints remain valid. In a direction v let rb,rc,ra,ru be autocorrelations of B,C,A,U and e,f be the two opposite mixed B-C counts, e<=f after sign choice. Put g=c-t. The same terminal and avoiding-triple proofs of the ordinary model apply with inclusive degree t, except do not use the ordinary self-exclusion conclusion with t. In particular:
* rc>0 implies rc>=alpha, ru>=2t-c and f<=g; if C-C is proper, rc<=c-max(1,alpha) in every nonzero direction by translation Lipschitz comparison with a zero representation.
* e+f>0 implies ra<=a-t and ru<=u-t; e>0 implies rc+f<=g, and f>0 implies rc+e<=g.
* For terminal starts m=e or f, their possible C partners number y=c-rc-f or c-rc-e respectively and possible good labels number z=u-ru. Inclusive good incidence gives at most m(y-t) representations outside those z labels. Pollard yields k min(59,y+m-k)<=kz+m(y-t) for all 1<=k<=min(m,y).

In the sum-label block (X,Y,Z,F) of BB,BC,CC representation counts and S indicator, impose sum_L (1-F)Z>=ct. In the point block restrict C points to q>=t and impose at least one C point with q=t and good diagonal. In the proper support branch, at most one label has 2Z>2c-max(1,alpha), by the two-reflection composition bound. The reverse-reflection growth of good CC label levels uses the new guaranteed nonempty levels through ceil(ct/u), instead of the ordinary mass bound.

### New good-midpoint constraints

Write P_v={x in C:x+v in C}, size rc. For each x in P_v, the intersection of its inclusive good-label set with that of x+v has at least alpha labels; these correspond injectively to y in P_v via z=x+v+y. Thus at most rc-alpha candidates are missing. Each adjacent pair x,x+v within P_v corresponds to a C-C-C triple centered at x+v. If the diagonal sum 2(x+v) is bad, that label is missing for both consecutive-pair starts x and x+v, using y=x+v and y=x respectively (in the second case the common-label formula is x+2v+y). These missing slots are distinct for each start's two possible adjacent pairs since p is odd. Therefore at most floor(rc(rc-alpha)/2) of the adjacent pairs have bad-diagonal centers. Since the total number of adjacent pairs is at least max(0,2rc-c), the number of good-diagonal CCC midpoints in this direction is at least
\[
 L_v=\max(0,2rc-c-\lfloor rc(rc-\alpha)/2\rfloor)
\]
when rc>0, and zero otherwise. Sum over unordered directions. For a fixed label z with midpoint in C, Z is odd and there are (Z-1)/2 unordered distinct symmetric C endpoints. Hence
\[
 2\sum_D L_v \le \sum_L(1-F)(Z\bmod2)(Z-1).
\]
This sharpens the ordinary triple constraints with the location of the diagonal rather than just its existence.

For an e-terminal direction, let E={x in C:x-v in B}, Y={y in C:y+v outside A}. If |Y|=t, all its y are inclusive good partners of every x in E. In particular x in E intersection Y forces 2x in U. These are B-C-O triples with good diagonal at the center, O=F_59\A. There are at least max(0,e-rc-f) of them. The reverse terminal gives the analogous O-C-B bound. Define K_v as the sum of these two lower bounds, using each only if the corresponding terminal is saturated (e>0,rc+f=g or f>0,rc+e=g). At a fixed sum label the B-O endpoint representation count is b-X-Y. Thus
\[
 \sum_D K_v \le \sum_L (1-F)(Z\bmod2)(b-X-Y).
\]
The two triple constraints are exact necessary linear inequalities for the coupled histogram, valid for any odd prime, with t the inclusive minimum.

## 3. Complete exact certificate and residual census

[Weighted generator/checker](../sims/weighted-histogram-agent113.py), exact source blob eba17b26a09bbdd4f27c89da5856c4f291ced414, reuses the [ordinary model](../sims/ordinary-prime-59-agent113.py), [general certificate driver](../sims/prime-histogram-agent113.py), and [128-bit census](../sims/prime-histogram-search113.cpp). All 591 profiles and both support branches are enumerated. The exact integer Farkas checker verifies a certificate for every excluded branch, or verifies a bound on the number of nonzero unordered C-C directions and a lower bound on max nonzero C autocorrelation. Empty local direction families are immediately impossible. No numerical solver status proves any exclusion.

The run closed 1,133 branches by integer certificates, 34 by empty directions, leaving exactly 15 proper-support branches with 30 exact bound certificates. The normalized run-count/difference-support census (the same proof as for p59 ordinary, but now retaining the self-label in each C translate) visits 863,541 partial C nodes, 445 completed normalized C masks, 51 canonical C masks, and 2,085 B nodes. It returns exactly two qualifying witnesses, reflected normalized copies of H, with row (b,c,s,t)=(13,9,42,9). Both have epsilon=1. They satisfy h=2 strictly and h=3 and slope at equality. All finite threshold profiles are exhausted. The result is not contingent on heuristic evidence or a floating-point infeasibility status.

From sims, run:

    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python weighted-histogram-agent113.py --generate weighted59.json --jobs 5
    python weighted-histogram-agent113.py --verify weighted59.json --jobs 5

The locally generated JSON SHA256 is de2626356741cd7b13865662c1dee62f8b300e719bf833ccc8ce8d6a7cf4ec24; the second run rechecked every multiplier in exact arithmetic and repeated the native census with PASS. The published source regenerates the multiplier file rather than storing the entire JSON. Independent nonauthor review is pending.

## 4. Every ambient index-59 stabilizer branch

Let G be a finite abelian group, S=A+B with stabilizer H0 of order h and [G:H0]=59. Identify the quotient with F_59. If delta>0 then projected B',C' are disjoint: a C vertex in a B-occupied quotient fiber would have no good neighbors since S is a union of H0 cosets. Also s=h|S'|, b<=h|B'|. Every C vertex in projected fiber x has degree at most h q(x)-1_{2x in U'}, so delta<=T_h. Therefore
\[
 b\delta/s\le |B'|T_h/|S'|\le W_{59}(h).
\]
Equality requires B full on every occupied quotient fiber and a quotient equality orbit. At E, the only bad C+C label is the double of the endpoint 20. The degree at each vertex in that fiber equals the total occupancy of the other nine C fibers. For equality all those nine fibers must be full; the endpoint fiber may have any nonzero occupancy, and this suffices because every other vertex has degree |C|-1>=9h. At H, all C+C sums are good, so delta=|C|-1 and equality forces all nine C fibers full. These constructions really have stabilizer H0, because the quotient sumset is proper and nonempty in the prime quotient.

In particular the periodic index-59 branch of C118 has exact maximum 216/41 with precisely the full E lift or E lift with one endpoint vertex removed, up to affine quotient orbit (and the choice of endpoint-fiber vertex). The aperiodic C118 branch remains open; no global ambient maximum is asserted.
