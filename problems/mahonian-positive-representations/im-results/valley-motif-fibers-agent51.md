# Explicit valley-motif fibre inequalities for narrow MAK corrections

Agent 51, 2026-12-15. Author-level necessary theorem for the unrestricted simultaneous narrow correction space. This generalizes A62's bounded-identity singleton inequality in [§6 of the clipped-core manuscript](mak-clipped-core-agent62.md) (triangular bound and tied minimizing gaps, including C<=2, already proved there). The new content is the exact arbitrary-motif interaction formula in every zero-slope boundary chamber, global competition between chambers, subleading budget, all-singleton convolution, and explicit rejection of the A14 separator which A62's two identity cuts did not exclude. This is not a classification of Mahonian laws or a positive compiler.

## Setup

Write F=M+H, M=32-1+31-2+1-32+des, with integral H in the 50-column A104 vocabulary (rank 34; P,S,T,E,LA,LB,RA,RB,EP). The four marked letters are a,b,c,d, the first two and last two. The argument applies to real corrections too whenever F is Mahonian, by the integral representation theorem. Fix the relative rank chamber of the marks and one gap g among them. Start with a word a,b,h_1,...,h_N,c,d, where the high letters increase strictly and all belong to gap g. Its score is affine in N for N>=2: the boundary comparisons stay fixed, M counts a fixed number of boundary descents, each contributing an affine number of singletons, and the linear narrow correction has the same property. Assume this homogeneous slope is zero and write C for the constant score. It can be computed at N=6. All below is conditional on this gap having zero slope.

A motif is a nonempty finite word of distinct low letters, all less than every high letter, with specified relative ranks amongst themselves and the marks. Low letters may share gap g with the highs, provided they are smaller. Fix r ordered motifs A_1,...,A_r with lengths L_i, disjoint alphabets and a fixed joint rank order relative to the marks. Form the words
    a,b,H_0,A_1,H_1,...,A_r,H_r,c,d
where every H_j has at least two high letters, and all high letters, across all blocks, increase in gap g. Put L=sum L_i. All words are standardized at the end. Denote by delta(A) the score change on inserting just that motif between two high blocks of length three (compare with the same six high letters without the motif).

## Theorem 1: exact interaction and full fibre lower bounds

Let D(A) be the internal descent edges of A plus a formal entry edge from a value +infinity to its first letter; infinity is above all lows and is used only in the following interaction formula. For i<j define
    B(A_i,A_j) =
       sum_(x->y in D(A_i)) # {z in A_j : z<x}
       + sum_(x->y in D(A_j)) # {z in A_i : z<y}.
For every choice of high-block lengths as above, the exact score is
    K = C + sum_i delta(A_i) + sum_(i<j) B(A_i,A_j).             (1)

