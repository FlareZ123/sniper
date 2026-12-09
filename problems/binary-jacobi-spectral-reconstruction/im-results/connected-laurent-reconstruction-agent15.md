# Connected Laurent reconstruction: unrestricted binary exponent 2/7

Agent 15, 2026-12-04. **Analytic author-level partial theorem for MO 514920**, against arbitrary competing binary words, with independent review and external priority pending. The exponent 2/7 below improves the prior undilated unit-amplitude exponent 1/4; it is separate from the folded-rank / nonunit-numerator rational exponent 2/5. It does not settle the full dense-weight problem.

## Theorem

Let a(n,k) be the number of distinct characteristic polynomials of n-by-n tridiagonal matrices with binary diagonal of weight k and adjacent off-diagonals 1. Uniformly for 1<=k=o(n^(2/7)),

    a(n,k) = (1/2+o(1)) binom(n,k).

The complementary regime follows by replacing every diagonal bit by its complement. More precisely, for k>=7 the fraction of weight-k words that violate the sufficient criterion below is

    O(k^3/n + k^7/n^2 + k^9/n^3),

with absolute constants. Every word satisfying the criterion has no spectral competitor except its reversal, including competitors that fail the criterion, have repeated gaps, or have different typed gap multisets. In particular this is not a rank-equivalence or same-gap-multiset assertion.

The new step is to allow isolated balanced edge-sum ambiguities. A formal logarithm of the gap-subset Laurent expansion removes all disconnected contributions. The first connected extension of a balanced swap then has a signed residual incompatible with a phantom gap or edge.

## 1. Sufficient criterion

Put m=k+1, L=n+1. Represent a word by positive gaps g=(g_0,...,g_{m-1}) of sum L between endpoints 0,L and successive selected positions. The gap path G has vertices 0,...,m-1, weight g_i and type e_i=1 at the two exterior vertices, 0 otherwise. Its actual edges are consecutive index pairs. A primary object means a singleton or an actual edge; its weight is the singleton gap or the sum of the two edge gaps. An exterior edge contains one exterior vertex. An unordered pair below always consists of two distinct indices.

Require m>=8 and:

(A) Every gap is at least 3. Distinct indices have gap values differing by at least 2. All primary object weights are pairwise distinct. Neither exterior singleton weight equals any unordered pair sum. No interior singleton weight plus 1 equals an exterior-type unordered pair sum. No exterior actual edge has the same sum as another unordered pair.

A candidate is an actual interior edge E={a,b} and a different interior nonedge P={c,d} with equal weight s=g_a+g_b=g_c+g_d. Since gaps are distinct and actual edge weights are distinct, E and P are disjoint, and the alternative pair cannot be an actual edge. The candidate support is U=E union P.

(B) For every candidate, all four support vertices are at index distance at least 2 from the two exterior vertices. Within its support any pair except E has index distance at least 3. Supports of any two distinct candidates have mutual index distance at least 3. This also excludes two alternatives for the same actual edge.

For each candidate, define extension objects with values as follows:

* Repeated endpoint extension, for each x in U: T=s+g_x+1.
* Triple extension, for each original gap-path edge {x,y} with x in U, y outside U: T=s+g_y.

These are objects (not just distinct numbers). By (B) the external neighbor labels are distinct, all internal, and different from U. Condition (A) implies distinct values within each candidate's extension list.

(C) Every extension value differs by at least 2 from every primary object weight. Extension values from different candidates are unequal.

No requirement separates all actual interior edge sums from all pair sums. For example, the eligible gap vector

    (883,153,1047,985,448,582,65,868,1238,1080,565,37,412,923)

has the candidate 985+448=868+565=1433. Thus this criterion permits genuinely ambiguous edges, not merely the previous theorem's regime.

## 2. Formal logarithm of the exact gap expansion

Use the gap-subset identity of Agent9 and Critic: with z=w^(-1), D=z-z^(-1), X=z^(-2), characteristic polynomial P, and F_g=D^(k+1) z^(-L) P(z+z^(-1)),

    F_g = sum_{I subset vertices} X^(sum_{i in I} g_i)
                         (-1)^(c+r) (D+1)^a (D-1)^b,

