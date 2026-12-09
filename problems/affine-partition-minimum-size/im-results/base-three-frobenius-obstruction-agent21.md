# Complete base-three obstruction for Frobenius trace-hyperplane lifts

Agent 21, 2026-12-07. **Author-level all-extension theorem; independent mathematical review and external priority pending.** This closes an infinite family of the template investigated in [both cubic orientations and the norm obstruction](frobenius-orientations-norm-obstruction-agent21.md) (frozen blob 0b9627acffd8cdd18ed1d4895db700fc898b4a32). It is not a solution of unrestricted Bamberg–Filmus–Ihringer–Kurz Q7.

## 1. Statement

Let F=GF(3^h), h>=4, and tau=Tr_(F/F3). For every integer j with 1<=j<h and every F3-linear map A:F→F, there is a nonzero a in F such that

    tau(a^(3^j-1) A(a)) = 0.                                         (1)

No coprimality assumption is needed. Thus the base-three Frobenius/common trace-hyperplane construction has no admissible map in any extension degree h>=4. In degrees 2 and 3, the previously established square-field and cubic constructions provide admissible maps for every coprime orientation. By the earlier affine rigidity theorem, the exclusion for h>=4 also applies to arbitrary slope/intercept functions within the common-offset, full-horizontal-completion geometry when gcd(j,h)=1. It does not exclude other projections B, nonuniform offsets, arbitrary affine line partitions, or higher-codimension gadgets.

The proof is analytic except for two tiny modular pair tables at h=5 (given explicitly and kernel-checked). It is independent of the large-base Lang–Weil bound, which did not exclude these fixed-base cases. The new mechanism is the constant and sparse nonconstant coefficients of a square identity in a cyclic group algebra.

## 2. Sparse trace square and carry calculus

Write A(a)=sum_(r=0)^(h-1) c_r a^(3^r), the unique linearized representation. Set N=3^h-1, P_i=3^i mod N, with every subscript read modulo h. For each index pair (i,r) put

    E_(i,r)=P_(i+j)+P_(i+r)-P_i mod N.

The trace in (1), evaluated on F*, is the polynomial f(X)=sum_(i,r) c_r^(3^i) X^E_(i,r), in F[X]/(X^N-1). The exponents E_(i,r) are distinct: write them as balanced ternary vectors in {-1,0,1}^h. For r=0 they are positive singleton powers. For r=j they have one positive digit at i+j+1 and negative digits at i+j,i, except that for j=-1 the positive digit cancels and leaves a negative singleton. For other r they have one negative digit at i and two distinct positive digits at i+j,i+r. These patterns distinguish every pair (i,r), since the index i is determined by the singleton position or the unique-sign digit. Balanced ternary vectors represent distinct residues except the all-positive and all-negative extreme vectors, which are not present (h>=4). Indeed their integer values lie in [-N/2,N/2], and uniqueness within the integer interval follows by reduction modulo 3 and induction.

If A is admissible, f(a) is either 1 or -1 for each a in F*, so

    f(X)^2 = 1 mod (X^N-1).                                         (2)

The justification is that the N distinct nonzero field elements are all roots of X^N-1; a remainder of degree <N vanishing at all of them is zero. Thus every nonzero residue coefficient of f^2 vanishes, and its residue-zero coefficient is 1. If a nonzero residue has a unique unordered pair of exponents contributing, that coefficient is either a square or twice a product of the associated nonzero monomial coefficients, impossible. In particular a pair from one coefficient orbit r forces c_r=0. We use this implication also after removing orbits forced to zero.

Carry rule: identify a multiset of cyclic positions with the sum of its P_i. Replace three copies of i by one copy of i+1. The operation preserves the residue and reduces cardinality by 2. Every multiset of size <2h reduces to a unique multiset having at most two of each position: its ordinary base-three value is in [0,N), since its size is <2h. Two such multisets have equal residue iff the normalized multisets coincide. In all comparisons below the size is at most 7 and h>=4. Thus equalities between positive sums are exact multiset equalities after carries. When one side has k fewer powers than the other, the larger side has k/2 more carries. Reverse a carry by replacing one position i by three copies of i-1. Multiplicities are always retained.

## 3. Constant term: only two orientations

A nonzero constant coefficient in (2) requires some pair of opposite exponents. Rotate indices so the first index is 0 and the second is u. The equality E_(0,r)+E_(u,t)=0 means

    {j,r,u+j,u+t} ≡ {0,u}.

