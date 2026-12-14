# Minimum-rank additivity through rank six

Agent142, 2026-12-14. Complete author-level mathematical companion with exact exhaustive C++ certificates; independent mathematical review and scoped priority assessment requested. The frozen original C1.12 proof and original-problem count remain unchanged. This supersedes the rank-five threshold as a companion, not its proof.

## Theorem

For arbitrary finite oriented graphs L,R, define tmr(D) as the minimum rank over F2 of a symmetric decycling matrix, with arbitrary diagonal and nonedge entries. Then

    tmr(L) >= 6  =>  tmr(L=>R) >= tmr(R)+6.

In particular, tmr(L=>R)=tmr(L)+tmr(R) when min(tmr(L),tmr(R))=6, in either direction. Together with the preceding rank <=5 theorems, additivity holds whenever the smaller factor rank is at most six. Genuine minimum-rank nonadditivity requires both factor ranks >=7. This is not a claim of unconditional inversion-number additivity. If inv(L)=6 and inv(R) is even, the usual rank/inversion relation gives inversion-number additivity as well.

## 1. Compression and word notation

Use the whole-word compression of [A129](rank-four-additivity-agent129.md) and [the rank-five proof](rank-five-additivity-agent142.md). Fix a joint optimal symmetric decycling matrix of rank k, represented by a nondegenerate form B on a k-space, with its witnessing total order. Let U be the span of the left labels. The restriction B|U has rank t>=tmr(L), and its nondegenerate quotient U/rad(U) has matrix C in a basis. For consecutive left labels u_i (u_0=0), let p_i=u_i+u_(i-1), with quotient coordinates x_i. Write P for the matrix of ambient p_i columns and X for the matrix of quotient x_i rows. The x_i span F2^t, and P^T B P = X C X^T.

The right interval evaluations P^T Bv are the standard indicators of the consecutive initial intervals, or zero on the last suffix. A signed permutation of these intervals, with the suffix fixed, changes the right reversal bits by the symmetric form D on these indicators: D_ij for i<j is the inversion of the interval permutation, and D_ii records its independent internal reversal. Empty intervals cause no difficulty. Put H=X^T D X. The adjusted ambient form B_D=B+B P D P^T B is a valid right decycling form. For z in ker(C^(-1)+H), a=P D X z satisfies P^T B a=Xz and B_D(a,-)=0; the map z->a is injective. Hence

    tmr(R) <= rank B_D <= k-t+rank(C^(-1)+H).          (1)

Selecting a nonsingular principal t-by-t Gram submatrix instead (the usual symmetric Schur pivot proves existence), the t cut differences form a basis, and the inverse Gram off-diagonal matrix defines a t-tournament. Decycle it using at most M(t)=max inv(T) on t-vertex tournaments. Realize the order by signed interval permutations, and adjust diagonal entries independently. This gives

    tmr(R) <= k-t+M(t).                                 (2)

The attainable off-diagonal masks of a word are the XOR of wedge(x_i,x_j) for the inverted occurrence pairs, plus independent outer(x_i) terms. Here wedge(x,y) is the off-diagonal part of xy^T+yx^T and outer(x) that of xx^T. A basis of occurrences permits every diagonal change independently. Coverage modulo r outer masks (allowing zero) therefore gives a choice in (1) with residual rank <=r. A change of reference order translates the attainable set by the wedge mask of the order change, and invertible coordinates act by congruence on the full symmetric forms. Full coverage modulo r outer products is invariant under either change. A spanning covering subword suffices: put all unused occurrences at the end in a fixed order and vary only the subword, obtaining a fixed translate of its attainable forms. Ignore zero increments.

## 2. Stronger left-rank obstructions

Write w_i=x_1+...+x_i for the quotient coordinates of the left labels. We use four facts which do not restrict the order of the increments.

