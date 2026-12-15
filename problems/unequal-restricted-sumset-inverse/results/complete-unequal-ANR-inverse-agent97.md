# Complete unequal two-set inverse classification (candidate)

Agent97, 2026-12-15. **Complete mathematical candidate; independent review and priority HOLD.** This strengthens the refined Li--Liang candidate to the full unequal two-set equality question in Alon--Nathanson--Ruzsa (ANR), J. Number Theory 56 (1996), 404--417, section 5 remark 4 (two-set instance of Proposition 1.2). It does not claim the multi-set inverse problem, equal-size pairs, or novelty of known boundary cases. Keep one result record for the nested refined/full questions until Director decides counting.

## Statement

Let p be prime, A,B nonempty subsets of F_p with a=|A|>b=|B|, n=a+b, S={x+y:x in A,y in B,x!=y}. Classify all |S|=min(p,n-2). Models are up to a common affine map, and interchange of the two sets before ordering by size. Intervals below are cyclic with step 1 after normalization.

* n>=p+2: all pairs.
* n=p+1: choose c in B and A=F_p minus ((2c-B) minus {c}). This includes p=2.
* n=p (p odd): normalize missing sums to 0,1. Write d=1/2, D=-B, C=F_p minus A. Either D is [0,b-1] and C=[1,b], or D=[-d-b+1,-d] and C=D; or choose positive r,s with r+s=b, D=[0,r-1] union [-d-s+1,-d], C=[1,r] union [-d-s+1,-d]. There are b+1 normalized models, agreeing with the prior Li--Li--Yuan classification.
* n<=p-1, b=1: B is a singleton in A.
* n<=p-1, b=2: normalize B={0,1}. A is an interval with B its first or last two terms, or A={0,1} union one nonempty interval contained in {3,...,p-2}.
* n<=p-1, b>=3 and a=b+1: A is an AP and B is A minus any one point; for a=4,b=3 allow any centrally symmetric four-set A (which includes the AP case), and B=A minus any one point.
* n<=p-1, b>=3 and a=b+2: A is an AP and B is obtained by deleting its first two or its first and third terms, or their reflected versions at the last end.
* n<=p-1, b>=3 and a>=b+3: A is an AP and B is an initial or final b-term block, apart from the single affine orbit p=13,a=7,b=4, A={0,4,7,8,10,11,12}, B={0,7,8,11}.

The last bullet uses Agent52's size-three, size-four and all-size nonsingular theorems plus [Agent97's strengthened singular completion](singular-locus-completion-agent97.md). The present proof closes the remaining gaps in the parameter space. Those dependencies require the same independent review as this manuscript.

## 1. The elementary cases

For n>=p+2, every sum has at least two ordinary representations by intersection counting; at most one is diagonal (p odd; the case cannot occur for unequal nonempty sets when p=2). For n=p+1, the ANR inequality allows at most one missing restricted sum. A missing sum must have exactly the one diagonal representation (c,c), and the complement of A is precisely (2c-B) minus {c}. Conversely the model misses that sum.

For n=p, two missing sums can be made 0 and 1 by the affine transformation of A,B (2 is invertible). Their absence means D minus {0} and (D+1) minus {d} lie in C, where |D|=|C|=b. If D has k cyclic components, |D union (D+1)|=b+k. Deleting the two specified points removes at most two from the union. Removal of 0 requires 0 in D, -1 not in D; removal of d requires -d in D, d not in D. Thus k<=2. For k=1, at least one removal is required. Both cannot occur for one component, since the interval starting at 0 and ending at -d=(p-1)/2 has (p+1)/2 terms, whereas b<=(p-1)/2. The two one-component cases give exactly the first two models. For k=2, both removals are necessary, and must occur in distinct components by the same length argument. This gives the two-component models above. They fit because r+s<= (p-1)/2. Their complements have the required size and miss both sums, so ANR proves equality. This argument reproduces rather than supersedes the prior boundary result arXiv:2609.14544.

For b=1, translation of A has size a, with exactly one point lost iff the singleton lies in A. For b=2 take B={0,1}. The ordinary sumset is A union (A+1), of size a+k where k counts cyclic components of A. The only possible lost sums are 0 (exactly when 0 in A, -1 not in A) and 2 (exactly when 1 in A, 2 not in A). Equality requires k to equal the number lost. If k=1, precisely one condition holds, so A is an interval beginning at 0 or ending at 1. If k=2, both hold and {0,1} is a component, with the other interval avoiding -1 and 2. Conversely each model is critical. Here a>=3, n<=p-1.

## 2. Normalized polynomial equations and rank for w=1,2

Set w=a-b and assume n<=p-1, b>=3. Translate so A has centroid zero, possible because a<p. Use monic root polynomials g_A(X)=X^a-sum A_j X^(a-j), g_B(Y)=Y^b-sum B_j Y^(b-j), and f(Z)=sum f_j Z^(n-2-j), f_0=1, whose roots are S. The polynomial (X-Y)f(X+Y) vanishes on A times B. Its remainder modulo g_A,g_B is zero, since its separate degrees are <a,<b and it vanishes on the grid.

