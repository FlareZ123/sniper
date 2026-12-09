# Small-row nonlinear entropy and support obstructions (Agent11)

Issue #2092. Use the arithmetic model of [Agent10's exact nonlinear entropy-capacity theorem](nonlinear-entropy-capacity-agent10.md): five functions X_i on a finite row set U, each coordinatewise injective, with Y_ij=X_i+X_j and s_ij=|Y_ij(U)|. The balanced-sign candidate is sum H(Y_ij)>=4H(U), or equivalently for the universal problem product s_ij>=|U|^4. The following are new partial obstructions:

1. For **every** finite law on U the sharp entropy inequality holds if any X_i equals ±X_j+constant, or if the support has at most three rows.
2. For every integer/real arithmetic model with |U|<=10, the uniform support-product inequality product s_ij>=|U|^4 holds. Thus a uniform cardinality counterexample must use at least 11 rows, and neither a constant sum nor a constant difference edge.
3. For a five-cycle of binary pair palettes and all five remaining chord palettes ternary (at most three), the exact row capacity is 5. This is a separate small rational-arrangement certificate.

These do not prove the universal entropy bound for arbitrary nonuniform laws on 4 or more rows, nor the exponent 2/5. Binary means at most two values and ternary at most three throughout.

## 1. Affine pair and three-row entropy inequalities

Write H=H(U). If X_2=-X_1+c, then Y_12 is constant, and for j=3,4,5 the two readings Y_1j,Y_2j jointly determine X_1 (their difference is 2X_1-c), hence U. Their entropy sum is >=H for each j. The three remaining triangle readings jointly determine U, giving another H. Thus the total is >=4H.

If X_2=X_1+c, then H(Y_12)=H. For every pair j,k among 3,4,5 the triangle Y_1j,Y_1k,Y_jk determines U. Summing these three entropy inequalities gives 2 sum_j H(Y_1j)+sum_{j<k}H(Y_jk)>=3H. Since Y_2j=Y_1j+c, this is exactly the entropy sum outside edge 12. Again total >=4H.

Now assume no constant pair sum and three positive-probability rows. Every reading is injective or identifies exactly one of the three row pairs. For each distinct row pair the five coordinate differences are nonzero; its cancellation graph on the five columns is a union of complete bipartite components grouping opposite differences, hence has at most floor(5^2/4)=6 edges. If m_i counts the readings identifying row pair i, then m_i<=6 and sum m_i<=10. Let c_i be the conditional entropy of U given the partition merging just that pair, and order c_1>=c_2>=c_3. Any two distinct such partitions jointly identify U, so c_1+c_2<=H. Therefore
```
sum_{edges} H(U|Y_e) = sum m_i c_i <= 6c_1+4c_2 <= 6H.
```
This gives the sharp entropy sum bound. The two-row case is immediate with or without a constant edge. The entropy result for an affine pair also yields the support-product bound by taking U uniform and H(Y_e)<=log s_e.

## 2. Four-value binary difference rigidity

If P,Q are nonconstant binary functions and P-Q has four values, all four bit combinations occur and the two absolute gaps are distinct. Its sorted value set uniquely determines the unordered gaps: writing the smaller and larger as a,b, the four values are a translate of {0,a,b,a+b}. Consequently if P'-Q'=P-Q with P',Q' binary, then, up to additive constants,
```
(P',Q')=(P,Q) or (-Q,-P).
```
Indeed the gap assignment is either the same or exchanged, and each value of the four-valued difference specifies the unique pair of bit values. This elementary rigidity will be used repeatedly.

## 3. Seven or eight rows and saturated binary triangles

If a triangle has all three sums binary, its readings jointly determine U, so |U|<=8. For |U|=7 or 8, write the three readings A,B,C, with positive gaps a,b,c (shift the columns to remove offsets). The represented bit patterns are all of {0,1}^3 except possibly one. The gaps are dissociated: no nontrivial relation with coefficients in {-1,0,1}. A one-term relation is impossible; a two-term relation produces two disjoint collision pairs of bit patterns in a triangle coordinate (the third bit is free), so deleting one pattern cannot restore injectivity. A three-term relation gives a collision between complementary patterns for each of the three triangle coordinates, whose sign vectors are (+,+,-),(+,-,+),(-,+,+). Their collision pairs are distinct (the sign vectors are not equal up to global sign), again impossible with only one missing pattern. Thus all two-bit signed differences have four values.

Up to constants the triangle coordinates are
```
X_1=(A+B-C)/2, X_2=(A-B+C)/2, X_3=(-A+B+C)/2.
```
Adjoin the canonical fourth form X_4^*=(-A-B-C)/2. Any two different canonical forms have binary sum and a four-valued difference. If an extra column Z has binary sums to two different canonical forms, apply the four-value rigidity to those sums; Z must equal one of the other two canonical forms up to a constant. For example Y_1Z-Y_2Z=B-C forces Y_1Z=B or -C up to constants, giving X_3 or X_4^*. The other cases are the same sign calculation.

