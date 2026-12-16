# Saturated P3 pair rigidity and independent-column capacity cuts

Agent 42, 2026-12-14, issue [#5205](https://github.com/FlareZ123/sniper/issues/5205). Author-level analytic result for arbitrary legal single-guess endpoint tables; no new original-problem count. The unrestricted W7 range remains 7..9.

## 1. Sharp waste inequality and no mixed saturation

Let {h,k} be any separated hub pair in an eight-colour isolated three-rim block with endpoint rules L_h(b),R_h(b) and middle M_h(a,c), similarly for k. Restrict to the six-colour set D avoiding h,k. For each centre b in D, let A_b be the distinct effective left guesses of the two worlds, i.e. their endpoint guesses intersect D minus {b}; B_b is the analogous right set. Write x_b=2-|A_b|, y_b=2-|B_b|, X=sum x_b, Y=sum y_b. Each waste unit counts either an ineffective guess or duplication of effective guesses.

**Theorem.** Every separated pair satisfies

    3(X+Y) + sum_b x_b y_b <= 18.
    X+Y <= 6.
    If X>0 and Y>0, then X+Y <= 5.

Moreover when X=0,Y=6, the two 6-by-6 Boolean miss matrices have a complete structural description below. The reflected version holds for X=6,Y=0.

**Proof.** Define P_{a,b}=1 iff a!=b and a not in A_b, Q_{b,c}=1 iff b!=c and c not in B_b. All six columns of P have weights 3+x_b, all six rows of Q have weights 3+y_b. At an outer observation (a,c), each b counted in the ordinary integer product (PQ)_{a,c} is a proper triple where both endpoint guesses miss in both worlds. The two middle guesses can hit at most two such b. Therefore PQ<=2J entrywise, with J the all-ones matrix. Summing all entries gives

    54 + 3(X+Y) + sum_b x_b y_b <= 72.

If X+Y=6, nonnegativity forces x_b y_b=0 for every b and PQ=2J. Suppose both X,Y positive, and by reflection X<=Y, so X<=3. Each column c of Q selects some columns of P summing to the constant vector 2. Their total weights must sum to 12. Each selected column has weight between 3 and 5, so the number selected is either 3 or 4. Every 4-column selection uses only clean columns (x_b=0). Let n be the number of Q columns selecting 3 columns of P. The total weight of Q is 24-n, also 18+Y=24-X, so n=X. A positive-waste P column b must correspond to a Q row of weight exactly 3, since x_b y_b=0. It can appear only in the n columns of weight 3, requiring n>=3. Hence X=n=3. There are exactly three Q columns of weight 4. Their selected labels are all clean, so the positive-waste support T={b:x_b>0} has size at most 2. On the other hand, X=3 with each x_b<=2 forces |T|>=2. Thus |T|=2, and each weight-4 column selects exactly D minus T. Zero diagonal of Q forces the index of each such column to belong to T. There cannot be three such columns with only two available indices. Contradiction.

### Mixed waste five

There is a further sharp restriction immediately below saturation: if X,Y>0 and X+Y=5, then up to reflection X=2,Y=3, with x_b=2 at a single centre b and x=0 elsewhere; moreover y_b=0 there. Thus the endpoint with two wasted units has both its guesses ineffective at one centre, rather than one ineffective/duplicated guess at each of two centres.

Proof: assume X<=Y, hence X=1 or 2. Write Delta=72-sum(PQ)=3-sum x_b y_b<=3. A Q column selecting four P columns must select only clean ones and has deficiency zero. A column selecting at most two has deficiency at least 12-(6+X)>=4, impossible. Each Q column therefore selects three or four. If n columns select three, the total Q weight is 24-n=18+Y=23-X, so n=1+X. Every three-column selection has deficiency at least 3-X, giving Delta>=n(3-X). For X=1 this is 4>3. Thus X=2, n=3, Delta=3, overlap zero, and every three-column selection contains all the positive x support. The three four-column selections must contain only clean columns. If there are two positive x labels, they must all select the same four clean labels, yet zero diagonal allows such selections at only two indices. Therefore there is just one positive label, with x_b=2 and y_b=0.

This case is attainable. With row/column labels 0,...,5, encode each column by its six-bit mask (bit i gives row i). Take

    P = (62,13,19,50,44,13)
    Q = (30,60,11,37,37,30).

Both have zero diagonal, P column weights (5,3,3,3,3,3), Q row weights (3,3,5,4,3,3), and every product entry is at most 2. The effective endpoint sets are their off-diagonal zeros; allocate distinct effective guesses to the two hubs and pad ineffective slots with the other hub's colour. The product criterion supplies a middle rule by assigning at most two distinct uncovered centres to the two worlds. The displayed example establishes sharpness for a single separated pair. A complete enumerator with the positive x label fixed at 0 found 130 admissible P matrices among 100,000 and 2,040 ordered pairs (P,Q); the numerical census is auxiliary, not needed for the theorem. The Lean file checks the mixed-five arithmetic, exact witness matrix, and the Boolean majority distribution used in the three-partner argument below.

## 2. Equality structure (one clean endpoint)

Suppose X=0 and Y=6. P has column weights 3, and every Q column must have weight 4 because PQ=2J. Thus for each c in D the zeros in column c of Q are exactly c and f(c) for a unique f(c)!=c. Write p_a for the row weight of P. The product equality says

    p_a - P_{a,c} - P_{a,f(c)} = 2.

Taking c=a gives p_a<=3 (zero diagonal); since all six P columns weigh 3, all p_a=3. Consequently

    P_{*,f(c)} = 1 - P_{*,c}.

The functional digraph of f has no odd directed cycles; each weak component is bipartite, with the P columns alternating between a three-element set and its complement. Within each component each parity class has size at most three: its columns are identical, and zero diagonal forces all its own row labels to lie among their three zeroes. The row weights of Q are 5-indegree_f(b), so every indegree is at most 2.

Conversely, a zero-diagonal Boolean P with all row and column weights 3, and a loopless f with indegree<=2 satisfying the complementary-column condition, defines Q by the above zero pattern. Then Q has row weights in [3,5], PQ=2J, and X=0,Y=6. This is the exact effective-endpoint equality characterization. Individual effective sets of size at most two can be assigned to the two worlds, using a partner colour for unused outputs, and every middle view has exactly two uncovered centres to be assigned one to each world. Illegal outputs in unused single-world views can be padded arbitrarily.

Equality is attainable. Partition D into two triples, set P_{a,b}=1 iff a and b are in different triples, and take f to be any matching involution pairing the two triples. Then P has row/column weights 3, Q excludes c and its matched partner, and PQ=2J. The right endpoint has exactly one effective guess per centre and the left has two. This constructs a saturated separated pair, not a simultaneous separator for multiple pairs.

## 3. Tight endpoint columns

Fix c in D. Let U_c={b in D minus {c}: c not in B_b}. Summing the product bound over a gives

    3|U_c| + sum_{b in U_c} x_b <= 12.

In particular |U_c|<=4, so at least one of the five eligible centres is right-covered. If exactly one is right-covered, say d, then |U_c|=4, every x_b=0 for b in U_c, and every entry of the product column equals 2. Thus all twelve middle guesses over the six legal outer observations are effective, distinct across the two hubs at each view, and avoid the right-covered centre d and the other hub's colour. Neither can duplicate any of the two left hits. These are sound constraints on arbitrary simultaneous separation graphs; reflect for left columns.

[P3Saturation42.lean](../sims/P3Saturation42.lean) checks six arithmetic conclusions, the Boolean singleton distribution and the literal near-saturated matrix in Lean 4.36.0-rc2 (only standard axioms; the latter two checks are axiom-free). The combinatorial matrix argument above is analytic. These restrictions are independent of any literal strategy and complement A85's earlier middle elimination.

## 4. Three-partner singleton obstruction and necessary cross targets

**Theorem (arbitrary separation graph).** Fix a root hub h, three distinct required partners k_1,k_2,k_3, and an outer colour a outside those four hubs. Suppose none of the three partners' left endpoint tables ever guesses a. Then the root left endpoint must guess a on at least two different legal centre observations b. The reflected statement holds for right endpoints.

**Proof.** Write K={k_1,k_2,k_3}. Zero preimages contradicts the preceding tight-column lower bound for each pair. Suppose there is just one preimage d. If d belongs to K, the pair with partner d has zero effective left-covered centres, again impossible. Thus d lies outside {h,a} union K. Every one of the three pairs has exactly one left-covered centre d at the fixed outer colour a and is tight. Let {u,v}=Q minus ({h,a,d} union K), two colours.

For every legal right outer observation c!=h, M_h(a,c) cannot equal any k in K: if c=k this is illegal, otherwise that tight pair forbids the partner colour. It also cannot equal d, by any tight pair whose partner is not c. Hence all seven middle outputs M_h(a,c) belong to {u,v}. For each k in K, the six observations c outside {h,k} are pair-legal outer views. Tightness implies exactly three effective middle hits at each of the four uncovered true centres, since both right endpoint guesses cover distinct legal outer colours. The root alone gives six middle hits, all to u or v, at most three to either; it therefore guesses each exactly three times when c=k is omitted.

Across all seven observations, one of u,v, say u, occurs four times and the other three. Removing c=k leaves a 3+3 split for every k in K; hence M_h(a,k)=u for all three k. Legality at c=v forces M_h(a,v)=u. These are all four u outputs. In particular M_h(a,c)=v for c=a,d,u.

Now fix the true centre v. For each tight pair {h,k}, its five legal right outer colours are {a,d,u} union (K minus {k}). The three root middle hits are exactly at a,d,u. Tightness forces the two distinct effective right endpoint guesses R_h(v),R_k(v) to be the remaining two colours K minus {k}; otherwise the twelve middle hits would not all be effective and nonredundant. But R_h(v) is independent of k, and the intersection of K minus {k} over the three partners is empty. Contradiction.

**Corollary for K3,5.** Let A be the three-hub shore, B the five-hub shore. Define C subset B to be the set of colours that occur as legal left endpoint outputs of at least one hub in A. Necessarily |C|>=2. Indeed, if |C|<=1, choose h in B containing C (any h if C is empty). Every a in B minus {h} is untargeted by all three partners, so the theorem forces at least two distinct preimages in h's left table for each of four distinct colours. Eight entries are required, but that table has only seven legal observations. Reflection gives the identical requirement on the right endpoint. Thus neither endpoint can be class-preserving on the smaller shore alone, regardless of what the larger shore or other endpoint does. This is strictly stronger than excluding only simultaneous class-preserving endpoint tables.

**Corollary for K4,4.** For any shore A, if the opposite shore never guesses a given a in A at the left endpoint, each root h in A minus {a} must guess a at least twice there (use any three opposite partners). In particular when the left endpoint is entirely class-preserving, every hub's seven entries have multiplicities 3,2,2 among its three same-shore output colours. The theorem does not exclude this entire K4,4 family.

The proof is analytic and uses only the exact tight-fibre count, not the SAT attempts. The small-shore cross-target restriction excludes a genuinely broad family of K3,5 strategies but does not decide the unrestricted graph.

## 5. Independent-column capacity certificate for fixed left tables

For the isolated complete bipartite separator, fix L but allow R and all middle rules arbitrary. For a fixed right outer colour c, relax the right endpoint to a binary selection r_{b,h} for every b,h distinct and avoiding c: r=1 means the endpoint guesses c at that view. In this column, these hits remove active incidences simultaneously at all eight left outer colours a. For each a choose a shore for every centre b not in {a,c}; as in the [exact middle elimination](p3-fourteen-independent-agent85.md), no hub can be selected twice among its active centres. The Boolean column formula has, for each same-hub pair of centres b,d that both survive the fixed left endpoint, the clause forbidding both shore selections unless r_{b,h} or r_{d,h} is true. This precisely characterizes column-local feasibility. It ignores consistency of right outputs between different columns, so its minimum number of selected hits m(c) is a lower bound. Every actual right endpoint table has exactly 56 legal entries; each contributes to exactly one column. Hence

    sum_{c=0}^7 m(c) <= 56

is necessary. More generally, assign arbitrary nonnegative prices to the 56 right endpoint views and minimize total selected price separately in each column. The sum of those minima cannot exceed the sum of all 56 prices; this is a family of separable capacity cuts.

For the literal A69 left table from [P3 K4,4 minus 04](p3-fifteen-agent69.md), the eight exact lower bounds are (8,7,7,7,8,7,7,7). Sum 58>56 proves impossibility even after relaxing all inter-column conflicts. This explains the previously proved left-fixed obstruction by a stronger resource relaxation, and gives small independent refutations.

[Generator](../sims/p3_column_agent42.py) imports the existing exact cardinality code in [p3_k44_repair42.py](../sims/p3_k44_repair42.py). For each c with proposed lower bound m, run the generator with cap m-1, CaDiCaL 2.1.2 --quiet --lrat --no-binary, then Lean 4.36.0-rc2 --run CheckLRAT54.lean. All eight refutations were accepted by the sound LRAT checker, with check_sound depending only on propext, Classical.choice, Quot.sound. They contain respectively 5789,4385,1539,4841,5904,4015,3033,1848 LRAT actions. Independent SAT models at the stated minima also exist in the column relaxation.

| c | cap | CNF SHA256 | LRAT SHA256 |
|---|---:|---|---|
|0|7|d8e0a3596133e7ed65a316105998d9a331a149bce49cca6b04e767d6fa7ca411|51da24eb0d02fe649b630e8931a87329a2f40ad5ad8ce16bf8d809fa5fd5b3ef|
|1|6|9629b7f8059f02180c74380dafede6cfb1fe6ee1efb475df1089f10f75ba7913|2a14dcbd26532fca866fda78422aed52a1a88622a2042f84349fe5ac9d46ab5d|
|2|6|83afad681e7cada88a5f5534c496682c92479958454c8afc8722c501c32b6104|fc86e2e091a456e04b6e0054063ae04e12545c6522fed517eca11f1842a0f586|
|3|6|e4fa7ac5049693ab00718484b665a3459e2544e2d3bb6a2c5ed5f2f6a32b2d6e|299069f804e3a9b3e62bb8ecb28ef17a60037d475f0681dedd043cbaec66fa78|
|4|7|204f9109a6ed28d0cc6015ece9e102576de66e4ef78868b97f55b2caa8480375|6683b4165c621522e62f738f9e13fc321846c4328a1ee1ab87c285388745a908|
|5|6|43477717a9f40fb26ec90ec831efb2583769eba56f794874464b97855c550de4|f664d87522479f94a28eeb931bb0580e022d714963aa98f51a20982209f6e385|
|6|6|0e02c97321c70441fab2e43f93b873f7f9c0ee457bc8d682ccd25e4aba7cf71e|cd443d4a18b0313048328c7df257cf3cca1e4e54c1228f7ab6dc5f3044d1409b|
|7|6|0f28b477aa51e888ea40b7a5d63128942904ff8374ba5106bf0f533dbc64f088|bb3081096591c1a103d4b50d20d33f64fcd3030e315c817df6156cda3e92ba12|

For the alternative two-deficient-view seed in [the repair note](p3-k44-repair-agent42.md), the unweighted relaxation instead has minima (7,7,5,6,6,7,7,5) summing to 50. That is not a completion certificate; it shows that this unweighted obstruction is not universal. Free-left column relaxations admit at most six right hits, so a separate unrestricted no-go argument is needed.

## Scope

The pair saturation theorem and tight-column cuts hold for arbitrary single-guess rules, with no symmetry or fixed-seed assumption. The independent-column certificate is restricted to the specified left table. Neither resolves K4,4, K3,5, P4 K4, or unrestricted W7. Independent nonauthor review and priority checking remain open.