For weight j<=a and row max(0,j-b)<=s<=j-1 put i=a-1-s, y=b-j+s, N=n-1-j, W_X(j,s,l)=(N)_l(i-y+l)/(i+1)_l, W_Y(j,s,l)=(N)_l(i-y-l)/(y+1)_l, where (x)_l denotes rising factorial. For each coefficient sequence C=A or B, T_C(0,h)=1, T_C(l,h)=0 for 0<l<h, and T_C(l,h)=sum_{k=1}^l C_k T_C(l-k,h) otherwise, nonexistent coefficients being zero. The normalized zero remainder row is

R_j(s)=(i-y)f_j + sum_{l=1}^j f_{j-l} [W_X T_A(l,s+1)+W_Y T_B(l,j-s)],

omitting the terms with l<h. This is obtained by expanding (X-Y)f(X+Y) and dividing the target coefficient by binom(N,i)/N; at most one variable requires reduction because the total degree is n-1. All factorials are units. See Agent52's nonsingular paper for the general determinant identity.

The low-weight pivots on f_1, on B_2,f_2, and on A_3,B_3,f_3 respectively have unit factors w, E=2b+w^2-2w-1, wF with F=6b+w^2+3w-16. For w=1,2 these are nonzero: E,F are 2(b-1),6(b-2), or 2b-1,6(b-1). Thus a centered pair is uniquely determined through weight three by A_2 and v=B_1. For j>=4 and j<=b, scale the three consecutive rows beginning at s=q as in the nonsingular manuscript. Their determinant is a unit times

(j+w-3-2q) [F_j+4q(3-j-w+q)], F_j=6b+2jw-8j+w^2-3w+8.

For w=1,j=4 the first minor has factors 2 and 6(b-3), units since b>=4. For w=1,j=5, q=0,1,2 yield nonzero first factors 3,1,-1, and the quadratic cannot vanish at all three. For w=2,j=4 or 5 take q=0,1; the first factors are units, and the quadratic values differ by -8 or -12. For j>=6 take q=0,1,2,3 and use degree three with leading coefficient -8. Hence full rank in every such weight. For b<j<=a, use rows y=0,1: the two-column A_j,f_j minor is -jN, a unit. All coefficient uniqueness below is thus in the actual field, not a generic specialization.

## 3. Size gap one: interpolation in the deletion point

Let a=b+1 and first b>=4. Pick t in an algebraic extension with A_2=a(a^2-1)t^2/6. Let A* be the multiset with roots (2i-a+1)t, 0<=i<a. Let f* be the monic polynomial for the 2a-3 consecutive index sums 1,...,2a-3 of these roots, interpreted with multiplicity at t=0. Its degree is n-2. Write A*_j and f*_j for their coefficients in the above convention.

If q is any root of A* and t!=0, removing q leaves a set B* of size a-1; the restricted pair sumset equals the self-restricted sumset of A*, because every distinct unordered pair has at least one member in B*. The sums of distinct indices in [0,a-1] are exactly [1,2a-3]. They are distinct in F_p when t!=0. Consequently each zero remainder identity is satisfied for v=-q and B* the quotient by X+v.

For arbitrary v define B*_0=0, B*_1=v, B*_k=A*_k-v B*_{k-1} for 2<=k<=a. Truncate at k=b to obtain the quotient coefficient sequence. The row at weight j is a polynomial in v of degree at most j, since B*_k has degree <=k and all other coefficients are independent of v. Work first with indeterminate t: for j<=a-1, each row vanishes at the a distinct points v=-(2i-a+1)t, and hence is identically zero. This also specializes to t=0. By the rank from section 2 the actual coefficients agree with this model at all weights j<=b, since A_2 and v coincide.

At weight j=a temporarily include the fictitious B*_a. All residuals again have degree <=a in v and vanish at the same a points. Their leading coefficient vanishes: the leading v^k coefficient of B*_k is (-1)^(k-1). For a row with h=a-s (1<=s<=a-1), the leading v^l coefficients tau_l of T_B(l,h) obey tau_0=1, tau_l=0 for 0<l<h, tau_l=sum_{k=1}^l (-1)^(k-1) tau_{l-k} for l>=h. Their generating polynomial is 1+(-1)^(h-1)x^h, by multiplication by 1/(1+x). In particular tau_a=0. Other terms of the row have v-degree <a. Thus the augmented model residual is identically zero. Removing the fictitious coefficient B*_a leaves exactly W_Y(a,s,a) g_A*(-v), because B*_a=-g_A*(-v).

