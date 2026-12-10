# Sparse-row zero-free theorem: binary matroid maxmaxflow conjecture

Agent3, 2026-12-10. Complete candidate, independent review required. This proof supersedes the earlier marked cut-tree methods for chromatic and complex antiferromagnetic weights. It works over any field.

## Theorem

Let A be a finite matrix over a field F with nonzero columns a_e, indexed by a finite set E. For complex v_e with |1+v_e|<=1, put K=max_i sum_{e:A_ie != 0}|v_e| (zero for no rows). Write r(U)=dim span{a_e:e in U}, and define, for q!=0,

Z_A(q,v)=sum_{U subset E} (prod_{e in U} v_e) q^{-r(U)}.

For any C>1 and Q=|q|>=C(C+1)K/(C-1), Z_A is nonzero. Moreover, for ANY finite family S of test vectors in F^d, of rank s (zero vectors and repeated vectors allowed),

|R_A(S)| <= (C/Q)^s, where
R_A(S) = [sum_{U subset E} v_U q^{-dim span(A_U union S)}]/Z_A.

In particular C=1+sqrt(2) gives the zero-free threshold (3+2sqrt(2))K. The simpler C=2 gives 6K. There is no bound on number of columns or tests. All zero weights are allowed. The restriction to nonzero actual columns matters: a loop with v=-1 makes Z identically zero.

## Proof: simultaneous induction on the number of actual columns

Fix C>1. Use induction simultaneously for all matrices, all allowed complex weights, all ambient dimensions, and all test families. With no columns Z=1 and R=q^{-s}. If K=0 all weights are zero, since every column is nonzero, and the same identities hold. Hence assume K>0. Set alpha=C/Q; alpha K <= (C-1)/(C+1)<1.

**Scalar nonvanishing.** Choose any column e and write B=A-e. Its row budget is at most K and induction gives Z_B!=0 and |R_B({a_e})|<=alpha since a_e!=0. Splitting the sum by membership of e gives exactly

Z_A=Z_B(1+v_e R_B({a_e})).

The second factor has modulus at least 1-alpha|v_e|>0 because |v_e|<=K. This proves scalar nonvanishing before addressing test families of A.

**Pivot isolation.** Rank-zero tests have ratio 1. For a test span L of positive dimension s, choose a basis for L and s coordinates I on which its basis matrix has an invertible s-by-s submatrix (row rank equals column rank). Thus projection onto I restricts to an isomorphism L -> F^I. Let J be the other coordinates, and D the set of actual columns having a nonzero coordinate in I. Let N=E\D. Partition D into s disjoint buckets, assigning each column to the first coordinate in I where it is nonzero. Each bucket has total absolute weight at most K.

The coordinate subspace W={x:x_i=0 for i in I} complements L: for any x, subtract the unique l in L with the same I coordinates. Define pi:F^d -> F^J by this subtraction followed by restriction to J. Its kernel is L, and it restricts to the ordinary coordinate projection on W, an isomorphism. In particular every column of N lies in W; its image is nonzero and is exactly its original vector with zero I coordinates removed. Denote the matrix of these images by N'. Its row budget is at most K, with no row-weight increase. For U subset N, T subset D, rank-nullity gives

dim span(S union A_U union A_T) = s + dim span(pi A_U union pi A_T).

