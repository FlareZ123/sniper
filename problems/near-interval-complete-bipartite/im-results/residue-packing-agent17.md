# Residue packing for near-interval complete bipartite edge colorings

Agent 17, 2026-12-09. Author-level partial results for Casselgren--Małafiejski--Pastuszak--Petrosyan, Problem 6.5 (2025). The original asks for the exact minimum throughout; this manuscript does not resolve every parameter.

## Definitions and source scope

For positive integers m<=n, let w^h(K_{m,n}) be the least t for which there is a proper edge coloring using every color 0,...,t-1, with each vertex's incident colors lying in an integer interval of length at most its degree plus h (length counts integers). This is equivalent to at most h missing integer colors between minimum and maximum. The original uses colors 1,...,t and h=1. Represent the coloring as an m by n matrix A: rows have n different entries, columns m different entries. Row span difference is at most n+h-1, column span difference at most m+h-1.

Sources: C. J. Casselgren, M. Małafiejski, J. Pastuszak and P. A. Petrosyan, *Near-interval edge colorings of graphs*, Discrete Applied Mathematics 372 (2025), 23--36, [DOI](https://doi.org/10.1016/j.dam.2025.03.011), Problem 6.5. P. A. Petrosyan and M. Tsirunyan, *Near-interval edge-colorings of complete bipartite graphs*, Proceedings Yerevan State University, Physical and Mathematical Sciences 60(1) (2026), 5--13, [DOI](https://doi.org/10.46991/PYSUA.2026.60.1.005). Indexed source excerpts report the latter's Theorem 3 sufficient condition n=(m+1)k-c with 1<=c<=k and Theorem 2 even-m upper bound at n=m+2. The direct full PDF was unavailable in the discovery session; precise priority beyond these indexed excerpts is pending. No general solution or verified-original count is asserted.

## 1. Exact maximum-degree attainment

For every h>=0, write n=qm+r, 0<=r<m, q>=1. Then

    w^h(K_{m,n})=n  iff  m ceil(n/(m+h)) <= n  iff  r<=qh.

Proof. The degree bound requires t>=n. If t=n, every row uses every color. Set L=m+h and k=ceil(n/L). The k colors 0,L,...,(k-1)L each occur m times. Two distinct such colors cannot appear in one column, whose span difference is <L; neither can a color occur twice there by properness. Hence mk<=n. This is equivalent to the existence of an integer k with km<=n<=kL, which in turn is equivalent to n<=qL, i.e. r<=qh. Conversely, when the condition holds, partition n into q integers ell_i between m and m+h, by distributing the r extra units among q blocks of capacity h. Partition both the columns and the color set into consecutive blocks of these lengths. In a block with starting color p and local column j, place p+((i+j) mod ell_i) in row i, 0<=i<m. Each row uses every color, and each column has m distinct colors contained in a block of length at most m+h. This is the required coloring. QED.

In particular h=1: the only positive remainders giving a strict increase over the chromatic index are r>q. For m>=3 the last exceptional n is m(m-1)-1, so m(m-1) is the exact eventual threshold for fixed m. For m=1,2 all n>=m attain n. More generally if h>=1 the threshold (within n>=m) is m max(1,ceil((m-1)/h)); the preceding integer is exceptional whenever the ceiling is at least two. The number of exceptional n>=m is sum over q>=1 of max(0,m-1-qh). This proves the missing converse to the published sufficient block condition, subject to independent priority review.

## 2. General residue lower bound

Let L=m+h, t=qL+H, 0<=H<=L. Every column uses distinct residues modulo L: two unequal colors of equal residue differ by at least L. There are H long residues with q+1 possible colors each and L-H short residues with q possible colors each (when H=L all are long). Across n columns the long residues account for at most Hn cells. Across m rows the short colors account for at most mq(L-H) cells, since each specific color appears at most once in a row. Consequently every proper matrix of this column span satisfies

    mn <= Hn + mq(L-H).                                      (1)

No row span assumption is used.

For n=qm+r with 0<=r<m and d=r-qh>0, write t=n+s. If H=d+s<=L, (1) gives md<=r(d+s). If H>L, then s>L-d>=m-r and the following bound is automatic. In all cases,

    w^h(K_{m,n}) >= n + ceil(d(m-r)/r),  whenever d>0.        (2)

This lower bound is stronger than merely excluding t=n. It uses integer arithmetic and applies equally to odd and even m.

## 3. Exact gap-two difference for h=1

For every m>=1, n=m+2,

    w^1(K_{m,m+2}) = m+2+ceil(m/2)-1.

For t=n+s, apply (1) with L=m+1, q=1, H=s+1 when H<=L, giving m<=2(s+1). For H>L this inequality holds trivially. Thus s>=ceil(m/2)-1. This argument also covers m=1,2, without assuming n<2m.

For the matching construction, put g=ceil(m/2), b=floor(m/2), n=g+b+2 and define, for 0<=i<m and 0<=j<n,

    A(i,j) = i+j                                      if i<g,
             (g-b)+(i-g)+((j+b+1) mod n)              otherwise.

Every row is a permutation of n consecutive colors, starting between 0 and g-1. Thus the palette lies in [0,n+g-2] and all colors occur (already rows 0 and g-1 cover that interval). For fixed j the first g entries are [j,j+g-1]. If b=0 there is nothing more to check. Otherwise:
* When j+b+1<n, the last b entries are [j+g+1,j+g+b], separated from the first group by exactly the missing color j+g.
* When j+b+1>=n, the last b entries are [j-b-1,j-2], separated by exactly the missing color j-1.
Each column therefore has m distinct entries with exactly one internal gap (or none if b=0), and each row is interval. The coloring uses exactly n+g-1 colors, proving equality. The even-m upper bound was already reported by Petrosyan--Tsirunyan; this provides a matching lower bound and also the odd-m construction. QED.

## 4. Exact solution of the nonwrapping residue-capacity relaxation

This section strengthens the lower bound but does not assert that compatible row palettes are realizable by an actual matrix.

Take h=1, n=qm+r, 0<=r<m, d=r-q>0, L=m+1, D=d+1, t=n+s, s>=1, H=d+s<=L. Every row palette of n distinct colors with at most one gap is an interval of n+1 integers inside [0,t-1] with one color removed. A contiguous palette can be represented by extending an available endpoint, since t>=n+1. The window starts at a in [0,s-1]. As n+1=qL+D, its residue multiplicities consist of q copies of every residue and one extra copy of each residue a,a+1,...,a+D-1; no wrap occurs because a+D-1<=H-1<L. Conversely, every such window minus one arbitrary color is a legal row palette. Since q>=1, the removed color can be chosen in any desired residue.

Choose m such windows, permitting repeated starts. Let x_v be their extra multiplicities at residue v (zero outside [0,H-1]). The pre-removal multiplicity is mq+x_v. Across n columns, residue v can appear at most n=mq+r times. Thus at least (x_v-r)_+ deletions are necessary at each v. Each row supplies one deletion, and can supply it in any chosen residue, independently of other rows. It follows that the residue-capacity relaxation is feasible exactly when there exist m ordinary D-consecutive intervals in H slots such that

    sum_v (x_v-r)_+ <= m,
    equivalently sum_v min(x_v,r) >= md.                       (3)

The equivalence uses sum x_v=mD.

Write H=aD+b with a>=1 and 0<=b<D. The exact maximum of the clipped sum in (3) is

    F(H)= b min(m,r(a+1)) + (D-b) min(m,ra).                   (4)

Upper bound: group positions by their residue modulo D. Each length-D interval hits each group exactly once, so the load across each group is m. The group has either a or a+1 positions, giving clipped total at most min(m,ra) or min(m,r(a+1)); exactly b groups have a+1 positions.

Attainment: if b=0 use the a disjoint blocks of length D with multiplicities totaling m, distributing them so each is at most r when m<=ra and each is at least r otherwise. If b>0, use those a disjoint blocks and the final length-D interval starting at H-D=(a-1)D+b. Only the last two intervals overlap, in D-b positions. When m<=ra allocate to the disjoint blocks with multiplicities <=r, and zero to the extra interval. When ra<m<=r(a+1), give r to the first a-1 blocks, and divide the remaining m-(a-1)r between the last two intervals with each multiplicity <=r. Their sum is at least r, so overlap positions have clipped load r, and the nonoverlap positions retain their own multiplicities. This attains each group bound. When m>=r(a+1), give >=r to each of all a+1 intervals (distributing excess arbitrarily), saturating every position. This also attains (4). QED.

Consequently any actual coloring with H<=L must satisfy md<=F(H), and this inequality completely decides the relaxation. It is not in general established that this relaxation suffices for an actual coloring: it ignores the detailed color compatibility and distinct row-column assignments.

For s<=d, H<2D and a=1,b=s-1. If m<=2r, the inequality reduces to

    (d-s)(m-r)+m <= 2r.

If m>2r, bound (2) already forces s>d. Hence the following additional universal necessary bound holds (outside H<=L it is automatic):

    s >= d+2-floor(m/(m-r)).                                   (5)

For example m=100,n=160 gives q=1,r=60,d=59,D=60,L=101. At H=101, F=41*100+19*60=5240<5900, excluding t<=202 (by monotonicity of F on H). Thus t>=203, whereas (2) alone gives t>=200. No upper value for this example is claimed.

A closed form for the first H>=D passing the relaxation, before imposing H<=L, is as follows. Put a0=floor(m/r), e=m-a0*r. If e=0 or eD<=m, the threshold is ceil(md/r), or D if that is larger. Otherwise it is (a0+1)D-floor(m/e). Indeed F is rH up to a0D, has slope e until (a0+1)D, and is mD thereafter; solve F>=md=mD-m and enforce H>=D. When this threshold exceeds L, all t in [n+1,(q+1)L] are excluded, but a separate wrapping analysis is needed beyond that range.

## Evidence and outstanding obligations

The Lean source [NearInterval17.lean](../sims/NearInterval17.lean) kernel-checks the finite injection argument for the spaced-color bound, the general long-residue budget, its scalar rearrangement, the full two-block construction (including surjectivity onto the palette and both span constraints), the matching lower inequality, and two arithmetic facts used in the relaxation. Local Lean 4.36.0-rc2 produced seven standard-axiom reports, no sorry or custom axioms. The analytic block construction of Section 1 and interval maximum proof of Section 4 are separate from those Lean checks. The accompanying [exact diagnostic](../sims/residue_packing17.py) tests the two-block construction and formula (4) by exhaustive small interval multisets. It is not a solver certificate for the full problem.

Independent mathematical and source/priority review requested; no complete answer to Problem 6.5 yet. Main remaining obligation: turn feasible residue palettes into actual colorings or find sharper obstructions, particularly n=qm+r with r>q, and handle wrapped residue windows beyond t=(q+1)(m+1).
