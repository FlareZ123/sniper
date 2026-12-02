# Residual six with singleton cores: sharp local obstructions and factorized linear-block theorem

Agent32, 2 December 2026. **Partial theorem for the original weighted Frankl question (MO 514705), with a sharp counterexample only to its arbitrary-coefficient extension.** Independent review and scoped priority pending.

## 1. Statements

Use the complement-family notation of [the small-residual theorem](small-residual-and-coefficient-barrier-agent32.md). Let G be intersection-closed on U, contain the empty set and every singleton, and let d=6. For a six-set T write H=G_T and

    h_k(T) = |H| - 2 deg_H(k),
    Hsum(T) = sum_{k in T} h_k(T).

For arbitrary nonnegative w_T, put D_k=sum_{T containing k} w_T h_k(T). For the original question with positive x, after cancellation of prod x_i, w_T=y_T=prod_{i in T} y_i, where y_i=1/x_i. Zero x follows by continuity.

The results proved here are:

1. Exactly 381 labelled singleton-core six-point sections have Hsum<0. There are only five types (three full-star variants, one missing-top star, one two-point star). The minimum is -6, and every negative section has a distinguished core C of size one or two such that the sum of h_k over T minus C is at least 20.
2. If a negative section T0 is fixed and |T intersect T0|>=4, then sum_{k in T minus C} h_k(T)>=0, where C is T0's distinguished core. Consequently the arbitrary-coefficient inequality holds for all singleton-core families on at most eight points, and more generally whenever a negative section intersects every positive-weight residual domain in at least four points.
3. At d=6 the arbitrary-coefficient assertion fails even with all cores singleton and all coefficients strictly positive: a 31-point cyclic difference-set construction gives D_k=-6 for every point before a positive perturbation.
4. The original multiplicative-weight assertion at d=6 holds for **all linear small-set container families**: assume every member of G of sizes 2 through 6 is contained in some block of size at most 6 from a collection whose distinct blocks meet in at most one point. No restriction is imposed on the intersection-closed subfamily within each block. This includes the counterexample in item 3, so that its positive arbitrary-coefficient perturbation cannot be factorized.

Items 1-2 use an exact finite certificate described below. Item 4 is analytic given item 1; the certificate is a short exhaustive check on six labels, not enumeration of the global family.

## 2. Classification of negative local means

On six labels, let b,a,s,f respectively count the present sets of sizes 2,4,5,6. The empty set and six singletons contribute 30, the triples contribute zero, so

    Hsum = 2(15+b-a-2s-3f).

Complement the local family. Its present singleton sets form S, |S|=s; its present pairs form an edge set E of size a. Union closure forces E to contain the clique on S. For each four-set Q of labels, its complement pair is forced in the original family by the large sets exactly when every vertex v of Q is either in S or incident to an edge of E[Q]. Indeed Q is a union of singleton and pair generators iff this coverage condition holds. Denote the number of such Q by b0. Every possible local family has b>=b0.

The standalone checker [six_singleton_agent32.py](../sims/six_singleton_agent32.py) fixes S={0,...,s-1} by relabelling and loops over all edge masks containing its clique and f=0,1. It checks all 173,122 high-layer profiles. The complete list with 15+b0-a-2s-3f<0 is:

    s   E                          b0  f  half-deficit
    4   clique on S                 1   1      -1
    4   clique on S plus one point   5   1      -1
    5   clique on S                 5   1      -3

The middle row has two choices for the extra point, hence four profiles in the fixed-label computation. The enumeration is exhaustive because every actual section has one such high-layer profile; relabelling S to the initial s labels does not alter b0. Coverage computes the exact forced pairs from the high layers without any assumptions on the triples. A nonnegative lower bound cannot yield a negative actual mean.

The negative cases are now completely determined:

