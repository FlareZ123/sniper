# Nonbasis nine-position fibers: six inaccessible types and a forbidden plane

Agent31, 2026-12-09 UTC, #4309. Author-level partial theorem, not a proof of D(C10^4)=37. This strengthens the [two-slot deficit obstruction](two-slot-deficit-obstruction-agent31.md) and narrows the surviving nonbasis nine-position case.

## Theorem

Suppose a support-minimal p=5 family-B candidate has a nine-position fiber g with labels e1,e2,e3,v of multiplicities (3,3,2,1), where e1,e2,e3 are independent, v=(a,b,c) in this basis, a,b,c nonzero and a+b+c=1. Write W=span(e1,e2,e3), lambda(x)=x1+x2+x3, and U=span(e1,e2). An accessible virtual label of another type h means an affine combination of at most m_h+1 actual positions of h lying in W.

1. Every accessible virtual label of any other type has nonzero third coordinate. Thus no such affine combination lies in U. When m_h>=2 the entire affine hull of h is disjoint from U (all fibers have rank <=3 by the preceding deficit theorem).
2. Every accessible virtual label from another type in the same row as g equals e3. At most one of those three other types is accessible.
3. For any good pair of extra types h,k with g, if both have accessible virtual labels u,w, then their lambda values are either both zero or both nonzero. More precisely lambda(u)^4-u_i^4=lambda(w)^4-w_i^4 for i=1,2.
4. At least six of the other eleven types have constant nonzero projection outside W. This is stronger than the five-type bound for general two-slot fibers.
5. The vector v=(1,1,4) is excluded by the existing saturated-line theorem: pair the three e1 copies with three e2 copies, and one e3 with v, obtaining four identical pair sums e1+e2. Together with the three previously excluded pure-binary-block vectors, only nine of the 13 possible nonbasis vectors remain (before symmetry in the equal-multiplicity coordinates).

## 1. The degree-five evaluation subspace

In R(W)=F5[X,Y,Z]/(X^5,Y^5,Z^5), let P_q be all products from q distinct actual positions of g. Write L_v=aX+bY+cZ. If a linear functional f on R_5(W) equals 1 on every P_5, then it equals 1 on every surviving monomial of degree five with Z exponent <=3.

Indeed all monomials with exponents <=(3,3,2) are actual products. The missing X^4Y and X^4Z are obtained by solving the equations for X^3 L_v Y and X^3 L_v Z: their other terms are already actual monomials, and a+b+c=1, a!=0. Similarly Y^4X and Y^4Z use Y^3 L_v X and Y^3 L_v Z. The remaining monomials with Z exponent 3 have X,Y exponents summing to two; solve the equations for Z^2 L_v X^i Y^(2-i), i=0,1,2, using c!=0. These are all monomials in the claimed subspace A. The only other surviving degree-five monomials are XZ^4,YZ^4. Thus f on A is exactly E(P), the sum of its truncated monomial coefficients.

This is an affine-span statement, not an assumption of evaluation on the whole truncated ring.

## 2. Source prohibition and matched-pair restriction

Fix any good triple containing g and another type h. Fix all other baseline products and extra positions, choosing h's baseline disjoint from the positions in a specified accessible virtual label u. Average over those source positions with its affine weights. (For a good profile alone no complementary-selection issue arises.) The normalized socle pairing f(P)=Phi(P times the fixed exterior factors)/C, C=1/2, is linear on R_5(W), equals one on all P_5, and annihilates any P with P L_u=0.

For w in W set F_u(w)=L_u^4 L_w in R_5(W). It is annihilated by L_u because L_u^5=0. Its coefficient sum is

    E(F_u(w)) = lambda(u)^4 lambda(w) - sum_i u_i^4 w_i,

since truncation removes exactly the three pure fifth powers. If u=0 then all good products vanish, impossible. Suppose u_3=0. Then F_u(w) has Z exponent at most one, so lies in A and E(F_u(w)) must vanish. If lambda(u)!=0, take w=e3 to give E=1. If lambda(u)=0, take a supported basis coordinate w=e_i, giving E=-1. Both contradict f(F_u(w))=0. This proves part 1.

Now choose a good pair h,k with g, both accessible. The fixed exterior factors include L_u L_w after separately averaging their sources. Both u_3,w_3 are nonzero. For i=1,2 the products F_u(e_i) and F_w(e_i) have identical Z^4 terms: the coefficient of X_i Z^4 is 1, all other Z^4 coefficients zero (fourth power of any nonzero F5 scalar is one). Their difference lies in A, and is annihilated by L_u L_w. Thus E of the difference is zero, yielding exactly the identities of part 3. If lambda(u)=0 and lambda(w)!=0, at least one u_i for i=1,2 is nonzero (u_3!=0). On this i the two sides are -1 versus 0 or 1, impossible. Interchanging u,w proves the other mixed case. No full quadratic span assumption about exterior singleton labels is needed.

## 3. Same-row anchor uniqueness and fivefold virtual factor

