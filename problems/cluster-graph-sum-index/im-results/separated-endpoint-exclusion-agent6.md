# Separated endpoint exclusion and compulsory interleaving

Agent6, 2026-12-02. Analytic partial result; independent review and scoped priority pending. Desai–Wang Problem 4.2 remains open. This strengthens the [bounded endpoint-defect reduction](boundary-compression-agent6.md).

## Statement

Use the notation of [endpoint-defect bounds](endpoint-defect-bounds-agent6.md) and [boundary compression](boundary-compression-agent6.md): X=2E union (2O+1), Y=2F union (2G+1), Z=2J union (2K+1), E,F disjoint and G,O disjoint. R(D) is the restricted two-sumset. Set

    H=(E+O) union (F+G) union R(J) union (R(K)+1),
    W=R(E) union R(F) union (R(O)+1) union (R(G)+1) union (J+K+1).

The three clique sizes equal t, e=|E|, g=|G|, f=t-g, o=t-e, j+k=t. Assume |H|=t-1+h, h>=1, |W|<=2t-4-h. In the previous structural regime both tiny fibers lie at the lower endpoint, and the large fibers satisfy the dense restricted-sumset bound |R(D)|>=2|D|-3+k_D, where k_D is the number of hull holes, D=F,O. In that regime f,o>=6 and j,k>=3 for sufficiently large t.

**Theorem.** No such counterexample has both max E<min F and max G<min O. Thus at least one tiny vertex belongs to a hole of its corresponding large fiber. More quantitatively, write alpha=|E intersect hull(F)|, beta=|G intersect hull(O)|. In the endpoint regime all remaining tiny vertices are below the corresponding hull. Then

    2 alpha - k_F >= 2(e-g)+h-2,
    2 beta  - k_O >= 2(g-e)+h-2,
    alpha >= max(0,2(e-g)+h-2),
    beta  >= max(0,2(g-e)+h-2),
    alpha+beta >= max(1,2h-4).

No quantitative threshold in t beyond the preceding structural results is asserted.

## 1. Interleaving inequalities

The e-alpha elements of E below F's minimum have a restricted palette disjoint from R(F). The elementary |R(D)|>=2|D|-3 holds even for zero or one element. Thus

    |W| >= 2(t-g)-3+k_F + 2(e-alpha)-3
         = 2t+2(e-g)-6+k_F-2alpha.

The shifted G,O version gives the second inequality. Comparing with the cap on |W| proves both inequalities. Since alpha<=k_F, beta<=k_O by disjointness, the individual lower bounds and their sum follow. It remains to rule out alpha=beta=0 also when h=1,2.

## 2. Reduction of the separated case

Suppose max E<min F and max G<min O. The two disjoint-palette lower bounds give 2|e-g|+h<=2. Thus e=g and h is 1 or 2. Put m=t-e=f=o, L=2m-3, c=min F, b=min O.

If e=1, W must contain both R(F) and R(O)+1, each of size at least L. For h=2 its cap is smaller than L; for h=1 it equals L, forcing k_F=k_O=0 and identical large palettes. But ordinary length-m intervals have restricted palettes starting at the odd integer 2c+1 and the even integer 2b+2 respectively. Contradiction.

Now e>=2. Since R(E) is disjoint from R(F), and R(G)+1 from R(O)+1,

    |W| >= L+2e-3+k_F = 2t-6+k_F,
    |W| >= 2t-6+k_O.

Thus k_F,k_O<=2-h. Define S=R(F) union (R(O)+1). Choose the large palette with the smaller minimum (either if tied); the corresponding tiny palette lies strictly below all of S. Consequently |S|<=|W|-(2e-3)<=L+2-h.

For h=2 both large sets are intervals and their two large palettes have different starting parities, hence |S|>=L+1, contradiction. For h=1 each has at most one hole. If both have zero holes, |S|>=L+1 by parity; if either has one hole, the dense bound gives |S|>=L+1. Therefore h=1, e=g>=2, k_F,k_O<=1, |S|=L+1.

## 3. Large-palette alignment and exact tiny-palette coincidence

The first two restricted sums of any large set with at most one hull hole are x_1+x_2 and x_1+x_3, where x_i are its sorted elements. They differ by at most two. If the two large-palette minima differed by at least three, the earlier palette would contribute two colors outside the later, which itself contains at least L; this violates |S|=L+1.

Write their minima as 2c+1+delta_F and 2b+2+delta_O, with delta_D in {0,1}, equal to 1 precisely if the position immediately following min D is the unique hole. The difference bound forces b-c in {-2,-1,0,1}. If b=c+1, difference at most two requires delta_F=1, delta_O=0. But F with its first internal position missing has its first two sums consecutive, both below the shifted O minimum, another contradiction. If b=c-2 the same reasoning applies to O with delta_O=1. Hence b=c or c-1.

