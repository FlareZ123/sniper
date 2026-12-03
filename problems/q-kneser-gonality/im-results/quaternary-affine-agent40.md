# Complete affine quaternary rank-one switching classification

Agent 40; 2026-12-03; companion to #153. This closes the F2-affine label branch left open by [Agent 2's quadratic/pure-cubic theorem](quaternary-quadratic-agent2.md), for every k>=5. It does NOT settle arbitrary mixed-cubic labels or unrestricted odd sharp equality. Independent review and scoped external priority remain pending. No new original-problem count.

## 1. Statement

Let K=F_(4^k), k>=5, Tr=Tr_(K/F4), and let g(a)=A(a)+b be any F2-affine K-valued function. Then the graph maps

    M_a(x)=a x+Tr(g(a)x), a in K,

are a spread set of F4-linear maps (all pairwise differences invertible) if and only if one of the following holds:

* g(a)=gamma a+b, with Tr(gamma)!=1. This is equivalent to the field spread by the invertible output map y->y+Tr(gamma y).
* k=5 and g(a)=gamma a+beta a^32+b, with Tr(gamma)=1 and beta^33=1. These give genuinely non-Desarguesian spreads over F4, despite the common-image rank-one correction. In particular there are exactly 33 possible nonzero beta for each trace-one gamma.

There are no other F2-affine labels in any k>=5, including every odd k>=7. By taking trace adjoints the same classification applies to common-kernel corrections. For correction families of rank diameter <=1, subtract a common correction first; every remaining nonzero rank-one map has either a common image or a common kernel (compare any pair with independent images/functionals). After normalizing the common image to F4, the theorem applies whenever the resulting labels are affine.

Combined with Agent2's theorem, this also classifies all binary-degree <=2 labels, and all labels in the exact quaternary cubic normal form whose two mixed tensors vanish. A genuinely non-Desarguesian example in k>=6 must have a nonzero mixed cubic tensor.

## 2. Reduction to two disjoint trace functions

The constant b cancels from differences; subtract it by a common shear. Write the unique F2-linear polynomial as the sum of F4-linear and F4-conjugate-semilinear parts:

    A(c)=L(c)+H(c),
    L(c)=sum_(d=0)^(k-1) l_d c^(4^d),
    H(c)=sum_(e=0)^(k-1) h_e c^(2*4^e).

The rank-one determinant lemma gives nonsingularity iff 1+Tr(A(c)/c)!=0 for every c!=0. Set

    U(c)=1+Tr(L(c)/c),    V(c)=Tr(H(c)/c).

For t in F4*, U(tc)=U(c), V(tc)=t V(c). Thus the condition holds on every projective input line precisely when exactly one of U,V is nonzero there: UV=0 and U^3+V^3=1 pointwise on K*. We first prove the stronger structural claim that UV=0 forces U or V identically zero for k>=5. In particular, no affine example switches between linear and semilinear line permutations.

## 3. Product-support separation

Put M=4^k-1. All indices on powers of 4 are cyclic mod k, and exponents are residues mod M. Expand traces:

    U(c)=u_0 + sum_(d=1)^(k-1) sum_i l_d^(4^i) c^(4^(i+d)-4^i),
    V(c)=sum_(e=0)^(k-1) sum_i h_e^(4^i) c^(2*4^(i+e)-4^i).

Here u_0=1+Tr(l_0). The individual nonconstant U exponents are distinct and nonzero; the V exponents are distinct. One way to see this is the signed-digit carry lemma below applied to their differences (L1 at most 4 and 6 respectively). Thus if a coefficient l_d or h_e is nonzero its complete rotation orbit occurs in the support. Let D be the nonconstant U orbit lengths and E the V orbit lengths. The constant U term may be present or absent.

