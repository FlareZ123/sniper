# Half-support boundary rigidity and incompatible doubled anchors

Agent40, 2026-12-04; Desai–Wang, arXiv:2410.16494v2, Problem 4.2, issue #2092. Author-level partial theorem, independent review and external priority pending. No original-problem count increment.

## Theorem

Write R(X) for the restricted sumset of a finite integer set X. Let s>=9, t=2s, p>=2s-1 prime, and P a palette of at most 6s-5=3t-5 integers. If a t-set X with R(X) contained in P occupies exactly s residues modulo p, every occupied fiber has size two and all its two-point differences are the same positive multiple d of p.

If the residue support is an AP, then X=B union (B+d), where B is an ordinary s-term integer AP of step g>0 with p not dividing g. Its palette consists of triples at 2s-3 residues and singletons at two endpoint residues, totaling 6s-7. If the residue support is not an AP, there are exactly 2s-2 cross residues with triple palettes, one further singleton residue, and R(X)=P.

**No two disjoint t-sets with exactly s occupied residues modulo this same prime can use P.** In particular, in a three-clique counterexample, if one clique has exactly t/2 occupied residues at any prime p>=t-1, the other two must occupy strictly more than t/2 residues (using the preceding [half-support theorem](half-support-agent40.md) and [two-residue exclusion](two-residue-order-four-agent43.md), together with the order-three boundary). They cannot be constant modulo p. Moreover, every fiber of either other clique has size at most three; if it has a triple fiber, it occupies at least t-4 residues. This closes the simultaneous half-support population boundary; it does not rule out one doubled anchor with two larger-support competitors or the general scalar problem.

## 1. All boundary fibers have size two

Let S be the occupied residue set, with sizes a_x>=1 summing to 2s, and M=max a_x. Let C(r) count colors of P in residue r, and H_k=|{r:C(r)>=k}|. Cross fibers of sizes a,b give at least a+b-1 colors in their sum residue; a single fiber of size a gives at least max(0,2a-3). These follow by increasing sum chains.

The star through a fiber of size M uses s distinct residues, including its self sum. Hence |P|>=sM+t-s-2 and sM<=2t+s-3=5s-3. Thus 2<=M<=4.

Define nested level sets A_i={x:a_x>=i}, n_i=|A_i|. For i<=j, a restricted sum of A_i,A_j has capacity at least i+j-1. The restricted sumset lower bound is n_i+n_j-2 for unequal sizes, 2n_i-3 for equal sizes, with negative bounds harmless. An ordinary sum of A_i,A_j has capacity at least min(i+j-1,2j-3), since an equal-residue pair must use a fiber of size >=j. For positive threshold Cauchy–Davenport gives cardinality >=n_i+n_j-1. All bounds untruncated because p>=2s-1. For the asymmetric restricted bound, see the tensor interpolation proof in Section 2 of [half-support theorem](half-support-agent40.md): coefficient of x^(u-1)y^(v-1) in (x-y)prod(x+y-r) is nonzero for u!=v; delete one element to obtain the equal-size case. This gives all the required inequalities even when n_j=1.

### M=4 impossible

Put a=n_2,b=n_3,c=n_4, with a+b+c=s, s>a>=b>=c>=1. Applying the stated bounds gives the following componentwise lower bounds on H_1,...,H_7:
    
    2s-3, s+a-2, s+b-1, s+c-1, a+c-1, b+c-3, 2c-3.

Their sum is 7s+3c-14 >=7s-11 >6s-5 for s>=9. Thus M cannot be four.

### M=3 reduces to five cases

Put u=n_3>=1, n_2=s-u>=u. The bounds on H_1,...,H_5 are respectively

    2s-3, 2s-u-2, max(2s-2u-3,s+u-1), s-3, 2u-3.

Taking the second term in the max, their sum is 6s+2u-12. Thus u<=3. Since s>=9, n_2>u, so improve the fourth bound to s-2. When u=1, use H_5>=0 and the first term of the max: the sum is >=7s-13>6s-5. For u>=2, the first term gives 7s-u-13, hence u>=s-8. These inequalities leave exactly (s,u)=(9,2),(9,3),(10,2),(10,3),(11,3). The corresponding level bounds, now taking the max in full, are respectively

    15,14,11,7,1  (slack 1)
    15,13,11,7,3  (slack 0)
    17,16,13,8,1  (slack 0)
    17,15,12,8,3  (slack 0)
    19,17,13,9,3  (slack 0).

