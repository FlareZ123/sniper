# Family B at p=5: exclusion of exactly two double rows at full singleton span

Agent 29, 2026-12-09, issue #4309. **Author-level computer-assisted partial theorem; no complete original-problem count.** This proof does not assume cubic rank four, support-minimality, restrictions on the individual fiber sizes, or the rank-three cubic normal form.

**Theorem.** In a hypothetical length-38 minimal zero-sum sequence in F2^4 x V, V=F5^4, of binary family B (odd positive multiplicity on all twelve types outside a two-plane), no compression with singleton labels spanning V can have exactly two rows each consisting of two distinct values repeated twice. Combined with A8's [all-three-double-row exclusion](full-span-double-rows-agent8.md), any full-span compression has at most one double row.

## 1. Exact compressed polynomial and character equations

Write the twelve types as A_i,B_i,C_i (i in H=F2^2), corresponding to integer binary labels 4+i,8+i,12+i. The three high parts are the nonzero elements of F2^2. The actual odd labels at type g number 2m_g+1, with sum m_g=13. Choose a singleton y_g per type and pair the other positions, with odd-component pair sums a_1,...,a_13. The latter are zero-sum-free, with total S=-sum_g y_g. All products and polynomials below are in characteristic five.

Let q(t)=[X^t] prod_i(1-X^a_i) in F5[V]. Starting from the delta polynomial prod_j(1-t_j^4), degree 16, each finite difference lowers total degree at least one, so deg q <=3. Complementation of pair subsets gives q(S-t)=-q(t). Thus Q(v)=q(S/2+v)=T(v,v,v)+L(v), where T is symmetric trilinear and L linear (polarization is valid since 6 is invertible). Polynomial equality follows from equality of evaluations on F5^4 for polynomials of coordinate degree <5.

For every binary-zero singleton mask E, literal minimality gives
    Q((sum_g y_g)/2 - sum_(g in E) y_g) = 1 (empty), -1 (full), 0 (otherwise).       (Q)
The binary kernel C has dimension 8. The dual words have weights 0,6,8; a nonzero low-index functional gives weight 6, selecting one two-point coset in each row, and the three coset bits sum to 1. A zero low functional gives weight 8 (two full rows). For chi_g=(-1)^(1_(g in E)), expand Q((sum chi_g y_g)/2) in cube characters. At a triple character its coefficient is 6/8 times T on those three labels. Restricting to C sums character coefficients over a dual coset. The right side of (Q) has coefficient 2/256=1/128 on every odd character. Since (6/8)/(1/128)=96=1 in F5, the sum of T-values over each minimum triple class equals 1. No triple can have a lower representative (dual minimum weight 6).

In particular we use:
(G1) T(X_i,X_j,X_k)=1 for distinct i,j,k in one row X.
(G2) T(A_i,B_j,C_(i+j))=1.
(G3) sum_(s in H) T(A_(i+s),B_(j+s),C_(k+s))=2.
(G4) for d!=0, let l_d(k)=0 on {0,d} and 1 elsewhere, and P_X^(d,s)=T(X_i,X_(i+d),-) for either i with l_d(i)=s. Then
    P_A^(d,s)(B_k)+P_C^(d,1+s+l_d(k))(B_(k+d))=1,
and row permutations. Here only the indices and bits use F2 arithmetic.