Let m be the number of binary edges of K5 and assume no affine pair (otherwise section 1 applies). If m>=8, a triangle exists (Mantel). The two remaining columns have at least five binary incidences to the triangle plus their mutual edge. Either both have at least two triangle neighbors, or one has three and the other one, with their mutual edge binary. In the first case both are canonical; in the second the three-neighbor column is the canonical fourth, so the other has binary sums to two distinct canonical forms and is also canonical. Five columns among four forms force a duplicate, contradiction.

If m=7, at least one extra has two triangle neighbors. Without a duplicate this is the fourth canonical form, giving a binary K4. The fifth column Z has exactly one binary sum with the K4, say D=Z+X_1 of absolute gap d>0. The remaining three sums are D+(X_j-X_1). Their base differences each have four values, involving respectively the three pairs of gaps {a,b},{a,c},{b,c}. If such a sum has <=3 values, pick one row at each distinct base difference; two resulting sums coincide, so d is a positive difference of two base values. Hence if all three sums were ternary, d would lie in all three sets {a,b,a+b,|a-b|}, {a,c,a+c,|a-c|}, {b,c,b+c,|b-c|}. This intersection is empty: sort 0<a<b<c; the last two sets intersect only in c by dissociation, and the first cannot contain c. Thus at least one of the three nonbinary sums has >=4 values.

These arguments show that for N=7,8 a model without affine pairs has m<=7, and if m=7 the nonbinary support product is at least 3*3*4. If m<=6, the total support product is at least 2^6*3^4=5184. If m=7 it is at least 2^7*3^2*4=4608. Both exceed 8^4=4096. (The m>=8 case instead already satisfies the sharp entropy bound by an affine pair.)

## 4. Binary K2,3 and the nine-row exclusion

Label the two-side coordinates X_1,X_2 and the three-side B_1,B_2,B_3. Suppose all six cross sums P_j=X_1+B_j, Q_j=X_2+B_j are binary, and no affine pair exists. Put D=X_1-X_2=P_j-Q_j. All four within-side differences have at most three values:

* If D has four values, binary difference rigidity forces each (P_j,Q_j) to be one of two types relative to (P_1,Q_1). Two of the three B columns have the same type, hence constant difference, forbidden.
* If B_i-B_j=P_i-P_j=Q_i-Q_j has four values, rigidity gives either Q_i=P_i+const (D constant), or Q_i=-P_j+const (D=P_i+P_j+const has four values, since the four bit pairs occur and gaps differ). Both impossible.

Thus each within-side sum has support >=ceil(N/3), since sum and difference together identify U. For N=9, suppose all four within sums have only three values. Let A=X_1+X_2. Since (A,D) identifies U, all nine combinations of the three A values and three D values occur. Write d_0<d_1<d_2 for D. At both extremes each (P_j,Q_j) is uniquely determined by D: two binary values can give an ambiguous difference only at the middle of a three-point arithmetic progression. For any B_i,B_j, the sum is -A+P_i+P_j-D. Its three values at either extreme are full translates of the same -A set. Since the total support is only three, these translates coincide, so
```
[P_i(d_2)-P_i(d_0)]+[P_j(d_2)-P_j(d_0)]=d_2-d_0
```
for every B pair. With three B vertices, each P_j increases by g=(d_2-d_0)/2; each Q_j decreases by g. Binary difference values then force d_1=d_0+g. At a row with D=d_1, put P_j=P_j(d_0)+g b_j, b_j in {0,1}. The B-pair sum differs from the extreme translate -A+const by g(b_i+b_j-1). Among three bits some two agree, requiring two A values a distance g apart to keep the sum in the three-value palette. But all A,D combinations occur, so such an A difference collides in 2X_1=A+D. Contradiction.

Therefore at N=9 some within sum has >=4 values, giving product >=2^6*3^3*4=6912>9^4. At N=10 all four within sums have >=4 values, giving product >=2^6*4^4=16384>10^4. This reduction applies to any size N, not just 9,10; the proof of the additional one-large-sum condition used the saturated 3x3 row rectangle at N=9.

## 5. Five binary edges, all other edges ternary: four-cycle with pendant

Assume N>=10 and no affine pair. Suppose the five binary edges form K2,3 minus one cross edge: P_1,P_2,P_3,Q_1,Q_2 are binary, Q_3 and the four within sums ternary. Again A=X_1+X_2, D=X_1-X_2. Since (A,D) identifies U and |A|<=3, D has four values. Normalize P=P_1, Q=Q_1 to binary values {0,a},{0,b}, with distinct positive gaps. The rigidity lemma and nonexistence of a duplicate B pair force P_2=-Q, Q_2=-P up to a common B_2 shift (remove it). Put C=P_3 with absolute gap c. Since B_3-B_1=C-P and B_3-B_2=C+Q each identify U jointly with a ternary sum, both differences have four values, so c differs from a and b. Also C-D=Q_3 is ternary and D takes four values. Two of the four D values must produce the same C-D; thus c=a+b or |a-b|. In either case exactly one unordered pair among the four D values is separated by c, since c is neither a nor b. Among the possible (D,C) combinations at most one collision of C-D can occur. If C varied within a D-fiber, at least five combinations would be used, giving at least four C-D values. Hence C is determined by D.

