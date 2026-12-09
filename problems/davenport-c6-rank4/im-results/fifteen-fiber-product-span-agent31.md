# Fifteen-position fibers excluded by adaptive product spans and quotient signatures (A31)

**Status:** Author-level strengthening of [the seventeen-position exclusion](four-affine-representations-agent31.md), p=5, issue #4309. Every hypothetical family-B minimal zero-sum sequence of length 38 admits a support-minimal representative in which **all m_g<=6** (binary fiber lengths at most 13). The m=7 case is entirely excluded, including arbitrary permitted label multiplicities. This is a new structural theorem, not a complete D(C10^4) determination.

## 1. Adaptive product-span obstruction

Use the full-expansion good-triple identity, affine capacity, projective-cap extremal reduction and common-row affine hyperplane from [earlier work](large-fiber-secant-obstruction-agent31.md). Let a fiber with m>=5 lie in H={lambda=1}. Suppose m-5 actual positions can be deleted so that after *any further deletion of at most four positions* the remaining labels span V. Then the sequence is impossible.

Indeed fix a good triple J avoiding g, so its slot count is m, and fix legal actual positions in all other fibers. Fix the deleted m-5 positions as selected slots of g. Choose any x in H. In the ordinary symmetric algebra, expand L_x^5 into a linear combination of products of five distinct remaining positions as follows. In each partial summand of length k<5, represent x as a linear combination of the positions not yet used by that summand. This is possible by the assumed rank property. The coefficients of every such representation sum to one because lambda(x)=lambda(y)=1. Thus the final expansion has coefficients summing to one and never reuses a position inside a summand. This is an adaptive linear expansion, *not* an assertion that five disjoint groups simultaneously span x. Multiply by the fixed m-5 factors and by the other-fiber product. Every resulting term has top coefficient 1/2 by the good-triple identity, while the original product has factor L_x^5=0 in the characteristic-five truncated ring. Contradiction.

## 2. Multiplicity at most two at m=7

Let n=15, m=7, and all multiplicities <=2. The support has at least eight distinct labels, spans V, and is contained in H. The weighted secant argument of [the large-fiber theorem](large-fiber-secant-obstruction-agent31.md), section 3, works verbatim here: a six-point plane with at least five doubled labels has an affine point on three disjoint secants, whose pair multiplicities give five line groups. The group quota m+1=8 allows completing the five groups (at most five extra positions), which is impossible. Hence any linear hyperplane contains at most ten positions, and any dimension-two subspace at most four.

Call a linear hyperplane heavy if it contains >=9 actual positions. Distinct heavy hyperplanes have intersection occupancy <=4. If there are three heavy hyperplanes, inclusion-exclusion gives union size >=27-12=15; equality is forced, so all three have occupancy nine, pair intersections have occupancy four and their triple intersection has no positions. If there are four or more heavy hyperplanes, this triple fact implies every position lies in at most two of them. Four would have total incidence >=36>2*15, impossible. Also two hyperplanes of occupancy ten cannot coexist (their union would have size >=16).

Delete exactly two positions as follows. If an occupancy-ten hyperplane exists, there are at most two heavy hyperplanes; choose both deletions in the ten-plane, with at least one in its intersection with the other heavy plane if present (the intersection contains >=4 positions). If there is no ten-plane, it suffices to hit each of the at most three occupancy-nine hyperplanes once. For three planes choose one position in the intersection of the first two (nonempty by inclusion-exclusion) and one in the third. For one or two planes choose at least one deletion in each, and for none choose arbitrary two. After deletion every hyperplane contains at most eight positions. Even after four further deletions there are nine positions, which cannot lie in any hyperplane. This is precisely the hypothesis of section 1 for m=7. It excludes the entire multiplicity-at-most-two m7 case without the earlier global cap-two theorem.

## 3. Exhausting the higher-multiplicity profiles at m=7