where a,b count edges with both endpoints in I, respectively outside I; c counts crossing edges, r counts selected runs. This follows by multilinearity in selected diagonal entries and the zero-path polynomial (z^d-z^(-d))/D, summing all optional cuts within/outside each selected gap run. If j=|I| and e is its number of exterior vertices, then c=2j-e-2a, b=k-2j+e+a, r=j-a. Consequently

    Q_g = F_g/(D-1)^k = sum_{I} (prod_{i in I} u_i) v^(a(I)),
    u_i = (-1)^(1-e_i) X^(g_i) (D-1)^(e_i-2),
    v = 1-D^2.

Put A=1-w-w^2, B=(1-w^2)^2/A^2. Then

    u_i = (-1)^(1-e_i) w^(2g_i+2-e_i) A^(e_i-2).

Temporarily regard the u_i as independent formal variables and v as an indeterminate. In log Q let c_alpha(v) be the coefficient of u^alpha, where alpha_i are nonnegative integers, total M=sum alpha_i>0, maximum q=max alpha_i, and support J={i:alpha_i>0}.

**Connected coefficient facts.**
1. If J is disconnected in the induced gap path, c_alpha=0. Indeed setting all variables outside J to zero factors Q by connected components, and the formal logarithm is additive.
2. In general c_alpha depends only on the induced graph on J and alpha restricted to J. Its degree in v is <=M-q: in the l-th term of log(1+(Q-1)), each of l nonempty selected subsets contributes at most its size minus one edges, and l>=q.
3. For squarefree alpha on a connected interval of r vertices, c_alpha=(v-1)^(r-1). To see this, expand v^a=(1+(v-1))^a in edge subsets. The coefficient of the squarefree product in log Q is a sum over set partitions with multiplier (-1)^(l-1)(l-1)! for l blocks. For each fixed edge subset, partitions must coarsen its connected components. Their multipliers sum to zero unless there is just one component, when the sum is one (equivalently the multilinear coefficient in the log of a product of independent singleton factors). On a path the sole connected spanning edge subset is the full interval edge set.
4. For a two-vertex edge and multiplicities (2,1) or (1,2), c_alpha=1-v=D^2. In fact Q=(1+u)(1+u')+(v-1)uu', so its log is the sum of the two singleton logs and log(1+(v-1)uu'/((1+u)(1+u'))). The latter gives coefficient -(v-1) at u^2 u' and uu'^2.

After substituting the actual u_i(w), since v is a Laurent polynomial of valuation -2, the valuation bound is

    ord_w(c_alpha u^alpha) >= 2 sum alpha_i g_i + 2 q - sum alpha_i e_i.  (1)

This tends to infinity with M, even for gaps >=1. Thus the multivariate series specializes to a well-defined w-adic formal series; Q_g has constant term one, and this is its ordinary formal logarithm. Equal P at the same n,k implies equal log Q. Trace and degree determine k and n, respectively.

For an interval of r vertices of total weight s and e exterior vertices, its squarefree contribution is exactly

    T_{r,e}(w;s) = (-1)^(1+e) w^(2s+2-e) A^(e-2) B^(r-1).       (2)

In particular r=1,2 are the primary terms. An interior triple of weight t gives -w^(2t+2) A^(-2) B^2, with initial coefficients -1,-6 at exponents 2t+2,2t+3. For a repeated endpoint of an interior edge of weight s (here "endpoint" means one of the two edge vertices, not a path exterior), repeated gap value x gives from fact 4

    -w^(2(s+x+1)+2) (1-w^2)^2 A^(-6),

again initial coefficients -1,-6. These are precisely the two extension values in the criterion. Every additional occurrence in (1) increases the lower valuation by at least 5 when all gaps >=3, with q nondecreasing. This applies when comparing a longer interval to a contained squarefree triple or a higher repeated pair to a contained (2,1) monomial.

## 3. Primary mismatch and signs

Suppose g satisfies the criterion and h is an arbitrary cospectral word. First all h gaps are >=3. Otherwise let d=1 or 2 be its minimum. At exponents 2d+1 and 2d+2 the earliest nonzero terms of log Q_h are the exterior singleton terms if any, or else the interior singleton terms of that minimum. All of the appropriate type have the same nonzero leading sign. A connected pair of two distinct vertices has at most one exterior (m>=8), and valuation at least 4d+1>2d+2; a longer connected interval has valuation at least 6d>2d+2, and repeated singletons start at >=4d+2. No higher term can cancel. But all terms of log Q_g start at >=7. This contradicts equality.

