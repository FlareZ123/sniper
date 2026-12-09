# Exact enumeration and finite witness certificate

Companion to [the complete classification](complete-interval-classification-agent8.md), blob bc761ca129b09fa95a187e1aa8d234724c39c8d6. Status: author-level theorems; independent review and scoped priority remain pending. No new original-problem count.

## 1. Kernel-checked bounded witnesses

[IntervalBoundary8.lean](../sims/IntervalBoundary8.lean), blob c9925a6d8a7b4d6d48404e7325074c2db3ce506c, replaces the bounded searches in the original group proof with explicit finite witnesses. Lean 4.36.0-rc2 accepted all eleven declarations by kernel reduction (axioms: none or propext; no native_decide, sorry, or extra axioms). This checks concrete permutations, not the general mathematical implications below.

Write A and B for crossing increasing cycles of lengths a,b with overlap t. For the 91 triples with 2<=a,b<=7, 45 easy cases have a generator or commutator moving exactly three points; 43 harder cases have a 3-cycle [D,wDw^-1] where D=[A,B] and the positive conjugating word w of length at most five is given explicitly in the Lean table. Three exceptions remain. All 88 seeds meet a generator support V and either contain a point outside V or contain a cyclically consecutive pair in V.

Why the Boolean test is sufficient: the conjugates of the seed by powers of the generator form a connected family of triples. In the first case they all share the outside point; in the second, consecutive translates intersect. Their union includes V, and connected 3-cycles generate the alternating group on their union, by the elementary gluing lemma in the main manuscript. Any further intersecting interval W can be adjoined: if the already generated alternating support has a point outside W, use conjugates of its entire alternating group sharing this point. Otherwise the support contains the full original generator interval, hence a consecutive pair in W, and the consecutive translates intersect. This gives the full alternating group on the union. An even-length generator then gives the full symmetric group. The same test applies to the exceptional triple of 4-cycles on [0,3],[2,5],[4,7], using [D,CDC^-1] with D=[A,B], C the third generator.

In the three exceptional ordered triples (4,4,2),(4,5,3),(5,4,3), the projective relabelings (5=infinity) are respectively (0,1,2,5,4,3), (0,1,2,5,3,4), (0,1,2,3,4,5). In these labels the two generators are fractional linear maps with matrices (a,b,c,d):
- (0,1,2,1) and (1,0,4,2);
- (0,1,2,1) and (1,0,2,1);
- (1,1,0,1) and (1,0,3,3).

Lean checks all six maps and nonzero determinants modulo 5. Thus G is contained in PGL(2,5), of order (25-1)(25-5)/4=120. It is transitive by overlapping supports. A 5-cycle is one generator in the last two cases and AB^-1 in the first (checked). Its fixed-point stabilizer acts transitively on the other five points, so G is 2-transitive. A 4-cycle fixes two points and gives an order-four subgroup of an ordered-pair stabilizer. Hence |G|>=6*5*4=120 and equality holds. This avoids enumerating the exceptional group closures.

## 2. Interior counts

Let D(n,l) count differentiating permutations, d=n-l>=2 and 3<=l<=n-2. Let F(z)=sum_{m>=0} m! z^m as a formal series and B(z)=1-1/F(z)-z, the generating series for direct-sum indecomposable non-singletons. Put H(z)=1+...+z^{d-1}, J(z)=1+...+z^d. Then

A_d(z)=sum_{m=0}^{d+1} z^m + J(z)^2 B(z)/(1-H(z) B(z)),
D(n,l)=n-1+n!-[z^n]A_d(z).

Proof: an interior unstraddled value x (no adjacent pair crosses x strictly) separates the smaller and larger values, in one of two orientations. In increasing orientation it is exactly an internal singleton direct-sum component: the two consecutive prefix cuts at x-1 and x are preserved. A run of d consecutive internal singleton components corresponds, after reversing the word, to precisely the descending middle block with nonempty outer permutations. Its complement consists of the all-singleton word of length at most d+1, or sequences of non-singleton indecomposables separated by runs of at most d-1 singletons, with initial and final runs of at most d. This gives A_d. There are n descending rotations, exactly one already in the descending-band class (the fully descending word), accounting for n-1.

