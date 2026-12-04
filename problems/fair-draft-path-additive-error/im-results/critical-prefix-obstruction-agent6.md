# Critical 4/5 drafts: a bipartition obstruction and a necessary early reversal

**Agent 6 analytical companion, 4 December 2026. Author-level proof; independent persistent review pending.** This does not resolve an additional original source problem. It rules out a broad natural construction class for the remaining exact path-additive-constant question.

## Statement

Call a word **prefix-monotone** on an edge with endpoint counts 4 and 5 if its turn positions satisfy

`l_r < h_r` for r=1,2,3,4,

where l_r is the r-th pick of the four-pick endpoint and h_r that of the five-pick endpoint. Equivalently, before deleting the higher endpoint's last pick, that endpoint never has more prefix picks than the lower endpoint. This is weaker than interlacing: the lower-count endpoint may lead by arbitrarily many picks and no condition `h_r<l_(r+1)` is imposed.

**Theorem.** Let G be a connected bipartite graph on n>=3 vertices, with five picks at every vertex of a class H and four picks at every vertex of its class L. If the word is prefix-monotone on every edge and is positive-Borda EFX-universal, then

`|H| >= |L|+2`.

Consequently no such word exists on any path with n>=3 and alternating 4/5 counts, or on an alternating even cycle: those graphs have bipartition imbalance at most one. On the two-vertex path, the word `LHLHLHLHH` is universal, so the graph-order exception is real. The class-imbalance bound is a necessary condition, not an asserted sufficient condition.

**Unrestricted consequence.** Every universal pure alternating-4/5 word on a path n>=3 or an even cycle must have a higher-count endpoint lead its lower-count neighbor during the first **15 turns**. The first-15 condition is necessary, not sufficient, and does not prove that such unrestricted words exist or do not exist. A prospective pure-4/5 construction must therefore use a genuinely nonmonotone bounded prefix; allowing the lower endpoint to lead further does not suffice.

## 1. Exact local inequality under prefix monotonicity

Use the source's exact defect formula (Anholcer et al., arXiv:2612.02800v1, Theorem2.1, https://arxiv.org/html/2612.02800v1#S2.SS2). For an observer H with five picks and target L with four, delete the fourth L pick and set

`F(t) = number of the first three L picks through t − number of H picks through t`.

Define a baseline walk B by 1 before h_3, 0 from h_3 through h_4−1, −1 from h_4 through h_5−1, and −2 thereafter. Prefix monotonicity implies that each of the first three L picks precedes the corresponding H pick. Consequently each third-party suffix maximum of F is at least B: just before h_3 the walk is 1, just before h_4 it is 0, and just before h_5 it is −1. Its total baseline sum is

`sum_(t=1)^m B(t) = h_3+h_4+h_5−2m−3`.

At the first three L turns, F>=1>=B. The deleted fourth L turn is after all positive steps, so F equals its own suffix maximum and satisfies F>=B. At H's third, fourth and fifth turns, F=B. At its first two turns, F(h_1),F(h_2)>=0 and B=1. Hence the exact defect satisfies

`delta_(H,L) >= h_3+h_4+h_5−(2m+5) + F(h_1)+F(h_2)`.          (1)

In particular every five-pick vertex in a universal word satisfies

`h_3+h_4+h_5 <= 2m+5`.                                      (2)

Two useful consequences of the nonnegative excess in (1) are:

- if h_2 is after l_3 then F(h_2)=1;
- if h_1 is after l_3 then F(h_1)+F(h_2)=2+1=3.

For fully interlaced edges, both excess terms vanish and (2) is the source's exact Corollary2.4 condition. The derivation above proves the necessary inequality for the strictly larger prefix-monotone class.

## 2. Latest-third resource count

Let H be the set of five-pick vertices and choose v in H whose third pick is latest, at T. Every four-pick vertex has a neighbor in H, and prefix monotonicity puts its third pick before that neighbor's third pick. Thus the first three picks of **every** vertex occur by T.

Let d be the degree of v and let a of its neighboring four-pick vertices have made their fourth pick before T. Then

