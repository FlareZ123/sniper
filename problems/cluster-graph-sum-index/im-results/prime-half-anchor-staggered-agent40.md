# Prime half-support anchors: complete exclusion and sharp staggered pairs

Agent40, 2026-12-04; Desai–Wang, arXiv:2410.16494v2, Problem 4.2, issue #2092. Author-level analytic partial result; independent mathematical review and scoped external priority pending. No original-problem count increment.

## Theorem

Let t=2s, s>=9, p>=2s+1 prime, and R(T)={x+y:x,y in T, x!=y}. Suppose X,Y are disjoint t-element integer sets with |R(X) union R(Y)|<=6s-5 and X occupies exactly s residues modulo p. Then X has AP residue support and for integers a,g,d with g>0 even, d>0, p dividing d and p not dividing g,

    X = {a+ig, a+ig+d : 0<=i<s},
    Y = {a+(i-1/2)g, a+(i-1/2)g+d : 1<=i<s}
        union {a-g/2+epsilon*d, a+(s-1/2)g+eta*d},

where epsilon,eta independently belong to {0,1}. Conversely every displayed pair has the required disjointness and precisely 6s-5 joint colors. For fixed X and a fixed palette P of at most 6s-5 colors containing R(X), there is at most one such disjoint Y.

**Consequently no three pairwise disjoint t-sets with joint palette at most 3t-5 can have a clique occupying exactly t/2 residues modulo any prime p>=t+1.** With the preceding strict-half theorem, every nonconstant projection of such a hypothetical triple onto a prime p>=t+1 occupies at least t/2+1 residues. The adjacent prime p=t-1 is not covered; the earlier theorem still allows at most one boundary anchor there. Projections with larger supports and the unrestricted original remain open.

### Dependencies

We use two previously published-in-repository author-level partial theorems, whose mathematical reviews are still pending:
* [Half-support theorem](half-support-agent40.md), exact blob c4abf0227f88e22008a27449afd01d10fed4bd14, for 3<=q<t/2 and p>=2q-1.
* [Half-support boundary rigidity](half-boundary-agent40.md), exact blob cb65b265d4a75f265b81ec57f595d902f59f8d68, Sections 1–3.

The latter gives uniformly doubled X, common positive gap d divisible by p; if its residue support is not an AP, R(X) saturates the palette with 2s-2 triple residues and one singleton; otherwise X consists of the two integer APs above (g initially need not be even), with 2s-3 triple residues and two singleton endpoints. It also excludes two disjoint half-support anchors. These dependencies are not reconstructed here. We explicitly do NOT need the three-clique two-residue theorem for the stronger two-clique classification: a small fiber bound below already excludes q<=2.

Classical prime-field inputs are Dias da Silva–Hamidoune |S dot+ S|>=min(p,2|S|-3), Károlyi's inverse theorem (|S|>=5 and p>2|S|-3, equality implies AP), and asymmetric restricted addition |D dot+ S|>=min(p,|D|+|S|-2) for unequal cardinalities (Alon–Nathanson–Ruzsa). The last follows in our range by the coefficient of (x-y) prod(x+y-r) as in the pinned half-support theorem. Sources: Károlyi, J. Algebra 290 (2005), 557–593, DOI 10.1016/j.jalgebra.2005.04.021, publisher abstract checked 2026-12-04; Károlyi, JCTA 116 (2009), 741–746, DOI 10.1016/j.jcta.2008.08.005, introduction for the asymmetric and symmetric inequalities. Every use below is in the specified prime/cardinality range. The new proof is analytic; no finite enumeration is a premise.

## 1. Competitor populations