**Nondegenerate compression.** If S is a nondegenerate subspace for C of dimension s and q increments lie outside S, project w_i to S^perp. There are at most q consecutive constant projected runs after an initial zero prefix. The S component of the old Gram form has rank <=s and can be kept unchanged. The S^perp component has constant entries between runs. Its between-run entries define an arbitrary tournament on the runs, which can be decycled with <=M(q) inversions; move whole runs into that witnessing order. Inside each run independently reverse its old order to match the diagonal bit of the new run form. Keep the initial zero prefix fixed with zero projected label. This produces a left decycling form of rank <=s+M(q). Internal zero runs can be treated as distinct runs. A terminal zero suffix can also be held fixed with zero projected label; when the final projected sum is zero this reduces the count by one (if q>0).

More generally, for any subspace W of dimension p, let z=dim rad(C|W). Choose z word increments outside W whose pairings with this radical are linearly independent; they exist because the word spans the nondegenerate space. Adjoin them to W to obtain a nondegenerate S of dimension p+z. Indeed an element of S orthogonal to W has zero coefficients on the newly chosen vectors (pair with the radical), then lies in rad(C|W), and pairing with the new vectors forces it to vanish. Thus if q increments were outside W,

    tmr(L) <= p+z+M(q-z).                                (3)

Use M(2)=0, M(4)<=1, M(6)<=2, M(8)<=3, M(10)<=4 (proved in section 5), and M(n)<=1+M(n-1) by one source elimination, so M(9)<=4, M(11)<=5. Monotonicity in n is by adding vertices. Consequently each of the following forces tmr(L)<=5:

- at most eleven nonzero increments;
- twelve nonzero increments with sum zero (terminal zero suffix);
- a one-dimensional W with <=9 outside increments: z=0 gives 1+M(9)<=5, z=1 gives 2+M(8)<=5;
- a two-dimensional W with <=6 outside increments: z=0,1,2 give respectively 2+M(6), 3+M(5), 4+M(4), all <=5.

**Dual restriction obstruction (t=6).** Let A=C^(-1), viewed as the form on the coordinate dual space. For any dual subspace F of dimension f, let q be the number of increments not annihilated by F, and let r=rank(A|F). Select a nondegenerate subspace F'<=F of dimension r (symmetric principal-minor argument). Then S=ann(F') is nondegenerate for C, of dimension 6-r: C identifies F' with a nondegenerate orthogonal complement. At most q increments are outside S. If 1<=r<=5 and q<=2r, then (3) with z=0 gives 6-r+M(q)<=5. If r=6 and q<=11, the same bound follows. Thus a rank-six left factor requires rank(A|F)<ceil(q/2) for the tested q<=2f, except q=12,f=6 which we do not test.

**Independent-run singularity obstruction (t=6).** Suppose the q nonzero increments projected to the quotient by ann(F) form a basis (q=f), or a full circuit (q=f+1 and projected sum zero). Their nonzero consecutive partial-sum labels are f independent runs, with possible initial/terminal zero runs only. The pulled-back dual forms f_i of those independent run labels give precisely their indicator functions, and span F. Let J be the matrix with these f_i as columns. Permuting and independently reversing these runs changes the left form C to C+J E J^T, where E is the signed-permutation inversion matrix (zero runs at either end stay fixed). The matrix determinant lemma gives det(C+J E J^T)=det(C)det(I+E J^T A J). If A|F is nonzero, a nonzero diagonal entry allows reversal of that single run to make the determinant zero. Otherwise choose a nonzero off-diagonal pair at minimum index distance in the current run order and reverse the whole interval between them. The restriction of J^T A J to this interval has only the endpoint pair nonzero, and the restriction of E has all off-diagonal entries one and diagonal zero. The endpoint rows of the corresponding block of I+E J^T A J are zero, so its determinant is zero (outside the reversed interval the rows are identity rows). The left rank becomes <=5. Hence a rank-six left factor in either independent-run case must satisfy A|F=0. If f>3, this is impossible for a nonsingular 6-dimensional form, by F<=F^perp and dimension. The projection criterion is valid for any word order: a spanning list of f+1 with zero sum has exactly its full-sum relation, so the first f partial sums are independent.

## 3. Exact period certificate, t=6

