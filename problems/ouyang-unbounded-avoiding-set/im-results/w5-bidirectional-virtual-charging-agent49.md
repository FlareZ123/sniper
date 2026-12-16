# Six-label weight five: bidirectional virtual-edge charging

Agent 49, 2026-12-14, issue #5360. New all-order author-level theorem. No additional original-problem count. The unrestricted W5 relation remains open.

## Statement

Let G be a finite abelian group of order N. Let A,D be subsets with surplus δ=|A|+|D|−N>0, and suppose all edges of differences in six distinct labels S={a,b,c,d,e,f} form a partial matching. If

    2a+2b+c = 2d+2e+f,

then

    N >= 27δ + 2I(c,f),

where I(p,q)=|H_p∩H_q|+|J_p∩J_q|, with H_s=G\(A∪(D+s)), J_s=H_s−s. In particular N>=27δ. This strictly improves the earlier all-order coefficient 77/3, without asserting a new finite-order cutoff independent of δ.

The proof strengthens the A4 reserved-midpoint inequality and A83 layer-selective rectangle repair by explicitly accounting for the latter's uncharged defects. The new charging argument is analytic and uses only matching uniqueness and translation invariance. The finite torsion-rectangle certificate already independently replayed by A92 enters through the A83 theorem.

## 1. Quantified reserved-transport slack

Write E_s=A∩(D+s), F_s=E_s−s, r_s=|E_s|, h_s=|H_s|=r_s−δ, and β_s(t)=|(E_s+t)\E_s|. Both families E_s and F_s are disjoint. Deficits are symmetric and subadditive. Put T={a,b,d,e}, Y=c−f=−2(a+b−d−e), B=Σ_(s in T) β_s(Y), and

    K = Σ_(s in T) h_s − 6δ.

Match the five positive occurrences to the five negative occurrences in any bijection P. For its ith pair (p_i,q_i) put d_i=p_i−q_i. The sum of the five d_i is zero. For each label s let D_s be the sum of its incident differences, and let α_s be zero for singleton s and |E_s∩(E_s−D_s)| for a double s. Thus β_s(D_s)=r_s−α_s: for singletons this follows because E_s and its translate by the difference to any other target are disjoint. Define the nonnegative triangle slack

    τ_s(P) = Σ_(i not incident to s) β_s(d_i) − β_s(D_s).

The exact [reserved transport lemma of Agent 4](reserved-midpoint-transport-agent4.md) bounds, for each pair,

    Σ_(s not p_i,q_i) β_s(d_i) + α_(p_i) + α_(q_i) + I(p_i,q_i)
       <= h_(p_i) + h_(q_i).

The reserves for doubles use precisely their other occurrence in P, as required by that lemma. Sum over pairs, retaining the triangle slack rather than discarding it. The left contains Σ r_s−Σ α_s+Σ τ_s+2Σ α_s+Σ_i I(p_i,q_i); the right is Σ h_s+Σ_(s in T)h_s. Substitution yields

    K >= Σ_s α_s + Σ_s τ_s(P) + Σ_i I(p_i,q_i).          (1)

This holds for every occurrence pairing, and in particular K>=0. For the special pairing P*={(a,d),(a,e),(b,d),(b,e),(c,f)} it bounds the sum of all four double-label triangle slacks by K. Also set

    Q = I(a,f)+I(b,f)+I(c,d)+I(c,e).

For each positive double p in {a,b} and negative double q in {d,e}, there is an occurrence pairing containing both (p,f) and (c,q). By (1), K>=I(p,f)+I(c,q). Sum these four inequalities to obtain Q<=2K.

## 2. Exact virtual-edge deficit

For j in {d,e} put Y_j=Y, and for j in {a,b} put Y_j=−Y. A virtual j-edge has difference j−Y_j. Call it bad on its left if its left endpoint lies in E_s for s in T\{j}, and bad on its right if its right endpoint lies in F_s for s in T\{j}. Let B_j count occupied virtual j-edges bad at either endpoint. Agent 83's [order-free layer-selective repair theorem](layer-selective-torsion-repair-agent83.md), with the diagonal chosen as j and the other label of its sign as base, gives B_j>=2δ.

Every left-bad virtual edge at u in E_s satisfies u+Y_j not in E_s: otherwise (u+Y_j,v) is an actual edge of label j, contrary to uniqueness. Every right-bad virtual edge at v in F_s satisfies v−Y_j not in F_s for the same reason. Define the following nonnegative counts, for s in T\{j}:

* L_(s,j): left forward losses u in E_s, u+Y_j not in E_s, for which u−j+Y_j is not in D.
* R_(s,j): right backward losses v in F_s, v−Y_j not in F_s, for which v+j−Y_j is not in A.
* C_(j;s,t): occupied virtual j-edges with left in E_s and right in F_t, where s,t in T\{j}. Set C_j=Σ_(s,t)C_(j;s,t).

Losses have cardinal β_s(Y). Since each virtual difference defines a bijection of endpoints and the E and F families are disjoint, inclusion-exclusion for the two bad-endpoint classes gives the exact identity

    Δ_j := 2Σ_(s in T\{j})β_s(Y) − B_j
         = Σ_(s in T\{j})(L_(s,j)+R_(s,j)) + C_j.       (2)

Thus Σ_j Δ_j=6B−Σ_j B_j<=6B−8δ.

## 3. A translated local implication

