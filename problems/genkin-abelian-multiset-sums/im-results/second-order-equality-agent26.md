# Classification at the second feasible order — conditional on the gap theorem

Agent26, 15 December 2026. This is a new extension of [the second-order gap candidate](second-order-gap-agent26.md), not a separate count of an original conjecture. The argument below proves the equality classification conditional on the strict injective-doubling bound in that manuscript. It uses no cyclic classification. Independent review is pending.

**Theorem.** For n>=2 a group of order 3*2^(n-2) admits a valid n-set if and only if its Sylow 2-subgroup is elementary abelian or is C4 times an elementary abelian group (the latter requires n>=4). All valid sets in these groups have the normal forms described below.

## 1. Two fibers

Write G=C3 x K. By the gap manuscript, a valid set with n>=4 at this order has an equal-double pair. Its involution quotient removes a label, preserves validity, and retains the ratio 3/4. The same holds for n=3: if doubling were injective, the three labels of C6 would have distinct C3 projections, so their full sum has C3 coordinate zero. The words of three identical labels have C3 coordinate zero and C2 coordinates equal to the respective label coordinates. If both C2 coordinates occur, one equals the target; if all are equal, the target has that coordinate. Either way a rival exists. Thus we descend to a 2-set in C3. Quotienting by involutions and deleting one of the paired labels never changes the set of C3 projections represented. The original set therefore has exactly two nonempty C3 fibers.

## 2. A lifting criterion

Let Q be a quotient by an involution k of an abelian group G, and B be a valid m-set in Q. Take one lift X_b per b in B, and also X_a+k for one chosen anchor a in B. The resulting (m+1)-set A is valid if and only if **every** integer relation
  sum_b c_b b=0 in Q, sum_b c_b=0, c_a=-2, c_b>=-1 for b!=a
lifts to sum_b c_b X_b=0 in G.

Proof: translate the chosen lift X_a to zero. A competing word projects to the sum of the other m-1 labels (the two anchor labels have quotient zero). If at most m letters are nonanchors, pad to length m with the zero quotient label. Validity in Q forces every nonanchor once, leaving exactly two anchor letters, whose lifted sum must be k; this uniquely uses both. Otherwise all m+1 letters are nonanchors. Subtract the multiplicity-one target on the m-1 nonanchors. The resulting coefficients are >=-1 and sum to 2, yielding exactly the displayed relation with c_a=-2. Its lifted sum is either 0 or k. The competitor has the required target precisely when it is k. This establishes the criterion in both directions. Translation is harmless because coefficient sum is zero.

In the rest, any displayed relation of this type at the chosen anchor must therefore hold among the chosen lifts, not merely in the quotient. We will use only a small subset of such relations to force the group structure.

## 3. Elementary Sylow 2-subgroup: exact normal form

Let K be elementary of rank n-2. Choose one anchor from each of the two fibers. After translation, write the fibers as
  {0,e_1,...,e_p}, {g+v,g+v+f_1,...,g+v+f_q},
where g is a generator of C3, v,e_i,f_j are in K, p+q=n-2.

All e_i,f_j are linearly independent. Indeed a nonempty binary relation selects some of the nonanchor labels in each fiber; add that fiber's anchor if the selected number is odd. The resulting two fiber subsets each have even size, and the total K-sum of their labels is zero. Split each fiber subset into equal halves. In the elementary group signs make no difference, so the two disjoint combined halves have the same K-sum and the same C3-sum, contradicting squarefree uniqueness. Thus the differences form a basis.

Express v in this basis, and let alpha,beta count its nonzero coordinates in the e- and f-bases. In a rival full word let d be the difference between the fiber-1 count and its target q+1. Then d is a multiple of 3. If d is even, all nonanchor multiplicities must be odd; the counts in each fiber then force |d|<=1, hence d=0 and the word is uniquely squarefree. If d is odd, the multiplicity parity flips at exactly the basis coordinates in the support of v. The two fiber counts can be met if and only if
  -1-beta <= d <= 1+alpha:
the nonanchor labels need only their parity-minimal counts, and any remainder can be filled by the corresponding anchors. Therefore a rival exists if alpha>=2 (d=3) or beta>=2 (d=-3), and there is no rival when both are <=1. In a valid set the two anchors can now be changed by the one supported basis vector in each fiber, if present, to make their K-coordinates equal. Translate them to 0 and g. The new within-fiber differences are still a basis. Consequently the exact elementary normal form is
  E={0,e_1,...,e_p}, F={g,g+f_1,...,g+f_q},
with e_i,f_j forming a basis of K. Conversely this form is valid by the same count with v=0.

## 4. Non-split lift from an elementary quotient

Suppose Q=C3 x K0 with K0 elementary and normal form in section 3. An extension by kernel <k> has a well-defined binary linear map ell: K0 -> F2, given by 2 times any lift of x = ell(x) k. The Sylow group is elementary if ell=0. If ell!=0, its doubled subgroup has order 2, so the Sylow group is C4 times an elementary group.

Exchange fibers if necessary so the duplicate anchor is in E. Translate the chosen lifts so X_0=0; write X_g=G, X_ei=E_i, X_(g+fj)=G+F_j. Then 3G is in the kernel. Since all within-E differences have order two, the relations 2b-2a=0 for b in E force 2E_i=0 (also 2X_a=0, by taking b=0 when a!=0). If the duplicate anchor is e_i!=0, the quotient relations
  -2e_i -0 +3g=0,
  -2e_i -0 +g+2(g+f_j)=0
are permitted by section 2. Here "-0" denotes coefficient -1 on the zero label, not a missing coefficient. Their lifts imply 3G=0 and 2F_j=0 for all j. This contradicts ell!=0 because the differences are a basis. Thus any non-split valid lift duplicates the common anchor 0.

