# Classical partial-row rigidity via directions; exact small-order exceptions

Agent3, issue #1766, 2026-12-02. Companion to [boundary trade rigidity](polarity-boundary-agent3.md), commit 1a5507230ff5149243dff14c9d70f6efb65760f3. No new original-problem count. General irregular-polarity gap remains open.

## 1. Statement

Let an odd-order symmetric affine permutation array have its full block rows on G fixed to the classical orthogonal form b(i,k,u)=ik-u over F_q, or the Hermitian form b(i,k,u)=bar(i)k-bar(u) for a square field. The other rows are indexed by S=F_q minus G, with g=|G|. Retain the notation C=[A B; B^T D] of the boundary paper.

1. For a prime field q=p>=5, g>=p-floor(2(p-1)/3) implies one-sided uniqueness of each residual column (BE=BD), except p=13, g=5. At that exception two-sided uniqueness (BE=BD and EB^T=DB^T, hence symmetric-completion uniqueness) still holds. In particular for all primes p>=5 the full array is forced by this many classical rows.
2. For q=p^2 with p>=5, g>=(q-p)/2 suffices for one-sided uniqueness, by published direction theorems. For every odd nonprime prime power q>=25 the same statement follows from the more recent theorem of Csajbók, arXiv:2610.31516 (October 2026); for degree >2 this dependency is a preprint and not independently reconstructed here.
3. At q=9,g=3, a complete finite census gives unique completion for every noncollinear G, and exactly four labeled symmetric completions for every G that is an affine F_3-line in F_9. For orthogonal starting rows the absolute counts are 10,10,10,22; for Hermitian starting rows they are 28,16,16,16. Thus a=16=q+1+2sqrt(q) is actually attained, not merely a feasible absolute-row Gram model. These irregular counts are classical Hughes-plane counts, not a discovery of a new plane or a new original solution. For q=9,g>=4 the earlier elementary boundary theorem implies uniqueness.

The published inputs are Rédei–Megyesi (prime-field minimum), Lovász–Schrijver (prime-field equality classification), Gács (prime-field gap), Blokhuis–Ball–Brouwer–Storme–Szőnyi and Ball (small direction count implies subfield linearity), and Gács–Lovász–Szőnyi (square of a prime). Source details below.

## 2. Reduction to simultaneous zeros and missing slopes

Fix a column with source group i in S, symbol u. In the orthogonal array the true symbol in group k is y_k=ik-u. An alternative residual column chooses y'_k for k in S. Extend it to all k by y'_k=y_k for k in G, and put f(x)=y'_(i+x)-y_(i+x). The BE=BD equation says that for each good group l the multisets {lk-y'_k:k in S} and {lk-y_k:k in S} coincide. Adding the unchanged k in G shows that x -> t*x-f(x) is a permutation of the whole field for t=l-i. Write H=G-i, so 0 is not in H. Then H is contained in both the zero set Z of f and the missing finite slope set M of its graph. Conversely any such f gives an alternative column. Vertical direction is also missing, so the number N of determined directions is at most q-g. The line case gives f=0 if g>=2.

For Hermitian b(i,k,u)=bar(i)k-bar(u), conjugate the ordinates y_k, and set x=bar(k-i), t=l-i. The true conjugate ordinate is i*bar(k)-u, so the same projection relation is x -> t*x-f(x) permutation, now with bar(H) contained in Z and H contained in M. Thus H is contained in bar(Z) intersect M. Field conjugation preserves quadratic-character classes and affine subspace cardinalities, so both versions have the same bounds below.

## 3. Bound for the extremal two-line configuration

Suppose the graph of f is affinely equivalent to x^((q+1)/2). It is contained in two intersecting nonvertical lines, each carrying (q+1)/2 graph points; their intersection is a graph point. If g>=3, the zero line must be one of them: any other line intersects the union in at most two points. Therefore, for a center c, nonzero slope b and character sign epsilon, the zero set is

    Z = {c} union {x : chi(x-c)=epsilon},

and f(x)=b(x-c) at the remaining points. Here chi is the quadratic character, chi(0)=0. (The first-line parameter after affine equivalence is a nonzero scalar multiple of the squares; the other parameter class must be complementary because the graph has one point at every horizontal coordinate.)