The two B sums involving B_3 are
```
Y_31=C+Q-A,   Y_32=C-P-A.
```
Their difference P+Q determines the (P,Q) bits, hence D and C, then either sum determines A. Thus the two ternary readings jointly identify U, giving N<=9, contradiction.

## 6. Exact five-cycle binary/ternary capacity

For the remaining five-binary graph C5, let its cyclic edge readings E_i=X_i+X_(i+1) be binary. They determine every column via
```
2X_i=E_i-E_(i+1)+E_(i+2)-E_(i+3)+E_(i+4).
```
Normalize a selected row to all zero (subtract each column's value there), so E_i is either 0 or a nonzero scale a_i, with signs unrestricted. A constant binary edge can still be represented with an unused nonzero scale. Each row is a five-bit pattern (32 possibilities) and the chord X_i+X_(i+2)=E_(i+2)-E_(i+3)+E_(i+4). All vertex and chord expressions are linear forms in five scales.

The [exact checker](../sims/binary_cycle_ternary_agent11.py) enumerates all canonical rational rowspaces generated by the 40 nontrivial potential chord equality hyperplanes (one-coordinate equations forcing a scale zero are discarded). A flat forcing any scale zero is discarded. Every actual model's rowspace of all chord equalities is included: each of its generating equality rows is in this list, and every intermediate join admits its actual nonzero scale vector. Project the vertex and chord forms to a rational kernel basis with a common integer multiplier; equality of projected forms is exact equality on that flat. The actual model can have extra vertex coincidences but cannot have fewer than the projected ones, so requiring all five projected coordinates distinct across chosen patterns is a safe upper screen. All actual chord equalities are encoded by its corresponding flat.

For each flat, select a subset of bit patterns including zero, with coordinatewise distinct projected vertex forms and at most three distinct chord forms in each of the five chord positions. The search uses exact compatibility clique branching; only monotone palette caps, clique coloring upper bounds and the following safe projection screen prune. Each chord depends on a cyclic triple of bits. Its three chosen colors cover at most the sum of the three largest multiplicities among the eight triple patterns. Each bit occurs in three such triples; the elementary projection inequality |U|^3<=product of the five triple-projection sizes follows from Shearer's entropy inequality with U uniform. Thus if the product of those multiplicity caps is <target^3, the flat cannot support target rows.

For target six the complete local replay:
```
relations 40
rank counts: 0:1, 1:40, 2:520, 3:2280, 4:2576
5417 flats, 5331 entered packing recursion, 483576 calls
EXCLUDED 6
```
The finite exact capacity is five, since the following five rows of integer column values are coordinatewise injective and satisfy every binary cycle and ternary chord cap:
```
0     0    0     0     0
91  -89  109  -109   109
90  -90  110  -110   110
-10  10   10   -10   210
100 -100  120  -100   100
```
These are doubled vertices from a scale vector (1,10,10,100,100) and bit patterns 0,19,18,26,22. No bound on label magnitudes is used in the exclusion. Distinct column-position offsets may be applied if cross-column distinctness is desired.

## 7. Combining the uniform support result

An affine pair is already handled by section 1. Without one, all supports are >=2. If N<=5 then 2^10>=N^4. For N=6 at least one edge is nonbinary by [Agent10's binary-palette classification](nonlinear-entropy-capacity-agent10.md), so product>=3*2^9=1536>6^4. For N=7,8 use section 3.

For N=9, if m<=5 the product is >=2^5*3^5=7776>9^4. If m>=7 then a binary triangle implies N<=8. At m=6, the triangle-free binary graph on five vertices is K2,3: maximum degree must be three, and its three independent neighbors must also join the remaining vertex to reach six edges. Apply section 4.

For N=10, if m<=4 the product is >=2^4*3^6=11664>10^4; if m>=7 a triangle is impossible as before; if m=6 section 4 applies. If m=5, any nonbinary support >=4 already gives product>=2^5*3^4*4=10368>10^4. Thus all five remaining supports must be 3 in a counterexample. Its triangle-free five-edge graph is either C5 or a four-cycle with pendant (it has a cycle, no triangles, and only five edges). Sections 5 and 6 exclude both. The uniform product theorem follows.

Independent review and external priority pending. The next sharp finite target is N=11, especially triangle-free four- or five-binary-edge profiles with the remaining palettes of size three or four. Nonuniform distributions on four or more rows without affine pairs remain an independent possible route. No original verified-count increment.