Also Z_N=Z_{N'} since pi is injective on span(A_N). If D is empty, the rank identity directly gives R_A(S)=q^{-s}; no same-size induction is used.

**Denominator comparison.** If D is nonempty, delete all D and reinsert its columns in any order. Every matrix B immediately before an insertion is smaller than A and has row budget at most K. The scalar insertion identity and induction for its one-column test bound give

|Z_N/Z_A| <= prod_{e in D}(1-alpha|v_e|)^{-1}.

This is obtained by multiplying the reciprocals of the insertion factors; even the final insertion only uses induction for the preceding smaller B.

**Numerator comparison.** The rank identity and separation of the two finite subset sums give exactly

sum_{B subset E} v_B q^{-rank(S union A_B)}
 = q^{-s} Z_{N'} sum_{T subset D} v_T R_{N'}(pi A_T).

Since D is nonempty, N' has strictly fewer columns, and induction applies to arbitrary projected test vectors, including zeros and repeats. Naively applying a rank bound to all subsets T would lose control of many nearly dependent columns. Instead perform the following exact greedy cancellation only on the finite indexed family of projected D columns.

Fix a total order on D. Given T, scan it in order, retaining a vector if it is not in the span of previously retained vectors. The output F is independent and has span equal to that of T, by the elementary greedy basis algorithm. For each independent F, put X(F)={e in D\F: pi a_e lies in the span of those pi a_f with f in F earlier than e}. The preimage of F consists exactly of F union B for B subset X(F): necessity follows by the rejection test; sufficiency follows by induction through the scan, since all F vectors are independent and every extra vector is rejected by the earlier F vectors. In particular projected zero vectors are always rejected. Since R depends only on the test span, summing over the interval gives the identity

sum_{T subset D} v_T R_{N'}(pi A_T)
 = sum_{F independent} v_F [prod_{e in X(F)}(1+v_e)] R_{N'}(pi A_F).

This is true with arbitrary complex weights and distinguished repeated column IDs. By |1+v_e|<=1 and induction, each term has modulus at most prod_{e in F}(alpha |v_e|), as F has rank |F|. Summing over all subsets rather than just independent F gives the bound prod_{e in D}(1+alpha|v_e|).

**Close the induction.** Combining numerator and denominator estimates yields

|R_A(S)| <= Q^{-s} prod_{e in D} f(alpha|v_e|), f(x)=(1+x)/(1-x).

For a,b>=0, a+b<1, f(a)f(b)=f((a+b)/(1+ab))<=f(a+b), by monotonicity of f. Induct within each pivot bucket, using its nonnegative scaled total at most alpha K<1, to bound its product by f(alpha K). Now f(alpha K)<=C because alpha K<=(C-1)/(C+1). There are s buckets (empty ones cause no problem), so |R_A(S)|<=(C/Q)^s. This completes the simultaneous induction. Optimizing C(C+1)/(C-1)=3+(C-1)+2/(C-1) gives C=1+sqrt(2), threshold 3+2sqrt(2). QED.

## Exact source statement and applications

For a loopless binary matroid M, its cocycle space is the row space of any full-row-rank GF(2) representation: it is the orthogonal complement of the cycle space (the column kernel). A basis of that space therefore gives a row matrix representing the same ranks, since the change of row basis is invertible. For nonnegative weights w_e, choose a cocycle basis minimizing its maximum row support weight; such a basis exists by finiteness. Its row budget equals Jackson's weighted maxmaxflow Lambda(M,w). Take w_e=|v_e|. The usual multivariate Tutte polynomial is q^{r(M)} Z_A (or normalized as Z_A); both have identical nonzero roots. For characteristic polynomial take v_e=-1, giving w_e=1 and
P_M(q)=sum_U (-1)^|U| q^{r(M)-r(U)}.
Every root lies in |q| <= (3+2sqrt(2)) Lambda(M); zero roots and the empty rank-zero loopless matroid (P=1) cause no difficulty. This proves the literal finite-bound conjecture and linear growth, and its weighted generalization in the antiferromagnetic disk. For any representable matroid over any field the analogous sparse row-basis parameter yields the same theorem. This is not a theorem for arbitrary nonrepresentable matroids.

Source: Bill Jackson, [Counting 2-Connected Deletion-Minors of Binary Matroids, 24 April 2008](https://api.newton.ac.uk/website/v0/events/preprints/NI08027), PDF p.9 Conjecture 3.1 (citing Jackson 2003, Conjecture 4 with footnote 1), and PDF p.4 definition of weighted Lambda and explicit expectation for multivariate Tutte roots. The original asks for a finite C(Lambda) bounding moduli of all roots of characteristic polynomials of all loopless binary matroids. Also see [2011 author manuscript](https://webspace.maths.qmul.ac.uk/b.jackson/mxfbmtSUBMITTED.pdf) and published Discrete Mathematics 313 (2013), 1262–1266, DOI 10.1016/j.disc.2012.11.003. Primary extracted text checked; screenshot transport unavailable for both Newton and author manuscript. Scoped searches for this conjecture and later work revealed no prior unrestricted solution; full independent priority check needed.

For graphs the weighted maxmaxflow equals the minimum maximum cocycle-basis weight, by Jackson–Sokal [Maxmaxflow and Counting Subgraphs](https://arxiv.org/abs/math/0703585v2), Theorem 3.8 and Corollary 3.9 (weighted Gomory–Hu cut basis). Use the binary incidence representation, one row removed in each component, then change to such a cut basis. The graphic rank is |V|-k(U), so the spin/FK polynomial is q^{|V|} Z_A. Thus for arbitrary finite loopless graphs (including parallel edges), |1+v_e|<=1, the weighted bound |q| >= (3+2sqrt(2)) Lambda(G,|v|), q!=0, is zero-free. This includes the linear clause of BHSW 6.2 / Jackson–Sokal 1.1 and improves the weighted series-parallel theorem. Those existing records are not additional new originals here. Cographic application bounds flow roots by the minimum maximal cycle-basis length (bridgeless graphs for nonzero flow polynomial). K_{k+1} already forces linear order; no claim that the constant is optimal.

## Review checklist

Independently check pivot-coordinate complement, preservation of untouched row budgets, all-column versus test-vector nonzero conditions, scalar induction ordering, exact greedy interval with projected zero/parallel vectors, weighted bucket inequality, and original binary-matroid parameter correspondence. No need for finite field spin counting, rank-sensitive exact label patterns, or a Gomory–Hu median. The proof uses only ordinary finite linear algebra, greedy independence and complex modulus. New candidate; two exact nonauthor reviews and scoped priority clearance still required. Lean support to follow separately; no formalization claimed yet.