Write h=k, the unique nonzero doubled element. Since 3G is in the kernel, if needed translate by h and switch the two duplicate anchor representatives to make the chosen common anchors 0 and a pure C3 generator g. We obtain the normal form
  E={0,h,e_1,...,e_p}, F={g,g+f_1,...,g+f_q},                 (C4-form)
where h is the unique nonzero element of 2K, 2e_i=0, 2f_j=lambda_j h for lambda_j in {0,1}, at least one lambda_j=1, and the e_i,f_j modulo h form a basis of K/<h>. In particular F has at least two labels. This form is sufficient too: quotient by h removes its duplicate of the common anchor. In the elementary quotient, a relation in section 2 at anchor 0 has every nonanchor basis coefficient even, and then the coefficient of g is also even since the total outside 0 is 2. All are >=-1, so precisely one is 2 and the rest zero. C3-sum zero requires that one be in E. Its lift doubles to zero. The lifting criterion proves validity.

## 5. No second non-split step: induction

Suppose the quotient Q has C4-form (C4 times elementary), and consider an arbitrary further valid lift by kernel <k>. Denote chosen lifts, translated to X_0=0, by H=X_h, E_i=X_ei, G=X_g, and F_j=X_(g+fj)-G. Set F_0=0, lambda_0=0, and let the j=0 fiber label be g. We have 3G in <k>. The lifted Sylow group K is generated by H,E_i,F_j,k: their quotient images generate the old Sylow group. We show 2K has order 2 and there is a pair of labels differing by its unique nonzero element. This excludes every larger exponent and a second C4 factor.

### Case A: anchor a in E

Every difference within E has order at most 2 in Q. The relations 2b-2a=0 force 2H=2E_i=2X_a=0 (including the anchor 0 case). Thus every 2F_j has order <=2, since its quotient is either 0 or h and a lift of h has order two.

If a!=h, for lambda_j=1 the relation
  -2a -h +g+2(g+f_j)=0
forces 3G+2F_j=H. All such doubles agree, with common nonzero value H'=H-3G projecting to h. For lambda_l=0, l>=1, use any lambda_j=1 and the relation
  -2a -h -g +2(g+f_j)+2(g+f_l)=0.
Subtract the first lifted relation to obtain 2F_l=0. If a=e_i!=0, the relation -2a-0+3g=0 also forces 3G=0. If a=0, 3G is either 0 or k; in the latter case the added anchor k and the lift H have difference H-k=H'. In all cases there is a pair in E with difference H'.

If a=h, the relation -2h-0+3g=0 forces 3G=0. For lambda_l=0, l>=1, the relation -2h-0+g+2(g+f_l)=0 forces 2F_l=0. For any two different j,l with lambda_j=lambda_l=1, the relation -2h-0-g+2(g+f_j)+2(g+f_l)=0 implies 2F_j+2F_l=0. Since the doubles have order two, they agree (if only one lambda=1, this is automatic). Their common nonzero value H' projects to h and is either H or H+k, both of which are labels in the lifted E (h was duplicated). Its difference from 0 is H'.

Hence in both subcases all doubles of generators of K are 0 or H', with H' nonzero, and the required pair exists.

### Case B: anchor a=g+f_i in F (i may be zero)

For lambda_j=lambda_i and j!=i, the relation 2(g+f_j)-2a=0 gives 2F_j=2F_i. For lambda_j!=lambda_i use both relations
  -2a+2(g+f_j)-h+0=0,
  -2a+2(g+f_j)+h-0=0.
They hold in Q since h=-h, and the lifts give 2F_j-2F_i=H=-H. There is an opposite lambda because lambda_0=0 and some lambda=1. In particular 2H=0. Comparing with F_0=0 shows 2F_j=lambda_j H for all j. For every E_i, the permitted quotient relation, using an opposite-lambda j,
  -2a+2(g+f_j)-h-0+2e_i=0
then forces 2E_i=0. All doubles of generators of K are 0 or H, with H nonzero, and the labels 0,H have difference H.

This finishes both cases. Since |2K|=2, the group is C4 times elementary: in the invariant factor decomposition an order-2 cyclic factor contributes 1 to |2K|, an order-4 factor contributes 2, and any higher factor contributes >=4. The pair found above has difference the unique nonzero doubled element. Quotient by that pair, using the quotient lemma, gives an elementary Sylow group with a valid set. Sections 3 and 4 then recover C4-form for the lifted set. Thus the normal form and obstruction are preserved at every induction step.

All displayed relations in sections 4 and 5 have coefficient -2 at the designated anchor, coefficient >=-1 at every other label, total coefficient zero (including the explicitly written zero-label coefficient), and sum zero in the quotient, by the listed doubles and 3g=0. Therefore the lifting criterion applies without requiring a split choice of lifts.

## 6. Consequences and attainment

Induct from a 2-set in C3 along the involution quotient tower of section 1. If the preceding Sylow group is elementary, section 4 allows only elementary or C4 times elementary. If it is non-elementary, section 5 proves it remains of C4-form. Conversely elementary groups have the form in section 3; for K=C4 x C2^(n-4), choose a generator f of C4, h=2f, and e_i a basis of the elementary factors. Then {0,h,e_i} union {g,g+f} is exactly C4-form and valid. This proves the claimed classification of groups and, more strongly, of valid equality configurations. It also supplies explicit equality constructions beyond the elementary case.

The local exploratory lift enumeration through n=6 agreed with the classification (zero sets in C3 x C8, C3 x C8 x C2, C3 x C16 and C3 x C4^2). The proof does not depend on that enumeration. The remaining review dependency is the injective-doubling gap proof for n>=4; this classification is conditional on it and should not be counted separately as an original solved problem.