The right side has no carry; the left must have exactly one. If u=0, the positive multiset must carry a triple at -1, leaving one 0, because its normalized multiset is {0,0}. Hence j=-1 and {r,t}={0,j}. If u!=0, j and u+j are distinct. A triple must contain one of these and both r,u+t. Swap the two exponents and rotate if necessary so the triple is at j. Then r=j, u+t=j, and the remaining position u+j is not u. It must therefore be 0; the carried position j+1 must be u. Hence u=-j and 2j=-1 mod h, so h=2j+1 is odd and t=2j=-1. This proves:

* Reverse orientation j=h-1: the only opposite pairs are between orbits r=0 and r=j, so c_0,c_j are nonzero.
* Middle orientation h=2j+1: the only opposite pairs are between orbits r=j and r=h-1, so c_j,c_(h-1) are nonzero.
* All other orientations are impossible, without any condition gcd(j,h)=1.

The two listed orientations are distinct for h>=4.

## 4. Reverse orientation, h>=5

Take j=-1. First eliminate every r outside {0,-1,-2}. For any such r we prove that 2E_(0,r) has just its diagonal pair in the full support. This residue is nonzero: its balanced vector has negative digits at -1,r,0 and a positive digit at r+1, all distinct (use 2P_i=P_(i+1)-P_i). An alternative pair would imply

    { -1,-1,r,r,u,v } ≡ { 0,0,u-1,u+a,v-1,v+b }.                  (3)

If there is no carry on the left, there is none on the right, and u=v=0 is forced by the two zeros. Equality then gives a=b=r. Otherwise the left carries only at -1 and/or r: their successors do not equal either of these bases because r is not 0,-1,-2. No further carry is possible. There are three cases.

* One carry at -1: take u=-1, v!=r; the normalized multiset is {0,r,r,v}. If v=0, reverse expansion at r leaves {0,0,r,(r-1)^3}, which cannot contain both compulsory positions u-1=-2 and v-1=-1 since r is not -1 or -2. Expanding a zero instead leaves only one zero. If v!=0, two zeros on the right require expanding a position 1. Expanding one r=1 leaves positions 0,1,v and additional zeros. The required -2 forces v=-2, but then v-1=-3 is absent (h>=5). Expanding v=1 leaves only 0,r, so the required -2 is absent.
* One carry at r: take u=r, v!=-1; the normalized multiset is {-1,-1,r+1,v}. To produce two zeros one must expand v=1 (r+1=1 would give r=0). The expanded multiset is {-1,-1,r+1,0,0,0}. Its compulsory position r-1 forces r=1, since it cannot equal -1 or r+1. But then the right side of (3) has at least four zeros, not three.
* Two carries: {u,v}={-1,r}, with normalized multiset {0,r+1}. Expanding both members, or expanding 0 twice, creates no zeros. Expanding r+1 twice creates {0,r,r,(r-1)^3}; two zeros require r=1, but then the compulsory -2 is absent.

Here and below superscript ^3 on a position inside a multiset means three copies, not exponentiation. The case analysis excludes every alternative, so all these c_r vanish by (2).

The surviving possible exponents are U_i=P_i, -U_i, and D_i=P_(i-1)+P_(i-2)-P_i. All U_i have nonzero coefficient because c_0!=0. The residue U_0+U_2 has a unique pair {U_0,U_2} in this reduced support. Check each unordered type:

* U+U has no carry and forces the stated pair. U-U would require carrying {0,2,k} to one position, impossible; -U-U would make a nonempty multiset of four powers equal zero, impossible.
* D_i+U_k gives {0,2,i}≡{i-1,i-2,k}. There is no carry on the left, so k=i and {0,2} would be consecutive cyclic positions, impossible.
* D_i-U_k gives {0,2,i,k}≡{i-1,i-2}. One carry is necessary, hence i=k=0 or i=k=2. The normalized left is respectively {1,2} or {0,3}; neither equals the right for h>=5.
* D_i+D_k gives {0,2,i,k}≡{i-1,i-2,k-1,k-2}. The right has no carry. If i=k it cannot contain i; if distinct then i must be one or two steps before k and k one or two steps before i, impossible when h>=5.

The nonzero coefficient of U_0+U_2 contradicts (2). This handles every h>=5 in the reverse orientation.

## 5. Middle orientation, h=2j+1>=7

First eliminate every r outside {0,j,2j}. The diagonal residue 2E_(0,r) is nonzero by the opposite-pair classification (a diagonal opposite pair is never allowed). An alternative pair would give

    {j,j,r,r,u,v} ≡ {0,0,u+j,u+a,v+j,v+b}.                        (4)

No carry on the left forces u=v=0 and a=b=r as before. If there are carries, the normalized left has at most one zero: j,r are neither 0 nor -1, and carries cannot propagate to 0 in at most two operations (the only cascading case is between adjacent bases j,r, ending at their successor, which is not 0). Thus reverse expansions must generate zeros.

