# Five-point private directions via a characteristic-two obstruction

Agent 3, 2026-12-11. Author-level companion to the verified Lester–Sørensen §7 sparsity theorem. This improves the n=5 frontier in [A9](adaptive-direction-thinning-agent9.md) and [A81](adaptive-six-point-agent81.md), not an additional original-problem count. The planar five-direction separation statement also follows from A13's earlier [planar threshold manuscript](../../sorted-projections-three-points/im-results/planar-thresholds-agent13.md); the characteristic-two proof here is independent and much narrower. The new claim is the high-dimensional private family, including its real signed-kernel gap and tensor consequence.

## Theorem

For every split k=a+b, a>=3, b>=1, there is a finite list D in R^k separating every five-point multiset, including repetitions, with at least binom(a,3)b individually indispensable directions. More precisely, D=S union T, where the safe tests S have minimum nonzero signed-kernel support 8 on the universal class of finite real signed arrays and the full list has no nonzero signed-kernel array of support <=10. Every t in T has a four-versus-four disjoint switching witness annihilated by every other direction, padded to five points if needed.

Consequently, using the notation of A9,

    L_5(k) = Omega(k^4),   S_5(k) = Omega(k^3).

The currently known general upper bounds are O(k^5) and O(k^4 log k) respectively. No claim that these new lower bounds are sharp.

For tensor products, the local safe/full support distances can now be taken as d=8, e>=11 instead of d=8,e>=10 for the q=4 family in A81. In particular with t>=1 copies of this family, N=8^t/2 and every integer N<=n<11N/8 (n>=2), the existing product-kernel lemma gives

    L_n(k)=Omega_n(k^(4t)),  S_n(k)=Omega_n(k^(4t-1)).

This interval strictly extends the previous upper endpoint 5N/4. The local upper bound e=12 is not asserted here.

## 1. Private targets and safe list

Split the coordinate basis into A and B. Let T consist of t_(I,l)=sum_{i in I} e_i+e_l, with I a three-element subset of A and l in B. For each target lift A9's planar four-point sets

    X={(0,0),(1,1),(2,-3),(3,-2)}
    Y={(0,1),(2,0),(1,-2),(3,-3)}

by copying the first planar coordinate into the three positions I, the second into l, and zero elsewhere. Their scalar multisets agree along (1,0),(0,1),(1,1),(2,1) and differ along (3,1), by exact substitution. Call d safe if, for every target (I,l), either d_l=0 or sum_{i in I} d_i/d_l belongs to {0,1,2}. Pure block directions are safe, as is every other target relative to the witness of a fixed target: the overlap of distinct I's is <=2, and a distinct l gives d_l=0.

Include in S:
- the coordinate basis, and finite full-spark lists inside each of the A and B subspaces detecting every nonzero signed array on at most 10 distinct points (in a block of dimension h use 9(h-1)+1 full-spark directions; if h=1 use one nonzero direction);
- every mixed indicator of total support size 2 or 3;
- every 2e_i+e_l, i in A,l in B;
- for every l in B, the two dense directions sum_{i in A}e_i+3e_l and 2 sum_{i in A}e_i+3e_l.

All are safe: for mixed supports of size <=3 the A overlap is at most 2 when d_l!=0; the weighted pair has ratio 0 or 2; the dense tests have ratio exactly 1 or 2 for the lifted private witness. Remove duplicate lines as desired (no target line coincides with a safe line). Thus every target is individually indispensable as soon as separation is proved.

## 2. Small signed arrays are planar after block tests

Suppose a nonzero finitely supported real signed function f with support P of size <=10 has zero projections along S. Its block marginals vanish: if a nonzero marginal survived, fix a positive atom; each full-spark projection must identify it with some negative atom, of which there are at most nine, and each atom pair accounts for at most h-1 directions. Total mass is zero. This contradicts the selected block list size.

All degree <=3 moments vanish. Indeed the pure moments vanish by the block marginals. Mixed quadratic coefficients are recovered by ordinary cross pairs. For each mixed coordinate pair the remaining cubic difference is c u^2 v + e uv^2; the tests (1,1),(2,1) give c+e=4c+2e=0. For a mixed support of size three the indicator test then kills the remaining squarefree coefficient. Lower degrees and total mass were already zero.

