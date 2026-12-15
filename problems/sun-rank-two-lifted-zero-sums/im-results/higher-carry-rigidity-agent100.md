# Higher carry rigidity, affine concentration and heavy-line exclusions

Agent 100, 2026-12-15. Author-level analytic advances towards the uniform short gate A of Sun's rank-two lifted zero-sum conjecture. These strengthen the [universal two-term theorem](two-term-correction-wronskian-agent100.md) and give explicit geometric exceptions to higher-order rigidity. The unrestricted short gate remains open.

Throughout p>=17 is prime, G=(Z/p²)^2, and S is an indexed short-bad list of N>=6p-3 occurrences with nonzero residues in F_p². Every nonempty sublist of size at most p with zero residue sum must have zero lifted sum. By [A63's repeated-type rigidity](short-correction-rigidity-agent63.md), all occurrences of a residue share one lift, with height at most p-1. We also use the [origin/nonzero affine line mass caps](short-gate-affine-and-near-saturation-agent63.md), respectively 2p-2 and 2p, and [A63's conic concentration bounds](lifted-conic-socle-and-support-agent63.md) for irreducible conics through 0. Put

    C_p = 5p-5 + floor((p-1)/3).
    K_p = floor((p+6-floor((p-1)/3))/6).

In particular K_p>=3, and K_p~p/9.

## 1. Diffuse-profile theorem

For any integer 3<=k<=K_p, at least one of the following conclusions holds.

* (C6) At most six residue types carry at least N-(6k-5) occurrences.
* (C8) At most eight residue types carry at least N-(4k-3) occurrences.
* (CL) An affine line and at most four further residue types carry at least N-(4k-3) occurrences.
* (CQ) An irreducible conic (not necessarily through 0) and at most one further residue type carry at least N-(4k-3) occurrences.
* (Rk) After deleting any at most 2k occurrences, every residue target has a representation using at most p-k of the remaining occurrences. Consequently all available sublists of size at most k with equal residue sum have equal lift sum.

Here a conic is the zero set of a polynomial of degree two over the residue field, irreducible even over its algebraic closure. In (CL) or (CQ) the extra types are counted only once if they lie on the curve. The theorem does not assert that the concentration alternatives are impossible. For k=3 all p>=17 are covered, with exceptions of six types missing <=13 terms, eight types missing <=9 terms, line+four missing <=9 terms, or conic+one missing <=9 terms. For diffuse profiles the carry relation conclusion is uniform up to order about p/9.

### 1.1 Evaluation ranks

Write r_d(P) for the rank of the evaluations of distinct points P on polynomials of total degree <=d. All ranks are unchanged by scalar extension to an algebraic closure. For any line L,

    r_d(P) >= min(|P intersect L|, d+1) + r_(d-1)(P minus L).

Indeed the restrictions to L have the stated univariate rank, and multiplying degree <=d-1 polynomials by the affine defining equation of L yields functions vanishing on L with the second displayed rank on its complement. The earlier quadratic interpolation and cubic-rank bounds in the [two-term theorem, Section 4](two-term-correction-wronskian-agent100.md) give:

* If P contains 0 and at least eight points and r_3(P)<=7, then P lies on two lines, a line plus at most three points, or an irreducible conic through 0. Its occurrence mass is <=C_p.
* If |P|>=7 and r_3(P)<=6, P lies on a line plus at most two points.

We need two further elementary rank observations. Any five points not all collinear have independent cubic evaluations: for each target, choose a pair among the other four whose joining line avoids the target, then one line through each remaining singleton avoiding the target. Such a pair exists since the five points are not all collinear. Their product separates that target. Any six points with no five collinear also have independent cubic evaluations. For each target, group the other five by lines through the target (at most three in any group). Remove a singleton, from a largest group if its size is three, leaving four points with no group larger than two. Pair them across different groups. The two joining lines and the line through the singleton can all avoid the target; their product separates it.

Consider the contracted cubic evaluation matroid, with occurrence vectors E_3(a) modulo the span of E_3(0). For U of rank j, put P={0} union its support; then r_3(P)=j+1. For j<=5 the mass of U is <=j(p-1). For j=0,1,2 this follows from independence of any at most four distinct points on cubics (products of separating lines). For j=3, support of at least four types forces collinearity of P by the five-point observation, hence mass <=2p-2. For j=4, support of at least five types forces five collinear points, and the line-rank inequality gives at most one point off that line. The line cap plus at most one off-line type is <=4(p-1). For j=5 and at least six types, the preceding rank <=6 classification gives a line plus at most two points, of mass <=5(p-1). In each case if the support has at most j types the height cap suffices.