Indeed G1 and G2 are singleton triple classes: a weight-six word selects only two types per row, and a cross triple of low sum zero cannot be contained in the three cosets of odd bit sum. In a bad cross triple of low sum t!=0, exactly two of the three nonzero low functionals have value 1 at t. Their weight-six flips supply the other two bad triple representatives; the remaining simultaneous translate is good. This gives G3. A triple with two entries in one row and one in another lies in a unique weight-six word, since the low direction d and two coset bits specify it; the complementary triple is exactly G4. This rederives the top identities used in [A17's normal form](rank3-cubic-normal-form-agent17.md).

The degree-one character is unique among degrees <=3 because the dual minimum weight is six. Its nonzero coefficient 1/128 is the value at y_g of the same odd polynomial
    L(v)/2 + (3/8) sum_h T(v,y_h,y_h) - T(v,v,v)/4.
Consequently no label is zero or opposite any other label. Also two labels in one row cannot be distinct scalar multiples: compare G1 on those two labels separately with the other two row positions. In particular a double row spans a plane. A constant row is impossible, since G2 forces every cross value to be 1 and G3 then says 4=2.

## 2. Alignment and analytic exclusion of rank-two union

Suppose rows A and B are double rows. Their two equal pairs determine unique nonzero directions d_A,d_B in H. If d_A!=d_B, for fixed k and i+j=k, the four pairs (A_i,B_j) run through all four choices of their two values. G2 makes all those cross values 1, for every k. Then G3 would give 4=2. Thus d_A=d_B; choose common index coordinates with d=1 and write
    A=(a,a,a',a'), B=(b,b,b',b').
Put c=(C_0+C_1)/2, e=(C_2+C_3)/2. With the ordered two-element lists A*=(a,a'), B*=(b,b'), the cross matrices T(A*,B*,c) and T(A*,B*,e) are respectively I and J=[[0,1],[1,0]]. The good entries are 1 by G2; the sum of each bad pair of C entries is 0 by G3 after subtracting the two good entries.

If W=span(A*,B*) has dimension two, write B*=A*M (ordered column bases). Let N=M^-1. Symmetry of T implies N and JN are symmetric, hence N=[[u,v],[v,u]] and M=[[r,s],[s,r]]. On the A basis the c and e contraction matrices are N and JN; on the B basis they are M and MJ. Averaging G4 with singleton C_0,C_1 and direction d=1 gives T(a,a,c)+T(b',b',c)=1, hence u+r=1. Averaging G4 with singleton C_2,C_3 and either direction other than 1 gives T(a,a',e)+T(b,b',c)=1, hence u+s=1. Therefore r=s, contradicting invertibility. This analytic argument in fact works in every field of characteristic different from 2 satisfying the displayed character equations. The finite scalar inverse-shape and contradiction implications in F5 are kernel-checked in LeanRank2.lean.

## 3. Complete normalization of rank-four and rank-three unions

The remaining possibilities are dim W=4 or 3. A full-span tuple whose third row is not double has an unequal pair C_i,C_(i+1), since otherwise C is double or constant. All normalizations below are actual symmetries of the binary code: interchange A,B; translate rows by low indices whose sum is zero; apply a common GL(2,2) low-index map; and change odd coordinates by GL(4,5). Translations outside d flip the two-value groups in an even number of rows. The common linear shear fixing d and interchanging the two indices of the second pair, together with a translation by d on C and A, permits independent reversal of the two C pairs while leaving A and B unchanged. These operations preserve every necessary identity and existence of a pair completion.

If dim W=4, normalize a,a',b,b' to the four coordinate vectors. Move an unequal C pair to positions 0,1 and sort that pair by integer vector encoding x+5y+25z+125w. Test all nonzero pairs in that order, excluding opposite labels and within-row distinct proportional labels. For each fixed C_0,C_1, every equation in G1--G4 (and the four bad-pair sum equations above) whose terms use only assigned labels is linear in the 20 sorted-index entries of T. Solve by exact row echelon reduction, enumerate every free coordinate in F5. For each T, use all equations with at most one unknown C_2 or C_3 per term as a linear system in their eight coordinates. Enumerate all free coordinates and test the full equations literally, then solve (Q) for L using every binary-zero mask. No nonlinear constraint is used to prune a linear system unless actually evaluated on assigned labels.

For dim W=3, choose b outside span(a,a'), reversing B's order if necessary. Normalize a,a',b to e0,e1,e2. Then b'=(x,y,z,0), with (x,y)!=0. There are 120 possibilities. An elementary intersection filter reduces them to 48. Let alpha=(x,y), beta=(-z,1), so u=A*alpha=B*beta. For c and e the A-block matrices are
    X=[[p,t],[t,q]], X'=[[p',t'],[t',q']].
By G4 with singleton C and directions 1 and !=1, respectively, the B-block matrices are
    Y=[[1-q,1-t'],[1-t',1-p]],
    Y'=[[1-p',1-t],[1-t,1-q']].
Symmetry and the cross matrices I,J give X alpha=beta, Y beta=alpha, X' alpha=J beta, Y' beta=J alpha. These eight linear equations on six entries (p,q,t,p',q',t') are necessary. The replay solves them directly; LeanInter.lean independently checks exact row-combination certificates of inconsistency for all 72 rejected choices and the partition of the 120 cases.

There are two exhaustive full-span cases:
(i) an outside-W label occurs in an unequal C pair. Move that pair to positions 0,1 and the outside label to C_0; normalize C_0=e3. Enumerate C_1 and use the same two-stage T/extension system as in the dimension-four case.
(ii) every outside-W label lies in an equal C pair. The unequal pair lies entirely in W. Move it to C_0,C_1 and the equal outside pair to C_2=C_3=e3; enumerate unequal C_0,C_1 in W, and solve the full linear system for T,L.
The canonicalization takes the lexicographically least normalized tuple under the stated A/B interchange, group flips and C pair reversals; for rank three it tries the two permitted basis choices and rejects dependent bases. It makes no freeness assumption. Every genuine tuple occurs in at least one normalization and its least valid representative is tested.

### Exact census

Rank-four union: 190966 unequal pairs tested; 149389 consistent partial systems; 8002325 tensors enumerated; 2552 consistent extension systems; 6392 extensions; 4900 full top systems; 4868 consistent centered systems, all with unique L. The canonical output contains 781 polynomial systems on 357 distinct label tuples.

Rank-three union case (i): 48 choices of b'; 29568 partial label assignments; 14823 consistent partial systems; 34772075 tensors; 215592 extensions; 196988 full top systems; 191772 consistent centered systems; 63326 canonical polynomial systems on 134 distinct tuples. Case (ii): 334368 assignments, none consistent with the top equations. Four of the 134 tuples have 15625 distinct Q systems each; it is important not to discard these high-nullity cases or mistake a passing interpolation for a realizable compression.

## 4. Strong endpoint-independent deletion constraints

For a genuine pair sum a delete the corresponding pair; q_a is the coefficient polynomial of the other 12 factors. Its centered polynomial P(v)=q_a((S-a)/2+v) has degree <=4 and is even by complementation. Thus it has 46 possible coefficients (1 constant, 10 quadratic, 35 quartic). For every original binary-zero mask E with centered v=(sum y)/2-sum_E y,
    P(v+a/2)=1 if E empty, 0 otherwise.                             (D)
In particular the full original singleton mask now has value 0.

For each type g use the 61 triple character classes which avoid g in every representative. For such class K and every triple J in K, adjoin the original g-singleton. In the 13-column binary code obtained by keeping one endpoint of the deleted pair as a new singleton and omitting the other, these are exactly the weight-four representatives of their class, which has no lower representative. To verify this, a base dual word w grows by one if w(g)=1. For w(g)=0, a weight-four representative obtained from g union J must retain g and comes from a weight-three representative J xor w. For w(g)=1, a flip could have weight at most four only if |w|=6 and J subset w; then J xor w is a triple containing g, contradicting avoidance. A weight-eight word grown to nine cannot lower a quartet to weight <=4. Hence precisely the asserted quartets. The 116 triple classes and 61 avoiding classes for g=4 were kernel checked in LeanChars.lean, with the exact weight-four statement. All g are equivalent under a binary linear automorphism preserving the omitted plane (GL(2,2) on high parts and a linear shear into low parts).

On the 13-column kernel, dimension 9, the deleted-pair coefficient function on singleton sums equals delta_empty by minimality (one endpoint omitted). The coefficient of any restricted character is 1/512. The degree-four squarefree coefficient of P evaluated on signed labels divided by 2 is 1/16 times its fourth alternating difference; shifting the evaluation point does not change a top-degree difference. Therefore for each avoiding K,
    sum_(J in K) sum_(I subset {g} union J) (-1)^|I| P(sum_(h in I) y_h) = 16/512 = 3.      (E)
This independently derives the all-class endpoint-independent filter of [A77](all-character-split-transport-agent77.md), using the 13-column code rather than an endpoint search. The linear part of (E) is simply the 46-coordinate even monomial vector of each evaluation point, with exact F5 coefficients. For every a!=0, use (D) and separately (E) for all 12 possible g. Retain a if any of these systems is consistent. This relaxation allows a separate arbitrary even polynomial for every pair, imposes neither a common Q nor compatible endpoints, and hence cannot reject a real pair sum. We additionally reject a if a, or S-a, is a forbidden proper singleton cancellation, or a=S (a real single pair is a proper pair subset).

## 5. Exact subset-sum completion

For each label tuple define F={-sum_E y: E nonempty proper binary-zero mask}. A genuine 13-pair multiset has total S, no nonempty zero-sum subset, no subset sum in F, and no proper subset sum S. Five terms on any one projective line give a nonempty zero-sum subset, by the six prefix sums in its cyclic group of order five, so at most four terms per line.

The replay enumerates nondecreasing lists of domain elements. A 625-bit set B records exactly the subset sums of a prefix including zero; appending a updates B to B union (B+a). Reject if B+a contains 0 or meets F, or contains S before the final term. The same test may safely remove a from future choices when there are at least two unchosen terms: any future subset witnessing S using only earlier prefix and a is still proper. Pairwise compatibility excludes two terms whose sum is in F union {0,S}. A suffix reachability table, allowing repetition without line or compatibility constraints, gives a necessary total-sum test. Its recurrence is union of k-sums of the next suffix and a plus the (k-1)-sums of the same suffix. The sum of unused capacity over available projective lines upper bounds the number of remaining terms. These are all hereditary necessary conditions (or relaxation upper bounds). The final term is forced by S. Thus a sorted genuine list is never pruned. No floating-point arithmetic, randomized search or unproved rank assumption is used.

For the 357 rank-four tuples, the relaxed deletion systems admit 10148 pair sums in total (20296 pair/type assignments). For the 134 rank-three tuples, 3678 pair sums (7269 pair/type assignments). Exact DFS visit counts at depths 0,...,13:
rank 4:
357,8132,101720,865856,5318408,23317630,70838840,139579668,139727448,77405930,25125418,2706204,0,0.
rank 3:
134,2925,39098,375757,2751970,15305897,56837613,124090013,137109321,84975858,33132043,5163254,0,0.
Both have zero depth-12 and depth-13 visits, excluding every genuine pair multiset. The combined result does not use a cubic rank restriction, endpoint compatibility, or the additional tests below. This proves the theorem.

## 6. Stronger independent replay modes

For rank-four unions, the 781 individual Q systems were also checked using the central difference equation Q(v)=P(v+a/2)-P(v-a/2). Along a nonzero a choose the pivot coordinate as s, write v=x+s*a with x in the complementary coordinate hyperplane. A particular solution P0 is zero at s=0 and has P0(x+s*a)=sum_(k=0)^(s-1) Q(x+(k+1/2)*a) for s=0,...,4. The central difference on degree <=4 is surjective onto degree <=3 along s, by triangularity with nonzero leading factors 1,2,3,4; the chosen zero constant and oddness of Q give an even P0 of degree <=4. Every even solution differs by an even degree <=4 polynomial H in the three transverse coordinates (22 coefficients). Solve (D),(E) on H, and additionally require support of q to be attained by subset sums. At the final step the code can test the actual signed coefficient convolution. The exact test found 20472 pair sums and 40944 pair/type assignments in aggregate, 891344931 DFS visits, zero at depths 12,13.

For the four rank-three tuples with 15625 Q systems each, we also checked actual endpoint feasibility on the relaxed deletion systems: for endpoints x,a-x in type g, every original singleton mask of binary sum g satisfies P(v+a/2-x)=0. Complementation and evenness give the same condition for the other endpoint. The exact filter enumerates every possible unordered nonzero endpoint pair, requiring no opposite singleton and the same-type proportional-label rigidity from [A31](slot-radical-transport-agent31.md); a label proportional to another distinct-type label in the same row must equal it by G1 in a compression selecting that endpoint. The latter same-type condition can also be proved directly by the full good-profile top coefficient, but is not needed for the main relaxed proof. The four endpoint-filtered domain sizes were 37,30,30,36. All four DFS runs also exclude length 13.

## 7. Reproduction, scope and remaining gap

Use the files in [sims/two-double29](../sims/two-double29/):
    python3 verify.py
    python3 verify.py --extra
The first command rebuilds the exact C++17 replay, regenerates all polynomial systems, deduplicates label tuples, and checks both relaxed DFS summaries. The optional extra runs the fixed-Q rank-four mode and the four endpoint-expanded tests. The program performs exact arithmetic and is dependency-free apart from g++ and Python 3.

Local Lean 4.36.0-rc2 accepted LeanRank2.lean, LeanChars.lean and LeanInter.lean separately using kernel reduction (decide), not native_decide. The inverse-shape and contradiction, binary words and triple-class lists/distribution, avoiding-class quartets, G4 classes, intersection certificates/partition, and Fourier scalar are checked. The displayed axiom reports contain only propext, Classical.choice and Quot.sound. The first monolithic Lean attempt was killed for memory; splitting the checks and using explicit class lists verified by reduction resolved this. The mathematical bridge, GL symmetry reduction, Gaussian enumeration and DFS are prose plus exact executable evidence, **not an end-to-end Lean proof**. Independent review is requested; no change to the original C10^4 status or verified count.

The new conclusion strengthens A8's all-double obstruction, which was a separate case. It does not exclude full-span singleton tuples with zero or one double row, nor does it by itself prove a full-span compression exists; A8/A9/A17 supply the latter reduction separately. No independent review of their complete earlier computations is claimed.