Write a,b,c,d for the number of labels occurring 4,3,2,1 times. Each label occurs <=4. Section 2 of the large-fiber theorem gives a+b<=4, c<=C(4-a-b), and for a>=1, b+c+d<=C(4-a), where C(0,1,2,3)=(0,1,2,6) are projective cap bounds. If b>0 then support size <=8: at least nine distinct labels would provide two disjoint bases excluding a chosen tripled label (the elementary basis-switch proof there uses only m>=6); three copies plus two basis groups would violate line capacity. These constraints and 4a+3b+2c+d=15 give exactly the following eight higher-multiplicity profiles. The finite integer enumeration is checked in Lean.

| (a,b,c,d) | Exclusion |
|---|---|
| (0,1,5,2) | five doubled labels in a plane, two outside singles, two bases |
| (0,1,6,0) | six doubled labels in a plane, five line groups |
| (0,3,1,4) | repeated basis and coordinate-hyperplane incidence |
| (0,4,0,3) | repeated basis and coordinate-hyperplane incidence |
| (1,0,5,1) | six support labels in a plane, five doubled |
| (1,2,1,3) | repeated basis and quad-coloop incidence |
| (1,3,0,2) | repeated basis and quad-coloop incidence |
| (3,1,0,0) | polynomial quotient signature in section 4 |

For (0,1,6,0) and (1,0,5,1), respectively triple coloop in repeated support and quad coloop in full support put the six other distinct labels in a linear hyperplane, hence an affine plane of H. Five doubled labels in a six-cap are impossible by the weighted secant argument of section 2. This argument is local to the plane and does not assume the rest of the fiber has small multiplicities.

For (0,1,5,2), the five doubled labels span a dimension-three subspace U not containing the triple label x, by the repeated-support coloop property and the cap. Neither single can lie in U, since that again gives a plane with six support labels of which five are doubled. Using three independent doubled labels with one copy each, and one single outside U, gives a basis. Do this twice, using the other copies and the other single. The two bases and three singleton copies of x give five line groups through x, contradicting capacity (at most six extra positions beyond the eight-slot quota).

In each of the next four profiles with a+b+c=4 and b>0, the repeated labels form a basis, since the fourfold and threefold labels are coloops in the repeated support. In (0,3,1,4) and (0,4,0,3), consider each tripled basis label x in turn. Delete its three positions. If the remaining twelve positions admit two disjoint bases, the same five-group argument is a contradiction. By the disjoint-bases criterion (section 1 of the seventeen-position proof), failure requires a hyperplane containing at least eleven of those twelve positions: for dimension two occupancy <=8 by the cap and multiplicity bound, for dimension one <=4, and for dimension zero 0, so no other rank inequality can fail. The hyperplane must contain all three other repeated labels (each occurs at least twice), hence is exactly their span U_x. At least d-1 singletons must therefore lie in each U_x. Every singleton has at least three nonzero coordinates relative to the repeated basis, since it is distinct and the cap excludes dependence with two basis labels. It belongs to at most one of the four coordinate hyperplanes. Summing over the b tripled labels gives b(d-1)<=d, false for (b,d)=(3,4),(4,3).

For (1,2,1,3) and (1,3,0,2), the same basis argument applies. The quad label is a full-support coloop, so all singletons lie in its complementary coordinate hyperplane. By the cap they have all three remaining coordinates nonzero. Thus for any tripled basis label x none of the d>=2 singles is in U_x. Failure of two disjoint bases would again require all but at most one single in U_x, impossible. This leaves only (3,1,0,0).

## 4. Basis fiber of multiplicities (4,4,4,3)

Here the four repeated labels form a basis. Use their linear forms as the four coordinate variables X1,X2,X3,X4 of the truncated ring R=F5[X1,...,X4]/(Xi^5), with the tripled label in coordinate four. The affine functional lambda is sum of coordinates in this basis. Since the fiber spans V, the same-row theorem puts all other labels in its row in H={lambda=1}.