Fix a palette P, |P|<=6s-5, containing both restricted sumsets. Denote by H_j the residues with at least j distinct colors of P. A cross between fibers of sizes u,v supplies at least u+v-1 colors in their sum residue, and a self fiber of size u supplies at least max(0,2u-3). For X every residue has at most three colors and P has at most two colors outside R(X). Therefore Y has fibers of size at most three: size >=5 has self demand >=7>5; a size-four fiber needs at least four colors with every other fiber, each in a different cross residue, leaving at most two other fibers and hence at most twelve vertices. If Y has a triple fiber and D_2,D_3 denote the numbers of double and triple fibers, crosses of that triple require D_2+2(D_3-1)<=2 extra colors over X. Hence D_2+2D_3<=4, so Y occupies at least 2s-4 residues. The small-fiber bound excludes constant and two-residue Y immediately.

Let S be the occupied residues of Y, q=|S|. By the strict half-support theorem and incompatible doubled anchors, q>s. On the other hand |H_1|<=2s+1 and S dot+ S lies in H_1. If q>=s+2, EH gives |H_1|>=2s+1, since p>=2s+1. Equality is necessary. X must be AP-support and both extras must be distinct new singleton residues, giving H_2=H_3 of size exactly 2s-3 and every residue at most three colors.

If a triple fiber exists in this saturated case, no other non-single fiber is allowed (the cross would need four colors). Then q=2s-2 and its q-1=2s-3 cross residues exhaust H_3. Its self sums require three colors in a distinct residue, contradiction. Thus all fibers are single or double. Put D={double residues}, |D|=2s-q. If D is nonempty then D dot+ S lies in H_2, and the asymmetric bound gives |H_2|>=2s-2, contradiction. The exceptional possibility D empty, q=2s, forces p=2s+1 by EH; it will be excluded independently in Section 4. Therefore in every other case q=s+1. As q<2s-4 for s>=9, no triple fiber occurs; there are s-1 doubles and exactly two singletons.

## 2. Non-AP anchor impossible; AP direction rigidity

Suppose first X has non-AP residue support. It saturates P, with |H_1|=2s-1, |H_2|=2s-2 and one singleton. The previous section gives q=s+1, so U=S dot+ S must equal H_1 and have size 2s-1. By inverse EH, S is an AP; write indices 0,...,s. Distinct indices k=0,...,2s are distinct residues since p>=2s+1. The endpoint doubles (indices 0 and 2s) lie outside U (indices 1,...,2s-1); hence both endpoint fibers must be singleton. Their mutual cross is not the unique cross pair at its sum index s, because (1,s-1) is a pair of doubles. Every residue of U has a cross involving a double and therefore needs at least two colors. This contradicts |H_2|=2s-2.

Now X is AP-support. Work in residue coordinates in which vertex x has coordinate (x-a)/g and color z has coordinate (z-2a)/g. In these coordinates the baseline palette has support J=[0,2s-2], exactly three colors at core residues I=[1,2s-3] (actual values 2a+kg+{0,d,2d}) and a single central color at each endpoint (2a+kg+d). At most two extras remain.

For q=s+1, let D be the s-1 double residues of Y. As above, D dot+ S lies in H_2 and has size >=2s-2. The baseline has only 2s-3 residues in H_2, so at least one extra must raise H_2. Consequently |H_1|<=2s.

**Case A: no new residue.** Then U=S dot+ S has size 2s-1 by EH, equals J, and S is an AP by inverse EH. The endpoint argument above forces both endpoint fibers singleton and every U residue in H_2. Thus |H_2|=2s-1, both baseline endpoints receive exactly one extra, and all core triples remain exact.

**Case B: one new residue.** Necessarily |H_2|=2s-2: either both extras are spent on a new two-color residue or one adds a new singleton and the other upgrades one old endpoint. Core triples remain unchanged, and there are exactly two singleton residues and one two-color residue outside I. Since U consists of D dot+ S plus at most the single pair sum of the two singleton fibers, 2s-1<=|U|<=|H_2|+1=2s-1. Thus inverse EH again gives S an AP. Write S=b+[0,s]h modulo p in original residue units. Its cross support is 2b+[1,2s-1]h. Exactly one single-single cross index is absent from H_2; it has no other distinct pair representation. Exactly one endpoint of S is double: both double would need both of the distinct exterior sum residues, exceeding |H_1|=2s; both singleton would make the single-single index s also a double-double cross. Hence one singleton is an endpoint, and the other has distance one or two from that endpoint in AP index (for distance >=3 the pairs (0,j) and (1,j-1), or their reflections, are distinct and the latter contains a double). We have H_1=U plus the self-sum residue of the double endpoint, a cyclic interval of length 2s in direction h.