**Carry lemma.** For signed integer vectors w,w' indexed by Z/k, if sum_i (w'_i-w_i)4^i is zero mod M, there are cyclic integers z_i with delta_i=w'_i-w_i=4z_i-z_(i-1). Indeed start with z_(k-1) equal to the quotient by M and solve backward; the congruence guarantees consistency. If w,w' have the same ordinary digit sum, sum z_i=0. Also ||delta||_1>=3||z||_1 by the triangle inequality. If ||delta||_1<=10 and delta!=0, necessarily ||z||_1=2 (a positive even integer <=3). Hence z_p=1,z_q=-1 for distinct p,q and all other entries zero. The contributions to delta are +4 at p,-1 at p+1,-4 at q,+1 at q+1, with overlaps added. They have L1 exactly 10, since overlaps between opposite carries have the same sign. In particular no nonzero carry is possible if ||delta||_1<10.

A product U*V term has a signed vector 2 at j, +1 at b, -1 at a, -1 at i, with coincident positions added; its exponent is 2*4^j+4^b-4^a-4^i. The constant U term is represented by a=b, with only one constant term counted. Every such vector has digit sum 1, positive mass <=3, negative mass <=2, L1<=5. Any modular collision with a different vector therefore has exactly the carry pattern above. Coefficients of a uniquely represented exponent in a product of the actual supports cannot vanish, by the root bound on the M distinct elements of K*.

### 3.1. Different nontrivial orbit lengths