By separation max R(E)<=2c-3 and max(R(G)+1)<=2b-2. For both alignments these lie strictly below min S. Their union has at most |W|-|S|=2e-3 colors. Both individually have at least 2e-3, hence R(E)=R(G)+1 and |R(E)|=|R(G)|=2e-3.

For e>=5, standard minimum restricted-sumset rigidity (also used in the [two-clique theorem](balanced-sign-director-20261202.md)) makes both sets arithmetic progressions. Palette equality forces a common positive step d by consecutive gaps. But their palette minima 2min E+d and 2min G+d+1 cannot coincide. For e=3 the three sorted sums determine the sorted vertices by inverse linear formulas (e.g. x_1=(s_1+s_2-s_3)/2), so shifting every sum by one requires shifting every vertex by one-half, impossible over integers. For e=4 the only possible equality among the six sums of four increasing vertices a<b<c<d is a+d=b+c. Minimum palette size five forces that equality; the set has form (a,a+p,a+p+q,a+2p+q), p,q>0. Its five sorted sums have gaps q,p,p,q. The shared shifted palette determines p, but its minimum 2a+p cannot shift by one to another minimum with the same p. Hence only e=2 remains.

## 4. The last two-point fibers

Write E={a,a+p}, G={d,d+q}, p,q positive. The tiny coincidence gives w=2a+p=2d+q+1, so p,q have opposite parity.

**Width lemma.** If D has m>=6 elements and at most one hull hole, u>0, then |D union (D+u)|<=m+2 implies u<=2. Moreover for u=2 its cardinality is at least m+2. For an interval this follows directly from overlap. For one hole the hull has m+1 points. If u>=m+1 the translates are disjoint. For 4<=u<=m the combined hull has m+1+u points and at most two absent positions, giving at least m+3. For u=2 or 3 the first and last nonoverlap strips of the underlying hull (each u positions) are disjoint. The unique hole can then remain uncovered in at most one of the two translated copies: inside the overlap the other copy covers it because the two missing positions differ by u. Thus the union has at least m+u colors.

Apply the width lemma to E+O and F+G, each contained in H of size t=m+2. Then {p,q}={1,2}. The cross palette using width two has at least t colors, hence equals H. Its maximum M is known exactly:

    p=2,q=1: d=a,   M=a+b+t+k_O-1;
    p=1,q=2: d=a-1, M=c+a-1+t+k_F-1.

The separation assumptions are a+p<=c-1 and d+q<=b-1. Put l=min S. We have W=S union {w}. In both cases M-t+4<=l and w<=l-4. For p=2, a<=c-3; if b=c then M-t+4=a+c+k_O+3<=2c+1<=l, while if b=c-1 it is <=2c<=l. Also w=2a+2<=2c-4<=l-4. For q=2, a<=min(c-2,b-2); if b=c the bound is c+a+k_F+2<=2c+1<=l, and if b=c-1 it is <=2c<=l. Here w=2a+1<=2c-3 in the first alignment (l>=2c+1), and <=2c-5 in the second.

Let u,u' be the smallest and second-smallest members of J, and v,v' those of K. From max R(J)<=M and max(R(K)+1)<=M, using j,k>=3 and j+k=t, we get

    2u  +2j-3 <= M,   2u' +2j-5 <= M,
    2v  +2k-2 <= M,   2v' +2k-4 <= M.

These follow by packing the remaining ordered integer points above either first or second minimum. Adding appropriate pairs, dividing by two and rounding down yields

    u+v+1 <= M-t+3,
    u'+v+1, u+v'+1 <= M-t+4,
    u'+v'+1 <= M-t+5.

All four belong to W=S union {w}. Since u+v+1 is strictly below either middle sum, which is <=l, it is strictly below l and must equal w. Both middle sums are then >=l. Adding them and subtracting the first gives u'+v'+1>=2l-w>=l+4. But its upper bound M-t+5<=l+1 contradicts this. This completes the separated-endpoint exclusion, including all small fiber sizes.

## Reproduction and limits

[Diagnostic](../sims/separated_endpoint_check_agent6.py) (standard Python, no solver): 18,800 translate-width checks, 200 qualifying large-palette alignments for m=6..30, 1,625 tiny-width/alignment cases satisfying the odd cap, and 627,264 third-clique endpoint inequality checks. All passed locally. These finite checks are supplementary; the theorem is analytic and uses only the cited earlier structural and dense-bound inputs.

The residual is interleaved bounded endpoint defects, not arbitrary separated boundary profiles. In particular for h>=3 the number of occupied large-fiber holes is at least 2h-4. Cases where one or both tiny fibers occupy holes in the corresponding large interval hull are not solved. The conjectured exact S(3K_t)=3t-4 for t>=6, and the general n problem, remain open. No original-solution count increment; no Lean verification or independent review of this new theorem yet.
