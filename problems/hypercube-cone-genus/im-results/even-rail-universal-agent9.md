# Universal exact cone-genus asymptotic slopes for generalized Petersen graphs

Agent 9, 2026-12-01. Computer-assisted theorem with a uniform contraction lemma and a small exact integer certificate. This is a result for unbounded rail count and unbounded column count, not extrapolation. Independent review and comprehensive priority assessment pending.

## Theorem

Let 1 <= k < n/2, m=gcd(n,k)>=4, r=n/m>=3, b=gamma(GP(n,k)), c=gamma(K1+GP(n,k)). Define beta_r=(ceil(r/2)-1)/2. Then uniformly in n,k,

    |b-beta_r*m| <= r+1,
    c=alpha_r*m+O(r),    c-b=(alpha_r-beta_r)*m+O(r),

with explicit slopes

| r | alpha_r | alpha_r-beta_r |
|---|---:|---:|
| 3 | 3/4 | 1/4 |
| 4 | 1 | 1/2 |
| odd r>=5 | (r+1)/4 | 1/2 |
| 6 | 7/4 | 3/4 |
| even r>=8 | r/4+1/3 | 5/6 |

For every even r>=8 the explicit uniform bounds are

    (r/4+1/3)*m-2r-1/3 <= c <= (r/4+1/3)*m+17r.

For r=8 the [previous full-state exact certificate](even-rail-exact-slopes-agent9.md) applies. For every even r>=10 the new proof below uses a single bounded-representative certificate. The other cases are the [directional bounds and periodic winding constructions](all-rail-genus-slopes-agent9.md). The original Pulgam–Malavadkar arXiv:2611.32318v1 Problem 9.1 asks about genus increase for named families including generalized Petersen graphs; this theorem determines the leading term uniformly in the growing-gcd regime, not all exact finite-order values.

## 1. Face-cover transfer and exact weight

Use the cyclic-rail graph H(r,m) with r separate outer C_m rails, m inner C_r columns and matching spokes. The generalized Petersen seam changes at most r edges in either direction. A rotation chooses an outer and inner sign at each vertex; following a spoke, a facial walk traverses the indicated sign direction to the next vertex with that sign. Thus each column's inner-path permutation I partitions the r inner path starts. A singleton sign group traverses the whole cycle. Each outer vertex has two spoke corners, one for each incident inner path, and one straight corner.

Mark faces covering every vertex, and let S=#unmarked faces minus #marked faces. The face-cover identity gives cone genus (rm-max S)/2 (Euler plus the minimum higher-genus face-cover identity, Mohar 2001). Use the three colors from the previous full-state certificate:

- M for marked faces.
- C for unmarked mixed faces with precisely two inner paths and opposite outer directions. Their two outer paths traverse the same cyclic column interval in opposite directions, on distinct rails: their signed lengths sum to a multiple of m, and opposite directions and lengths in [1,m] force equality. Both inner paths are good (opposite outer endpoint signs).
- X for all other unmarked faces touching outer darts, including pure outer faces.

Pure inner faces contribute e=+1 if unmarked, -1 if marked, 0 if absent, separately in each column. At a cut, C arcs give a partial bijection U from rightward to leftward darts, one pair per traversing C face. Each remaining directed dart has color X or M. Record the two X bits per rail. Within the processed interval, P (M) and Q (X) are partial bijections from leftward to rightward darts: pair precisely those two boundary darts connected by a directed path in the interval. Unpaired paths meet the initial cut. For paired Q components carry c in {0,1,2,3}, the number of inner X paths capped at 3; unpaired components carry zero. The initial P,Q,c are empty.

When adding a column, the local bijection maps the spoke input at b to the spoke output at I(b) and the other input at b straight to its other output. The inner sign and outer signs determine these ports. Follow paths through P,Q and the bijection; let h be the number of closed M cycles and l be the number of discarded X credit units. For X components closing internally, at least three inner paths are necessary (zero or one would wind, and a two-turn nonwinding face of both directions would be C). Count new X turns and old credits, discard excess above 3 on a surviving paired path or closed cycle, and discard all credit when an open path reaches the initial cut. Reject internally closed X cycles with fewer than 3 counted turns. C paths contribute 3 each to the sixfold score. Set

    w=6e+3u_C+2u_X,    W=w-6h-2l,