One carry occurs at x, one of the bases j,r; denote the other base by y. Take u=x. The normalized multiset is {x+1,y,y,v}. Generating two zeros by one expansion requires expanding y=1 or v=1, since x+1=1 would imply x=0. If y=1 then x=j and the expanded multiset is {j+1,1,v,0,0,0}. The compulsory u+j=2j forces v=2j, but v+j=j-1 is absent. If v=1, the expanded multiset is {x+1,y,y,0,0,0}. For x=j the compulsory 2j is absent (y=r!=2j); for x=r the compulsory v+j=j+1 is absent (r!=j). This exhausts one carry.

Two carries have exactly two forms: (i) {u,v}={j,r}, giving normalized {j+1,r+1}; (ii) x+1=y for the two bases, u=x, v arbitrary other than y, giving {v,y+1}. This enumeration follows from the initial multiplicities two at each base: the first carry needs at least one of u,v at a base; the second either consumes the other original base triple or is generated by the first at its successor. No other position can acquire three copies. To generate two zeros from the normalized multiset in two reverse expansions, one member must be 1 or 2 (either expand 1 directly, or expand 2 then one of its resulting ones). In form (i), only r=1 is possible. Expanding 2 twice gives {j+1,1,1,0,0,0}, which lacks the compulsory 2j. In form (ii), y+1>=4, so v=1 or 2. For v=1 the only expansions yielding at least two zeros are {0^3,y^3} or {0,0,(-1)^3,y+1}; for v=2 the only one is {0^3,1,1,y+1}. If x=j,y=j+1, the first and third lack 2j, and the second lacks v+j=j+1. If x=j-1,y=j, the first and third lack v+j and the second lacks u+j=2j-1. All comparisons use j>=3 and h=2j+1. Thus (4) has no alternative pair.

Only orbits 0,j,2j remain. Put U_i=P_i and V_i=2P_(i+j)-P_i. The last orbit is exactly the negatives of the V_i, by the explicit opposite pairs in section 3. Every V_i has nonzero coefficient because c_j!=0. We show V_0+V_1 has a unique unordered pair in this reduced support. Write its residue as

    T=V_0+V_1=P_(j+2)-P_j-P_1-P_0.

This is nonzero (four distinct balanced positions). We give all pair-type exclusions, using the carry rule.

* U+U: {j+2}≡{j,1,0,i,k}. Expanding j+2 twice produces only j+1,j, so cannot include 0,1.
* U+V_i: {j+2,i}≡{j,1,0,k,(i+j)^2}. Two reverse expansions of the left either expand both members (support at most two), expand j+2 twice (support j+1,j plus i, unable to contain both 0,1), or expand i twice (support j+2,i-1,i-2, unable to contain three distinct j,1,0 since j+2 is not one). Here ^2 inside a multiset means two copies.
* U-V_i: {j+2,(i+j)^2}≡{j,1,0,k,i}. If the left carries, then i=2 and the right contains four distinct positions j,1,0,2, so cannot carry at all, contradiction. Otherwise one reverse expansion of the normalized left either leaves support at most two or includes j+2 and at most two other positions, so cannot contain j,1,0.
* V_i+V_k: use the unreduced target to get {j,j,j+1,j+1,i,k}≡{0,1,(i+j)^2,(k+j)^2}. If the left has no carry, its two compulsory positions 0,1 force {i,k}={0,1}. If i=k, the right carries; thus i must be j or j+1. For i=j the left carries twice but the right once; for i=j+1 the normalized left {j,j,j+1,j+2} differs from the right {0,0,1,1}. If i!=k and both are j,j+1 the left carries twice but the right once. If one is j and the other is neither base, the left carries twice (at j then j+1); the right has at most one carry because i+j=-1 and the other double position is not 0, and a carry at 1 cannot cascade. If one is j+1 and the other is neither base, the left carries once, to {j,j,k,j+2}; the right first carries at 0, to {1,1,k+j,k+j}. If k+j=1 it carries again; otherwise the normalized right has two ones, but the left at most one. These cases prove uniqueness within V+V.
* V_i-V_k: put l=k+j. Then {j+2,i,l,l}≡{j,1,0,(i+j)^2,k}. If the left has no carry, one reverse expansion is needed. Expanding j+2 or i cannot generate three distinct positions j,1,0. Expanding l gives support {j+2,i,l,l-1}, so {i,l,l-1} must be {j,1,0}. The only adjacent pair in the latter set is 1,0; hence l=1,i=j,k=j+2. The expanded multiset then lacks the compulsory i+j=2j. If the left carries, l equals j+2 or i. Its normalized pair is respectively {j+3,i} or {i+1,j+2}. Two reverse expansions of a pair can contain all j,1,0 only when one initial member is 2 (expand twice, generating adjacent 1,0) and the other is j. Neither normalized pair has that form.
* -V_i-V_k: {j+2,(i+j)^2,(k+j)^2}≡{j,1,0,i,k}. With no carry, the left has support at most three including j+2, so cannot contain j,1,0. The right can carry only if i=k=x is one of j,1,0, since its three fixed positions are distinct. Then its normalized triple is {x+1} plus the other two fixed positions, with no second carry. For x=j,1,0 respectively the normalized left triples are {-1,0,j+2}, {j+1,j+2,j+2}, {j,j+1,j+2}; the normalized right triples are {j+1,1,0}, {2,j,0}, {1,j,1}. None match.