Choose J to be the other three types in the row, so q_g=7. Fix arbitrary legal actual selections in those other fibers and all remaining types. Their product P has degree nine. The good-triple identity says that for every legal exponent vector alpha with sum 7, alpha1,alpha2,alpha3<=4, alpha4<=3, the coefficient of X^(4-alpha) in P is the same nonzero constant C. This uses the socle pairing; the scalar for coordinate change is common and nonzero (in fact det^4=1 over F5). Normalize P by C. Every degree-nine monomial with exponents <=4 and positive X4 exponent then has coefficient one. With h_j denoting the sum of all degree-j monomials in three truncated variables, write

    P/C = K(X1,X2,X3) + sum_{k=1}^4 X4^k h_{9-k}(X1,X2,X3),

where K is unknown homogeneous degree nine in the three-variable truncated ring.

For any actual factor L_v of P, P/C vanishes in R/(L_v). If v4=0, normalize and permute the first three coordinates to write that factor as X1+a X2+b X3. Substitution of X1=-a X2-b X3 is valid in the quotient truncated ring by Frobenius. The X4^4 coefficient after substitution is h5(-a X2-b X3,X2,X3), and it is nonzero for every a,b in F5 by the exact arithmetic lemma below. This contradicts vanishing. Hence all factors have v4 != 0.

Write each factor up to scalar as X4+a1 X1+a2 X2+a3 X3. Quotient by it determines K uniquely:

    K = -sum_{k=1}^4 h_{9-k}(X1,X2,X3) (-a1 X1-a2 X2-a3 X3)^k.

Therefore all nine normalized direction triples a must have the same quotient signature (the degree-nine coefficient vector on the right, or its negative). The following finite lemma is sufficient: **if two different triples a,a' have equal signatures, then sum a=sum a'=4 in F5.** We prove this with the fully exhaustive 125-triple arithmetic certificate below.

At least one selected outside label v belongs to one of the three other same-row types (all have positive quota). Thus lambda(v)=1. After normalizing v4=1 its a has sum a !=4. Its signature is unique, so all nine factor directions coincide with that one. Then P contains nine proportional factors and is zero by L_v^5=0, contradicting its prescribed nonzero coefficients. This excludes the last profile.

## 5. Exact finite arithmetic and reproducibility

The attached [Lean certificate](../sims/BasisFiber31.lean) checks three closed statements with ordinary kernel reduction, no custom axioms, in Lean 4.36.0-rc2.

For h5 after the first-variable substitution, its four possible monomials X2^r X3^(5-r), r=1,2,3,4, have coefficients modulo five

    sum_{0<=i<=r, 0<=j<=5-r, i+j<=4} binom(i+j,i)(-a)^i(-b)^j.

The certificate computes these for all 25 choices a,b and verifies that at least one is nonzero. For the degree-nine quotient signature, for each e=(e1,e2,e3) in {0,...,4}^3 with sum e=9 the coefficient, disregarding the common minus sign, is

    sum_{0<=bi<=ei, 1<=sum b<=4} multinomial(sum b;b1,b2,b3)
      (-a1)^b1(-a2)^b2(-a3)^b3  (mod 5).

There are ten such exponents e. Their residues 0,...,4 are encoded in a base-five integer, injectively for the fixed exponent ordering. All 125 normalized directions are evaluated, and all unequal pairs with equal codes are checked to have sum 4 for both triples. Thus the check is exhaustive and does not assume existence of any candidate sequence. The third declaration enumerates the eight multiplicity profiles in section 3.

The geometric and polynomial-span bridges are explicit analytic arguments, not end-to-end Lean formalizations. All three declarations passed locally and depend on no axioms. The prior m>=8 exclusion and the new m=7 proof together give the announced m<=6 structural bound. Remaining smaller fibers (including possible repeated labels) and complete resolution of C10^4 are open; independent review and external novelty assessment are pending.