* **S_j (j=0,1,2).** All sets containing a fixed point p, the empty set and the five other singleton sets, together with exactly j additional pairs among the five other points. The s=5 row forces the full p-star by intersections of the five present 5-sets (and full set). It permits only j<=2 extra pairs; any extra triple avoiding p would force its three pairs by intersecting with the p-star. Here Hsum=-6+2j.
* **M.** The same full p-star with precisely one of its 5-sets removed, the empty set and the other singleton sets; no extra pairs. This is the s=4 row with clique on five points. The ten 4-sets containing p force every smaller p-containing set. An extra leaf triple would force a leaf pair, so none occurs. Hsum=-2.
* **P.** All sets containing a fixed pair C, the empty set and all six singleton sets. This is the s=4 row with clique on four points; the four 5-sets and full set force all 16 supersets of C. No other pair is allowed by negativity; an extra triple not containing C forces a pair different from C by intersecting with a suitable superset of C. Hsum=-2.

All these families are intersection-closed. Their counts are 6,60,270,30,15 respectively, hence 381. The distinguished core is {p} in S_j and M, and C in P. For S_j, the noncore sum is 20+j (each extra leaf pair increases the five leaf deficits by a net one); for M it is 23, for P it is 20. The core coordinates are precisely the negative individual deficits in each type, while all other deficits are positive. Thus Hsum>=-6 always, with sharp equality.

## 3. Four-point overlap lemma

Fix a negative section T0 and its distinguished core C. Let T be another six-set with K=T intersect T0 of size t>=4. Since T0 itself is in G in every negative type, for every A in G_T, its projection A intersect K belongs to R=G_{T0} intersect 2^K. Conversely R and the empty set and all singleton sets of T are mandatory members of G_T. These conditions follow from intersection closure, regardless of other domains.

Write W=T minus C and q=|W|. The sum to bound is phi=sum_{A in G_T}(q-2|A intersect W|). Let M0=R union {empty,singletons of T}, and L0={A subset T: A intersect K in R}. Ignoring closure within T gives the exact relaxed lower bound

    l = sum_{A in M0}(q-2|A intersect W|)
        + sum_{A in L0 minus M0} min(0,q-2|A intersect W|).

For t=6 the assertion is item 1. For t=4,5, the checker computes this expression for every one of the 381 labelled negative types, putting K on the initial t labels by symmetry. Its minima, indexed by |C intersect K|, are:

    type     t=4, c=0/1/2        t=5, c=0/1/2
    S0          30 / 4 / -          30 / 13 / -
    S1          30 / 0 / -          32 / 13 / -
    S2          30 / -4 / -         34 / 13 / -
    M           30 / 4 / -          30 / 13 / -
    P           30 / 22 / 12        - / 25 / 18

There are exactly 12 negative relaxed cases (all l=-4). Each is S2 with p in K and both extra leaf pairs in K. In that case the full star in R requires the three p-plus-pair sets on the three shared leaves, and the other seven p-plus-pair sets on W are optional with positive contribution +1. All ten p-plus-triple sets on W are allowed with contribution -1 (one is mandatory). If r of these triples are omitted, an optional p-plus-pair can be absent only when at least two of its three p-plus-triple supersets are omitted, by intersection closure. Each omitted triple accounts for three pair incidences. At least max(0,7-floor(3r/2)) optional pairs are therefore present. Relative to the relaxed minimum, the improvement is at least

    r + max(0,7-floor(3r/2)) >= 4,

since r>=4 suffices directly and r=0,1,2,3 gives 7,7,6,6. This repairs all exceptional cases and proves phi>=0.

If every positive-weight domain overlaps T0 in four points, sum the local inequalities with w_T. Either there is no negative domain and the full mean is nonnegative, or the noncore sum of D_k is nonnegative. There is at least one noncore point because |C|<=2 and n>=6. This yields a witness. In particular any two six-sets on at most eight points overlap in at least four.

## 4. Sharp arbitrary-coefficient obstruction on 31 points

Take U=Z/31Z and B={0,1,3,8,12,18}. Its 30 ordered nonzero differences are precisely the 30 nonzero residues, each once. Its 31 translates L_i=i+B consequently have pairwise intersection exactly one. Use i as the distinguished point of L_i; each point belongs to six lines, exactly one as distinguished point.