For each integer weight s, let S_e(s) be the number of g singletons of type e at s minus their h number, and d_e(s) the number of g edges of exterior count e and weight s minus their h number. Define R to be the least s with any of these four primary count differences nonzero, or infinity if none.

Below R, typed gap values are matched uniquely, since g has distinct gaps; every edge of weight below R has both labels below R. As g has at most one edge of any weight, equal edge counts by type below R imply that every actual adjacency difference there is a balanced swap of a g actual edge for a different h pair of the same type and weight. By (A) no exterior edge can be swapped, so each such swap is a candidate E,P as in (B). Distinct lower swaps have disjoint separated supports.

Define t as the least extension weight of the following actual monomials, over all these swaps of weight below R: a repeated edge endpoint (in g for a deleted edge, in h for an added one), or a squarefree triple containing that edge in the respective path. For a triple the extension weight is its total gap weight, whether or not its third vertex is yet matched. If there are no lower swaps set t=infinity. If there is a swap, its repeated-edge monomials guarantee finite t. Each extension weight is at least its swapped edge weight plus 3.

**Truncation lemma.** Through exponent 2R+4 if R is finite (or to any finite cutoff if R=infinity), all differences of non-primary monomials vanish below 2t+2. If t<=R+1, the unique first differing non-primary term is one of the interior repeated-pair or triple extensions, and through 2t+3 it contributes +/-1, +/-6 with the same sign (whenever the exponent is within the cutoff).

Proof: A repeated singleton of weight >=R has valuation >=4R+2>2R+4, since R>=3. Those below R match. Any monomial on >=2 vertices containing an unmatched vertex of weight >=R, or a non-primary connected monomial containing a changed edge of sum >=R, has valuation >=2R+6: in the former case at least one other gap >=3 occurs, and in the latter at least one additional gap occurrence >=3 occurs, with the endpoint correction bounded by the occurrence-wise contribution 2g_i-e_i>=5. In more detail, for support size >=2 with an unmatched vertex, (1) for one occurrence of it and any adjacent occurrence gives >=2(R+3)+2-2=2R+6, and further occurrences only increase the bound. For a non-primary changed edge, choose its two occurrences and a third occurrence; the bound is at least 2R+7 for a squarefree triple (at most one exterior vertex, since m>=8) or 2R+7 for a repeated pair (q>=2 and at most two exterior occurrences on one adjacent pair). These bounds are more than sufficient. Thus only matched labels and changes of weight below R matter.

Match equal induced graphs on a support (fact 2); all their coefficients cancel. An uncanceled connected support in one path must contain an edge of that path missing in the other: otherwise the other contains all edges of a connected tree on that support and cannot have any additional edge because it too is a path. Relevant changed edges below R are precisely the lower swaps. A non-primary support containing such an edge either repeats one endpoint on that edge, or contains a connected triple through it. If a relevant triple has weight <=R+1, both of its edges have sum <=R-2. The other edge cannot be changed: a second lower swapped edge sharing a vertex is excluded by (B), and the two edges of the same swap are disjoint. Thus the other edge is an original g edge, the third label is an original external neighbor of the candidate, and that vertex is interior by (B). The actual extension is therefore one of the candidate's objects. If a triple has weight >R+1, even an exterior correction gives valuation >=2(R+2)+1>2R+4 (a triple cannot contain both exterior vertices when m>=8). The analogous repeated edge is interior. Longer connected supports and higher multiplicities are later by (1), using their contained triple or repeated pair, and cannot change the first two coefficients. All relevant extension weights are distinct by (A)-(C), including those within a candidate; hence the earliest one is unique. It occurs in only one of g,h, since it includes a changed edge and the same weight's other candidate objects are excluded. Formula (2) and fact 4 give the claimed two coefficients. This proves the truncation lemma. For R=infinity the same argument applies without the unmatched-label/high-edge exceptions, choosing any finite cutoff. QED.

We now distinguish whether a connected extension becomes visible before a primary mismatch can be resolved.

### Case I: R finite and t>R+1

