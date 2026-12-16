# Conditional interval rigidity in the full narrow MAK correction class

Agent 14, issue #4169, 2026-12-07. Author-level theorem and reproducible exact finite computations; independent review and external priority assessment pending. This is a complete **conditional subclass**, not a classification of all Mahonian narrow corrections or a resolution of Q32.

## 1. Statement

Use the narrow class of [A104](joint-affine-mak-agent104.md). For n>=4, let F=M+H, M=Q+des and Q=32-1+31-2+1-32. The correction H is an arbitrary real linear combination of the following tables (each triple table indexed by its relative order):
* prefix and suffix triples P,S; internal contiguous triples T (starts 2,...,n-3);
* E(a,y,x), summed over the interior, where a and x are the first and last letters;
* LA(a,b,y), LB(a,u,z), with a,b the first two letters and respectively y after b and u,z an adjacent pair after a;
* RA(y,c,x), RB(u,z,x), with c,x the last two letters and respectively y before c and u,z an adjacent pair before x;
* the endpoint pair indicators.

Short values can be prescribed by exact patterns separately. The broad class additionally permits the two doubly anchored one-adjacency tables DA(a,b,x), DB(a,c,x).

**Theorem.** Assume F is Mahonian, and for every standardized prefix v of length m>=4, the m+1 values F(vx) as the last rank x varies are consecutive integers (in arbitrary order, with a possibly v-dependent minimum). Then on all orders n>=4,

    F(vx)=G(v)+D(v,x),

where G is either M or

    L_front(v)=Q(v)+(m-1)[v_1<v_2],

and D is one of the fourteen single-pivot rank codes: either first or last pivot p in v, with the three bits s,l,h specifying a permutation of the two rank intervals and their two orientations. Explicitly, with k=rank_v(p) and t=#{y in v:y<x},

    D = s(m+1-k)+(l ? k-1-t : t),             t<k,
    D = (1-s)k+(h ? m-t : t-k),               t>=k.

There are exactly 28 distinct long functions, not just 28 presentations. Conversely every one is narrow, Mahonian and satisfies the conditional law. The analogous left-end interval condition gives 28 more functions by reversal-complement; the two sets are disjoint (already their order-five signatures are disjoint). All 56 have nonnegative integral pattern expressions of length at most four, even with arbitrary Mahonian short assignments (when exact short patterns are allowed).