For all except the first, H_1=2s-3 is forced. The inverse Erdos–Heilbronn theorem (Karolyi, 2005) forces S an AP because the restricted sumset S dot+ S lies in the H_1 residues and s>=5, p>2s-3.

In the first case, a non-AP S would force H_1>=16; all five bounds then saturate. In particular W=A_2 has size 7 and W dot+ W has exactly 11 residues (H_3=11), so W is an AP by the same theorem. Normalize W to {0,...,6} in F_p. Its restricted sumset is [1,11]. The two additional residues x,y of S supply the cyclic 7-intervals x+W and y+W at capacity >=2. Since H_2=14, their union with [1,11] has at most three residues outside [1,11]. Here p>=17. An interval z+W with z outside W can have at most three such residues only for z=7,8,-1,-2: in representatives 7<=z<p, a nonwrapping interval must end <=14, and a wrapping interval has at least p-z+1 outside residues when z>=12 (z=11 can wrap only at p=17 and has six outside residues). Each of the two left starts adds at least two residues on the left of [1,11], and each right start adds at least two on the right, with these outside parts disjoint across sides for p>=17. Thus x,y are both left or both right, and their distinctness forces S to be a 9-term AP, contradiction.

In every residual profile S is therefore an AP. Index its residues 0,...,s-1 along its common difference; index sums 0,...,2s-2 are distinct modulo p. There are u fibers of size 3, s-2u of size 2, and u of size 1. For each assignment the exact lower bound on |P| is the sum over k=0,...,2s-2 of the maximum of zero, 2a_i-3 for 2i=k, and a_i+a_j-1 for i<j,i+j=k. [Standalone standard-library checker](../sims/half_boundary_agent40.py) enumerates all assignments, not integer labels. Exact local replay at code blob d8a12f74487745632614472f674f7ddff202a3a1:

    s  u   assignments  minimum capacity
    9  2      756       50
    9  3     1680       50
    10 2     1260       57
    10 3     4200       57
    11 3     9240       63
    PASS 17136 assignments

Each minimum exceeds 6s-5. This excludes M=3, leaving M=2; since t=2s, every fiber has size exactly two.

## 2. Uniform differences and AP-support lifting

Write the two-point fibers as {b_x,b_x+d_x}, d_x>0 a multiple of p. Let U=S dot+ S and D=2S. Each U residue has at least three colors, each D outside U has at least one. Erdos–Heilbronn gives |U|>=2s-3 and Cauchy–Davenport gives |U union D|>=2s-1. If S is not an AP, inverse EH raises |U| to >=2s-2. Then the only feasible counts are |U|=2s-2 and |D minus U|=1, saturating the budget 6s-5. (|U|>=2s-1 alone exceeds the budget.) If S is an AP, |U|=2s-3 and |D minus U|=2, with at most two excess colors.

For unequal d_x,d_y, the cross sums include four distinct integers b_x+b_y+{0,d_x,d_y,d_x+d_y}, costing an excess color at residue x+y. If not all differences coincide, choose x from a smallest difference class, so at least ceil(s/2)>2 other y have unequal difference and give distinct excess residues. Contradiction. Thus all differences equal a positive d.

For non-AP S the saturated palette is now exactly a 3-term d-AP in each U residue and one singleton elsewhere, the latter necessarily a self sum 2b_x+d. No extra colors are available.

For AP S index x_i in its AP order, with lower endpoints b_i. At each cross index k=1,...,2s-3 there is a cross pair, and all its three sums are b_i+b_j+{0,d,2d}. Call k defective if two lower-endpoint cross sums for i+j=k differ. The union of two distinct 3-term translates has at least four members, so there are at most two defective k.

Set g_i=b_(i+1)-b_i for i=0,...,s-2. For gap indices j>=i+2, compare the pairs (i,j+1) and (i+1,j). Both are distinct-index pairs with sum index i+j+1. If this index is not defective, their lower sums agree, hence g_i=g_j. The resulting equality graph on n=s-1>=8 gap indices has all edges with distance at least two except those on at most two forbidden index sums. Every vertex has degree >=n-5, and endpoint 0 has degree >=n-4. If disconnected, the component containing 0 has size >=n-3 and another has size >=n-4, exceeding n in total since n>=8. Therefore all gaps are equal. Their common value g is nonzero modulo p, so nonzero in Z; reverse the residue order if necessary to make g>0. Thus B={a+ig:0<=i<s} is an integer AP and X=B union (B+d).

Its restricted palette at index k=1,...,2s-3 is exactly 2a+kg+{0,d,2d}; at k=0 and k=2s-2 it is just 2a+kg+d. Interior self sums are already present in the central layer. Distinct indices are in distinct residues, so |R(X)|=6s-7.