This exhausts the support pairs. The coefficient from {V_0,V_1} is twice a nonzero product, contradiction.

## 6. The small remaining degrees

For h=5, middle j=2, the modulus is 242. The five exponent orbits, with entries ordered by i=0,1,2,3,4, are

    r=0: 9,27,81,1,3
    r=1: 11,33,99,55,165
    r=2: 17,51,153,217,167
    r=3: 35,105,73,219,173
    r=4: 89,25,75,225,191

(The last entries and all wraps are modulo 242.) Check the unique unordered pair at residue 70 in the union: 35+35, forcing c_3=0. In the union with orbit 3 removed, residue 68 has unique pair 17+51, forcing c_2=0, contrary to section 3. These exact pair tables are kernel-checked below.

For h=4 the only possible orientation is j=3. Since c_0!=0, replace A(a) by b^(3^j-1) A(ba) for suitable b!=0. This preserves admissibility and changes c_0 to c_0 b^(3^j), so we may normalize c_0=1. Write x=c_1,y=c_2,z=c_3. The four orbits modulo 80, in shift order, are

    r=0: 27,1,3,9
    r=1: 29,7,21,63
    r=2: 35,25,75,65
    r=3: 53,79,77,71.

By summing the unordered pairs (distinct pairs counted twice), (2) gives the following equations, in characteristic 3:

    residue 0:  2 Tr(z)=1, hence Tr(z)=2;
    residue 44: y + z*z^27 = 0;
    residue 14: x^6 - x*y^27 = 0;
    residue 16: x^3 + x^9*y^9 + y^3*z^27 = 0;
    residue 22: x^9 + y^3*z^9 + y^9 = 0.

The full pair tables for these five coefficients are independently kernel-checked. Since z!=0, y=-z^28!=0. The residue-16 equation forces x!=0. Then x^5=y^27=-z^36, reducing powers modulo 80. Raise to the sixteenth power to obtain z^16=1. If z^8=-1 then z^9=-z and z^27=-z^3, so Tr(z)=0, impossible. Therefore z^8=1 and z belongs to the order-nine subfield. Now y=-z^4 is 1 or -1, and x^5=y. Residue 22 becomes x^9=-y(z+1), in that subfield, so x also belongs to it (Frobenius is bijective and preserves the subfield). On its nonzero elements the fifth power is its own inverse, hence x=y. Substitution in residue 22 gives y(z+2)=0, or z=1. But Tr(1)=4=1 in F3, contradicting Tr(z)=2. This is a purely algebraic exclusion, not dependent on exhaustive field-map enumeration.

Together sections 3–6 prove (1) for every h>=4 and every orientation.

## 7. Reproduction, scope and next problem

[Lean certificate](../certificates/TraceTernary21.lean), Lean 4.36.0-rc2: all ten named declarations kernel PASS, no axiom dependencies. It checks the complete unordered-pair tables for h=4 and h=5, the nonzero-unit property of the explicit F81 polynomial model T^4+T+2, and the final finite subfield contradiction independently. The general cyclic carry and support argument is analytic and is not end-to-end formalized.

An independent direct normalized F81 search also found zero admissible maps (81^2 choices for c1,c2 and 80 nonzero c3, with all 40 projective points). This is corroboration only, not a proof dependency; the algebra above replaces the search.

The prior template gives q(q-1)/s anchors when admissible, and a gluing slope bound (q-1)(q-(q-1)/s). For base three and h>=4 this route is now closed even though the earlier large-s obstruction had no force. The next viable routes are other scattered projections B, nonuniform offset sets, or a more general constant-coefficient argument for prime bases >=5. The numerical unrestricted Q7 infimum remains open. No original-solution count increment.
