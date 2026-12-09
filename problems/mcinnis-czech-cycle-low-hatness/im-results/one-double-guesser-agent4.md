# Classification of low-hatness Czech cycles with one double-guesser

Agent 4, 2026-12-09. Candidate complete solution of I. M. J. McInnis, *Slavic Techniques for Hat Guessing Algorithms*, arXiv:2507.21487v1 (2023 thesis, posted 29 July 2025), Question 7.1.8(1)–(2), printed p.84. [Source](https://arxiv.org/abs/2507.21487v1), [PDF](https://arxiv.org/pdf/2507.21487v1). This is the ordinary (unrestricted assignments), nonuniform hat game, not proper hat guessing. No previous theorem from the thesis is needed. Independent mathematical and priority reviews are pending; no verified-original count is claimed.

## Theorem and precise answer

Consider an undirected cycle of length n >= 4, in cyclic order A,B,C,...,Y,Z, with hatness h(v) in {3,4}. A makes two distinct guesses, every other player one, seeing just the two neighbors. All hat assignments are allowed. Write the path after deleting A as

    B, W_1, W_2, ..., W_m, Z,   m=n-3 >= 1,

so C=W_1 and Y=W_m; if m>=2, D=W_2 and X=W_(m-1).

1. If h(B)=h(Z)=4 and h(A)=3, the game is always winnable.
2. If h(A)=h(B)=h(Z)=4, it is winnable **if and only if** m>=4 and W_1,W_2,W_(m-1),W_m all have hatness 3. Equivalently n>=7 and immediately inward from each of the two four-color neighbors of A are two three-color vertices, with the two pairs disjoint. All intervening vertices can have either 3 or 4 colors.
3. If h(A)=h(Z)=h(C)=4 and h(B)=3, the game is always unwinnable.

Items 1–2 answer Question 7.1.8(1), including its dependence on h(A), length, and the other hatnesses. Item 3 answers Question 7.1.8(2). Reflection gives the corresponding reversed orientation. This is a self-contained, all-length proof; no SAT result or finite computational assumption is needed.

## 1. Two elementary path tools

A color is a label at its vertex; labels at different vertices need not have an intrinsic identification. A strategy may be restricted to smaller nonempty palettes by keeping its rules on the retained views and replacing guesses outside the retained palette by arbitrary retained colors (padding distinct guesses when needed). This cannot turn a previously correct retained assignment into a failure.

For a path of single-guess vertices, call a prefix with assigned consecutive colors admissible through its penultimate vertex if every vertex already having both its neighbors assigned guesses incorrectly. Boundary guesses involving a fixed outside color may also be imposed.

**Branch propagation.** Suppose a fixed admissible prefix has two possible colors y_1,y_2 for its next vertex, both preserving all already imposed failures. For each color z at the vertex after that, at least one of y_1,y_2 is not guessed at the middle vertex: its guess depends on the fixed previous color and z. Consequently, if the next palette has at least three colors, one choice of y has at least two admissible continuations z. This propagates a two-choice branch in either direction along any string of single-guess vertices with palettes of size at least 3. It remains valid if any such palette is restricted to a chosen three-element subset.

Fix A's color a. Let u_a(c) be B's single guess when seeing a and c at C; let v_a(y) be Z's single guess seeing y at Y and a. For endpoint colors b,z define their allowed adjacent colors

    S_a(b) = {c : u_a(c) != b},
    T_a(z) = {y : v_a(y) != z}.

Let F_a be the set of (b,z) for which the rest of the cycle B,W_1,...,W_m,Z admits a coloring making every one of these players wrong, with A fixed to a. A necessary and sufficient condition for the other players' fixed rules to extend to a winning double-guess rule at A is that each (b,z) belongs to at most two of the F_a. Indeed, A must guess all a for which such a failure exists, and can pad its list to two. In particular,

    sum_a |F_a| <= 2 h(B) h(Z).                         (1)

Call an endpoint color good if its allowed adjacent set has size >=2, strong if that size is >=3.

**Path counting lemma.** For m>=2, if b is strong and z good, or vice versa, then (b,z) belongs to F_a. Also for every good b the row F_a(b,.) contains at least h(Z)-2 colors; symmetrically for good z.

Proof: Start from the right with two allowed colors at Y. Propagate backward to C, restricting C to three of the allowed colors for the strong b. There are two possible C colors with the same fixed right prefix; C's guess with fixed b blocks at most one. B is wrong by the restriction, giving a full failure. The reversed argument is identical. For the row estimate, propagate two choices from a good b until there are two possible Y colors with the same preceding prefix. For each z distinct from the two values guessed by Z on these Y colors, at least one of the two Y colors avoids Y's guess and makes Z wrong as well. This gives at least h(Z)-2 values. When m=1 and C=Y has three colors, the same strong/good assertion follows directly from intersection size >=2, and the row estimate is unchanged for any shared interior palette size.

## 2. Winning construction when A has three colors

It suffices to give a strategy when every other vertex has four colors; restrict palettes afterward. Label all those four-color palettes by ordered bit pairs (l,r), using labels 0,1,2,3 and arranging that r at B and l at Z distinguish labels 2 and 3. On every edge of the path B,...,Z, say the left endpoint wins the edge-bit test when its r equals the right endpoint's l, and the right endpoint wins otherwise. Exactly one endpoint wins each edge. Every interior vertex guesses the bit pair making it win both incident tests, namely

    (1-r_left, l_right).

A chooses the unique color it does NOT guess as follows: 0 if either b or z is 0; otherwise 1 if either is 1; otherwise 2. If A's true color is 0 or 1, B and Z both guess that label. In the case A is wrong, one of them is correct. If A's true color is 2, B guesses the unique label in {2,3} whose r equals C's l; Z guesses the unique label in {2,3} whose l differs from Y's r. When A is wrong, b,z are both in {2,3}. If B and Z are also wrong, the edge-bit wins on the two boundary edges point into the interior path.

Orient each path edge toward the endpoint winning its test. A finite oriented path has a sink, and neither boundary endpoint is a sink in this situation. An interior sink wins both tests and therefore guesses correctly. This covers all assignments and proves item 1.

We will use the same path construction below in a simpler form: a path whose endpoint palettes are binary and whose interior palettes are at most four, with single guesses, is winnable. With four-color interiors use two bits, one at each edge, and with binary endpoints use their only incident bit. Orienting each edge toward the winner again produces a sink, including possibly a binary endpoint. Smaller palettes are handled by restriction.

## 3. Sharp counting in the case h(A)=h(B)=h(Z)=4

First restrict every interior palette to exactly three colors. Fix a. The multiplicities of u_a, a map from 3 to 4, have precisely three types (zero multiplicities included):

| Type | Multiplicities | Allowed-set sizes | Number good | Number strong |
|---|---|---|---:|---:|
| I | 3,0,0,0 | 0,3,3,3 | 3 | 3 |
| II | 2,1,0,0 | 1,2,3,3 | 3 | 2 |
| III | 1,1,1,0 | 2,2,2,3 | 4 | 1 |

The same applies to v_a. If the good/strong counts are G,S and G',S', the path counting lemma supplies the union of the strong-by-good and good-by-strong rectangles, of size SG'+GS'-SS'. The only case where this does not immediately give >=9 or the desired equality is III/III, where the one strong row contains all four columns and each of the other three good rows contains at least two, giving >=10. For II/II the union has exactly 8 cells. Thus

    |F_a| >= 8,
    equality requires both maps type II, and F_a is the
    3-by-3 good-by-good rectangle minus its unique mid-by-mid cell.     (2)

Here mid means allowed size 2, low means size 1 (the repeated guessed label), and high means size 3. The lemma covers m=1 as noted above, so (2) holds for every length.

Equation (1) now forces equality in (2) for every a, and every cell (b,z) occurs in exactly two F_a. This conclusion also holds for arbitrary interior hatnesses 3 or 4: any restriction to three colors produces failure sets contained in the original ones, so the four original sizes, each at least 8, must equal 8 and every restricted set equals the corresponding original set.

In particular C and Y must have hatness 3. Otherwise for fixed a the unique zero row (low color b) of F_a would have to remain the low color in u_a restricted to every three-subset of its four-element domain. This means exactly two occurrences of that same b in each of the four triples. Each original entry belongs to three triples; hence 3 times the total number of occurrences would be 8, impossible. The argument for Y uses columns. It also covers C=Y.

### 3.1 Synchronization of the four failure profiles

For a fixed endpoint color b, its four row sizes sum to 8, with each size in {0,2,3}. The only possible multisets are {2,2,2,2} or {0,2,3,3}. There are four zero rows across the four F_a, so every b has exactly one zero row and exactly one mid row. Likewise every z has exactly one zero column and one mid column.

Relabel B and Z colors separately by the A color in whose profile they are low; write the labels as 0,1,2,3. Then F_a omits row a, column a, and one additional cell (the mid-by-mid cell). Every off-diagonal (b,z) is already omitted in exactly the two profiles b and z; an additional omission is impossible. Thus every mid-by-mid cell is diagonal. As every mid row occurs once, there is a derangement pi of the four labels such that both middle labels in profile a equal pi(a). Necessarily

    F_a = {(b,z): b != a, z != a, (b,z) != (pi(a),pi(a))}.    (3)

For each a let c_a be the unique allowed C color when b=a, and y_a the unique allowed Y color when z=a. The endpoint rules are forced:

    u_a(c) = pi(a) if c=c_a, and a otherwise;
    v_a(y) = pi(a) if y=y_a, and a otherwise.                (4)

Thus a low endpoint allows its special color only, a mid endpoint allows the complement of that special color, and a high endpoint allows every color. Write k=pi^{-1}(i) whenever considering the mid-by-mid diagonal cell (i,i) of profile k.

### 3.2 Low prefixes cannot branch; middle diagonal prefixes cannot have three continuations

A prefix starting with B=i, C=c_i on A's color i (the low row) cannot have two continuations into any subsequent interior vertex. Otherwise propagate the branch to Y and choose a Z color different from the two guesses of Z as in the row estimate, producing a cell in the zero row of F_i. The reverse statement holds for a prefix starting at Z=i,Y=y_i. This includes the first interior step whenever m>=2.

At the mid-by-mid diagonal cell of profile k=pi^{-1}(i), the allowed C and Y sets each have size two, and there is no full failure. No admissible left prefix from B=i with C in its allowed two-set can have three continuations at any subsequent interior vertex. If it did, propagate a branch from Z=i backward, restricting the meeting vertex to those three continuations (if that vertex is Y, its full palette is those three and its allowed set already has two). The two reverse continuations permit one meeting color avoiding the meeting vertex's guess, a contradiction. This argument uses C,Y distinct when m>=2 and applies in reverse as well.

Suppose m>=2, and put H=h(W_2) (3 or 4). The low-start condition means that C guesses c_i for at least H-1 values of W_2 when B=i. The mid diagonal allows C colors other than c_k; for every such color, the no-three-continuations condition means C guesses it at least H-2 times in that same row. If c_i=c_k, the two allowed colors would need at least 2(H-2)>1 guesses among at most one remaining entry. Thus c_i!=c_k. With c_i allowed, the other allowed color needs H-2 guesses, so H-1+H-2<=H, implying H=3.

Reflecting the path gives h(W_(m-1))=3 and y_i!=y_k. Moreover the first/last interior guessing tables have forced forms. Define

    e_i = the third color of C, different from c_i and c_k,
    f_i = the third color of Y, different from y_i and y_k.

There are colors d_i of W_2 and s_i of W_(m-1) such that

    C's guess on (B=i,W_2=d) is e_i if d=d_i, and c_i otherwise;
    Y's guess on (W_(m-1)=s,Z=i) is f_i if s=s_i, and y_i otherwise.    (5)

This follows because c_i must occur at least twice and e_i at least once in a three-entry row; the reverse rule is identical. The colors c_i around each cycle of pi form a proper coloring of that cycle, as do the y_i.

To complete the necessity proof, it remains to exclude precisely m=1,2,3. The next three subsections are analytic and exhaust all possibilities, not a computational check.

### 3.3 Exclude m=1 (length four)

Here C=Y is a single three-color vertex. At the mid diagonal of profile i the allowed colors of this vertex are those not in {c_i,y_i}. If c_i=y_i, two colors are allowed and its single guess cannot block both. Thus c_i!=y_i for all i.

For any i!=j, take the color c_i at C and the pair (b,z)=(i,j) in profile i. B is wrong, and Z is wrong: if j=pi(i), this uses c_i!=y_i, and otherwise j is high. By (3), C must guess c_i on view (i,j). In profile j, with color y_j and the same view, both B and Z are again wrong, so C must guess y_j. Consequently c_i=y_j for every i!=j. With at least three labels this implies all c_i and y_j coincide, contradiction.

### 3.4 Exclude m=2 (length five)

Here W_2=Y and W_(m-1)=C. At diagonal (i,i) of profile k, the allowed C colors are {c_i,e_i} and Y colors {y_i,f_i}. Their guesses in (5) stay within these two-sets. The four assignments in this 2-by-2 rectangle must be covered by C's two successes (one per Y color) and Y's two successes (one per C color), disjointly. Neither restricted guess map can be constant, because the other row or column would then have two assignments only one of which the opposite endpoint could cover. Thus d_i is in {y_i,f_i}, s_i is in {c_i,e_i}, and disjoint covering forces exactly one of

    option 0: d_i=y_i, s_i=e_i;
    option 1: d_i=f_i, s_i=c_i.                            (6)

Indeed C is wrong on (c_i,d_i) and on (e_i,the other allowed Y color); Y must guess those colors on the respective rows.

For any i,j with j not in {i,pi(i)}, the zero row of F_i (where j is high) forces Y to guess d_i on (c_i,Z=j), because C's low color c_i can continue only to d_i. For any i,j with i not in {j,pi(j)}, the reverse zero column forces C to guess s_j on (B=i,y_j). Using (5) these requirements are respectively

    R(i,j): d_i = (f_j if c_i=s_j, else y_j),
    L(i,j): s_j = (e_i if y_j=d_i, else c_i).              (7)

A derangement on four labels is either two transpositions or a four-cycle.

*Two transpositions.* For each i in one pair and j in the other, both (7) apply. For the two j in the other pair, d_i must belong to both {y_j,f_j}, which are the complements of the two different y colors in that pair. Thus d_i is their common third color, constant for i in the first pair. Similarly s_i is constant for i in the first pair. But in that first pair the y_i are distinct and f_i is the same third color for both. By (6), equality of the d_i can only hold if both take option 1, making s_i=c_i distinct. Contradiction.

*Four-cycle.* Identify the pi order with 0,1,2,3, cyclically. If the c_i use just two colors, they alternate and all e_i are the common third. For j=pi(i), L(i,j) applies, and s_j, which is either e_j or c_j, cannot equal c_i. Hence s_j=e_i=e_j and y_j=d_i for every i. All j must take option 0, so d_i=y_i, contradicting y_j!=y_i on consecutive labels. If the y_i use just two colors, apply the same argument after reflection.

Otherwise each of c and y uses all three colors. Choose the opposite i,j with c_i=c_j (the repeated color); the predecessor colors are distinct, hence e_i!=e_j. Both R and L apply in both directions. L(i,j) and (6) force s_j=c_i=c_j, because e_j is neither e_i nor c_i. Similarly s_i=c_i. Both take option 1. R(i,j) now forces d_i=f_j, but d_i=f_i. In a proper three-coloring of a four-cycle using all three colors the two f-values at any opposite positions differ: if the y-values coincide, their predecessor colors differ; if the y-values differ, their predecessors coincide in the third color. This gives f_i!=f_j, contradiction. All derangements have been covered.

### 3.5 Exclude m=3 (length six)

Here W_2=W_(m-1)=D is the same three-color middle vertex. Write its single guess as M(c,y). The low prefix (B=i,C=c_i,D=d_i) from (5) forces M(c_i,.) to take d_i at least twice, because the low prefix cannot branch into Y. Similarly M(.,y_i) takes s_i at least twice. In particular d_i depends only on c_i and s_i only on y_i (unique majority).

For each i, the mid diagonal has allowed endpoints {c_i,e_i} and {y_i,f_i}. At c=e_i, y=f_i, the outer rules C,Y both miss whenever D differs from d_i and s_i. If d_i=s_i this gives two possible D colors, impossible to cover by the single M guess. Thus d_i!=s_i. The three pairs (c_i,f_i), (e_i,y_i), (e_i,f_i) then have exactly one possible D color avoiding C and Y, forcing

    M(c_i,f_i)=d_i, M(e_i,y_i)=s_i,
    M(e_i,f_i)=third(d_i,s_i).                             (8)

We first show that the c_i use exactly two colors. They use at least two by c_i!=c_(pi^-1(i)). For each i, on its mid diagonal the prefix starting B=i,C=e_i has two D choices d!=d_i. Each such pair (e_i,d) must have fewer than three continuations to Y. Hence the row M(e_i,.) contains both colors other than d_i. If all three c-colors occur, every row of M has a majority d(c), and therefore at most two distinct entries. Its row at e_i must then have image exactly the complement of d(c_i); in particular d(e_i)!=d(c_i).

Consider an unordered adjacent color pair {u,v} around pi. If both directions occur, the corresponding e_i are the same third color w; the image of M(w,.) is the complement of both d(u) and d(v). It follows that d(u)=d(v) and d(w)!=d(u). If c uses all three colors, there are two distinct such unordered adjacent pairs each occurring in both directions: for two transpositions use the two pairs; for a four-cycle the repeated color is at opposite positions, adjacent to both other colors in both directions. The two pairs together span the three colors, forcing all d values equal, a contradiction. Therefore c uses exactly two colors. By reflection the y_i use exactly two as well.

Write c* and y* for the respective unused colors, so e_i=c*, f_i=y* for every i. Both binary labelings toggle under pi, and each binary class contains two labels. Write d(c), s(y) for the majorities above. Equation (8) at (c*,y*) shows that the unordered pair {d_i,s_i} is constant for all i and its two entries differ.

We also have these consequences of the low rows/columns, when the other endpoint is high:
* If j not in {i,pi(i)}, the low prefix with c_i,d_i on the left must be blocked by D or Y for every Y color. Thus M(c_i,y)=d_i for every y other than Y's guess at (d_i,Z=j). By (5) that excluded guess is y_j if d_i!=s_j, and y* if d_i=s_j.
* If j not in {i,pi(i)}, the analogous low prefix from Z=i with y_i,s_i forces M(c,y_i)=s_i for every c other than C's guess at (B=j,s_i). That excluded guess is c_j if d_j!=s_i, and c* if d_j=s_i.

There are two possibilities for the two partitions of the four labels into binary classes.

*The partitions coincide.* Relabel the two used colors at C and Y separately so c_i=y_i=t_i in {0,1}. Put d_t=d(t), s_t=s(t). For each i the two high labels j outside {i,pi(i)} include exactly one of its own class and one of the other class. Choosing the same-class j in the first low-row consequence gives M(t,1-t)=d_t, because d_t!=s_t. Choosing the same-class j in the second gives M(1-t,t)=s_t. Hence d_0=s_1 and d_1=s_0. Choosing the opposite-class high label now gives d_i=s_j, so the first consequence forces both binary entries in row t to be d_t. The second forces both binary entries in column t to be s_t. Their diagonal entry is impossible since d_t!=s_t.

*The partitions differ.* The four labels realize all four binary pairs (c_i,y_i). Since {d_i,s_i} is constant and d_i!=s_i for every pair, d(c) is constant p on both C classes and s(y) is constant q!=p on both Y classes. For each i the high labels outside {i,pi(i)} have both Y classes (pi toggles y), and the first consequence forces both binary entries in row c_i to be p. Similarly the high labels have both C classes, so the second forces both binary entries of column y_i to be q. Contradiction.

This proves m>=4. Together with the already forced hatnesses of the first two and last two interior vertices it establishes the necessity in item 2.

## 4. Winning construction in the remaining four-color case

Suppose m>=4 and C,D,X,Y all have three colors, with the middle vertices between D and X of hatness at most four. Label A,B,Z by {0,1,2,3}; let pi swap 0 with 1 and 2 with 3, and t(i)=i mod 2. Label C,D,X,Y by {0,1,2}.

Use endpoint rules

    B(a,c) = pi(a) if c=t(a), else a;
    Z(y,a) = pi(a) if y=t(a), else a;
    C(b,d) = 2 if d=2, else t(b);
    Y(x,z) = 2 if x=2, else t(z).

A omits from its two guesses the pair {b,z} if b!=z, and the pair {b,pi(b)} if b=z. At D, if c is binary (0 or 1), guess 2; otherwise use the binary endpoint rule of the path D,...,X. At X do the reflected thing, guessing 2 if y is binary, and otherwise using the other endpoint rule. The vertices strictly between D and X use the path bit-pair strategy of Section 2; in those endpoint rules, a seen nonbinary D or X color can be interpreted arbitrarily when outside the binary subgame.

If A is wrong, then b=a or z=a or b=z=pi(a). In the first case, a wrong B forces c=t(a)=t(b); a wrong C then forces d=2, and D correctly guesses 2. The second case is reflected. In the third case, wrong B and Z force c in {t(b),2} and y in {t(z),2}. A binary c or y gives the same immediate local success at C/D or Y/X. Otherwise c=y=2, and wrong C,Y force d,x to be binary. The path D,...,X is then playing the winning binary-endpoint/four-interior single-guess game proved in Section 2. This covers every assignment. All rules are local and deterministic, and the middle may have any length, including no intervening vertices. Restrict its four-color palettes to three wherever necessary. This proves sufficiency and completes item 2.

## 5. The asymmetric 4,4,3,4 case is always losing

Now h(A)=h(Z)=h(C)=4, h(B)=3. For m>=2, restrict all interiors except C to three colors, so Y=3. This only makes the game easier, so it suffices to disprove the restricted game. In each profile a, the possible u_a multiplicities from 4 colors to 3, their allowed sizes and good/strong counts are

| Type | Multiplicities | Allowed sizes | Good | Strong |
|---|---|---|---:|---:|
| P | 4,0,0 | 0,4,4 | 2 | 2 |
| Q | 3,1,0 | 1,3,4 | 2 | 2 |
| R | 2,2,0 | 2,2,4 | 3 | 1 |
| S | 2,1,1 | 2,3,3 | 3 | 2 |

The v_a types are I,II,III from Section 3. The strong/good union lower bound SG'+GS'-SS', using strong to mean at least three allowed colors (the path lemma allows C=4), gives

| u / v | I | II | III |
|---|---:|---:|---:|
| P or Q | 6 | 6 | 8 |
| R | 9 | 7 | 6 (improve to 8) |
| S | 9 | 8 | 9 |

The indicated improvement uses the full four-cell strong row and two other good rows of size at least two. Consequently |F_a|>=6 and equality requires P or Q on the left and I or II on the right, with F_a exactly the two-good-row by three-good-column rectangle.

For m=1, C=Y has four colors, so instead reason directly. A row b with s allowed C colors contains every z for which at least two of these s colors avoid Z's guess, since C can guess at most one. If s=2 there are at least two such z (exclude at most the two v-values); if s=3 there are at least three (a missing cell requires >=2 of the three colors mapped to one z, at most one z); if s=4 there are at least three (a missing cell requires >=3 mapped to one z). Thus types R,S give at least 7,8 respectively; P,Q give at least 6. Equality for P,Q requires the s=4 row to omit a z, so v_a has a unique heavy value z0 occurring at least three times. Any omitted cell in an s=3 row must also be z0, because no other v-value occurs twice. For P both s=4 rows omit the same z0; for Q the s=3 and s=4 rows omit it. In either case equality again gives exactly two full good rows on the same three columns and an empty third row. This exhausts m=1 without using a splicing claim for the overlapping endpoint sets.

In all cases (1) gives sum_a|F_a|<=24. As A has four colors, equality is forced for every profile, and every (b,z) is covered exactly twice. For a fixed b, the sum of its row sizes across the four profiles is 2*4=8. But each row in every equality profile has size 0 or 3, so that sum is divisible by 3. Contradiction. Item 3 follows for every n>=4.

## Source and novelty scope

The statement is exactly both numbered parts of Question 7.1.8 in arXiv:2507.21487v1, printed p.84 (PDF page index 90); the preceding paragraph excludes C_3. The source defines Czech games with arbitrary per-vertex hatness/guessness and no restriction on assignments, as used here. On 2026-12-09 the arXiv abstract and full extracted PDF text (including the question and Section 2 definitions) were available, but page-image retrieval failed; this does not obscure the textual question. Targeted searches for McInnis's Q7.1.8, Czech cycles, nonuniform multiple guesses on cycles, and later work yielded the thesis and the single-guess cactus/cycle classification (Chizewer, McInnis, Sohrabi, Kaistha, *Discrete Mathematics* 348 (2025), 114272, DOI 10.1016/j.disc.2024.114272), not a resolution of the two-guess question. The thesis's Latvian (one-guess) Theorem 3.1.5 and color-scaling construction do not imply this classification: scaling from a two-color, one-guess A to four colors and two guesses gives only a sufficient strategy, not an inverse. Indeed the four-color positive family here has both neighbors four-color, unlike that single-guess criterion. The 2025 journal abstract explicitly describes one guess per player. This is bounded author-side priority evidence, not an exhaustive external novelty claim. Both parts are treated as one original numbered question; independent source and mathematical review remain required.