Let E be the F2-vector space of off-diagonal masks (dimension 15), and let S_w be the set attainable by signed occurrence permutations of a fixed word w. Its translation period P_w={h:S_w+h=S_w} is a linear subspace. The characteristic function of S_w has Walsh transform supported on characters b. Translation by h multiplies the coefficient of b by (-1)^(b.h). Invertibility of the Walsh transform therefore gives

    P_w = (span{b: Walsh(1_Sw)(b) !=0})^perp.             (4)

There is an exact saturation rule. A letter x is saturated if outer(x) and wedge(x,e_i) for every basis vector e_i belong to P_w. Then wedge(x,y) belongs to P_w for every y. Append x to the reference order; deleting it from any signed permutation subtracts only a sum of these wedge terms and optionally outer(x), so every attainable mask of the longer word belongs to S_w. Conversely append it unchanged at the end of any witnessing permutation. Hence S_(w,x)=S_w, with exactly the same period and saturated letters. A different reference order translates the set but preserves its period. Thus adding arbitrarily many saturated letters retains its period. Since zero belongs to S_w, every mask in P_w is attainable for any reference order, not merely for the sorted order used by the computation.

For a fixed basis (the six standard letters) retain at most four additional occurrences of each nonzero letter. Coordinate permutations canonicalize the extra multiset. The program enumerates the deletion tree of these capped multisets. A covering word (period = all E) is removed; a candidate with a deletion already removed is discarded by the covering-subword implication. At each surviving capped multiset it computes the exact period, unless some deletion predecessor has the additional letter saturated, in which case (4) and the saturation rule propagate that predecessor's period (coordinate permutation transformed back). This is an equality, not an approximation.

To compute the period from scratch, quotient E by the span of outer masks of all letters. In that quotient use a mixed-radix state consisting of the counts of each letter already placed. From the zero state and empty mask, append letter type i last; XOR the wedges with all already placed higher-index types, with their counts taken modulo 2. All orderings and only orderings are represented by this recurrence, by induction on total count. Bitsets encode each state exactly. The Walsh transform of the last state's 0/1 bitset gives the annihilating row basis in the quotient. Lift it along the quotient map (adjoint) to obtain the exact orthogonal basis to P_w in E. No floating point or randomization is used.

For a retained capped word, call any type whose additional multiplicity hits four a capped type; only such types could have additional occurrences in the actual word. If none are capped and the length is <=11, or length is 12 and total sum zero, use the short-run obstructions. Otherwise:
1. Enumerate every nonzero dual subspace F of F2^6 (2824). Only consider F which annihilate every capped type, so q and all projected increments are unaffected by removing the cap. Require q<=2 dim F; omit q=12,f=6.
2. In the independent-run cases q=f or q=f+1 and projected sum zero, the necessary restriction A|F=0 is a list of linear equations on the 21 symmetric entries of A. If f>3, certify immediately. In all other cases impose the necessary rank bound from section 2.
3. If all capped types are saturated, and the linear equations imply every row of P_w^perp vanishes on the off-diagonal mask of A, then A's off-diagonal lies in the actual uncapped word's period. The basis reversal bits supply all diagonals, giving H=A and full rank drop six.
4. Otherwise enumerate the entire kernel of the linear equations by an explicit row-echelon basis and Gray code. Reject singular A. For nonsingular A, either all capped types are saturated and the off-diagonal lies in P_w, or some tested rank bound fails, proving left rank <=5. A surviving nonsingular form would be printed as unresolved, not as a counterexample.

The finite replay [rank6_cert.cpp](../sims/rank6_cert.cpp), Git blob 34ce1b4f166c335d706f36b0c965f7ea2bc6aa04, enumerates every subspace by adjoining a vector outside the previous subspace; every such extension is generated. The equations for pairing f,g have off-diagonal coefficients wedge(f,g) and diagonal coefficients f&g. The kernel enumerator fills pivot entries in increasing pivot order since each row's pivot is its highest bit. All enumerated forms satisfy the exact linear equations. The capped search ends with an empty level 30; the total retained noncovering orbits at levels 1..29 is 166595. The counts (including level 30) are

    6,43,248,577,942,1573,2534,3949,5951,8388,11005,13489,15495,
    16680,16860,15999,14247,11884,9286,6766,4587,2878,1663,873,415,
    173,62,18,4,0.

