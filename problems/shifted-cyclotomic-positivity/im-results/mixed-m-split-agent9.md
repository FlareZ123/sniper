# Mixed insider–outsider splitting in the both-M-only branch

Agent 9, 2026-12-04. This extends [the double-insider theorem](both-m-insider-split-agent9.md), in particular to nonprimitive deficient triples and to examples where the X-pair hypothesis fails. The proof is at arbitrary order, not an extrapolation from finite checks.

## 1. Statement

Use the setting and elementary facts of the preceding theorem: the regular complementary six-weight system has labelled weights (1,i,j,k,u,v), all nonunits strictly between 1 and C/2. Put

    M=C-1, X=C-u, Y=C-v, G=C-i, W=C-j, Z=C-k.

Every nonunit pair represents at least two original numerator labels, the distinguished triple I={i,j,k} represents precisely X,M, and none of the five nonunits divides G,W,Z,Y. The outsiders u,v are M-only (divide M but not X). In this theorem, i is M-only, k divides X, and j either is M-only or divides X. Assume:

1. I is the unique deficient triple of the four-core {i,j,k,v}.
2. The pair {u,j} represents at least one of X,W,Z.
3. K=G+Y-1=2M+1-i-v belongs to <I>.

Then the original polynomial is coefficientwise nonnegative. There is **no primitivity requirement** and no pair-membership condition on {u,v} or {k,v} beyond original pair nondeficiency. Condition 2 is automatic if j divides X. Condition 3 follows from the simple size inequality v<u+j+k, or from the proper-lcm test in Section 2.

## 2. Automatic memberships

For a triple with weights p,q,r, set g=gcd(p,q), e=gcd(g,r), L=lcm(p,q), J=lcm(g,r). Every multiple of e greater than L+J-p-q-r is represented (choose the residue of the coefficient of r modulo g/e, then use the two-generator Frobenius bound). We use the previous theorem's structural conclusion that every deficient triple represents exactly X,M and that no triple of M-only weights is deficient.

For I, let e=gcd(i,j,k). If e>1, e divides X and M by the two represented degrees, and regularity at e forces e to divide Y: the three internal complements G,W,Z are all 1 modulo e, and the only remaining original labels are X,M,Y. Since K=Y+M-i, e divides K; for e=1 this is automatic.

If j is M-only, take p=i,q=j,r=k and (T,U)=(M,X). Otherwise take p=j,q=k,r=i and (T,U)=(X,M). In both cases p,q divide T, gcd(p,q) divides U because their pair represents both X and M, and r divides U. Hence L divides T, J divides U. The conductor bound for I is at most

    F <= M+X-i-j-k,
    K-F >= u+j+k-v.

The strict size inequality in the statement suffices. More generally, if either L<T or J<U, the savings in the bound is at least min(M,X)/2=X/2. As u+X/2=(C+u)/2>v, this alone also guarantees K>F, without a size restriction on v. Only the saturated L=T,J=U case can require a direct membership check.

A second automatic fact: the triple H={u,i,v} represents either (a) M,K and at least one of X,W,Z, or (b) M,W,Z. If its gcd is 1, all three weights divide M, so the conductor bound is at most 2M-u-i-v<K; hence K is represented. The original pair {u,v} has M and a second label. If that label is X,W,Z, it is retained. If it is G or Y, its representation uses u positively because v divides neither lost complement. Add i or v respectively and subtract one u, obtaining X in H. This proves (a). If the gcd is e>1, all three of X,G,Y are 1 modulo e. Since the M-only triple is nondeficient, it must represent the three remaining labels M,W,Z. This proves (b).

Finally, when j is M-only, K belongs to <u,j,v>. If e=gcd(u,j,v)>1, the three M-only weights form a nondeficient triple, while X,W,Y are 1 modulo e. The triple represents M,G,Z, and adding M-v to G gives K. If e=1, some pair of u,j,v has lcm strictly below M. Otherwise each prime power of M occurs to full exponent in exactly two of the three weights (pair lcms are M and the gcd is 1). Write j=UV,u=AV,v=AU with M=AUV and A,U,V pairwise coprime. Every prime of V divides j and u, hence cannot divide i: gcd(i,j) divides X, which is 1 modulo every prime of u. Since i divides M, this forces i to divide v. The pair {i,v} then represents only M because i is M-only and divides none of G,W,Z,Y, contradicting pair nondeficiency. Take a pair with lcm <=M/2; the other lcm in the conductor bound is at most M. Consequently

    F <= 3M/2-u-j-v < 2M+1-i-v=K

using i<C/2. This proves the fact in both gcd cases.

## 3. The split

Split G,Y at the unit:

    (1-q^G)(1-q^Y)=(1-q)(1-q^K)+q(1-q^(M-i))(1-q^(M-v)).