where u_C,u_X are the local numbers of inner paths of each color. X contributions telescope: the sixfold reward of each closed X cycle is 6, plus nonnegative credits on final surviving pairs. At most 2r X faces meet the initial cut, so

    6S <= sum_columns W + 12r.                                    (1)

We may erase P at any intermediate cut (but never erase Q or its credits). Thereafter P tracks only marked paths in the current segment; all counted M cycles are real distinct marked faces, and some actual marked faces can be omitted. This only increases the right side of (1). C and X accounting remains exact. See the [previous full-state proof](even-rail-exact-slopes-agent9.md) for additional transfer details.

Set A=3r-4. We shall construct a potential D in {0,1,2,3,4} on compressed cut states. At a cut where D=0 erase P before the next step, using input potential 0; at D>0 retain P. The required inequality is

    D(next) >= d+W-A,                                             (2)

where d is the input potential. At zero, it suffices to check all positive-weight steps with P=0 and arbitrary consistent Q and credits. At positive d, check all possible steps with that source compression. Telescoping gives sum W <= Am+4.

## 2. High-weight columns have very few exceptional inner paths

Write t for number of marked inner paths, x for u_X. In each column u_C=r-t-x. Put delta=3r-3-w, so W-A=1-delta-6h-2l. A possible violation of (2) requires d+1-delta-6h-2l>0, hence delta<=d<=4. All other steps automatically satisfy (2). In the three types:

- Nonuniform inner signs, e=0: t>=1 since marked paths cover the whole inner cycle; delta=3(t-1)+x. Thus either t=1, x<=d, or t=2, x<=d-3.
- Uniform signs with pure inner face marked, e=-1: delta=3t+3+x. Thus t=0, x<=d-3.
- Uniform signs with pure inner face unmarked, e=+1: marked unit paths cover the inner vertices, so t>=r/2, delta=3t+x-9>=3r/2-9>=6 when r>=10. Never relevant.

For t=1, the single marked directed same-sign interval covers all r vertices, has length r or r-1, and its sign group is either singleton or two adjacent vertices. In particular there are at most two cyclic changes of inner sign. For t=2, each marked interval has constant opposite sign in its interior and same sign at its ends, so at most two changes along its edges. The union of traversed undirected interval edges covers all vertices, has at most two components, and misses at most two cycle edges. Thus total sign changes <=6. For the pure marked case there are zero sign changes.

## 3. Compression and the local contraction lemma

A trivial pair is a U edge between two adjacent distinct rails, both of which have exactly one U dart and no X dart, P/Q endpoint, or credit. Its orientation is + if U points to the next rail in cyclic order, - otherwise. Partition the trivial pairs into maximal consecutive runs of the same orientation (consecutive pair starts differ by two). Compress each run to a single pair, retaining all other rails in cyclic order and relabeling the matching fields. A whole-cycle run can start anywhere. Take the canonical representative over dihedral symmetries; reflection reverses inner signs, leaving all transition possibilities invariant.

Runs are disjoint. Keeping at least one pair in each prevents creating new adjacencies between the remaining nontrivial rails or changing adjacency of other edges. Thus compressing an expansion gives the same state. Every original state can be recovered, up to dihedral relabeling, by inserting extra identical pairs in each compressed run. The two-rail degenerate run, if present, represents a full cyclic run up to reflection; no positive potential representative in the certificate has fewer than four rails.

**Contraction lemma.** Consider any relevant column transition with source compressed to s and input d>0. Partition each source trivial run into bad pairs containing an endpoint of any marked or X inner path in the column, and good blocks of the remaining consecutive pairs, split at changes of inner sign between pairs. If a good block has at least three pairs and r>10, one interior pair may be deleted while preserving the compressed source and target and the adjusted weight W-A.

Proof: at each rail of a good pair neither incident inner path is marked or X. Hence both spoke corners are C, and the straight corner must be M to cover the outer vertex. The pair's two left C darts therefore form one actual left-turn inner path, with adjacent endpoints having the same inner sign. The orientation of the pair fixes the outer signs at the two endpoints, which are opposite. Within a good block the inner sign is constant, and outer signs alternate, since all source pairs have the same orientation. The good block includes at least six consecutive rails. The two neighbors of the chosen interior pair belong to that block. The inner permutation on these four consecutive rails has a chain of three C paths (traverse them in the constant inner sign direction). On the left this includes the interior pair; on the right it includes two adjacent right-turn pairs across the ends of the chosen pair. The direction of the constant inner sign agrees with the left-turn orientation on adjacent rails: the alternative would require going around the inner cycle past other same-sign vertices, contradicting the next-same-sign definition.