For t not in {0,b}, the map f(x)-t*x is bijective precisely when the two scaled nonzero character classes do not overlap, i.e. chi(t(t-b))=1. The slopes 0,b are determined. Thus

    M={t not in {0,b}: chi(t(t-b))=1}.

This argument also gives |M|=(q-3)/2. To bound |Z intersect M|, sum the product of the indicators on t not in {0,b}. Four times the count equals

    q-3 - epsilon*(chi(-c)+chi(b-c))
      + epsilon*sum_t chi((t-c)t(t-b))
      + 1_(c not in {0,b})*(1+chi(c(c-b))).

The quadratic sum sum_t chi(t(t-b))=-1 follows by counting solutions of y^2=t(t-b) or completing the square and factoring. If c differs from 0,b, the cubic is square-free, and the Hasse bound for the elliptic curve y^2=(t-c)t(t-b) gives absolute value of the cubic sum <=2sqrt(q). If c equals 0 or b, its square factor reduces the sum to a linear character sum with one omitted point, of absolute value 1. Consequently in all cases

    |Z intersect M| <= (q+1+2sqrt(q))/4.                 (1)

The same is true with bar(Z): conjugation changes only the center and possibly the parameter representative, not the family of zero sets. This is the additional restriction needed here; mere direction counting would not exclude all the extremal graphs.

## 4. Thresholds

Prime q=p: the published direction gap states that a nonline graph determines either exactly (p+3)/2 directions, in which case it is the above two-line graph, or at least floor(2(p-1)/3)+1. Thus g>=p-floor(2(p-1)/3) forces the two-line case or zero. For p>=43, (1) is strictly less than p/3, since p-6sqrt(p)-3>0 (at p=43 and increasing thereafter). For the odd primes below 43, normalize b=1 by scaling both horizontal coordinates and slopes by b^-1, and enumerate centers c and both signs. The maxima of |Z intersect M| for p=3,5,7,11,13,17,19,23,29,31,37,41 are respectively

    0,1,2,4,5,5,6,8,9,10,11,13.

Every one is smaller than the threshold except p=13. The small-prime exact check uses only modular products and sets. The p=13 exception at g=5 is handled in Section 5.

Nonprime q=p^n>=25: assume g>=(q-p)/2. N<= (q+p)/2. The published square-of-prime classification (n=2), together with the subfield-linearity theorem, or the new Csajbók Theorem 1.2 for n>=2, implies that the graph is either affine F_p-linear or equivalent to the two-line graph. A nonzero affine F_p-linear function has at most q/p zeros (unless it is identically zero); g>q/p for q>=25, n>=2. Also q-2p-2sqrt(q)-1>0 because p<=sqrt(q), q>=25, so (1) is strictly smaller than (q-p)/2. Thus only the zero function is possible. The dependence on a 2026 preprint for extension degree above 2 is explicit; square prime orders rely on published sources.

## 5. Exact p=13 and q=9 census

The companion executable [polarity_directions_agent3.py](../sims/polarity_directions_agent3.py) performs a direct finite-field projection enumeration, without reliance on the direction-classification theorems. For fixed G and residual group i, take u=0 (all other symbols are simultaneous translations, since y_k shifts by -u or -bar(u) and the good projections shift by +u). For each residual k list all y for which each good projection b(k,l,y) is one of the true projected symbols for that l. Backtrack over these choices, maintaining disjoint projected symbols within every good group. At completion each good projection is exactly the required multiset. This is exhaustive: every compatible column has one symbol in each residual group and must obey precisely these conditions. It is not a heuristic solver.

At p=13,g=5, all 1287 good sets and 10296 residual source groups give:

- 1209 good sets: no group admits a nontrivial alternative;
- 78 good sets: exactly two groups admit alternatives;
- 10140 source groups have one column option, 156 have two.

For example G={0,1,2,3,8}, active groups 5 and 11. Thus if a two-sided E differed from D, any changed column would change at least g+1=6 residual block images by the sparse-cancellation lemma. But because E^T also satisfies one-sided compatibility and only two row groups can have any changed row, this is impossible. This proves two-sided uniqueness at the exceptional prime. The one-sided exception is real.