Suppose d in D, d>=2, and e in E, e not in {0,d}. Take a=i=0,b=d,j=e. Its vector w has -2 at 0, +1 at d, +2 at e. It has a unique representation even among all U,V orbit lengths: without a carry both negatives must be at 0 and the positive positions fix b,j. With a carry, delta_p>=4 and delta_q<=-4 force p=0,q=e (the alternative vector's digits lie in [-2,3]). If e=1, delta_e=-5 is impossible because w_e=2. Otherwise w'_e=-2, and w'_1=-1 (d>=2 and e!=0,1). This exceeds negative mass two. Therefore this product coefficient is nonzero, a contradiction to UV=0.

Consequently, if D contains d>=2, E is a subset of {0,d}. If it contains two different such d, E is a subset of {0}.

### 3.2. V supported only on orbit zero

If E={0} then V=Tr(h_0 c); its exponents are 4^i. If D nonempty, use a=0,b=d and the V exponent 4^d. The vector has +2 at d,-1 at 0 and is unique without carries. Every product vector now has L1<=3, so carries are impossible. If D empty and U is a nonzero constant then UV is nonzero. Thus E={0} is impossible when both U and V are nonzero.

### 3.3. U supported only on length one and possibly constant

Suppose D={1} and some nonzero e belongs to E. Choose i with i,j=i+e distinct from both 0,1; this is possible because k>=5 and at most four indices are forbidden. Take a=0,b=1. The vector w has +1 at 1,+2 at j,-1 at 0,-1 at i. Without carries, the only other assignment swaps the two negatives; it would give U length 1-i, not 1. With a carry, delta_p=4 requires p in {0,i} and w'_p=3, and delta_q=-4 requires q=j and w'_q=-2. A +/-5 carry is impossible for this vector (all its negatives are -1 and its largest positive is 2). The entire positive and negative masses of w' are consumed at p,q, so it is zero elsewhere. Canceling the +1 at position 1 forces p+1=1, p=0. Canceling the other negative forces i=j+1. But the new vector has +3 at 0,-2 at j, so its U length is -j; to equal 1 would require j=-1 and hence i=0, excluded. This again gives a unique product coefficient.

### 3.4. One higher length in both supports

The only remaining possible supports with both functions nonzero are d>=2 in D and E containing d, with D subset {1,d}, E subset {0,d} (plus a possible constant U). Choose i outside {0,d,-d,d-1} and put j=i+d, a=0,b=d. There is such an i since k>=5. All four indices are distinct. Without carries, swapping the negatives would require V length j in {0,d}, impossible. With a carry, just as above the new vector consumes its entire masses at p in {0,i} and q=j; canceling +1 at d forces p+1=d, impossible since d>=2 and i!=d-1. This product coefficient too is uniquely represented.

Together with the trivial constant-U case, these exhaust the supports and prove UV=0 implies U=0 or V=0.

## 4. Linear trace cube rigidity

Suppose V=0. Then all h_e=0 by distinct exponents and U^3=1. We prove that U is constant. Put N=M/3. For each nonempty proper cyclic interval I in Z/k write e(I)=sum_(i in I)4^i, and put e(empty)=0. The polynomial in y=c^3 representing U has these interval exponents, since (4^b-4^a)/3 modulo N is the interval from a to b (end excluded). Each is <N; y ranges over all N distinct Nth roots of unity.

The cube product uses ordered pairs of proper intervals or empty, with exponent e(I)+2e(J). Its ordinary base-four digit vector has I at digits 1,3 and J at digits 2,3. There are exactly three ordinary digit vectors in [0,M) for any residue modulo N; no pair can have all digits 3. For I=[0,d), the diagonal exponent 3e(I) has the three representatives (least significant digit first; superscripts denote repetition)

    3^d 0^(k-d),
    0 1^(d-1) 2 1^(k-d-1),
    1 2^(d-1) 3 2^(k-d-1).

The first has the unique diagonal pair. For 2<=d<=k-2, the second has I-support the complement of {0,d}, disconnected, and the third has I-support {0,d}, also disconnected. Thus every such l_d=0 by the nonzero diagonal coefficient l_d^3 (the residue is nonzero since 3e(I)<N). For d=1,k-1 the two alternates have I lengths k-2 and 2, which have just been eliminated for k>=5. The same coefficient argument eliminates both remaining lengths. So U=1+Tr(gamma) is constant and must be nonzero. This is exactly the first family.

## 5. Semilinear trace cube rigidity and the exceptional fifth degree

Suppose U=0. Distinct U exponents give L(c)=gamma c, Tr(gamma)=1. We need classify V^3=1 on K*. Use E(a,b)=2*4^b-4^a mod M. The cube exponent of a pair (a,b),(c,d) is

    E(a,b)+2 E(c,d) = (4^(d+1)-4^a)+2(4^b-4^c).

After dividing by 3 modulo N this is e(I)+2e(J), with I the cyclic interval from a to d+1, J from c to b. Endpoints of each nonempty interval are determined by its support. Empty intervals would not determine endpoints, but all valid witness representatives used below have nonempty I,J. As in section 4, digit vectors of each residue are exactly its three representatives; every vector uniquely determines I,J. A nonzero residue with only one support-compatible pair forces a nonzero cube coefficient, contradiction.

There is a symmetry: V'(x)=V(x^(-1))^2 has the same required identity and its exponent E(a,b) transforms to E(b+1,a). Its orbit length e=b-a transforms to -e-1, with nonzero coefficients remaining nonzero.

### 5.1. Interior orbit exclusions

For e=1 choose a=0,b=1,c=2,d=3. Then I=[0,4), J=[2,1) cyclic, and the three digit representatives are

    3 1 3 3 2^(k-4),
    1 3 0 1 0^(k-4),
    2 0 2 2 1^(k-4).

In the second, I has disconnected support {0,1,3}; in the third, J has disconnected support {0,2,3}, since k>=5. Only the first is valid and both orbit lengths are 1. Thus h_1=0, and symmetry gives h_(k-2)=0.

For 2<=e<=k-3 choose a=0,b=e,c=1,d=e+1. Then I=[0,e+2), J=[1,e), and z=k-e-2>=1. The three representatives are

    1 3^(e-1) 1 1 0^z,
    2 0 1^(e-2) 3 2 1^z,
    3 1 2^(e-2) 0 0 3 2^(z-1).

The second has disconnected I-support [2,e] union [e+2,k-1]. In the third, J-support has a separated middle run at positions 2..e-1 if e>=3. If e=2 and z>=2, I-support {0,1,4} is disconnected. Thus both alternate representatives are invalid, except e=2,z=1 (k=5). The original pair is the unique valid one, both orbit lengths e, giving h_e=0. All displayed digits follow from ordinary base-four addition of N (the all-ones vector) or 2N; the first e=1 representative is above 2N, so subtract N and 2N instead. The residues are nonzero. Hence only orbit lengths 0,k-1 remain, with the possible extra length 2 at k=5.

### 5.2. Exclusion of orbit zero and its partner

Take E(0,0)+2E(1,1)=9. Its divided residue 3 has representatives

    3 0^(k-1),
    0 2 1^(k-2),
    1 3 2^(k-2).

Their interval endpoint pairs, in the order (a,b;c,d), are respectively (0,1;0,0), (2,2;1,k-1), (0,0;1,1). The first uses orbit length 1, the second uses k-2; both eliminated in 5.1. Thus the last is a unique allowed product, forcing h_0=0. Symmetry gives h_(k-1)=0. Therefore V cannot be nowhere zero for k>=6.

### 5.3. Exact k=5 exception

For k=5 the only possible nonzero V is Tr(beta x^31). The five exponents modulo 1023 are 31,124,496,961,775. At cube exponent 93 the two contributing products have coefficient beta^3+beta^36. Since beta!=0, beta^33=1 is necessary.

It is sufficient: the map x->x^31 on K* has image the 33rd roots of unity, so rescale x to absorb beta. For beta=1 the 25 ordered products have exponent zero with multiplicity five, and each of 93,186,...,930 with multiplicity two, with no others. Characteristic two gives V^3=1 identically. This finite identity is exact and can also be checked by the five explicitly displayed exponents. The norm restriction is exactly N_(F1024/F32)(beta)=1.

## 6. The exception is not Desarguesian

After removing b by a shear the exceptional family contains the horizontal zero graph and the vertical member. Any Desarguesian F4-spread containing those axes has graph maps closed under F4 scalar multiplication: choose its linear equivalence to the field spread and compose with a GL_2(K) field-spread automorphism aligning the two axes. The resulting equivalence is block diagonal, so scalar closure of the field multiplication maps transfers back.

Here for t in F4 outside F2 and a!=0,

    M_(ta)(x)+t M_a(x)=Tr(beta a^32 x),

a nonzero rank-one map because t^32=t^2 and t^2+t=1. Moreover if t M_a=M_(a') for a'!=ta, the invertible field multiplication map by ta-a' would equal a rank-at-most-one correction, impossible for k>1. Thus t M_a is absent, establishing non-Desarguesianity over F4. This does not yet show that the exceptional spread can supply a sharp extra k-space.

The exceptional family is even unique up to F4-linear ambient equivalence within this formula: scaling the label a by s and rescaling the input x by 1/s replaces beta by beta*s^31, hence can normalize beta to 1 without changing gamma. For two trace-one gamma,gamma', the output shear J(y)=y+Tr((gamma+gamma')y) is invertible (trace of gamma+gamma' is zero) and fixes the image line F4 pointwise; applying it to M_a replaces gamma by gamma' while leaving beta unchanged. These transformations fix the axes.

## 7. Scope, evidence and next question

The companion [integer-exponent diagnostic](../sims/quaternary-affine-agent40.py) checks 3,007 unique witnesses for k=5..20 and the complete exceptional cube multiplicities. It also checks all 33,759 exceptional determinant values in the explicit field F2[X]/(X^10+X^3+1), verifying the multiplicative generator before use. The all-dimensional proof above is analytic and does not rely on extrapolation from that diagnostic.

Hou, Ozbudak and Zhou, [Switchings of semifield multiplications](https://arxiv.org/abs/1406.1067), Designs Codes Cryptogr. 80 (2016), 217-239, DOI 10.1007/s10623-015-0081-7, study the F_q-linear trace-quotient problem and prove a large-degree rigidity theorem for prime q. Their abstract does not classify the nonprime q=4 case or F2-affine labels; a targeted source search on 2026-12-03 did not establish exact overlap with the classification here. A full priority and independent proof review are still required.

For #153 the precise remaining rank-one frontier is the genuinely mixed-cubic trace-line branch, plus whether the new dimension-five exceptional spread supports a sharp extra space. Arbitrary higher-rank or unrelated spreads and matching configurations are outside this result. No original verified count changes.