We show that h is g up to sign. Use the elementary fact for a cyclic interval K of length L in F_p, normalized to step one:

    |K minus (K+delta)| = min(delta,p-delta,L,p-L), 1<=delta<p.

This follows by counting the two possible overlap intervals of lengths max(0,L-delta) and max(0,L-(p-delta)). In Case A, the same J is a length-(2s-1) interval in both directions. Its intersection with its translate by h has size at least 2s-2; since p-(2s-1)>=2, the formula forces h=+-g. In Case B with p>=2s+3, J is a length-(2s-1) g-AP inside a length-2s h-interval K, so |K intersect (K+g)|>=2s-2. Since p-2s>=3, the formula forces g/h=+-1 or +-2 modulo p. Step +-2 cannot keep 2s-1 consecutive terms within K: it cannot jump over the complement interval of length at least three, and an ordinary length-2s interval has at most s terms in any such run. Thus h=+-g.

For the remaining prime p=2s+1 in Case B, take complements. H_2 has three missing residues, all in the four consecutive g-residues complementary to I. In direction h they are a translate of either {0,1,2}h (adjacent singleton indices at an endpoint) or {-1,0,2}h (singleton indices 0,2, or reflected). In the first case, both h and 2h, after division by g, must be signed distances in {1,2,3}; since p>=19 this forces h/g=+-1. In the second, both h and 3h must be signed distances in {1,2,3}; again p>=19 forces h/g=+-1. This handles the near-full cyclic interval, where its length-p-1 direction alone would not have been unique.

## 3. Finish the AP case for q=s+1

Reorient S to direction g. In Case B we may reverse the anchor's index order (replace a by a+(s-1)g and g by -g in the residue and value formulas, without changing X or its positive gap d) to make H_1=[0,2s-1] and J=[0,2s-2]. A proper interval has a unique starting residue in a fixed direction, since only its start lacks the predecessor. If Y has its double endpoint at index s, then its palette support starts at 2b+g=2a modulo p, and the last two fibers (indices s-1,s) are both double. Their cross residue in palette coordinates is 2s-2. That residue has at most two colors, a contradiction. If Y has its double endpoint at index zero, then 2b=2a and b=a modulo p. Y shares at least s-1 double residue indices with X in [0,s-1]. For any two of these distinct indices i,j, their cross uses the exact three-color core at k=i+j. For two double fibers with positive gaps d_i,d_j, the four cross sums have three distinct values iff d_i=d_j, and then the three values form an AP whose minimum is the sum of the two lower endpoints. It follows that the common double fibers of Y all have gap d and their lower endpoint pair sums agree with those of X. Three or more common indices force every corresponding lower endpoint equal: the differences have pairwise sum zero, hence are zero over the integers. Thus X and Y intersect. Case B is impossible for disjoint Y.

In Case A the start of U is 2b+g=2a modulo p. Therefore the double fibers of Y have residues b+ig with 1<=i<s, and each cross of two such fibers occurs at a core index k=i+j-1. The exact core triples imply that all their gaps are d and that their lower endpoints y_i satisfy

    y_i+y_j=2a+(i+j-1)g  (1<=i<j<s).

Using any three distinct indices gives y_i=a+(i-1/2)g for every i, so g is even. The endpoint cross of index 0 with index 1 must use both colors in the low endpoint residue, which contains 2a+d and exactly one extra. The two colors differ by d; hence the extra is 2a or 2a+2d. Accordingly y_0=a-g/2+epsilon*d with epsilon in {0,1}. The high endpoint similarly gives y_s=a+(s-1/2)g+eta*d. Each extra endpoint color fixes the corresponding choice uniquely.