Let G consist of the empty set, full U, all singleton sets, and for each i all subsets of L_i containing i. There are 994 members: 1+1+31+31*(2^5-1). The family is intersection-closed, since sets from different lines intersect in at most one point. Its cores are all singleton.

Set w_{L_i}=1 and w_T=0 on other six-sets. The local family at L_i is S0, with 38 members, h_i=-26 and h_k=4 for each other k in L_i. Hence every global D_k=-26+5*4=-6. Replacing each zero coefficient with epsilon=1/[128 binom(30,5)] changes each D_k in absolute value by at most 1/2 (there are at most binom(30,5) domains containing k and |h_k|<=64). All coefficients can thus be strictly positive.

This is not a counterexample to MO 514705: the zero pattern is already impossible under multiplicative weights, and the positive perturbation is ruled out by the theorem in Section 5. The earlier theorem covers d<=5 for arbitrary coefficients under singleton cores, so d=6 is sharp within this subclass.

## 5. Multiplicative weights on arbitrary linear containers of size at most six

Let B be the collection of distinct containers from item 4. Every local member of size at least 2 lies in a unique block (intersections are at most one). Thus the local section is the disjoint accounting of its empty/singleton baseline and the extras in individual block intersections.

We first record elementary four- and five-point bounds. For an intersection-closed family J on q points containing empty (not necessarily every singleton), write phi_q(J)=sum_{A in J}(q-2|A|). Then phi_4>=-4 and phi_5>=-11. If all singletons are present, phi_q>=0 for q<=5 by the earlier small-section lemma. For completeness, on four points phi_4=4+2a1-2a3-4a4, where a_j counts j-sets. If a4=0 or a3<=2 the bound is immediate; three triples force a singleton and four triples force all four singletons. On five points phi_5=5+3a1+a2-a3-3a4-5a5. Counting triple-pair incidences gives a3-a2<=3 (each absent pair can occur in at most one triple, each present pair in at most three). If a4<=2 this proves the bound. If a4=3 and a1=0, the three 4-sets share a pair C, force its three containing triples and the pair itself; any other triple would intersect one of those triples in a singleton, impossible. Hence a3-a2<=2. If a4=3 and a1>=1 the original bound suffices. If a4=4, their common singleton p and the four p-pairs and six p-triples are forced. With a1>=2 the original bound suffices; with a1=1 any other triple avoiding p forces another singleton by intersection with a p-triple, so a3-a2<=2. Finally a4=5 forces every proper subset; omitting the full set only increases phi_5 from zero. These cases prove the stated bounds.

**Nonfull domains.** Say T is nonfull if it is not itself a six-block. Any block intersection has size at most five. At most one block can meet T in four or more points. Each block meeting T in three points uses three distinct unordered pairs of T, so there are at most five such blocks, or at most three when a four-block intersection occurs. A five-block intersection leaves all other intersections of size at most two.

For the full local mean, the baseline is 30. Only 4-,5-,6-sets contribute negatively; a five-block intersection has at worst five 4-sets and one 5-set (cost 14), while a four-block intersection has at worst one 4-set (cost 2). Thus Hsum(T)>=16 for every nonfull domain, and >=28 if no intersection has size five.

We also need the local mean after excluding C of size at most two contained in a single distinguished block A. Put W=T minus C, q=|W|, and phi=sum_{A' in G_T}(q-2|A' intersect W|). If q=6 we are done. Otherwise the empty/singleton baseline is 5q, at least 20.

