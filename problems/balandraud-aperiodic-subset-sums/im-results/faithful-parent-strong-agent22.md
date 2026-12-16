# Parent-faithful ternary strong triangles, with no deletion faithfulness requirement

Agent 22, issue #4845, 2026-12-13. **New uniform theorem.** This replaces the faithful part of A94 [odd-order closure](odd-order-closure-agent94.md) §3 (frozen efe20799f7ce727fcd97afe7b850f4c47f7d03ef) and A6 [finite nonmixed closure](finite-nonmixed-closure-agent6.md) §3 (f73cbab40a4d2822e5d1c0ca13170dbc6079b9eb). It also extends the A50 [large-order faithful deficiency](faithfulness-agent50.md) §5 (0430eaa67c532ad66553137e07a3e6f3617e3d1d) to the entire ternary strong range. Unlike the former small-order repair, **the deletion is never required to generate, be faithful, or pass a nonfaithful classification**.

## 1. Statement

Let Q be a finite abelian group of odd order U>=19. Let B be an antisymmetric c-set, c>=3, with faithful signed envelope E={0} union B union (-B), meaning
    |jE| >= min(U,2cj+1) for every j>=1.
Assume 3U>=(c+2)^2 and, for every subcollection D of B (including B),
    |Sigma(D)| >= F(|D|),  F(v)=1+floor((v+1)^2/4).
Then, writing T(v)=v(v+1)/2,
    2|Sigma(B)| >= T(c+1)+1.

In the ternary lift of A94/A6, U=M/3, B is the injective projection of W without its unique order-three origin, and c=s-1<=k-2. The hypotheses U>=19 and 3U>=(c+2)^2 follow from M>=57 and s<=floor(sqrt(M))-1. The F-bounds follow from the actual-period projection, hereditary aperiodicity and lexicographic minimality. Each attained ternary fiber contributes at least two points, so this theorem supplies the required strong triangle. It does not assert faithfulness of the parent B; that remains a separate structural/nonfaithful-parent obligation.

## 2. Deficiency with an exceptional direction

For any support Y and smaller cardinality b=min(|Y|,U-|Y|), the boundary lambda_Y(g)=|(Y+g) minus Y| is unchanged on taking complements. Counting differences in the smaller set gives
    sum_g (b-lambda_Y(g))=b^2.
Suppose all c signed generator boundaries are <=a<=c. Write b=ct+r, 0<=r<c. By faithfulness, nested word balls contain selectable shells of 2c elements each at distances <=j, j=1..t, and 2r additional elements of distance <=t+1. Indeed U>=2b+1 since U is odd. The first shell is exactly E without zero. Boundary subadditivity gives
    b^2 >= b+2ctb-c*t*(t+1)*a+2r max(0,b-(t+1)a).        (1)
The selected terms in complete shells have nonnegative lower deficiencies since a<=c. If all signed generators except one opposite pair have smaller boundary <=d<=a, and b>=a, improve the right by
    I=2(c-1)(a-d).                                      (2)
This uses only faithfulness of E, not of a signed envelope associated with Y. More generally, if U>=2cu+1 and b>=ua, one can take u whole shells, even for u>floor(b/c), and omit the partial shell. Subtract b^2 from every such lower bound; strict positive deficit is a contradiction.

We record two scalar facts. First, if b>=3c and a<=3c/4, (1) is impossible. Subtracting b^2 and ignoring the partial shell gives at least
    b+c^2*t*(t-3)/4-r^2.
For t>=4 this is positive since r<c; for t=3 the partial shell is >=2r^2, so the difference is >=b+r^2>0. This is A50's deficiency argument. Second, for any r>=0,
    -r^2+2r max(0,r-c/4) >= -c^2/16,                     (3)
by squaring r-c/4 when r>=c/4 and the bound r^2<=(c/4)^2 otherwise.

## 3. Parent-faithful deletion gain

Suppose the theorem fails. Put
    y=|Sigma(B)|, y0=floor((c+1)(c+2)/4),
    L=F(c-1)=1+floor(c^2/4),
    a0=y0-L, d=L-F(c-2)=floor(c/2).
Thus y<=y0. The four residues of c modulo4 give a0=(3c-e)/4, where e=4,3,2,1 respectively; hence d<=a0<3c/4 for c>=3.

If a deletion B without x had support Y' of size exactly L, every boundary in a direction z in B without x is <=d by its own deletion F-bound. In the exceptional direction x, lambda_Y'(x)=y-L<=a0 exactly by adjoining x. Thus (1) and (2) apply to Y' using the **parent** E with a=a0, irrespective of faithfulness or generation of B without x.

For this smaller support, b=min(L,U-L). Since 4L is between c^2 and c^2+4,
    U-L >= (c^2+16c+4)/12.
For c>=8 both L and U-L are >=2c; for c>=20 they are >=3c. The b>=3c case is impossible by §2 without even using (2). Otherwise c<=19 and b=2c+r, 0<=r<c. In (1)+(2), the constant after subtracting b^2 and the r term is
    4c^2-6ca0+2(c-1)(a0-d)
      =4c^2-(4c+2)a0-2(c-1)d
      >=(c+1)/2,