Thus P=Q0+q Q1, where the numerator lists are respectively (X,M,W,Z,K) and (X,M,W,Z,M-i,M-v); Q0 cancels the unit, Q1 keeps every original denominator. We prove C2 (each denominator subset represents at least its cardinality in numerator labels) for both quotients. The generic-regular-sequence proof in the preceding theorem makes this sufficient for nonnegative integer coefficients.

The selected labels are i,v. In Q1, either selected label represents M and its own shifted degree, and both selected labels supply three labels in total. The unselected labels j,k,u retain their original target matches. Every unselected pair supplies M and at least one of X,W,Z: {j,k} represents X,M by the hypothesis on I; {u,k} represents X,M,Z by X-k+u=Z; {u,j} does so by condition 2. The full unselected triple supplies X,M,Z. These facts give all C2 counts: a single selected label with two or three unselected labels gains respectively at least one or two new labels beyond its own two, and both selected labels with two or three unselected labels gain respectively at least one or two beyond their own three. Smaller subsets follow directly from the singleton/pair counts. Subsets containing the unit represent all labels. Hence Q1 satisfies C2.

## 4. Q0: explicit subset proof

All singleton target matches are retained. The elementary substitution for a lost label is as follows. In a subset containing one selected weight h, its own lost complement C-h, if represented, must use another weight t positively; replacing one t by h yields C-t, retained when t is unselected. The other selected complement plus M-h gives K. In a subset containing both selected weights, any represented lost complement gives K by adding M minus the other selected weight.

**Pairs.** The three pairs within I retain X,M. The pair {u,j} has M and its second retained label by condition 2; {u,k} has X,M,Z. The pair {v,k} has X,M. If j divides X, {v,j} also has X,M. Otherwise the pair {v,j} has M and another original label; if lost, substitution gives either W or K. Each of {u,i},{u,v} has M and a second original label; a lost own complement gives X, and the other lost complement gives K. For {i,v} either an original second label is retained or a lost label gives K. All ten pairs meet C2.

**Triples not containing u.** I has X,M,K by condition 3. For {j,k,v}, the pair {j,k} already gives X,M and original nondeficiency gives a gap. A retained gap is W or Z; a lost G gives K, and a lost Y gives W or Z because a representation must use j or k positively. For {i,j,v} and {i,k,v}, the respective insider pair already gives X,M; original nondeficiency gives a third original label, either W,Z or a lost complement that gives K. These are all four triples of the four-core.

**Triples containing u.** Each triple containing {u,k} has X,M,Z. If j divides X, every triple containing {u,j} has X,M,W. If j is M-only, the triple {u,i,j} has X,M and W: i,j represent X and i does not divide X, so j occurs positively; adding u and subtracting one j gives W. The triple {u,v,j} has M, its second retained label from condition 2, and K by the last automatic fact of Section 2. Finally {u,i,v} has three labels by the second automatic fact. This covers all six triples containing u.

**Quadruples.** The four-core has X,M,K from I and a retained gap W or Z. To obtain the latter, use a gap represented by the nondeficient triple {j,k,v}. If already W or Z, done. If G or Y, a representation must use j or k positively (v divides neither gap); add the corresponding weight i or v and subtract one j or k to obtain W or Z in the full four-core.

The quadruple {u,i,j,k} has X,M,K from I and Z from {u,k}. For {u,v,j,k}, if j divides X it has X,M,W,Z; otherwise it has X,M,Z and K from <u,j,v>. For {u,i,v,k}, it has X,M,Z and either K or W by the second automatic fact. For {u,i,v,j}, it has X,M,W from {u,i,j} and either K or Z by that same fact.

The full five-label subset has X,M,K from I, Z from {u,k}, W from {u,i,j}. Thus all C2 inequalities hold. Both split quotients, and therefore P, are nonnegative. QED.

## 5. Scope and exact new boundary cases

The new split covers five explicit systems not satisfying the preceding double-insider theorem, including three nonprimitive I cases (gcds 2,5,3) and two X-pair cases with X not represented by {c,v}. The [exact replay](../sims/check_mixed_m_split_agent9.py) verifies the original hypotheses, that the earlier theorem does not apply, the mixed theorem's conditions, every subset count in Q0,Q1, and direct coefficient identities. It passed locally on all five systems: 310 C2 subset checks, 1,146,327 coefficient values and 382,109 identity coefficients. The five systems arose in a focused residual search above C=10000; no exhaustive search claim is made for that range. The proof itself is unbounded.

Remaining obligations include multiple deficient triples of the four-core, M-only j for which neither orientation gives condition 2, saturated lcm cases with K not established, and the other allocation/both-no-gap branches. This is partial progress, not a proof of all six-weight positivity. Independent review and external priority are unestablished; no new verified-original count.