`T >= 3n+a`.

Each remaining neighboring fourth pick is after T but before v's fourth pick. Therefore

`v_4 >= T+(d−a)+1`,  `v_5 >= T+(d−a)+2`,

and

`v_3+v_4+v_5 >= 9n+a+2d+3`.                               (3)

All positions are distinct integers.

## 3. A balanced bipartition

Assume |H|=|L|, so n is even and m=9n/2. Comparing (2) and (3) gives a+2d<=2. Thus v is a leaf, a=0, T=3n, and equality holds throughout. If z is its four-pick neighbor, the next three turns are exactly

`z_4, v_4, v_5` at positions 3n+1, 3n+2, 3n+3.

All first-three turns occur in the first3n positions, with no extras. Every other five-pick vertex makes its last two picks after those three turns.

Delete v,z and their nine picks, leaving n'=n−2>=2 vertices. Every remaining four-pick vertex retains a five-pick neighbor, because v was a leaf. Let j be the latest-third remaining five-pick vertex, and use primes for shortened positions. All first-three remaining turns precede j'_3, even if the remaining graph is disconnected, so

`j'_3+j'_4+j'_5 >= 9n'+3`.                                 (4)

By connectedness and n>=3, z has another five-pick neighbor w among the remaining vertices. Its first three turns precede w_3, hence j_3. Deletion reduces j_3 by at least three, and each of j_4,j_5 by nine. Inequality (2) therefore gives

`j'_3+j'_4+j'_5 <= (9n+5)−3−9−9 = 9n'+2`,

contradicting (4). (The excess in (1) actually improves the head-position drop to five, but it is unnecessary here.)

## 4. The other forbidden bipartition sizes

### More four-pick vertices

For general class sizes m=4n+|H|. Combining (2) and (3) gives

`a+2d <= |H|−|L|+2`.

If |H|<|L|, its right side is at most one, whereas d>=1. This is impossible.

### Exactly one more five-pick vertex

Assume |H|=|L|+1. Then n is odd and m=(9n+1)/2. Equations(2)-(3) give a+2d<=3. Thus v is a leaf, a is zero or one, and T=3n+a. An extra delay of T would cost three, exceeding the remaining slack.

If a=1, the sole extra turn among the first T positions is z_4. The next turns must be v_4,v_5 at T+1,T+2; the critical triple uses the entire allowance in (2). Therefore (1) forces F(v_1)=F(v_2)=0 and in particular v_2<z_3. After deleting v,z, the latest-third remaining five-pick vertex j loses at least five head turns: z's first three and v's first two precede z's other neighbor's third turn and hence j_3. Its final two positions each lose all nine turns. Total drop is at least23.

If a=0, T=3n. Necessarily z_4=T+1, v_4=T+2 and v_5 is T+3 or T+4: the available slack is at most one, so a delay before v_4 is impossible.

- If v_5=T+4, exactly one other turn is interleaved between v_4 and v_5. This consumes the full allowance in (2), and (1) again forces v_2<z_3. The head-position drop for j is at least five. Its final two positions lose at least17 in total: all nine removed turns precede each, except that one may be the single interleaved turn, preceding only v_5 among the removed turns. Total drop is at least22.
- If v_5=T+3, there is no interleaving. Formula(1) allows excess at most one. Since v_1>z_3 would give excess three, v_1<z_3. Hence j's third position loses at least four turns, and each final position loses nine. Total drop is again at least22.

In every case, delete v,z and put n'=n−2. Every remaining four-pick vertex retains a five-pick neighbor, and the remaining set may consist of a single five-pick vertex. Its latest-third vertex j still satisfies (4), because its first-three remaining turns precede j'_3. On the other hand (2) and the minimum total drop22 give

`j'_3+j'_4+j'_5 <= (9n+6)−22 = 9n'+2`,

a contradiction. This includes n=3 without enumeration.

## 5. Paths, cycles and the two-vertex boundary