This removes the assumed rank-only nature of the digit in [A17's broad conditional composition](pivot-digit-rigidity-agent17.md); a general signed narrow correction can initially depend on the *whole order of the prefix*, not only pivot ranks. The minimum need not a priori be a fixed statistic independent of the endpoint law. Both obstacles are handled below. The new base L_front has its own all-order refined identity.

## 2. Eliminate adjacent-pair order dependence in the conditional increment

Write the prefix v=(a,b,...,d,c), with distinct first two and last two markers. The literal difference of M on appending x is a sum of contributions depending on x and old adjacent pairs, plus the new descent c>x. In particular old descending pairs (u,z) gain [u>x], and the new pair contributes [c>x](1+#{y in v before c:y<x}). Combining this with the eight tables shows that, after absorbing x-independent terms into K(v), F(vx) has the form

    K(v) + B(std(a,b,d,c,x))
      + sum_(y in v except a,c) (E(std(a,y,x))+A(std(y,c,x)))
      + sum_(adjacent (u,z) in v) C(std(u,z,x)).                 (1)

Here B is allowed to be an arbitrary order table on the five markers; allowing more freedom in B only strengthens the necessity argument. This follows directly by separating out the new suffix triple, the extra LA/LB occurrence, the contributions of a,c to the other sums, and the endpoint indicators. A is RA plus the new descent contribution, and C is RB plus the old-descent contribution. No coefficient integrality assumption is used.

Choose two nonmarker letters y,z of consecutive ranks in v, with positions nonadjacent, at distance at least two from the end markers and with four distinct neighbors. Swap y,z. For each insertion rank x except the unique rank strictly between y,z the x-dependent terms of (1) are unchanged: no adjacent pair contains both y,z, their comparisons to every other letter are identical, and the unary sums are symmetric. The x-independent K(v) may change, but subtract it in each word. The remaining two multisets are translates of consecutive integer intervals of length m+1 (the translate need not be integral), with m common distinct values. Thus, if the exceptional value changes, its difference has absolute value m+1. The exceptional change is bounded by a fixed constant depending only on the six entries of C, since only the four adjacent pairs at y,z can change. Taking m arbitrarily large rules out a nonzero change.

The crossing contribution when a letter crosses x from above to below is the sum of its left-neighbor and right-neighbor contributions. All four combinations of neighbors below/above that letter are realizable at either of the two selected positions simultaneously with consecutive ranks y,z and arbitrarily many unused padding letters. Equality of exceptional values forces these crossing contributions to be identical. In lexicographic triple order 123,132,213,231,312,321, the left contribution must satisfy C123-C132=C312-C321, and the right contribution C213-C312=C132-C231. Consequently

    C(std(u,z,x)) = p_[u>z] + r[u<x] + l[z<x].                  (2)

For example take the ascent/descent constants C231,C321, r=C132-C231, l=C123-C132. Checking the six orders gives (2). The adjacent-pair sum is therefore x-independent plus (r+l)t-l[a<x]-r[c<x], where t=#{y in v:y<x}. Absorb these unary terms into E,A and B. Hence (1) now has only rank-sum dependence on nonmarkers. The original signed real coefficients cause no difficulty.

## 3. Affine interval order, dummy marker elimination, and the translated additive test

Fix a total order of a,b,d,c. Their five successive rank gaps have positive integer sizes g_i counting insertion ranks (the number of nonmarker letters in a gap is g_i-1). In each gap the normalized expression in (1)-(2) is affine in the g_i and the insertion offset u=0,...,g_i-1. Consecutive distinct values in the same gap differ by a nonzero integer. Taking that gap arbitrarily large with the others fixed shows its u-slope has absolute value 1, since the total image interval has width sum(g_i)-1. Thus each gap maps to an integer-spaced interval of length g_i. Let L_i(g) denote its affine lower endpoint.

For every pair i,j, L_i-L_j is a signed sum of the lengths of some nonempty subset of intervals, because all image intervals partition one consecutive interval. The product of its differences from these finitely many signed subset sums vanishes on the whole positive integer grid. A polynomial over the reals vanishing on that grid is identically zero (induct on variables, using the univariate root bound); the polynomial ring is an integral domain. Hence each pairwise difference is identically a fixed signed subset sum, its sign fixed. This forces a fixed image order independent of the gap sizes. Subtracting the minimum gives exactly a permuted-and-reversed interval rank code.

At each dummy pivot b or d, the jump of the original normalized expression between the last rank below it and the first rank above it is bounded independently of g: all nonmarker comparisons are unchanged and only the five-marker table and the dummy letter's unary contribution can change. Choose all five gaps arbitrarily large. A bounded jump then forces the two neighboring input intervals to be neighboring output intervals with their facing endpoints adjacent. Their directions must be the same. Merge both dummy boundaries. The remaining code has just three gaps with cutpoints a,c. A priori its order and orientations could still depend on where b,d lie.

To exclude this dependence, insert an extra nonmarker y in v, keeping the markers and all comparisons to two possible endpoint values x,x' fixed. The difference of the two endpoint scores changes by

    C'(x,y)-C'(x',y),
    C'(x,y)=E(std(a,y,x))+A(std(y,c,x)),

independent of b,d and the prefix order. For the normalized permuted-interval code, this change is K_sigma(x,y)-K_sigma(x',y), where K_sigma is the binary indicator that y's gap precedes x's gap in image order, or that y precedes x within the same oriented gap. The added letter affects each insertion rank precisely through this binary coefficient. Fix y's coarse gap and choose x^-<y<x^+ in that same gap, distinct from all markers. Their coefficient difference determines the gap orientation independently of the dummy placement. Using x^- as reference then determines K_sigma(x,y) for every other gap independently of dummy placement. Consequently the coarse order and orientations depend only on a<c versus a>c.

Moreover C'(x,y)-K(x,y) is independent of x for fixed a,c,y (use the same difference identity). All its possible values are therefore a six-entry table k(std(a,c,y)). Necessarily the following 24 equations hold for the six E, six A and six k entries:

    E(std(a,y,x))+A(std(y,c,x))-k(std(a,c,y)) = K(x,y).           (3)

This is the essential translation term; a prior strictly additive test without k would not justify an arbitrary interval minimum. There are 48 choices of a permutation of the three gaps and their orientation bits for each comparison of a,c, thus 2304 pairs. The exact rational elimination in [conditional_narrow_mak14.py](../sims/conditional_narrow_mak14.py) gives rank 13 for (3), eleven annihilator rows, and precisely 14 distinct binary right-hand sides consistent. They are exactly the eight two-interval codes around a, the eight around c, with their two pivot-independent codes identified. The checker verifies equality to this explicit set, not just its cardinality. Hence D=F(vx)-min_x F(vx) is one of the fourteen displayed digits.

## 4. The narrow restriction forces a 15-dimensional prefix base

Put G(v)=min_x F(vx). Evaluate it at x smaller than every letter of v and subtract D(v,x). In the original formulas M(vx)=M(v)+des(v)+1 for this insertion. The E and RA tables at minimum x depend just on first/last rank; RB depends just on the old adjacent pair orientation. The extra LA/LB terms depend respectively on a<b and a<c. The new suffix triple depends just on d<c. The rank digit at x minimum is affine in the length and first or last rank. Hence G is M plus prefix triple, contiguous triple tables, left LA/LB, and arbitrary linear combinations of length, des, first/last rank, first/last adjacent pair, and endpoint pair [a<c].

Now lift G(v) back to w=vx. Every indicated term lifts inside the narrow class except the following broad-only corrections: deleting x from LA subtracts DA with the LA table, deleting x from LB subtracts DB with the LB table, and the endpoint pair [a<c] contributes DB with coefficient eta[first<middle]. The digit D itself is narrow: depending on its pivot, its rank-gap counts use either E or RA and the corresponding pair indicator. By A104 the long narrow and broad ranks are 34 and 40, and the checker confirms both ranks already on orders 5,6. The kernel in the twelve DA/DB coefficients modulo the narrow class is therefore six-dimensional. Six independent explicit gauges span it: for DA(a,b,x) the constant and indicators [a<b],[a<x]; for DB(a,c,x) the constant and indicators [a<x],[c<x]. Each is narrow. Therefore the LA table of G has the form const + lambda[a<b]+mu[a<y], and the LB table has the form const + eta[a<u]+nu[a<z]+rho[u<z]. The sum of eta[a<u] over LB, together with eta[a<c], is simply eta times the number of v-letters greater than a. The other LB terms give first rank, des, length and adjacent-pair corrections. The LA term lambda(m-2)[a<b] yields an additional length times first-pair indicator.

It follows that, for m>=4, G is in the following normal form (zero-based ranks A and B on first and last letter):

    G(v)=M(v)+X(std(v_1,v_2,v_3))
      + sum_(j=2..m-2) T(std(v_j,v_(j+1),v_(j+2)))
      + S[v_(m-1)>v_m]+A(rank(v_1)-1)+B(rank(v_m)-1)
      + D0(m-4)[v_1>v_2].                                     (4)

The constant, length, des and first-pair terms can be absorbed into the six X and six T entries. The gauge X -> X - t[last pair desc], T -> T + t[first pair desc]-t[last pair desc], S -> S+t telescopes identically. Set S=0. This leaves 15 independent real coordinates. Conversely (4) lifts to the narrow class, using contiguous triples, E/RA rank counts and LA first-pair length counts. For G Mahonian: the conditional law implies F's order-(m+1) polynomial is [m+1] times G's order-m polynomial, so cancel the nonzero factor. Thus (4) must be Mahonian on orders 4,5,6.

## 5. Exact census of the reduced base (sharp orders 4--6)

[conditional_base_mak14.cpp](../sims/conditional_base_mak14.cpp) is a complete integer enumeration with bounds derived from the requisite distributions. It also proves integrality despite real input.

Use coefficient order X(6),T(6),S,A,B,D0, with S=0. At order 4 the six prefix groups have four words each. Five within-group score differences, each in [-6,6], come from pairs 1234->1243, 1234->1342, 1234->2341, 1324->1423, 1324->1432. Subtract the corresponding M differences and call the results r0,...,r4. A particular coefficient vector has T123=-r1, T132=r0-r1, T213=-r4, T312=r3-r4, A=r2-r1, all other non-X coordinates zero. The literal five-by-five difference matrix in these columns is unimodular (verified by the checker). For each of the 13^5 choices, enumerate the shifts X in each prefix group using the order-4 range, and join precisely complementary histograms. A valid choice has integer shifts. There are 45,146 nonempty base-shift sets and 27,860 exact histogram choices.

The remaining S4-nullspace in the S=0 gauge consists of four independent integer vectors:

    K0=(-1,0,-1,0,-1,0,1,1,0,1,0,0,0,0,0,0)
    K1=(0,-1,0,-1,0,-1,0,0,1,0,1,1,0,0,0,0)
    K3=(-1,-1,-2,-2,-3,-3,-2,-1,-2,0,-1,0,0,1,1,0)
    K4=(0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1).

Rank eleven follows from the five unit differences and the six independent shifts; all four displayed vectors evaluate to zero at S4. At S5 the four kernel-evaluation rows (1,0,0,0),(0,1,0,0),(1,0,1,0),(1,0,0,1) occur, so the four real extension coefficients h0,h1,k,d must be integers. Their column sums are (60,60,0,60); hence the S5 mean condition is h0+h1+d=L=(600-sum(base))/60. Each S5 row has kernel vector (e0,e1,z,e4), where e0+e1=1, e0,e1,e4 in {0,1}, and -2<=z<=2. After eliminating d, each score is base+L e4+k z plus precisely one of +h0,-h0,+h1,-h1. These split the 120 words into four groups. Within a group, comparison of the highest base at z and lowest base at z' bounds k via (z-z')k<=10-maxbase_z+minbase_z'. All group comparisons yield a finite integer interval for k, as checked by the code. For each k intersect exact range constraints for h0,h1. Combine their two histograms only if their digitwise sum equals the Mahonian histogram. There are 244,360 feasible-range triples. Only three S5 candidates remain and two pass S6.

The S6 survivors, in the same order, are

    (0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0)
    (2,1,-2,1,-2,-3,1,0,1,0,1,0,0,0,0,-1).

The first is M. For the second X=2-4[first descent]-[second descent], T=[last pair ascent], and D0=-1. Direct telescoping gives Q+(m-1)[first ascent] at every order m>=4. The third S5 candidate, (6,2,2,2,2,-2,0,-4,0,-4,0,-4,0,0,0,4), fails S6, establishing sharpness of the reduced-base test. No numerical solver, heuristic bound, or extrapolation from large n is used.

## 6. A new all-order refined MAK identity

The new base is Mahonian because, for every n>=2,

    sum_(w in S_n: w_1>w_2) q^Q(w)
      = sum_(w in S_n: w_1>w_n) q^Q(w).                       (5)

Here is a short weighted-history proof using the exact slot-growth representation of [A86](mixed-mak-agent86.md). Insert real letters in increasing value, retaining two artificial sentinels. With h open slots, insert letter i+1 in slot j with attachment flags l,r, weight q^(i(1-l)+j-1), leaving h+1-l-r slots. A completed history is bijective with the final permutation, with this weight q^Q. The states E (neither endpoint filled), R (right endpoint alone filled), A (both filled right-first) are exactly those of A86. Reindex E by h-2, R by h-1 and A by h. After one real insertion E and R each have unit mass at index zero. Their exact recurrences in A86 give E_i=R_i, using [k+1]=[k]+q^k=1+q[k]. Accepted histories A propagate by the unrestricted slot operator K_i and receive source R_i(k)+R_i(k-1), with negative index interpreted as zero.

For the event first descent, keep the same E and R unfilled-left histories. The first letter of the final word is the first real letter attached to the left sentinel. It is larger than the second letter precisely if this first left attachment also has r=1, merging with a low block containing a real letter. When i>=1, that adjacent right block is real even in R with one slot; E has at least two slots. Conversely if r=0, the intervening slot has a future larger letter, forcing ascent. Thus at slot 1 the allowed first-descent transition has l=r=1, weight 1. It originates in R with h-1=k, or E with h-2=k-1. The source for accepted first-descent histories A' is R_i(k)+E_i(k-1), equal to A's source. Once accepted the evolution is the unrestricted K_i, since neither the first two letters nor their descent can change; A and A' both have zero mass after one real insertion. Induction gives equality at all slot indices, in particular terminal h=0. This proves (5).

A86's endpoint-refined result says Q+(n-1)[w_1<w_n] is Mahonian (and supplies the explicit descending-endpoint polynomial [n-2]_q! times sum_(j=0..n-2)(j+1)q^j). By (5) the first-pair descent and ascent halves have the same respective polynomials as the endpoint halves, so replacing the endpoint ascent with first-pair ascent preserves the Mahonian law at every n. L_front is also visibly positive integral: Q plus a first-pair ascent and all first-adjacent left-anchored triples with first pair ascending.

## 7. Conclusion, positive representations, exact evidence, and boundary

The conditional reduction and base census give only 28 possibilities for n>=5; all are narrow by their explicit rank-count and lifted-base expressions. The narrow evaluation row span on S5,S6 already has its unbounded rank 34, so equality on n>=5 extends to n=4 as well (subtract M and compare correction tables). Conversely each G and D has the claimed law, and their sum over insertion ranks is the product of the two corresponding q-polynomials. G has a positive integral expression of length <=3 using no right anchors, so lift each occurrence by adjoining the actual final letter as a right-anchored extra selected position, preserving the old adjacency flags. This realizes G(v) positively in length <=4. The rank digit itself has a positive integral expression of length <=3: within either input interval each rank offset counts letters in the appropriate comparison interval, and the swapped interval's offset counts that whole interval. These are endpoint/pivot anchored pairs and triples. To permit arbitrary exact short assignments, pad positive occurrences to length four using the first-unselected-position construction of A86, and add the exact short values.

The 28 distinct signatures are confirmed at S5 by the checker. Reversal and complement of the score sends F to binom(n,2)-F(reverse w), preserving Q as the quadratic part because Q(w)+Q(reverse w)=binom(n-1,2). All narrow correction tables remain narrow under reversal; the additional (n-1) is a linear narrow statistic. Reversal-complement therefore gives the left interval classification and preserves positivity here: it exchanges the right-insertion description for a left-insertion description with base score complement and digit m-D. The complemented G is Q+(m-1)-H(reverse v); for M this is M, and for L_front it is Q+(m-1)[last pair ascent] (check reversal of first ascent). Both have explicit positive length-three expressions; m-D is another rank code. The exact S5 signature sets are disjoint, giving 56 long functions in their union.

Reproduction:
* python3 sims/conditional_narrow_mak14.py: ranks/gauges, 24-equation translated code census, 28+28 distinct and disjoint S5 signatures, literal identity (5) and Mahonian L_front through S8, all PASS.
* g++ -std=c++17 -O3 sims/conditional_base_mak14.cpp -o /tmp/base14; /tmp/base14: TOTAL 45146 27860 244360 3 2, the exact census above.
* lean sims/ConditionalMak14.lean: six ordinary kernel proofs for the bounded swap endpoint arithmetic, edge table, survivor telescope, E/R coefficient comparison and source/recurrence equality; only standard axioms propext, Quot.sound, Classical.choice as reported. The combinatorial history bridge, arbitrary-real affine chamber argument and exact finite enumerations are analytic/executable rather than fully formalized.

The actual unconditional Mahonian hypothesis does **not** imply the conditional interval law by any argument here. Existing examples such as M and Q+(n-1)[first<last] lie outside the conditional family. Establishing an unconditional restriction or a full finite census of the 34-dimensional narrow class remains the central open obligation. No original-problem count increment. 