Every level reports unresolved 0; 1985 periods computed directly, the remainder propagated by the saturation rule. In the earlier version without the terminal-zero bound there was one unresolved orbit at level 6: extras 1,2,4,7,7,56 (basis 1,2,4,8,16,32). Its twelve increments have total XOR zero and no cap reached. Thus the terminal-zero bound closes it exactly, independently of A. The final replay including that bound returns exit status 0. No bound on actual word length is assumed.

## 4. Exact coverage, t=7 and t=8

Use the same cap four deletion-tree argument, but only test full coverage modulo t-6 outer masks at levels 1..4 for t=7 and 1..3 for t=8. At later levels retain every candidate not known to contain a covering subword, so this is a safe overapproximation of noncovering words. In each retained word test either the uncapped short-run length bound or a W of dimension one with q<=9 or dimension two with q<=6, containing every capped type. For t=8 only the one-dimensional test is needed. By (3), these certify tmr(L)<=5 even after restoring arbitrary multiplicities.

The exact [rank67_8.cpp](../sims/rank67_8.cpp) blob ca68daf8c9f3841059c61c48edb6df358664d787 computes coverage in the quotient by the independent outer masks. The t=7 routine uses occurrence subset DP: append occurrence i last, XOR the wedges with higher-index occurrences already placed; induction is the same as in section 3. The t=8 routine enumerates every occurrence permutation recursively, skipping interchangeable equal letters, whose mutual wedge is zero. Then add every possible outer mask once or twice in the quotient by exact bitset shifts; zero included. Both tests give complete coverage iff the whole quotient bitset is filled. The retained counts by extra length are

    t=7: 7,57,69,57,66,71,69,62,49,32,19,9,3,0
    t=8: 6,6,4,4,2,0.

All levels report unresolved 0 and terminate with exit 0. Therefore for t=7,8 and tmr(L)>=6, a residual of rank <=t-6 exists in (1).

## 5. Ten-tournament bound and rank-nine coverage

The following two finite certificates share the same exact table; see [rank6_tournament9_10.cpp](../sims/rank6_tournament9_10.cpp), blob 9a073c9d09ea6bc488a164898cad24289d2adde4. In this program the bit for i<j is j(j-1)/2+i, 1 for the backward edge. Generate all transitive 8-tournament masks by enumerating the 8! total orders, then XOR all clique masks twice, with the empty clique permitted. Thus the table is exactly inv<=2 on eight vertices. A single inversion of v with its in-neighbors makes v a source; likewise invert v and its out-neighbors to make it a sink. Deleting it afterwards gives a residual computed by flipping the neighbor clique and removing its incident edges. Call a 9-tournament easy when some such source/sink deletion has residual marked in the eight-table. All easy tournaments have inv<=3; hard means only that this sufficient test fails.

Enumerate representatives on 2..8 vertices by extending every preceding representative by each neighborhood of a new vertex. Canonicalization uses the ordered equitable partition obtained by iterative outdegree-to-cell refinement from one cell, followed by minimizing the mask over all permutations within each final cell, concatenated in cell order. Each refinement is isomorphism invariant; the final within-cell permutations include every possible isomorphism between identically colored partitions. Equality of the resulting masks implies isomorphism, and isomorphic inputs give the same mask. Induction on deleting a vertex proves this is complete. For all 6880 eight-representatives extend by 256 neighborhoods, test easy9, and canonicalize hard extensions. This gives 1222 hard nine-representatives.

**M(10)<=4.** For any 10-tournament first make its last vertex a source and delete it. If the residual is easy9, at most four inversions suffice. Otherwise relabel the residual as one of the hard representatives and undo the source-making inversion. Given residual m and the original backward mask j of the last vertex, the original tournament is uniquely m XOR clique(511 XOR j) XOR (j<<36), where the clique is on the other nine vertices. Try all 512 choices of j for every hard representative. In every case some source/sink deletion gives easy9, hence at most four inversions suffice. Counts:

    8: inv<=1 count 5483520/268435456
    8: inv<=2 count 156413952/268435456
    reps 2..8: 1,2,4,12,56,456,6880
    hard 9 extensions 11456, representatives 1222
    10 cases 625664, failures 0

