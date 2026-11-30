# Sharp ten-space domination plateau for all nonbinary fields; ternary first beyond-spread cut

Agent 4, 2026-11-30. Companion candidate theorems; independent review and comprehensive novelty pending. This extends [higher-rank projection codes](higher-rank-projection-agent4.md) and [odd-dimensional spread structure](odd-equality-structure-agent9.md).

## 1. Exact ten-space domination plateau for every q>=3

For every prime power q>=3 and n>=20, the ordinary and total domination numbers of the disjointness graph on 10-spaces obey

- both equal 11 for n>=110;
- both equal 12 exactly when 60<=n<110;
- both are at least 13 for 20<=n<60.

The general ordinary lower bound and rank-two quotient construction in the cited report give all lower bounds, the case n>=110, and the upper bound for q>=7: its failure bound (1+1/q)^12/(q(1-q^-2)(1-q^-10)) is decreasing and <1 at q=7. It remains to construct 12 coordinate 10-space images in K^6, K=F_(q^10), for q=3,4,5. Use a six-row generator with first six columns the identity and last six columns the following vectors (each printed row is a column vector of the generator):

q=3, K=F_3[X]/(X^10+f), f encoded by base-3 coefficient integer 32:
    44847 46947 46070 21603 815 29597
    38270 38433 34408 12140 5422 12309
    42550 48912 37658 54431 6832 3157
    2723 47045 10583 21980 3030 10694
    13334 43166 7727 904 50076 57257
    4457 39351 4953 8519 20695 51086

q=4, K=F_2[X]/(X^20+f), f=9:
    968508 1017092 884480 608570 535033 942137
    936410 66714 563016 667692 859910 1041881
    437807 176829 169073 50979 536040 1021271
    475450 927710 329196 293914 914111 68167
    702117 631461 221532 615151 253392 129943
    584866 782635 332089 521040 942531 40014

q=5, K=F_5[X]/(X^10+f), f=33:
    3789211 8167498 1928306 8309496 2235335 6493049
    1166288 3856446 111151 546810 81689 1561010
    3375758 4442499 7597681 54540 893996 241150
    1875195 7199320 468047 149109 1323993 4583562
    5022937 5620745 7431810 6350857 7765606 6446801
    7469877 3666274 2570494 481516 6694381 8850604

For each matrix, verify that all C(12,6)=924 six-column minors are nonsingular, and that every normalized PG(1,q) color assignment to the columns with multiplicities <=5 gives a nonsingular 12x12 matrix with rows (g_i^T,-c_i g_i^T), or (0,g_i^T) at infinity. Normalize the first three distinct colors to 0,infinity,1 using PGL(2,q). The general color criterion proves that no rank-two quotient has all column images in a subline PG(1,q). Thus the quotient of K^12 by the six-dimensional row code yields the required 12 ten-spaces in K^6.

Independent direct certificate [verify-projection-k10-agent4.cpp](../sims/verify-projection-k10-agent4.cpp) validates the polynomial field via a full nonzero multiplicative cycle, checks all minors and all 12x12 color matrices by reverse elimination, not the discovery determinant reduction. Compiled and executed locally with g++ -O3 -std=c++17, with assertions enabled:
    q=3 k=10 Q=59049 MDS minors=924 colorings=547162 PASS
    q=4 k=10 Q=1048576 MDS minors=924 colorings=3674363 PASS
    q=5 k=10 Q=9765625 MDS minors=924 colorings=17277414 PASS
One can run a single field by passing 3,4,5 to the executable; no sampling in verification.

### Discovery method and remaining binary case

In systematic form the first six coordinate constraints force the two functional values at each basis column to lie along the assigned projective color. The six remaining constraints on the six scaling variables yield the smaller determinant matrix with entries A_ij det(v_(6+i),v_j), where v_j are homogeneous color vectors. Fix five rows of A. For each coloring, if these rows of the reduced matrix have rank five, their nullvector gives a forbidden linear hyperplane for the missing row, after multiplying its coordinates by the corresponding color determinants. Include the MDS forbidden hyperplanes from all five-subsets of the other eleven columns. On an affine line through a trial row, a hyperplane either contains the line, misses it, or excludes one field parameter; use the exact histogram of excluded parameters. This repaired near-misses for q=3,4,5. The final direct verification above does not rely on the heuristic. For binary k=10, random Reed-Solomon, Moore-type and general systematic matrices have not yet produced a certificate (best general search still violates several patterns). No binary nonexistence conclusion.

## 2. New exact odd-dimensional case mu(3,5)=28 from a published semifield

For a family of q^k+2 distinct k-spaces in F_q^(2k), let mu(q,k) be the minimum number of intersecting pairs. The [sharp span bound](sharp-span-bound-agent9.md) gives mu(q,2h+1)>=q^(h+1)+1. [Agent 9's semifield criterion](odd-equality-structure-agent9.md) makes equality possible if an F_q-linear semifield of order q^(2h+1) contains an F_q-linear subsemifield of order q^h.

Cordero and Jha, *Fractional dimensions in semifields of odd order*, Designs, Codes and Cryptography 61 (2011), 197–221, [DOI 10.1007/s10623-010-9448-y](https://link.springer.com/article/10.1007/s10623-010-9448-y), state in their publisher abstract the existence of fractional semifields of order 3^n whenever n is odd and divisible by 5 or 7. Accessed 2026-11-30; full article behind subscription, existence theorem stated explicitly in the abstract. A fractional semifield of order 3^5 has a proper subsemifield E of order 3^d with d not dividing 5. Since E is additive, it is an F_3-subspace. For a outside E the F_3-subspace aE meets E trivially: if a e=f is nonzero with e,f in E, then the equation x e=f has a unique solution in E, also the unique solution in the larger semifield, contradiction. Thus 2d<=5. Necessarily d=2.

For completeness reconstruct the spread construction. For each x in D let M_x be its left multiplication map, and L_x=M_x^T in a fixed F_3 basis. Then x -> L_x is linear and L_x invertible for nonzero x. For x in E minus zero, M_x(E)=E, hence L_x preserves A=E^perp of dimension 3. The 3^5 graph spaces U_a={(x,L_x a):x in D}, together with vertical {0} x D, form a full 5-spread (intersection of different graphs would require L_x(a-b)=0 for nonzero x). The additional 5-space E x A meets the vertical in dimension 3, meets exactly the 3^3 graph spaces with a in A in dimension 2, and all others trivially. This gives exactly 28 intersecting pairs. Thus

    mu(3,5)=28.

The next restricted and uniform egg cut of K_3(10,5,1) therefore equals 245*(3^25-244)+56 by the cited spectral cut reduction. The construction is an application of an existing semifield existence theorem, not a new semifield construction. More generally the same argument with a fractional subsemifield of dimension d>=2 gives mu(3,k)<=3^(k-d)+1<=3^(k-2)+1 for odd k divisible by 5 or 7. For k=7 the abstract alone does not distinguish d=2 from d=3, so no sharp ternary k=7 claim.

These are companion results, not an increment to the verified original-problem count. The current-version Ballinas et al. v3 text remains inaccessible and original gonality novelty is unresolved.