using a0<=(3c-1)/4 and d<=c/2. Also b-3a0>=r-c/4. By (3), the deficit is at least
    b+(c+1)/2-c^2/16 >0
for 8<=c<=19 and b>=2c. This is a contradiction.

For c=3..7, U>=max(19,ceil((c+2)^2/3)) and oddness give U>=2L+1, so b=L. One complete shell plus its partial successor, including (2), has the following positive deficits (no order/support scan):

|c|L|a0|d|deficit|
|--:|--:|--:|--:|--:|
|3|3|2|1|4|
|4|5|2|2|6|
|5|7|3|2|10|
|6|10|4|3|8|
|7|13|5|3|16|

Thus in every case any deletion must instead have >=L+1 points. This is the new repair. It uses no facts about nonfaithful deletion configurations.

## 4. Finish the parent strong triangle

For the hypothesized failing parent support Y=Sigma(B), every generator boundary is now <=a0-1<= (3c-5)/4. Also
    b=min(y,U-y) >= b0=(c+2)(c+5)/12,
because y>=F(c)>=b0 and U-y>= (c+2)^2/3-(c+1)(c+2)/4=b0. In particular b>=c. We may use a=a0-1 as a common boundary bound.

If b>=3c, §2 pays. If c>=17 and b<3c, U>=6c+1 and b>=3a: the relevant polynomials are c^2-14c+1>0 and c^2-20c+55>0. Take three complete shells (there is no need to have b>=3c). The deficit is
    b-b^2+6cb-12ca >= b+15c-(3c-b)^2.
For integer b,c with c>=17 and b>=b0, b<=3c, one has b>=35 and 3c-b<=16. The latter follows since b<=3c-17 would give c^2-29c+214<=0, whereas (c-17)(c-12)+10>0. Consequently the deficit is >=35+15*17-16^2=34>0.

For 8<=c<=16 and 2c<=b<3c, choose two complete shells and a partial successor as in (1). The deficit is at least
    b+4c^2-6ca-r^2+2r max(0,b-3a)
      >= b+15c/2-9c^2/16 >0,
by a<=(3c-5)/4, (3), and b>=2c.

For 8<=c<=16 and b<=2c, we still have U>=4c+1 and b>=2a, from c^2-8c+1>0 and c^2-11c+40>0. Take two complete shells. Their deficit is
    b-(2c-b)^2+4c^2-6ca >= b+c(15-c)/2-(2c-b)^2.
For 8<=c<=12, b>=11 and 2c-b<=5 (otherwise c^2-17c+82<=0, impossible by completing the square). Also c(15-c)>=36. The lower bound is >=11+18-25=4>0. For 13<=c<=16, b>=23 and 2c-b<=3 (otherwise c^2-17c+58<=0, contrary to (c-13)(c-4)+6>0). Also c(15-c)>=-16; hence the lower bound is >=23-8-9=6>0.

Finally c=3..7 needs only five small parameter intervals. The hypotheses imply the following b intervals, with the displayed value a=a0-1.

|c|a|b interval|
|--:|--:|:--|
|3|1|5|
|4|1|7|
|5|2|9..10|
|6|3|9..14|
|7|4|9..18|

For b<=2c, take one full and one partial shell (the partial can equal a full shell at b=2c). Here b>=2a, and its deficit is b^2+(1-4a)b+2ca. It is positive on every row: c=3,4 direct; c=5,6,7 subtract its value at b=9 to get (b-9)(b+2), (b-9)(b-2), (b-9)(b-6) respectively, with values 38,18,2 at b=9. For b>=2c only c=5,6,7 occur. Two full shells give -(b-2c)^2+b+4c^2-6ca, positive on [10,10], [12,14], [14,18] respectively, immediately from |b-2c|<=0,2,4. All cases contradict the failing support. QED.

## 5. Formal checks and integration

[FaithfulParent22.lean](../sims/FaithfulParent22.lean) checks thirteen scalar declarations (partial-shell penalty, all unbounded short/three-shell inequalities, scale constraints and tiny interval bounds). Strict local Lean 4.36.0-rc2 run with --error=hasSorry -DwarningAsError=true passed; only propext, Quot.sound and Classical.choice, and the five-point deletion table axiom-free. The group-theoretic boundary selection is proved mathematically above, not end-to-end Lean.

The new theorem eliminates every faithful ternary support-size comparison and the auxiliary nonfaithful-deletion repair in A94 §3 and A6 §3. It works for all relevant c>=3, including the M81 pure-3 case, with no large-order threshold or prime factorization. It does not eliminate genuine nonfaithful parent B, h>=5 strong triangles, other structure or split gates. The shorter all-odd route can use this theorem directly after its parent-faithfulness/nonfaithfulness dichotomy. Independent review, exact historical Review B and external priority remain open; no original-count change.