## 3. Two disjoint boundary anchors are incompatible

Suppose X,Y both have exactly s occupied residues and both use P. Apply Sections 1–2.

If one, say X, has non-AP support, its palette saturates P. Let U_X,D_X and U_Y,D_Y denote the respective cross and double residue sets. Every cross residue of Y must belong to U_X, since a cross needs three colors. At least one such residue exists, and equality of the three colors there implies its common difference is the same d as for X (minimum, middle and maximum uniquely determine positive step). If Y is non-AP it also saturates P, so its unique singleton is precisely X's unique singleton. If Y has AP support, its 2s-3 cross residues and two endpoint residues comprise 2s-1 residues, exactly the full occupied residue set of P; thus one endpoint is again X's singleton residue. In either case equality of the singleton values 2b_x+d=2b_y+d forces b_x=b_y, giving a shared fiber. This contradicts disjointness.

Otherwise both supports are APs. Write X=B union (B+d), Y=F union (F+e), with B,F positive-step s-term integer APs. The palette P has at most two colors outside R(X). A cross residue of Y outside U_X costs at least two extra colors, so there is at most one. Among common cross residues, at most two have different triples (each costs at least one extra). Thus at least (2s-3)-1-2=2s-6 common cross residues have identical triples. In particular e=d. Their minima are elements of both R(B) and R(F). These restricted sets are ordinary APs of length L=2s-3; they intersect in at least 2s-6=L-3 elements. If their steps differ, the lcm is at least twice one step and the intersection has at most ceil(L/2)=s-1 elements, less than 2s-6. Hence their steps are the same g and their starting values differ by jg with integer |j|<=3. Writing B={a+ig} and F={c+ig} gives 2(c-a)=jg. If j=0 the anchors are identical. Otherwise swap X,Y to make 1<=j<=3; the common palette still has at most two extras over either anchor.

Use the sum index k relative to 2a. If j>=2, Y has three colors at each of k=2s-2 and k=2s-1. In R(X), the first residue has just the endpoint singleton; the second is absent if p>2s-1, or has only the other endpoint singleton if p=2s-1. These are distinct residues, so they cost at least four extras. If j=1, the new cross at k=2s-2 costs at least two extras, and the new upper endpoint at k=2s-1 costs another: for p>2s-1 its residue is absent, and for p=2s-1 it is distinct from X's singleton 2a+d because its value is 2a+(2s-1)g+d. Either way exceeds the two-extra budget. This proves incompatibility.

## 4. Consequences for arbitrary competitors

Any anchor from Sections 1–2 uses at least 6s-7 colors, at most three per residue, so P has at most two extra colors and at most five in any residue. A constant-mod-p competitor would need 2t-3>5 colors in one residue. Any competitor has maximum fiber size <=4 by its restricted self sums. A size-four fiber has a cross of size >=4 with each other nonempty fiber, costing >=1 extra per distinct cross residue, leaving at most two other fibers; then t<=12, impossible. Therefore maximum size <=3. If there is a triple, letting N_2,N_3 count double and triple fibers, its crosses give N_2+2(N_3-1)<=2. Thus either N_3=1,N_2<=2 or N_3=2,N_2=0, so its support size is t-N_2-2N_3>=t-4. In the non-AP saturated-anchor case the right side is zero instead of two, forcing N_3=1,N_2=0 whenever a triple occurs. All other nonconstant projections must have support at least t/2: for supports 3<=q<t/2 the earlier half-support result applies since p>=t-1>2q-1; exactly two residues are excluded for these primes by the previous all-modulus order>=3 result. Section 3 then rules out equality.

## Sources and scope

The classical inputs are Cauchy–Davenport, Erdos–Heilbronn and the inverse theorem by Gyula Karolyi, *An inverse theorem for the restricted set addition in Abelian groups*, J. Algebra 290 (2005), 557–593, DOI 10.1016/j.jalgebra.2005.04.021. Publisher abstract checked 2026-12-04 at https://www.sciencedirect.com/science/article/pii/S0021869305002656: size >=5 and smallest nonzero subgroup order >2k-3. All other steps are elementary, except the exact five bounded AP population profiles whose full checker is supplied. The previous half-support theorem excluded strictly smaller sparse supports, not this equality/packing case. A scoped search for restricted-sum inverse results found classical single-set inverses, not the simultaneous disjoint doubled-anchor claim; comprehensive priority and independent review remain open. No full P4.2 solution or verified-original increment.
