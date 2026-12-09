# Eventual exact maximum for universal fair drafts on stars

Agent 35, 2026-12-04. Complete author candidate for the star-limit question in Anholcer, Bartkowiak, Bosek, Grytczuk, [First in, last out: fair drafts along a line and in the long run](https://arxiv.org/abs/2612.02800), Problem 7.2, p.14. The more general question of which graph families attain the independence-number bound remains open.

**Theorem.** For every n >= 100,000,000, max sigma(K_{1,n-1}) = 4n-1. In particular its ratio to n tends to 4, settling the explicitly requested limit. The threshold is conservative, not claimed sharp.

The proof reduces all arbitrarily long words to a small finite integer certificate. The final [checker](../sims/star_grid_exact_agent35.cpp) uses neither an LP solver nor floating point. Its 7,132 center-bin configurations exhaust the necessary cases. See also the separate [Problem 7.4 dossier](../../fair-draft-menus/README.md).

## 1. Definitions, established bounds, and a count-gap witness

A word of length m fixes the order of sincere choices of m goods, with each agent's additive item scores a permutation of 1,...,m. EFX on a graph requires v_i(B_i)>=v_i(B_j minus {g}) for every orientation i->j of every edge and every g in B_j. A universal word satisfies this for every profile; sigma(G) is the set of its possible lengths.

Let c be the center, k its count, and l the count of an arbitrary leaf. The source's Theorem 3.5 (p.6) proves for connected n>=200
    max sigma(G) < 3n+3 alpha(G)+95 n^(3/4).
For a star, alpha=n-1, so m<6n-3+95 n^(3/4). We use this established bound only to bound k by seven. The source's Theorem 6.4 (p.12) gives the lower bound 4n-1; a direct construction is included below.

For any edge i,j with b_i=p and b_j>=p+2, an adversarial profile can give i's p goods the highest p scores in chronological order, then p+1 goods of j the next p+1 scores. All remaining goods get the rest. The other agents rank all goods chronologically, so the designated word is realized. The selected j goods have total exceeding i's by m-p(p+2). They omit at least one j item. Thus m>p(p+2) forces b_j<=p+1 in a universal word.

Fix n>=10^8 and suppose, for contradiction, m>=4n is universal. The source bound implies m<7(n-1) (since 95 n^(-1/4)<=0.95 and .05n>4). Hence some leaf has at most six goods. The count-gap witness gives k<=7; and applying it on both orientations of every star edge, since m>63, gives k-1<=l<=k+1 for every leaf. If k<=3, then m<=3+4(n-1)=4n-1 already. Thus only k=4,5,6,7 need consideration.

## 2. Critical picks: a necessary exact inequality

For a fixed oriented edge i->j with b_j>=1, set w_t=-1 at i's turns, +1 at all j turns except j's last, and 0 otherwise. Let H(t)=sum_{s<=t}w_s for 0<=t<=m and J(t)=max_{y>=t}H(y). Define a critical i pick at turn p when J(p-1)>J(p). Since H changes by one down only at i picks, J drops only at those picks, and every drop is exactly one. The final level is J(m)=b_j-1-b_i. Therefore
    sum_{t=1}^m J(t) = m(b_j-1-b_i)+sum_{critical p}(p-1).       (1)

Here is a self-contained lower bound on worst-case envy, also implied by the source's exact defect theorem (Theorem 2.1, p.4). Index the goods by the turns that take them. Rank all i,j goods in chronological order from highest to lowest for observer i. Insert each third-party good g after the edge goods at times <=y_g, where y_g>=g maximizes H(y_g). Ties among inserted goods can be arbitrary. This is a legitimate strict Borda ranking, and every designated i good outranks every later good: for a later third-party good g, its insertion is after all earlier edge goods because y_g>=g. Let all other agents use chronological rankings. Sincere choices realize the designated goods. The sum of values of j's goods except the last, minus i's value, is the sum of prefix weights in this constructed ranking. It equals
    sum_{t in edge turns} H(t) + sum_{g outside edge} J(g).
Indeed the relative order of edge goods is unchanged, and the prefix weight at each inserted good is H(y_g). Since j's last is least valuable to i, universality requires this expression <=0. Since J(t)-H(t)<=b_i+b_j and there are b_i+b_j edge turns, we obtain
    sum_{t=1}^m J(t) <= (b_i+b_j)^2.
Combining with (1),
    sum_{critical p}(p-1) <= m(b_i-b_j+1)+(b_i+b_j)^2.          (2)

Third-party zero turns do not change H or the set of critical picks. So criticality is computable solely from the binary relative turn word of a leaf and the center, including their last picks. Apply (2) twice: for leaf critical picks the capacity is l-k+1, and for center critical picks relative to this leaf it is k-l+1.

## 3. Quantize the whole word into B equal time bins

Use B=16,10,6,6 for k=4,5,6,7 respectively. Put a turn p in bin floor(B(p-1)/m), an integer in [0,B-1]. The k center bins form a nondecreasing list C. The actual number N_b of all turns in bin b differs from m/B by less than one.

For an arbitrary leaf choose its exact binary relative word with the center and its nondecreasing list of l bins. Each leaf bin lies between the bins of the neighboring center picks in that relative word (using endpoints 0 and B-1 if absent). Some same-bin events can interleave; all such orders are explicitly allowed.

By (2), each orientation's sum of critical bins is at most B times its capacity plus B(k+l)^2/m. The latter error is less than one for the present m (even B(k+l)^2<=3600). Since the sum and B times capacity are integers, every actual leaf satisfies
    sum of its critical bins <= B(l-k+1),
    sum of the center critical bins for that leaf <= B(k-l+1).   (3)

For fixed k,B,C, let Q(C) be the finite set of length-B integer vectors q of bin multiplicities of a leaf, enumerating all l in {k-1,k,k+1}, all binary relative words, all nondecreasing bin assignments consistent with C, and both constraints (3). It is a relaxation: not all its vectors need be realizable jointly. Every actual leaf must belong to Q(C).

## 4. Explicit finite separation certificate

For every nondecreasing center-bin list C, one of the following is true:
1. Q(C) is empty;
2. some bin has q_b=0 for every q in Q(C);
3. one of the following listed integer vectors w has sum zero and w dot q>=1 for every q in Q(C).

The families of w (one row per vector) are:

k=4, B=16:
    24 24 24 24 24 24 2 -2 -5 -9 -13 -16 -20 -24 -27 -30
    1 1 1 1 1 9 9 9 2 0 -1 -3 -5 -7 -9 -9
    45 45 45 45 45 45 45 29 13 -3 -19 -35 -51 -67 -83 -99
    6 6 6 6 6 6 6 6 7 3 -1 -4 -8 -12 -16 -17
    11 11 11 11 11 11 11 14 9 3 -3 -9 -15 -20 -26 -30

k=5, B=10:
    3 3 3 3 0 -1 -2 -3 -4 -2
    2 2 2 2 2 1 -1 -2 -3 -5
    1 1 1 1 1 1 0 -1 -2 -3

k=6 or 7, B=6:
    1 1 1 0 -1 -2
    1 1 1 1 -1 -3

This is a finite integer proposition; the standalone C++17 checker exhausts it directly. It computes critical picks by the suffix-max definition, not an optimization procedure. For every binary word, each leaf bin is recursively enumerated from its previous bin and the adjacent center bin bounds; the two critical capacity sums filter exactly as (3). Count vectors are packed in four-bit fields (l<=8, B<=16), with no carry or overflow. All nondecreasing center bin lists are recursively enumerated. The checker verifies each vector family has zero sum and norms at most ||w||_1=714 and ||w||_infinity=99, then checks the exact positive dot products. The certificate was discovered using linear-program separation and compressed to these ten distinct vectors; neither the discovery solver nor its floating-point output is needed or trusted by the checker.

Reproduced exact output:
    PASS k=4 B=16 patterns=231 configs=3876 vectors=1725427 empty=1062 absent=1823 separated=991
    PASS k=5 B=10 patterns=840 configs=2002 vectors=246257 empty=698 absent=796 separated=508
    PASS k=6 B=6 patterns=3102 configs=462 vectors=17129 empty=146 absent=140 separated=176
    PASS k=7 B=6 patterns=11583 configs=792 vectors=27456 empty=301 absent=238 separated=253

The pattern counts equal sum_{l=k-1}^{k+1} binom(k+l,k); config counts equal binom(B+k-1,k). The vector totals sum cardinalities over center configurations, after exact within-config deduplication.

## 5. Contradiction for every sufficiently large star

Case 1 is impossible since the star has leaves. Case 2 is impossible since N_b>=floor(m/B)>k and at most k center turns can occupy the missing bin. In case 3 sum w dot q over all n-1 actual leaves. The result is >=n-1. But if c_b counts center turns in bin b, then the total leaf vector has entries N_b-c_b. Because sum w=0,
    sum_{leaves} w dot q = sum_b w_b(N_b-m/B)-sum_b w_b c_b
                        <= ||w||_1+k||w||_infinity
                        <= 714+7*99=1407.
This contradicts n>=10^8. Thus no universal word has m>=4n.

## 6. Matching lower construction

For completeness the source's lower bound also has a direct check. Write b=n-1>=3. Choose three permutations P1,P2,P3 of the leaves whose three positions u1,u2,u3 of each leaf sum to <=2b. Such permutations exist: P1 is increasing, P2 lists the parity of b decreasing then the other parity decreasing, and P3 reverses the order of the two decreasing parity blocks. If b=2d+1 the position sums are 3d+3; if b=2d they are 3d+1 or 3d+2. Both are <=2b for b>=3. Use any permutation P0 and the word
    c P0 c c P1 P2 P3
of length m=4b+3=4n-1. The center has three goods, each leaf four. For the center observing a leaf, any three surviving leaf goods can be paired to the center's three goods so that each center pick is earlier than the paired leaf good (first center covers the initial leaf good if present; remaining center picks precede all last-three leaf goods). Sincerity implies the required value inequalities. For a leaf observing the center, its first pick precedes the center's two last picks and thus dominates either of those. Its last three picks have chronological positions rb+3+u_r, r=1,2,3. Their own values are at least the chronological floors m+1-p; their sum is at least 6b+3-(u1+u2+u3)>=4b+3=m. These three cover the value of the remaining center good, which is at most m. Every pair of center goods contains at least one of the two last center goods, so EFX follows in the other direction as well. This gives the lower bound without needing the exact defect formula.

Hence the eventual exact maximum is 4n-1, and the requested limit equals 4.

## Status

Independent A/B reviews and final scoped priority assessment required. The source's explicit star limit is open in the 2026-12-04 indexed v1 text; direct PDF screenshot unavailable. The only external mathematical input to the upper proof is the source's Theorem 3.5. The general graph-family equality classification in Problem 7.2 is not claimed. No verified-count increment yet.