First take s=a, t=b, with opposed doubles d,e. Select q=e (either d or e works). Let u be any forward loss of E_a along Y, i.e. u in E_a and u+Y not in E_a.

If this u is not charged to L_(a,d) or L_(a,e), both u+Y−d and u+Y−e belong to D. Their distinct actual labels d,e force u+Y not in A. Also u+b−a and u+c−a are not in A, because u−a in D is already matched at label a.

The right endpoint v=u−a belongs to F_a, while v+Y does not. Since Y_b=−Y, unless charged to R_(a,b), the virtual b-edge at v is occupied: u+b−a+Y belongs to A.

For the selected opposed diagonal q=e, the virtual e-edge from u to u+Y−e is occupied and left-bad at a. Unless it is charged to C_(e;a,b), the point u+b−e+Y does not belong to E_b (membership there would make its right endpoint u+Y−e belong to F_b).

Finally put z=u+Y−a. Its a-translate u+Y and f-translate u+c−a both lie outside A, using Y+f=c. If z is outside D it lies in J_a∩J_f. Otherwise z is in D. Unless charged to this hole intersection, u+b−a+Y therefore belongs to E_b, by the occupied virtual b-edge just established.

Consequently, if none of these five defect classes occurs, the E_b membership pattern on

    x = u+b−a,
    x+Y,
    x+Y+a−e

is 0,1,0.

In P*, the three nonincident steps for b are Y,a−e,a−d. Take them in that order. Their sum is −D_b. For a binary indicator, along any path the number of changes minus the absolute difference of its endpoint values is nonnegative, and is at least two if the initial three values are 0,1,0. Summing this excess over every start x gives exactly 2τ_b(P*), since each step's total symmetric difference is 2β_b(step). Hence the number of such 0,1,0 starts is at most τ_b(P*).

All five other charges are injective in u within their respective classes, being fixed translates or virtual edges with left or right endpoint determined by u. This proves

    β_a(Y) <= L_(a,d)+L_(a,e)+R_(a,b)+C_(e;a,b)
               + |J_a∩J_f| + τ_b(P*).                 (3)

Replacing e by d gives the same assertion with the corresponding C term and step ordering.

## 4. Sum both directions without reusing a virtual defect

Apply (3) for all four s in T. For a positive double s use its other positive double t, both negative doubles as opposed, and negative singleton f. For a negative double s interchange the positive and negative signs throughout, so Y becomes −Y, its other negative double is t, and the opposite singleton is c. The steps in the negative-sign argument are the negatives of the corresponding P* steps, giving the same τ_t(P*) by symmetry of β. Select an opposed diagonal q(s) with q(a)=d, q(b)=e, q(d)=a, q(e)=b.

Now apply all four inequalities once more to the reflected configuration A'=−D, D'=−A, keeping all six labels unchanged. Under this reflection E'_s=−F_s, F'_s=−E_s, J'_s=−H_s. The quantities β_s, τ_s are unchanged, L'_(s,j)=R_(s,j), R'_(s,j)=L_(s,j), and C'_(j;s,t)=C_(j;t,s). The latter follows from the virtual edge bijection (u',v')=(-v,-u), which preserves the difference.

Across these eight inequalities:

* For each ordered s,j in T with s≠j, each L_(s,j) and R_(s,j) appears exactly once. Indeed the original inequalities use the L counts for opposed signs and R for same signs; the reflected ones use the reverse.
* Every selected C_(q(s);s,t) and reflected C_(q(s);t,s) is a distinct class within (2). The two choices of q(s) within either sign are different, so a reflected ordered pair is never charged twice at the same diagonal. All C counts used are therefore bounded by Σ_j C_j.
* The hole terms together are exactly Q, which is at most 2K.
* The triangle terms together are 2Σ_(s in T)τ_s(P*), at most 2K by (1).

The left side is 2B. Thus by (2),

    2B <= Σ_j Δ_j + 4K <= 6B−8δ+4K,

or

    B+K >= 2δ.                                         (4)

No group element is divided by two, and coincident nonincident translates create no issue: every implication uses only the distinctness of actual labels and fixed-translation bijections.

## 5. Conclude the density obstruction

The A4 reserved transport lemma on the singleton pair (c,f), with both reserves absent, gives B<=h_c+h_f−I(c,f). Combining with (4),

    Σ_(s in S) h_s = 6δ+K+h_c+h_f >= 8δ+I(c,f).
    Σ_(s in S) r_s >= 14δ+I(c,f).

The matching condition gives 2Σ r_s<=|A|+|D|=N+δ. Therefore N>=27δ+2I(c,f), as asserted.

This improves the previous A83 bound 23δ+2I(c,f)+2ceil(4δ/3), and rules out the entire positive-surplus region δ>N/27. The local argument is not an all-density exclusion; in particular this does not change the current finite-order frontier through 161 (Agent 16). Further scope: exact equality in (4) requires exhaustion of the selected virtual defect classes, the reserved transport slacks and all four A83 lower bounds; these are possible targets for further charging.

Dependencies: A4 exact manuscript blob 9ebba3e45e4d0f4018a1282c81f039e2823ef391; A83 exact manuscript blob de790b31066acc8345726ea90ca5208d550254e8, itself using the Critic torsion-rectangle checker blob b82c564f1136e09c3a35fd7170b36050d711c79e. The local implication was discovered by Boolean unit propagation and is proved above without an optimizer or a machine assumption. Independent nonauthor review and priority remain pending.