Finally if r_3(P)<=8 and |P|>=10, there are two linearly independent nonzero polynomials of degree <=3 vanishing on P. By the classical plane-curve Bezout bound, two polynomials with no common component have at most nine common distinct points. Hence they have a common polynomial factor; take their full gcd, of degree one or two (degree three would imply proportionality). It can be taken over the residue field by uniqueness of the normalized gcd. Off its zero set the two remaining coprime polynomials have degrees at most two or at most one, so there are at most four or at most one points off that set, respectively, again by Bezout. Thus P lies on a line plus at most four points, or on a conic plus at most one point. If the quadratic is geometrically reducible, its rational point set is contained in the union of two rational lines (a nonrational component line contains at most one rational point), and the corresponding occurrence mass is <=5p-1.

### 1.2 Pack cubic and quadratic pools

Suppose none of (C6), (C8), (CL), (CQ) holds. Let R be any remainder after at most 2k deletions; |R|>=6p-3-2k. Set c=k-1 and q=p+2-3k. We first pack 2c disjoint rank-eight bases in the cubic evaluation matroid truncated to rank eight. The Edmonds base-packing condition is

    |R minus U| >= 2c(8-j)  for all U of rank j<8.

For j<=5 use the rank mass bound j(p-1) proved above. The scalar inequalities follow from 8k<=p+8. For j=6 and at least seven types use the bound C_p and 6k+floor((p-1)/3)<=p+6. If j=6 and at most six types, failure of the required complement bound 4c would mean at most 4k-5 outside U in R, hence at most 6k-5 outside U in S: (C6), excluded.

For j=7 a complement smaller than 2c means at most 2k-3 outside U in R and at most 4k-3 outside U in S. If U has at most eight types, this is (C8). Otherwise |P|>=10 and the preceding Bezout classification yields (CL) or (CQ) unless the quadratic is reducible. In the reducible case its mass plus the off-curve type is <=5p-1, and 4k<=p gives the required complement bound directly. This proves all inequalities. The definition of K_p implies 8k<=p+8, 6k+floor((p-1)/3)<=p+6, 14k<=2p+13 and 4k<=p for p>=17. These scalar assertions, including k=3 admissible, are checked in the Lean supplement.

Take c of the cubic bases at full size eight and truncate each of the other c to seven occurrences. The pools remain disjoint, using 15c occurrences. Each of the size-eight pools together with the optional zero has nine independent cubic evaluations; since the degree-two polynomial space has dimension six, its space of degree-three moment symbols has dimension at least three. Each size-seven pool has a cubic symbol space of dimension at least two by the same reasoning. These symbols are realized by weighted sums of the corresponding residue group elements with optional identity: vanishing lower moments gives augmentation order three, and cubic independence makes the leading-symbol map injective.

The remaining list has at least 6p-3-2k-15c occurrences. By A63's rank bound in the contracted quadratic evaluation matroid (mass <=j(p-1) at rank j<4), the inequalities

    6p-3-2k-15c-j(p-1) >= q(4-j)   (0<=j<4)

hold by 14k<=2p+13 and 4k<=p. Thus pack q disjoint four-point quadratic bases in the remainder. Each gives a two-dimensional space of degree-two moment symbols.

### 1.3 Higher Wronskian jets and the ordinary socle

Work over an algebraic closure K. For a space W of homogeneous binary forms of degree d<p and dimension >=r+1, the evaluations of the first r+1 jets at a generic projective point have rank r+1. For completeness choose r+1 independent dehomogenized polynomials and perform constant row operations to give them distinct degrees d_i<p. The leading coefficient of their ordinary Wronskian determinant is the product of their leading coefficients times the determinant of falling factorials (d_i)_j, 0<=j<=r. This is a Vandermonde determinant on the distinct d_i, nonzero in characteristic p. Its leading exponent is sum d_i-r(r+1)/2>=0. Hence the Wronskian is not identically zero. At a point z off its finitely many roots, prescribe the first r derivatives to be zero and the r-th to be nonzero. After the common linear change (X,Y)->(X,zX+Y), the form has exact Y-vanishing order r. The factorial r! is invertible. A common generic point works for any finite collection of spaces.

Choose a form of Y-order 2 from each of the c larger cubic spaces, Y-order 1 from each of the c smaller cubic spaces, and Y-order 1 from each of the q quadratic planes. The product has total degree and exact minimum Y exponent

    6c+2q = 2p-2,
    3c+q = p-1.

Thus its X^(p-1)Y^(p-1) coefficient is nonzero (product of the initial coefficients in Y). In the ordinary residue group algebra K[X,Y]/(X^p,Y^p) this is a nonzero socle element; all higher total degrees vanish. The quotient is invariant under invertible linear substitutions by Frobenius, so nonzero in the changed coordinates is enough. By the moment-symbol realization, the product of the actual pool factors is a nonzero scalar multiple of the sum of all residue group elements. It represents every residue target with at most one occurrence from each of q+2c=p-k pools. This proves (Rk)'s coverage assertion.