## 3. Boundary counts in quadratic arithmetic time

Put L=n-1. An interior separator is a value x in {2,...,n-1} with no adjacent pair strictly straddling x. Necessarily all smaller values precede x and all larger follow, or the reverse: after removing x, a change between the two value sets would have produced a straddling edge. Two distinct separators must have the same orientation, since their relative order is forced. A decreasing separator forces differentiation, by the component-set criterion of the main proof. Increasing separators split the word into consecutive value segments sharing just their endpoint; a rank block of length L thus corresponds to a word of length s=L+1. If there are several blocks, the first must end with its maximum, the last start with its minimum, and intermediate blocks satisfy both. Deletion of the global last entry restricts to the local standardized deletion of the last entry in each block: for earlier blocks it is the shared maximum. No straddling edge crosses a separator rank cut, and every internal cut of a block is straddled. Therefore the difference group and deletion membership split exactly across these blocks.

Use flags a,b in {0,1}, where a=1 requires the first entry to be minimum and b=1 requires the last entry to be maximum (0 is unrestricted). Define W_{ab}(L) for arbitrary words F_{ab}=(s-a-b)!, parity-alternating words T_{ab}, and their signed sum Q_{ab} (sign of a standardized deletion). Let I_W count only words with no interior separator. For L>=1,

I_{W,ab}(L)=W_{ab}(L)-c_{ab}(L) sum_{h=1}^{L-1} I_{W,a1}(h) W_{1b}(L-h).

For ordinary counts c=2 if a=b=0 and 1 otherwise. For signed counts c=1+(-1)^{L(L-1)/2} if a=b=0 and 1 otherwise. Indeed the first increasing separator gives exactly the convolution; decreasing separators are its disjoint reflected copy, possible only with no endpoint flags. Reversal changes the sign of a length-L deletion by (-1)^{L(L-1)/2}.

Parity alternation means consecutive entries have opposite parity, equivalently all differences of adjacent values are odd. Exactly then every interval generator is even. For such a word all deletions have the same sign, because adjacent deletions differ by an even cycle. With increasing separator, both blocks are parity-preserving relative to their own indices, and deleting the common endpoint yields a direct sum of the two standardized block deletions. The signs multiply. Thus the signed convolution above is valid.

Let o=ceil(s/2)-a-b*[s odd], e=floor(s/2)-b*[s even]. The parity-preserving words number o!e!, and their deletion signed sum is 1 if max(o,e)<=1 and zero otherwise, by the alternating sum over the free odd and even positions. If s is even and a=b=0, add (s/2)!^2 parity-reversing words to T, and add (-1)^(s/2+1)*[s/2<=1] to Q. For the signed formula use sign(deletion at i)=sign(word)*(-1)^(i+word_i); parity-reversing words have constant minus factor and the adjacent-pair-swap permutation has sign (-1)^(s/2).

The bad no-separator blocks with odd deletion in a parity-alternating word number (I_T-I_Q)/2. Remaining bad blocks can occur only in cyclic or exceptional projective factors. For a single full interval generator, there is precisely one nonunit edge, between minimum and maximum. Such words are ascending or descending circular rotations with that edge present. The descending ones, and only these, are bad if L>=3; they number L with no flags, one with exactly one flag, and zero with both. For L odd congruent to 3 mod 4 they are already counted as odd parity-alternating blocks; for L odd congruent to 1 mod 4 or even they are additional. L<=2 contributes none. Define C_{ab}(L) to be this additional cyclic count. Each exceptional projective type has exactly six words, of which four are bad, none of the four satisfying either flag. The fixed seven-letter census in the accompanying checker proves this last statement exhaustively (three times [4 bad,2 good]).