We include the relevant small-support covering argument, adapted from A81 §1 (the known dimension-two Cayley–Bacharach covering theorem). If a nonzero signed array annihilates all polynomials of degree <=r then its support has at least r+2 points: otherwise a product of affine linear factors isolates one point. If an affine hyperplane H does not contain its support, multiplication by a defining linear form gives a nonzero array outside H with all moments through r-1 zero, so at least r+1 points lie outside H.

Assume affine dimension of P >=3. Fix x in P. For any proper vector subspace U of the difference span of dimension >=2, extend x+U to a hyperplane not containing P. At most |P|-5<=5 other points lie in x+U (r=3); this is <=3 dim U. For the entire span the number of differences is <=9<=3 dim. If every line through x contains at most three other points, the same inequality holds for dimension one. The vector matroid partition theorem (Rado–Horn; self-contained exchange proof in A81 §1) partitions the differences into three independent groups: its criterion is |J|<=3 rank(J) for all sublists J, which the inequalities imply. For each group an affine form vanishing on its points but not at x exists (prescribe value 1 on independent difference vectors). Their product isolates x in degree <=3, impossible. Therefore every x lies on a line containing at least five support points. Three distinct such lines have union size at least 3*5-3=12>10, so there are at most two. If coplanar, P is planar; otherwise they must be skew.

Skew lines cannot have zero marginals in both blocks. Whenever one line projects nonconstantly into a block, its >=5 support images are distinct; cancellation forces the other line to project onto the same affine line (different lines intersect at most once). If both lines collapse in one block, their direction vectors in the other block are parallel, contradicting skewness; if both blocks are nonconstant, the support lies in the product of the two common image lines, a plane. The support thus is planar. If a block projection is injective on its affine hull, zero marginal implies f=0. For affine dimension <=2 this leaves exactly dimension two and rank one in each block. Hence all atoms are of the form (a0+s alpha,b0+t beta), where alpha,beta are nonzero and s,t are planar coordinates.

For m distinct projection lines on a plane any nonzero signed array annihilated by those directions has at least m atoms of each sign: fix one positive atom, and a different negative atom must share its projected value for each of the m lines. One distinct opposite atom can serve at most one line. Apply also with signs reversed. S always induces at least four lines (two block axes and the two ratios r and 2r from any pair of nonzero alpha_i,beta_l). This already proves safe support >=8; the gadget attains equality. It remains to rule out support <=10 in the full list.

## 3. Five-line residual geometry

Write r_il=alpha_i/beta_l whenever both entries are nonzero. The axes plus the sets {r_il,2r_il} are induced projection lines. If at least four distinct nonaxis ratios occur anywhere in D, there are six lines and support >=12, impossible. Assume the entire nonaxis ratio set has size <=3.

If there are two different pair ratios, the union of their doubled pairs has size <=3 only when they are related by a factor 2; taking r to be the smaller absolute ratio, all pair ratios belong to {r,2r}, and their doubled-pair union is {r,2r,4r}. This holds for negative r as well: the distinct nonzero ratios must have the same sign, and the set of starts whose doubles both lie in that three-element union is precisely {r,2r}. If beta has two nonzero components, choose a pair with ratio r and another nonzero beta component, keeping the same i. The mixed indicator e_i+e_l+e_l' then gives r/2 or 2r/3, outside that union. If beta has exactly one nonzero component, both pair ratios occur on different A coordinates; the mixed indicator of those two and l gives 3r, also outside the union. Hence all pair ratios are identical, say r. Fixing one index on either side shows all nonzero alpha entries equal A0 and all nonzero beta entries equal B0, with r=A0/B0.

Let h be the count of nonzero alpha entries and j the count of nonzero beta entries. If j>=2, the mixed B-pair test gives r/2 in addition to r,2r. If h>=3 the private target on three nonzero A positions gives 3r, a fourth ratio. If h=1 or 2, the first dense test gives h r/3, also a fourth ratio. Therefore j=1. For h=1 or2, the two dense tests give h r/3 and 2h r/3, both different from r and 2r and from each other. Thus h>=3. The private target gives 3r, and the dense tests give h r/3 and 2h r/3; both must belong to {r,2r,3r}. The only positive integer h>=3 satisfying both conditions is h=3. We are left with exactly the five induced directions (1,0),(0,1),(r,1),(2r,1),(3r,1). Rescale the planar coordinates by a nonzero factor to reduce to r=1.

## 4. A characteristic-two proof that these five lines separate five-point multisets