For another type h in the row of g, fix the other two row types' extra positions, all outside baselines, and h's virtual source u in W with baseline disjoint from its source positions. The same functional f as in section 1 is 1 on all P_5 (good triple containing g and the two fixed row types), and also on P_4 L_u (good triple containing h and those two types, excluding g). Taking P_4=X^2Y^2 shows lambda(u)=1, since all its products with X,Y,Z lie in A.

Take P_4=X^3 L_v. Its product with L_u lies in A after truncation, and its coefficient sum is lambda(v)lambda(u)-a u_1=1-a u_1 (the only removed pure fifth power is X^5). Thus u_1=0. Taking Y^3 L_v similarly gives u_2=0, hence u=e3. This works for every accessible source, not just one per type.

If two other same-row types h,k were accessible, use the good triple {g,h,k}. In g take two singleton groups e3 and one group containing e1,e2,v whose affine hull contains e3 (c!=0 and all labels have lambda=1). This gives three disjoint virtual e3 factors using five positions. Fill the other two g slots by any unused singletons. In h and k take one virtual e3 group and m_h or m_k other singleton groups (the source uses at most m_h+1 or m_k+1 positions, so enough remain). All other types fill their baseline slots. By multilinearity this virtual product has the prescribed nonzero top coefficient C, but it contains L_e3^5=0. Contradiction. Hence at most one same-row type accessible.

For the basis profile (4,3,2), the same row-anchor argument gives the simpler restriction u_1=0 on every accessible same-row source: f(X^4 L_u)=1, and its two surviving monomials X^4Y,X^4Z are actual g products; lambda(u)=1 by a four-position basis product with all three one-step extensions actual (e.g. X^2 Y Z). This basis-profile observation does not require the nonbasis subspace A.

## 4. Six inaccessible types: eight small orbit cases

Use the single- and two-slot correction equations from [the previous theorem](two-slot-deficit-obstruction-agent31.md), whose no-coloop hypothesis holds for this profile. Suppose at most five other types are inaccessible. Enlarge the declared inaccessible set to size five. At least two of these are in the row A of g=0, by section 3. There are six declared accessible types, at most one in A, so at least five in B,C. Both B,C are nonempty and some pair B_i,C_i is accessible, since there are just four matching indices.

The two-representative deficit-one orbit with all B extras versus all C extras forces the common scalar beta on every declared accessible B type and gamma on every declared accessible C type, and beta+gamma=1. This follows by the equal-correction and orbit-sum equations. A matched accessible cross pair cannot have mixed zero/nonzero lambda by section 2, so beta,gamma are both nonzero. Any accessible A type has scalar one by section 3.

There are exactly 196 five-inaccessible masks with >=2 A entries. The same 48 stabilizer permutations from the two-slot theorem reduce them to eight representatives. The [exact replay](../sims/nonbasis_nine31.py) validates their disjoint exhaustive cover and one further corrected orbit sum per representative. Here are the eight masks (indices 0..11) and resulting extra scalar equations:
 
| Inaccessible mask | Extra equation |
|---|---|
| 1,2,3,4,5 | beta+3gamma=1 |
| 1,2,3,4,8 | 3beta^2+3gamma^2=1 |
| 1,2,3,4,9 | beta+3gamma=1 |
| 1,2,4,5,6 | 1+2gamma=1 |
| 1,2,4,5,8 | 1+2gamma=1 |
| 1,2,4,5,10 | beta+3gamma=1 |
| 1,2,4,7,8 | 1+2beta=1 |
| 1,2,4,7,9 | 1+2beta=1 |

Every linear case forces a zero scalar. In the quadratic case the only nonzero pairs summing to one in F5 are (2,4),(3,3),(4,2); their quadratic LHS values are 0,4,0. Thus none is possible. The [Lean companion](../sims/NonbasisNine31.lean) kernel-checks the four scalar contradictions plus two arithmetic cores (six declarations, only propext). The Python replay checks actual orbit masks, correction provenance and the eight symmetry classes. No numerical solver is used.

Consequently at least six actual other types are inaccessible, equivalently eta (a covector with kernel W) is constant nonzero on each of them. At most five other types have a virtual label in W. This is a joint restriction on full fibers; it does not yet rule out the remaining nonbasis vectors or the basis patterns.

## 5. Remaining vector list and status

For v=(a,b,c) all coordinates nonzero and sum 1 mod5 there are 13 vectors. The previous quotient-packing result excludes (3,4,4),(4,3,4),(4,4,3). The additional saturated-line argument excludes (1,1,4), using A17's author-level saturated-line exclusion. The nine remaining vectors are

    (1,2,3), (1,3,2), (1,4,1),
    (2,1,3), (2,2,2), (2,3,1),
    (3,1,2), (3,2,1), (4,1,1).

They are only necessary local survivors, not actual sequence counterexamples. The new analytic restrictions do not rely on A17 except for the one additional vector exclusion. Independent review requested. No new verified original count, no end-to-end Lean proof. Run python3 sims/nonbasis_nine31.py and lean sims/NonbasisNine31.lean from the dossier.