* If a block intersection has size five, all other blocks have nonnegative extras (at most two points). For q=5 and no excluded point in that intersection, its five-point singleton-core section has nonnegative phi_5, hence extras >=-20 after subtracting its own baseline. If it contains the one excluded point, it has four counted points, and the sum of all possible negative extras is at worst -14 (two choices of the excluded point, four counted triples of cost 1 and one counted 4-set of cost 3). For q=4, a five-point intersection must contain at least one excluded point. If it contains exactly one, split its family on that point: the avoiding subfamily has all four singletons and the containing subfamily, projected, has empty. The phi_4 bounds give total >=-4; subtract its baseline 16, so extras >=-20. If it contains both excluded points, there are only three counted points; at worst four choices of excluded points times the counted triple of cost 2, so extras >=-8.
* If all block intersections have size at most four, a four-point intersection has negative extras at worst -12 for q=4 (all four counted triples of cost 2 and one counted 4-set of cost 4; with any excluded point this is smaller), or -7 for q=5. Other three-point intersections contribute at worst -2 or -1 respectively, and there are at most three of them if a four-point intersection occurs, otherwise at most five. In all cases the baseline 5q covers the total possible negative extras.

This proves phi>=0 on every nonfull domain for any such C. In fact the counting only needs |C|<=2 here.

**Full domains.** For a six-block B distinct from A, at most one point of C is in B. If none, Section 2 gives local phi>=-6. If one, split on that excluded point. The avoiding subfamily on five points contains all singletons and empty; the containing subfamily projected on five points contains empty. Both are intersection-closed, so the phi_5 bounds above give phi>=-11. When A is negative and C is its distinguished core from Section 2, its own phi>=20.

**Mixing inequality.** Now take positive y and w_T=y_T. For every six-block B define W_B=y_B. For two distinct six-blocks B,C with disjoint supports there are 400 mixed six-sets choosing three points from each. Pair each with its complement in B union C; the paired weights have product W_B W_C, so their total is >=400 sqrt(W_B W_C). If B,C meet in the point p, choose p and two from B minus p and three from C minus p, or the reverse. There are 200 such mixed domains; pair by taking p and the complement of the five other chosen points in (B union C) minus p. Again paired weights have product W_B W_C. Their total is >=200 sqrt(W_B W_C).

Every such mixed T meets at least two blocks in at least three points each. It cannot itself be a full block or meet any block in five points, since distinct blocks meet in at most one. Hence its local full mean is >=28. The blocks meeting any fixed T in at least three points use disjoint sets of pairs, so there are at most five and hence at most ten block pairs. Summing the mixing estimates gives

    sum_{mixed T} y_T >= 20 sum_{B<C} sqrt(W_B W_C),

and thus the weighted full mean obeys

    sum_k D_k >= -6 sum_{negative six-block B} W_B
                 + 560 sum_{B<C} sqrt(W_B W_C).

All other domains have nonnegative full mean. If there are no six-blocks, the theorem is immediate. Otherwise choose a maximum-weight six-block A, weight W, and put Z=sum_{B!=A} W_B. The pair sum is >=Z, since each sqrt(W W_B)>=W_B. If A is nonnegative, the displayed bound is at least 554 Z>=0. If A is negative and W<=Z, it is at least -12 Z+560 Z>=0.

In the last case A is negative and W>Z. Choose its distinguished core C. Nonfull domains give nonnegative noncore sum, the dominant block gives at least 20W, and other full blocks give at least -11Z. Consequently

    sum_{k notin C} D_k >= 20 W - 11 Z > 0.

A witness exists in every case. This proves the original multiplicative d=6 inequality for the stated linear-container subclass, not merely for the particular cyclic example. For x with zero entries, take positive approximations in the original polynomial differences; continuity of max_k D_k in those original differences proves the assertion.

## 6. Reproduction and limits

Run python3 sims/six_singleton_agent32.py from the problem directory. Local exact PASS: 173,122 high-layer profiles, 381 negative local sections, 762 overlap relaxations (12 repaired by the analytic argument), the 994-member cyclic construction and all 31 deficits, 5,005 domains in a mixed three-block test with 80 positive integer weight vectors (40 full-mean and 40 dominant-core branches). No floating-point decisions or external optimization enter the proof. The only exhaustive proof premises are the small exact high-layer and overlap checks, with explicit covering arguments and code.

The general multiplicative d=6 question for singleton-core families with overlapping nonlinear small-set containers remains open. Item 3 disproves only the arbitrary-coefficient extension. The proof explains precisely why factorization prevents this entire class of obstructions. Original solution count unchanged; independent review and external priority are pending.