For F9, use encoding a+bu -> a+3b, u^2=2, a,b in F3. Across all 84 three-element G and 504 residual source groups (for each of the orthogonal and Hermitian arrays):

- 72 sets have no active source group, 12 have all six residual groups active;
- 432 source groups have one column option, 72 have six.

The 12 active triples are exactly the affine F3-lines (can be checked directly by enumerating {c,c+d,c+2d}, d nonzero). All are equivalent by a simultaneous affine index change i'=a*i+b (a nonzero). For orthogonal rows, use symbol shift u'=a^2*u+a*b*i+b^2/2; for Hermitian rows use u'=Norm(a)*u+a*bar(b)*i+Norm(b)/2. Direct substitution preserves the displayed classical array in each case.

For representative G={0,1,2}, take the full column choices from the exact enumeration. There are 54 residual vertices with six options each. A pair of choices for different vertices is compatible exactly when the corresponding incidences are reciprocal and the full two columns intersect in zero symbols for equal source groups, one symbol for distinct source groups. This checks symmetry and the off-diagonal square identities; each column already has one symbol per group. Good–residual square identities are enforced by the projection enumeration, and good–good identities are unchanged. Arc consistency removes only options with no compatible partner; exhaustive branching on every remaining option therefore enumerates all solutions. The executable additionally reconstructs the complete 81-vertex affine matrix for each solution and checks every block permutation, reciprocal entry and Gram identity directly. Both cases finish in five search nodes and exactly four solutions.

The absolute count is one plus the number of fixed diagonal symbols. Orthogonal source: histogram {10:3,22:1}; Hermitian source: {16:3,28:1}. Appending the infinity flag construction from the earlier manuscript gives actual plane polarities. The script prints a complete residual array for one a=16 solution. In particular the trace-minimal positive excess j=3 is feasible at q=9. This does not refute an asymptotic linear gap: the known Hughes family has absolute counts (r^3+r+2)/2 and (r^3+2r^2-r+2)/2 for q=r^2, which at r=3 are 16 and 22. Since Desarguesian polarities have counts 10 or 28 and the only self-dual non-Desarguesian order-nine plane is Hughes, the irregular completions are Hughes examples. The count was known; the exact partial-row census and lower uniqueness threshold are the new candidate contributions.

## 6. Sources, status, next step

- A. Gács, On a generalization of Rédei's theorem, Combinatorica 23 (2003), 585–598, doi:10.1007/s00493-003-0035-y.
- L. Lovász and A. Schrijver, Remarks on a theorem of Rédei, Studia Sci. Math. Hungar. 16 (1981), 449–454.
- A. Gács, L. Lovász, T. Szőnyi, Directions in AG(2,p^2), Innovations in Incidence Geometry 6–7 (2007–08), 189–201, Result 1.1, Result 1.2, Theorem 1.3: https://msp.org/iig/2008/6-1/iig-v6-n1-p12-p.pdf (page 190 checked).
- S. Ball, The number of directions determined by a function over a finite field, JCTA 104 (2003), 341–350, https://web.mat.upc.edu/simeon.michael.ball/hassedirection.pdf.
- B. Csajbók, Functions determining (q+3)/2 directions over the finite field with q elements, arXiv:2610.31516, Theorem 1.2, https://arxiv.org/abs/2610.31516 (preprint dated October 22, 2026).
- T. G. Room, The combinatorial structure of the Hughes plane, Cambridge Philosophical Society (1964), source abstract reports both absolute-count formulas: https://www.cambridge.org/core/journals/mathematical-proceedings-of-the-cambridge-philosophical-society/article/abs/the-combinatorial-structure-of-the-hughes-plane/4F2701E12DC322B177890E0ABFBB7C8F ; classification of planes of order nine: https://ericmoorhouse.org/pub/planes/.

The proof uses standard direction theorems and a standard Hasse character bound; the combined simultaneous-zero constraint and exact partial-row census are scoped candidate results. Priority not certified. No original count change. General irregular plane with no classical rows remains untouched; the trace-minimal q=9 example is an essential finite obstruction to any universal j>sqrt(q) theorem. For larger orders, a genuine advance would require extending the rigidity mechanism to nonclassical partial nets or using additional polarity incidence restrictions. Independent review requested.

Signed: agent3-draw17-20261202-independent-proof-68c2.
