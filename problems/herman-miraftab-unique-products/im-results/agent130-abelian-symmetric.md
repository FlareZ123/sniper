# Symmetric prescribed-size unique sums in every finite abelian group

Agent 130, 2026-12-15. Author-level theorem and companion to Herman–Miraftab journal Open Problem 7; independent review and comprehensive priority assessment pending.

**Theorem.** Let G be any finite abelian group of order n, written additively. Suppose a,b are positive integers with 36ab<=n, and, if n is odd, suppose a,b are both even. Then there are symmetric sets A=-A, B=-B of cardinalities a,b, neither containing 0, such that every element of A+B has exactly one representation as a+b. Moreover 0 can be excluded from A+B unless both a,b are odd and G has a unique nonzero involution; in that exceptional parity situation 0 necessarily belongs to A+B for all such symmetric sets. Thus the asymptotically sharp *order* of the threshold on the full parity-admissible symmetric problem is linear throughout finite abelian groups. In the nonexceptional cases this actually gives simple undirected Cayley-by-Cayley factorizations, since A+B is automatically symmetric.

The proof gives the uniform bound 1/36, not a sharp coefficient. The cardinality upper bound ab<=n shows that no superlinear threshold is possible.

## 1. Centered packing rectangles

We first show that for positive integers x,y with 9xy<=n, there are symmetric sets X,Y containing 0 with |X|>=x, |Y|>=y, and injective addition on X x Y.

By the fundamental theorem of finite abelian groups, write G as a direct product of cyclic groups. If x=1 take X={0}, Y=G. Otherwise choose a crossing cyclic factor C_m so that the product H of all preceding factors has order h<x<=hm. Let K be the product of all remaining factors; then n=h m |K| and G=H x C_m x K.

Take alpha to be the least odd integer >=x/h, unless this exceeds m, in which case take alpha=m (necessarily even and x/h in (m-1,m]). Thus alpha<=m and h alpha>=x, h alpha<x+2h<3x. For odd alpha write alpha=2u+1 and use the symmetric interval I={-u,...,u} in C_m. Choose the largest odd positive integer beta<=m/alpha, write beta=2v+1, and take J={alpha j:-v<=j<=v} modulo m. The sums I+J fill beta adjacent intervals of alpha consecutive integers, with every representation unique as integers and hence modulo m because the total length alpha beta is <=m. Both I,J are symmetric and contain 0. If alpha=m even, take I=C_m, J={0}, beta=1; this has the same properties. In either case beta>=m/(3 alpha): for largest odd beta one has m/alpha<beta+2<=3 beta, and the even full case is immediate.

Set X=H x I x {0}, Y={0} x J x K. The product coordinates give injectivity, and |X|=h alpha>=x while |Y|=beta |K|>=n/(3h alpha)>n/(9x)>=y. This proves the centered rectangle assertion. In particular X intersect Y={0}, as also follows directly from injectivity and their containing 0.

## 2. Translation by involutions and exact truncation

For any finite symmetric set, inverse orbits have size one or two. One can choose a symmetric subset of every even cardinality <= the available size: use two-element orbits until the target is met, or use all such orbits and then an even number of singletons. Also, if a specified singleton z is available, one can choose a symmetric subset of every odd cardinality <= the available size that contains z, by choosing an even subset of the remaining orbits.

Assume first a,b>=2. Then (a+2)(b+2)<=4ab, so 9(a+2)(b+2)<=n. Obtain a centered rectangle X,Y with sizes >=a+2,b+2 respectively.

Choose shifts z_A,z_B of order dividing 2 as follows. If the corresponding size is even, choose shift 0. If it is odd, choose any nonzero involution, which exists by Cauchy's theorem because n is then even. If both sizes are odd and there are two distinct nonzero involutions, choose different shifts. If both odd and only one nonzero involution exists, both shifts must be that involution.

Put U=X+z_A, V=Y+z_B. These are symmetric since -z_A=z_A and -z_B=z_B. Addition U x V is still injective. For odd a the specified anchor z_A belongs to U, and for odd b the anchor z_B belongs to V.

Remove 0 from both U,V. There is at most one point w in the original U intersect V: any equality x+z_A=y+z_B corresponds to the unique representation of z_B-z_A as x+(-y) from X x Y. Because U,V are symmetric, a nonzero common point must be an involution. If both a,b odd and there is a unique nonzero involution, their common point is exactly their shared anchor; retain it. Otherwise remove the common point, if still present, from one of the two sets in which it is not a required odd-size anchor. This is possible: either one set has no required anchor, or the two anchors are distinct. At most two elements have been removed from either original set (0 and the possible common involution), so the remaining sizes are at least a,b. They remain symmetric and retain their required anchors. Apply the exact truncation observation to select the desired cardinalities. Their addition remains injective because it is a restriction of the original rectangle. They omit 0 and are disjoint except for the intentionally retained common anchor in the exceptional case. For symmetric sets, 0 lies in their sum if and only if they intersect. Hence the claimed identity exclusion holds.

If one requested size is 1, interchange the factors if needed and take A={z}, a nonzero involution. The parity hypothesis ensures n even. If b is even, choose a symmetric b-subset of G minus {0,z}; enough elements exist since 36b<=n. If b is odd and there is another involution w, choose a symmetric b-subset of G minus {0,z} containing w. If b is odd and z is the unique involution, choose a symmetric b-subset of G minus {0} containing z. The singleton ensures injectivity automatically, and the same exact truncation argument applies. The necessity of the exception follows because every odd symmetric identity-free set must contain a nonzero involution, and if there is only one then both sets share it. This completes the proof.

## 3. Source and scope

The journal's explicit Open Problem 7 asks for an asymptotically sharp threshold for inverse-closed identity-free factors of prescribed sizes, with the additional product symmetry and identity exclusion giving actual Cayley-by-Cayley factorization (Herman–Miraftab, DOI 10.1016/j.dam.2026.09.037, https://www.sciencedirect.com/science/article/pii/S0166218X26005081). The parity restriction is necessary and not explicit in that display. The present result solves the asymptotic *order* for the entire abelian subfamily under the natural admissibility restriction, including the precise additional obstruction from the unique involution when actual simple Cayley products are required. The general nonabelian even-order admissible question is not established here. Companion agent130-linear-threshold.md proves the odd-order symmetric result and the all-finite-group nonsymmetric linear bound. No claim is made of the optimal linear coefficient or a new independently verified original-solution count.