For available U,V of size <=k with equal residue sum, delete their union (<=2k occurrences). Correct their common negative residue in the remainder by C of size <=p-k. Both U+C and V+C have size <=p and zero residue; their lift sums are zero by short-badness (empty sublists trivially sum to zero). Subtract to obtain equal lifted sums. This proves the theorem.

## 2. Consequences for affine fibers and parallel pools

Call the last relation conclusion k-rigidity; the [universal two-term theorem](two-term-correction-wronskian-agent100.md) gives k=2 unconditionally. Suppose k-rigidity holds, including the conditional higher-order cases above.

For any collection of r<=k disjoint occurrence pools, each containing distinct types on some affine line, with all r lines parallel, let B_i be the set of their lifts. Every sum in B_1+...+B_r is an available r-term sum. All its residues lie on one affine line, and reduction is injective by k-rigidity. Hence the sumset has size at most p. Its stabilizer is trivial: a nonzero period with zero residue contradicts injectivity immediately, while a period with nonzero residue has order p² and its p-multiple is a nonzero period of zero residue. Kneser's addition theorem with trivial stabilizer gives

    1+sum_i (|B_i|-1) <= |B_1+...+B_r| <= p.

This is a parallel-pool excess cap at p-1, with no balancing or auxiliary correction needed.

For a line L with type heights m_a, put M_r(L)=sum_(a in L) min(m_a,r). Distribute these truncated occurrences cyclically through r pools, assigning a type to consecutive pool positions before advancing the cursor to the next type; each pool is squarefree. If M_r>=r all pools are nonempty, and otherwise the desired bound is trivial. Applying the excess cap gives

    M_r(L) <= p+r-1   (1<=r<=k).

In particular a line with all heights <=k has mass <=p+k-1; the number of types of height >=k on any line is <=floor((p+k-1)/k). More generally for parallel distinct lines L_i and nonnegative r_i with sum r_i<=k,

    sum_i max(0,M_(r_i)(L_i)-r_i) <= p-1,

by the same pool allocation, discarding empty pools (take M_0=0). These inequalities are unconditional at r=2 or sum r_i<=2. For instance support size plus repeated-support size on each line is <=p+1, and the sum of support sizes on two different parallel lines is <=p+1 when both are nonempty.

### Unconditional affine support bound

Every affine line has at most floor(2p/3) distinct residue types. Otherwise write its parameter set as A in F_p of size m>2p/3, and denote the lift of parameter a by x_a. For each nonzero d, the set E_d={a:a,a+d in A} has size at least 2m-p>=5. For distinct a,b in E_d with b not in {a-d,a+d}, the two available distinct-type pairs (x_(a+d),x_b) and (x_a,x_(b+d)) have equal residue sums. Two-term rigidity therefore makes x_(a+d)-x_a equal to x_(b+d)-x_b. The graph on E_d connecting non-neighboring distinct indices along the d-cycle is connected: otherwise a vertex in either part of a disconnecting partition would have all vertices of the other part among its at most two nonneighbors, forcing |E_d|<=4. So the difference delta(d) is independent of the chosen edge. Set delta(0)=0. Given d,e, the intersection A intersect (A-d) intersect (A-d-e) has size at least 3m-2p>0. A consecutive chain in this intersection gives delta(d+e)=delta(d)+delta(e), also for a zero difference by definition. Thus delta is a homomorphism F_p->G, with nonzero-residue delta(1). This is impossible because delta(1) has order p² while p delta(1)=delta(0)=0.

## 3. Stronger unconditional heavy affine-line obstruction

Suppose a nonzero affine line contains two distinct types a,b of heights at least p-3. They are linearly independent, since their line avoids 0. Let their lifts A,B be the corresponding basis of G. Every other type on this affine line has unique negative residue coefficients

    x = -u a - v b,   1<=u,v<=p-2,   u+v=p-1.

Call an occurrence pinned if u and v do not exceed the respective heavy heights. Then the occurrence together with u copies of A and v copies of B is a p-term zero-residue list, so its lift is exactly X=-uA-vB.

There cannot be two pinned extra occurrences, even of the same type. Write U=u_1+u_2,V=v_1+v_2, so U,V>=2 and U+V=2p-2. If U is p-2, p-1, or p, their pair residue is respectively 2a, a+b, or 2b. Each is an available heavy pair, whose lift is 2A,A+B,2B respectively. But the pinned pair lift -UA-VB differs from that heavy pair by a nonzero p-multiple of a nonzero heavy basis combination. For U=p-2, for example V=p, and the difference from 2A is -p(A+B); for U=p-1 it is also -p(A+B); for U=p the comparison with 2B gives the same. Hence the two-term rigidity theorem forbids all three cases.