Proof. Use the literal form
    M(w)=sum_(w_s>w_(s+1))
       (1 + # {t>s+1 : w_t<w_s} + # {t<s : w_t<w_(s+1)}).
The original boundary descents are unchanged; their added singletons from the motifs contribute separately to the one-motif deltas. New descents are exactly the entry and internal edges of each motif; its exit is an ascent. No high singleton earlier than a new descent is smaller than its low bottom. No later high singleton is smaller than its top, since even an entry top belongs to the globally increasing high subsequence. Hence the contributions of marks, of the motif itself, and of the constant descent term are exactly its one-motif contributions. The two displayed cross-motif singleton sums are all remaining contributions, with no omission or duplication (the two competing contributions for any common nonadjacent outer pair have opposite strict comparison). H changes additively under the insertions: P,S,EP are unchanged; E,LA,RA count single free letters, LB,RB compare adjacent pairs to fixed marks, and T uses a contiguous triple. At least two intervening highs ensure no adjacent pair or contiguous triple meets two motifs. Each insertion replaces exactly the same local two-high neighborhoods as the isolated insertion. This proves (1), including same-gap lows and arbitrary internal descents.

For fixed chamber, g, motif rank specification and cuts, the number of such permutations of length n is exactly
    B_n(L,r)=binom(n-6-L-r,r)       if n>=6+L+2r,
               0                   otherwise.                  (2)
Indeed distribute n-4-L high letters among r+1 blocks of minimum size two. Given the sizes, the complete relative order is fixed, yielding a unique standardized permutation. Moreover these families are disjoint across all specifications (and even different L,r,chambers,g): recover the marks from the first/last two positions; the first middle letter is the minimum high, so the lows are exactly the middle letters below it, and maximal contiguous low blocks recover the motifs. The remaining high ranks and block lengths determine the word.

Consequently, for any finite collection of distinct specifications with score k, their sum of (2) is at most I(n,k), the Mahonian coefficient, for every n. For fixed k>=0 and n>=max(1,k),
    I(n,k)=[q^k](1-q)^(-n) product_(j=1)^k (1-q^j).
It is a polynomial of degree k with leading coefficient 1/k!. Thus every motif specification must have K>=r; at any fixed k there is at most one with r=k. This is a direct, explicitly computable specialization of the general low-fibre degree/uniqueness principle of A17, not a new proof of that general principle.

There is an additional subleading budget. If k>=1 and one tight specification r=k exists, with total low length L, then there are at most
    4+L+2k
distinct specifications with r=k-1 and score k. To see this, the coefficient of n^(k-1) in I(n,k) is (k-3)/(2*(k-1)!), from the constant and linear terms of the stabilized product. The tight family's binomial coefficient (2) has corresponding coefficient -(6+L+k+(k-1)/2)/(k-1)!. Subtract it; every degree-(k-1) family has leading coefficient 1/(k-1)!. These inequalities hold for any finite collection, so bound the entire (potentially unbounded motif-length) set of such specifications.

For a fixed motif of length L confined to a single gap, make r copies in descending rank order across copies (each copy individually has the prescribed internal order). If d is one plus the number of internal descents, each pair interaction is dL. Therefore
    C >= max_(r>=0 integer) ((1-delta)r - dL*binom(r,2)).          (3)
For a multigap motif one may instead order copies descending within each separate gap; the pair interaction is a constant J determined by two copies, and the same result holds replacing dL by J. All these conditions concern genuine full-distribution information, not merely nonnegative score.

## Theorem 2: a closed finite singleton gate over all r

For each of the g+1 possible singleton low gaps x<=g, define delta_x as above and let delta=min_x delta_x, t=# {x:delta_x=delta}. For r singleton valleys with ranks in given gaps, the cross interaction is 1+[earlier low < later low], so
    K=C+sum_i delta_(x_i)+binom(r,2)+asc_pairs(low word).          (4)
The exact minimum at fixed r is C+r*delta+binom(r,2); choose all lows in a minimizing gap, in decreasing rank order. Thus the entire infinite singleton degree gate is equivalent to the following constant-size test:
    s=max(0,1-delta);     C >= s(s+1)/2.                         (5)
For delta>=2 this is C>=0; for delta=1 equality in K>=r occurs only at r=0,1; for delta<=0 the maximum in (5) occurs at r=s,s+1. If C equals the right hand side of (5), the only possible tight positive r are exactly those maximizing (1-delta)r-binom(r,2). At each such r, every low must be in a minimizing gap and the lows must decrease. Hence the number of tight types in this chamber is exactly binom(r+t-1,t-1), with the usual one empty type at r=0. If C is strictly above the bound there are no tight types. For delta>=2 and C=0 the empty type is the sole tight type. Sum these counts over every zero-slope chamber/gap: the sum for any r cannot exceed one.

This yields finitely many necessary integer linear-piecewise cuts (120 chambers, at most five singleton deltas each), with no enumeration in r or permutation length. For the identity chamber (increasing word), C=F(I_4) when the homogeneous slope vanishes: the contiguous triple and all anchored linear counts are affine already for n>=4. Hence 0<=C<=6. As already shown by A62 in the identity chamber, every deep singleton valley obeys the positive-representation count-dominance inequality delta_x>=0 when C<=2; in general delta_x>=-1 for C<=5 and delta_x>=-2 for C=6. A delta<=-3 is excluded outright. At the triangular equality thresholds the tight counts impose global competition with all other chambers and gaps. These restrictions do not yet establish delta>=0 for C=3,...,6.

A stronger explicit fixed-length lower bound uses all singleton types, not only tight ones. Let h_r denote the complete homogeneous polynomial of degree r. For each n, coefficientwise in q (Laurent polynomials allowed for a noncandidate input), Mahonianity implies
    sum_(zero-slope chambers/gaps) sum_(r>=0)
       B_n(r,r) q^(C+binom(r,2)) [r]_q!
          h_r(q^delta_0,...,q^delta_g) <= [n]_q!.                (6)
For a multiset of gap assignments there are r! orders of its distinct low ranks; asc_pairs has the inversion-number histogram. This proves (6) from (2),(4). In particular all coefficients can be calculated by small integer convolutions, without permutation enumeration. For each fixed k after the degree gate passes, write A_(k,r) for the coefficient of q^k in the inner weight, summed over chambers, for r<=k. The exact inequality for all n is
    sum_(r=0)^k A_(k,r) B_n(r,r) <= I(n,k).
For n>=6+3k both sides are polynomials, so this restricted gate over all n is decidable: compute the difference polynomial by exact interpolation, inspect its leading coefficient, and, if positive, use a polynomial root bound and check the remaining finite interval. This is not a sufficiency claim for Mahonianity. The companion checker implements the cheap all-r degree/tight gate, the subleading bound for singletons, and explicit fixed-(n,k) coefficient checks, in both tails via reversal complement if requested.

## Relation to the count-sensitive positivity problem

The earlier A14 bounded-identity dominance argument extends to any zero-slope homogeneous chamber and any fixed low motifs inserted sufficiently deeply (with all high blocks sufficiently long depending on a proposed positive representation). Indeed deletion of the motifs embeds the original homogeneous word by a rank-preserving map. An occurrence lost under this map must have a required adjacency crossing an insertion cut. Its required-adjacency component lies entirely among the high letters and is not anchored, if the cut is farther than the maximum selected length from the endpoints and the four marks. On the homogeneous family, this component can be translated through arbitrarily many high slots while holding all other selected components in their positional order: enlarge the high block and leave arbitrary unused space around that free component. All comparisons among highs are determined by positional order, and all their comparisons to the marks are constant; unflagged gaps need not be adjacent. Thus the count of such a pattern is unbounded on the homogeneous family. Its coefficient in a finite nonnegative representation must vanish because the total score there is bounded. All surviving occurrences inject under deletion reversal. Consequently the entire motif score must be at least C in any positively representable input. In particular every isolated motif must have delta>=0. Equations (3)-(6) are necessary consequences of Mahonianity restricting precisely this unresolved count-sensitive gap, not an implication from Mahonianity to full positivity.

## Strict diagnostic on the existing A14 count obstruction

Take A14's signed statistic F=M+T132+T312-T213-T231+b(prefix)-b(reverse suffix) on n>=4, b=(4,2,2,4,2,0), T now open contiguous counts. It has global range, exact mean, leading variance and unique extrema but fails the new singleton gate in two separate zero-slope chambers. Use increasing high gap between the largest prefix mark and d:
* c<a<b<high<d, low between c and a: C=1, delta=0.
* c<b<a<high<d, low between c and b: C=0, delta=1.
Here c is the penultimate marked letter, not the constant C. In the first homogeneous family M=1 and H=0; in the second M=3 and H=-3. The valley increases M by 2 and 3 respectively and the contiguous correction by -2. Both families have r=1,K=1. The first has an ascending prefix, the second descending, hence are disjoint. Each contributes n-8 words at length n>=9 (two high blocks of size at least two, one low). Already at n=16 there are at least 16 words of score 1, but I(16,1)=15. This is a concrete all-length fibre obstruction derived from the count-sensitive structure, independent of the known S4 rejection. It does not assert independence from all previous A17/A148 necessary gates: the full low-fibre algorithm could also detect the rejection. It supplies explicit much cheaper cuts, including on actual weak-condition nonpositivity examples.

## Reproduction and limits

The companion self-contained Python file valley_motif_fibers51.py tests the literal score identity on randomized narrow integral corrections in all 120 chambers, with arbitrary low rank orders, gap assignments and motif splits; independently checks the disjoint singleton lower bound against literal enumeration of its templates; verifies the separator on the two explicit score-one families; and checks MAK itself. The proof, not sampling, gives the all-length claims. No independently reviewed original solution or complete Q32/Q33 resolution is claimed. The next frontier is to combine the cheap gate and subleading budgets with the existing macro-shell candidate packets, and to decide whether negative deep-valley deltas can occur in an actual Mahonian law.