Consequently the good no-separator block count is

E_{ab}(L)=I_{F,ab}(L)-(I_{T,ab}(L)-I_{Q,ab}(L))/2-C_{ab}(L)-12*[L=6 and a=b=0].

Let E_{ab}(z)=sum_{L>=1} E_{ab}(L) z^L. Every equalizing word consists of either one unrestricted good block or one first block, a sequence of intermediate blocks, and one last block. Its OGF in rank length is

G(z)=E_{00}(z)+E_{01}(z)E_{10}(z)/(1-E_{11}(z)),
D(n,n-1)=n!-[z^{n-1}]G(z).

All coefficients up to N take O(N^2) integer arithmetic operations for fixed d or for the boundary; bit complexity is not asserted quadratic. For n=2,...,12 the boundary counts are 0,1,6,20,96,388,2408,14195,114690,925521,9145093.

[Reproducible coefficient checker](../sims/count_differentiating_agent8.py), blob 2d990c3c78959053f8236fba147784733f71f074: exact projective census, comparison to the independently implemented boundary membership criterion on every permutation through n=9, and interior literal comparisons through n=7. All passed. These checks are supplemental to the recurrences, not substitutes for their proofs.

## 4. Uniform asymptotic expansion

For d>=2 and l=n-d tending to infinity (uniform in d),

D(n,l)=n-1+2(l-1)!+2(l-2)!+8(l-3)!+O((l-4)!).

For the boundary,

D(n,n-1)=2(n-2)!+2(n-3)!+9(n-4)!+O((n-5)!).

Proof: let E_j be the descending-band event with j lower values, l-j upper values, j=1,...,l-1. Then |E_j|=j!(l-j)!. The sum of events with 4<=j<=l-4 is O((l-4)!): endpoints contribute 48(l-4)! and the remaining at most l terms are bounded by 120(l-5)!. On the left, union E_1,E_2,E_3 has size (l-1)!+(l-2)!+4(l-3)!, since adjacent intersections are (l-2)! and 2(l-3)! and E_1 intersect E_3 implies E_2 even when d=1 (the intervening single value is forced). The right union has the same size. For j<k, the intersection has size j!(l-k)! max(k-j-d,0)!: two separated bands force the intervening value block; overlapping or adjacent bands force a single merged band. For the nine cross-pairs j<=3,k>=l-3, all terms are O((l-4)!) except j=1,k=l-1,d=1, which contributes (l-3)!. All higher cross-intersections are bounded by one of the smaller pairs. Thus the descending-band count has third coefficient 8 for d>=2, 7 for d=1.

In the boundary, any separator not among the six closest to the endpoints (x=2,3,4,n-3,n-2,n-1) has total incidence O((n-5)!) by the same factorial bound. Otherwise, among words with no decreasing separator, the increasing separators give at most six small end blocks (word lengths <=4) and one central block of length >=n-6. Bad central blocks number at most O(n) cyclic words, O(ceil(n/2)!floor(n/2)!) alternating words and a fixed projective contribution; with bounded end choices this is o((n-5)!). Small blocks of length two or three are always good; length four with both flags is also good; length four with one flag has exactly one bad no-separator word, by the cyclic/parity formulas. Hence the only significant additional failures are a first bad four-letter block or a last bad four-letter block. Each forces a fixed four-letter word and allows (n-4)! arbitrary remaining entries, all necessarily differentiating. Their intersection is O((n-8)!), and neither has a decreasing separator. The additional third coefficient is 2, yielding 9. Constants in all estimates are absolute.

## 5. Priority caveat

Related literature: R. Diaconescu, "Permutation Groups Generated by gamma-Cycles", Axioms 11(10):528 (2022), DOI 10.3390/axioms11100528 studies fixed-length shifted cycle families, a special case of the arbitrary interval-family theorem. This bounded comparison does not establish priority for the new general result, nor does it identify a prior resolution of Lehtonen 7.3. Independent source and mathematical review remains necessary.