If U>=p+1, then U-p and V are nonnegative and <=p-3, so we can take that many heavy copies. Together with the two pinned extras they give p terms with zero residue and lift sum -pA, nonzero. If V>=p+1 the same argument gives -pB. These cases exhaust all remaining values of U by the sum relation. Thus at most one pinned extra occurrence.

If both heavy heights are >=p-2, all extra types are pinned. Hence there is at most one extra occurrence of any kind on the line. In the p-3-height case the only possible unpinned residues are 2a-b or 2b-a: these are precisely the cases where u=p-2 or v=p-2 exceeds the corresponding height. If x=2a-b is present, x+b=2a in residues, so its lift is 2A-B by two-term rigidity. Two occurrences of this type would combine with p-4 copies of A and two of B to form p terms of zero residue and lift sum pA, impossible. The other unpinned type is symmetric. Each unpinned extreme thus occurs at most once. We obtain the explicit bound: two types of heights >=p-3 permit at most one pinned extra and at most one occurrence of each unpinned extreme; if both heights >=p-2, they permit at most one extra in total.

In particular the [maximal and near-maximal affine classifications of A63](affine-fiber-near-maximal-inverse-agent63.md) now give the improved **unconditional nonzero affine mass cap 2p-1** for Gate A at all p>=17. A mass-2p fiber would have two height-(p-1) types and two extras by the maximal classification, contradicting the preceding theorem. At mass 2p-1, one-point completion shows that the profile is a one-deletion of that maximal shape. Deleting a heavy occurrence would leave two heavy heights >=p-2 and two extras, likewise excluded. Thus a mass-(2p-1) fiber necessarily consists of two saturated types of height p-1 and exactly one other occurrence. These are new necessary conditions for large short-bad lists; the corresponding isolated-fiber constructions alone do not prove their global feasibility.

## 4. A translated-parabola concentration exclusion

An additional affine-geometric branch can be excluded without assuming higher-order rigidity. Any irreducible parabola (including one not passing through 0) has mass <=6p-5 in a short-bad list with height <=p-1. This follows from A63's [lifted pool socle obstruction](lifted-pool-socle-agent63.md), which permits factors supported on one occurrence, with the identity optional.

Suppose a parabola contains >=6p-4 occurrences. Reserve two distinct linearly independent nonzero residue types on it; existence follows from the height bound and the fact a line intersects the irreducible conic in at most two points. Select 6(p-1) of the remaining parabola occurrences and distribute cyclically into p-1 pools of six distinct points, possible by the height cap. In linear coordinates over K the parabola has parameterization x=t, y=alpha t²+beta t+gamma, alpha!=0. A translation of the parameter or an affine constant in y is allowed here: only the highest-degree polynomial moments matter. In each six-point pool take nonzero weights annihilating the univariate moments of degrees 0,...,4 with fifth moment nonzero, by Vandermonde. Every polynomial of degree <=2 in x,y restricts to degree <=4 in t, so the lifted group-algebra factor has order three. Its cubic symbol is Y²(a_i X+b_i Y), with a_i nonzero (the x*y² moment has leading degree five, the x³ and x²*y moments vanish). This works without the optional zero, even when 0 is not on the parabola. The two reserved independent residues plus the identity give a linear symbol Y. Their product with the p-1 cubic factors has total degree 3p-2 and nonzero X^(p-1)Y^(2p-1) coefficient (product of the a_i). These are p disjoint occurrence pools. A63's lifted socle obstruction, invariant under linear changes over K, gives a short good block, contradiction. For a parabola through 0 the earlier bound 5p-4 is stronger; the novelty here is the affine parabola avoiding 0. This does not exclude arbitrary non-parabolic conics avoiding 0 or the conic-plus-one concentration branch.

## Evidence and remaining work

[Lean scalar supplement](../sims/HigherCorrection100.lean), exact blob 9297ca4369774f8b4c8b777a06f48df5ae3cb4c8, checks 11 named arithmetic statements with Lean 4.36.0-rc2 --trust=0, only standard axioms (propext, Quot.sound, and where listed Classical.choice). Includes the full k range, all matroid rank margins, degree/jet budget, concentration margins, affine pinned-pair wrap arithmetic and dense-line intersection sizes. The mathematical geometric, matroid, Kneser and group-algebra proofs remain analytic, not fully Lean formalized. All external inputs and this theorem await independent review and external priority confirmation. No original-solution count change. The new uniform restrictions leave concrete concentrated profiles to tackle and give higher-order lift rigidity on every other profile, but not a proof of the unrestricted gate.