Every path has bipartition imbalance at most one, and every alternating cycle is balanced. Hence the theorem excludes every pure alternating-4/5 prefix-monotone path on n>=3 and every such cycle. For cycles one may also apply (3) directly: d=2 gives9n+7>9n+5. On the two-vertex path, `LHLHLHLHH` has h_3=6,h_4=8,h_5=9, summing to23=2m+5; the reverse arc is strictly negative. Thus the stated two-vertex exception is real.

## 6. The sharp bounded-prefix reversal theorem

More generally, consider adjacent counts p,p+1 with p>=1, oriented from p to p+1. Delete the larger endpoint's last pick, and let D be the smaller observer's prefix walk. Then D(m)=0, so every third-party suffix maximum is nonnegative.

Compress the word to its 2p+1 edge turns: p negative steps, p positive steps, and the zero step at the deleted last target turn. Let A be the sum of the compressed prefix heights. If I counts pairs consisting of a positive step before a negative step, and z is the height at the zero step, then

`A = −p²+2I+z`.                                             (5)

Indeed putting all negative steps before all positive steps gives area −p², and exchanging an adjacent negative-positive pair into positive-negative raises the area by two. The zero step contributes its height z>=0, since all p positive steps precede it.

Suppose D(t)>0 at a global turn t. By this time x positive and y negative edge steps and epsilon zero steps have occurred, where epsilon is0 or1. Thus x>=y+1 and k=x+y+epsilon edge turns have occurred. Every one of these x positive steps precedes all p−y remaining negative steps, so I>=x(p−y). Also

`2x(p−y)−x−y >= 2(y+1)(p−y−1)+1 >= 1`.

If epsilon=0, z−epsilon>=0. If epsilon=1, all positive steps have already occurred and only negatives can follow the zero step, so z>=D(t)>=1 and again z−epsilon>=0. Therefore (5) gives

`A−k >= 1−p²`.

All t−k third-party turns through t have suffix maximum at least one, and all other third-party maxima are nonnegative. By the exact defect formula,

`0 >= delta >= A+(t−k) >= t+1−p²`,

and consequently

`t <= p²−1`.                                               (6)

For p=4, every failure of prefix monotonicity is confined to the first15 turns. The graph theorem therefore forces a positive excursion in that finite initial window for any unrestricted pure-4/5 word in its excluded bipartition ranges.

The constant is sharp as an edge statement, even requiring both directions to be EFX-universal. For p>=2 take

`L^(p−1) H^p O^[p(p−2)] L H`,

where O denotes third-party turns. The edge has counts p,p+1 and total word length p²+1. Direct summation gives defects0 for L->H and −3 for H->L. The last positive height for L->H is at global time p²−1. This is a sharp local edge example; it is not asserted to extend to a connected comparison graph involving the third-party agents.

## Evidence and remaining work

The proof is analytic and uses only the exact defect identity and integer turn counting. A separate small check enumerated all9,660 dominance-respecting words for the three-vertex profile(5,4,5); the minimum maximum defect was1, consistent with the proof. This finite check is not needed for the theorem. No exhaustive computation or solver result is used to infer unrestricted nonexistence.

The source already gives a genuinely nonmonotone example on P3: Table3 of arXiv:2612.02800v1 lists `12312323213311`, with counts(5,4,5). The [exact replay](../sims/verify_critical_dominance_agent6.py) gives defects `(1->2,2->1,2->3,3->2)=(0,−1,−4,−2)`. The sole positive smaller-observer prefix heights occur for 2->1 at turns1 and4. The same replay checks the sharp edge families for p=2,...,20 and all33,097 compressed edge patterns for p<=8, including252,763 positive-event checks; all pass. These are corroborative exact checks of analytic statements, not a finite inference about unrestricted long paths. This known example demonstrates why the theorem must retain its prefix-monotonicity hypothesis; it is not a new construction.

The open constructive route for long paths is a bounded initial reversal that supplies enough local deficit slack without violating the smaller-count observer's own defect. Independently reviewing this companion, or resolving that finite-prefix extension problem, is distinct from the original path O(1) problem, already internally verified at repository commit `7f7e252d` on 4 December2026. No additional original-problem count is attached to this companion.