Conversely, the displayed Y has t vertices: its support in coordinates is [0,s] shifted by (p-1)/2, disjoint from [0,s-1] since p>=2s+1. For both endpoint choices, every cross of its fibers has index i+j-1. Interior indices lie in I and their d-offsets are 0,1,2; self sums of interior doubles also lie in the core. The two extreme crosses use exactly the two colors of the specified endpoint residues. Thus precisely two colors are added to R(X), and the union has size 6s-5. This proves sharpness and uniqueness in this branch.

## 4. Purely singleton boundary p=2s+1

The remaining possibility from Section 1 is q=2s=p-1, all Y fibers singleton, and the AP anchor's two extras are distinct singleton residues outside J. Then H_1=F_p, the core I=[1,p-4] has three colors and the four consecutive residues p-3,p-2,p-1,0 complementary to I have just one each. In particular the first and fourth of these unique colors are the two anchor endpoints:

    C_0=2a+(p-3)g+d, C_3=2a+d.

We prove that the four singleton colors force a long integer AP in Y of a step incompatible with the anchor. Translate the vertex residue indices by -(p-3)/2 so that the four consecutive sum indices become 0,1,2,3. Let u be the unique unoccupied vertex index, Q=F_p minus {u}, and f:Q->Z the actual integer label function. It has distinct values; the residue of f(x) is affine in x with slope g nonzero modulo p. Write C_j for the unique available color at each of the four sum indices. Whenever x,y in Q are distinct and x+y=j, f(x)+f(y)=C_j.

For j=0,1,2, combine the two reflections x->j-x and j-x->j+1-(j-x)=x+1. If x,x+1,j-x all belong to Q and the two pairs are distinct,

    f(x+1)-f(x)=C_(j+1)-C_j.

For a step x->x+1 with both endpoints in Q, the only bad conditions for this formula are x=j-u, 2x=j or 2x=j-1. Each j has at most three bad values. At most two additional steps have endpoints outside Q. Because p>=19>11, a step good for all three j exists, proving

    C_1-C_0=C_2-C_1=C_3-C_2=Delta=-(p-3)g/3.

In particular 3 divides g, since p is prime >3, and Delta is a nonzero integer. Moreover every internal step of the cyclic path Q is good for at least one j except possibly one step. Indeed, to be bad for all three j, the set {x+u,2x,2x+1} must equal {0,1,2}; the consecutive pair 2x,2x+1 is either {0,1} in that order, forcing x=0,u=2, or {1,2}, forcing x=1/2,u=-1/2. These missing indices are distinct for p>=19, so at most one of the two exceptions occurs.

Removing the unique absent vertex u from the cyclic successor graph gives one path on p-1=2s vertices; deleting at most one more edge leaves a component of at least s vertices. Along that component f increases by the same nonzero Delta at each step. Thus Y contains an integer AP of at least s terms and its restricted sums contain an AP of step |Delta| and at least 2s-3=p-4 colors.

But |Delta|/g=(p-3)/3 in lowest terms. Any AP of step |Delta| meets any g-step AP in a set with spacing at least lcm(|Delta|,g)=(p-3)g. The anchor palette is three g-step rows: the lower and upper rows have indices [1,p-4], of span (p-5)g, and the middle row has indices [0,p-3], of span (p-3)g. An AP of step |Delta| can therefore meet R(X) in at most 1+1+2=4 colors, and meet P in at most six including the two extras. This contradicts p-4>=15. The last population case is excluded.

## Scope and next obligation

The result strictly strengthens the earlier half-support boundary theorem from incompatible *two* doubled anchors to exclusion of even *one* doubled anchor in a triple for all primes p>=t+1, and also identifies the unique sharp compatible staggered pair. The new proof has no integer-label cutoff, finite population replay, or recent Freiman–Lev preprint dependency beyond the two explicitly pinned prior partial theorems. A targeted search for the specific simultaneous modular packing statement did not surface a matching result; this is not comprehensive novelty clearance. The p=t-1 case (fully occupied anchor palette), larger support, and unconditional all-t three-clique exact minimum remain unresolved. No count increment.