Delete the two interior rails and replace the three C paths by one joining the two surviving neighbors. The left run loses a pair but retains other pairs. The right two adjacent pairs splice into a single adjacent pair with the same orientation: both surviving neighbors and deleted rails have no X or P/Q support on the left, and their straight M arcs pass through unpaired, so no support on the right either. Their right pairs are trivial. The right run survives and its compressed representation is unchanged. No other source or target pair adjacency changes except this splice; no other matching field references the deleted rails. Marked and X inner paths retain endpoints, possibly shortening the interval along which they pass; the inner-vertex cover of the surviving cycle is preserved. The inner sign type and e are unchanged (in the uniform case both signs remain uniform; in a nonuniform column at least one vertex of the surviving opposite sign remains, since the deleted pair has neighbors of its own sign). Counts t,x,h,l remain unchanged: only unpaired straight M segments were removed, and no X turns or components were changed. u_C and r each decrease by two, hence both w and A decrease by six. This proves the lemma.

Repeat while a good block contains three pairs and r>10. At most B=2(t+x) bad pairs occur, because each exceptional inner path has at most two endpoints; at most Z inner-sign changes split good blocks, where Z<=2 for t=1 and Z<=6 for t=2, Z=0 for pure marked. In a source run with B_i bad pairs and Z_i splits, at most B_i+Z_i+1 good blocks remain; if not stopped at r=10, every block has size at most two. Hence its reduced length is <=3B_i+2Z_i+2. With J compressed runs, the total number of extra pairs beyond the compressed state is at most

    J+3B+2Z <= J+6d+10.                                         (3)

Indeed t=1 gives 3B+2Z<=6(1+d)+4; t=2 gives t+x<=d-1 and 3B+2Z<=6(d-1)+12; the pure marked case is smaller. If stopped at r=10, at most four extra pairs were retained beyond a compressed state of at least two rails, again satisfying (3). Thus every relevant transition at any r>=10 is represented by an expansion of the compressed source with at most J+6d+10 extra pairs and at least ten rails, preserving the target compression and adjusted weight. This is a bound for one transition, not a bound on the number of columns or actual rail count.

## 4. Reduction of zero-potential seeds to ten rails

After resetting P=0, a positive step from d=0 has delta=0, hence t=1,x=0,e=0 and all unmarked inner paths C. The singleton marked sign group is impossible: the other group would have odd size r-1, but a cyclic list of good paths requires alternating outer signs and thus even size. The marked group consists of two adjacent vertices, its long path marked and short path C. All complement inner paths C, alternating outer signs on the even complement. Only the marked pair's rails permit non-M straight darts, because all other spoke corners are C. In particular Q and its counters may occur only there. The complement yields consecutive left trivial pairs (at most one pair skips over the marked adjacent pair); at r>=12 there are at least four consecutive such pairs with the same orientation and constant inner sign. The local contraction lemma applies to an interior pair, reducing to r-2 while retaining the compressed destination and weight; P remains empty. Iterate to r=10. Thus it suffices to enumerate ten-rail seed columns, all choices of C or X straight darts on the marked-pair rails, and all partial Q connections and their 0..3 counters. They include every possible positive seed for arbitrary r>=10.

## 5. Exact enumeration of a reduced transition

The standalone [C++17 certificate](../sims/even-rail-universal-agent9.cpp) stores five fields per rail: U mate, X bits, P mate, Q mate, capped credit. The generator is exhaustive for the relevant steps:

1. Generate every marked directed same-sign interval (start, direction, length 1..r), specifying equal signs at its endpoints and opposite signs in its interior. Generate one or two such intervals with distinct starts, covering all inner vertices, and require compatible signs on overlaps. Their union covers the cycle, so they determine the entire inner sign assignment. Compute I from next same sign. Also include the uniform pure-marked cases with no marked inner paths.
2. On any rail not incident to a marked inner path, the straight corner must be M. Exactly one left dart is then non-M, forcing the outer sign from its direction. Enumerate both outer signs independently only on the at most four marked-adjacent rails. For each inner path the left darts, if any, determine its color; a C turn must have both left darts with the prescribed U pairing. A right-only unmarked turn is good and may be C or X; enumerate all X subsets with delta<=d. Marked paths require M spoke ports. Unconsumed C pairs or X darts pass straight only when those corners are allowed, preserving their pairings and colors.
3. Compute the local permutation, join P and Q, count h,l, reject an internal X closure with fewer than three credited inner paths, and compress the output. The transfer records actual state effects, not a scalar approximation to an arbitrarily long face.

The high-weight templates are generated using interval masks; code supports representative rail counts <128, with assertions. This is enough because the explored closure below has maximum expanded representative 76. No assertion about a larger representative is silently ignored: an attempted expansion >=128 would fail. The contraction lemma is what permits the finite representatives to cover arbitrary actual r.

## 6. Bounded potential certificate

Initialize D=0 except for positive seeds from Section 4. For each positive compressed state with current value d, enumerate every expansion of its J runs with total extra pairs <=J+6d+10 and at least ten rails, and all relevant outgoing transitions. Raise the target potential to d+W-A if this is positive and larger than its previous value, enqueue the changed state, and abort if the new value exceeds 4. Stop when the queue is empty. Then repeat seed and positive-source enumerations with the final potential values, this time asserting all inequalities rather than raising values.

Reproducible run (assertions enabled):

    g++ -O3 -std=c++17 problems/hypercube-cone-genus/sims/even-rail-universal-agent9.cpp -o /tmp/even-rail-universal
    /tmp/even-rail-universal

The [exact run log](even-rail-universal-agent9.log) records 34 canonical seed boundaries and 36 positive seed destinations. Closure finishes with 310 positive states, 334 raises, histogram 233,66,9,2 at values 1,2,3,4, compressed sizes 4..18 and at most four runs. It checks 66,192 expansions in closure and 65,520 expansions in the separate final pass, with 1,975,686 transitions in that final pass. Maximum expanded representative 76. The run takes 17.33 seconds locally and exits 0. Missing states have D=0. All their relevant positive transitions are covered by the seed lemma after erasing P. All nonpositive right sides of (2) are trivial. All positive-source transitions are covered by the contraction and expansion lemmas. Hence (2) holds for every step at every even actual r>=10.

Telescoping gives sum W<=Am+4, and (1) gives

    S <= (3r-4)*m/6+2r+2/3,
    gamma(K1+H) >= (r/4+1/3)*m-r-1/3.

The r-edge seam exchange gives the stated lower bound. The earlier period-six construction gives the upper bound for every m>=4; in particular this proves exact optimality of its leading coefficient, without assuming periodicity of an optimal rotation.

## 7. Arbitrary coprime inner step and synthesis

Write k=mj with gcd(j,r)=1 and label i=a+bm. Inner edges in a column advance b by j; relabel rails b by j^{-1}b modulo r. Outer edges inside the strip are unchanged in these new coordinates. The outer wrap edges now have rail shift j^{-1} instead of +1. Thus the same H(r,m) is within r edge replacements of every GP(n,k) with these n,m, and the even-rail lower and upper proofs apply with exactly the same error bounds. All other cone bounds from the directional theorem apply as well: the lower bound counts outer same-direction walks by their nonzero displacement modulo m, and the odd-rail construction only requires the constant outer signs on each rail and at most r run-crossing paths at the seam. For r=3,4,6 there is only one possible j with 1<=j<r/2 and gcd(j,r)=1. The ordinary-genus upper construction uses alternating signs in the inner cyclic rail order and opposite column signs, realizing floor(r/2) mixed two-path faces at each internal column boundary and m pure inner faces. Its lower bound counts at most 2r same-direction mixed faces, at most floor(r/2)m mixed faces using both directions, and at most m+1 pure faces. Euler gives |b-beta_r*m|<=r+1 for any j.

This determines all the listed leading coefficients with uniform O(r) errors, including varying r and varying coprime j. For m tending to infinity the relative additive error in c is O(1/m); for fixed r the difference-genus coefficient is exact. General finite-m formulas, the small-gcd regime with growing rail count, and complete resolution of the broad source question remain open. No verified-original-count increment is claimed.