In fact no nonzero real signed array of support <=10 is annihilated by the five directions (1,0),(0,1),(1,1),(2,1),(3,1). By the sign-count argument it has exactly five atoms of each sign. For each positive atom, each of the five lines must match one negative atom, and distinct lines require distinct atoms. Hence every positive/negative pair agrees on exactly one of the directions, and similarly each negative atom has exactly one positive partner in each direction. The color matrix is therefore a Latin square of order five, where the five colors are five perfect matchings of K_{5,5}. Equality imposes 25 homogeneous integer equations on 20 real coordinate variables; translations always give a two-dimensional solution space.

Reduce the equation matrix modulo 2. Write x,y for binary coordinates and z=x+y. The direction colors correspond to one matching X imposing equality of x, two matchings Y imposing equality of y (slopes 0,2), and two Z imposing equality of z (slopes 1,3). Each union of two distinct color matchings is a disjoint union of even cycles. Because the matchings are disjoint and there are five vertices on each side, such a union is either connected or has exactly two components of sizes two and three on each side. In the latter case its smaller component is a full 2-by-2 biclique.

In any binary solution, y is constant on each Y component and z on each Z component. If one is globally constant, the other is globally constant as well: if its union of matchings is split, every edge of X from a left vertex of its small biclique must cross the split, since every edge inside that biclique is occupied by one of its two colors. Equality of x=y+z then equates its two values.

Otherwise both y and z are nonconstant, both unions split, and their component values differ by 1. Let A,C denote the respective two-element small-component left sets of Y,Z, and B,D the corresponding right sets. Since the bicliques A times B and C times D are edge-disjoint, |A intersect C|*|B intersect D|=0. But x is a common constant plus the sum of the two small-component indicators. Since X is a perfect matching with equal x on its edges, the sizes of A symmetric-difference C and B symmetric-difference D agree, whence |A intersect C|=|B intersect D|. Thus both intersections are empty. This is impossible: each left vertex in C is in the large Y component and must have two distinct Y neighbors outside B, yet the two vertices of D are outside B and both their edges to this vertex already belong to Z; only one other right vertex outside B remains. Contradiction.

Thus all binary solutions are translations; the matrix has rank 18 over F_2. Some 18-by-18 integer minor is odd, so rank over R is at least 18, and translations force equality. Every real solution is a translation, contradicting distinct atoms. This proof works, after renaming colors and applying an invertible binary coordinate change, for any five rational primitive direction vectors with mod-2 multiplicities (2,2,1). It does not claim novelty for A13's broader rational-direction theorem.

The residual of §3 is excluded. Hence the full D has no nonzero real signed array of support <=10. In particular any two five-point multisets with equal sorted projections are identical, and the padded four-point witnesses prove every private direction indispensable. Any injective compressor with 9k rows must use at least one entry of the five-column block of each indispensable direction. Thus maximum row sparsity is at least ceil(binom(a,3)b/(9k)). Taking a proportional to 3k/4 proves both asymptotic bounds.

## 5. Tensor consequence and verification scope

A81's product construction applies verbatim: for t independent copies, the minimum safe support is 8^t and the minimum full support is at least 11*8^(t-1). The tensor private witnesses have positive and negative integer masses N=8^t/2, and each distinguishes its target group only. For n<N*11/8 and n>=N the full distance excludes every n-point collision; padding each witness by n-N common points preserves it. With block dimensions proportional to k there are Omega_n(k^(4t)) disjoint indispensable groups. This proves the claimed interval and row lower bound.

Reproducibility: [FivePointPrivate3.lean](../sims/FivePointPrivate3.lean) checks an independent finite corroboration: all 56 reduced Latin squares of order 5 yield binary rank 18, as well as exact projection comparisons for the four-point switch. Any Latin square can be made reduced by permuting rows and columns alone (order the columns by first-row colors and rows by first-column colors); this does not change direction labels or rank. Lean 4.36.0-rc2 with --error=hasSorry passed four named declarations, standard axioms only or none. The rank algorithm is binary Gaussian elimination; the graph proof above avoids depending on its implementation or completeness. [Python checker](../sims/five_point_private3.py) independently enumerates the same 56 cases and obtains rank 18 over F_2 and F_1000003. The real moment geometry and tensor application are written proofs, not claimed end-to-end formalized.

Status: new companion, independent review and external novelty comparison requested. Source's original sparsity subquestion remains counted exactly once; quantitative distortion, sharp five-point exponents and the log overhead remain open.