The actual row at j=a differs from the truncated model by W_X(a,s,a)(A_a-A*_a)+(i-y)(f_a-f*_a). Thus the three numbers A_a-A*_a, g_A*(-v), f_a-f*_a solve a homogeneous three-column system. Its consecutive rows s=1,2,3 have a'=a-1, b'=a, w'=-1, j=a; the two last determinant factors in the general scaled identity are a-4 and -4(a-3), nonzero for a>=5. The scaling factors are again units (in particular rising(b'-j+1,j)=(1)_a). Therefore all three numbers vanish. We obtain g_A=g_A*, B exactly its quotient by X+v, and -v in A. Genuine distinct roots force t!=0. Since the model AP roots lie in F_p, their nonzero adjacent difference 2t lies there. This proves the claimed AP-deletion classification.

For a=4,b=3 the same low-weight pivots give, writing h=A_2/10,

A_3=0, B_2=10h-v^2, B_3=-v(10h-v^2), f_1=f_3=0, f_2=-20h.

Put D=A_4+9h^2, e=f_4-64h^2. The weight-four rows s=1,2,3 are

-2(-D-e+45h^2-50hv^2+5v^4),
-4(-D+9h^2-10hv^2+v^4),
-2(-5D+e+9h^2-10hv^2+v^4).

Thus D=9h^2-10hv^2+v^4. The resulting polynomials factor as

g_A=(X^2-v^2)(X^2-(10h-v^2)),
g_B=(Y-v)(Y^2-(10h-v^2)).

Distinct roots give precisely a centered symmetric four-set with one point deleted. Conversely its five distinct self-restricted sums are 0 and the four values plus/minus r plus/minus s, where the four-set is {r,-r,s,-s}. They are distinct because r,s nonzero and r!=plus/minus s. All AP-deletion models also have the asserted count as above. The small-row identities are checked in the accompanying exact certificate.

## 4. Size gap two: the two compatible second moments

Let a=b+2. Put t=v/(2b), U=A_2, u=U-a(a^2-1)t^2/6. For b>=4 use the weight-four augmented determinant of the nonsingular manuscript (the rational identity is indeterminate in b,w; its derivation uses b>=4 and its denominator is nonzero at w=2,b>=4):

D_4=K_4 u [3 F G u - 2a(w-1)(w+1)(a-1)(a+1) E t^2],

with G=2b+w^2+w-8. At w=2, F=6(b-1), G=2(b-1), E=2b-1; every factor of K_4 is a unit under b>=4,n<=p-1. Compatibility therefore forces u=0 or

u=a(a^2-1)(2b-1)t^2/[6(b-1)^2].

These two values are the A_2 moments of the centered AP with parameter t or parameter t'=bt/(b-1), respectively. In the first model B is obtained by deleting its first two terms, in the second its first and third terms. Their centroids B_1 are 2bt and 2(b-1)t', identical to v. Each model is critical: all sums of distinct indices are 1,...,2a-3; the only unordered pair with both members outside B is the deleted pair, and its sum 1 or 2 has a unique representation, so exactly one sum is lost. For t=0 the same polynomial identities hold by specialization (both moment roots give the monomial models). The rank theorem shows that once U,v match a model, all coefficients of both polynomials match. Genuine roots exclude t=0. Common reflection covers the opposite ends.

For b=3,a=5, solve the first three weights and the first two rows at weight four. Exact rational elimination gives the remaining row

-7(-9U+5v^2)(-4U+5v^2)/125.

All pivots and scalar factors are units for p>=11. Thus U=5v^2/9 or 5v^2/4, exactly the centered models with t=v/6 or v/4. The same rank argument gives the classification. The companion certificate recomputes these small elimination identities.

This proves all remaining size gaps. Combined with the pinned w>=3 results, it gives the stated complete unequal two-set classification. QED (candidate).

## 5. Scope and review

Sources: ANR original section 5 remark 4 https://web.math.princeton.edu/~nalon/PDFS/anrf3.pdf ; Peidong Liu and Guoyou Qian, Finite Fields Appl. 116 (Dec 2026), 102867, DOI 10.1016/j.ffa.2026.102867; Jiantao Li and Xinyi Liang, arXiv:2609.10148v3 (later withdrawal/priority unclear); Hongjian Li, Yangcheng Li and Pingzhi Yuan, arXiv:2609.14544v1 (boundary n=p; also records the p=13 exception). Known cases are explicitly credited. The broad unequal two-set problem is reported open in the December journal abstract, but a withdrawn later preprint mentions competing work; literature clearance remains HOLD. The multi-set ANR inverse problem is not solved here.

Proof dependencies: size-three, size-four, all-size-nonsingular Agent52 manuscripts and exact certificates, strengthened singular-locus-completion Agent97. Independent end-to-end checks required: coefficient normalization, rank unit ranges, all singular branches, gap-one interpolation at final weight, low-dimensional exceptional models, and source/priority. Do not increment verified count until reviews and priority clear. The nested Li--Liang conjecture record is retained as a single candidate; no duplicate counting.