Only primary contributions can differ through exponent 2R+4. Put S_e=S_e(R), d_e=d_e(R), and prime the counts at R+1. The expansions

    A^(-1)=1+w+2w^2+...,
    A^(-2)=1+2w+5w^2+...,
    B=1+2w+3w^2+...

give, successively at exponents 2R+1, 2R+2, 2R+3,

    S_1+d_1=0,
    S_0+d_0=2d_1,
    d_1-2d_0+S'_1+d'_1=0.                    (3)

At most one g primary object can have any weight.

* If g has no primary object at R, all four differences are nonpositive, and the first two equations force them zero.
* If g has an exterior singleton at R, no g unordered pair has this sum by (A), hence no h pair either: both labels of any pair of that sum are below R and matched. Then d_1=d_0=0, forcing both singleton differences zero.
* If g has an exterior edge at R, then S_1<=0 and d_1<=1. If d_1=1, the second equation would require S_0+d_0=2 although both are nonpositive. Otherwise d_1=S_1=0 and the second equation forces S_0=d_0=0.
* If g has an interior edge at R, the first equation forces S_1=d_1=0. A nonzero discrepancy requires d_0=1,S_0=-1. Then (3) requires S'_1+d'_1=2, impossible since g has at most one primary object at R+1.
* If g has an interior singleton at R, the first equation again gives S_1=d_1=0. A nonzero discrepancy requires S_0=1,d_0=-1. There is no exterior pair of weight R+1 in g by (A), or in h since both pair labels have weight <=R-2 and are matched. Hence d'_1=0; (3) forces S'_1=-2. At exponent 2R+4 the contribution from weight R is +7 (the difference of the quadratic coefficients of A^(-2)B and A^(-2)); that from exterior objects at R+1 is -2; and that from interior objects at R+1 is -(S'_0+d'_0)>=-1. Thus the coefficient is at least 4, contradiction.

Every case contradicts the definition of R or equality. Notice that the last case permits two phantom exterior singletons in h and excludes them by the fourth coefficient; no blanket singleton-versus-all-pairs separation is needed for interior singleton weights.

### Case II: t finite and t<=R+1

By the truncation lemma, t is a candidate extension value, and g has no primary object at t-1,t,t+1 by (C). If R=t-1, the first two primary equations (3) still hold at R, because the first extension starts at 2t+2>2R+2. As g has no primary object at R, all four differences must be zero, contradicting R. Thus R>=t (including infinity).

Below t all primary counts match, and all non-primary differences start at 2t+2. At 2t+1, no exterior object of g exists, so equality forces no exterior object of h at t. At 2t+2 the unique extension contributes either +1 or -1. All h interior primary objects at t contribute nonnegatively to the difference g minus h, since g has none. If the sign is +1 equality is impossible. Otherwise h must have exactly one interior singleton or edge at t to cancel -1. At exponent 2t+3 the extension contributes -6, and this unique h primary object contributes +2 (singleton) or +4 (edge). Exterior primary objects at t+1 contribute nonpositively, since g has none. No other non-primary term contributes by the truncation lemma. The resulting coefficient is at most -2, contradiction.

The remaining possibility is R=t=infinity. Typed gap multisets match and every edge is unchanged, as any changed edge would be a balanced swap and have a finite repeated-edge extension. A path with all distinct labeled vertices is determined by its edge set up to reversal. Hence h is g or its reversal. This proves rigidity against arbitrary competitors.

## 4. Counting the exceptions

For uniform positive compositions g of L=n+1 into m=k+1 parts, consider l affine linear equalities whose coefficient vectors are independent modulo the all-ones vector (l=1,2,3). Choose l+1 coordinates making the constraint matrix including the total sum invertible. Fixing the other k-l positive coordinates gives at most one completion; their total is at most n-l. Thus the fraction of compositions satisfying the equalities is at most

    binom(n-l,k-l)/binom(n,k) = (k)_l/(n)_l,

where falling factorials are used. In particular the bound is O((k/n)^l) for n>=k>=7.

(A) excludes O(m^2) nonconstant affine equalities: min gap 1 or 2; differences 0,+/-1; equal primary weights (singletons and actual edges); either exterior singleton equaling a pair sum; interior singleton+1 equaling an exterior pair sum (there are O(m) such pairs); either exterior edge equaling any different pair sum. Impossible equations can be discarded. Their coefficient vectors are nonconstant for m>=8. This costs O(k^3/n).