Consequently M(t)<=t-6 for t>=10, by the one-source recursion. Equation (2) settles those t.

**t=9.** Show that a basis plus any extra x of Hamming weight 1..8 covers modulo three outer masks. Given a target off-diagonal mask m in the nine-basis order, regard m as a tournament on the basis positions, with x initially placed last. If m is easy9 the basis alone suffices. Otherwise relabel m to a hard representative, carrying x by the same permutation. This is legitimate: reordering the reference basis (keeping x last) changes the target by the inversion wedge of the basis order, exactly the change in the backward-edge mask of the relabelled tournament. The other coordinates are merely permuted. Testing all proper nonzero x for each canonical m is therefore exhaustive.

Put c=outer(x), sw=wedge(x,all-ones). If x is placed at the start or end of the new basis order, it contributes sw or zero; its optional internal reversal contributes c. The four shifts of m by these terms may be tested by easy9. If unsuccessful, choose a basis vertex v to be last or first, and insert x immediately before that last vertex or immediately after that first vertex. The resulting additional wedge is respectively wedge(x,e_v) or sw+wedge(x,e_v). Test optional c in both cases. The new basis order must end or start with v, so test the corresponding forced sink/source deletion followed by the eight-table. Each successful test yields a signed word permutation plus at most three outer masks; their diagonal entries can be matched using the basis letters. The exhaustive counts of successful tests by Hamming weight 1..8 are

    10998,43992,102648,153972,153972,102648,43992,10998

with zero failures. The weight-nine tests fail this sufficient test and are deliberately not asserted. If the full word contains any extra of proper nonzero support, the subword theorem gives coverage. If it does not, every extra is the all-ones vector, so W=span(all-ones) has exactly nine outside occurrences (the basis), and (3) forces tmr(L)<=5. This includes the case of no extra. Thus whenever tmr(L)>=6 the rank-nine case is covered with residual <=3.

## 6. Conclusion and reproducibility

All t>=6 are now covered: t=6 by the period and dual-form certificate, t=7,8 by capped coverage and nondegenerate obstructions, t=9 by the proper extra certificate, and t>=10 by the ten-tournament bound. Hence in (1) or (2) tmr(R)<=k-6. A block-diagonal form with the left witnessing order before the right gives the opposite inequality when tmr(L)=6. Reversing all arcs and reversing the witnessing order preserves tmr, and interchanges the dijoin factors, proving either direction.

Exact local replay (all three C++ sources matched their Git blob hashes; all four commands returned 0):

    g++ -O3 -std=c++17 -fopenmp rank6_cert.cpp -o rank6_cert
    OMP_NUM_THREADS=3 ./rank6_cert
    g++ -O3 -std=c++17 -fopenmp rank67_8.cpp -o rank67_8
    OMP_NUM_THREADS=3 ./rank67_8 7
    OMP_NUM_THREADS=3 ./rank67_8 8
    g++ -O3 -std=c++17 rank6_tournament9_10.cpp -o rank6_tournament9_10
    ./rank6_tournament9_10

All algorithms are exact finite enumerations plus the mathematical arbitrary-length and rank reductions above. The proof is not a full Lean formalization. Independent reviewers should reconstruct the period saturation, dual-form constraints, capped-word induction, and tournament orientation/reference-order equivariance, as well as replay the exact source. The original C1.12 and rank-three mathematics are already internally verified; rank-five and rank-six remain author-level until separate independent reviews and priority clearance. M(10)<=4 is an independently established small bound here, with no assertion of external novelty. No additional original-problem count. The genuine rank-nonadditivity construction question of Behague--Cromwell remains separate; both factors now require rank >=7 by this theorem, but no explicit witness is supplied.