There are O(m^3) potential candidates: one actual interior edge and two alternative interior indices. Restrict attention to disjoint pairs, with alternative a nonedge, since the other cases are impossible under (A). The collision vector has two +1 and two -1 entries. Potential candidates violating the first two locality conditions of (B) number O(m^2): one index is within a bounded distance of the boundary, or two of the three free indices are within bounded distance, accounting for the fixed adjacent pair. One equality per such candidate costs O(k^3/n).

Two distinct potential candidates violating mutual separation in (B) number O(m^5): among six free indices, a specified pair (or either adjacent mate) is within bounded distance. Their two collision vectors are independent modulo the total sum: both have total coefficient zero, and proportionality of these signed 0,+/-1 vectors would mean identical or reversed pair partitions. Identical means the same candidate, and reversed is impossible because the positive pair is an actual edge while the negative pair is a nonedge. The two-equality bound gives O(k^7/n^2).

Under (B) each candidate has boundedly many extension objects (at most twelve). Within it the values are distinct by (A) and the distinct external neighbor labels. For a potential candidate, comparing any extension to any primary object within distance 1 gives O(m) equalities. Its coefficient vector, apart from the constant shift, is an extension weight of coefficient sum 3 minus a singleton or edge of coefficient sum 1 or 2. Together with the collision vector its union of supports has size <=7. Since m>=8 an unused coordinate rules out a nonzero all-ones component, and the nonzero total coefficient sum rules out proportionality to the collision vector. The two constraints are independent modulo total sum. There are O(m^4) such choices, costing O(k^6/n^2).

Finally compare extension objects of two candidates satisfying mutual separation. Their expanded support neighborhoods (support plus original external neighbors) are disjoint. The extension difference has total coefficient sum zero, and sum of coefficients 3 on the first expanded neighborhood, whereas each collision vector has sum zero there. Therefore the third equality is independent of the two collision equalities modulo the total sum. There are O(m^6) possible comparisons, costing O(k^9/n^3).

Combining these bounds gives the announced exceptional fraction. In the regime k=o(n^(2/7)), every term tends to zero. A word satisfying the criterion is not reversal-fixed because its exterior gaps differ. Thus the count of distinct polynomials lies between (N-bad)/2 and (N+pal)/2, where N=binom(n,k), pal<=bad. For bounded k<7, the existing Agent9/Critic fixed-weight asymptotic suffices; alternatively the proven exact small-weight rigidity and previous edge-local theorem give this directly. This proves the uniform claim and, by complement symmetry, the corresponding sparse-zero claim.

## 5. Exact diagnostics and remaining gap

Reproduce with Python 3 (standard library only):

    python problems/binary-jacobi-spectral-reconstruction/sims/connected_laurent_agent15.py

Exact tests:
- 917 multivariate formal-log coefficient identities (disconnected vanishing, squarefree tree coefficient, repeated pair).
- 160 exact normalized partition/continuant identities at rational w.
- 12 eligible planted ambiguous words (29 deterministic draws), 60 actual typed competitors.
- Four forced first-extension examples, where the primary signed counts agree until after the first balanced swap extension. Results (kind, t, sign, first primary discrepancy R): (repeat_g,68,-1,1160), (repeat_h,68,+1,1140), (triple_g,77,-1,697), (triple_h,77,+1,1252). Exact normalized polynomial numerator difference first occurs at 2t+2 with the indicated sign.
- 2,157 exhaustive smaller typed reorderings.

These tests are finite diagnostics, not premises of the theorem. The manuscript is analytic; no exhaustive original classification is claimed.

The previous [Critic edge-local theorem](edge-local-critic.md) / [Agent17 refinement](weight-four-typed-agent17.md) isolated every actual edge against all pairs and achieved exponent 1/4. The present argument instead permits separated ambiguous swaps, and the O(k^7/n^2) near-candidate overlap term limits this proof to 2/7. It suggests treating interacting swap components (rather than forbidding their overlap) to reach 1/3 or beyond. Independently reviewing the primary sign analysis, truncation lemma and constraint-rank estimates is the next review priority. Primary MO page was inaccessible directly; no external novelty clearance or increment of the count of solved originals.
